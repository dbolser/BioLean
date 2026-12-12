"""Atomic claims from Kimball's *Biology* pages, and the rule 5 check of a cheap model against a strong one (G1.10).

Input: page files written by `extract_kimball.py` (`data/textbook/source/kimball/pages/*.json`). Each
page is split into sentences here, so a claim's `source` is always a sentence of the page, word for
word. One model call a page reads the numbered sentences and returns claims in the record shape of
the OpenStax round (`data/textbook/claims/*.json`): claim, kind, bin, missing construct, entity
mentions, relation. Grounding (CURIEs) and the structured round-2 fields are later steps, as for OpenStax.

Every record carries the page URL, the licence and the attribution, because the source sentence is
quoted: John W. Kimball, *Biology* (LibreTexts), CC BY 3.0.

`compare` is the rule 5 sample: the first N claims of the strong model (in sentence order, not
`not_claim`) and every claim the cheap model made from the same sentences. A judge model marks, per
sentence, which strong claims a cheap claim states (recall) and whether each cheap claim is true to
its sentence (precision).

Usage:
    uv run python scripts/textbook/kimball_claims.py extract --pages 8.1 8.4 --model claude-haiku-5-5 --out data/textbook/kimball/sample/haiku.json
    uv run python scripts/textbook/kimball_claims.py compare --strong data/textbook/kimball/sample/opus.json --cheap data/textbook/kimball/sample/haiku.json --n 30 --judge claude-opus-5-5 --out data/textbook/kimball/sample/compare-haiku.json
"""
from __future__ import annotations

import argparse
import json
import pathlib
import re
import subprocess
import tempfile
from concurrent.futures import ThreadPoolExecutor

ROOT = pathlib.Path(__file__).resolve().parents[2]
PAGES = ROOT / "data/textbook/source/kimball/pages"
PROMPT_VERSION = "kimball-claims-v1"
KINDS = ["effect", "structural", "definitional", "process_description", "quantitative", "procedural", "other"]
CONTEXT_SENTENCES = 2  # the judge sees this many sentences before the one it checks
BINS = ["now", "with_context", "missing_construct", "not_claim"]

_ABBREV = r"(?<!\be\.g\.)(?<!\bi\.e\.)(?<!\bvs\.)(?<!\bcf\.)(?<!\bFig\.)(?<!\bDr\.)(?<!\bMr\.)(?<!\bca\.)(?<!\bet al\.)(?<!\bp\.)"
_SPLIT = re.compile(_ABBREV + r"(?<=[.!?])[\"')\]]?\s+(?=[A-Z0-9\"'(\[])")


def sentences(text: str) -> list[str]:
    """Split a paragraph into sentences; every piece is a substring of `text`."""
    out, start = [], 0
    for m in _SPLIT.finditer(text):
        end = m.start() + len(m.group(0).rstrip())
        out.append(text[start:end].strip())
        start = m.end()
    out.append(text[start:].strip())
    return [s for s in out if s]


def page_sentences(page: dict) -> list[dict]:
    """Numbered sentences of a page, with their section heading."""
    out = []
    for b in page["blocks"]:
        for s in sentences(b["text"]):
            out.append({"n": len(out) + 1, "heading": b["heading"], "text": s})
    return out


def load_page(number: str, pages: pathlib.Path = PAGES) -> dict:
    page = json.loads((pages / f"{number}.json").read_text(encoding="utf-8"))
    if page["licence"] != "CC BY 3.0":
        raise SystemExit(f"page {number} is {page['licence']}, not CC BY 3.0: not used")
    return page


