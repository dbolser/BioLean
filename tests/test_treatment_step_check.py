"""G3.20: the ChEMBL target route's step against the step a person picked for each joined treatment."""
from __future__ import annotations

import sys
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(REPO_ROOT / "scripts" / "diseases"))

import treatment_step_check as tsc  # noqa: E402

HUMAN = {"tax_id": "9606", "target_type": "SINGLE PROTEIN"}


def route(step: str, relation: str = "part", evidence: str = "IDA", proteins: str = "10") -> dict[str, str]:
    return {"step_index": step, "relation": relation, "evidence": evidence, "step_go_proteins": proteins}


def test_hand_steps_from_field_then_target_text_then_lean_symbol() -> None:
    names = {"factorviiideficiency": "1"}
    assert tsc.hand_steps({"dismech_step": "2"}, names) == {"2"}
    assert tsc.hand_steps({"target": "Mucus Plugging (step 6)"}, names) == {"6"}
    assert tsc.hand_steps({"target": "x (steps 3 and 12)"}, names) == {"3", "12"}
    assert tsc.hand_steps({"target": "s", "lean": {"claim": ".effect d .neg (.phenotype s_factorVIIIDeficiency)"}}, names) == {"1"}
    assert tsc.hand_steps({"target": "Arthralgia", "lean": {"claim": ".effect d .neg (.phenotype arthralgia)"}}, names) == set()


def test_first_pick_part_then_curated_then_narrowest() -> None:
    assert tsc.first_pick([]) == ""
    assert tsc.first_pick([route("1", "regulates", proteins="1"), route("2", proteins="90")]) == "2"
    assert tsc.first_pick([route("1", evidence="IEA", proteins="1"), route("2", proteins="90")]) == "2"
    assert tsc.first_pick([route("3", proteins="50"), route("4", proteins="7")]) == "4"


def test_classify_names_the_first_reason_the_route_fails() -> None:
    assert tsc.classify(set(), "2", {"2"}, [HUMAN]) == "hand_not_a_step"
    assert tsc.classify({"2"}, "2", {"2", "5"}, [HUMAN]) == "agree"
    assert tsc.classify({"5"}, "2", {"2", "5"}, [HUMAN]) == "in_set"
    assert tsc.classify({"7"}, "2", {"2", "5"}, [HUMAN]) == "other_step"
    assert tsc.classify({"7"}, "", set(), []) == "no_mechanism"
    assert tsc.classify({"7"}, "", set(), [{"tax_id": "5833", "target_type": "SINGLE PROTEIN"}]) == "pathogen_target"
    assert tsc.classify({"7"}, "", set(), [{"tax_id": "9606", "target_type": "SMALL MOLECULE"}]) == "non_protein_target"
    assert tsc.classify({"7"}, "", set(), [HUMAN]) == "no_go_route"


def test_written_table_is_consistent() -> None:
    rows = tsc.read(tsc.OUT)
    assert len(rows) >= 194
    by_drug = {(r["slug"], r["drug"]): r for r in rows}
    for r in rows:
        assert r["result"] in tsc.RESULTS
        hand, reached = set(r["hand_steps"].split("; ")) - {""}, set(r["route_steps"].split("; ")) - {""}
        assert (r["result"] == "agree") == (bool(hand) and r["first_pick"] in hand)
        assert (r["result"] == "hand_not_a_step") == (not hand)
        if r["result"] in ("no_go_route", "pathogen_target", "non_protein_target", "no_mechanism"):
            assert not reached
    # The sample rows recorded in docs/g3-joins.md (G3.20).
    assert by_drug["cystic_fibrosis", "IVACAFTOR"]["result"] == "agree"
    assert by_drug["fabry_disease", "MIGALASTAT"]["result"] == "agree"
    assert by_drug["cystinosis", "CYSTEAMINE"]["result"] == "non_protein_target"
    assert by_drug["cystic_fibrosis", "TOBRAMYCIN"]["result"] == "pathogen_target"
    assert by_drug["atypical_hemolytic_uremic_syndrome", "ECULIZUMAB"]["result"] == "other_step"
    assert by_drug["parkinsons", "LEVODOPA"]["result"] == "in_set"
