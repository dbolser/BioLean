"""G3.5: the evidence search for causal links, as one script (program 12's method).

One link in (agent, effect, target, disease context); sourced quotes and their marks out.

    search   a searcher model writes Europe PMC queries for and against the link; the script runs
             them (title, abstract, year, PMCID, open access flag).
    read     the text of each paper is its abstract, plus, when the paper is open access, the
             paragraphs of its full text that share the most words with the link.
    extract  the searcher model proposes quotes for and against, copied from that text.
    match    the script checks each quote word for word against the paper's text (whitespace,
             quote marks, dashes and markup normalised; case kept). A quote that does not match
             stays in the marks file and is never sound.
    check    a checker model (default Haiku) marks each matched quote with E1's test from
             program 12: does it say this link, in the right direction? Mark: supports, refutes or
             irrelevant; sound or not.
    write    a marks file (TSV, one row per quote, with PMID, quote, mark, models and cost), a
             summary (JSON, with cost per sound quote), and Lean `Statement` declarations holding
             the sound quotes, in the format of `BioLean/Stress/Parkinsons/Statements.lean`.

Models run through the `claude` CLI (`claude -p`, no tools), which reports the cost of each call.
Any object with the `Model` call signature can stand in (the tests use fakes). Europe PMC responses
and model replies are cached on disk, so a rerun costs nothing and gives the same marks. A checked quote is also cached
by its link, PMID and quote, so it stays free with the same mark when its paper's record changes text (C17).

When the CLI cannot run, `run` and `check` take `--pending FILE`: uncached model calls go to FILE
instead (biolean/model_calls.py: `split` it for subagents, `fill` their answers, rerun). A link
whose calls wait writes no marks row (its rows from an earlier marks.tsv are kept) and the summary
counts it in `links_waiting`. The stages depend on each other (queries, then extraction of the
papers they find, then the checker on the quotes found), so a run needs up to three rounds of
answers per link, five when it has seed papers that leave it short of the bar.

Chosen sentences (C21-d, G3.12r-f): a sentence a person recorded for a seed paper (`seed_sentences`, written by
`sentence_search.py seed --from`) goes to the checker as a proposed quote beside the extractor's, so the extractor can
no longer skip it. It passes the same word-for-word match and the same checker; its `searcher_model` reads "seed sentence".

Rereading (G3.10d): `--extractor-model` lets another model read the papers for quotes while the searcher's queries
(and so the papers) stay as cached, and `--keep-earlier` keeps the run links' quotes from the earlier marks.tsv
(checked again from the cache), so a new extractor or a larger `--max-papers` only adds quotes. A seeds-only run
(`--max-papers 0`) keeps them whether or not it is given `--keep-earlier` (G3.21a-d-i-t-b-a-b). Those checks come back
as the first checker's: an earlier row whose verdict a recheck set falls back to the first checker's mark unless the
run is given the same `--recheck` (or `review --recheck` follows), and `run` warns when that happens (C21-e-fa-a).

Recheck: a stronger checker (Opus) reruns `check` on the quotes the first checker marked sound, into a `*-opus/` folder.
`run --recheck DIR` takes each quote's mark, sound flag, reason and where it was found from DIR/marks.tsv when DIR
holds that quote and judged it otherwise (`apply_recheck`), so the
marks file, the summary and the Lean statements say what the recheck said; reviewer rejections (`--rejected`) still
apply after it. Rows kept from an earlier marks.tsv (links that wait, or that `--ids` leaves out) keep their marks as
written. `review` applies a recheck and the rejections to the marks already in `--out` and writes them, the summary's
evidence counts and the Lean statements again, with no search and no model call. Before this option the recheck only removed quotes through `rejected.tsv`, so a quote the recheck turned to
refutes kept the first checker's supports in Lean (G-INHBB-03, PR 125).
Each row records the statement its checker judged (`statement` column, since G3.21a-d-i-e) and a hash of all the
checker was told about the link (`link_hash`: statement, context and meaning, since C21-e-fa-c). A recheck row judged
under another link than today's (moved to another step or sign, or its meaning rewritten) is not applied, and is named
on stderr; `review` names such rows in the marks it reviews too, and leaves their verdicts as they are.
`scripts/evidence/stamp_link_hash.py` gave committed rows the hash they were judged under, from the model cache.

Cell statements (task G2.16b): a link with `"kind": "cell"` states one fact about an immune cell type instead of a
causal link: `"effect"` is "is_a" (its parent type), "marker" (a marker it carries) or "function" (what it can do), and
`"targets"` lists the objects CL gives it (any one will do). The same steps run with prompts for that statement: a sound
quote names that very cell type, not a broader or narrower population, and one of the targets; the checker also names
the object the quote states and the species it is about (columns `object` and `species`). `"need"` sets how many papers
with a sound quote settle the link from its seed papers (default 2, as G3's bar; 1 for cells).

Usage:
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/parkinsons_links.json \\
        --out data/evidence/parkinsons --lean BioLean/Stress/Parkinsons/Searched.lean
    uv run python scripts/evidence/link_evidence.py check --links data/evidence/parkinsons_links.json \\
        --quotes data/stress/12/chain/marks.tsv --out data/evidence/parkinsons-known
    uv run python scripts/evidence/link_evidence.py run --links ... --out ... --pending /tmp/pending.json
    uv run python -m biolean.model_calls split /tmp/pending.json /tmp/batches   # then subagents, then:
    uv run python -m biolean.model_calls fill /tmp/pending.json ANSWERS --model sonnet   # rerun until 0 pending
    uv run python scripts/evidence/link_evidence.py compare --known data/stress/12/chain/marks.tsv \\
        --ours data/evidence/parkinsons-known/marks.tsv
"""
from __future__ import annotations

import argparse
import csv
import functools
import hashlib
import html
import http.client
import json
import os
import re
import ssl
import threading
import sys
import time
import unicodedata
import urllib.error
import urllib.parse
import urllib.request
import xml.etree.ElementTree as ET
from collections import Counter, defaultdict
from collections.abc import Iterable
from concurrent.futures import ThreadPoolExecutor
from dataclasses import dataclass, field, replace
from pathlib import Path
from typing import Any, Callable, Protocol

from biolean import paper_versions
from biolean.model_calls import ModelCalls, Pending, Reply, claude_cli, read_json, write_atomic

ROOT = Path(__file__).resolve().parents[2]
EPMC = "https://www.ebi.ac.uk/europepmc/webservices/rest"
EUTILS = "https://eutils.ncbi.nlm.nih.gov/entrez/eutils"
SEED_PARAGRAPHS = 20  # full-text paragraphs read per seed paper (C21; G3.15p-ald needed 20)
DEFAULT_CACHE = Path(os.environ.get("XDG_CACHE_HOME", Path.home() / ".cache")) / "biolean" / "evidence"
PROMPT_VERSION = "g3.5-v2"  # v2: stricter checker (both ends in the quote's own words)
CACHE_VERSION = "g3.5-v1"  # part of every cache key; the prompts themselves are in the key too

MARKS = ("supports", "refutes", "irrelevant")
STUDY_TYPES = ("human", "animal", "cell", "review", "other")
# Study type to evidence kind, as in scripts/stress/parkinsons_render.py. The kind is the only species mark a
# generated quote carries: `Evidence.taxon` stays unset (C26). A disease claim names no `in_taxon`, so a set
# taxon would fail `Statement.taxonConsistent` on every animal quote, and the checker records "animal", not
# which animal. Human share is a read-out (`g3.py`, "human evidence": human -> observational).
KIND = {"human": "observational", "animal": "mechanistic", "cell": "inVitro", "review": "review", "other": "other"}

MARK_COLUMNS = [
    "id", "link", "pmid", "pmcid", "year", "title", "proposed_stance", "quote", "found_in",
    "study_type", "says_link", "right_direction", "mark", "sound", "reason",
    "searcher_model", "checker_model", "checker_cost_usd",
]  # fmt: skip
CELL_COLUMNS = ["object", "species"]  # cell statements only (G2.16b)
# The statement a row's verdict was judged against, written by the checker since G3.21a-d-i-e, so a recheck made before
# its link moved to another step or sign is not applied to the moved link (`load_recheck`). Older rows have none: the
# column is written only when some row has it, so rewriting an older marks file does not touch every line.
STATEMENT_COLUMN = "statement"
# A short hash of the link as the checker was shown it (`link_text`: statement, disease context and meaning), written by
# the checker since C21-e-fa-c. A rewritten meaning leaves the statement as it was, so only the hash says that a verdict
# answers an older question (C21-e-fa-a: CF's 6 recurrent pneumonia rows went unseen until a whole-file recheck).
LINK_HASH_COLUMN = "link_hash"
CELL_EFFECTS = {"is_a": "is a kind of cell", "marker": "carries a marker", "function": "can do something"}
SPECIES = ("human", "mouse", "rat", "other", "not stated")


# ---------------------------------------------------------------------------
# Links
# ---------------------------------------------------------------------------


@dataclass(frozen=True)
class Link:
    """One causal link: `agent` `effect` `target`, in a disease context.

    `effect` is "raises" or "lowers". `lean` (optional) gives the Lean statement's name, text and
    claim term; without it no Lean declaration is written for the link. `seed_pmids` (optional) are
    papers to read before any search, e.g. the PMIDs an outside annotation cites (HPO's
    phenotype.hpoa for a symptom); when they give the link `need` sound papers (default 2), no search is run.
    `seed_sentences` (optional, {pmid: [sentence, ...]}) are the sentences a person found a seed paper for
    (`sentence_search.py seed --from`): that seed's full text keeps their paragraphs (C21-a), and each goes to the
    checker as a proposed quote (`seed_quotes`, C21-d).

    `kind` "cell" (G2.16b) makes it a statement about a cell type: `agent` is the cell, `effect` one of
    CELL_EFFECTS, `targets` the objects any one of which the quote may state (`target` joins them).

    `query_filter` (optional, per link or for the whole file) is ANDed to every searcher query, e.g.
    `PUB_TYPE:review` to read only reviews, which state a cell's lineage where primary papers assume it (G2.16d)."""

    id: str
    agent: str
    effect: str
    target: str
    context: str
    meaning: str = ""
    lean: dict[str, str] = field(default_factory=dict)
    seed_pmids: tuple[str, ...] = ()
    seed_sentences: dict[str, tuple[str, ...]] = field(default_factory=dict, hash=False)
    kind: str = "causal"
    targets: tuple[str, ...] = ()
    need: int = 2
    query_filter: str = ""

    def sentence(self) -> str:
        return f"{self.agent} {self.effect} {self.target} (context: {self.context})"


def load_links(path: Path, ids: list[str] | None = None) -> tuple[list[Link], dict[str, Any]]:
    """The links file: {"context": ..., "lean": {"imports", "namespace"}, "links": [...]}."""
    data = json.loads(path.read_text(encoding="utf-8"))
    links = parse_links(data)
    if ids:
        missing = set(ids) - {k.id for k in links}
        if missing:
            raise ValueError(f"unknown link ids: {sorted(missing)}")
        links = [k for k in links if k.id in ids]
    return links, data.get("lean", {})


def parse_links(data: dict[str, Any]) -> list[Link]:
    """A links file's parsed JSON as links."""
    links = []
    for d in data["links"]:
        kind = d.get("kind", "causal")
        if kind == "cell":
            if d["effect"] not in CELL_EFFECTS:
                raise ValueError(f"{d['id']}: a cell statement's effect must be one of {list(CELL_EFFECTS)}, not {d['effect']!r}")
            if not d.get("targets"):
                raise ValueError(f"{d['id']}: a cell statement needs targets")
        elif kind != "causal":
            raise ValueError(f"{d['id']}: kind must be causal or cell, not {kind!r}")
        elif d["effect"] not in ("raises", "lowers"):
            raise ValueError(f"{d['id']}: effect must be raises or lowers, not {d['effect']!r}")
        targets = tuple(d.get("targets", ()))
        links.append(Link(id=d["id"], agent=d["agent"], effect=d["effect"], target=d.get("target") or "; ".join(targets),
                          context=d.get("context", data.get("context", "")), meaning=d.get("meaning", ""),
                          lean=d.get("lean", {}), seed_pmids=tuple(str(p) for p in d.get("seed_pmids", [])),
                          seed_sentences={str(p): tuple(v) for p, v in d.get("seed_sentences", {}).items()},
                          kind=kind, targets=targets, need=int(d.get("need", 2)),
                          query_filter=d.get("query_filter", data.get("query_filter", ""))))  # fmt: skip
    return links


