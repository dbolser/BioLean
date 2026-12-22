"""G3.8d / G3.17: join each checklist gene to the disease steps its protein works in, through GO, with the papers GO cites.

A gene row of a disease's checklist is covered only when the model states *gene has a signed effect on a step* with
sound quotes (`docs/g3-joins.md`, "The design"). For a disease with no Mendelian gene the checklist is Open Targets
genetic association (GWAS loci), and an association paper never says which step a gene acts on. GO does: a human GO
annotation of the gene's protein to a process that is a step's GO process, below it, or regulating it is a candidate
step, and a curated annotation cites the paper that showed it, a seed paper for the quote search.

The join is G3.12's (`target_steps.py`) with the gene itself in place of a drug's target: same GO release, same
`part` and `regulates` relations, same cut of broad processes (MAX_SHARE). Only GO, not Reactome: Reactome names no
paper per protein.

Genes are placed on the checklist's steps and on the disease's hand steps (`hand_steps.tsv`, G3.26-b: a process the
skeleton lacks, named by its GO term; `target_steps.gene_steps_of`).

Writes `data/diseases/joins/gene_steps.tsv` (one row per disease, gene and step GO term, with evidence codes and the
PMIDs of experimental annotations) and `data/diseases/joins/gene_steps_summary.tsv` (one row per disease).
When one or more slugs are passed, only those slugs are updated in-place in both TSVs (other diseases are kept).

Usage:
    uv run python scripts/diseases/gene_steps.py                  # all diseases with imported steps and genes
    uv run python scripts/diseases/gene_steps.py SLUG [SLUG ...]  # one command per disease (updates in place)
    uv run python scripts/diseases/gene_steps.py --large          # all 10 large diseases (updates in place)
    uv run python scripts/diseases/gene_steps.py links SLUG       # G3.17l: write the gene join links (gene_links.py)
    uv run python scripts/diseases/gene_steps.py mouse            # G3.21a-d-i-t-a: unplaced genes by mouse ortholog

`mouse` (G3.21a-d-i-t-a): for every disease, the checklist genes with no human GO row here and no link in the model
(neither covered nor mapped by `g3.py`) are placed the same way through their mouse ortholog's experimental GO rows
(MGI, IMP, IDA or IGI; the ortholog is HGNC's `mgd_id`, which HGNC takes from HCOP and MGI). Writes
`gene_steps_mouse.tsv` (the `gene_steps.tsv` columns, `accession` the MGI id, plus `ortholog`) and
`gene_steps_mouse_summary.tsv` (per disease: how many it places, and the genes share if every one joined). A row
is a candidate step and a seed paper, not a join: the join still needs sound quotes, with the ortholog in the agent.
"""
from __future__ import annotations

import argparse
import csv
import gzip
import json
import sys
from collections import defaultdict
from collections.abc import Callable
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import target_steps as ts  # noqa: E402

bl = ts.bl
COLUMNS = ["slug", "gene", "hgnc_id", "accession", "step_index", "step_name", "step_go", "step_go_proteins",
           "relation", "via", "evidence", "curated", "pmids"]  # fmt: skip
SUMMARY = ["slug", "genes", "with_protein", "joined", "joined_part", "joined_curated", "joined_curated_pmid",
           "steps", "steps_with_specific_go", "steps_reached"]  # fmt: skip
# GO evidence codes from an experiment in a paper (and their high-throughput forms): an annotation with one of these
# names the paper that showed the gene in the process, so the PMID is a seed paper, not just a citation.
EXPERIMENTAL = {"EXP", "IDA", "IPI", "IMP", "IGI", "IEP", "HTP", "HDA", "HMP", "HGI", "HEP"}
# Mouse rows that show the gene's own protein acting in the process: a mutant (IMP), a direct assay (IDA) or a genetic
# interaction (IGI). Not IPI (binding), IEP (expression) or IBA/ISO (MGI's ISO rows are the human rows carried over).
MOUSE_EVIDENCE = {"IMP", "IDA", "IGI"}
MOUSE_COLUMNS = [*COLUMNS, "ortholog", "one_to_one"]
MOUSE_SUMMARY = ["slug", "genes", "covered", "unplaced", "with_ortholog", "placed", "placed_part", "placed_pmid",
                 "placed_one_to_one", "steps_reached", "genes_share", "genes_share_if_joined", "lowest_share", "lowest_if_joined"]  # fmt: skip


