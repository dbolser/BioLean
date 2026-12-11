"""G1's reading-back judge: do the English read-backs of a row's Lean claims say the whole row?

For each specification row with at least one mapped compiled claim (`data/alevel/mapping.tsv`),
a model reads only our paraphrase of the row (`data/alevel/spec.tsv`, never the board's wording)
and the read-back of each claim (`readback.py`, built from the Lean term, never from the textbook
sentence), and answers yes, partly or no. Verdicts are saved with a hash of exactly what the judge
read, so `g1.py` counts from files and flags a verdict whose row or claims have since changed.

The judge runs through the `claude` CLI (`claude -p`), which reports the cost of each call.

Usage:
    uv run python scripts/coverage/judge.py run --model haiku --out data/alevel/judge/verdicts.tsv
    uv run python scripts/coverage/judge.py run --model opus --sample 50 --out data/alevel/judge/sample50-opus.tsv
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
import subprocess
import sys
import threading
from concurrent.futures import ThreadPoolExecutor, as_completed
from dataclasses import dataclass
from functools import cache

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import readback

ROOT = readback.ROOT
SPEC_TSV = ROOT / "data/alevel/spec.tsv"
MAPPING_TSV = ROOT / "data/alevel/mapping.tsv"
JUDGE_DIR = ROOT / "data/alevel/judge"
VERDICT_COLUMNS = ["board", "spec_id", "input_sha256", "model", "verdict", "cost_usd", "reason"]
VERDICTS = ("yes", "partly", "no")
VERBATIM_TSV = ROOT / "data/alevel/source/spec_verbatim.tsv"  # git-ignored board wording
COPY_WINDOW = 8
_WORD = re.compile(r"[a-z0-9]+")
KNOWLEDGE_KINDS = ("fact", "process", "quantity")
SAMPLE_SEED = 20261212
PROMPT_VERSION = "g1-judge-v1"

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

    @property
    def key(self) -> tuple[str, str]:
        return (self.board, self.spec_id)


def read_tsv(path: pathlib.Path) -> list[dict[str, str]]:
    with path.open(encoding="utf-8", newline="") as f:
        return list(csv.DictReader(f, delimiter="\t"))


def load_rows() -> list[Row]:
    spec = read_tsv(SPEC_TSV)
    mapping = {(r["board"], r["spec_id"]): r for r in read_tsv(MAPPING_TSV)}
    rows = []
    for s in spec:
        m = mapping[(s["board"], s["spec_id"])]
        ids = tuple(x for x in m["matching_claim_ids"].split(";") if x)
        rows.append(Row(s["board"], s["spec_id"], s["topic"], s["kind"], s["paraphrase"], ids))
    return rows


def claims_compile(row: Row) -> bool:
    st = readback.statements()
    return bool(row.claim_ids) and all(c in st and st[c].compiled for c in row.claim_ids)


def judge_input(row: Row, control: bool = False) -> str:
    """Exactly what the judge reads, besides the fixed system prompt. With `control`, the only
    claim is the row's own paraphrase: a positive control that a judge must answer "yes"."""
    claims = [row.paraphrase] if control else [readback.readback(c) for c in row.claim_ids]
    lines = [f"Row ({row.board} {row.spec_id}, topic {row.topic}): {row.paraphrase}", "", "Claims:"]
    lines += [f"{i}. {c}" for i, c in enumerate(claims, 1)]
    return "\n".join(lines)


def input_sha256(row: Row, control: bool = False) -> str:
    return hashlib.sha256(f"{PROMPT_VERSION}\n{judge_input(row, control)}".encode()).hexdigest()


def judgeable(rows: list[Row]) -> list[Row]:
    """Rows a judge must read: some claims are mapped and all of them compile."""
    return [r for r in rows if claims_compile(r)]


def sample_rows(rows: list[Row], n: int) -> list[Row]:
    """The validation sample: n AQA knowledge rows that the judge would read, fixed by a seed."""
    pool = [r for r in judgeable(rows) if r.board == "AQA" and r.kind in KNOWLEDGE_KINDS]
    picked = random.Random(SAMPLE_SEED).sample(pool, n)
    return sorted(picked, key=lambda r: [int(x) if x.isdigit() else x for x in r.spec_id.replace("-", ".").split(".")])