# ---------------------------------------------------------------------------
# Cache, HTTP and models
# ---------------------------------------------------------------------------


def _key(obj: Any) -> str:
    return hashlib.sha256(json.dumps(obj, sort_keys=True, ensure_ascii=False).encode()).hexdigest()


class Cache:
    """JSON files under one directory, keyed by a hash of the request. `None` disables it."""

    def __init__(self, root: Path | None):
        self.root = root

    def path(self, ns: str, key: str) -> Path:
        assert self.root is not None
        return self.root / ns / key[:2] / f"{key}.json"

    def get(self, ns: str, key: str) -> Any | None:
        if self.root is None:
            return None
        p = self.path(ns, key)
        return read_json(p)  # an empty or cut-off file counts as missing

    def put(self, ns: str, key: str, value: Any) -> None:
        if self.root is None:
            return
        write_atomic(self.path(ns, key), json.dumps(value, ensure_ascii=False))


Fetch = Callable[[str], "str | None"]  # url -> body, or None when the resource does not exist


# HTTPException: a body cut off mid-read. ConnectionError, ssl.SSLError: a TCP reset or TLS drop during read(),
# which urlopen does not wrap in a URLError (G3.24-a).
NET_ERRORS = (urllib.error.URLError, TimeoutError, http.client.HTTPException, ConnectionError, ssl.SSLError)
BUSY = frozenset({429, 502, 503, 504})  # Europe PMC's busy answers: wait and ask again, for minutes if need be


def urllib_fetch(url: str, tries: int = 8, other_tries: int = 3, sleep: Callable[[float], None] = time.sleep,
                 open_url: Callable[..., Any] | None = None, timeout: float = 60) -> str | None:
    """The body of `url`, or None for 400 and 404. A busy server (429, 502, 503, 504) is asked again after 1, 2, 4 ...
    seconds (at most 60; the server's Retry-After when longer), `tries` times in all: about four minutes, since Europe PMC answers
    503 for minutes at a time under load. Any other error (a 500, which Europe PMC gives for some full texts every
    time, a dropped connection, a body cut off mid-read, a timeout) is tried `other_tries` times. The last error is raised."""
    req = urllib.request.Request(url, headers={"User-Agent": "biolean-evidence/0.1"})
    others = 0  # non-busy failures so far; counted apart, so a mix of busy and other errors still ends in a raise
    for attempt in range(tries):
        wait = min(60.0, 2.0**attempt)
        last = attempt == tries - 1
        try:
            with (open_url or urllib.request.urlopen)(req, timeout=timeout) as r:
                return r.read().decode("utf-8")
        except urllib.error.HTTPError as e:
            if e.code in (400, 404):
                return None
            busy = e.code in BUSY
            others += not busy
            if last or others >= other_tries:
                raise
            after = (e.headers or {}).get("Retry-After", "")
            if busy and after.isdigit():
                wait = max(wait, min(60.0, float(after)))
        except NET_ERRORS:
            others += 1
            if last or others >= other_tries:
                raise
        print(f"No answer ({url[:80]}); retry {attempt + 1} in {wait:.0f} s", file=sys.stderr)
        sleep(wait)
    raise AssertionError("unreachable: the last attempt returns or raises")


# Europe PMC's full texts are asked once with a short timeout: PMC's copy (efetch, about 0.4 s) stands in for any
# failure, and on 2026-12-18 fullTextXML connected but never answered, which cost 3 minutes a run (G3.24-b).
TEXT_TIMEOUT = 15
quick_fetch: Fetch = functools.partial(urllib_fetch, tries=1, timeout=TEXT_TIMEOUT)
TEXT_SOURCES = ("europepmc", "pmc")


def is_down(e: Exception) -> bool:
    """A failure that outlasted `urllib_fetch`'s retries and says the server cannot answer, not that the record is
    missing: a server error (5xx) or busy (429), or no answer at all (a timeout, a refused or dropped connection; G3.24)."""
    if isinstance(e, urllib.error.HTTPError):
        return e.code >= 500 or e.code in BUSY
    return isinstance(e, NET_ERRORS)


# The value may hold one level of nested parentheses, e.g. TITLE_ABS:(a AND (b OR c)); without that the field
# prefix leaks into the PubMed query and matches nothing (G3.17g-a-next: TYK2 was starved this way).
_EPMC_FIELD = re.compile(r'\b([A-Z_]+):("[^"]*"|\([^()]*(?:\([^()]*\)[^()]*)*\)|[^\s()]+)')
_PUBMED_TAG = {"TITLE": "ti", "ABSTRACT": "tiab", "TITLE_ABS": "tiab", "AUTH": "au", "MESH": "mh", "EXT_ID": "uid"}
# A searcher sometimes writes PubMed's own TITLE/ABSTRACT: where Europe PMC's field is TITLE_ABS:; treat them alike.
_TITLE_ABS = re.compile(r"\bTITLE\s*/\s*ABS(?:TRACT)?:", re.IGNORECASE)


def pubmed_query(query: str) -> str:
    """A Europe PMC query in PubMed's syntax. TITLE:x becomes x[ti], ABSTRACT:x x[tiab] (PubMed has no
    abstract-only field), EXT_ID:n n[uid], PUB_TYPE:review review[pt], OPEN_ACCESS:y PMC's open-access filter.
    A field PubMed lacks, or one on a bracketed group, loses its prefix and searches all fields."""
    query = _TITLE_ABS.sub("TITLE_ABS:", query)

    def one(m: re.Match[str]) -> str:
        name, value = m.group(1), m.group(2)
        if name == "PUB_TYPE":
            return f"{value}[pt]"
        if name == "OPEN_ACCESS":
            return '"pubmed pmc open access"[filter]' if value.strip('"').lower() in ("y", "yes") else "ALL[sb]"
        if name in _PUBMED_TAG and not value.startswith("("):
            return f"{value}[{_PUBMED_TAG[name]}]"
        return value
    return _EPMC_FIELD.sub(one, query)


class RateLimit:
    """At most one call per `interval` seconds across all threads."""

    def __init__(self, interval: float, sleep: Callable[[float], None] = time.sleep,
                 clock: Callable[[], float] = time.monotonic):  # fmt: skip
        self.interval, self.sleep, self.clock = interval, sleep, clock
        self.lock, self.next = threading.Lock(), 0.0

    def wait(self) -> None:
        with self.lock:
            now = self.clock()
            if now < self.next:
                self.sleep(self.next - now)
                now = self.next
            self.next = now + self.interval


class PubMed:
    """NCBI E-utilities (esearch, then efetch of titles and abstracts), giving records in Europe PMC's `core`
    shape plus `"source": "pubmed"`. NCBI allows 3 requests a second without a key, 10 with one
    (`NCBI_API_KEY` in the environment). The tool name is generic and no email is sent."""

    TOOL = "biolean-evidence"

    def __init__(self, fetch: Fetch = urllib_fetch, api_key: str | None = None, limit: RateLimit | None = None):
        self.fetch = fetch
        self.api_key = api_key if api_key is not None else os.environ.get("NCBI_API_KEY", "")
        self.limit = limit or RateLimit(0.11 if self.api_key else 0.34)

    def url(self, tool: str, **params: Any) -> str:
        params["tool"] = self.TOOL
        if self.api_key:
            params["api_key"] = self.api_key
        return f"{EUTILS}/{tool}.fcgi?" + urllib.parse.urlencode(params)

    def get(self, url: str) -> str | None:
        self.limit.wait()
        return self.fetch(url)

    def search(self, query: str, n: int, abstract: bool = True) -> tuple[list[dict[str, Any]], list[str]]:
        """The first `n` PubMed hits with an abstract (any, with `abstract=False`), in PubMed's relevance order, and
        the URLs asked. PubMed has no most-cited order, so Europe PMC's "CITED desc" also gets relevance order."""
        term = f"({pubmed_query(query)})" + (" AND hasabstract" if abstract else "")
        s_url = self.url("esearch", db="pubmed", term=term, retmax=n, sort="relevance", retmode="json")
        body = self.get(s_url)
        ids = json.loads(body)["esearchresult"].get("idlist", []) if body else []
        if not ids:
            return [], [s_url]
        f_url = self.url("efetch", db="pubmed", id=",".join(ids), retmode="xml")
        body = self.get(f_url)
        recs = {r["pmid"]: r for r in pubmed_records(body)} if body else {}
        return [recs[i] for i in ids if i in recs], [s_url, f_url]

    def full_text(self, pmcid: str) -> str | None:
        """PMC's full-text XML (JATS, as Europe PMC's). Articles PMC may not redistribute come without a body."""
        return self.get(self.url("efetch", db="pmc", id=pmcid.removeprefix("PMC"), retmode="xml"))


def pubmed_records(xml: str) -> list[dict[str, Any]]:
    """PubMed efetch XML as Europe PMC `core` records: pmid, pmcid, pubYear, title, abstractText, isOpenAccess
    ("Y" when PMC holds the paper: PMC's XML then has a body, or not, and an empty body reads as no full text)."""
    out = []
    for art in ET.fromstring(xml).iter("PubmedArticle"):
        text = lambda el: " ".join("".join(el.itertext()).split()) if el is not None else ""  # noqa: E731
        parts = []
        for a in art.findall(".//Abstract/AbstractText"):
            label = a.get("Label")
            parts.append(f"{label}: {text(a)}" if label else text(a))
        pmcid = next((i.text or "" for i in art.findall("PubmedData/ArticleIdList/ArticleId")
                      if i.get("IdType") == "pmc"), "")  # fmt: skip
        date = art.find(".//Article/Journal/JournalIssue/PubDate")
        year = (date.findtext("Year") or (date.findtext("MedlineDate") or "")[:4]) if date is not None else ""
        out.append({"pmid": art.findtext("MedlineCitation/PMID") or "", "pmcid": pmcid, "pubYear": year,
                    "title": text(art.find(".//Article/ArticleTitle")), "abstractText": " ".join(parts),
                    "isOpenAccess": "Y" if pmcid else "N", "source": "pubmed"})  # fmt: skip
    return out


