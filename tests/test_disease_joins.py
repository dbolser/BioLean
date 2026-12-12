"""G3.8: the joins of checklist genes and treatments to a disease model."""
from __future__ import annotations

import csv
import json
import sys
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(REPO_ROOT / "scripts" / "diseases"))

from chembl_mechanisms import rows_for  # noqa: E402
from render_joins import render  # noqa: E402

LINKS = REPO_ROOT / "data/evidence/parkinsons_join_links.json"


def test_rows_for_pools_salt_forms_and_keeps_drugs_without_a_target() -> None:
    mech = [
        {"action_type": "INHIBITOR", "target_chembl_id": "CHEMBL2039", "mechanism_of_action": "MAO-B inhibitor",
         "mechanism_refs": [{"ref_type": "PubMed", "ref_id": "22"}, {"ref_type": "FDA", "ref_id": "x.pdf"}]},
        {"action_type": "INHIBITOR", "target_chembl_id": "CHEMBL2039", "mechanism_of_action": "MAO-B inhibitor",
         "mechanism_refs": [{"ref_type": "PubMed", "ref_id": "3"}]},
    ]  # fmt: skip
    rows = rows_for("CHEMBL1", "DRUG", mech)
    assert len(rows) == 1
    assert rows[0]["pubmed_refs"] == "3; 22" and rows[0]["other_refs"] == "FDA:x.pdf"
    assert rows_for("CHEMBL2", "NONE", [])[0]["target_chembl_id"] == ""


def test_render_joins(tmp_path: Path) -> None:
    links = {
        "lean": {"namespace": "N"},
        "links": [
            {"id": "G-A", "checklist": "genes", "lean": {"name": "gene_A", "claim": ".effect g_A .pos (.process p)"}},
            {"id": "G-B", "checklist": "genes", "lean": {"name": "gene_B", "claim": ".effect g_B .neg (.process p)"}},
            {"id": "T-x", "checklist": "treatments", "lean": {"name": "drug_x", "claim": ".effect x .neg (.process p)"}},
            {"id": "T-y", "checklist": "treatments", "lean": {"name": "drug_y", "claim": ".effect y .neg (.amount x)"}},
            {"id": "T-z", "checklist": "treatments", "lean": {"name": "drug_z", "claim": ".effect z .pos (.amount w)"}},
        ],
    }  # fmt: skip
    lp, sp = tmp_path / "links.json", tmp_path / "S.lean"
    lp.write_text(json.dumps(links), encoding="utf-8")
    sp.write_text("".join(f"def {n} : Statement where\n" for n in ("gene_A", "drug_x", "drug_y", "drug_z")), encoding="utf-8")
    out = render(lp, sp)
    assert "def join_gene_A : Derivation (.effect g_A .pos (.process p)) := lit gene_A" in out
    assert "def join_gene_B" not in out and "-- gene_B: no statement, no join." in out
    # A treatment stated directly on its target gets no derivation; one acting through another drug does.
    assert "def join_drug_x" not in out
    assert "def join_drug_y : Derivation (.effect y .pos (.process p)) :=\n  viaAmount (lit drug_y) (lit drug_x)" in out
    assert "def join_drug_z" not in out


def test_parkinsons_join_links_name_checklist_items() -> None:
    links = json.loads(LINKS.read_text(encoding="utf-8"))["links"]
    assert len({k["id"] for k in links}) == len(links)
    for kind, column in (("genes", "hgnc_id"), ("treatments", "parent_molecule_chembl_id")):
        with (REPO_ROOT / "data/diseases/checklists/parkinsons" / f"{kind}.tsv").open(encoding="utf-8") as f:
            ids = {r[column] for r in csv.DictReader(f, delimiter="\t")}
        ours = [k["item_id"] for k in links if k["checklist"] == kind]
        assert ours and set(ours) <= ids, kind
