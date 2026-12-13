"""G3.8d: checklist genes joined to disease steps through GO, and trial seed queries."""
from __future__ import annotations

import csv
import json
import sys
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(REPO_ROOT / "scripts" / "diseases"))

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


def test_ra_go_placed_gene_links_carry_their_go_seed_papers() -> None:
    links = json.loads((REPO_ROOT / "data/evidence/rheumatoid_arthritis_join_links.json").read_text(encoding="utf-8"))
    seeds = {}
    for r in read(JOINS / "gene_steps.tsv"):
        if r["slug"] == "rheumatoid_arthritis" and r["pmids"]:
            seeds.setdefault(r["gene"], set()).update(r["pmids"].split("; "))
    go_placed = [k for k in links["links"] if k.get("go_step")]
    # 10 from G3.8d (all with GO experimental seeds) + 12 from G3.8f (8 new genes + 4 second-step links)
    assert len(go_placed) == 22
    g38d = [k for k in go_placed[:10]]
    for k in g38d:
        assert set(k["seed_pmids"]) <= seeds[k["item_label"]]
    for k in go_placed[10:]:
        if k.get("seed_pmids"):
            assert all(p.isdigit() for p in k["seed_pmids"])


def test_trial_query() -> None:
    q = query("Ibuprofen", "rheumatoid arthritis", ["pain"], True)
    assert '(TITLE_ABS:"Ibuprofen") AND (TITLE_ABS:"rheumatoid arthritis") AND (TITLE_ABS:"pain")' in q
    assert 'PUB_TYPE:"Randomized Controlled Trial"' in q
    assert "PUB_TYPE" not in query("x", "y", [], False)