class EuropePMC:
    """The Europe PMC REST calls the search needs, cached. When Europe PMC's search answers 5xx or nothing after its
    retries, searches and full texts come from NCBI (`PubMed`) for the rest of the run. The answer is cached under the
    Europe PMC URL in Europe PMC's shape, with `"source": "pubmed"` on the cache record and on each hit, so a
    rerun gives the same papers and later steps read it unchanged. Full texts fall back on their own (`full_text`):
    Europe PMC's full-text service can be silent while its search still answers (2026-12-17). With `refetch_pubmed`,
    a search whose cached answer came from PubMed asks Europe PMC again (while it answers), and its answer replaces the
    record: the rerun once Europe PMC is back.

    `text_from="pmc"` (or `BIOLEAN_FULL_TEXT=pmc`) reads uncached full texts from PMC from the start, never asking
    Europe PMC's full-text service; cached texts from either source are read as before (G3.24-b). It is the default since
    G3.24-c (Europe PMC's full text failed three times on 2026-12-18); `text_from="europepmc"` asks it first.
    `text_fetch` asks Europe PMC for a full text; by default once, with a 15 s timeout, since PMC can stand in."""

    def __init__(self, cache: Cache, fetch: Fetch = urllib_fetch, pubmed: PubMed | None = None,
                 refetch_pubmed: bool = False, text_from: str | None = None, text_fetch: Fetch | None = None):  # fmt: skip
        self.cache, self.fetch, self.refetch_pubmed = cache, fetch, refetch_pubmed
        self.text_fetch = text_fetch or (quick_fetch if fetch is urllib_fetch else fetch)
        self.pubmed = pubmed or PubMed(fetch)
        text_from = text_from or os.environ.get("BIOLEAN_FULL_TEXT") or "pmc"
        if text_from not in TEXT_SOURCES:
            raise ValueError(f"full-text source {text_from!r}: expected one of {', '.join(TEXT_SOURCES)}")
        # Europe PMC's search failed with 5xx or no answer in this run: ask NCBI straight away. `BIOLEAN_EPMC_DOWN=1`
        # starts down, so the whole run goes to NCBI from the first query without waiting out the retries.
        self.down = os.environ.get("BIOLEAN_EPMC_DOWN", "") == "1"
        # Europe PMC's full texts were busy or silent in this run, or PMC was chosen: read PMC's copies instead
        self.text_down = text_from == "pmc"
        self.failed: set[str] = set()  # full texts the server failed to serve in this run: not asked again

    def _went_down(self, e: Exception) -> None:
        if not self.down:
            print(f"Europe PMC is down ({e}); using NCBI E-utilities for the rest of this run", file=sys.stderr)
        self.down = True

    def _cached(self, url: str) -> dict[str, Any] | None:
        hit = self.cache.get("http", _key(url))
        if hit is not None and hit.get("source") == "pubmed" and self.refetch_pubmed and not self.down:
            return None
        return hit

    def _get(self, url: str, fetch: Fetch | None = None) -> str | None:
        hit = self._cached(url)
        if hit is not None:
            return hit["body"]
        body = (fetch or self.fetch)(url)
        self.cache.put("http", _key(url), {"url": url, "body": body})
        return body

    def search(self, query: str, n: int, sort: str = "", abstract: bool = True) -> list[dict[str, Any]]:
        """Europe PMC's relevance order (sort ""), or e.g. sort "CITED desc" for most cited first. Papers with an
        abstract only, unless `abstract=False`."""
        q = f"({query}) AND SRC:MED" + (" AND HAS_ABSTRACT:Y" if abstract else "")
        params = {"query": q, "resultType": "core", "pageSize": n, "format": "json"}
        if sort:
            params["sort"] = sort
        url = f"{EPMC}/search?" + urllib.parse.urlencode(params)
        if self.down and self._cached(url) is None:
            return self._from_pubmed(url, query, n, abstract)
        try:
            body = self._get(url)
        except NET_ERRORS as e:  # HTTPError is a URLError
            if not is_down(e):
                raise
            self._went_down(e)
            return self.search(query, n, sort, abstract)  # now down: a PubMed answer cached earlier stands, else PubMed is asked
        return json.loads(body)["resultList"]["result"] if body else []

    def _from_pubmed(self, url: str, query: str, n: int, abstract: bool = True) -> list[dict[str, Any]]:
        hits, via = self.pubmed.search(query, n, abstract)
        body = json.dumps({"resultList": {"result": hits}})
        self.cache.put("http", _key(url), {"url": url, "body": body, "source": "pubmed", "via": via})
        return hits

    def paper(self, pmid: str) -> dict[str, Any] | None:
        """The paper's record. One without an abstract is looked up again without the abstract filter and kept when
        it is in PMC, whose full text is then all there is to read (G3.43-d-a-a: Boone 2011, 21739587)."""
        for abstract in (True, False):
            hits = self.search(f"EXT_ID:{pmid}", 1, abstract=abstract)
            if hits and str(hits[0].get("pmid")) == str(pmid) and (abstract or hits[0].get("pmcid")):
                return hits[0]
        return None

    def full_text(self, pmcid: str) -> str | None:
        """The full-text XML, or None when neither Europe PMC nor PMC can serve it (the abstract is then all we read).
        When Europe PMC fails for a paper (a 500, which it gives for some full texts every time), PMC's copy from NCBI
        is read instead and cached under the Europe PMC URL with `"source": "pmc"`. When it is busy or silent, every
        later full text in the run comes from PMC. A failure is not cached, so a later run asks again; within one run
        a paper is not asked twice."""
        url = f"{EPMC}/{pmcid}/fullTextXML"
        if pmcid in self.failed:  # another worker may have cached it since: read the cache, never the server
            hit = self.cache.get("http", _key(url))
            return hit["body"] if hit is not None else None
        if not (self.down or self.text_down):
            try:
                return self._get(url, self.text_fetch)
            except NET_ERRORS as e:  # HTTPError is a URLError
                if isinstance(e, urllib.error.HTTPError) and e.code not in BUSY:  # this one paper
                    print(f"Europe PMC: no full text for {pmcid} ({e}); asking PMC", file=sys.stderr)
                else:
                    if not self.text_down:
                        print(f"Europe PMC full text is down ({e}); reading PMC's copies for the rest of this run",
                              file=sys.stderr)  # fmt: skip
                    self.text_down = True
        elif (hit := self.cache.get("http", _key(url))) is not None:
            return hit["body"]
        try:
            body = self.pubmed.full_text(pmcid)
        except NET_ERRORS as e:
            self.failed.add(pmcid)
            print(f"PMC: no full text for {pmcid} ({e}); using the abstract", file=sys.stderr)
            return None
        if not body or "<body" not in body:  # PMC may not redistribute it: not cached, so a later run asks again
            self.failed.add(pmcid)
            return None
        self.cache.put("http", _key(url), {"url": url, "body": body, "source": "pmc"})
        return body


class Model(Protocol):
    """`same_as` (optional) names what the call asks, apart from the prompt's wording: a cached model answers a call
    with the same `same_as` from disk even when the prompt has changed. Other models ignore it."""

    name: str

    def __call__(self, system: str, prompt: str, schema: dict[str, Any], same_as: Any = None) -> Reply: ...


class ClaudeCLI:
    """A model behind the `claude` CLI, with no tools and no settings (as `scripts/coverage/judge.py`)."""

    def __init__(self, name: str, timeout: int = 900):
        self.name, self.timeout = name, timeout

    def __call__(self, system: str, prompt: str, schema: dict[str, Any], same_as: Any = None) -> Reply:
        return claude_cli(self.name, system, prompt, schema, self.timeout)


def model_calls(cache: Cache) -> ModelCalls | None:
    """The shared cached-call helper on this script's own cache layout: file `model/<key[:2]>/<key>.json`, key the
    hash of [model, CACHE_VERSION, system, prompt, schema], answer in field "output". None without a cache."""
    if cache.root is None:
        return None
    return ModelCalls(cache.root, CACHE_VERSION, field="output",
                      locate=lambda m, s, p, sc: cache.path("model", _key([m, CACHE_VERSION, s, p, sc])))  # fmt: skip


class CachedModel:
    """Wraps a model; a repeated (model, system, prompt, schema) is answered from disk at its first cost. Models that
    share `calls` share one pending list: in pending mode an uncached call is recorded and raises `Pending`.

    A call with `same_as` is also filed under (model, system, same_as, schema), in namespace "same". When its prompt
    is not cached, the answer filed there stands, so a call whose prompt text changed while what it asks did not is
    free and gives the first answer (C17: a paper's record moved from the PubMed fallback to Europe PMC, its abstract
    read "Background" for "BACKGROUND:", and 29 checked quotes were asked again). An exact prompt hit still wins."""

    def __init__(self, inner: Model, cache: Cache, calls: ModelCalls | None = None):
        self.inner, self.name, self.cache = inner, inner.name, cache
        self.calls = calls or model_calls(cache)

    def __call__(self, system: str, prompt: str, schema: dict[str, Any], same_as: Any = None) -> Reply:
        if self.calls is None:
            return self.inner(system, prompt, schema)
        same = None if same_as is None or self.cache.root is None else _key([self.name, CACHE_VERSION, system, same_as, schema])
        if same is not None and read_json(self.calls.path(self.name, system, prompt, schema)) is None:
            if (hit := self.cache.get("same", same)) is not None:
                return Reply(hit["output"], hit["cost"], hit["model"])
        r = self.calls(self.name, system, prompt, schema, run=lambda _m, s, p, sc: self.inner(s, p, sc))
        if same is not None and self.cache.get("same", same) is None:  # the first answer stays
            self.cache.put("same", same, {"output": r.output, "cost": r.cost, "model": r.model})
        return r


# ---------------------------------------------------------------------------
# Text and quote matching
# ---------------------------------------------------------------------------

# The markup Europe PMC puts in titles and abstracts; anything else with < and > is text ("P < 0.001").
_TAG = re.compile(r"</?(?:h[1-6]|i|b|u|em|strong|sup|sub|p|br|span|sc|inline-formula|mml:[a-z]+)(?:\s[^<>]*)?/?>", re.I)
_TRANS = str.maketrans({
    "‐": "-", "‑": "-", "‒": "-", "–": "-", "—": "-", "―": "-", "−": "-",
    "‘": "'", "’": "'", "‚": "'", "′": "'", "“": '"', "”": '"', "„": '"',
    " ": " ", " ": " ", " ": " ", "​": "",
})  # fmt: skip


def plain(text: str) -> str:
    """Markup removed (tags become spaces), entities decoded, whitespace collapsed."""
    return " ".join(html.unescape(_TAG.sub(" ", text or "")).split())


def norm(text: str) -> str:
    """The form quotes are matched in: NFKC, one kind of dash and quote mark, single spaces.
    Spaces next to brackets and punctuation are dropped, since markup removal can add them."""
    t = unicodedata.normalize("NFKC", plain(text)).translate(_TRANS)
    t = " ".join(t.split())
    return re.sub(r"\s+(?=[,.;:)\]])|(?<=[(\[])\s+", "", t)


def find_quote(quote: str, sections: dict[str, list[str]]) -> str:
    """The first section (abstract, full text) with one piece (the abstract, one paragraph) that
    holds the quote word for word, or "". A quote never matches across two paragraphs."""
    q = norm(quote).strip(" .")
    if len(q) < 20:
        return ""
    for name, pieces in sections.items():
        if any(q in norm(t) for t in pieces):
            return name
    return ""


_STOP = frozenset(
    "a an and are as at be by for from in into is it its of on or that the their this to was were with "
    "which while dysfunction disease patient".split())  # fmt: skip


# Greek letters spelled out, so "α-mannosidase" and "alpha-mannosidase" are one word when ranking paragraphs.
_GREEK = str.maketrans({c: unicodedata.name(c).split()[-1].lower() for c in map(chr, range(0x3B1, 0x3CA))})


def singular(w: str) -> str:
    """A simple plural made singular ("pains", "infarctions", "arteries"), so a paragraph's plural matches a link's
    singular (C21). Words ending in ss, us or is ("loss", "fibrosis") and short words stay as they are."""
    if len(w) > 4 and w.endswith("ies"):
        return w[:-3] + "y"
    if len(w) > 3 and w.endswith("s") and not w.endswith(("ss", "us", "is")):
        return w[:-1]
    return w


def words(text: str) -> set[str]:
    """The content words of a text, in `norm`'s form (one kind of dash, so "alpha‐mannosidase" with U+2010 stays one
    word) with Greek letters spelled out and simple plurals made singular. Link names and paragraphs both go through
    here (G3.15k-b)."""
    t = norm(text).lower().translate(_GREEK)
    return {s for w in re.findall(r"[a-z0-9][a-z0-9-]+", t) if (s := singular(w)) not in _STOP}


def full_text_paragraphs(xml: str) -> list[str]:
    """Body paragraphs of a Europe PMC full-text XML, as plain text."""
    try:
        root = ET.fromstring(xml)
    except ET.ParseError:
        return []
    body = root.find(".//body")
    if body is None:
        return []
    paras = [" ".join("".join(p.itertext()).split()) for p in body.iter("p")]
    return [p for p in paras if len(p) > 80]


def pick_paragraphs(paras: list[str], link: Link, k: int, keep: Iterable[str] = (), min_keep: int = 20) -> list[str]:
    """The k paragraphs naming most of the link's two ends, then sharing the most words with them (ties keep paper
    order), plus any paragraph holding a `keep` quote, in paper order. A word in both ends ("bone" in "Bone
    Infarction" and "Bone Pain") does not tell the ends apart, so it counts toward neither end's hit, only toward the
    tie-break (C21); an end with no other word keeps it. `keep` holds earlier quotes, so a changed pick never loses
    a quote an earlier run found in the full text (C21). A `keep` string shorter than `min_keep` is ignored, as
    `find_quote` ignores a short quote; a sentence a person chose (`seed_sentences`) passes 1, so "IL-6 causes fever."
    is kept."""
    agent, target = words(link.agent), words(link.target)
    both = agent & target
    ends = [(agent - both) or agent, (target - both) or target]

    def score(p: str) -> tuple[int, int]:
        w = words(p)
        return (sum(bool(w & e) for e in ends), len(w & (agent | target)))

    scores = [score(p) for p in paras]
    ranked = {i for i in sorted(range(len(paras)), key=scores.__getitem__, reverse=True)[:k] if scores[i][0] > 0}
    quotes = [q for q in (norm(x).strip(" .") for x in keep) if len(q) >= min_keep]
    held = {i for i, p in enumerate(paras) if quotes and any(q in norm(p) for q in quotes)}
    return [paras[i] for i in sorted(ranked | held)]


