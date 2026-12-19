"""G3.28: find the sentences that name both ends of a link, in PMC full text, and seed their papers.

When the evidence search stalls one paper short, a person (or agent) looks for the sentence by hand: a Europe PMC
query, each hit's full text from NCBI PMC, the sentences that name the link's agent and its target (and, if asked, a
causal verb). G3.15ag, G3.15p-gaucher-next-d, -e, -f and G3.15ah-b, e each wrote that search afresh; this is it.

  search  Europe PMC queries (a full-text co-mention query, or a `TITLE:` search as in G3.21a-d-i-h and G3.15ah-e),
          then for each hit its title, abstract and, with a PMC id, full-text body, split into sentences; a sentence is
          kept when every `--term` regex matches it (case ignored). Writes a TSV, one row a sentence, for reading.
  seed    add chosen PMIDs to one link's `seed_pmids` in a links file: the form `link_evidence.py run --max-papers 0
          --keep-earlier` (the seeds-only run) reads. With `--from` (a `search` TSV cut down to the sentences you
          chose), the PMIDs are its rows' and each sentence goes in the link's `seed_sentences`, so the run keeps
          that sentence's full-text paragraph (C21-a). The links file is the record: `skeleton_links.py`,
          `symptom_placement.py links` and `parkinsons_step_links.py` keep a link's seeds and sentences on a rerun
          (`links_file.keep_seeds`, G3.28-b), so no table needs the seed too.

Searches and full texts go through `link_evidence.py`'s cache (`~/.cache/biolean/evidence`), so a rerun reads no
network. Full texts come from NCBI PMC `efetch` one at a time: NCBI answers 429 above about 3 requests a second
without `NCBI_API_KEY`.

Usage (G3.15ah-e's search):
    uv run python scripts/evidence/sentence_search.py search \\
        --query 'TITLE:(dopamine OR dopaminergic) AND TITLE:(bradykinesia OR akinesia OR hypokinesia)' --n 100 \\
        --sort 'CITED desc' --term 'dopamin|nigrostriatal' --term 'bradykinesia' --out /tmp/x/sentences.tsv
    # cut sentences.tsv down to the sentences that say the link, then
    uv run python scripts/evidence/sentence_search.py seed --links data/evidence/rett_syndrome_symptom_links.json \\
        --id dopaminergicDeficit__bradykinesia --from /tmp/x/sentences.tsv
"""

from __future__ import annotations

import argparse
import csv
import json
import re
import sys
from collections.abc import Iterable, Iterator
from pathlib import Path
from typing import Any

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "scripts/evidence"))
import link_evidence as le  # noqa: E402
import links_file as lf  # noqa: E402

COLUMNS = ["pmid", "pmcid", "year", "where", "title", "sentence"]
# Words a full stop ends that do not end a sentence ("et al.", "Fig.", "e.g."): no split after them.
_ABBREV = re.compile(r"\b(?:[Aa]l|[Ff]igs?|e\.g|i\.e|vs|[Rr]efs?|approx|cf|resp|spp?)\.$|\b[A-Z]\.$")
_SPLIT = re.compile(r"(?<=[.!?])\s+(?=[\"'(\[]?[A-Z0-9])")
EPMC_MAX = 1000  # Europe PMC's largest page


def sentences(text: str) -> list[str]:
    """`text` split at a full stop, question or exclamation mark followed by a capital or digit, except after a
    common abbreviation or an initial."""
    out: list[str] = []
    for piece in _SPLIT.split(" ".join(text.split())):
        if out and _ABBREV.search(out[-1]):
            out[-1] += " " + piece
        else:
            out.append(piece)
    return [s for s in out if s]


def matching(text: str, terms: list[re.Pattern[str]]) -> list[str]:
    """The sentences of `text` every term matches, each once, in order."""
    return list(dict.fromkeys(s for s in sentences(text) if all(t.search(s) for t in terms)))


def paper_sentences(hit: dict[str, Any], xml: str | None, terms: list[re.Pattern[str]]) -> Iterator[dict[str, str]]:
    """The kept sentences of one Europe PMC hit: title, abstract, then full-text body (`xml`, if any)."""
    paper = le.Paper.from_epmc(hit)
    parts = [("title", paper.title), ("abstract", paper.abstract)]
    parts += [("body", p) for p in (le.full_text_paragraphs(xml) if xml else [])]
    seen: set[str] = set()
    for where, text in parts:
        for s in matching(text, terms):
            if s not in seen:
                seen.add(s)
                yield {"pmid": paper.pmid, "pmcid": paper.pmcid, "year": paper.year, "where": where,
                       "title": paper.title, "sentence": s}


def hits(epmc: le.EuropePMC, queries: Iterable[tuple[str, int]], sort: str) -> list[dict[str, Any]]:
    """Each query's first n hits, in query then rank order, each paper once."""
    out: dict[str, dict[str, Any]] = {}
    for q, n in queries:
        for h in epmc.search(q, n, sort):
            out.setdefault(str(h.get("pmid", "")), h)
    return [h for pmid, h in out.items() if pmid]


def search(epmc: le.EuropePMC, queries: list[tuple[str, int]], sort: str, terms: list[str],
           full_text: bool = True) -> tuple[list[dict[str, str]], dict[str, int]]:
    """The kept sentences of every hit, and counts (papers, with a full text, papers with a kept sentence)."""
    pats = [re.compile(t, re.IGNORECASE) for t in terms]
    rows: list[dict[str, str]] = []
    found = hits(epmc, queries, sort)
    texts = 0
    for i, h in enumerate(found, 1):
        pmcid = h.get("pmcid") or ""
        xml = epmc.full_text(pmcid) if full_text and pmcid else None
        texts += xml is not None
        rows += paper_sentences(h, xml, pats)
        if i % 50 == 0:
            print(f"{i} of {len(found)} papers read", file=sys.stderr)
    return rows, {"papers": len(found), "full_texts": texts, "papers_kept": len({r["pmid"] for r in rows})}


