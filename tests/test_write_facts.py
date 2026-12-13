"""The fact-writing trial (task G1.13a): prompts, inputs and the recorded results. No model is called."""
from __future__ import annotations

import collections
import pathlib
import sys

import pytest

ROOT = pathlib.Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts/coverage"))
import facts as facts_mod  # noqa: E402
import write_facts as wf  # noqa: E402

TRIALS = ROOT / "data/alevel/trials"
def pinned_31() -> dict:
    """The hand-written facts of section 3.1, which the G1.13a and G1.13a2 trials were scored against."""
    return {k: v for k, v in facts_mod.load_facts().items() if facts_mod.section(k[1]) == "3.1"}


ROW = {"board": "AQA", "spec_id": "3.1.4.2-4", "topic": "3.1.4 Protein structure and enzymes",
       "paraphrase": "Why enzymes are specific."}  # fmt: skip


def test_prompts_carry_the_rules_and_no_pinned_facts() -> None:
    pinned = {f for v in facts_mod.load_facts().values() for _, f in v}
    for atomic in (False, True):
        for prompt in (wf.write_prompt(atomic), wf.prune_prompt(atomic), wf.merge_prompt(atomic)):
            assert (f"Usually {wf.MAX_FACTS} or fewer" in prompt and "Atomic:" in prompt) == atomic
            assert (f"At most {wf.MAX_FACTS} facts" in prompt) != atomic
            assert not any(f in prompt for f in pinned)


def test_trial_files_record_their_prompt_version() -> None:
    for p in sorted(TRIALS.glob("3.1-*.tsv")):
        rows = wf.read_tsv(p)
        if rows and "prompt_version" in rows[0]:
            assert {r["prompt_version"][-2:] for r in rows} == {"v2" if "-atomic-" in p.name else "v1"}, p.name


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
    ("3.1-merged-opus", "haiku2", 86, 8, 64),  # second Haiku pass, run in G1.13a2
    ("3.1-xfold-written-sonnet", "haiku", 88, 9, 56),
    ("3.1-xfold-written-opus", "haiku", 88, 8, 60),
    ("3.1-xfold-pruned-opus", "haiku", 89, 9, 59),
    ("3.1-xfold-merged-opus", "haiku", 85, 8, 65),
    # G1.13a2: atomic-fact prompts (v2), the merge route run twice; "haiku2" is a second Haiku pass on the same list
    ("3.1-atomic-r1-written-sonnet", "haiku", 113, 16, 57),
    ("3.1-atomic-r1-written-opus", "haiku", 120, 14, 56),
    ("3.1-atomic-r1-merged-opus", "haiku", 123, 17, 58),
    ("3.1-atomic-r1-merged-opus", "haiku2", 123, 17, 60),
    ("3.1-atomic-r2-written-sonnet", "haiku", 112, 15, 59),
    ("3.1-atomic-r2-written-opus", "haiku", 131, 19, 58),
    ("3.1-atomic-r2-merged-opus", "haiku", 128, 19, 60),
    ("3.1-atomic-r2-merged-opus", "haiku2", 128, 19, 59),
]


@pytest.mark.parametrize(("draft", "judge", "n_facts", "most", "stated"), RECORDED)
def test_recorded_trial_results(draft: str, judge: str, n_facts: int, most: int, stated: int) -> None:
    res = wf.summarise(TRIALS / f"{draft}.tsv", TRIALS / f"{draft}-score-{judge}.tsv")
    assert (res["rows"], res["facts"], res["max_per_row"], res["pinned"], res["stated"]) == (12, n_facts, most, 73, stated)


def test_trial_files_are_well_formed() -> None:
    pinned = pinned_31()
    for p in sorted(TRIALS.glob("3.1-*.tsv")):
        if p.stem.endswith(("-notes", "-offrow", "-misses")) or "-score-" in p.stem or "-reverse-" in p.stem:
            continue
        draft = wf.load_draft(p)
        assert set(draft) == set(pinned), p.name  # the 12 rows of section 3.1, no more
        for rows in draft.values():
            assert [r["fact_id"] for r in rows] == [f"F{i}" for i in range(1, len(rows) + 1)], p.name
            assert all(r["fact"].strip() for r in rows)


