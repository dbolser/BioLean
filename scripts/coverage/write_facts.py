"""Draft required facts for heading rows with models, and score a draft against a pinned list.

Route (`docs/g1-judge.md`, "Finishing the other seven sections"): one model writes facts for each
heading row from our paraphrase and its own biology knowledge, a second model prunes them to
A-level depth and the row's scope (at most 8 a row; `--atomic` for one statement a fact), and the draft is checked before it is copied
into `data/alevel/required_facts.tsv`. The models see only our paraphrase and topic title: never
the board's wording, a textbook or a mark scheme, and never the pinned facts they are scored against.
They run through the `claude` CLI with no tools, so they cannot read the repository. Calls are cached
(`biolean/model_calls.py`); when the CLI cannot log in, `--pending FILE` records the uncached calls for subagents of
the same model to answer (`split`, then `fill`), and a rerun reads their answers.

`score` marks, for each row, which pinned facts the draft states, with the fact judge of
`judge.py` (its system prompt and schema): the pinned facts are the required facts and the draft's
facts are the claims. That is the blind trial of task G1.13a on section 3.1.

Usage:
    uv run python scripts/coverage/write_facts.py write --section 3.1 --model claude-sonnet-5-5 --out data/alevel/trials/3.1-written.tsv
    uv run python scripts/coverage/write_facts.py prune --model claude-opus-5-5 --draft data/alevel/trials/3.1-written.tsv --out data/alevel/trials/3.1-pruned.tsv
    uv run python scripts/coverage/write_facts.py score --model haiku --draft data/alevel/trials/3.1-pruned.tsv --out data/alevel/trials/3.1-pruned-score-haiku.tsv
    uv run python scripts/coverage/write_facts.py report data/alevel/trials/3.1-pruned.tsv data/alevel/trials/3.1-pruned-score-haiku.tsv
"""
from __future__ import annotations

import argparse
import collections
import csv
import json
import pathlib
import sys
from concurrent.futures import ThreadPoolExecutor

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import facts as facts_mod
import judge

from biolean.model_calls import ModelCalls, Pending

ROOT = facts_mod.ROOT
MAX_FACTS = 8
ATOMIC_WORDS = 20  # the length an atomic fact aims for; facts_mod.MAX_FACT_WORDS is the hard limit
MAX_RATIO = 1.5  # G1.13a2's bar: no row may have more than 1.5 times its pinned count
DRAFT_COLUMNS = ["board", "spec_id", "fact_id", "fact", "origin", "model", "prompt_version", "cost_usd"]
SCORE_COLUMNS = ["board", "spec_id", "model", "pinned", "stated", "facts_stated", "cost_usd", "reason"]

# Two prompt sets. v1 (G1.13a) caps a row at 8 facts; the models then pack 2 or 3 statements into a
# fact. "atomic" (v2, G1.13a2, `--atomic`) asks for one statement a fact and lets a row with many
# items have more than 8. Atomic lists were 1.7 times the pinned count and stated fewer pinned facts
# (58 and 60 of 73 against 64), so v1 stays the default (`docs/g1-judge.md`).
_FACT_RULE = {
    False: f"""\
- One sentence of at most {facts_mod.MAX_FACT_WORDS} words that states one true thing: a structure, \
a relation, a cause, a quantity. No instructions, no questions, no "students should".""",
    True: f"""\
- Atomic: one sentence that states one true thing: one structure, one relation, one cause or one \
quantity. Aim for {ATOMIC_WORDS} words or fewer, never more than {facts_mod.MAX_FACT_WORDS}. Do not \
chain statements with "and", "so ... and ...", "which" or a semicolon: write two facts instead. No \
instructions, no questions, no "students should".""",
}
_COUNT_RULE = {
    False: f"- At most {MAX_FACTS} facts for the row; fewer is better when they cover the row.",
    True: f"""\
- As few facts as cover the row. Usually {MAX_FACTS} or fewer; a row that names many separate items \
(several molecules, bonds or properties) may need one fact per item and so more than {MAX_FACTS}. \
Never pad a row: a fact the row does not need is a cost, not a bonus.""",
}
_XYLEM_3 = {
    False: """\
3. Lignin in the walls of xylem vessels strengthens them, so they do not collapse under the tension \
of the water column.""",
    True: "3. Lignin strengthens the walls of xylem vessels so they do not collapse under tension.",
}
_SPLIT_RULE = {
    False: "- Split a fact that states two things the row needs separately; merge two facts that say one thing.",
    True: """\
- Split a fact that chains two statements into atomic facts, but only when the row needs both; \
drop the half it does not need. Merge two facts that say one thing.""",
}
_KEEP_RULE = {
    False: f"- Keep at most {MAX_FACTS} facts.",
    True: f"- Keep as few facts as cover the row; more than {MAX_FACTS} only when the row names many separate items.",
}