SYSTEM_PROMPT = """\
You turn biology textbook sentences into atomic claims for a formal knowledge base.

For each numbered sentence, write the claims it states, each one standalone and short:
- One claim states one thing: one relation, one cause, one quantity or one definition. Split a \
sentence that states several things. Replace pronouns with what they refer to, using the earlier \
sentences and the section heading.
- Stay true to the sentence. Do not add facts, examples or hedges it does not have; keep its \
quantifiers ("most", "some", "in peas") and numbers.
- A sentence that states nothing about biology (narrative, history of who did what, a reference to \
a figure, an instruction to the reader) gets one record with bin "not_claim" and claim null.

Fields:
- kind: effect (X raises, lowers, causes or regulates Y), structural (part of, located in, made of, \
has), definitional (X is a Y; a term defined), process_description (steps of a process), \
quantitative (numbers, ratios, sizes), procedural (a method or experiment), other.
- bin: "now" if the claim is a signed effect between two named things (X increases or decreases Y) \
that holds without stating a species, tissue or condition; "with_context" if it is such an effect \
but holds only in a stated species, tissue, stage or condition; "missing_construct" for every other \
claim; "not_claim" as above.
- missing_construct: for bin missing_construct, the relation or construct the claim needs, in a few \
words (is_a, has_part, located_in, ratio, sequence, necessity, disjunction, ...); otherwise null.
- entities: the biological things the claim names, as short canonical noun phrases (singular, no \
article), e.g. "allele", "homologous chromosome", "Pisum sativum".
- relation: the main relation in a few words (e.g. "is_a", "part_of", "increases", "segregates \
into"), or null.
"""

CLAIMS_SCHEMA = {
    "type": "object",
    "properties": {"records": {"type": "array", "items": {
        "type": "object",
        "properties": {
            "sentence": {"type": "integer"},
            "claim": {"type": ["string", "null"]},
            "kind": {"type": "string", "enum": KINDS},
            "bin": {"type": "string", "enum": BINS},
            "missing_construct": {"type": ["string", "null"]},
            "entities": {"type": "array", "items": {"type": "string"}},
            "relation": {"type": ["string", "null"]},
        },
        "required": ["sentence", "claim", "kind", "bin", "missing_construct", "entities", "relation"],
    }}},
    "required": ["records"],
}  # fmt: skip


def call(model: str, system: str, prompt: str, schema: dict) -> tuple[dict, float, str]:
    """One model call through the `claude` CLI with no tools and no settings, from an empty folder
    (as `scripts/coverage/write_facts.py`); returns (structured output, cost in USD, model id)."""
    cmd = ["claude", "-p", prompt, "--model", model, "--system-prompt", system, "--tools", "",
           "--setting-sources", "", "--no-session-persistence", "--output-format", "json",
           "--json-schema", json.dumps(schema)]  # fmt: skip
    with tempfile.TemporaryDirectory() as cwd:
        proc = subprocess.run(cmd, check=False, capture_output=True, text=True, timeout=1200, cwd=cwd)
    if proc.returncode != 0:
        raise RuntimeError(f"claude exited {proc.returncode}: {proc.stderr[-500:]}")
    out = json.loads(proc.stdout)
    so = out.get("structured_output") or json.loads(out["result"])
    resolved = ",".join(sorted(out.get("modelUsage", {}))) or model
    return so, float(out.get("total_cost_usd", 0.0)), resolved


def page_prompt(page: dict, sents: list[dict]) -> str:
    lines = [f"Page: {page['title']}", ""]
    heading = None
    for s in sents:
        if s["heading"] != heading:
            heading = s["heading"]
            lines.append(f"## {heading}" if heading else "")
        lines.append(f"{s['n']}. {s['text']}")
    return "\n".join(lines)


def records(page: dict, sents: list[dict], out: dict, model: str, cost: float) -> list[dict]:
    """The model's output as claim records; sentence numbers outside the page are dropped and counted."""
    by_n = {s["n"]: s for s in sents}
    recs, per = [], {}
    for r in sorted(out["records"], key=lambda r: r["sentence"]):
        s = by_n.get(r["sentence"])
        if s is None:
            continue
        per[s["n"]] = per.get(s["n"], 0) + 1
        not_claim = r["bin"] == "not_claim" or not r["claim"]
        recs.append({
            "id": f"kimball-{page['page']}-s{s['n']}-{per[s['n']]}",
            "page": page["page"], "url": page["url"], "licence": page["licence"],
            "attribution": "John W. Kimball, Biology (LibreTexts), CC BY 3.0",
            "sentence": s["n"], "heading": s["heading"], "source": s["text"],
            "claim": None if not_claim else r["claim"], "kind": r["kind"],
            "bin": "not_claim" if not_claim else r["bin"],
            "missing_construct": r["missing_construct"] if r["bin"] == "missing_construct" else None,
            "entities": [{"text": e, "curie": None, "ontology": None, "verified": False} for e in r["entities"]],
            "relation": r["relation"], "context": {}, "lean": None,
            "model": model, "prompt_version": PROMPT_VERSION,
        })  # fmt: skip
    if recs:
        recs[0]["cost_usd"] = cost  # the page's cost on its first record; cmd_extract also counts pages with none
    return recs


