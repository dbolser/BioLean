"""G3.8d / G3.17: checklist genes joined to disease steps through GO, and trial seed queries."""
from __future__ import annotations

import csv
import json
import sys
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(REPO_ROOT / "scripts" / "diseases"))

import gene_steps as gs  # noqa: E402
from trial_seeds import query  # noqa: E402

JOINS = REPO_ROOT / "data/diseases/joins"


def read(path: Path) -> list[dict[str, str]]:
    with path.open(encoding="utf-8") as f:
        return list(csv.DictReader(f, delimiter="\t"))


def test_summary_counts_are_nested() -> None:
    for s in read(JOINS / "gene_steps_summary.tsv"):
        n = [int(s[k]) for k in ("genes", "with_protein", "joined", "joined_curated", "joined_curated_pmid")]
        assert n[0] >= n[1] >= n[2] >= n[3] >= n[4] >= 0, s["slug"]


def test_rows_are_checklist_genes_with_experimental_pmids_only_when_curated() -> None:
    rows = read(JOINS / "gene_steps.tsv")
    ra = {r["gene_symbol"] for r in read(REPO_ROOT / "data/diseases/checklists/rheumatoid_arthritis/genes.tsv")}
    assert {r["gene"] for r in rows if r["slug"] == "rheumatoid_arthritis"} <= ra
    for r in rows:
        assert r["relation"] in ("part", "regulates")
        if r["pmids"]:
            assert r["curated"] == "yes"


def test_all_large_diseases_present_and_summary_matches_rows() -> None:
    large = [r["slug"] for r in read(REPO_ROOT / "data/diseases/large.tsv")]
    summary = {s["slug"]: s for s in read(JOINS / "gene_steps_summary.tsv")}
    assert set(large) <= set(summary)
    rows_by_slug: dict[str, list[dict[str, str]]] = {s: [] for s in summary}
    for r in read(JOINS / "gene_steps.tsv"):
        rows_by_slug[r["slug"]].append(r)
    for slug in large:
        s = summary[slug]
        checklist_genes = {r["gene_symbol"] for r in read(REPO_ROOT / f"data/diseases/checklists/{slug}/genes.tsv")}
        assert int(s["genes"]) == len(checklist_genes), slug
        d_rows = rows_by_slug[slug]
        assert {r["gene"] for r in d_rows} <= checklist_genes, slug
        assert int(s["joined"]) == len({r["gene"] for r in d_rows}), slug
        assert int(s["joined_part"]) == len({r["gene"] for r in d_rows if r["relation"] == "part"}), slug
        assert int(s["joined_curated"]) == len({r["gene"] for r in d_rows if r["curated"] == "yes"}), slug
        assert int(s["joined_curated_pmid"]) == len({r["gene"] for r in d_rows if r["pmids"]}), slug
        assert int(s["steps_reached"]) == len({r["step_index"] for r in d_rows}), slug


def test_place_disease_curated_precedence_and_filters() -> None:
    genes = {"APC": "HGNC:583", "GCK": "HGNC:4195", "BROAD": "HGNC:9999"}
    steps = [
        {"step_index": "1", "name": "Wnt signalling", "biological_processes": "GO:0016055|Wnt"},
        {"step_index": "2", "name": "Broad step", "biological_processes": "GO:0008152|metabolic process"},
    ]
    by_symbol = {"APC": {"P25054"}, "GCK": {"P35557"}, "BROAD": {"P99999"}}
    gaf = {
        # Curated regulates must beat IEA-only part on the same (gene, acc, step, go).
        "P25054": [
            ("GO:0000001", "IEA", "111"),
            ("GO:0000002", "IMP", "222"),
            ("GO:0000002", "ISS", "333"),
        ],
        # Curated part beats curated regulates.
        "P35557": [
            ("GO:0000001", "IDA", "444"),
            ("GO:0000002", "IDA", "555"),
        ],
        # Hits only the broad step, which exceeds max_breadth.
        "P99999": [("GO:0008152", "IDA", "666")],
    }
    breadth = {"GO:0016055": 50, "GO:0008152": 5000}

    def reach(term: str) -> dict[str, str]:
        return {
            "GO:0000001": {"GO:0016055": "part"},
            "GO:0000002": {"GO:0016055": "regulates"},
            "GO:0008152": {"GO:0008152": "part"},
        }[term]

    rows, summary = gs.place_disease("demo", genes, steps, by_symbol, gaf, breadth, 180.0, reach)
    by_gene = {r["gene"]: r for r in rows}
    assert set(by_gene) == {"APC", "GCK"}
    assert by_gene["APC"]["relation"] == "regulates"
    assert by_gene["APC"]["curated"] == "yes"
    assert by_gene["APC"]["pmids"] == "222"  # ISS PMID 333 excluded; only experimental PMID kept
    assert by_gene["GCK"]["relation"] == "part"
    assert by_gene["GCK"]["pmids"] == "444"
    assert summary == {
        "slug": "demo", "genes": "3", "with_protein": "3", "joined": "2", "joined_part": "1",
        "joined_curated": "2", "joined_curated_pmid": "2", "steps": "2",
        "steps_with_specific_go": "1", "steps_reached": "1",
    }

    # Zero-gene disease (e.g. tuberculosis) produces no rows and zero counts.
    empty_rows, empty_summary = gs.place_disease("tuberculosis", {}, steps, {}, {}, breadth, 180.0, reach)
    assert empty_rows == []
    assert empty_summary["genes"] == "0" and empty_summary["joined_curated"] == "0"


