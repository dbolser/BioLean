"""The fact-writing trial (task G1.13a): prompts, inputs and the recorded results. No model is called."""
from __future__ import annotations

import pathlib
import sys

import pytest

ROOT = pathlib.Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts/coverage"))
import facts as facts_mod  # noqa: E402
import write_facts as wf  # noqa: E402

TRIALS = ROOT / "data/alevel/trials"
ROW = {"board": "AQA", "spec_id": "3.1.4.2-4", "topic": "3.1.4 Protein structure and enzymes",
       "paraphrase": "Why enzymes are specific."}  # fmt: skip


def test_prompts_carry_the_rules_and_no_pinned_facts() -> None:
    pinned = {f for v in facts_mod.load_facts().values() for _, f in v}
    for prompt in (wf.WRITE_SYSTEM_PROMPT, wf.PRUNE_SYSTEM_PROMPT, wf.MERGE_SYSTEM_PROMPT):
        assert f"Usually {wf.MAX_FACTS} or fewer" in prompt and "Atomic:" in prompt
        assert not any(f in prompt for f in pinned)


def test_examples_prompt_replaces_the_xylem_row() -> None:
    p = wf.write_examples_prompt([("Some row.", (("F1", "Fact one."), ("F2", "Fact two.")))])
    assert "xylem" not in p.lower()
    assert 'Row: "Some row."\n1. Fact one.\n2. Fact two.' in p
    assert p.startswith(wf.WRITE_SYSTEM_PROMPT.split("An example")[0])


def test_prune_input_one_draft_or_two() -> None:
    a, b = [{"fact": "A one."}], [{"fact": "B one."}, {"fact": "B two."}]
    assert wf.prune_input(ROW, [a]).endswith("Draft facts:\n1. A one.")
    assert wf.prune_input(ROW, [a, b]).endswith("Draft A:\n1. A one.\n\nDraft B:\n1. B one.\n2. B two.")


def test_score_input_has_the_judge_layout() -> None:
    s = wf.score_input(ROW, (("F1", "Pinned."),), [{"fact": "Drafted."}])
    assert s == ("Row (AQA 3.1.4.2-4, topic 3.1.4 Protein structure and enzymes): Why enzymes are specific.\n\n"
                 "Required facts:\nF1. Pinned.\n\nClaims:\n1. Drafted.")  # fmt: skip


# The numbers recorded in docs/g1-judge.md and TODO.md: (draft, score file, facts, most in a row, stated of 73).
RECORDED = [
    ("3.1-written-sonnet", "haiku", 84, 8, 59),
    ("3.1-pruned-opus", "haiku", 83, 8, 63),
    ("3.1-pruned-opus", "opus", 83, 8, 56),
    ("3.1-written-opus", "haiku", 88, 8, 62),
    ("3.1-merged-opus", "haiku", 86, 8, 64),
    ("3.1-merged-opus", "opus", 86, 8, 59),
    ("3.1-xfold-written-sonnet", "haiku", 88, 9, 56),
    ("3.1-xfold-written-opus", "haiku", 88, 8, 60),
    ("3.1-xfold-pruned-opus", "haiku", 89, 9, 59),
    ("3.1-xfold-merged-opus", "haiku", 85, 8, 65),
]


@pytest.mark.parametrize(("draft", "judge", "n_facts", "most", "stated"), RECORDED)
def test_recorded_trial_results(draft: str, judge: str, n_facts: int, most: int, stated: int) -> None:
    res = wf.summarise(TRIALS / f"{draft}.tsv", TRIALS / f"{draft}-score-{judge}.tsv")
    assert (res["rows"], res["facts"], res["max_per_row"], res["pinned"], res["stated"]) == (12, n_facts, most, 73, stated)


def test_trial_files_are_well_formed() -> None:
    pinned = facts_mod.load_facts()
    for p in sorted(TRIALS.glob("3.1-*.tsv")):
        if p.stem.endswith("-notes") or "-score-" in p.stem or "-reverse-" in p.stem:
            continue
        draft = wf.load_draft(p)
        assert set(draft) == set(pinned), p.name  # the 12 rows of section 3.1, no more
        for rows in draft.values():
            assert [r["fact_id"] for r in rows] == [f"F{i}" for i in range(1, len(rows) + 1)], p.name
            assert all(r["fact"].strip() for r in rows)
