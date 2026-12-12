"""G1's reading-back judge: do the English read-backs of a row's Lean claims say the whole row?

For each specification row with at least one mapped compiled claim (`data/alevel/mapping.tsv`),
a model reads only our paraphrase of the row (`data/alevel/spec.tsv`, never the board's wording)
and the read-back of each claim (`readback.py`, built from the Lean term, never from the textbook
sentence), and answers yes, partly or no. Verdicts are saved with a hash of exactly what the judge
read, so `g1.py` counts from files and flags a verdict whose row or claims have since changed.

Heading rows (`facts.py`: the paraphrase names a topic, it does not state the biology) are judged
against their pinned required facts in `data/alevel/required_facts.tsv` when they have them: the
judge says which facts the claims state, and the verdict follows by rule (yes when every fact is
stated, no when none is, partly otherwise). Heading rows without pinned facts yet, and all plain
rows, are judged as before.

Each row is judged in `--draws` independent draws (default 3, task G1.12f): a plain row takes the median
verdict (the majority when two agree; "partly" when all three differ), and a required fact counts as
stated when more than half the draws state it, the verdict following by rule. `draw_verdicts` (and
`draw_facts`) keep every draw's answer, so a reader sees which rows were the judge's luck.

A row whose draws split on whole (some say yes, some do not) is settled by one draw of `--tiebreak` (default Opus,
task G1.12h): its answer is the row's verdict, `tiebreak` saves it and `tiebreak_model` the model. More Haiku draws would not settle these rows:
Haiku says yes to them about half the time, while Opus agrees with itself on them and with Haiku's unanimous rows.

The judge runs through the `claude` CLI (`claude -p`), which reports the cost of each call. Answers
are cached; when the CLI cannot run, `run --pending FILE` writes the uncached calls to FILE for
subagents to answer (`biolean/model_calls.py`: `split`, then `fill`), and a rerun reads their answers.

Usage:
    uv run python scripts/coverage/judge.py run --model haiku --out data/alevel/judge/verdicts.tsv
    uv run python scripts/coverage/judge.py run --model opus --sample 50 --out data/alevel/judge/sample50-opus.tsv
    uv run python scripts/coverage/judge.py run --model haiku --facts-only --control --drop-one --out data/alevel/judge/facts-drop-haiku.tsv
    uv run python scripts/coverage/judge.py agree data/alevel/judge/sample50-opus.tsv data/alevel/judge/sample50-haiku.tsv
"""
from __future__ import annotations

import argparse
import collections
import csv
import hashlib
import json
import pathlib
import random
import re
import os
import sys
import threading
from concurrent.futures import ThreadPoolExecutor, as_completed
from dataclasses import dataclass
from functools import cache

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import facts as facts_mod
import readback
from biolean.model_calls import ModelCalls, Pending

ROOT = readback.ROOT
SPEC_TSV = ROOT / "data/alevel/spec.tsv"
MAPPING_TSV = ROOT / "data/alevel/mapping.tsv"
JUDGE_DIR = ROOT / "data/alevel/judge"
SELECTED_TSV = JUDGE_DIR / "selected.tsv"
WRITTEN_DIR = ROOT / "data/alevel/written"
VERDICT_COLUMNS = ["board", "spec_id", "input_sha256", "model", "verdict", "cost_usd", "reason", "facts_stated",
                   "draw_verdicts", "draw_facts", "tiebreak", "tiebreak_model"]  # fmt: skip
VERDICTS = ("yes", "partly", "no")
DRAWS = 3  # independent judge draws per row; the saved verdict is their vote (G1.12f)
TIEBREAK = "opus"  # one draw of this model settles a row whose draws split on whole (G1.12h)
VERBATIM_TSV = ROOT / "data/alevel/source/spec_verbatim.tsv"  # git-ignored board wording
COPY_WINDOW = 8
_WORD = re.compile(r"[a-z0-9]+")
KNOWLEDGE_KINDS = facts_mod.KNOWLEDGE_KINDS
SAMPLE_SEED = 20261212
PROMPT_VERSION = "g1-judge-v1"
FACTS_PROMPT_VERSION = "g1-facts-v1"