@dataclass
class Paper:
    pmid: str
    pmcid: str
    year: str
    title: str
    abstract: str
    full_text: list[str] = field(default_factory=list)  # selected paragraphs only

    @classmethod
    def from_epmc(cls, r: dict[str, Any]) -> Paper:
        return cls(pmid=str(r.get("pmid", "")), pmcid=r.get("pmcid", "") or "", year=str(r.get("pubYear", "")),
                   title=plain(r.get("title", "")), abstract=plain(r.get("abstractText", "")))  # fmt: skip

    def sections(self) -> dict[str, list[str]]:
        s = {"abstract": [self.abstract]}
        if self.full_text:
            s["full text"] = self.full_text
        return s

    def context_for(self, quote: str) -> str:
        """What the checker reads beside a quote: the abstract, and the full-text paragraph holding it."""
        out = f"Abstract: {self.abstract}" if self.abstract else "No abstract."
        q = norm(quote).strip(" .")
        for p in self.full_text:
            if q and q in norm(p):
                out += f"\n\nFull-text paragraph holding the quote: {p}"
                break
        return out


def load_full_text(epmc: EuropePMC, paper: Paper, link: Link, k: int, keep: Iterable[str] = (),
                   min_keep: int = 20) -> None:  # fmt: skip
    """Any paper in PMC, as `check` does: Europe PMC marks PMC author manuscripts `isOpenAccess` "N" but serves their
    full text (C18). `keep`: quotes whose paragraphs are kept too (`pick_paragraphs`)."""
    if paper.pmcid and not paper.full_text:
        xml = epmc.full_text(paper.pmcid)
        if xml:
            paper.full_text = pick_paragraphs(full_text_paragraphs(xml), link, k, keep, min_keep)


# ---------------------------------------------------------------------------
# Prompts
# ---------------------------------------------------------------------------

QUERY_SYSTEM = """\
You search the biomedical literature for evidence on one causal link in a disease. You write \
queries for Europe PMC (its syntax: AND, OR, quoted phrases, parentheses; TITLE: and ABSTRACT: \
fields allowed). Write queries that find primary experiments and reviews that state the link, and \
queries that find studies against it (the link fails, runs the other way, or another cause \
explains the effect). Use synonyms a paper would use. Each query must return papers on its own: \
not too narrow (no more than three AND-joined concepts)."""

QUERY_SCHEMA = {
    "type": "object",
    "properties": {"queries": {"type": "array", "minItems": 2, "maxItems": 6, "items": {
        "type": "object",
        "properties": {"query": {"type": "string"}, "angle": {"type": "string", "enum": ["for", "against"]}},
        "required": ["query", "angle"]}}},
    "required": ["queries"],
}  # fmt: skip

EXTRACT_SYSTEM = """\
You read papers and pick quotes that bear on one causal link in a disease. For each paper, give at \
most two quotes: sentences that state the link or a result against it. Copy each quote exactly, \
character for character, from the text given: one contiguous span of one to three sentences, no \
ellipsis, no added or changed words, no section labels. Prefer sentences that name both ends of \
the link and say which causes which. Stance: "support" if the quote says the agent changes the \
target in the stated direction; "oppose" if it reports a result against that. Skip papers with \
nothing on the link; an empty list is a good answer."""

EXTRACT_SCHEMA = {
    "type": "object",
    "properties": {"quotes": {"type": "array", "items": {
        "type": "object",
        "properties": {"pmid": {"type": "string"}, "quote": {"type": "string"},
                       "stance": {"type": "string", "enum": ["support", "oppose"]}},
        "required": ["pmid", "quote", "stance"]}}},
    "required": ["quotes"],
}  # fmt: skip

CHECK_SYSTEM = """\
You check one quoted sentence against one causal link in a disease, with a strict test.

The quote is sound only if all three hold:
1. it comes from the paper shown (you get the paper's title and abstract, and the full-text \
paragraph when the quote is from the full text);
2. it says this link: the quote itself names both ends and states that one causes or changes the \
other. Both ends must be in the quote's own words. A specific instance (a gene, an enzyme, a drug, \
one nucleus) counts as the agent only if the quote itself says it is that agent (for example "loss \
of the enzyme impairs lysosomal degradation"), not if you know it from elsewhere or the abstract. \
A neighbouring target is not the target: accumulation or levels are not aggregation; "tremors" in \
general are not resting tremor. Improvement after silencing or stimulating a structure counts only \
if the quote also says that the structure's abnormal activity causes the target. An association, a time order, a list of findings side by side, a cause one step \
upstream of the agent, or a statement about the disease as a whole is not the link either;
3. the direction is right: the agent changes the target, not the reverse.

Mark:
- supports: the quote states the link, in the stated direction;
- refutes: the quote states a result against the link (the agent does not change the target, or \
another cause explains it and the agent is shown not to);
- irrelevant: neither.
A quote marked supports or refutes can still be unsound if a test above fails (for example it \
supports in spirit but names only one end). Study type: human (patients or human tissue), animal, \
cell (cell or tissue culture, including human cells), review, other. Give a reason of one or two \
sentences, quoting the words that decide it."""

CHECK_SCHEMA = {
    "type": "object",
    "properties": {
        "study_type": {"type": "string", "enum": list(STUDY_TYPES)},
        "says_link": {"type": "string", "enum": ["yes", "partly", "no"]},
        "right_direction": {"type": "string", "enum": ["yes", "no", "not applicable"]},
        "mark": {"type": "string", "enum": list(MARKS)},
        "sound": {"type": "boolean"},
        "reason": {"type": "string"},
    },
    "required": ["study_type", "says_link", "right_direction", "mark", "sound", "reason"],
}


# Cell statements (G2.16b): one fact about one cell type, so no direction of cause and no queries against it.
CELL_QUERY_SYSTEM = """\
You search the biomedical literature for papers that state one fact about one immune cell type: \
what kind of cell it is (its parent type), a marker it carries, or what it can do. You write \
queries for Europe PMC (its syntax: AND, OR, quoted phrases, parentheses; TITLE: and ABSTRACT: \
fields allowed). Write queries that find primary studies and reviews whose abstracts state the fact \
for this very cell type, under the names papers use for it (abbreviations such as Tregs or DN3 \
thymocytes, CD names for markers). Each query must return papers on its own: not too narrow (no \
more than three AND-joined concepts)."""

CELL_EXTRACT_SYSTEM = """\
You read papers and pick quotes that state one fact about one immune cell type. For each paper, \
give at most two quotes. Copy each quote exactly, character for character, from the text given: \
one contiguous span of one to three sentences, no ellipsis, no added or changed words, no section \
labels. Prefer sentences that name the cell type itself (not a broader or narrower population) \
and say that it is the stated kind of cell, carries the stated marker, or does the stated thing. \
Stance: "support" if the quote states the fact; "oppose" if it reports that the cell type is not \
that kind of cell, lacks the marker, or cannot do it. Skip papers with nothing on the fact; an \
empty list is a good answer."""

CELL_CHECK_SYSTEM = """\
You check one quoted sentence against one statement about an immune cell type, with a strict test.

The quote is sound only if all three hold:
1. it comes from the paper shown (you get the paper's title and abstract, and the full-text \
paragraph when the quote is from the full text);
2. it says this statement of this very cell type: the quote itself names the cell type (or a name \
the paper uses for it, such as "Tregs" for regulatory T cells) and one of the allowed objects (or \
a clear synonym, such as CD66b for CEACAM8). A broader population (leukocytes, when the cell is \
the neutrophil), a narrower one (activated or tumour-infiltrating cells of the type, one subset), \
a precursor or a neighbouring cell type is not the cell type. For a parent type, the quote must \
say the cell is a kind, type, subset or member of the parent ("neutrophils, the most abundant \
granulocytes" counts; "neutrophils and eosinophils" does not). For a marker, the quote must say the \
cell type expresses or carries it, at a high or low level where the statement says so; a cell \
name that contains the marker ("CD4+ T cells") counts only if the quote also says the cells carry \
it. For a function, the quote must say the cell type does it or can do it. A list of cell types \
side by side, a time order, or a statement about the tissue or the disease is not the statement;
3. the direction is right: the cell is the kind of the parent (not the parent a kind of the cell), \
and the cell carries the marker or does the function (not the reverse).

Mark:
- supports: the quote states the statement, in the stated direction;
- refutes: the quote states that the cell type is not that kind, lacks the marker, or cannot do it;
- irrelevant: neither.
Object: the allowed object the quote states, exactly as listed, or "none". Species: the species \
of the cells the quote is about, from the quote and the abstract: human, mouse, rat, other, or \
"not stated" (a general statement, as in a review, with no species). Study type: human (patients \
or human tissue), animal, cell (cell or tissue culture, including human cells), review, other. \
Give a reason of one or two sentences, quoting the words that decide it."""


def check_schema(link: Link) -> dict[str, Any]:
    """The checker's answer schema: CHECK_SCHEMA, plus the object and species for a cell statement."""
    if link.kind != "cell":
        return CHECK_SCHEMA
    props = CHECK_SCHEMA["properties"] | {"object": {"type": "string", "enum": [*link.targets, "none"]},
                                          "species": {"type": "string", "enum": list(SPECIES)}}  # fmt: skip
    return {"type": "object", "properties": props, "required": [*CHECK_SCHEMA["required"], "object", "species"]}


def systems(link: Link) -> tuple[str, str, str]:
    """(query, extract, check) system prompts for the link's kind."""
    if link.kind == "cell":
        return CELL_QUERY_SYSTEM, CELL_EXTRACT_SYSTEM, CELL_CHECK_SYSTEM
    return QUERY_SYSTEM, EXTRACT_SYSTEM, CHECK_SYSTEM


def link_text(link: Link) -> str:
    if link.kind == "cell":
        objs = "\n".join(f"- {t}" for t in link.targets)
        s = (f"Statement {link.id}: the {link.agent} {CELL_EFFECTS[link.effect]} listed here (any one will do):\n{objs}"
             f"\nCell type: {link.agent}.")  # fmt: skip
        return s + (f"\nWhat the cell type is: {link.meaning}" if link.meaning else "")
    s = f"Link {link.id}: {link.agent} {link.effect} {link.target}.\nDisease context: {link.context}."
    return s + (f"\nWhat the link means: {link.meaning}" if link.meaning else "")


def query_prompt(link: Link, n: int) -> str:
    only = (f" Every query is run with AND {link.query_filter}, so it keeps only those papers: write broad queries."
            if link.query_filter else "")  # fmt: skip
    if link.kind == "cell":
        return f"{link_text(link)}\n\nWrite {n} queries for papers that state it.{only}"
    return f"{link_text(link)}\n\nWrite {n} queries: about two thirds for the link, the rest against it.{only}"


def extract_prompt(link: Link, papers: list[Paper]) -> str:
    parts = [link_text(link), ""]
    for p in papers:
        parts.append(f"=== PMID {p.pmid} ({p.year}): {p.title}")
        if p.abstract:
            parts.append(f"Abstract: {p.abstract}")
        if p.full_text:
            parts.append("Full text (selected paragraphs):\n" + "\n\n".join(p.full_text))
        parts.append("")
    return "\n".join(parts)


def check_prompt(link: Link, paper: Paper, quote: str) -> str:
    return (f"{link_text(link)}\n\nPaper: PMID {paper.pmid} ({paper.year}): {paper.title}\n"
            f"{paper.context_for(quote)}\n\nQuote: \"{quote}\"")  # fmt: skip


# ---------------------------------------------------------------------------
# The steps
# ---------------------------------------------------------------------------


@dataclass
class Candidate:
    link: str
    pmid: str
    quote: str
    stance: str  # support / oppose, as proposed
    id: str = ""
    model: str = ""  # the model that proposed it


@dataclass
class Costs:
    searcher: float = 0.0
    checker: float = 0.0

    @property
    def total(self) -> float:
        return self.searcher + self.checker


def search_papers(link: Link, searcher: Model, epmc: EuropePMC, costs: Costs, *,
                  n_queries: int, per_query: int, max_papers: int, sort: str = "both") -> list[Paper]:  # fmt: skip
    """Run the searcher's queries; take papers round-robin across queries, first seen first.
    Europe PMC's relevance order favours recent papers, so by default each query is also run most
    cited first and the two orders are interleaved."""
    r = searcher(systems(link)[0], query_prompt(link, n_queries), QUERY_SCHEMA)
    costs.searcher += r.cost
    orders = {"relevance": [""], "cited": ["CITED desc"], "both": ["", "CITED desc"]}[sort]
    queries = [f"({q['query']}) AND {link.query_filter}" if link.query_filter else q["query"] for q in r.output["queries"]]
    results = [epmc.search(q, per_query, o) for q in queries for o in orders]
    seen: dict[str, Paper] = {}
    for i in range(per_query):
        for hits in results:
            if i < len(hits) and len(seen) < max_papers:
                p = Paper.from_epmc(hits[i])
                if p.pmid and p.abstract and p.pmid not in seen:
                    seen[p.pmid] = p
    return list(seen.values())


