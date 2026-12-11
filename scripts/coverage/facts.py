"""Heading rows and their pinned required facts (task G1.13).

A specification row is a *heading* when our paraphrase names a topic or sets a task ("how arteries
are built to suit their jobs", "explain why enzymes are specific") but does not itself state the
biology. A judge given such a row has to supply the expected content from its own knowledge, so the
answer is not pinned by any file. `data/alevel/required_facts.tsv` pins it: for each heading row, a
short list of facts in our own words that an A-level answer must contain. The judge then checks the
claims against that list, fact by fact (`judge.py`).

`is_heading` is a rule over our own paraphrase, so it needs no model and no board wording:

1. the paraphrase opens with a question word or an instruction (how, why, what; explain, outline,
   account for, use, identify, ...), or
2. it opens with a noun that only names a topic (structure of, key features of, principles of, ...)
   and has no colon or semicolon introducing the content, or
3. its id is in `ALSO_HEADING` (topic names the two patterns miss), and
4. its id is not in `NOT_HEADING` (rows the patterns catch that do state their biology).

Usage:
    uv run python scripts/coverage/facts.py            # counts by section
    uv run python scripts/coverage/facts.py --list     # every AQA knowledge heading row
"""
from __future__ import annotations

import argparse
import collections
import csv
import pathlib
import re
from functools import cache

ROOT = pathlib.Path(__file__).resolve().parents[2]
SPEC_TSV = ROOT / "data/alevel/spec.tsv"
FACTS_TSV = ROOT / "data/alevel/required_facts.tsv"
FACT_COLUMNS = ["board", "spec_id", "fact_id", "fact"]
KNOWLEDGE_KINDS = ("fact", "process", "quantity")
MAX_FACT_WORDS = 30

# 1. Question words and instructions. "Understand that ..." and "Recognise that ..." go on to state
# something, so only their "how", "why" and "which" forms count.
_ASKS = re.compile(
    r"^(how|why|what|where|outline|explain|account for|be able to|use|using|identify|judge|weigh up|"
    r"tell apart|link|connect|give reasons|interpret|comparing|given|"
    r"(understand|recognise) (how|why|which))\b",
    re.IGNORECASE,
)
# 2. Nouns that name a topic without saying anything about it.
_NAMES = re.compile(
    r"^(the |basic |overall |key )*(structure|anatomy|layout|features|principles|part played|effects?|"
    r"order of events|locations|applications|ideas?|significance|model)\b",
    re.IGNORECASE,
)
_INTRODUCES_CONTENT = re.compile(r"[:;]")

# 3. Rows that neither pattern catches: all 301 AQA knowledge rows were read by hand (2026-12-12).
ALSO_HEADING = frozenset(("AQA", i) for i in (
    "3.1.2-4",     # says the two glucose isomers exist and that "their structures should be known"
    "3.1.4.1-7",   # asks to connect function to the four levels of structure, which it does not describe
    "3.1.4.2-2",   # "Enzyme action as described by the induced-fit model."
    "3.1.4.2-5",   # "Effect on rate ... of:" a list of factors with no effects
    "3.2.1.1-1",   # a list of cell parts, "their structure and role"
    "3.2.3-2",     # "In the fluid-mosaic model, how ... are arranged and move"
    "3.3.2-2",     # names a trade-off in insects and xerophytes, not the features
    "3.3.2-5",     # "Lung ventilation and gas exchange; breathing mechanics including ..."
    "3.3.4.1-2",   # "oxygen loading, carriage and unloading explained using the ... curve"
    "3.3.4.1-4",   # "Overall layout of mammalian blood circulation; ..."
    "3.3.4.1-7",   # "Capillary structure and why capillary beds matter ...; how tissue fluid forms"
    "3.3.4.2-1",   # names the cohesion-tension theory without stating it
    "3.3.4.2-2",   # names the mass flow hypothesis without stating it
    "3.4.4-8",     # names two kinds of selection and an example of each
    "3.5.4-7",     # "Environmental problems caused by fertiliser use, such as ..."
    "3.6.1.2-4",   # "Human retina: explain differences in ..."
    "3.6.1.3-1",   # "cover what the SAN, the AVN and the Purkyne tissue each do"
    "3.6.3-2",     # "Skeletal muscle structure at gross and microscopic level, ..."
    "3.6.3-6",     # "Slow-twitch and fast-twitch skeletal muscle fibres: how they are built, ..."
    "3.7.3-7",     # "Allopatric speciation and sympatric speciation."
    "3.7.4-6",     # "Primary succession, running from pioneer species ... to a climax community."
    "3.8.2.1-6",   # "Unipotent cells, with cardiomyocyte formation as the example."
    "3.8.2.2-2",   # "Epigenetic regulation of eukaryotic gene expression."
    "3.8.4.3-2",   # "Genetic fingerprinting of ... fragments, and how it is used to ..."
))  # fmt: skip
# 4. Rows the patterns catch that do state their biology, checked by hand.
NOT_HEADING = frozenset({
    ("AQA", "3.5.3-9"),    # "Understand how farming methods ... by cutting ... and by lowering ..." says how
    ("AQA", "3.6.2.1-6"),  # "How fast an impulse travels depends on ..." is a statement
})


