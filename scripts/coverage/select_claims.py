"""Choose the claims for a specification row with the judge in the loop (task G1.12).

The keyword mapper (`mapping.tsv`, task G1.1) picks up to 8 claims per row by shared terms, and the
judge says they rarely state the row. Here a retriever ranks all compiled textbook claims against
the row, and a model reads the row and the read-backs of the top candidates (plus the mapper's own
claims) and chooses the set that together state as much of the row as possible. The choice is saved
to `data/alevel/judge/selected.tsv`; `judge.py` adds the chosen claims to the mapper's, and the
ordinary judge then rules on the result, in a separate call that never sees the selector's reason.

Retrieval is BM25 over each claim's read-back and its textbook sentence. The selector sees only
read-backs, as the judge does; the sentence helps retrieval find claims whose ontology labels are
technical ("hydron" for H+). The query is our paraphrase of the row plus its pinned required facts.

A rerun is steady (task G1.12d). A row's saved choice stays while the row's text is unchanged: the claims it chose
are always offered again, the selector is asked only when a claim never offered to the row before becomes a
candidate, and then only such new claims may join the choice. So claims added for one row, or a small shift in the
retriever's ranking, leave every other row's choice (and so its cached verdict) as it was, and no rerun drops a claim a
judge relied on. `run --fresh` chooses again from scratch. `input_sha256` hashes the row, not its candidates; the
saved `candidate_ids` are every claim offered to the row since its text last changed.

Only AQA knowledge rows are selected: OCR A is a check we do not tune to.

Usage:
    uv run python scripts/coverage/select_claims.py show AQA 3.1.1-3          # the top candidates for one row
    uv run python scripts/coverage/select_claims.py run --model haiku --sample   # rows with required facts plus 30 others
    uv run python scripts/coverage/select_claims.py run --model haiku         # every AQA knowledge row
"""
from __future__ import annotations

import argparse
import collections
import csv
import hashlib
import math
import pathlib
import random
import re
import sys
from concurrent.futures import ThreadPoolExecutor, as_completed
from functools import cache

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import judge
import readback

SELECTED_TSV = judge.SELECTED_TSV
COLUMNS = ["board", "spec_id", "input_sha256", "model", "cost_usd", "chosen_ids", "candidate_ids", "reason"]
TOP_K = 20
PROMPT_VERSION = "g1-select-v1"
SAMPLE_SEED = 20261212
SAMPLE_OTHERS = 30

SYSTEM_PROMPT = """\
You choose formal claims that state one row of an A-level biology specification.

You get the row (in our own paraphrase), sometimes its required facts, and numbered candidate \
claims. Each claim is a mechanical English rendering of a statement in a formal language, built \
from ontology terms and relations, so the wording can be stilted and the labels technical (for \
example "has part", "capable of", "has input", "located in"; "hydron" for H+). Treat an ontology \
label and its everyday name as the same thing.

Choose the smallest set of claims that, taken together, literally state as much of the row's \
biology (or of its required facts) as the candidates allow. Choose a claim only if it states a piece \
of what the row asks for. Do not choose a claim about a different or more general thing than the \
row needs, or one that only shares a word or a topic. If no claim states any of it, choose none.

Return the numbers of the chosen claims (an empty list if none) and a reason of one or two short \
sentences, in your own words: what the chosen claims state and what no candidate states."""

SCHEMA = {
    "type": "object",
    "properties": {
        "chosen": {"type": "array", "items": {"type": "integer"}},
        "reason": {"type": "string"},
    },
    "required": ["chosen", "reason"],
}

# ---------------------------------------------------------------- retrieval

_STOP = frozenset(
    "a an and are as at be been by can for from has have how in into is it its of on or that the their "
    "them these they this those to was were what when where which while who why with within without "
    "does do not no some most every each other than then there also only such both between".split()
)


def _stem(w: str) -> str:
    for suf, rep in (("ies", "y"), ("sses", "ss"), ("ing", ""), ("ed", ""), ("es", ""), ("s", "")):
        if w.endswith(suf) and len(w) - len(suf) >= 3 and not w.endswith("ss"):
            return w[: -len(suf)] + rep
    return w


def terms(text: str) -> list[str]:
    return [_stem(w) for w in re.findall(r"[a-z0-9]+", text.lower()) if w not in _STOP and len(w) > 1]


# Module prefixes the retriever does not offer. Empty since G1.11e, which made G1.11b's Kimball claims selectable.
NOT_YET_SELECTABLE: tuple[str, ...] = ()


@cache
def _index() -> tuple[list[str], list[collections.Counter], dict[str, float], float]:
    st = readback.statements()
    ids = sorted(s for s in st if st[s].compiled and not st[s].module.startswith(NOT_YET_SELECTABLE))
    docs = [collections.Counter(terms(f"{readback.readback(s)} {st[s].text}")) for s in ids]
    df = collections.Counter(t for d in docs for t in d)
    n = len(docs)
    idf = {t: math.log(1 + (n - k + 0.5) / (k + 0.5)) for t, k in df.items()}
    avg = sum(sum(d.values()) for d in docs) / n
    return ids, docs, idf, avg