def extract_quotes(link: Link, papers: list[Paper], searcher: Model, costs: Costs, batch: int) -> list[Candidate]:
    out: list[Candidate] = []
    by_pmid = {p.pmid: p for p in papers}
    waiting = None
    for i in range(0, len(papers), batch):
        chunk = papers[i : i + batch]
        try:
            r = searcher(systems(link)[1], extract_prompt(link, chunk), EXTRACT_SCHEMA)
        except Pending as e:  # record every batch's call in this round, then wait
            waiting = e
            continue
        costs.searcher += r.cost
        for q in r.output["quotes"]:
            pmid = str(q["pmid"]).strip()
            if pmid in by_pmid and q["quote"].strip():
                out.append(Candidate(link.id, pmid, " ".join(q["quote"].split()), q["stance"]))
    if waiting is not None:
        raise waiting
    return out


def statement(link: Link) -> str:
    return f"{link.agent} {link.effect} {link.target}"


def link_hash(link: Link) -> str:
    """`LINK_HASH_COLUMN`: the first 10 hex digits of the SHA-256 of what the checker is told about the link."""
    return hashlib.sha256(link_text(link).encode()).hexdigest()[:10]


def judged(row: dict[str, str]) -> bool:
    """A checker judged the row: its quote was found in its paper (else the verdict answers no question)."""
    return row.get("found_in") not in (None, "", "not found")


def judged_elsewhere(row: dict[str, str], link: Link) -> str:
    """Why `row`'s verdict answers another question than `link` asks now, or "" when it does not, or the row does not
    say (rows from before G3.21a-d-i-e record neither the statement nor the hash; a blank hash is one the backfill,
    `stamp_link_hash.py`, could not find)."""
    if not judged(row):
        return ""
    if row.get(STATEMENT_COLUMN) and row[STATEMENT_COLUMN] != statement(link):
        return f"judged against \"{row[STATEMENT_COLUMN]}\", the link now says \"{statement(link)}\""
    if row.get(LINK_HASH_COLUMN) and row[LINK_HASH_COLUMN] != link_hash(link):
        return f"judged under link {row[LINK_HASH_COLUMN]}, the link is now {link_hash(link)} (its meaning or context moved)"
    return ""


def check_quote(link: Link, paper: Paper | None, cand: Candidate, checker: Model) -> dict[str, str]:
    """One marks-file row. The checker is called only for a quote found in its paper."""
    row = {c: "" for c in MARK_COLUMNS}
    row.update(id=cand.id, link=link.id, pmid=cand.pmid, proposed_stance=cand.stance, quote=cand.quote,
               checker_cost_usd="0", **{STATEMENT_COLUMN: statement(link), LINK_HASH_COLUMN: link_hash(link)})  # fmt: skip
    if paper is None:
        row.update(mark="irrelevant", sound="no", reason="paper not found in Europe PMC")
        return row
    row.update(pmcid=paper.pmcid, year=paper.year, title=paper.title)
    where = find_quote(cand.quote, paper.sections())
    row["found_in"] = where or "not found"
    if not where:
        row.update(mark="irrelevant", sound="no", reason="quote not found word for word in the paper's text")
        return row
    # the same link, paper and quote ask the same question, whatever text the paper's record now carries (C17)
    r = checker(systems(link)[2], check_prompt(link, paper, cand.quote), check_schema(link),
                same_as=["check", link_text(link), paper.pmid, cand.quote])
    o = r.output
    if o["mark"] not in MARKS or o["study_type"] not in STUDY_TYPES:
        raise RuntimeError(f"bad checker output {o!r}")
    sound = (bool(o["sound"]) and o["mark"] != "irrelevant" and o["says_link"] == "yes"
             and (o["mark"] == "refutes" or o["right_direction"] == "yes"))
    if link.kind == "cell":  # a cell statement is sound only for a listed object
        if o["object"] not in (*link.targets, "none") or o["species"] not in SPECIES:
            raise RuntimeError(f"bad checker output {o!r}")
        sound = sound and o["object"] != "none"
        row.update(object=o["object"], species=o["species"])
    row.update(study_type=o["study_type"], says_link=o["says_link"], right_direction=o["right_direction"],
               mark=o["mark"], sound="yes" if sound else "no", reason=" ".join(o["reason"].split()),
               checker_model=r.model, checker_cost_usd=f"{r.cost:.6f}")  # fmt: skip
    return row


def check_all(link: Link, papers: dict[str, Paper], cands: list[Candidate], checker: Model,
              workers: int) -> list[dict[str, str]]:  # fmt: skip
    """Every quote is checked (or its call recorded) before a pending call raises `Pending`."""
    with ThreadPoolExecutor(max_workers=max(1, workers)) as ex:
        futures = [ex.submit(check_quote, link, papers.get(c.pmid), c, checker) for c in cands]
    waiting = [f.exception() for f in futures if isinstance(f.exception(), Pending)]
    if waiting:
        raise waiting[0]
    return [f.result() for f in futures]


def merge_checked(earlier: list[dict[str, str]], today: list[dict[str, str]]) -> tuple[list[dict[str, str]], int]:
    """One link's rows after `check`: today's row for a quote takes the place of the earlier row for it, an earlier row
    whose quote was not checked today stays as written, and today's new quotes follow; with the number of earlier rows
    kept so. Kept, not refused: each row is a verdict on its own quote, so one left unchecked today is still that
    verdict, and a recheck folder fills over rounds from quote files that each hold one round (G3.43-d-a-a-a-a)."""
    key = lambda r: (r["pmid"], norm(r["quote"]))  # as `dedupe` and `load_recheck` match quotes
    new = {key(r): r for r in today}
    rows, placed, kept = [], set(), 0
    for r in earlier:
        k = key(r)
        if k in new:
            if k not in placed:  # an earlier duplicate of a quote checked today goes with it
                rows.append(new[k])
                placed.add(k)
        else:
            rows.append(r)
            kept += 1
    return rows + [r for r in today if key(r) not in placed], kept


def dedupe(cands: list[Candidate]) -> list[Candidate]:
    seen, out = set(), []
    for c in cands:
        k = (c.pmid, norm(c.quote))
        if k not in seen:
            seen.add(k)
            out.append(c)
    return out


def seed_paragraphs(a: argparse.Namespace) -> int:
    """Full-text paragraphs kept per seed paper: `--seed-paragraphs`, never fewer than `--paragraphs`. A seed is often
    chosen for one sentence (G3.28) whose paragraph need not name the link's words, so 6 missed it (C21)."""
    return max(a.paragraphs, getattr(a, "seed_paragraphs", SEED_PARAGRAPHS))


def load_seed_texts(epmc: EuropePMC, seeds: list[Paper], link: Link, a: argparse.Namespace) -> None:
    """The seeds' full texts. A seed whose found sentence the link records (`seed_sentences`, C21-a) keeps the
    `--paragraphs` best paragraphs, plus any holding that sentence they leave out; a seed without one, or whose
    sentence is in no body paragraph (a title sentence), keeps `seed_paragraphs`, to find it by the link's words."""
    for p in seeds:
        found = [q for q in (norm(s).strip(" .") for s in link.seed_sentences.get(p.pmid, ())) if q]
        load_full_text(epmc, p, link, a.paragraphs if found else seed_paragraphs(a), found, min_keep=1)
        if found and not any(q in norm(x) for q in found for x in p.full_text):
            p.full_text = []
            load_full_text(epmc, p, link, seed_paragraphs(a))


SEED_SENTENCE = "seed sentence"  # the `searcher_model` of a quote a person chose (`seed_sentences`), not a model's


def seed_quotes(link: Link, papers: list[Paper]) -> list[Candidate]:
    """The sentences a person chose for these papers (`seed_sentences`), as proposed quotes with stance support, so
    the checker, not the extractor's skip, decides each (C21-d, G3.12r-f: the extractor passed over a chosen sentence
    on another disease, or quoted a neighbour). Each still has to match the paper word for word and pass the same
    checker; the checker is not told who proposed it."""
    have = {p.pmid for p in papers}
    return [Candidate(link.id, pmid, " ".join(s.split()), "support", model=SEED_SENTENCE)
            for pmid, found in link.seed_sentences.items() if pmid in have for s in found if s.strip()]  # fmt: skip


def read_papers(link: Link, papers: list[Paper], extractor: Model, checker: Model, epmc: EuropePMC,
                a: argparse.Namespace, costs: Costs, seen: list[Candidate]) -> list[dict[str, str]]:  # fmt: skip
    """Full text (`--paragraphs` a paper, unless already loaded: `load_seed_texts`), extraction and checking for one
    set of papers. The papers' chosen sentences (`seed_quotes`) come first, then the extractor's quotes; quotes already
    in `seen` are skipped; ids continue from it."""
    for p in papers:
        load_full_text(epmc, p, link, a.paragraphs)
    done = {(c.pmid, norm(c.quote)) for c in seen}
    proposed = seed_quotes(link, papers) + extract_quotes(link, papers, extractor, costs, a.batch)
    cands = [c for c in dedupe(proposed) if (c.pmid, norm(c.quote)) not in done]
    for i, c in enumerate(cands, len(seen) + 1):
        c.id, c.model = f"{link.id}-{i:02d}", c.model or extractor.name
    seen += cands
    return check_cands(link, {p.pmid: p for p in papers}, cands, checker, a, costs)


def check_cands(link: Link, papers: dict[str, Paper], cands: list[Candidate], checker: Model, a: argparse.Namespace,
                costs: Costs) -> list[dict[str, str]]:  # fmt: skip
    rows = check_all(link, papers, cands, checker, a.workers)
    for r, c in zip(rows, cands):
        r["searcher_model"] = c.model
    costs.checker += sum(float(r["checker_cost_usd"]) for r in rows)
    return rows


def earlier_cands(rows: list[dict[str, str]], link: Link) -> list[Candidate]:
    """`--keep-earlier`: the quotes an earlier marks.tsv holds for `link`, ids and proposing model kept."""
    return [Candidate(link.id, r["pmid"], r["quote"], r["proposed_stance"], r["id"], r.get("searcher_model", ""))
            for r in rows if r["link"] == link.id]  # fmt: skip


def run_link(link: Link, searcher: Model, checker: Model, epmc: EuropePMC, a: argparse.Namespace,
             rejected: dict[tuple[str, ...], str] | None = None, extractor: Model | None = None,
             earlier: list[Candidate] = (), recheck: dict[tuple[str, str, str], dict[str, str]] | None = None,
             ) -> tuple[list[dict[str, str]], Costs, int, dict[str, Any]]:  # fmt: skip
    """Seed papers first (if the link has any); the Europe PMC search only when they leave the link
    short of 2 sound papers, and never with `--max-papers 0` (G3.15c: seeds only). The recheck's marks, then reviewer rejections, apply before that decision. `extractor` (default: the searcher)
    reads the papers for quotes. `earlier` quotes (from an earlier run) are checked again (cached) and kept, so a new
    extractor or more papers only add quotes."""
    costs, seen, extractor = Costs(), list(earlier), extractor or searcher

    def review(rows: list[dict[str, str]]) -> list[dict[str, str]]:
        return apply_rejections(apply_recheck(rows, recheck or {}), rejected or {})

    seeds = [Paper.from_epmc(r) for r in (epmc.paper(p) for p in dict.fromkeys(link.seed_pmids)) if r]
    seeds = [p for p in seeds if p.pmid and (p.abstract or p.pmcid)]  # no abstract: its full text (`paper`)
    old = []  # earlier quotes, checked first so those from seed papers count toward settling the link
    if earlier:  # checked against copies holding just their quotes' full-text paragraphs (G3.15m, C21), so the
        # seeds' extraction below reads the same paragraphs with or without `--keep-earlier`
        have = {p.pmid: replace(p) for p in seeds}
        for pmid in dict.fromkeys(c.pmid for c in earlier if c.pmid not in have):
            if (hit := epmc.paper(pmid)) is not None:
                have[pmid] = Paper.from_epmc(hit)
        for pmid, p in have.items():
            load_full_text(epmc, p, link, 0, [c.quote for c in earlier if c.pmid == pmid])
        old = review(check_cands(link, have, list(earlier), checker, a, costs))
    load_seed_texts(epmc, seeds, link, a)
    seeds = [p for p in seeds if p.abstract or p.full_text]  # PMC served no text for one without an abstract
    rows = review(read_papers(link, seeds, extractor, checker, epmc, a, costs, seen)) if seeds else []
    seed_sound = sound_pmids(rows + [r for r in old if r["pmid"] in {p.pmid for p in seeds}], link.id, "supports")
    settled = len(seed_sound) >= link.need
    papers = list(seeds)
    # `--max-papers 0` reads the seed papers only: no query is written. `--search-anyway` searches a settled link too,
    # e.g. with a new `query_filter` for sentences about the disease itself (G3.15u).
    if (not settled or getattr(a, "search_anyway", False)) and a.max_papers > 0:
        have = {p.pmid for p in seeds}
        found = [p for p in search_papers(link, searcher, epmc, costs, n_queries=a.queries, per_query=a.per_query,
                                          max_papers=a.max_papers, sort=a.sort) if p.pmid not in have]  # fmt: skip
        rows += review(read_papers(link, found, extractor, checker, epmc, a, costs, seen))
        papers += found
    rows = old + rows
    seed_info = {"seed_pmids": len(link.seed_pmids), "seed_papers_read": len(seeds),
                 "seed_papers_with_sound_support": len(seed_sound), "settled_by_seeds": settled}  # fmt: skip
    return rows, costs, len(papers), seed_info