def accessions_by_symbol(symbols: set[str]) -> dict[str, set[str]]:
    """Gene symbol -> the UniProt accessions the human GAF annotates under it."""
    out: dict[str, set[str]] = defaultdict(set)
    if not symbols:
        return out
    with gzip.open(bl.fetch("gaf"), "rt", encoding="utf-8") as f:
        for line in f:
            if not line.startswith("!"):
                c = line.split("\t", 3)
                if c[2] in symbols:
                    out[c[2]].add(c[1])
    return out


def mouse_orthologs(hgnc_ids: set[str], hgnc: Path) -> tuple[dict[str, set[str]], dict[str, set[str]]]:
    """HGNC id -> the MGI ids HGNC's complete set names as its mouse orthologs (`mgd_id`); and, over every HGNC gene,
    MGI id -> the HGNC ids that name it (more than one: the mouse gene stands for several human genes)."""
    out: dict[str, set[str]] = {}
    named_by: dict[str, set[str]] = defaultdict(set)
    with hgnc.open(encoding="utf-8") as f:
        for r in csv.DictReader(f, delimiter="\t"):
            mgi = {m for m in (r.get("mgd_id") or "").split("|") if m}
            for m in mgi:
                named_by[m].add(r["hgnc_id"])
            if r["hgnc_id"] in hgnc_ids and mgi:
                out[r["hgnc_id"]] = mgi
    return out, named_by


def mouse_gaf(mgi_ids: set[str], path: Path, alias: dict[str, str]) -> tuple[
        dict[str, list[tuple[str, str, str]]], dict[str, str]]:
    """MGI process rows of the given mouse genes with an evidence code in MOUSE_EVIDENCE (not NOT):
    MGI id -> [(GO id, evidence code, PMID or '')]; and MGI id -> mouse symbol."""
    out: dict[str, list[tuple[str, str, str]]] = defaultdict(list)
    symbol: dict[str, str] = {}
    with gzip.open(path, "rt", encoding="utf-8") as f:
        for line in f:
            if line.startswith("!"):
                continue
            c = line.rstrip("\n").split("\t")
            if c[1] not in mgi_ids:
                continue
            if (c[16] if len(c) > 16 else "") in ("", f"MGI:{c[1]}"):  # a row on the gene, not on an isoform
                symbol.setdefault(c[1], c[2])
            if c[8] != "P" or "NOT" in c[3].split("|") or c[6] not in MOUSE_EVIDENCE:
                continue
            pmid = next((r.removeprefix("PMID:") for r in c[5].split("|") if r.startswith("PMID:")), "")
            out[c[1]].append((alias.get(c[4], c[4]), c[6], pmid))
    return out, symbol