def rules(atomic: bool) -> str:
    return f"""\
Rules for each fact:
{_FACT_RULE[atomic]}
- A-level depth (UK, ages 16 to 18): what a strong A-level answer states, nothing a university course \
adds (no named residues, no extra enzymes, no history beyond what the row asks).
- It stands alone: it names its own subject and never points back ("this", "these bonds", "it") to \
another fact, because each fact is checked on its own.
- Only what the row asks for. Each extra fact makes the row harder to cover; leave out true facts \
that belong to a neighbouring topic.
- Together the facts must say everything the row asks for.
{_COUNT_RULE[atomic]}
- Your own plain words, written from your biology knowledge. Do not quote or imitate an exam \
board's specification, a textbook or a mark scheme."""


def _write_head(atomic: bool) -> str:
    return f"""\
You write the required facts for one row of an A-level biology specification. The row is given in \
our own paraphrase; it names a topic or sets a task and does not state the biology itself. The \
required facts are the short list of statements that a complete A-level answer to the row must \
contain.

{rules(atomic)}

"""


def write_prompt(atomic: bool = False) -> str:
    return _write_head(atomic) + f"""\
An example of the grain wanted, for a different row ("How the structure of xylem vessels suits \
them to carry water"):
1. Xylem vessels are long tubes made of dead cells joined end to end with no end walls.
2. Xylem vessels have no cytoplasm, so water flows through them without obstruction.
{_XYLEM_3[atomic]}
4. Pits in the walls of xylem vessels let water pass sideways between neighbouring vessels.

Return the facts in a sensible teaching order."""


def write_examples_prompt(examples: list[tuple[str, tuple[tuple[str, str], ...]]], atomic: bool = False) -> str:
    """The writing prompt with pinned rows as the examples of grain in place of the xylem row:
    the route for a new section, which shows the writer a section already pinned."""
    lines = [_write_head(atomic) + "Examples of the grain wanted, from other rows of the same specification:"]
    for paraphrase, facts in examples:
        lines += ["", f'Row: "{paraphrase}"', *(f"{i}. {f}" for i, (_, f) in enumerate(facts, 1))]
    return "\n".join(lines) + "\n\nReturn the facts in a sensible teaching order."


def prune_prompt(atomic: bool = False) -> str:
    return f"""\
You review a draft list of required facts for one row of an A-level biology specification. The row \
is given in our own paraphrase; it names a topic or sets a task. The required facts are the short \
list of statements that a complete A-level answer to the row must contain. Another model wrote the \
draft from the row alone.

{rules(atomic)}

Review the draft against these rules:
- Drop a fact that goes past A-level, falls outside what the row asks, or repeats another fact.
{_SPLIT_RULE[atomic]}
- Rewrite a fact that points back to another fact, is vague, or is wrong, so that it is correct \
and stands alone.
- Add a fact only when the row plainly asks for something the draft leaves out.
{_KEEP_RULE[atomic]}

For each fact you return, say where it came from: "kept" (unchanged), "edited" (reworded, split or \
merged from the draft) or "added" (new). Give a short note on what you dropped and why."""