def add_seeds(data: dict[str, Any], link_id: str, pmids: list[str],
              found: dict[str, list[str]] | None = None) -> list[str]:
    """Append `pmids` to the link's `seed_pmids` (each once, earlier seeds first), and each `found` sentence
    ({pmid: [sentence, ...]}) to its `seed_sentences` (each once, placed after `seed_pmids`); the PMIDs that are new."""
    i = next((i for i, x in enumerate(data["links"]) if x["id"] == link_id), None)
    if i is None:
        raise SystemExit(f"no link {link_id!r} in the links file")
    link = data["links"][i]
    old = link.get("seed_pmids", [])
    new = [p for p in dict.fromkeys(pmids) if p not in old]
    sentences = {p: list(v) for p, v in link.get("seed_sentences", {}).items()}
    for p, more in (found or {}).items():
        sentences[p] = list(dict.fromkeys([*sentences.get(p, []), *more]))
    seeded = {k: v for k, v in link.items() if k != "seed_sentences"} | {"seed_pmids": old + new}
    data["links"][i] = lf.keep_seeds(seeded, {"seed_sentences": sentences})
    return new


def chosen(path: Path, pmids: list[str]) -> dict[str, list[str]]:
    """The sentences of a `search` TSV, by PMID, in file order (only `pmids`' rows, if any are named)."""
    with path.open(encoding="utf-8", newline="") as f:
        rows = [r for r in csv.DictReader(f, delimiter="\t") if not pmids or r["pmid"] in pmids]
    out: dict[str, list[str]] = {}
    for r in rows:
        out.setdefault(r["pmid"], []).append(r["sentence"])
    return out


def cmd_search(a: argparse.Namespace) -> None:
    ns = a.n or [200]
    if len(ns) not in (1, len(a.query)):
        raise SystemExit(f"{len(ns)} --n for {len(a.query)} --query: give one for all, or one for each")
    if max(ns) > EPMC_MAX:
        raise SystemExit(f"--n {max(ns)}: Europe PMC gives at most {EPMC_MAX} hits a query; split the query")
    epmc = le.EuropePMC(le.Cache(Path(a.cache)))
    queries = list(zip(a.query, ns * len(a.query) if len(ns) == 1 else ns))
    rows, n = search(epmc, queries, a.sort, a.term, full_text=not a.no_full_text)
    a.out.parent.mkdir(parents=True, exist_ok=True)
    with a.out.open("w", encoding="utf-8", newline="") as f:
        w = csv.DictWriter(f, COLUMNS, delimiter="\t", lineterminator="\n")
        w.writeheader()
        w.writerows(rows)
    print(f"{a.out}: {len(rows)} sentences in {n['papers_kept']} papers, of {n['papers']} papers "
          f"({n['full_texts']} with full text)")


def cmd_seed(a: argparse.Namespace) -> None:
    found = chosen(a.from_, a.pmids) if a.from_ else {}
    if a.from_ and not found:
        raise SystemExit(f"{a.from_}: no sentence rows" + (f" for {', '.join(a.pmids)}" if a.pmids else ""))
    if not a.pmids and not found:
        raise SystemExit("name the PMIDs, or give --from a search TSV")
    data = json.loads(a.links.read_text(encoding="utf-8"))
    new = add_seeds(data, a.id, [*a.pmids, *found], found)
    lf.write(a.links, data)
    print(f"{a.links}: {a.id} gains {len(new)} seed(s): {', '.join(new) or 'none'}; "
          f"{sum(map(len, found.values()))} found sentence(s) recorded")


def main(argv: list[str] | None = None) -> None:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    sub = parser.add_subparsers(dest="cmd", required=True)
    s = sub.add_parser("search", help="keep the sentences every --term names, from Europe PMC hits' full texts")
    s.add_argument("--query", action="append", required=True,
                   help="a Europe PMC query (repeat for more; each paper is read once). Add OPEN_ACCESS:y to keep to "
                        "papers whose full text PMC serves")
    s.add_argument("--term", action="append", required=True,
                   help="a regex (case ignored) a kept sentence must match; repeat: every one must match")
    s.add_argument("--n", type=int, action="append",
                   help="hits a query (at most 1000; default 200): one for every query, or one each, in order")
    s.add_argument("--sort", default="", help="Europe PMC sort, e.g. 'CITED desc'; default relevance")
    s.add_argument("--no-full-text", action="store_true", help="titles and abstracts only")
    s.add_argument("--out", type=Path, required=True, help="the TSV of kept sentences")
    s.add_argument("--cache", default=str(le.DEFAULT_CACHE))
    s.set_defaults(fn=cmd_search)
    d = sub.add_parser("seed", help="add PMIDs to one link's seed_pmids, for a seeds-only run")
    d.add_argument("--links", type=Path, required=True)
    d.add_argument("--id", required=True, help="the link's id")
    d.add_argument("--from", dest="from_", type=Path,
                   help="a `search` TSV cut down to the chosen sentences: seeds its PMIDs (only those named, if any) "
                        "and records each sentence in the link's seed_sentences")
    d.add_argument("pmids", nargs="*")
    d.set_defaults(fn=cmd_seed)
    a = parser.parse_args(argv)
    a.fn(a)


if __name__ == "__main__":
    main()