SYSTEM_PROMPT = """\
You check whether formal claims say the whole of one row of an A-level biology specification.

You get the row (in our own paraphrase) and numbered claims. Each claim is a mechanical English \
rendering of a statement in a formal language, built from ontology terms and relations, so the \
wording can be stilted and the labels technical (for example "has part", "capable of", "has input", \
"located in"; "hydron" for H+). Treat an ontology label and its everyday name as the same thing.

Judge only what the claims literally say. Do not credit what they merely suggest, what follows \
from your own knowledge, or a claim about a different or more general thing than the row needs.

Verdicts:
- yes: every piece of biology the row asks for is stated by the claims taken together. Extra claims \
do not matter.
- partly: at least one substantive piece of the row's biology is stated, but not all of it.
- no: none of the row's biology is stated. Sharing a word or a topic is not enough.

Rows that say "describe", "explain" or "know" ask for the biology they name; judge that biology. \
Give a reason of one or two short sentences, in your own words: what is stated and what is missing."""

FACTS_SYSTEM_PROMPT = """\
You check which required facts of one row of an A-level biology specification are stated by formal \
claims.

You get the row (for context only), its required facts (F1, F2, ...) and numbered claims. Each \
claim is a mechanical English rendering of a statement in a formal language, built from ontology \
terms and relations, so the wording can be stilted and the labels technical (for example "has part", \
"capable of", "has input", "located in"; "hydron" for H+). Treat an ontology label and its everyday \
name as the same thing.

Judge only what the claims literally say. A fact is stated when the claims, taken together, say \
all of it: each thing, relation, quantity, condition and reason the fact gives. A claim about a \
different or more general thing does not state the fact, and neither does a claim that says only \
part of it. Do not fill a gap from the row's text, from another required fact or from your own \
knowledge. Wording does not matter: a claim may state a fact in other words.

Return the ids of the facts that are stated (an empty list if none) and a reason of one or two \
short sentences, in your own words: which facts are missing and why."""


def facts_schema(fact_ids: tuple[str, ...]) -> dict:
    return {
        "type": "object",
        "properties": {
            "stated": {"type": "array", "items": {"type": "string", "enum": list(fact_ids)}},
            "reason": {"type": "string"},
        },
        "required": ["stated", "reason"],
    }


SCHEMA = {
    "type": "object",
    "properties": {
        "verdict": {"type": "string", "enum": list(VERDICTS)},
        "reason": {"type": "string"},
    },
    "required": ["verdict", "reason"],
}


@dataclass(frozen=True)
class Row:
    board: str
    spec_id: str
    topic: str
    kind: str
    paraphrase: str
    claim_ids: tuple[str, ...]
    facts: tuple[tuple[str, str], ...] = ()  # (fact_id, fact); empty unless a heading row with pinned facts

    @property
    def key(self) -> tuple[str, str]:
        return (self.board, self.spec_id)


def read_tsv(path: pathlib.Path) -> list[dict[str, str]]:
    with path.open(encoding="utf-8", newline="") as f:
        return list(csv.DictReader(f, delimiter="\t"))


def load_selected(path: pathlib.Path | None = None) -> dict[tuple[str, str], tuple[str, ...]]:
    """Claims the judge-in-the-loop selector chose per row (`select_claims.py`, task G1.12)."""
    path = path or SELECTED_TSV
    if not path.exists():
        return {}
    return {(r["board"], r["spec_id"]): tuple(x for x in r["chosen_ids"].split(";") if x) for r in read_tsv(path)}


def load_written() -> dict[tuple[str, str], tuple[str, ...]]:
    """Claims written for a row by hand (task G1.4): `data/alevel/written/<board>-<section>.tsv`,
    whose `rows` column names the rows each claim was written for."""
    out: dict[tuple[str, str], tuple[str, ...]] = {}
    for p in sorted(WRITTEN_DIR.glob("*.tsv")):
        if p.name == "entities.tsv":
            continue
        board = p.stem.split("-")[0].upper()
        for r in read_tsv(p):
            for spec_id in r["rows"].split(";"):
                out[(board, spec_id)] = (*out.get((board, spec_id), ()), r["id"])
    return out


