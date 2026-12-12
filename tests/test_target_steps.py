"""G3.12: ChEMBL targets joined to disease steps through GO and Reactome."""
from __future__ import annotations

import csv
import json
import sys
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(REPO_ROOT / "scripts" / "diseases"))

from chembl_mechanisms import mondo_mesh, target_row  # noqa: E402
from target_steps import reached, step_terms  # noqa: E402

JOINS = REPO_ROOT / "data/diseases/joins"


def read(path: Path) -> list[dict[str, str]]:
    with path.open(encoding="utf-8") as f:
        return list(csv.DictReader(f, delimiter="\t"))


def test_reached_part_before_regulates() -> None:
    up = {"A": {"B"}, "B": {"C"}, "C": set(), "R": {"S"}, "S": set(), "T": set()}
    reg = {"A": set(), "B": {"T"}, "C": set(), "R": set(), "S": set(), "T": set()}
    r = reached("A", up, reg, {})
    assert r == {"A": "part", "B": "part", "C": "part", "T": "regulates"}
    assert "S" not in r


def test_step_terms_and_target_row(tmp_path: Path) -> None:
    assert step_terms({"biological_processes": "GO:1|a b; GO:2|c"}) == ["GO:1", "GO:2"]
    assert step_terms({"biological_processes": ""}) == []
    t = {"target_chembl_id": "CHEMBL217", "pref_name": "D2", "target_type": "SINGLE PROTEIN", "organism": "Homo sapiens",
         "tax_id": 9606, "target_components": [{"accession": "P14416", "target_component_synonyms": [
             {"syn_type": "GENE_SYMBOL", "component_synonym": "DRD2"}, {"syn_type": "UNIPROT", "component_synonym": "x"}]}]}
    assert target_row(t)["genes"] == "DRD2" and target_row(t)["accessions"] == "P14416"
    obo = tmp_path / "m.obo"
    obo.write_text('[Term]\nid: MONDO:1\nxref: MESH:D1 {source="MONDO:equivalentTo"}\nxref: MESH:D2 {source="MONDO:relatedTo"}\n')
    assert mondo_mesh(obo, {"MONDO:1"}) == {"MONDO:1": ["MESH:D1"]}


def test_every_disease_with_steps_has_mechanisms_and_a_summary_row() -> None:
    summary = {r["slug"]: r for r in read(JOINS / "chembl_target_steps_summary.tsv")}
    checklists = json.loads((REPO_ROOT / "data/diseases/manifest.json").read_text(encoding="utf-8"))["checklists"]
    with_steps = [slug for slug, c in checklists.items() if c["steps"]["status"] == "imported"]
    assert {r["slug"] for r in read(REPO_ROOT / "data/diseases/large.tsv")} <= set(with_steps)
    assert sorted(summary) == sorted(with_steps)
    for slug in with_steps:
        assert (JOINS / f"{slug}_treatment_mechanisms.tsv").exists()
        s = summary[slug]
        n = [int(s[k]) for k in ("treatments", "with_target", "with_human_target", "joined", "joined_curated_part")]
        assert n[0] >= n[1] >= n[2] >= n[3] >= n[4] >= 0


def test_parkinsons_levodopa_targets_reach_a_dopamine_step() -> None:
    rows = [r for r in read(JOINS / "chembl_target_steps.tsv") if r["slug"] == "parkinsons"]
    assert any(r["molecule_name"] == "PRAMIPEXOLE" and "dopamin" in r["step_name"].lower() for r in rows)