def retrieve(query: str, k: int = TOP_K, k1: float = 1.2, b: float = 0.75) -> list[str]:
    """The k compiled claims with the highest BM25 score for the query, best first (ties by id)."""
    ids, docs, idf, avg = _index()
    q = set(terms(query))
    scores = []
    for sid, d in zip(ids, docs, strict=True):
        dl = sum(d.values())
        s = sum(idf[t] * d[t] * (k1 + 1) / (d[t] + k1 * (1 - b + b * dl / avg)) for t in q if t in d)
        if s > 0:
            scores.append((-s, sid))
    return [sid for _, sid in sorted(scores)[:k]]


def query(row: judge.Row) -> str:
    return " ".join([row.paraphrase, *(f for _, f in row.facts)])


# ---------------------------------------------------------------- selection


def mapped_rows() -> list[judge.Row]:
    """AQA knowledge rows with the keyword mapper's claims only (what the selector starts from)."""
    return [r for r in judge.load_rows(selected=False) if r.board == "AQA" and r.kind in judge.KNOWLEDGE_KINDS]


def candidates(row: judge.Row, keep: tuple[str, ...] = ()) -> list[str]:
    """The mapper's claims first, then `keep` (the row's earlier choice), then the retriever's best that read back
    differently from every claim already listed (many textbook sentences compile to the same claim), up to TOP_K
    after the mapper's. Kept claims fill retrieval slots, as they did when first chosen, so the list stays the same."""
    out = list(row.claim_ids)
    out += [c for c in dict.fromkeys(keep) if c not in out]
    seen = {readback.readback(c) for c in out}
    for c in retrieve(query(row), k=TOP_K * 3):
        if len(out) >= len(row.claim_ids) + TOP_K:
            break
        if (text := readback.readback(c)) not in seen:
            out.append(c)
            seen.add(text)
    return out


def select_input(row: judge.Row, cands: list[str]) -> str:
    lines = [f"Row ({row.board} {row.spec_id}, topic {row.topic}): {row.paraphrase}", ""]
    if row.facts:
        lines += ["Required facts:", *(f"{fid}. {fact}" for fid, fact in row.facts), ""]
    lines += ["Candidate claims:", *(f"{i}. {readback.readback(c)}" for i, c in enumerate(cands, 1))]
    return "\n".join(lines)


def input_sha256(row: judge.Row) -> str:
    """The row as the selector reads it, without candidates: a saved choice stands while this is unchanged."""
    return hashlib.sha256(f"{PROMPT_VERSION}\n{select_input(row, [])}".encode()).hexdigest()


def ids(field: str) -> list[str]:
    return [x for x in field.split(";") if x]


def compiled(c: str) -> bool:
    st = readback.statements()
    return c in st and st[c].compiled


def plan(row: judge.Row, saved: dict[str, str] | None, fresh: bool = False) -> tuple[list[str], list[str], list[str]]:
    """(candidates, earlier choice kept, new candidates the selector must look at) for one row. A row with no new
    candidate needs no call. With no usable earlier choice every candidate is new."""
    if fresh or not saved or saved["input_sha256"] != input_sha256(row):
        return (c := candidates(row)), [], c
    kept = [c for c in ids(saved["chosen_ids"]) if compiled(c)]
    cands = candidates(row, tuple(kept))
    offered = set(ids(saved["candidate_ids"]))
    return cands, kept, [c for c in cands if c not in offered]


def merge(saved: dict[str, str] | None, cands: list[str]) -> str:
    """Every claim offered to the row: this run's candidates, then earlier ones no longer offered."""
    old = ids(saved["candidate_ids"]) if saved else []
    return ";".join([*cands, *(c for c in old if c not in cands)])


def sample(rows: list[judge.Row]) -> list[judge.Row]:
    """The first trial: every row with pinned required facts, plus SAMPLE_OTHERS others fixed by a seed."""
    pinned = [r for r in rows if r.facts]
    others = random.Random(SAMPLE_SEED).sample([r for r in rows if not r.facts], SAMPLE_OTHERS)
    return pinned + others


def load(path: pathlib.Path = SELECTED_TSV) -> dict[tuple[str, str], dict[str, str]]:
    return {(r["board"], r["spec_id"]): r for r in judge.read_tsv(path)} if path.exists() else {}


def write(path: pathlib.Path, rows: dict[tuple[str, str], dict[str, str]], order: list[judge.Row]) -> None:
    rank = {r.key: i for i, r in enumerate(order)}
    for v in rows.values():
        v["reason"] = judge.redact(v["reason"])
    with path.open("w", encoding="utf-8", newline="") as f:
        w = csv.DictWriter(f, COLUMNS, delimiter="\t", lineterminator="\n")
        w.writeheader()
        for k in sorted(rows, key=lambda k: rank.get(k, len(rank))):
            w.writerow(rows[k])


