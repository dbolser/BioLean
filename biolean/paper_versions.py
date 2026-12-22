"""Versions of one paper (a preprint and its published article) count as one paper on the G3 bar (G3.22).

PubMed indexes some bioRxiv/medRxiv preprints under their own PMID, so a preprint and its published
article can both be marked sound on one link and look like two papers (GRN in PR 228: PMIDs 36865171
and 37974165). `data/evidence/paper_versions.tsv` records each pair of PMIDs a person or
`scripts/evidence/paper_versions.py` has looked at: verdict `same` (one paper; `pmid` counts as
`same_as`) or `different` (two papers that share a title, such as abstracts in one supplement).
Counting code maps every PMID through `canonical` before taking distinct papers. Titles alone do not
decide: generic titles ("Cystic fibrosis") are shared by different papers, so `title_twins` only finds
pairs to look at, and `tests/test_paper_versions.py` fails while a committed pair is undecided.
"""

from __future__ import annotations

import csv
import re
from collections import defaultdict
from collections.abc import Iterable, Mapping
from pathlib import Path

VERSIONS_PATH = Path(__file__).resolve().parents[1] / "data" / "evidence" / "paper_versions.tsv"
COLUMNS = ("pmid", "same_as", "verdict", "reason")
# Retracted papers among those that could count (G3.43-d-d): written by `scripts/evidence/paper_versions.py` from PubMed's
# publication type "Retracted Publication" and its "RetractionIn" links. A sound mark on one of them is turned down by
# `link_evidence.apply_rejections` and fails `tests/test_paper_versions.py`.
RETRACTED_PATH = VERSIONS_PATH.with_name("retracted.tsv")
RETRACTED_COLUMNS = ("pmid", "notice", "title")


def read(path: Path = VERSIONS_PATH) -> list[dict[str, str]]:
    if not path.exists():
        return []
    with path.open(newline="") as f:
        return [r for r in csv.DictReader(f, delimiter="\t") if r["pmid"].strip()]


def load(path: Path = VERSIONS_PATH) -> dict[str, str]:
    """PMID -> the PMID it is a version of, for `same` rows (as strings). Chains are followed."""
    raw = {r["pmid"].strip(): r["same_as"].strip() for r in read(path) if r["verdict"].strip() == "same"}
    out = {}
    for pmid, cur in raw.items():
        seen = {pmid}
        while cur in raw and cur not in seen:
            seen.add(cur)
            cur = raw[cur]
        out[pmid] = cur
    return out


def retracted(path: Path = RETRACTED_PATH) -> dict[str, str]:
    """Retracted PMID -> the PMID of its retraction notice ("" when PubMed names none)."""
    return {r["pmid"].strip(): r["notice"].strip() for r in read(path)}


def decided(path: Path = VERSIONS_PATH) -> set[frozenset[str]]:
    """Every pair with a verdict, either way round."""
    return {frozenset((r["pmid"].strip(), r["same_as"].strip())) for r in read(path)}


def canonical(pmid: str | int, versions: Mapping[str, str]) -> str:
    return versions.get(str(pmid), str(pmid))


def distinct_papers(pmids: Iterable[str | int], versions: Mapping[str, str]) -> set[str]:
    return {canonical(p, versions) for p in pmids}


def title_key(title: str) -> str:
    """Case, punctuation and spacing do not tell two versions apart (36865171 vs 37974165 differ only in case)."""
    return re.sub(r"[^a-z0-9]+", " ", title.lower()).strip()


def title_twins(rows: Iterable[Mapping[str, str]]) -> set[frozenset[str]]:
    """Pairs of PMIDs with the same normalised title on the same link, among sound supporting rows: the
    pairs that could count one paper twice."""
    groups: dict[tuple[str, str], set[str]] = defaultdict(set)
    for r in rows:
        if r.get("sound") == "yes" and r.get("mark") == "supports" and r.get("pmid") and title_key(r.get("title", "")):
            groups[(r["link"], title_key(r["title"]))].add(r["pmid"])
    out: set[frozenset[str]] = set()
    for pmids in groups.values():
        ps = sorted(pmids)
        out |= {frozenset((a, b)) for i, a in enumerate(ps) for b in ps[i + 1 :]}
    return out