def test_merge_by_slug_preserves_other_diseases() -> None:
    existing = [
        {"slug": "a", "gene": "G1"},
        {"slug": "b", "gene": "G2"},
        {"slug": "b", "gene": "G3"},
        {"slug": "c", "gene": "G4"},
    ]
    updated = [{"slug": "b", "gene": "G2_NEW"}, {"slug": "d", "gene": "G5"}]
    merged = gs.merge_by_slug(existing, updated, ["b", "d"])
    assert merged == [
        {"slug": "a", "gene": "G1"},
        {"slug": "b", "gene": "G2_NEW"},
        {"slug": "c", "gene": "G4"},
        {"slug": "d", "gene": "G5"},
    ]


def test_ra_go_placed_gene_links_carry_their_go_seed_papers() -> None:
    links = json.loads((REPO_ROOT / "data/evidence/rheumatoid_arthritis_join_links.json").read_text(encoding="utf-8"))
    seeds = {}
    for r in read(JOINS / "gene_steps.tsv"):
        if r["slug"] == "rheumatoid_arthritis" and r["pmids"]:
            seeds.setdefault(r["gene"], set()).update(r["pmids"].split("; "))
    go_placed = [k for k in links["links"] if k.get("go_step")]
    # 10 from G3.8d (all with GO experimental seeds) + 12 from G3.8f (8 new genes + 4 second-step links), less EOMES,
    # which G3.4c moved by hand from step 15 to step 2
    assert len(go_placed) == 21
    g38d = [k for k in go_placed[:9]]
    for k in g38d:
        assert set(k["seed_pmids"]) <= seeds[k["item_label"]]
    for k in go_placed[9:]:
        if k.get("seed_pmids"):
            assert all(p.isdigit() for p in k["seed_pmids"])


def test_trial_query() -> None:
    q = query("Ibuprofen", "rheumatoid arthritis", ["pain"], True)
    assert '(TITLE_ABS:"Ibuprofen") AND (TITLE_ABS:"rheumatoid arthritis") AND (TITLE_ABS:"pain")' in q
    assert 'PUB_TYPE:"Randomized Controlled Trial"' in q
    assert "PUB_TYPE" not in query("x", "y", [], False)


def test_mouse_orthologs_and_shared_mouse_genes(tmp_path: Path) -> None:
    hgnc = tmp_path / "hgnc.tsv"
    hgnc.write_text("hgnc_id\tsymbol\tmgd_id\n"
                    "HGNC:1\tA\tMGI:10\nHGNC:2\tB\tMGI:20|MGI:21\nHGNC:3\tC\tMGI:10\nHGNC:4\tD\t\n", encoding="utf-8")
    orth, named_by = gs.mouse_orthologs({"HGNC:1", "HGNC:2", "HGNC:4"}, hgnc)
    assert orth == {"HGNC:1": {"MGI:10"}, "HGNC:2": {"MGI:20", "MGI:21"}}
    assert named_by["MGI:10"] == {"HGNC:1", "HGNC:3"}  # Pou5f1 for POU5F1 and POU5F1B: not one to one


def test_mouse_gaf_keeps_experimental_process_rows_and_the_gene_symbol(tmp_path: Path) -> None:
    import gzip

    def row(mgi: str, sym: str, qual: str, go: str, ref: str, ev: str, aspect: str, form: str) -> str:
        c = ["MGI", mgi, sym, qual, go, ref, ev, "", aspect, "", "", "protein", "taxon:10090", "", "MGI", "", form]
        return "\t".join(c) + "\n"

    path = tmp_path / "m.gaf.gz"
    with gzip.open(path, "wt", encoding="utf-8") as f:
        f.write("!gaf-version: 2.2\n")
        f.write(row("MGI:1", "mPou/iso:1", "involved_in", "GO:1", "PMID:5", "IMP", "P", "UniProtKB:Q1-2"))
        f.write(row("MGI:1", "Pou", "involved_in", "GO:old", "PMID:6|MGI:x", "IGI", "P", "MGI:MGI:1"))
        f.write(row("MGI:1", "Pou", "NOT|involved_in", "GO:2", "PMID:7", "IMP", "P", ""))
        f.write(row("MGI:1", "Pou", "involved_in", "GO:3", "PMID:8", "ISO", "P", ""))
        f.write(row("MGI:1", "Pou", "enables", "GO:4", "PMID:9", "IDA", "F", ""))
        f.write(row("MGI:9", "Other", "involved_in", "GO:5", "PMID:10", "IMP", "P", ""))
    gaf, symbol = gs.mouse_gaf({"MGI:1"}, path, {"GO:old": "GO:new"})
    assert gaf == {"MGI:1": [("GO:1", "IMP", "5"), ("GO:new", "IGI", "6")]}
    assert symbol == {"MGI:1": "Pou"}


def test_mouse_candidates_are_unplaced_checklist_genes_only() -> None:
    human = {(r["slug"], r["gene"]) for r in read(JOINS / "gene_steps.tsv")}
    rows = read(JOINS / "gene_steps_mouse.tsv")
    summary = {s["slug"]: s for s in read(JOINS / "gene_steps_mouse_summary.tsv")}
    for r in rows:
        assert (r["slug"], r["gene"]) not in human
        assert r["accession"].startswith("MGI:") and r["ortholog"]
        assert r["one_to_one"] in ("yes", "no")
        assert set(r["evidence"].split("; ")) <= gs.MOUSE_EVIDENCE
    for slug, s in summary.items():
        d = [r for r in rows if r["slug"] == slug]
        assert int(s["unplaced"]) >= int(s["with_ortholog"]) >= int(s["placed"]) >= int(s["placed_one_to_one"])
        assert int(s["placed"]) == len({r["gene"] for r in d}), slug
        assert int(s["covered"]) + int(s["unplaced"]) <= int(s["genes"]), slug