def call(model: str, row: judge.Row, cands: list[str]) -> tuple[list[str], str, float, str]:
    if not cands:
        return [], "No candidate claims.", 0.0, "none"
    so, cost, resolved = judge.run_claude(model, select_input(row, cands), SYSTEM_PROMPT, SCHEMA)
    bad = [n for n in so["chosen"] if not 1 <= n <= len(cands)]
    if bad:
        raise RuntimeError(f"{row.spec_id}: claim numbers out of range {bad}")
    chosen = [cands[n - 1] for n in sorted(set(so["chosen"]))]
    return chosen, " ".join(so["reason"].split()), cost, resolved


def cmd_run(args: argparse.Namespace) -> None:
    rows = mapped_rows()
    todo = sample(rows) if args.sample else rows
    if args.rows:
        todo = [r for r in todo if r.spec_id in args.rows]
    out = pathlib.Path(args.out).resolve()
    judge.board_wording()  # fail before any paid call if the wording to check reasons against is missing
    saved = load(out)
    plans = {r.key: plan(r, saved.get(r.key), args.fresh) for r in todo}
    for r in todo:  # a row with nothing new keeps its choice; record what it was offered
        cands, kept, new = plans[r.key]
        if not new and r.key in saved and saved[r.key]["input_sha256"] == input_sha256(r):
            saved[r.key] |= {"chosen_ids": ";".join(kept), "candidate_ids": merge(saved[r.key], cands)}
    stale = {r.key for r in todo if args.fresh or saved.get(r.key, {}).get("input_sha256") != input_sha256(r)}
    pending = [(r, plans[r.key][0]) for r in todo if plans[r.key][2] or r.key in stale]
    print(f"{len(todo)} rows; {len(todo) - len(pending)} keep their choice; {len(pending)} to select with {args.model}")
    failures = waiting = 0
    if args.pending:
        judge.MODEL.pending()
    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        futures = {pool.submit(call, args.model, r, c): (r, c) for r, c in pending}
        for i, fut in enumerate(as_completed(futures), 1):
            r, c = futures[fut]
            try:
                chosen, reason, cost, resolved = fut.result()
            except judge.Pending:
                waiting += 1
                continue
            except Exception as e:  # noqa: BLE001 - a failed call is retried on the next run
                failures += 1
                print(f"  failed: {e}", file=sys.stderr)
                continue
            _, kept, new = plans[r.key]
            fresh_row = r.key in stale  # text changed, --fresh, or never selected: no history to keep
            if not fresh_row:  # an earlier choice stands: only claims new to the row may join it
                chosen = kept + [x for x in chosen if x in new and x not in kept]
            old = None if fresh_row else saved.get(r.key)
            saved[r.key] = {
                "board": r.board, "spec_id": r.spec_id, "input_sha256": input_sha256(r), "model": resolved,
                "cost_usd": f"{cost:.6f}", "chosen_ids": ";".join(chosen), "candidate_ids": merge(old, c),
                "reason": reason,
            }  # fmt: skip
            if i % 20 == 0:
                write(out, saved, rows)
                print(f"  {i}/{len(pending)}")
    write(out, saved, rows)
    if args.pending:
        print(f"{waiting} rows wait on {judge.MODEL.write_pending(args.pending)} model calls, written to {args.pending}")
    done = [saved[r.key] for r in todo if r.key in saved]
    cost = sum(float(v["cost_usd"]) for v in done)
    some = sum(bool(v["chosen_ids"]) for v in done)
    new = sum(bool(set(v["chosen_ids"].split(";")) - set(r.claim_ids) - {""}) for r in todo if (v := saved.get(r.key)))
    print(f"wrote {out}; cost of these {len(todo)} rows ${cost:.4f}; {failures} failed")
    print(f"{some} rows with a chosen claim; {new} with a claim the mapper had not picked")
    if failures:
        sys.exit(1)


def cmd_show(args: argparse.Namespace) -> None:
    row = next(r for r in judge.load_rows(selected=False) if r.key == (args.board, args.spec_id))
    print(select_input(row, plan(row, load().get(row.key))[0]))


def main(argv: list[str] | None = None) -> None:
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = p.add_subparsers(dest="cmd", required=True)
    r = sub.add_parser("run", help="choose claims for AQA knowledge rows and save them")
    r.add_argument("--model", required=True, help="claude CLI model alias or id (haiku, sonnet, opus)")
    r.add_argument("--out", default=str(SELECTED_TSV))
    r.add_argument("--sample", action="store_true", help="only the rows with required facts plus 30 seeded others")
    r.add_argument("--rows", nargs="+", metavar="SPEC_ID", help="only these AQA rows")
    r.add_argument("--fresh", action="store_true", help="choose again from scratch, ignoring the saved choice")
    r.add_argument("--jobs", type=int, default=6)
    r.add_argument("--pending", type=pathlib.Path, help="write uncached model calls here instead of running them")
    r.set_defaults(func=cmd_run)
    s = sub.add_parser("show", help="print what the selector reads for one row")
    s.add_argument("board")
    s.add_argument("spec_id")
    s.set_defaults(func=cmd_show)
    args = p.parse_args(argv)
    args.func(args)


if __name__ == "__main__":
    main()