def place_disease(
    slug: str,
    genes: dict[str, str],
    steps: list[dict[str, str]],
    by_symbol: dict[str, set[str]],
    gaf: dict[str, list[tuple[str, str, str]]],
    breadth: dict[str, int],
    max_breadth: float,
    reach: Callable[[str], dict[str, str]],
    alias: dict[str, str] | None = None,
) -> tuple[list[dict[str, str]], dict[str, str]]:
    """Place one disease's checklist genes onto its steps by GO process annotations."""
    alias = alias or {}
    names = {s["step_index"]: s["name"] for s in steps}
    step_go = {
        s["step_index"]: [alias.get(g, g) for g in ts.step_terms(s) if breadth.get(alias.get(g, g), 0) <= max_breadth]
        for s in steps
    }
    hits: dict[tuple[str, str, str, str, str], dict[str, set[str]]] = {}
    for gene in genes:
        for acc in sorted(by_symbol.get(gene, ())):
            for term, evidence, pmid in gaf.get(acc, ()):
                r = reach(term)
                for idx, gos in step_go.items():
                    for go in gos:
                        if go in r:
                            h = hits.setdefault((gene, acc, idx, go, r[go]), {"via": set(), "ev": set(), "pm": set()})
                            h["via"].add(term)
                            h["ev"].add(evidence)
                            if pmid and evidence in EXPERIMENTAL:
                                h["pm"].add(pmid)
    # Per (gene, accession, step, GO), prefer curated over IEA-only, then part over regulates.
    best: dict[tuple[str, str, str, str], tuple[str, str, str, str, str]] = {}
    for key in sorted(hits, key=lambda k: (0 if hits[k]["ev"] - {"IEA"} else 1, k[4])):
        best.setdefault(key[:4], key)

    rows: list[dict[str, str]] = []
    for key in sorted(best.values(), key=lambda k: (k[0], k[1], ts.step_order(k[2]), k[3])):
        h = hits[key]
        rows.append({"slug": slug, "gene": key[0], "hgnc_id": genes[key[0]], "accession": key[1],
                     "step_index": key[2], "step_name": names[key[2]], "step_go": key[3],
                     "step_go_proteins": str(breadth.get(key[3], 0)), "relation": key[4],
                     "via": "; ".join(sorted(h["via"])[: ts.MAX_VIA]), "evidence": "; ".join(sorted(h["ev"])),
                     "curated": "yes" if h["ev"] - {"IEA"} else "no",
                     "pmids": "; ".join(sorted(h["pm"], key=int)[: ts.MAX_PMIDS])})  # fmt: skip

    def count(pred: Callable[[tuple[str, str, str, str, str], dict[str, set[str]]], object]) -> str:
        return str(len({k[0] for k in best.values() if pred(k, hits[k])}))

    summary = {"slug": slug, "genes": str(len(genes)),
               "with_protein": str(sum(1 for g in genes if by_symbol.get(g))),
               "joined": count(lambda k, h: True), "joined_part": count(lambda k, h: k[4] == "part"),
               "joined_curated": count(lambda k, h: h["ev"] - {"IEA"}),
               "joined_curated_pmid": count(lambda k, h: h["pm"]),
               "steps": str(len(steps)), "steps_with_specific_go": str(sum(1 for g in step_go.values() if g)),
               "steps_reached": str(len({k[2] for k in best.values()}))}  # fmt: skip
    return rows, summary


def merge_by_slug(
    existing: list[dict[str, str]],
    updated: list[dict[str, str]],
    slugs: list[str],
) -> list[dict[str, str]]:
    """Replace rows for `slugs` in `existing` with `updated`, keeping other slugs in order."""
    by_slug: dict[str, list[dict[str, str]]] = defaultdict(list)
    for row in updated:
        by_slug[row["slug"]].append(row)
    order: list[str] = []
    seen: set[str] = set()
    for row in existing:
        if row["slug"] not in seen:
            seen.add(row["slug"])
            order.append(row["slug"])
    for slug in slugs:
        if slug not in seen:
            seen.add(slug)
            order.append(slug)
    replaced = set(slugs)
    existing_by_slug: dict[str, list[dict[str, str]]] = defaultdict(list)
    for row in existing:
        if row["slug"] not in replaced:
            existing_by_slug[row["slug"]].append(row)
    out: list[dict[str, str]] = []
    for slug in order:
        out.extend(by_slug[slug] if slug in replaced else existing_by_slug[slug])
    return out