def load_rows(selected: bool = True) -> list[Row]:
    """Every specification row. A row's claims are the keyword mapper's (`mapping.tsv`), then any
    more the selector chose (`selected.tsv`), then the ones written for the row (`written/`);
    `selected=False` gives the mapper's alone, which the judge-choice runs of G1.2 read."""
    spec = read_tsv(SPEC_TSV)
    pinned = facts_mod.load_facts()
    mapping = {(r["board"], r["spec_id"]): r for r in read_tsv(MAPPING_TSV)}
    chosen = load_selected() if selected else {}
    written = load_written() if selected else {}
    rows = []
    for s in spec:
        m = mapping[(s["board"], s["spec_id"])]
        key = (s["board"], s["spec_id"])
        ids = tuple(x for x in m["matching_claim_ids"].split(";") if x)
        for more in (chosen.get(key, ()), written.get(key, ())):
            ids += tuple(x for x in more if x not in ids)
        fs = pinned.get(key, ()) if facts_mod.is_heading(*key, s["paraphrase"]) else ()
        rows.append(Row(s["board"], s["spec_id"], s["topic"], s["kind"], s["paraphrase"], ids, fs))
    return rows


def claims_compile(row: Row) -> bool:
    st = readback.statements()
    return bool(row.claim_ids) and all(c in st and st[c].compiled for c in row.claim_ids)


def dropped_fact(row: Row) -> str:
    """The one fact the drop-one control leaves out, fixed by the row id."""
    n = int(hashlib.sha256(f"{row.board} {row.spec_id}".encode()).hexdigest(), 16) % len(row.facts)
    return row.facts[n][0]


def judge_input(row: Row, control: bool = False, drop_one: bool = False) -> str:
    """Exactly what the judge reads, besides the fixed system prompt.

    With `control`, the claims are the row itself instead of read-backs: its paraphrase for a plain
    row (a judge must answer "yes"), its required facts for a row that has them (a judge must find
    every fact stated). `drop_one` leaves one fact out of those claims, so a judge must find exactly
    that fact missing."""
    lines = [f"Row ({row.board} {row.spec_id}, topic {row.topic}): {row.paraphrase}", ""]
    if row.facts:
        lines += ["Required facts:", *(f"{fid}. {fact}" for fid, fact in row.facts), ""]
        skip = dropped_fact(row) if drop_one else None
        claims = [fact for fid, fact in row.facts if fid != skip] if control else None
    else:
        claims = [row.paraphrase] if control else None
    if claims is None:
        claims = [readback.readback(c) for c in row.claim_ids]
    lines += ["Claims:", *(f"{i}. {c}" for i, c in enumerate(claims, 1))]
    return "\n".join(lines)


def input_sha256(row: Row, control: bool = False, drop_one: bool = False) -> str:
    version = FACTS_PROMPT_VERSION if row.facts else PROMPT_VERSION
    return hashlib.sha256(f"{version}\n{judge_input(row, control, drop_one)}".encode()).hexdigest()


def verdict_from_facts(stated: list[str], fact_ids: tuple[str, ...]) -> str:
    """The rule for a row with required facts: yes when every fact is stated, no when none is."""
    n = len(set(stated) & set(fact_ids))
    return "yes" if n == len(fact_ids) else "partly" if n else "no"


def judgeable(rows: list[Row]) -> list[Row]:
    """Rows a judge must read: some claims are mapped and all of them compile."""
    return [r for r in rows if claims_compile(r)]


def sample_rows(rows: list[Row], n: int) -> list[Row]:
    """The validation sample: n AQA knowledge rows that the judge would read, fixed by a seed."""
    pool = [r for r in judgeable(rows) if r.board == "AQA" and r.kind in KNOWLEDGE_KINDS]
    picked = random.Random(SAMPLE_SEED).sample(pool, n)
    return sorted(picked, key=lambda r: [int(x) if x.isdigit() else x for x in r.spec_id.replace("-", ".").split(".")])