# ---------------------------------------------------------------------------
# Outputs
# ---------------------------------------------------------------------------


def write_marks(path: Path, rows: list[dict[str, str]], cells: bool = False) -> None:
    """The marks file; with `cells`, also the cell statements' object and species columns. The statement and link-hash
    columns are written when any row carries them, blank or not, so `review` keeps a column no row could be stamped in
    (alpha-mannosidosis and cystinosis `links/`, C25)."""
    path.parent.mkdir(parents=True, exist_ok=True)
    cols = MARK_COLUMNS + CELL_COLUMNS * cells + [c for c in (STATEMENT_COLUMN, LINK_HASH_COLUMN) if any(c in r for r in rows)]
    with path.open("w", encoding="utf-8", newline="") as f:
        w = csv.DictWriter(f, fieldnames=cols, delimiter="\t", lineterminator="\n", extrasaction="ignore")
        w.writeheader()
        w.writerows(rows)


def read_tsv(path: Path) -> list[dict[str, str]]:
    with path.open(encoding="utf-8") as f:
        return list(csv.DictReader(f, delimiter="\t"))


def load_rejections(path: Path | None) -> dict[tuple[str, ...], str]:
    """A reviewer's rejections: TSV with link, pmid, reason, by, and optionally quote. Each overrides the checker's
    mark for that paper on that link (only that quote, when the row gives one), so a sound mark a reviewer found wrong
    stops counting on every rerun."""
    if path is None:
        return {}
    return {(r["link"], r["pmid"], *([norm(r["quote"])] if r.get("quote") else [])):
            f"rejected in review ({r['by']}): {r['reason']}" for r in read_tsv(path)}  # fmt: skip


RECHECKED = ("study_type", "says_link", "right_direction", "mark", "sound", "object", "species", "found_in")
VERDICT = ("mark", "sound", "study_type")  # a recheck that differs in any of these replaces the first checker's row (G3.18a)
# Folders read as two votes: `cell_quotes.py` and `paper_steps.py` count a quote only when the first checker (this
# folder) and the recheck (its `-opus` folder) both mark it sound and supporting, and take study type, species and
# object from the recheck's own row. A recheck merged into the first vote would turn that into "the recheck wins"
# (one mouse MKI67 quote Haiku read as refuting would count), so neither `review` nor `run` takes `--recheck` on them
# (G2.20a). Species and object stay out of `VERDICT` for the same reason: only these folders carry them.
TWO_VOTE = ("immune_cells", "iei-steps")


def load_recheck(path: Path | None, out: Path | None = None,
                 links: list[Link] = ()) -> dict[tuple[str, str, str], dict[str, str]]:  # fmt: skip
    """A recheck's marks (a `check` run's folder or marks.tsv), keyed by (link, pmid, quote): only quotes it found in
    their paper and so checked. Refused for an `out` folder in `TWO_VOTE`. A row judged under another link than its
    link in `links` is left out, and named (`judged_elsewhere`): the link has moved to another step or sign since
    (G3.21a-d-i-e: TREM2's vascular-amyloid refutes would otherwise land on its neuroinflammation link), or its meaning
    was rewritten (C21-e-fa-c). Rows that record neither the statement nor the hash are taken as they are."""
    if path is None:
        return {}
    if out is not None and out.name.startswith(TWO_VOTE):
        sys.exit(f"{out.name} is a first vote, joined to its recheck by cell_quotes.py or paper_steps.py: "
                 "do not merge the recheck into it (G2.20a)")
    rows = [r for r in read_tsv(path / "marks.tsv" if path.is_dir() else path) if judged(r)]
    by_id = {k.id: k for k in links}
    keep = {}
    for r in rows:
        if r["link"] in by_id and (why := judged_elsewhere(r, by_id[r["link"]])):
            print(f"recheck {r['id'] or r['link']} ({r['pmid']}) not applied: {why}", file=sys.stderr)
        else:
            keep[r["link"], r["pmid"], norm(r["quote"])] = r
    return keep


def apply_recheck(rows: list[dict[str, str]], recheck: dict[tuple[str, str, str], dict[str, str]]) -> list[dict[str, str]]:
    """The recheck's marks (`RECHECKED`, with where it found the quote) and reason replace the first checker's for every
    quote it checked and judged otherwise (`VERDICT`: its mark, sound flag or study type, which sets the evidence's
    weight); where it agrees, the first checker's row stands. Run before
    `apply_rejections`. A row a reviewer rejected is left as it is. A row an earlier recheck changed takes the current
    recheck's verdict and reason when either differs, so a corrected recheck replaces it, while applying the same
    recheck again (`review`) changes nothing. An agreeing recheck keeps any binding field it leaves blank, unless
    the field it does record moves."""
    binding = (STATEMENT_COLUMN, LINK_HASH_COLUMN)
    for r in rows:
        s = recheck.get((r["link"], r["pmid"], norm(r.get("quote", ""))))
        if not s or r["reason"].startswith("rejected in review"):
            continue
        head = f"recheck ({s.get('checker_model') or 'second checker'}): {s['reason']} "
        differs = any(r.get(k, "") != s.get(k, "") for k in VERDICT)
        stale = r["reason"].startswith("recheck (") and not r["reason"].startswith(head)
        # an agreeing recheck under today's link still dates the verdict: the row was judged under another (C21-e-fa-c);
        # a row that does not say what it was judged under is not dated by an agreeing recheck (C24-b)
        moved = any(s.get(c) and r.get(c) and r[c] != s[c] for c in binding)
        if differs or stale or moved:
            before = "An earlier recheck" if r["reason"].startswith("recheck (") else f"First checker ({r.get('checker_model', '')})"
            study = f", study {r['study_type']}" if r.get("study_type", "") != s.get("study_type", "") else ""
            r.update({k: s[k] for k in RECHECKED if k in s and k in r},
                     reason=f"{head}{before} said {r['mark']}, sound {r['sound']}{study}: {r['reason']}")  # fmt: skip
            if differs or moved:
                for c in binding:  # use the binding of the incoming verdict as a pair
                    if c in r or s.get(c):
                        r[c] = s.get(c, "")
            else:  # same verdict under the same link: take what the recheck records, keep what it leaves blank
                r.update({c: s[c] for c in binding if s.get(c)})
    return rows


def verdict_reason(reason: str) -> str:
    """The reason of the checker whose verdict a row carries: `apply_rejections` puts a reviewer's reason before it and
    `apply_recheck` the overruled checker's after it (C21-e-fa-i)."""
    reason = reason.split("Checker's reason: ", 1)[-1]
    m = re.match(r"recheck \(.*?\): (.*?)(?: (?:First checker \(|An earlier recheck said ).*)?$", reason, re.S)
    return m.group(1) if m else reason


def apply_rejections(rows: list[dict[str, str]], rejected: dict[tuple[str, ...], str],
                     retracted: dict[str, str] | None = None) -> list[dict[str, str]]:  # fmt: skip
    """Reviewer rejections, then retracted papers (`data/evidence/retracted.tsv`, G3.43-d-d), turn sound marks down."""
    retracted = paper_versions.retracted() if retracted is None else retracted
    for r in rows:
        why = rejected.get((r["link"], r["pmid"], norm(r.get("quote", "")))) or rejected.get((r["link"], r["pmid"]))
        if not why and r["pmid"] in retracted:
            notice = f", notice {retracted[r['pmid']]}" if retracted[r["pmid"]] else ""
            why = f"rejected in review (data/evidence/retracted.tsv): retracted (PubMed: Retracted Publication{notice})."
        if why and r["sound"] == "yes":
            r.update(sound="no", reason=f"{why} Checker's reason: {r['reason']}")
    return rows


def sound_pmids(rows: list[dict[str, str]], link: str, mark: str) -> set[str]:
    """Distinct papers with a sound quote of this mark on this link. Only `mark` rows count (a refuting
    quote is never a support), and a preprint counts as its published article (G3.22)."""
    versions = paper_versions.load()
    return {paper_versions.canonical(r["pmid"], versions)
            for r in rows if r["link"] == link and r["sound"] == "yes" and r["mark"] == mark}  # fmt: skip


def link_summary(link: Link, rows: list[dict[str, str]], costs: Costs, n_papers: int | None) -> dict[str, Any]:
    mine = [r for r in rows if r["link"] == link.id]
    sound = [r for r in mine if r["sound"] == "yes"]
    sup = sound_pmids(rows, link.id, "supports")
    return {
        "link": link.id, "statement": statement(link),
        "papers_read": n_papers, "quotes_proposed": len(mine),
        "quotes_found_in_paper": sum(r["found_in"] not in ("", "not found") for r in mine),
        "sound_supports": len([r for r in sound if r["mark"] == "supports"]),
        "sound_refutes": len([r for r in sound if r["mark"] == "refutes"]),
        "papers_with_sound_support": len(sup), "meets_g3_large_bar": len(sup) >= 2,
        **({"meets_bar": len(sup) >= link.need} if link.kind == "cell" else {}),
        "cost_searcher_usd": round(costs.searcher, 6), "cost_checker_usd": round(costs.checker, 6),
        "cost_per_sound_quote_usd": round(costs.total / len(sound), 6) if sound else None,
    }  # fmt: skip


def retained_summary(link: Link, old: dict[str, Any], rows: list[dict[str, str]]) -> dict[str, Any]:
    """A link `--ids` left out: its evidence fields from its kept rows (after today's rejections), its
    papers read and costs from the earlier run. The seed counts are counted again from the kept rows too, so a recheck
    or rejection reaches them (C20), and `seed_pmids` from the links file's current seeds (C30); how many seed papers
    were read stays the earlier run's. A summary that says
    `"waiting": true` has no evidence counts to refresh and is kept as written (C23)."""
    if old.get("waiting"):
        return old
    costs = Costs(old.get("cost_searcher_usd") or 0.0, old.get("cost_checker_usd") or 0.0)
    fresh = link_summary(link, rows, costs, old.get("papers_read"))
    if link.seed_pmids and "seed_papers_with_sound_support" in old:
        seeds = set(link.seed_pmids)
        n = len(sound_pmids([r for r in rows if r["pmid"] in seeds], link.id, "supports"))
        fresh |= {"seed_pmids": len(link.seed_pmids), "seed_papers_with_sound_support": n, "settled_by_seeds": n >= link.need}
    keep = {"papers_read", "cost_searcher_usd", "cost_checker_usd"}
    return old | {k: v for k, v in fresh.items() if k not in keep} | {k: old[k] for k in keep if k in old}


def lean_str(text: str) -> str:
    return '"' + " ".join(text.split()).replace("\\", "\\\\").replace('"', "'") + '"'