def mouse_main(argv: list[str]) -> int:
    """G3.21a-d-i-t-a: place the unplaced checklist genes of every disease by their mouse ortholog's GO rows."""
    p = argparse.ArgumentParser(description="Place unplaced checklist genes through mouse orthologs (MGI GO).")
    p.add_argument("--out-dir", type=Path, default=ts.JOINS, help="Output directory (default: data/diseases/joins).")
    args = p.parse_args(argv)
    import import_cl  # scripts/immunology: the pinned MGI GAF and a sha256-checked fetch
    import import_iei  # the pinned HGNC complete set

    sys.path.insert(0, str(ts.ROOT / "scripts/coverage"))
    import g3

    checklists = json.loads((ts.DATA / "manifest.json").read_text(encoding="utf-8"))["checklists"]
    report = g3.compute_g3_report()
    diseases = {d.slug: d for d in (*report.large_diseases, *report.small_diseases)}
    human = defaultdict(set)
    for r in ts.read_tsv(ts.JOINS / "gene_steps.tsv"):
        human[r["slug"]].add(r["gene"])

    unplaced: dict[str, dict[str, str]] = {}
    totals: dict[str, tuple[int, int]] = {}
    for slug, c in checklists.items():
        if c["steps"]["status"] != "imported" or c["genes"]["status"] != "imported" or slug not in diseases:
            continue
        gc = diseases[slug].checklists["genes"]
        linked = {item.split(" (", 1)[0] for item in (*gc.covered_items, *gc.mapped_uncovered_items)}
        genes = {r["gene_symbol"]: r.get("hgnc_id", "") for r in ts.read_tsv(ts.ROOT / c["genes"]["path"])}
        unplaced[slug] = {g: h for g, h in genes.items() if g not in human[slug] and g not in linked}
        totals[slug] = (gc.covered, gc.total)

    orth, named_by = mouse_orthologs({h for gs in unplaced.values() for h in gs.values()},
                           import_cl.fetch(*import_iei.PINS["hgnc"]))
    up, reg, alias = ts.go_graph()
    gaf, symbol = mouse_gaf({m for ms in orth.values() for m in ms},
                            import_cl.fetch(import_cl.MOUSE_GAF_URL, import_cl.MOUSE_GAF_SHA256), alias)
    memo: dict[str, frozenset[str]] = {}
    # The breadth cut is the human one, as in the human join, so a step's GO set is the same for both.
    _, breadth = ts.gaf_by_accession(set(), alias, up, memo)
    max_breadth = ts.MAX_SHARE * breadth["_proteins"]
    reach_memo: dict[str, dict[str, str]] = {}

    def reach(term: str) -> dict[str, str]:
        if term not in reach_memo:
            reach_memo[term] = ts.reached(term, up, reg, memo) if term in up else {}
        return reach_memo[term]

    rows: list[dict[str, str]] = []
    summary: list[dict[str, str]] = []
    for slug, genes in unplaced.items():
        by_mgi = {g: orth.get(h, set()) for g, h in genes.items()}
        d_rows, _ = place_disease(slug, genes, ts.gene_steps_of(slug), by_mgi, gaf, breadth, max_breadth, reach,
                                  alias)
        for r in d_rows:
            r["ortholog"] = symbol.get(r["accession"], "")
            # One to one: the human gene names one mouse gene, and no other human gene names it (Siglece is not).
            one = len(by_mgi[r["gene"]]) == 1 and named_by[r["accession"]] == {genes[r["gene"]]}
            r["one_to_one"] = "yes" if one else "no"
        rows.extend(d_rows)
        covered, total = totals[slug]
        placed = {r["gene"] for r in d_rows}
        d = diseases[slug]
        others = [cc.share for name, cc in d.checklists.items() if name != "genes" and cc.share is not None]
        lifted = (covered + len(placed)) / total if total else None
        lowest_if = min([*others, lifted]) if lifted is not None and others else lifted
        pct = lambda x: "" if x is None else f"{100 * x:.1f}"  # noqa: E731
        summary.append({"slug": slug, "genes": str(total), "covered": str(covered), "unplaced": str(len(genes)),
                        "with_ortholog": str(sum(1 for g in by_mgi.values() if g)), "placed": str(len(placed)),
                        "placed_part": str(len({r["gene"] for r in d_rows if r["relation"] == "part"})),
                        "placed_pmid": str(len({r["gene"] for r in d_rows if r["pmids"]})),
                        "placed_one_to_one": str(len({r["gene"] for r in d_rows if r["one_to_one"] == "yes"})),
                        "steps_reached": str(len({r["step_index"] for r in d_rows})),
                        "genes_share": pct(covered / total if total else None), "genes_share_if_joined": pct(lifted),
                        "lowest_share": pct(d.lowest_share), "lowest_if_joined": pct(lowest_if)})  # fmt: skip

    args.out_dir.mkdir(parents=True, exist_ok=True)
    ts.write_tsv(args.out_dir / "gene_steps_mouse.tsv", MOUSE_COLUMNS, rows)
    ts.write_tsv(args.out_dir / "gene_steps_mouse_summary.tsv", MOUSE_SUMMARY, summary)
    print("\t".join(MOUSE_SUMMARY))
    for s in summary:
        print("\t".join(s[c] for c in MOUSE_SUMMARY))
    return 0