CACHE_DIR = pathlib.Path(os.environ.get("XDG_CACHE_HOME", pathlib.Path.home() / ".cache")) / "biolean" / "judge"
MODEL = ModelCalls(CACHE_DIR, "g1-judge")  # every judge and selector call, cached; `--pending` records uncached ones


def run_claude(model: str, prompt: str, system: str, schema: dict, draw: int = 0) -> tuple[dict, float, str]:
    """One cached model call (biolean/model_calls.py). Returns (structured output, cost in USD, resolved model id).
    Raises `Pending` when `--pending` is set and the call is not cached. `draw` > 0 is another independent answer."""
    r = MODEL(model, system, prompt, schema, draw=draw)
    return r.output, r.cost, r.model


def call_claude(model: str, prompt: str, fact_ids: tuple[str, ...] = (), draw: int = 0) -> tuple[str, str, float, str, str]:
    """One judge call. Returns (verdict, reason, cost in USD, resolved model id, fact ids stated).
    With `fact_ids` the judge marks each required fact and the verdict follows by rule."""
    system = FACTS_SYSTEM_PROMPT if fact_ids else SYSTEM_PROMPT
    so, cost, resolved = run_claude(model, prompt, system, facts_schema(fact_ids) if fact_ids else SCHEMA, draw)
    if fact_ids:
        if not set(so["stated"]) <= set(fact_ids):
            raise RuntimeError(f"unknown fact id in {so!r}")
        stated = [f for f in fact_ids if f in so["stated"]]
        verdict = verdict_from_facts(stated, fact_ids)
    else:
        stated, verdict = [], so["verdict"]
    if verdict not in VERDICTS:
        raise RuntimeError(f"bad verdict {so!r}")
    reason = " ".join(so["reason"].split())
    return verdict, reason, cost, resolved, ";".join(stated)


