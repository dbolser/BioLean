"""G3.21a-d-i-t-d: MGI knockout phenotypes as gene-to-symptom seeds (`mouse_phenotypes.py`)."""
from __future__ import annotations

import csv
import sys
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(REPO_ROOT / "scripts" / "diseases"))

import mouse_phenotypes as mp  # noqa: E402

JOINS = REPO_ROOT / "data/diseases/joins"


def write(path: Path, text: str) -> Path:
    path.write_text(text, encoding="utf-8")
    return path


def test_mapping_keeps_exact_matches_either_direction(tmp_path: Path) -> None:
    upheno = write(tmp_path / "u.tsv", "# meta\nsubject_id\tpredicate_id\tobject_id\n"
                   "MP:1\tsemapv:crossSpeciesExactMatch\tHP:1\nHP:2\tsemapv:crossSpeciesExactMatch\tMP:2\n"
                   "MP:1\tsemapv:crossSpeciesExactMatch\tZP:9\n")  # fmt: skip
    mgi = write(tmp_path / "m.tsv", "object_id\tpredicate_id\tsubject_id\n"
                "HP:3\tskos:exactMatch\tMP:3\nHP:4\tskos:broadMatch\tMP:4\n")  # fmt: skip
    assert mp.mp_to_hp([upheno, mgi]) == {"MP:1": {"HP:1"}, "MP:2": {"HP:2"}, "MP:3": {"HP:3"}}


def test_only_all_knockout_genotypes_count(tmp_path: Path) -> None:
    alleles = write(tmp_path / "a.rpt", "MGI:a1\tx\tx\tTargeted\tNull/knockout|Reporter\n"
                    "MGI:a2\tx\tx\tTargeted\tConditional ready\n")  # fmt: skip
    pheno = write(tmp_path / "g.rpt", "g\tA\tMGI:a1\tbg\tMP:1\t111\tMGI:m1\tMGI:g1\n"
                  "g\tA|B\tMGI:a1|MGI:a2\tbg\tMP:2\t222\tMGI:m1\tMGI:g2\n"
                  "g\tC\tMGI:a1\tbg\tMP:3\t\tMGI:m2\tMGI:g3\n")  # fmt: skip
    ko = mp.knockout_phenotypes(pheno, mp.knockout_alleles(alleles), {"MGI:m1"})
    assert {m: dict(v) for m, v in ko.items()} == {"MGI:m1": {"MP:1": {"111"}}}


def test_a_hit_is_subsumption_all_the_way() -> None:
    mp_up = mp.closure({"MP:leaf": ["MP:mid"], "MP:mid": ["MP:root"]})
    hp_up = mp.closure({"HP:narrow": ["HP:sign"], "HP:sign": ["HP:broad"]})
    mapping = {"MP:mid": {"HP:narrow"}, "MP:root": {"HP:broad"}}
    # leaf is a kind of mid = HP:narrow, a kind of HP:sign: a hit; HP:broad is above the sign, so root is no evidence.
    assert mp.shown_symptoms("MP:leaf", {"HP:sign"}, mp_up, hp_up, mapping) == {"HP:sign"}
    assert mp.shown_symptoms("MP:leaf", {"HP:sign"}, mp_up, hp_up, mapping, climb=False) == set()
    assert mp.shown_symptoms("MP:root", {"HP:sign"}, mp_up, hp_up, mapping) == set()


def test_committed_counts_are_nested_and_match_rows() -> None:
    with (JOINS / "mouse_phenotype_seeds.tsv").open(encoding="utf-8") as f:
        rows = list(csv.DictReader(f, delimiter="\t"))
    with (JOINS / "mouse_phenotype_seeds_summary.tsv").open(encoding="utf-8") as f:
        summary = list(csv.DictReader(f, delimiter="\t"))
    for s in summary:
        n = {k: int(v) for k, v in s.items() if k != "slug"}
        assert n["genes"] >= n["unjoined"] >= n["unjoined_with_ortholog"] >= n["unjoined_with_knockout"]
        assert n["unjoined_with_knockout"] >= n["unjoined_hit"] >= n["unjoined_hit_exact"]
        assert n["unjoined"] >= n["unplaced"] >= n["unplaced_hit"] and n["unjoined_hit"] >= n["unplaced_hit"]
        d = [r for r in rows if r["slug"] == s["slug"]]
        assert len(d) == n["pairs"] and len({r["gene"] for r in d}) == n["unjoined_hit"]
        assert len({r["hpo_id"] for r in d}) == n["symptoms_hit"] <= n["symptoms"]
