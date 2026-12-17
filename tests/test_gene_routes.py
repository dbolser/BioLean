"""G3.17k: other routes from a checklist gene to a step, and the evidence that puts a gene on the checklist."""
from __future__ import annotations

import csv
import sys
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(REPO_ROOT / "scripts" / "diseases"))

import gene_routes as gr  # noqa: E402
import gene_sources as gsrc  # noqa: E402

JOINS = REPO_ROOT / "data/diseases/joins"


def read(path: Path) -> list[dict[str, str]]:
    with path.open(encoding="utf-8") as f:
        return list(csv.DictReader(f, delimiter="\t"))


def test_placed_returns_the_steps_a_term_reaches() -> None:
    reach = {"GO:a": {"GO:a": "part", "GO:top": "part"}, "GO:b": {"GO:b": "part"}}.get
    step_go = {"1": ["GO:top"], "2": ["GO:b", "GO:zzz"], "3": []}
    assert gr.placed(["GO:a"], step_go, reach) == {"1"}
    assert gr.placed(["GO:a", "GO:b"], step_go, reach) == {"1", "2"}
    assert gr.placed([], step_go, reach) == set()


def test_summarise_counts_new_routes_only_on_genes_without_a_link() -> None:
    base = dict.fromkeys(gr.ROUTES, "no") | {"any_curated_process": "yes"}
    rows = [base | {"linked": "yes", "curated": "yes"},
            base | {"linked": "no", "reactome": "yes"},
            base | {"linked": "no", "curated": "yes", "iea": "yes"},  # curated already: not new
            base | {"linked": "no", "broad": "yes", "any_curated_process": "no"}]  # broad is not a strict route
    s = gr.summarise("x", rows)
    assert (s["genes"], s["linked"], s["not_linked"]) == ("4", "1", "3")
    assert (s["curated"], s["strict_any"], s["new_on_not_linked"], s["no_curated_process"]) == ("2", "3", "1", "1")


def test_curated_route_is_gene_steps_baseline() -> None:
    baseline = {s["slug"]: s["joined_curated"] for s in read(JOINS / "gene_steps_summary.tsv")}
    for s in read(JOINS / "gene_routes_summary.tsv"):
        assert s["curated"] == baseline[s["slug"]], s["slug"]
        assert int(s["strict_any"]) >= int(s["curated"])


def test_type_2_diabetes_numbers() -> None:
    s = next(s for s in read(JOINS / "gene_routes_summary.tsv") if s["slug"] == "type_2_diabetes")
    assert (s["genes"], s["not_linked"], s["curated"], s["new_on_not_linked"]) == ("243", "207", "43", "3")
    rows = [r for r in read(JOINS / "gene_sources.tsv") if r["slug"] == "type_2_diabetes"]
    routes = {(r["slug"], r["gene"]): r for r in read(JOINS / "gene_routes.tsv")}
    n = gsrc.split(rows, routes)
    assert (n["genes"], n["gene_level"], n["gene_level_curated"], n["gwas_only"], n["gwas_only_curated"]) == (
        243, 27, 16, 216, 27)


def test_gene_level_flag_follows_the_sources() -> None:
    for r in read(JOINS / "gene_sources.tsv"):
        assert (r["gene_level"] == "yes") == bool(set(r["sources"].split("; ")) & gsrc.GENE_LEVEL), r["gene"]


# G3.17v: Reactome reactions as gene seeds


def test_reaction_pmids_keeps_human_numeric_pairs(monkeypatch) -> None:
    import reactome_gene_seed as rgs  # noqa: E402

    lines = ["R-HSA-1\t111\n", "R-HSA-1\t222\n", "R-RNO-9\t333\n", "R-HSA-2\t-\n", "junk\n"]
    monkeypatch.setattr(rgs.bl, "fetch", lambda key: type("P", (), {"open": lambda self, encoding=None: iter(lines)})())
    out = rgs.reaction_pmids()
    assert out == {"R-HSA-1": ["111", "222"]}  # mouse rows and the '-' placeholder dropped


def test_reactome_to_go_maps_events_to_current_go_ids(monkeypatch) -> None:
    import reactome_gene_seed as rgs  # noqa: E402

    lines = [
        "! header\n",
        "Reactome:R-HSA-1 > GO:some function ; GO:0000001\n",
        "Reactome:R-HSA-1 > GO:other ; GO:0000002\n",
    ]
    monkeypatch.setattr(rgs.bl, "fetch", lambda key: type("P", (), {"open": lambda self, encoding=None: iter(lines)})())
    out = rgs.reactome_to_go({"GO:0000001": "GO:0000003"})
    assert out == {"R-HSA-1": {"GO:0000003", "GO:0000002"}}  # alias applied, both GO ids kept