def parse_args(argv: list[str]) -> argparse.Namespace:
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("slugs", nargs="*", help="Disease slug(s) to place (updates existing TSVs in place).")
    p.add_argument("--large", action="store_true", help="Place all 10 large diseases from data/diseases/large.tsv.")
    p.add_argument("--out-dir", type=Path, default=ts.JOINS, help="Output directory (default: data/diseases/joins).")
    return p.parse_args(argv)


def main(argv: list[str]) -> int:
    if argv[:1] == ["links"]:
        import gene_links

        return gene_links.main(argv[1:])
    if argv[:1] == ["mouse"]:
        return mouse_main(argv[1:])
    args = parse_args(argv)
    checklists = json.loads((ts.DATA / "manifest.json").read_text(encoding="utf-8"))["checklists"]
    partial = bool(args.slugs or args.large)
    if args.large:
        slugs = [r["slug"] for r in ts.read_tsv(ts.DATA / "large.tsv")]
        if args.slugs:
            slugs = list(dict.fromkeys([*slugs, *args.slugs]))
    elif args.slugs:
        slugs = list(dict.fromkeys(args.slugs))
    else:
        slugs = [s for s, c in checklists.items() if c["steps"]["status"] == "imported"]

    unknown = [s for s in slugs if s not in checklists]
    if unknown:
        print(f"unknown disease slug(s): {', '.join(unknown)}", file=sys.stderr)
        return 2
    no_steps = [s for s in slugs if checklists[s]["steps"]["status"] != "imported"]
    if no_steps:
        print(f"disease(s) without imported steps: {', '.join(no_steps)}", file=sys.stderr)
        return 2

    genes: dict[str, dict[str, str]] = {}
    for s in slugs:
        g_info = checklists[s]["genes"]
        if g_info["status"] == "imported":
            genes[s] = {r["gene_symbol"]: r.get("hgnc_id", "") for r in ts.read_tsv(ts.ROOT / g_info["path"])}
        else:
            genes[s] = {}

    by_symbol = accessions_by_symbol({g for gs in genes.values() for g in gs})
    up, reg, alias = ts.go_graph()
    memo: dict[str, frozenset[str]] = {}
    gaf, breadth = ts.gaf_by_accession({a for accs in by_symbol.values() for a in accs}, alias, up, memo)
    max_breadth = ts.MAX_SHARE * breadth["_proteins"]
    reach_memo: dict[str, dict[str, str]] = {}

    def reach(term: str) -> dict[str, str]:
        if term not in reach_memo:
            reach_memo[term] = ts.reached(term, up, reg, memo) if term in up else {}
        return reach_memo[term]

    rows: list[dict[str, str]] = []
    summary: list[dict[str, str]] = []
    for slug in slugs:
        steps = ts.gene_steps_of(slug)
        d_rows, d_summary = place_disease(slug, genes[slug], steps, by_symbol, gaf, breadth, max_breadth, reach, alias)
        rows.extend(d_rows)
        summary.append(d_summary)

    out_dir: Path = args.out_dir
    out_dir.mkdir(parents=True, exist_ok=True)
    rows_path = out_dir / "gene_steps.tsv"
    summary_path = out_dir / "gene_steps_summary.tsv"
    if partial and rows_path.exists() and summary_path.exists():
        rows = merge_by_slug(ts.read_tsv(rows_path), rows, slugs)
        summary_out = merge_by_slug(ts.read_tsv(summary_path), summary, slugs)
    else:
        summary_out = summary
    ts.write_tsv(rows_path, COLUMNS, rows)
    ts.write_tsv(summary_path, SUMMARY, summary_out)
    print("\t".join(SUMMARY))
    for s in summary:
        print("\t".join(s[c] for c in SUMMARY))
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1:]))
