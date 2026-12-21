"""G3.40: the small-disease source survey agrees with the checklists on disk and the lists it reads."""

from __future__ import annotations

import csv
from pathlib import Path

DISEASES = Path(__file__).resolve().parents[1] / "data" / "diseases"
KINDS = ("symptoms", "genes", "treatments", "steps")


def rows(name: str) -> list[dict[str, str]]:
    with (DISEASES / name).open(encoding="utf-8") as f:
        return list(csv.DictReader(f, delimiter="\t"))


def test_survey_covers_the_small_list_and_matches_the_checklists() -> None:
    survey = rows("small_sources.tsv")
    assert [r["slug"] for r in survey] == [r["slug"] for r in rows("small.tsv")]
    on_disk = {p.name for p in (DISEASES / "checklists").iterdir()}
    for r in survey:
        assert (r["has_checklist"] == "yes") == (r["slug"] in on_disk), r["slug"]
        assert (r["all_four"] == "yes") == all(r[f"{k}_status"] == "imported" for k in KINDS), r["slug"]
        if r["has_checklist"] == "yes":
            for k in KINDS:
                n = len(rows(f"checklists/{r['slug']}/{k}.tsv"))
                assert (n > 0) == (r[f"{k}_status"] == "imported"), (r["slug"], k)


def test_a_small_disease_without_a_checklist_has_no_approved_drug() -> None:
    """build_disease_data.py writes small checklists only for diseases with an approved ChEMBL drug (G3.12b)."""
    for r in rows("small_sources.tsv"):
        if r["has_checklist"] == "no":
            assert r["treatments_status"] == "no_good_import", r["slug"]


def test_swap_pool_is_off_the_lists_and_has_all_four() -> None:
    listed = {r["mondo_id"] for name in ("small.tsv", "large.tsv") for r in rows(name)}
    pool = rows("small_swap_pool.tsv")
    assert pool
    for r in pool:
        assert r["mondo_id"] not in listed, r["slug"]
        assert r["all_four"] == "yes" and r["dismech_file"] and ";" not in r["causal_gene"], r["slug"]