MERGE_NOTE = """\
Here you get two drafts for the row, written independently by two models. They overlap and each \
may hold facts the other misses. Merge them into one list under the same rules: keep each fact \
the row needs once, in its clearest form, whichever draft it came from. "kept" means unchanged \
from either draft."""


def merge_prompt(atomic: bool = False) -> str:
    return f"{prune_prompt(atomic)}\n\n{MERGE_NOTE}"


def prompt_version(step: str, atomic: bool) -> str:
    """step is write, write-examples, prune or merge: g1-<step>-v1, or -v2 for the atomic prompts."""
    return f"g1-{step}-v{2 if atomic else 1}"


WRITE_SYSTEM_PROMPT, PRUNE_SYSTEM_PROMPT, MERGE_SYSTEM_PROMPT = write_prompt(), prune_prompt(), merge_prompt()

WRITE_SCHEMA = {
    "type": "object",
    "properties": {"facts": {"type": "array", "items": {"type": "string"}}},
    "required": ["facts"],
}
PRUNE_SCHEMA = {
    "type": "object",
    "properties": {
        "facts": {
            "type": "array",
            "items": {
                "type": "object",
                "properties": {
                    "fact": {"type": "string"},
                    "origin": {"type": "string", "enum": ["kept", "edited", "added"]},
                },
                "required": ["fact", "origin"],
            },
        },
        "dropped": {"type": "string"},
    },
    "required": ["facts", "dropped"],
}


def read_tsv(path: pathlib.Path) -> list[dict[str, str]]:
    return judge.read_tsv(path)