def call_claude(model: str, prompt: str) -> tuple[str, str, float, str]:
    """One judge call. Returns (verdict, reason, cost in USD, resolved model id)."""
    cmd = [
        "claude", "-p", prompt,
        "--model", model,
        "--system-prompt", SYSTEM_PROMPT,
        "--tools", "",
        "--setting-sources", "",
        "--no-session-persistence",
        "--output-format", "json",
        "--json-schema", json.dumps(SCHEMA),
    ]  # fmt: skip
    proc = subprocess.run(cmd, check=False, capture_output=True, text=True, timeout=600, cwd=JUDGE_DIR)
    if proc.returncode != 0:
        raise RuntimeError(f"claude exited {proc.returncode}: {proc.stderr[-500:]}")
    out = json.loads(proc.stdout)
    so = out.get("structured_output") or json.loads(out["result"])
    if so["verdict"] not in VERDICTS:
        raise RuntimeError(f"bad verdict {so!r}")
    resolved = ",".join(sorted(out.get("modelUsage", {}))) or model
    reason = " ".join(so["reason"].split())
    return so["verdict"], reason, float(out.get("total_cost_usd", 0.0)), resolved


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
        w = csv.DictWriter(f, VERDICT_COLUMNS, delimiter="\t", lineterminator="\n")
        w.writeheader()
        for k in sorted(verdicts, key=lambda k: rank.get(k, len(rank))):
            w.writerow(verdicts[k])


def _show(path: pathlib.Path) -> str:
    return str(path.relative_to(ROOT)) if path.is_relative_to(ROOT) else str(path)


def cmd_run(args: argparse.Namespace) -> None:
    rows = load_rows()
    todo = sample_rows(rows, args.sample) if args.sample else judgeable(rows)
    if args.board:
        todo = [r for r in todo if r.board == args.board]
    out = pathlib.Path(args.out).resolve()
    JUDGE_DIR.mkdir(parents=True, exist_ok=True)
    board_wording()  # fail before any paid call if the wording to check reasons against is missing
    verdicts = load_verdicts(out)
    others = {v["model"] for v in verdicts.values() if args.model not in v["model"]}
    if others and not args.mix_models:
        sys.exit(f"{out.name} holds verdicts by {', '.join(sorted(others))}; one file, one judge "
                 "(pass --mix-models to override)")
    pending = [r for r in todo if verdicts.get(r.key, {}).get("input_sha256") != input_sha256(r, args.control)]
    print(f"{len(todo)} rows; {len(todo) - len(pending)} already judged; {len(pending)} to judge with {args.model}")
    lock = threading.Lock()
    failures = 0

    def one(r: Row) -> tuple[Row, tuple[str, str, float, str]]:
        return r, call_claude(args.model, judge_input(r, args.control))

    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        futures = [pool.submit(one, r) for r in pending]
        for i, fut in enumerate(as_completed(futures), 1):
            try:
                r, (verdict, reason, cost, resolved) = fut.result()
            except Exception as e:  # noqa: BLE001 - a failed call is retried on the next run
                failures += 1
                print(f"  failed: {e}", file=sys.stderr)
                continue
            with lock:
                verdicts[r.key] = {
                    "board": r.board, "spec_id": r.spec_id, "input_sha256": input_sha256(r, args.control),
                    "model": resolved, "verdict": verdict, "cost_usd": f"{cost:.6f}", "reason": reason,
                }  # fmt: skip
                if i % 10 == 0 or i == len(futures):
                    write_verdicts(out, verdicts, rows)
                    print(f"  {i}/{len(futures)}")
    write_verdicts(out, verdicts, rows)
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
    r.add_argument("--control", action="store_true", help="positive control: the row's paraphrase is the only claim")
    r.add_argument("--jobs", type=int, default=6)
    r.add_argument("--mix-models", action="store_true", help="allow a file to hold verdicts by several models")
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
