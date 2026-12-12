"""Print G1: the share of AQA 7402 knowledge rows whose Lean claims all compile and, read back in
English, say the whole row.

A row is covered when (a) it has mapped claims (`data/alevel/mapping.tsv`), (b) every one of them
is a statement in the default Lean build, and (c) the saved judge verdict
(`data/alevel/judge/verdicts.tsv`, written by `judge.py`) is "yes" for exactly the paraphrase and
read-backs the judge saw. A verdict whose input has since changed is stale and does not count;
rerun `judge.py run` to refresh it. No model is called here.

A heading row (its paraphrase names a topic and does not state the biology; `facts.py`) is judged
against its pinned required facts in `data/alevel/required_facts.tsv` when it has them, and counts
as whole only when every fact is stated. Heading rows with no pinned facts yet are judged as plain
rows, where the judge supplies the expected content itself; the count of those is printed.

Knowledge rows are `fact`, `process` and `quantity`. Dan has not yet decided whether skills and
maths rows join the denominator, so they are printed separately, with all AQA rows and with OCR A
(a check we do not tune to).

Usage:
    uv run python scripts/coverage/g1.py [--json]
"""
from __future__ import annotations

import argparse
import collections
import json
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import facts
import judge

VERDICTS_TSV = judge.JUDGE_DIR / "verdicts.tsv"
OUTCOMES = ("whole", "part", "none", "no claims", "stale")
SCOPES = (
    ("AQA knowledge rows (G1)", "AQA", judge.KNOWLEDGE_KINDS),
    ("AQA all rows", "AQA", None),
    ("AQA skill/practical rows", "AQA", ("skill/practical",)),
    ("AQA maths rows", "AQA", ("maths",)),
    ("OCR A knowledge rows (check)", "OCR", judge.KNOWLEDGE_KINDS),
)


def outcome(row: judge.Row, verdicts: dict) -> str:
    if not judge.claims_compile(row):
        return "no claims"
    v = verdicts.get(row.key)
    if v is None or v["input_sha256"] != judge.input_sha256(row):
        return "stale"
    return {"yes": "whole", "partly": "part", "no": "none"}[v["verdict"]]


def counts(verdicts_path: pathlib.Path = VERDICTS_TSV) -> dict[str, dict]:
    rows = judge.load_rows()
    verdicts = judge.load_verdicts(verdicts_path)
    out: dict[str, dict] = {}
    for name, board, kinds in SCOPES:
        sel = [r for r in rows if r.board == board and (kinds is None or r.kind in kinds)]
        c = collections.Counter(outcome(r, verdicts) for r in sel)
        out[name] = {"rows": len(sel), **{o: c[o] for o in OUTCOMES}}
        out[name]["share"] = c["whole"] / len(sel) if sel else 0.0
    models = sorted({v["model"] for v in verdicts.values()})
    head = facts.summary("AQA")
    pinned = [r for r in rows if r.facts and outcome(r, verdicts) in ("whole", "part", "none")]
    out["_meta"] = {
        "verdicts": str(verdicts_path.relative_to(judge.ROOT)),
        "judge_models": models,
        "heading_rows": sum(s["headings"] for s in head.values()),
        "heading_rows_pinned": sum(s["pinned"] for s in head.values()),
        "required_facts": sum(s["facts"] for s in head.values()),
        "pinned_rows_judged": len(pinned),
        "facts_judged": sum(len(r.facts) for r in pinned),
        "split_votes": sum(r.board == "AQA" and r.kind in judge.KNOWLEDGE_KINDS and r.key in verdicts
                           and len(set((verdicts[r.key].get("draw_verdicts") or "").split(";"))) > 1 for r in rows),
        "tiebreaks": sum(r.board == "AQA" and r.kind in judge.KNOWLEDGE_KINDS and bool(verdicts.get(r.key, {}).get("tiebreak"))
                         for r in rows),
        "facts_stated": sum(len([f for f in (verdicts[r.key].get("facts_stated") or "").split(";") if f]) for r in pinned),
    }
    return out


def main(argv: list[str] | None = None) -> None:
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("--json", action="store_true", help="print the counts as JSON")
    args = p.parse_args(argv)
    res = counts()
    if args.json:
        print(json.dumps(res, indent=2))
        return
    meta = res.pop("_meta")
    g1 = res["AQA knowledge rows (G1)"]
    print(
        f"G1 = {100 * g1['share']:.1f} percent: {g1['whole']} of {g1['rows']} AQA 7402 knowledge rows "
        f"are said whole by their compiled Lean claims, read back in English."
    )
    print(f"Judge: {', '.join(meta['judge_models']) or 'none'} ({meta['verdicts']}).")
    print(
        f"Heading rows: {meta['heading_rows']} of {g1['rows']} name a topic without stating it; "
        f"{meta['heading_rows_pinned']} have pinned required facts ({meta['required_facts']} facts). "
        f"Of the {meta['pinned_rows_judged']} pinned rows with claims, {meta['facts_stated']} of "
        f"{meta['facts_judged']} facts are stated."
    )
    print(f"Each verdict is the vote of up to {judge.DRAWS} judge draws; on {meta['split_votes']} of G1's rows the "
          f"draws disagreed, and on {meta['tiebreaks']} of them they split on whole, so one {judge.TIEBREAK} draw "
          "settled the row.")
    print()
    print("whole: the read-back says the whole row; part: some of it; none: none of it;")
    print("no claims: no claim is mapped to the row, or a mapped claim does not compile;")
    print("stale: the row or its claims changed since it was judged.")
    print()
    head = f"{'scope':<30}{'rows':>6}" + "".join(f"{o:>11}" for o in OUTCOMES) + f"{'whole %':>9}"
    print(head)
    for name, c in res.items():
        print(f"{name:<30}{c['rows']:>6}" + "".join(f"{c[o]:>11}" for o in OUTCOMES) + f"{100 * c['share']:>8.1f}%")
    stale = res["AQA all rows"]["stale"] + res["OCR A knowledge rows (check)"]["stale"]
    if stale:
        print(f"\n{stale} stale verdicts: rerun `uv run python scripts/coverage/judge.py run --model haiku "
              f"--out {meta['verdicts']}`.", file=sys.stderr)


if __name__ == "__main__":
    main()