@pytest.mark.parametrize(("run", "rows_over", "reverse"), [(1, 8, (72, 123)), (2, 8, (72, 128))])
def test_atomic_runs_fail_the_go_bar(run: int, rows_over: int, reverse: tuple[int, int]) -> None:
    """G1.13a2's bar: 90 percent of the 73 pinned facts and no row over 1.5 times its pinned count.
    Both runs miss both parts. Reverse: how many of the draft's facts the pinned list states."""
    name = f"3.1-atomic-r{run}-merged-opus"
    res = wf.summarise(TRIALS / f"{name}.tsv", TRIALS / f"{name}-score-haiku.tsv")
    assert res["share"] < 0.9 and res["rows_over"] == rows_over
    rev = wf.read_tsv(TRIALS / f"{name}-reverse-haiku.tsv")
    assert (sum(int(r["stated"]) for r in rev), sum(int(r["pinned"]) for r in rev)) == reverse


@pytest.mark.parametrize(("run", "off_row", "verdicts"), [
    (1, (4, 0, 0), {"close-call": 12, "really-missing": 3}),
    (2, (2, 1, 1), {"close-call": 10, "really-missing": 2, "judge-wrong": 1}),
])  # fmt: skip
def test_atomic_runs_read_by_hand(run: int, off_row: tuple[int, int, int], verdicts: dict[str, int]) -> None:
    """Two readers labelled every merged fact (a strict one and a teacher); off_row is (strict,
    teacher, both). A third reader checked each pinned fact the Haiku judge marked as missed."""
    labels = wf.read_tsv(TRIALS / f"3.1-atomic-r{run}-merged-opus-offrow.tsv")
    strict, teacher = ({i for i, r in enumerate(labels) if r[col] != "on-row"} for col in ("strict", "teacher"))
    assert (len(strict), len(teacher), len(strict & teacher)) == off_row
    draft = wf.read_tsv(TRIALS / f"3.1-atomic-r{run}-merged-opus.tsv")
    assert [(r["spec_id"], r["fact_id"]) for r in labels] == [(r["spec_id"], r["fact_id"]) for r in draft]
    misses = wf.read_tsv(TRIALS / f"3.1-atomic-r{run}-merged-opus-misses.tsv")
    score = wf.read_tsv(TRIALS / f"3.1-atomic-r{run}-merged-opus-score-haiku.tsv")
    stated = {(r["spec_id"], f) for r in score for f in r["facts_stated"].split(";") if f}
    pinned = {(spec_id, fid) for (_, spec_id), facts in pinned_31().items() for fid, _ in facts}
    assert {(r["spec_id"], r["fact_id"]) for r in misses} == pinned - stated  # every miss checked, no more
    assert collections.Counter(r["verdict"] for r in misses) == verdicts


def test_write_with_pending_records_calls_then_reads_answers(tmp_path, monkeypatch) -> None:
    """With `--pending` no model runs: the calls are written for subagents, no list is written until every row is
    answered, and a rerun after `fill` reads the cached answers (G1.13b, when the CLI could not log in)."""
    from biolean.model_calls import ModelCalls, fill

    def no_cli(*_):
        raise AssertionError("no model may run in pending mode")

    monkeypatch.setattr(wf, "MODEL", ModelCalls(tmp_path / "cache", "test", run=no_cli))
    monkeypatch.setattr(wf.judge, "board_wording", lambda: (set(), set()))  # the git-ignored source is optional
    out, pend = tmp_path / "out.tsv", tmp_path / "pending.json"
    argv = ["write", "--section", "3.2", "--model", "claude-sonnet-5-5", "--out", str(out), "--pending", str(pend)]
    wf.main(argv)
    calls = wf.json.loads(pend.read_text())
    assert len(calls) == 20 and not out.exists()
    answers = tmp_path / "answers.json"
    answers.write_text(wf.json.dumps([{"key": c["key"], "answer": {"facts": [f"Fact {c['key']} one.", "Fact two."]}}
                                      for c in calls]))  # fmt: skip
    assert fill(pend, answers, "claude-sonnet-5-5") == 20
    wf.MODEL.calls = None
    wf.main(argv)
    rows = wf.read_tsv(out)
    assert len(rows) == 40 and {r["model"] for r in rows} == {"claude-sonnet-5-5 (agent)"}