def vote(draws: list[tuple[str, str, float, str, str]], fact_ids: tuple[str, ...] = ()) -> tuple[str, str, float, str, str]:
    """Join several draws of one judge call (each as `call_claude` returns it) into one, in the same shape.

    With `fact_ids`, a fact is stated when more than half the draws state it, and the verdict follows by rule.
    Otherwise the verdict is the median draw's (yes > partly > no): the majority when one exists. The reason is the
    first draw's that agrees with the vote; the cost is the sum; the models are every one that answered."""
    if fact_ids:
        stated = [f for f in fact_ids if 2 * sum(f in d[4].split(";") for d in draws) > len(draws)]
        verdict = verdict_from_facts(stated, fact_ids)
    else:
        stated, verdict = [], sorted((d[0] for d in draws), key=VERDICTS.index)[len(draws) // 2]
    reason = next((d[1] for d in draws if d[0] == verdict), draws[0][1])
    models = ",".join(sorted({m for d in draws for m in d[3].split(",")}))
    return verdict, reason, sum(d[2] for d in draws), models, ";".join(stated)


def split_on_whole(verdicts: list[str]) -> bool:
    """Draws disagree on whether the row is whole: some say yes, some do not."""
    return len({v == "yes" for v in verdicts}) > 1


def tie_break(voted: tuple[str, str, float, str, str], tb: tuple[str, str, float, str, str]) -> tuple[str, str, float, str, str]:
    """The tie-break draw's answer replaces the vote; costs add and both judges are named."""
    models = ",".join(sorted({*voted[3].split(","), *tb[3].split(",")}))
    return tb[0], tb[1], voted[2] + tb[2], models, tb[4]


def drawn(v: dict[str, str]) -> int:
    """How many judge draws a saved verdict is the vote of (verdicts saved before G1.12f are one draw)."""
    return len(v["draw_verdicts"].split(";")) if v.get("draw_verdicts") else 1


def load_verdicts(path: pathlib.Path) -> dict[tuple[str, str], dict[str, str]]:
    if not path.exists():
        return {}
    return {(r["board"], r["spec_id"]): r for r in read_tsv(path)}


@cache
def board_wording() -> tuple[set[tuple[str, ...]], set[int]]:
    """Runs of words that committed text must not contain: every 8-word run of a board statement,
    and whole statements of 5 to 7 words (the rule `tests/test_alevel.py` enforces)."""
    if not VERBATIM_TSV.exists():
        sys.exit(f"{VERBATIM_TSV.relative_to(ROOT)} is missing; regenerate it (data/alevel/README.md) "
                 "so judge reasons can be checked against the boards' wording before they are saved")
    runs: set[tuple[str, ...]] = set()
    for r in read_tsv(VERBATIM_TSV):
        w = _WORD.findall(r["statement"].lower())
        runs |= {tuple(w[i : i + COPY_WINDOW]) for i in range(len(w) - COPY_WINDOW + 1)}
        if 5 <= len(w) < COPY_WINDOW:
            runs.add(tuple(w))
    return runs, {len(g) for g in runs}


def redact(text: str) -> str:
    """Replace any run of words a judge happened to share with a board statement by "[...]". The
    judge never sees the boards' wording, but textbook phrasing can coincide with it."""
    runs, sizes = board_wording()
    spans = [(m.start(), m.end()) for m in _WORD.finditer(text.lower())]
    words = [text.lower()[a:b] for a, b in spans]
    hit = [False] * len(words)
    for n in sizes:
        for i in range(len(words) - n + 1):
            if tuple(words[i : i + n]) in runs:
                hit[i : i + n] = [True] * n
    out, pos, i = [], 0, 0
    while i < len(words):
        if not hit[i]:
            i += 1
            continue
        j = i
        while j + 1 < len(words) and hit[j + 1]:
            j += 1
        out += [text[pos : spans[i][0]], "[...]"]
        pos, i = spans[j][1], j + 1
    return "".join(out) + text[pos:]


def write_verdicts(path: pathlib.Path, verdicts: dict[tuple[str, str], dict[str, str]], order: list[Row]) -> None:
    rank = {r.key: i for i, r in enumerate(order)}
    for v in verdicts.values():
        v["reason"] = redact(v["reason"])
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", encoding="utf-8", newline="") as f:
        w = csv.DictWriter(f, VERDICT_COLUMNS, delimiter="\t", lineterminator="\n", restval="")
        w.writeheader()
        for k in sorted(verdicts, key=lambda k: rank.get(k, len(rank))):
            w.writerow(verdicts[k])


def _show(path: pathlib.Path) -> str:
    return str(path.relative_to(ROOT)) if path.is_relative_to(ROOT) else str(path)


def cmd_run(args: argparse.Namespace) -> None:
    rows = load_rows(selected=not args.sample)  # the validation sample reads the keyword mapper's claims
    if args.drop_one and not (args.control and args.facts_only):
        sys.exit("--drop-one needs --control and --facts-only")
    if args.facts_only and args.control and args.sample:
        sys.exit("--facts-only --control reads every row with required facts; it takes no --sample")
    if args.facts_only and args.control:  # a control needs no mapped claims
        todo = [r for r in rows if r.facts]
    else:
        todo = sample_rows(rows, args.sample) if args.sample else judgeable(rows)
        todo = [r for r in todo if r.facts] if args.facts_only else todo
    if args.board:
        todo = [r for r in todo if r.board == args.board]
    if args.section:
        todo = [r for r in todo if r.spec_id.startswith(args.section + ".")]
    if args.rows:
        want = set(args.rows.split(","))
        todo = [r for r in todo if r.spec_id in want]
    mode = (args.control, args.drop_one)
    if args.tiebreak == args.model:  # a judge cannot break its own tie
        args.tiebreak = ""
    out = pathlib.Path(args.out).resolve()
    JUDGE_DIR.mkdir(parents=True, exist_ok=True)
    board_wording()  # fail before any paid call if the wording to check reasons against is missing
    verdicts = load_verdicts(out)
    if not (args.sample or args.board or args.section or args.rows or args.control or args.facts_only):
        # A full run: drop the verdict of a row that has no compiled claim any more (the selector chose none).
        keep = {r.key for r in todo}
        verdicts = {k: v for k, v in verdicts.items() if k in keep}
    others ={v["model"] for v in verdicts.values() if args.model not in v["model"]}
    if others and not args.mix_models:
        sys.exit(f"{out.name} holds verdicts by {', '.join(sorted(others))}; one file, one judge "
                 "(pass --mix-models to override)")
    def done(r: Row) -> bool:
        v = verdicts.get(r.key)
        if v is None or v["input_sha256"] != input_sha256(r, *mode) or drawn(v) != args.draws:
            return False
        # A legacy one-draw file has no `draw_verdicts`; a changed tie-break model asks again.
        wants_tb = bool(args.tiebreak) and split_on_whole((v.get("draw_verdicts") or "").split(";"))
        return (v.get("tiebreak_model") or "") == (args.tiebreak if wants_tb else "")

    pending = [r for r in todo if not done(r)]
    print(f"{len(todo)} rows; {len(todo) - len(pending)} already judged; {len(pending)} to judge with {args.model}"
          f" ({args.draws} draws a row)")
    lock = threading.Lock()
    failures = waiting = 0
    if args.pending:
        MODEL.pending()

    def one(r: Row) -> tuple[Row, tuple[str, str, float, str, str], list]:
        fact_ids, draws, waits = tuple(f for f, _ in r.facts), [], 0
        for d in range(args.draws):  # record every uncached draw before giving up on the row
            try:
                draws.append(call_claude(args.model, judge_input(r, *mode), fact_ids, draw=d))
            except Pending:
                waits += 1
        if waits:
            raise Pending(f"{r.spec_id}: {waits} draws")
        voted, tb = vote(draws, fact_ids), None
        if args.tiebreak and split_on_whole([d[0] for d in draws]):
            tb = call_claude(args.tiebreak, judge_input(r, *mode), fact_ids)  # raises Pending when uncached
            voted = tie_break(voted, tb)
        return r, voted, draws, tb

    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        futures = [pool.submit(one, r) for r in pending]
        for i, fut in enumerate(as_completed(futures), 1):
            try:
                r, (verdict, reason, cost, resolved, stated), draws, tb = fut.result()
            except Pending:
                waiting += 1
                continue
            except Exception as e:  # noqa: BLE001 - a failed call is retried on the next run
                failures += 1
                print(f"  failed: {e}", file=sys.stderr)
                continue
            with lock:
                verdicts[r.key] = {
                    "board": r.board, "spec_id": r.spec_id, "input_sha256": input_sha256(r, *mode),
                    "model": resolved, "verdict": verdict, "cost_usd": f"{cost:.6f}", "reason": reason,
                    "facts_stated": stated,
                    "draw_verdicts": ";".join(d[0] for d in draws) if len(draws) > 1 else "",
                    "draw_facts": ";".join(d[4].replace(";", ",") for d in draws) if len(draws) > 1 and r.facts else "",
                    "tiebreak": tb[0] if tb else "",
                    "tiebreak_model": args.tiebreak if tb else "",
                }  # fmt: skip
                if i % 10 == 0 or i == len(futures):
                    write_verdicts(out, verdicts, rows)
                    print(f"  {i}/{len(futures)}")
    write_verdicts(out, verdicts, rows)
    if args.pending:
        n = MODEL.write_pending(args.pending)
        print(f"{waiting} rows wait on {n} model calls, written to {_show(args.pending.resolve())}")
    cost = sum(float(verdicts[r.key]["cost_usd"]) for r in todo if r.key in verdicts)
    print(f"wrote {_show(out)}; total cost of these {len(todo)} rows ${cost:.4f}; {failures} failed")
    counts = collections.Counter(verdicts[r.key]["verdict"] for r in todo if r.key in verdicts)
    print("verdicts: " + ", ".join(f"{v} {counts[v]}" for v in VERDICTS))
    if failures:
        sys.exit(1)


def agreement(a: dict, b: dict) -> tuple[int, int, collections.Counter]:
    common = sorted(set(a) & set(b))
    pairs = collections.Counter((a[k]["verdict"], b[k]["verdict"]) for k in common)
    same = sum(n for (x, y), n in pairs.items() if x == y)
    return same, len(common), pairs


def cmd_redact(args: argparse.Namespace) -> None:
    rows = load_rows()
    for p in args.files:
        path = pathlib.Path(p).resolve()
        write_verdicts(path, load_verdicts(path), rows)
        print(f"checked {_show(path)}")


def cmd_agree(args: argparse.Namespace) -> None:
    a, b = load_verdicts(pathlib.Path(args.a)), load_verdicts(pathlib.Path(args.b))
    if a.keys() != b.keys():
        print(f"warning: {len(a.keys() ^ b.keys())} rows judged by only one", file=sys.stderr)
    stale = [k for k in a.keys() & b.keys() if a[k]["input_sha256"] != b[k]["input_sha256"]]
    if stale:
        sys.exit(f"{len(stale)} rows were judged on different inputs; rerun both")
    same, n, pairs = agreement(a, b)
    ca = sum(float(r["cost_usd"]) for r in a.values())
    cb = sum(float(r["cost_usd"]) for r in b.values())
    print(f"agree on {same} of {n} rows")
    print(f"{'A \\ B':>8} " + " ".join(f"{v:>7}" for v in VERDICTS))
    for x in VERDICTS:
        print(f"{x:>8} " + " ".join(f"{pairs[(x, y)]:>7}" for y in VERDICTS))
    yes_a = sum(r["verdict"] == "yes" for r in a.values())
    yes_b = sum(r["verdict"] == "yes" for r in b.values())
    print(f"'yes' count: A {yes_a}, B {yes_b}")
    print(f"cost: A ${ca:.4f} ({args.a}), B ${cb:.4f} ({args.b})")


def main(argv: list[str] | None = None) -> None:
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = p.add_subparsers(dest="cmd", required=True)
    r = sub.add_parser("run", help="judge rows and save verdicts")
    r.add_argument("--model", required=True, help="claude CLI model alias or id (haiku, sonnet, opus)")
    r.add_argument("--out", required=True)
    r.add_argument("--sample", type=int, default=0, help="judge only the fixed validation sample of this size")
    r.add_argument("--board", choices=["AQA", "OCR"])
    r.add_argument("--section", help="only rows of this section, by spec id prefix (3.1)")
    r.add_argument("--rows", help="only these rows, by spec id, comma-separated (3.2.4-8,3.6.1.2-1)")
    r.add_argument("--control", action="store_true",
                   help="positive control: the claims are the row's own paraphrase, or its required facts")
    r.add_argument("--facts-only", action="store_true", help="only rows that have pinned required facts")
    r.add_argument("--drop-one", action="store_true",
                   help="with --control --facts-only: leave one fact out of the claims; the judge must miss exactly it")
    r.add_argument("--draws", type=int, default=DRAWS, help=f"independent judge draws a row, voted (default {DRAWS})")
    r.add_argument("--tiebreak", default=TIEBREAK,
                   help=f"model whose one draw settles a row whose draws split on whole (default {TIEBREAK}; '' for none)")
    r.add_argument("--jobs", type=int, default=6)
    r.add_argument("--mix-models", action="store_true", help="allow a file to hold verdicts by several models")
    r.add_argument("--pending", type=pathlib.Path, help="write uncached model calls here instead of running them")
    r.set_defaults(func=cmd_run)
    g = sub.add_parser("agree", help="compare two verdict files")
    g.add_argument("a")
    g.add_argument("b")
    g.set_defaults(func=cmd_agree)
    d = sub.add_parser("redact", help="re-check saved reasons against the boards' wording")
    d.add_argument("files", nargs="+")
    d.set_defaults(func=cmd_redact)
    args = p.parse_args(argv)
    args.func(args)


if __name__ == "__main__":
    main()