def cmd_extract(args: argparse.Namespace) -> None:
    def one(number: str) -> list[dict]:
        page = load_page(number)
        sents = page_sentences(page)
        out, cost, resolved = call(args.model, SYSTEM_PROMPT, page_prompt(page, sents), CLAIMS_SCHEMA)
        return records(page, sents, out, resolved, cost), cost

    with ThreadPoolExecutor(max_workers=args.jobs) as ex:
        done = list(ex.map(one, args.pages))
    recs = [r for page, _ in done for r in page]
    paid = sum(c for _, c in done)  # includes pages that gave no records
    args.out.parent.mkdir(parents=True, exist_ok=True)
    args.out.write_text(json.dumps(recs, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")
    claims = [r for r in recs if r["bin"] != "not_claim"]
    print(f"{len(recs)} records, {len(claims)} claims from {len(args.pages)} pages; cost ${paid:.4f}")


def sample(strong: list[dict], n: int) -> list[dict]:
    """The first n strong claims in page and sentence order."""
    return [r for r in strong if r["bin"] != "not_claim"][:n]


JUDGE_SYSTEM = """\
You check claims that two extractors wrote from one textbook sentence. Reference claims come from \
one extractor, candidate claims from another.

For each reference claim: which candidate claims, together, state the same thing (same relation, \
same things, same quantifier and numbers)? Wording may differ. An empty list means no candidate \
states it.
For each candidate claim: is it true to the sentence (stated or directly implied by it, read with \
its section heading and the sentences before it, and not adding facts, numbers or certainty the \
sentence lacks)? A claim may name things from the sentences before, but must state what this \
sentence says.
"""

JUDGE_SCHEMA = {
    "type": "object",
    "properties": {
        "reference": {"type": "array", "items": {"type": "object", "properties": {
            "id": {"type": "string"}, "stated_by": {"type": "array", "items": {"type": "string"}}},
            "required": ["id", "stated_by"]}},
        "candidate": {"type": "array", "items": {"type": "object", "properties": {
            "id": {"type": "string"}, "faithful": {"type": "boolean"}, "reason": {"type": "string"}},
            "required": ["id", "faithful", "reason"]}},
    },
    "required": ["reference", "candidate"],
}  # fmt: skip


def judge_prompt(source: str, heading: str, ref: list[dict], cand: list[dict], before: list[str] = ()) -> str:
    lines = [f"Section heading: {heading or '(none)'}"]
    lines += [f"Sentences before it, for context only: {' '.join(before)}"] if before else []
    lines += [f"Sentence: {source}", "", "Reference claims:"]
    lines += [f"- {r['id']}: {r['claim']}" for r in ref]
    lines += ["", "Candidate claims:"]
    lines += [f"- {c['id']}: {c['claim']}" for c in cand] or ["(none)"]
    return "\n".join(lines)


def before(sents: list[dict], n: int, k: int = CONTEXT_SENTENCES) -> list[str]:
    """Up to k sentences before sentence n under the same heading: a claim may name what they name."""
    heading = sents[n - 1]["heading"]
    return [s["text"] for s in sents[max(0, n - 1 - k) : n - 1] if s["heading"] == heading]


def cmd_compare(args: argparse.Namespace) -> None:
    strong = json.loads(args.strong.read_text(encoding="utf-8"))
    cheap = json.loads(args.cheap.read_text(encoding="utf-8"))
    ref = sample(strong, args.n)
    keys = list(dict.fromkeys((r["page"], r["sentence"]) for r in ref))
    src = {(r["page"], r["sentence"]): r for r in strong}
    sents = {p: page_sentences(load_page(p)) for p in {k[0] for k in keys}}

    def one(key: tuple[str, int]) -> dict:
        rs = [r for r in ref if (r["page"], r["sentence"]) == key]
        cs = [c for c in cheap if (c["page"], c["sentence"]) == key and c["bin"] != "not_claim"]
        out, cost, resolved = call(args.judge, JUDGE_SYSTEM, judge_prompt(src[key]["source"], src[key]["heading"], rs, cs, before(sents[key[0]], key[1])), JUDGE_SCHEMA)
        return {"page": key[0], "sentence": key[1], "source": src[key]["source"], "reference": rs,
                "candidate": cs, "judge": out, "judge_model": resolved, "cost_usd": cost}  # fmt: skip

    with ThreadPoolExecutor(max_workers=args.jobs) as ex:
        results = list(ex.map(one, keys))
    summary = summarise(results, cheap, keys)
    args.out.parent.mkdir(parents=True, exist_ok=True)
    args.out.write_text(json.dumps({"summary": summary, "sentences": results}, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")
    print(json.dumps(summary, indent=1))


def summarise(results: list[dict], cheap: list[dict], keys: list[tuple[str, int]]) -> dict:
    """Recall of the reference claims, faithfulness of the candidates, and kind and bin agreement
    on each reference claim stated by exactly one candidate."""
    ref_n = stated = cand_n = faithful = pairs = same_kind = same_bin = 0
    for res in results:
        cand = {c["id"]: c for c in res["candidate"]}
        marks = {m["id"]: m for m in res["judge"]["candidate"]}
        for c in res["candidate"]:
            cand_n += 1
            faithful += bool(marks.get(c["id"], {}).get("faithful"))
        by_id = {m["id"]: [x for x in m["stated_by"] if x in cand] for m in res["judge"]["reference"]}
        for r in res["reference"]:
            ref_n += 1
            hits = by_id.get(r["id"], [])
            stated += bool(hits)
            if len(hits) == 1:
                pairs += 1
                same_kind += cand[hits[0]]["kind"] == r["kind"]
                same_bin += cand[hits[0]]["bin"] == r["bin"]
    in_sample = [c for c in cheap if (c["page"], c["sentence"]) in set(keys)]
    return {"reference_claims": ref_n, "stated_by_candidate": stated, "candidate_claims": cand_n,
            "candidate_faithful": faithful, "one_to_one_pairs": pairs, "same_kind": same_kind,
            "same_bin": same_bin, "sentences": len(keys),
            "candidate_not_claim_records": sum(c["bin"] == "not_claim" for c in in_sample),
            "judge_cost_usd": round(sum(r["cost_usd"] for r in results), 4)}  # fmt: skip


def main(argv: list[str] | None = None) -> None:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = ap.add_subparsers(dest="cmd", required=True)
    e = sub.add_parser("extract", help="claims from pages with one model")
    e.add_argument("--pages", nargs="+", required=True, help="page numbers, e.g. 8.1 8.4")
    e.add_argument("--model", required=True)
    e.add_argument("--out", type=pathlib.Path, required=True)
    e.add_argument("--jobs", type=int, default=4)
    e.set_defaults(fn=cmd_extract)
    c = sub.add_parser("compare", help="rule 5: a cheap model's claims against a strong model's")
    c.add_argument("--strong", type=pathlib.Path, required=True)
    c.add_argument("--cheap", type=pathlib.Path, required=True)
    c.add_argument("--n", type=int, default=30)
    c.add_argument("--judge", required=True)
    c.add_argument("--out", type=pathlib.Path, required=True)
    c.add_argument("--jobs", type=int, default=4)
    c.set_defaults(fn=cmd_compare)
    args = ap.parse_args(argv)
    args.fn(args)


if __name__ == "__main__":
    main()