def write_tsv(path: pathlib.Path, columns: list[str], rows: list[dict[str, str]]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", encoding="utf-8", newline="") as f:
        w = csv.DictWriter(f, columns, delimiter="\t", lineterminator="\n", restval="")
        w.writeheader()
        w.writerows(rows)


def section_rows(section: str, board: str = "AQA") -> list[dict[str, str]]:
    return [r for r in facts_mod.heading_rows(board) if facts_mod.section(r["spec_id"]) == section]


def row_text(r: dict[str, str]) -> str:
    return f"Row ({r['board']} {r['spec_id']}, topic {r['topic']}): {r['paraphrase']}"


MODEL = ModelCalls(judge.CACHE_DIR, "g1-write-facts")  # every write, prune and merge call, cached


def call(model: str, system: str, prompt: str, schema: dict) -> tuple[dict, float, str]:
    """One cached model call with no tools and no settings; returns (structured output, cost, model id).
    Raises `Pending` when `--pending` is set and the call is not cached."""
    r = MODEL(model, system, prompt, schema)
    return r.output, r.cost, r.model


def run_rows(fn, items: list, args: argparse.Namespace) -> list | None:
    """`fn` over `items` in parallel. With `--pending`, uncached calls are recorded, not made: they are written to the
    pending file and None is returned, so no partial list is written."""
    if args.pending:
        MODEL.pending()
        judge.MODEL.pending()

    def safe(x):
        try:
            return fn(x)
        except Pending:
            return None

    out = run_parallel(safe, items, args.jobs)
    if args.pending:
        n = MODEL.write_pending(args.pending) if MODEL.calls else judge.MODEL.write_pending(args.pending)
        if n:
            print(f"{sum(o is None for o in out)} of {len(items)} rows wait on {n} model calls, written to {args.pending}")
            return None
    return out


def clean(text: str) -> str:
    return " ".join(text.split())


def draft_rows(r: dict[str, str], facts: list[tuple[str, str]], model: str, version: str, cost: float) -> list[dict]:
    """One TSV line per fact; the row's cost goes on its first line so a column sum gives the total.
    A run of words a model happens to share with a board statement is replaced by "[...]" (`judge.redact`),
    so the copy test flags nothing; such a fact must be reworded before it is pinned."""
    if not facts:  # a row with no lines would vanish from the file, and its cost with it
        raise RuntimeError(f"{r['spec_id']}: the model returned no facts")
    return [
        {"board": r["board"], "spec_id": r["spec_id"], "fact_id": f"F{i}", "fact": judge.redact(clean(fact)), "origin": origin,
         "model": model, "prompt_version": version, "cost_usd": f"{cost:.6f}" if i == 1 else "0"}
        for i, (fact, origin) in enumerate(facts, 1)
    ]  # fmt: skip


def run_parallel(fn, items: list, jobs: int) -> list:
    with ThreadPoolExecutor(max_workers=jobs) as pool:
        return list(pool.map(fn, items))


def cmd_write(args: argparse.Namespace) -> None:
    rows = section_rows(args.section, args.board)
    if args.only:
        rows = [r for r in rows if r["spec_id"] in set(args.only)]
    judge.board_wording()  # fail before any paid call if facts cannot be checked for copied wording
    system, version = write_prompt(args.atomic), prompt_version("write", args.atomic)
    if args.examples:  # every pinned row not being written is an example; never the row itself
        pinned = facts_mod.load_facts(pathlib.Path(args.examples).resolve())
        writing = {(r["board"], r["spec_id"]) for r in rows}
        spec = {(r["board"], r["spec_id"]): r for r in read_tsv(facts_mod.SPEC_TSV)}
        examples = [(spec[k]["paraphrase"], v) for k, v in pinned.items() if k not in writing]
        system, version = write_examples_prompt(examples, args.atomic), prompt_version("write-examples", args.atomic)
        print(f"{len(examples)} example rows; writing {len(rows)}")

    def one(r: dict[str, str]) -> list[dict]:
        so, cost, resolved = call(args.model, system, row_text(r), WRITE_SCHEMA)
        return draft_rows(r, [(f, "written") for f in so["facts"]], resolved, version, cost)

    if (done := run_rows(one, rows, args)) is None:
        return
    out = [line for lines in done for line in lines]
    write_tsv(pathlib.Path(args.out), DRAFT_COLUMNS, out)
    print(f"wrote {len(out)} facts for {len(rows)} rows; cost ${sum(float(x['cost_usd']) for x in out):.4f}")


def load_draft(path: pathlib.Path) -> dict[tuple[str, str], list[dict[str, str]]]:
    out: dict[tuple[str, str], list[dict[str, str]]] = collections.defaultdict(list)
    for r in read_tsv(path):
        out[(r["board"], r["spec_id"])].append(r)
    return out


def prune_input(r: dict[str, str], drafts: list[list[dict[str, str]]]) -> str:
    """What the pruning model reads: the row and one draft, or two drafts (A, B) to merge."""
    lines = [row_text(r)]
    for label, d in zip(["Draft facts:"] if len(drafts) == 1 else ["Draft A:", "Draft B:"], drafts):
        lines += ["", label, *(f"{i}. {x['fact']}" for i, x in enumerate(d, 1))]
    return "\n".join(lines)


def cmd_prune(args: argparse.Namespace) -> None:
    if len(args.draft) > 2:
        sys.exit("prune takes one draft, or two to merge")
    drafts = [load_draft(pathlib.Path(d)) for d in args.draft]
    keys = list(drafts[0])
    if any(set(d) != set(keys) for d in drafts):
        sys.exit("the drafts cover different rows")
    step = "prune" if len(drafts) == 1 else "merge"
    system = prune_prompt(args.atomic) if step == "prune" else merge_prompt(args.atomic)
    version = prompt_version(step, args.atomic)
    judge.board_wording()  # fail before any paid call if facts cannot be checked for copied wording
    spec = {(r["board"], r["spec_id"]): r for r in read_tsv(facts_mod.SPEC_TSV)}
    notes: list[dict[str, str]] = []

    def one(key: tuple[str, str]) -> list[dict]:
        r = spec[key]
        so, cost, resolved = call(args.model, system, prune_input(r, [d[key] for d in drafts]), PRUNE_SCHEMA)
        notes.append({"board": key[0], "spec_id": key[1], "dropped": judge.redact(clean(so["dropped"]))})
        return draft_rows(r, [(f["fact"], f["origin"]) for f in so["facts"]], resolved, version, cost)

    if (done := run_rows(one, keys, args)) is None:
        return
    out = [line for lines in done for line in lines]
    out_path = pathlib.Path(args.out)
    write_tsv(out_path, DRAFT_COLUMNS, out)
    order = {k: i for i, k in enumerate(keys)}
    notes.sort(key=lambda n: order[(n["board"], n["spec_id"])])
    write_tsv(out_path.with_name(out_path.stem + "-notes.tsv"), ["board", "spec_id", "dropped"], notes)
    print(f"wrote {len(out)} facts for {len(keys)} rows; cost ${sum(float(x['cost_usd']) for x in out):.4f}")


def score_input(r: dict[str, str], pinned: tuple[tuple[str, str], ...], draft: list[dict[str, str]]) -> str:
    """What the fact judge reads: the pinned facts are the required facts, the draft's are the claims.
    The same layout as `judge.judge_input`."""
    return "\n".join([
        f"Row ({r['board']} {r['spec_id']}, topic {r['topic']}): {r['paraphrase']}", "",
        "Required facts:", *(f"{fid}. {fact}" for fid, fact in pinned), "",
        "Claims:", *(f"{i}. {d['fact']}" for i, d in enumerate(draft, 1)),
    ])  # fmt: skip


def cmd_score(args: argparse.Namespace) -> None:
    draft = load_draft(pathlib.Path(args.draft))
    pinned = facts_mod.load_facts()
    spec = {(r["board"], r["spec_id"]): r for r in read_tsv(facts_mod.SPEC_TSV)}
    if missing := [k for k in draft if k not in pinned]:
        print(f"no pinned facts to score against for {len(missing)} rows: {missing}", file=sys.stderr)
    if args.reverse:  # the draft's facts become the required facts, the pinned facts the claims
        draft, pinned = (
            {k: [{"fact": f} for _, f in pinned[k]] for k in draft if k in pinned},
            {k: tuple((d["fact_id"], d["fact"]) for d in v) for k, v in draft.items()},
        )
    keys = [k for k in draft if k in pinned]
    judge.board_wording()  # fail before any paid call if reasons cannot be checked

    def one(key: tuple[str, str]) -> dict[str, str]:
        ids = tuple(f for f, _ in pinned[key])
        _, reason, cost, resolved, stated = judge.call_claude(args.model, score_input(spec[key], pinned[key], draft[key]), ids)
        n = len([s for s in stated.split(";") if s])
        return {"board": key[0], "spec_id": key[1], "model": resolved, "pinned": str(len(ids)), "stated": str(n),
                "facts_stated": stated, "cost_usd": f"{cost:.6f}", "reason": judge.redact(reason)}  # fmt: skip

    if (out := run_rows(one, keys, args)) is None:
        return
    write_tsv(pathlib.Path(args.out), SCORE_COLUMNS, out)
    if args.reverse:
        n, m = sum(int(o["stated"]) for o in out), sum(int(o["pinned"]) for o in out)
        if not m:
            sys.exit("reverse: no row of the draft has pinned facts to compare")
        print(f"reverse: the pinned facts state {n} of {m} draft facts ({100 * n / m:.1f} percent); "
              f"scoring ${sum(float(o['cost_usd']) for o in out):.4f}")
        return
    summarise(pathlib.Path(args.draft), pathlib.Path(args.out))


def summarise(draft_path: pathlib.Path, score_path: pathlib.Path) -> dict:
    draft = load_draft(draft_path)
    score = read_tsv(score_path)
    pinned = sum(int(s["pinned"]) for s in score)
    stated = sum(int(s["stated"]) for s in score)
    sizes = [len(v) for v in draft.values()]
    ratios = {(s["board"], s["spec_id"]): len(draft[(s["board"], s["spec_id"])]) / int(s["pinned"]) for s in score}
    res = {
        "rows": len(draft), "facts": sum(sizes), "max_per_row": max(sizes), "pinned": pinned, "stated": stated,
        "share": stated / pinned if pinned else 0.0,
        "max_ratio": max(ratios.values(), default=0.0), "rows_over": sum(r > MAX_RATIO for r in ratios.values()),
        "draft_cost": sum(float(d["cost_usd"]) for v in draft.values() for d in v),
        "score_cost": sum(float(s["cost_usd"]) for s in score),
        "origins": dict(collections.Counter(d["origin"] for v in draft.values() for d in v)),
    }  # fmt: skip
    print(f"{draft_path.name}: {res['facts']} facts for {res['rows']} rows "
          f"({res['facts'] / res['rows']:.1f} a row, at most {res['max_per_row']}); origins {res['origins']}")
    print(f"states {stated} of {pinned} pinned facts ({100 * res['share']:.1f} percent), judged by "
          f"{', '.join(sorted({s['model'] for s in score}))}")
    print(f"most facts against pinned in a row: {res['max_ratio']:.2f} times; "
          f"{res['rows_over']} rows over {MAX_RATIO} times")
    print(f"cost: this step ${res['draft_cost']:.4f}, scoring ${res['score_cost']:.4f}")
    for s in score:
        print(f"  {s['spec_id']:<11} {s['stated']:>2}/{s['pinned']:<2} draft {len(draft[(s['board'], s['spec_id'])])}"
              f"{'  over' if ratios[(s['board'], s['spec_id'])] > MAX_RATIO else ''}")
    return res


def cmd_report(args: argparse.Namespace) -> None:
    summarise(pathlib.Path(args.draft), pathlib.Path(args.score))


def main(argv: list[str] | None = None) -> None:
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = p.add_subparsers(dest="cmd", required=True)
    w = sub.add_parser("write", help="write facts for every heading row of a section")
    w.add_argument("--section", required=True, help="e.g. 3.1")
    w.add_argument("--board", default="AQA", choices=["AQA", "OCR"])
    w.add_argument("--only", nargs="+", help="write only these spec ids")
    w.add_argument("--examples", help="pinned facts file whose other rows are the examples of grain")
    pr = sub.add_parser("prune", help="review a written draft, or merge two: scope, depth, at most 8 a row")
    pr.add_argument("--draft", required=True, nargs="+", help="one draft, or two to merge")
    for s in (w, pr):
        s.add_argument("--atomic", action="store_true", help="the atomic-fact prompts of G1.13a2 (v2)")
    sc = sub.add_parser("score", help="mark which pinned facts a draft states, with judge.py's fact judge")
    sc.add_argument("--draft", required=True)
    sc.add_argument("--reverse", action="store_true",
                    help="the other way round: which of the draft's facts do the pinned facts state")
    for s in (w, pr, sc):
        s.add_argument("--model", required=True, help="claude CLI model alias or id")
        s.add_argument("--out", required=True)
        s.add_argument("--jobs", type=int, default=6)
        s.add_argument("--pending", type=pathlib.Path, help="write uncached model calls here instead of running them")
    rp = sub.add_parser("report", help="print the summary of a draft and its score")
    rp.add_argument("draft")
    rp.add_argument("score")
    args = p.parse_args(argv)
    {"write": cmd_write, "prune": cmd_prune, "score": cmd_score, "report": cmd_report}[args.cmd](args)


if __name__ == "__main__":
    main()