def is_heading(board: str, spec_id: str, paraphrase: str) -> bool:
    """True when the paraphrase names a topic or sets a task instead of stating biology."""
    key = (board, spec_id)
    if key in NOT_HEADING:
        return False
    if key in ALSO_HEADING or _ASKS.match(paraphrase):
        return True
    return bool(_NAMES.match(paraphrase)) and not _INTRODUCES_CONTENT.search(paraphrase)


def section(spec_id: str) -> str:
    """The top-level specification section of a row id: "3.1" for "3.1.4.2-5"."""
    return ".".join(spec_id.split("-")[0].split(".")[:2])


def _read_tsv(path: pathlib.Path) -> list[dict[str, str]]:
    with path.open(encoding="utf-8", newline="") as f:
        return list(csv.DictReader(f, delimiter="\t"))


@cache
def load_facts(path: pathlib.Path = FACTS_TSV) -> dict[tuple[str, str], tuple[tuple[str, str], ...]]:
    """(board, spec_id) -> ((fact_id, fact), ...) in file order."""
    out: dict[tuple[str, str], list[tuple[str, str]]] = collections.defaultdict(list)
    if path.exists():
        for r in _read_tsv(path):
            out[(r["board"], r["spec_id"])].append((r["fact_id"], r["fact"]))
    return {k: tuple(v) for k, v in out.items()}


def heading_rows(board: str = "AQA") -> list[dict[str, str]]:
    """The board's knowledge rows that are headings, in specification order."""
    return [
        r for r in _read_tsv(SPEC_TSV)
        if r["board"] == board and r["kind"] in KNOWLEDGE_KINDS and is_heading(board, r["spec_id"], r["paraphrase"])
    ]  # fmt: skip


def summary(board: str = "AQA") -> dict[str, dict[str, int]]:
    """Per section: knowledge rows, heading rows, heading rows with pinned facts, facts."""
    facts = load_facts()
    out: dict[str, dict[str, int]] = {}
    for r in _read_tsv(SPEC_TSV):
        if r["board"] != board or r["kind"] not in KNOWLEDGE_KINDS:
            continue
        s = out.setdefault(section(r["spec_id"]), {"rows": 0, "headings": 0, "pinned": 0, "facts": 0})
        s["rows"] += 1
        if is_heading(board, r["spec_id"], r["paraphrase"]):
            s["headings"] += 1
            pinned = facts.get((board, r["spec_id"]), ())
            s["pinned"] += bool(pinned)
            s["facts"] += len(pinned)
    return out


def main(argv: list[str] | None = None) -> None:
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("--board", default="AQA", choices=["AQA", "OCR"])
    p.add_argument("--list", action="store_true", help="print each heading row")
    args = p.parse_args(argv)
    if args.list:
        facts = load_facts()
        for r in heading_rows(args.board):
            n = len(facts.get((args.board, r["spec_id"]), ()))
            print(f"{r['spec_id']}\t{n} facts\t{r['paraphrase']}")
        return
    res = summary(args.board)
    total = {k: sum(s[k] for s in res.values()) for k in ("rows", "headings", "pinned", "facts")}
    print(f"{args.board} knowledge rows: {total['headings']} of {total['rows']} are headings; "
          f"{total['pinned']} have pinned facts ({total['facts']} facts).")
    print(f"{'section':<9}{'rows':>6}{'headings':>10}{'pinned':>8}{'facts':>7}")
    for name, s in res.items():
        print(f"{name:<9}{s['rows']:>6}{s['headings']:>10}{s['pinned']:>8}{s['facts']:>7}")


if __name__ == "__main__":
    main()