def lean_statements(links: list[Link], rows: list[dict[str, str]], lean_cfg: dict[str, Any], source: str) -> str:
    """Lean `Statement`s holding the sound quotes, one per link with a `lean` entry. One quote per
    paper (the first, supports before refutes; a preprint and its article are one paper, G3.22), sorted
    by year, as `parkinsons_render.py` does."""
    out = [f"import {m}" for m in lean_cfg.get("imports", ["BioLean"])]
    out += ["", f"/-! Rendered by `scripts/evidence/link_evidence.py` from `{source}`. Do not edit by hand.",
            "Only quotes the checker marked sound are used; each note is the quote, found word for word in",
            "the cited paper. No person has checked these marks. -/", ""]  # fmt: skip
    ns = lean_cfg.get("namespace", "")
    if ns:
        out += [f"namespace {ns}", ""]
    versions = paper_versions.load()

    def paper(r: dict[str, str]) -> str:  # a preprint and its article are one paper: keep the first (G3.22)
        return paper_versions.canonical(r["pmid"], versions)

    n = 0
    for link in links:
        if not link.lean:
            continue
        good = [r for r in rows if r["link"] == link.id and r["sound"] == "yes" and r["mark"] in ("supports", "refutes")]
        seen: set[tuple[str, str]] = set()
        ev = [r for r in good if not ((paper(r), r["mark"]) in seen or seen.add((paper(r), r["mark"])))]
        ev.sort(key=lambda r: (int(r["year"] or 0), int(r["pmid"]), r["mark"] != "supports"))
        name = link.lean["name"]
        if not ev:
            out += [f"-- {name}: no sound quote, no statement.", ""]
            continue
        n += 1
        items = ",\n".join(
            f"    {{ pmid := {r['pmid']}, year := {int(r['year'] or 0)}, kind := .{KIND[r['study_type']]}, "
            f"polarity := .{r['mark']}, note := {lean_str(r['quote'])} }}" for r in ev)  # fmt: skip
        out += [f"def {name} : Statement where", f"  id := {lean_str(name)}",
                f"  text := {lean_str(link.lean.get('text', name))}", f"  claim := {link.lean['claim']}",
                "  evidence := [", items, "  ]", ""]  # fmt: skip
    if ns:
        out += [f"end {ns}"]
    return "\n".join(out) + "\n"


# ---------------------------------------------------------------------------
# Comparison with known marks
# ---------------------------------------------------------------------------


def known_rows(path: Path) -> list[dict[str, str]]:
    """Program 12's marks (`data/stress/12/chain/marks.tsv`) in this script's mark words."""
    out = []
    for r in read_tsv(path):
        mark = "refutes" if r["stance"] == "oppose" else "supports"
        if r["says_link"] == "no":
            mark = "irrelevant"
        out.append({**r, "mark": mark})
    return out


def kappa(pairs: list[tuple[str, str]]) -> float | None:
    """Cohen's kappa for two raters over the same items."""
    n = len(pairs)
    if not n:
        return None
    po = sum(a == b for a, b in pairs) / n
    ca, cb = Counter(a for a, _ in pairs), Counter(b for _, b in pairs)
    pe = sum(ca[k] * cb[k] for k in set(ca) | set(cb)) / (n * n)
    return None if pe == 1 else (po - pe) / (1 - pe)


def compare(known: list[dict[str, str]], ours: list[dict[str, str]], links: list[str] | None = None) -> dict[str, Any]:
    """Quote by quote (same PMID and quote) on sound, and link by link on papers with a sound
    supporting quote and on G3's bar of two."""
    links = links or sorted({r["link"] for r in ours})
    known = [r for r in known if r["link"] in links]
    kidx = {(r["link"], r["pmid"], norm(r["quote"])): r for r in known}
    pairs = []
    for r in ours:
        k = kidx.get((r["link"], r["pmid"], norm(r["quote"])))
        if k is not None:
            pairs.append((k, r))
    sound = [(k["sound"], o["sound"]) for k, o in pairs]
    per_link = []
    for link in links:
        ks, os_ = sound_pmids(known, link, "supports"), sound_pmids(ours, link, "supports")
        per_link.append({
            "link": link, "known_papers_sound_support": len(ks), "our_papers_sound_support": len(os_),
            "shared_papers": len(ks & os_), "known_meets_bar": len(ks) >= 2, "ours_meets_bar": len(os_) >= 2,
            "known_sound_refutes": len(sound_pmids(known, link, "refutes")),
            "our_sound_refutes": len(sound_pmids(ours, link, "refutes")),
        })  # fmt: skip
    return {
        "quotes_compared": len(pairs),
        "sound_agree": sum(a == b for a, b in sound),
        "sound_kappa": kappa(sound),
        "sound_confusion": {f"known {a}, ours {b}": n for (a, b), n in sorted(Counter(sound).items())},
        "links": per_link,
        "links_bar_agree": sum(x["known_meets_bar"] == x["ours_meets_bar"] for x in per_link),
    }  # fmt: skip


# ---------------------------------------------------------------------------
# Commands
# ---------------------------------------------------------------------------


def make_models(a: argparse.Namespace, cache: Cache) -> tuple[Model, Model, Model]:
    """Searcher, checker and extractor (the searcher's model unless `--extractor-model`), sharing one pending list."""
    calls = model_calls(cache)
    searcher = CachedModel(ClaudeCLI(a.searcher_model), cache, calls)
    extractor = getattr(a, "extractor_model", None)
    return (searcher, CachedModel(ClaudeCLI(a.checker_model), cache, calls),
            CachedModel(ClaudeCLI(extractor), cache, calls) if extractor else searcher)  # fmt: skip


def start_pending(a: argparse.Namespace, *models: Model) -> ModelCalls | None:
    """With `--pending`, the models' shared call helper switched to pending mode; else None."""
    if not getattr(a, "pending", None):
        return None
    calls = {getattr(m, "calls", None) for m in models}
    if len(calls) != 1 or None in calls:
        sys.exit("--pending needs the disk cache (not --no-cache) and cached models sharing one call helper")
    [c] = calls
    c.pending()
    return c


def rechecked_ids(rows: list[dict[str, str]]) -> list[str]:
    """Rows whose verdict a recheck set (`apply_recheck`'s reason, also under a reviewer's rejection). `run
    --keep-earlier` checks an earlier quote again with the first checker, from the cache, so such a row reads the first
    checker's mark until the recheck is applied again. C21-e-fa-a: Friedreich ataxia's seeds-only rerun "flipped" 3 of
    6 rows so; the cache had answered every one (each link's checker cost was the same to six decimal places)."""
    return [r["id"] or r["link"] for r in rows
            if r["reason"].startswith("recheck (") or "Checker's reason: recheck (" in r["reason"]]  # fmt: skip


def earlier_rows(out: Path, waiting: set[str]) -> list[dict[str, str]]:
    """The rows an earlier marks.tsv in `out` holds for links that now wait (or that `--ids` left out), so a
    pending round or a run on some links deletes nothing."""
    p = out / "marks.tsv"
    return [r for r in read_tsv(p) if r["link"] in waiting] if waiting and p.exists() else []


def earlier_summaries(out: Path, ids: set[str]) -> dict[str, dict[str, Any]]:
    """An earlier summary.json's per-link entries for `ids`."""
    p = out / "summary.json"
    if not ids or not p.exists():
        return {}
    return {x["link"]: x for x in json.loads(p.read_text(encoding="utf-8")).get("links", []) if x["link"] in ids}


def waiting_summary(link: Link, kept: list[dict[str, str]]) -> dict[str, Any]:
    return {"link": link.id, "statement": statement(link), "waiting": True,
            "earlier_rows_kept": sum(r["link"] == link.id for r in kept)}  # fmt: skip


def end_pending(a: argparse.Namespace, calls: ModelCalls | None, summary: dict[str, Any], waiting: list[str]) -> None:
    summary["links_waiting"] = len(waiting)
    if calls is not None:
        n = calls.write_pending(Path(a.pending))
        summary.update(pending_calls=n, pending_file=str(a.pending))
        print(f"{len(waiting)} links wait on {n} model calls, written to {a.pending}", file=sys.stderr)


def summary_totals(summary: dict[str, Any], rows: list[dict[str, str]]) -> None:
    """The summary's whole-folder counts and costs, from its rows and its own cost fields."""
    sound = sum(r["sound"] == "yes" for r in rows)
    total = summary["cost_searcher_usd"] + summary["cost_checker_usd"]
    per_quote = sound and not summary.get("links_waiting") and not summary.get("links_not_run")  # their cost is not counted
    summary.update(sound_quotes=sound, cost_total_usd=round(total, 6),
                   cost_per_sound_quote_usd=round(total / sound, 6) if per_quote else None,
                   checker_cost_per_sound_quote_usd=round(summary["cost_checker_usd"] / sound, 6) if per_quote else None)  # fmt: skip


def summary_json(summary: dict[str, Any]) -> str:
    return json.dumps(summary, indent=1) + "\n"


def marks_source(out: Path) -> str:
    """The marks.tsv path a rendered Lean file names in its `Rendered by ... from` line."""
    src = (out / "marks.tsv").resolve()
    return str(src.relative_to(ROOT)) if src.is_relative_to(ROOT) else str(src)


def reviewed_summary(summary: dict[str, Any], links: list[Link], rows: list[dict[str, str]]) -> dict[str, Any]:
    """`summary` with each link's evidence counts counted again from `rows`, as `review` writes it (a link the links
    file no longer holds, or one still waiting, is kept as written), and its totals counted again."""
    by_id = {k.id: k for k in links}
    summary = dict(summary)
    summary["links"] = [retained_summary(by_id[x["link"]], x, rows) if x["link"] in by_id and not x.get("waiting") else x
                        for x in summary.get("links", [])]  # fmt: skip
    summary_totals(summary, rows)
    return summary


def finish(out: Path, links: list[Link], rows: list[dict[str, str]], summary: dict[str, Any], lean_cfg: dict[str, Any],
           lean_path: Path | None) -> None:  # fmt: skip
    write_marks(out / "marks.tsv", rows, any(k.kind == "cell" for k in links))
    summary_totals(summary, rows)
    (out / "summary.json").write_text(summary_json(summary), encoding="utf-8")
    if lean_path is not None:
        lean_path.parent.mkdir(parents=True, exist_ok=True)
        lean_path.write_text(lean_statements(links, rows, lean_cfg, marks_source(out)), encoding="utf-8")
    print(json.dumps({k: v for k, v in summary.items() if k != "links"}, indent=1))


def cmd_run(a: argparse.Namespace, searcher: Model | None = None, checker: Model | None = None,
            epmc: EuropePMC | None = None, extractor: Model | None = None) -> dict[str, Any]:  # fmt: skip
    cache = Cache(None if a.no_cache else Path(a.cache))
    links, lean_cfg = load_links(Path(a.links), a.ids.split(",") if a.ids else None)
    every, _ = load_links(Path(a.links))  # links `--ids` leaves out keep their earlier rows, as waiting links do
    if searcher is None or checker is None:
        searcher, checker, extractor = make_models(a, cache)
    extractor = extractor or searcher
    epmc = epmc or EuropePMC(cache, refetch_pubmed=getattr(a, "refetch_pubmed", False),
                             text_from=getattr(a, "full_text", None))  # fmt: skip
    rejected = load_rejections(Path(a.rejected) if getattr(a, "rejected", None) else None)
    recheck = load_recheck(Path(a.recheck) if getattr(a, "recheck", None) else None, Path(a.out), every)
    calls = start_pending(a, searcher, checker, extractor)
    # A seeds-only run (`--max-papers 0`) keeps the earlier quotes too: it reads only `seed_pmids`, so without them a
    # paper the search had found would drop out of marks.tsv (Alzheimer's PILRA lost its one primary, G3.21a-d-i-t-b-a).
    keep = getattr(a, "keep_earlier", False) or a.max_papers == 0
    prior = earlier_rows(Path(a.out), {k.id for k in links}) if keep else []
    if prior and not recheck and (moved := rechecked_ids(prior)):
        print(f"warning: {len(moved)} earlier rows carry a recheck's verdict ({', '.join(moved[:3])}"
              f"{', ...' if len(moved) > 3 else ''}); without --recheck this run writes the first checker's marks for "
              "them. Pass --recheck, or run review --recheck after.", file=sys.stderr)  # fmt: skip
    rows, per_link, c_s, c_c = [], [], 0.0, 0.0
    def one(link: Link) -> tuple[list[dict[str, str]], Costs, int, dict[str, Any]] | None:
        try:
            out = run_link(link, searcher, checker, epmc, a, rejected, extractor, earlier_cands(prior, link), recheck)
        except Pending:
            print(f"{link.id}: waits on model calls", file=sys.stderr)
            return None
        print(f"{link.id}: {out[2]} papers, {len(out[0])} quotes, {sum(x['sound'] == 'yes' for x in out[0])} sound",
              file=sys.stderr)  # fmt: skip
        return out

    with ThreadPoolExecutor(max_workers=max(1, a.link_workers)) as ex:
        done = list(ex.map(one, links))  # links in parallel; results kept in the links file's order
    waiting = [k.id for k, d in zip(links, done) if d is None]
    not_run = {k.id for k in every} - {k.id for k in links}
    kept = earlier_rows(Path(a.out), set(waiting) | not_run)
    before = earlier_summaries(Path(a.out), not_run)
    result = {k.id: d for k, d in zip(links, done)}
    for link in every:
        if link.id in not_run:
            mine = apply_rejections([r for r in kept if r["link"] == link.id], rejected)
            rows += mine
            if link.id in before:
                per_link.append(retained_summary(link, before[link.id], mine))
            continue
        d = result[link.id]
        if d is None:
            rows += apply_rejections([r for r in kept if r["link"] == link.id], rejected)
            per_link.append(waiting_summary(link, kept))
            continue
        r, costs, n, seed_info = d
        rows += r
        per_link.append(link_summary(link, r, costs, n) | (seed_info if link.seed_pmids else {}))
        c_s, c_c = c_s + costs.searcher, c_c + costs.checker
    summary = {"mode": "run", "prompt_version": PROMPT_VERSION, "searcher_model": searcher.name,
               **({"extractor_model": extractor.name} if extractor is not searcher else {}),
               "checker_model": checker.name, "links": per_link,
               "cost_searcher_usd": round(c_s, 6), "cost_checker_usd": round(c_c, 6)}  # fmt: skip
    if not_run:
        summary["links_not_run"] = len(not_run)
    end_pending(a, calls, summary, waiting)
    finish(Path(a.out), every, rows, summary, lean_cfg, Path(a.lean) if a.lean else None)
    return summary


def cmd_check(a: argparse.Namespace, checker: Model | None = None, epmc: EuropePMC | None = None) -> dict[str, Any]:
    """The checker alone, on quotes someone else proposed (a marks file with link, pmid, quote, stance). Links `--ids`
    leaves out keep their rows and summaries from the earlier marks.tsv and summary.json in `--out`, as in `run` (C21):
    before, a recheck of some links wiped the rest's verdicts. A link that is checked keeps its earlier rows whose quotes
    `--quotes` does not hold (`merge_checked`): before, `check --ids X` rewrote X's rows from `--quotes` alone, and 21
    Huntington recheck rows never copied into `all-quotes.tsv` vanished (G3.43-d-a-a-a-a). Reviewer rejections (`--rejected`) apply to every row
    written, checked today or kept: before, a rerun wrote the checker's marks without them (G2.13e, PR 419)."""
    cache = Cache(None if a.no_cache else Path(a.cache))
    links, lean_cfg = load_links(Path(a.links), a.ids.split(",") if a.ids else None)
    every, _ = load_links(Path(a.links))
    if checker is None:
        checker = CachedModel(ClaudeCLI(a.checker_model), cache)
    epmc = epmc or EuropePMC(cache, text_from=getattr(a, "full_text", None))
    given = [r for r in read_tsv(Path(a.quotes)) if r["link"] in {k.id for k in links}]
    rejected = load_rejections(Path(a.rejected) if getattr(a, "rejected", None) else None)
    calls = start_pending(a, checker)
    earlier = earlier_rows(Path(a.out), {k.id for k in links})
    result: dict[str, tuple[list[dict[str, str]], dict[str, Any]] | None] = {}  # None: waits on model calls
    for link in links:
        cands = [Candidate(link.id, r["pmid"], " ".join(r["quote"].split()),
                           r.get("stance") or r.get("proposed_stance", ""), r.get("id", ""))
                 for r in given if r["link"] == link.id]  # fmt: skip
        cands = dedupe(cands)
        papers: dict[str, Paper] = {}
        for pmid in dict.fromkeys(c.pmid for c in cands):
            hit = epmc.paper(pmid)
            if hit is not None:
                p = Paper.from_epmc(hit)
                if not all(find_quote(c.quote, p.sections()) for c in cands if c.pmid == pmid) and p.pmcid:
                    xml = epmc.full_text(p.pmcid)  # try even when not flagged open access
                    p.full_text = full_text_paragraphs(xml) if xml else []
                papers[pmid] = p
        try:
            r = check_all(link, papers, cands, checker, a.workers)
        except Pending:
            result[link.id] = None
            continue
        cost = Costs(checker=sum(float(x["checker_cost_usd"]) for x in r))  # today's calls only
        r, n = merge_checked([x for x in earlier if x["link"] == link.id], r)
        if n:
            print(f"{link.id}: {n} earlier rows kept, their quotes not in {a.quotes}", file=sys.stderr)
        r = apply_rejections(r, rejected)  # a recheck rerun keeps the reviewer's rejections (bug from G2.13e, PR 419)
        result[link.id] = r, link_summary(link, r, cost, None)
    waiting = [k for k, d in result.items() if d is None]
    not_run = {k.id for k in every} - set(result)
    kept, before = earlier_rows(Path(a.out), set(waiting) | not_run), earlier_summaries(Path(a.out), not_run)
    rows, per_link = [], []
    for link in every:  # the links file's order, as `run` writes
        mine = apply_rejections([r for r in kept if r["link"] == link.id], rejected)
        if link.id in not_run:
            rows += mine
            if link.id in before:
                per_link.append(retained_summary(link, before[link.id], mine))
        elif (d := result[link.id]) is None:
            rows += mine
            per_link.append(waiting_summary(link, mine))
        else:
            rows += d[0]
            per_link.append(d[1])
    cost = round(sum(x.get("cost_checker_usd", 0.0) for x in per_link if x["link"] in result), 6)  # today's only
    summary = {"mode": "check", "prompt_version": PROMPT_VERSION, "checker_model": checker.name,
               "quotes_from": a.quotes, "links": per_link, "cost_searcher_usd": 0.0, "cost_checker_usd": cost}  # fmt: skip
    if not_run:
        summary["links_not_run"] = len(not_run)
    end_pending(a, calls, summary, waiting)
    finish(Path(a.out), every, rows, summary, lean_cfg, Path(a.lean) if a.lean else None)
    return summary


def cmd_review(a: argparse.Namespace) -> dict[str, Any]:
    """A recheck (`--recheck`) and reviewer rejections (`--rejected`) applied to the marks already in `--out`; marks.tsv,
    the summary's per-link evidence counts and the Lean statements written again. No search, no model call.
    A rejection only ever turns a row down: a line taken out of `--rejected` leaves its row turned down here, as the
    written marks no longer hold the checker's verdict alone. To take one back, rerun `run` or `check` from cache with
    the new file; they rebuild each row from the checker's cached reply."""
    out = Path(a.out)
    links, lean_cfg = load_links(Path(a.links))
    rows = read_tsv(out / "marks.tsv")
    rows = apply_rejections(apply_recheck(rows, load_recheck(Path(a.recheck) if a.recheck else None, out, links)),
                            load_rejections(Path(a.rejected) if a.rejected else None))  # fmt: skip
    summary = json.loads((out / "summary.json").read_text(encoding="utf-8"))
    by_id = {k.id: k for k in links}
    for r in rows:  # a verdict answering another question stays, but is named, so a recheck can be asked for (C21-e-fa-c)
        if r["link"] in by_id and (why := judged_elsewhere(r, by_id[r["link"]])):
            print(f"{out}: {r['id'] or r['link']} ({r['pmid']}) {why}: check it again", file=sys.stderr)
    summary = reviewed_summary(summary, links, rows)
    finish(out, links, rows, summary, lean_cfg, Path(a.lean) if a.lean else None)
    return summary


def cmd_compare(a: argparse.Namespace) -> dict[str, Any]:
    res = compare(known_rows(Path(a.known)), read_tsv(Path(a.ours)), a.ids.split(",") if a.ids else None)
    print(json.dumps(res, indent=1))
    return res


def parser() -> argparse.ArgumentParser:
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    sub = ap.add_subparsers(dest="cmd", required=True)
    for name in ("run", "check"):
        s = sub.add_parser(name)
        s.add_argument("--links", required=True, help="links JSON file")
        s.add_argument("--ids", help="comma-separated link ids (default: all)")
        s.add_argument("--out", required=True, help="output directory for marks.tsv and summary.json")
        s.add_argument("--lean", help="write Lean statements to this file")
        s.add_argument("--checker-model", default="haiku", help="claude CLI model alias or id (default haiku)")
        s.add_argument("--workers", type=int, default=4, help="checker calls in parallel")
        s.add_argument("--cache", default=str(DEFAULT_CACHE))
        s.add_argument("--no-cache", action="store_true")
        s.add_argument("--full-text", choices=TEXT_SOURCES,
                       help="where uncached full texts come from: pmc, NCBI efetch (default since G3.24-c), or europepmc "
                            "(PMC when it fails; also BIOLEAN_FULL_TEXT=europepmc; G3.24-b)")
        s.add_argument("--pending", help="write uncached model calls to this file instead of running them "
                                         "(biolean/model_calls.py); links that wait write no marks")  # fmt: skip
        s.add_argument("--rejected", help="TSV (link, pmid, reason, by) of sound marks a reviewer rejected; applied "
                                          "after every check, so a rerun keeps them")  # fmt: skip
        if name == "run":
            s.add_argument("--searcher-model", default="sonnet", help="claude CLI model alias or id (default sonnet)")
            s.add_argument("--extractor-model", help="model that reads the papers for quotes (default: the searcher's); "
                                                     "the searcher still writes the queries")
            s.add_argument("--keep-earlier", action="store_true",
                           help="keep the run links' quotes from the earlier marks.tsv in --out (checked again, "
                                "cached), so a new extractor or more papers only add quotes")
            s.add_argument("--search-anyway", action="store_true",
                           help="search even when the seed papers (or kept quotes from them) already settle the link")
            s.add_argument("--link-workers", type=int, default=1, help="links searched in parallel (default 1)")
            s.add_argument("--recheck", help="a recheck's folder (or marks.tsv), from `check --checker-model opus` on "
                                             "the sound quotes: its mark and sound flag win for each quote it checked")
            s.add_argument("--queries", type=int, default=4, help="queries the searcher writes per link")
            s.add_argument("--per-query", type=int, default=8, help="Europe PMC hits read per query")
            s.add_argument("--max-papers", type=int, default=24, help="papers read per link beyond its seed papers (0: read the seeds only, no search, "
                                "and keep the earlier quotes as --keep-earlier does)")
            s.add_argument("--sort", choices=("both", "relevance", "cited"), default="both",
                           help="Europe PMC order: relevance, most cited, or both interleaved (default)")
            s.add_argument("--batch", type=int, default=6, help="papers per extraction call")
            s.add_argument("--paragraphs", type=int, default=6, help="full-text paragraphs kept per open-access paper")
            s.add_argument("--seed-paragraphs", type=int, default=SEED_PARAGRAPHS,
                           help=f"full-text paragraphs kept per seed paper (default {SEED_PARAGRAPHS}; never fewer "
                                "than --paragraphs)")
            s.add_argument("--refetch-pubmed", action="store_true",
                           help="ask Europe PMC again for searches cached from the PubMed fallback (G3.24)")
        else:
            s.add_argument("--quotes", required=True, help="marks TSV with link, pmid, quote, stance")
    r = sub.add_parser("review", help="apply a recheck and rejections to the marks in --out; no search, no model call")
    r.add_argument("--links", required=True, help="links JSON file")
    r.add_argument("--out", required=True, help="the folder whose marks.tsv and summary.json are reviewed")
    r.add_argument("--lean", help="write Lean statements to this file")
    r.add_argument("--recheck", help="a recheck's folder (or marks.tsv): its mark and sound flag win")
    r.add_argument("--rejected", help="TSV (link, pmid, reason, by) of sound marks a reviewer rejected")
    c = sub.add_parser("compare")
    c.add_argument("--known", required=True, help="program 12 marks TSV")
    c.add_argument("--ours", required=True, help="this script's marks TSV")
    c.add_argument("--ids", help="comma-separated link ids (default: those in --ours)")
    return ap


def main(argv: list[str] | None = None) -> None:
    a = parser().parse_args(argv)
    {"run": cmd_run, "check": cmd_check, "review": cmd_review, "compare": cmd_compare}[a.cmd](a)


if __name__ == "__main__":
    main()
