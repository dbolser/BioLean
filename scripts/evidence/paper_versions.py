"""Find preprints and retracted papers in our evidence (G3.22, G3.43-d-d).

Collects every PMID that could count on a link (sound rows of every committed `marks.tsv`, and every
`pmid := N` in the Lean sources), asks PubMed (efetch XML, 200 at a time; generic tool name, no email;
each answer cached for the day under `--cache`) which are preprints (publication type Preprint) and which
article each was updated in (`CommentsCorrections` of type `UpdateIn`), and writes
`data/evidence/paper_versions.tsv`: one `same` row per preprint with a published version. Rows a person
added (any reason not starting "PubMed:") are kept as they are.

The same pass finds retracted papers (publication type "Retracted Publication", or a `RetractionIn`
link) and writes them to `data/evidence/retracted.tsv`, the cached list the pipeline and tests read
without the network: `link_evidence.apply_rejections` turns down every sound mark on one, and
`tests/test_paper_versions.py` fails while a committed sound mark or Lean `pmid :=` names one. Each hit
is printed with the marks files and links (or Lean files) it holds sound quotes on. A retraction PubMed
has not indexed yet can be added by hand; rows are only ever added, never dropped, by a fetch.

It then lists title twins (two PMIDs with the same normalised title among one link's sound supporting
quotes) that no row decides; `tests/test_paper_versions.py` fails on those, so add a `same` or
`different` row by hand.

Usage:
    uv run python scripts/evidence/paper_versions.py           # fetch, rewrite the TSV, list twins
    uv run python scripts/evidence/paper_versions.py --check   # list undecided twins only, no network
"""

from __future__ import annotations

import argparse
import csv
import datetime
import re
import sys
import xml.etree.ElementTree as ET
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "scripts/evidence"))
import link_evidence as le  # noqa: E402

from biolean import paper_versions as pv  # noqa: E402

AUTO = "PubMed: preprint, updated in"


def marks_files(root: Path = ROOT) -> list[Path]:
    return sorted((root / "data").rglob("marks.tsv"))


def read_marks(path: Path) -> list[dict[str, str]]:
    csv.field_size_limit(sys.maxsize)
    with path.open(newline="") as f:
        return list(csv.DictReader(f, delimiter="\t"))


def our_pmids(root: Path = ROOT) -> set[str]:
    out = {r["pmid"] for p in marks_files(root) for r in read_marks(p) if r.get("sound") == "yes" and r.get("pmid", "").isdigit()}
    for p in (root / "BioLean").rglob("*.lean"):
        out |= set(re.findall(r"\bpmid := (\d+)", p.read_text()))
    return out - {"0"}


def preprint_updates(xml: str) -> dict[str, str]:
    """Preprint PMID -> the PMID PubMed says it was updated in, from efetch XML."""
    out = {}
    for art in ET.fromstring(xml).iter("PubmedArticle"):
        pmid = art.findtext("MedlineCitation/PMID", "")
        types = {t.text for t in art.iter("PublicationType")}
        if "Preprint" not in types:
            continue
        for cc in art.iter("CommentsCorrections"):
            target = cc.findtext("PMID", "")
            if cc.get("RefType") == "UpdateIn" and target and target != pmid:
                out[pmid] = target
                break
    return out


RETRACTED_TYPE = "Retracted Publication"


def retractions(xml: str) -> dict[str, dict[str, str]]:
    """Retracted PMID -> its `retracted.tsv` row (pmid, notice, title), from efetch XML. A retraction notice itself
    (publication type "Retraction of Publication") is not a retracted paper."""
    out = {}
    for art in ET.fromstring(xml).iter("PubmedArticle"):
        pmid = art.findtext("MedlineCitation/PMID", "")
        notices = [cc.findtext("PMID", "") for cc in art.iter("CommentsCorrections") if cc.get("RefType") == "RetractionIn"]
        if RETRACTED_TYPE in {t.text for t in art.iter("PublicationType")} or notices:
            t = art.find("MedlineCitation/Article/ArticleTitle")
            title = " ".join("".join(t.itertext()).split()) if t is not None else ""
            out[pmid] = {"pmid": pmid, "notice": next((n for n in notices if n), ""), "title": title}
    return out


def fetch_records(pmids: set[str], pubmed: le.PubMed, cache: le.Cache | None = None, batch: int = 200,
                  today: str | None = None) -> tuple[dict[str, str], dict[str, dict[str, str]]]:  # fmt: skip
    """(preprint -> its published article, retracted PMID -> row) for `pmids`, `batch` PMIDs to a request. Each answer
    is cached under its URL and `today`, so a rerun the same day asks PubMed nothing, and the next day asks again (a
    paper can be retracted at any time)."""
    ids, today = sorted(pmids, key=int), today or datetime.date.today().isoformat()
    cache = cache or le.Cache(None)
    updates: dict[str, str] = {}
    retracted: dict[str, dict[str, str]] = {}
    for i in range(0, len(ids), batch):
        url = pubmed.url("efetch", db="pubmed", id=",".join(ids[i : i + batch]), retmode="xml")
        key = le._key(["efetch", url.split("&api_key=")[0], today])
        if (body := cache.get("pubmed-status", key)) is None and (body := pubmed.get(url)):
            cache.put("pubmed-status", key, body)
        if body:
            updates |= preprint_updates(body)
            retracted |= retractions(body)
        print(f"  {min(i + batch, len(ids))} of {len(ids)} PMIDs, {len(updates)} preprints with a published version, "
              f"{len(retracted)} retracted", file=sys.stderr)  # fmt: skip
    return updates, retracted


def merged_rows(old: list[dict[str, str]], updates: dict[str, str]) -> list[dict[str, str]]:
    hand = [r for r in old if not r["reason"].startswith("PubMed:")]
    taken = {r["pmid"] for r in hand}
    auto = [{"pmid": p, "same_as": q, "verdict": "same", "reason": f"{AUTO} {q}"} for p, q in updates.items() if p not in taken]
    return sorted(hand + auto, key=lambda r: int(r["pmid"]))


def write(rows: list[dict[str, str]], path: Path = pv.VERSIONS_PATH, columns: tuple[str, ...] = pv.COLUMNS) -> None:
    with path.open("w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=columns, delimiter="\t", lineterminator="\n")
        w.writeheader()
        w.writerows(rows)


def merged_retracted(old: list[dict[str, str]], found: dict[str, dict[str, str]]) -> list[dict[str, str]]:
    """Every row already listed (hand rows too; PubMed does not un-retract) plus each new hit."""
    have = {r["pmid"]: r for r in old}
    return sorted([*have.values(), *(r for p, r in found.items() if p not in have)], key=lambda r: int(r["pmid"]))


# Decision-program studies of retraction itself (program 11's attacks, R11a's withdrawn paper): they cite the retracted
# papers on purpose.
RETRACTION_STUDIES = frozenset({"BioLean/Stress/Attack/Amyloid.lean", "BioLean/Stress/Rivals.lean"})


def first_vote(marks: Path) -> Path | None:
    """The marks.tsv a recheck folder (`opus`, `<folder>-opus`, `<folder>-opus-combined`) is reviewed into, if it
    exists: `review` (or, for two-vote folders, the first vote) decides whether a quote counts there."""
    d = marks.parent
    name = "links" if d.name == "opus" else re.sub(r"-opus(-combined)?$", "", d.name)
    return first if name != d.name and (first := d.with_name(name) / "marks.tsv").exists() else None


def retracted_uses(retracted: set[str], root: Path = ROOT) -> list[str]:
    """One line per place a retracted paper could still count: a sound row of a committed marks.tsv (its file, link
    and mark; a recheck folder's rows only when it has no first-vote folder) or a Lean `pmid := N` outside
    `RETRACTION_STUDIES`."""
    out = []
    for p in marks_files(root):
        if first_vote(p) is None:
            out += [f"{r['pmid']}: {p.relative_to(root)} {r['link']} ({r.get('mark', '')})"
                    for r in read_marks(p) if r.get("sound") == "yes" and r.get("pmid") in retracted]  # fmt: skip
    for p in sorted((root / "BioLean").rglob("*.lean")):
        if p.relative_to(root).as_posix() in RETRACTION_STUDIES:
            continue
        hits = set(re.findall(r"\bpmid := (\d+)", p.read_text())) & retracted
        out += [f"{h}: {p.relative_to(root)}" for h in sorted(hits, key=int)]
    return out


def undecided_twins(root: Path = ROOT, path: Path = pv.VERSIONS_PATH) -> list[tuple[str, list[str]]]:
    done = pv.decided(path)
    out = []
    for p in marks_files(root):
        twins = [sorted(t) for t in pv.title_twins(read_marks(p)) if t not in done]
        if twins:
            out.append((str(p.relative_to(root)), sorted(twins)))
    return out


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--check", action="store_true",
                    help="list undecided title twins and sound uses of retracted papers only; no network")
    ap.add_argument("--cache", default=str(le.DEFAULT_CACHE), help="where PubMed's answers are kept for the day")
    ap.add_argument("--no-cache", action="store_true")
    a = ap.parse_args(argv)
    if not a.check:
        cache = le.Cache(None if a.no_cache else Path(a.cache))
        updates, found = fetch_records(our_pmids(), le.PubMed(), cache)
        rows = merged_rows(pv.read(), updates)
        write(rows)
        print(f"{pv.VERSIONS_PATH.relative_to(ROOT)}: {len(rows)} rows ({len(updates)} preprints PubMed links to an article)")
        gone = merged_retracted(pv.read(pv.RETRACTED_PATH), found)
        write(gone, pv.RETRACTED_PATH, pv.RETRACTED_COLUMNS)
        print(f"{pv.RETRACTED_PATH.relative_to(ROOT)}: {len(gone)} retracted papers ({len(found)} found today)")
    twins = undecided_twins()
    for f, ts in twins:
        print(f"undecided title twins in {f}: {ts}")
    uses = retracted_uses(set(pv.retracted()))
    for line in uses:
        print(f"retracted, still sound: {line}")
    if uses:
        print("turn each down: add it to the folder's rejected file (or rerun `link_evidence.py review`, which drops "
              "retracted papers), then regenerate")  # fmt: skip
    return 1 if twins or uses else 0


if __name__ == "__main__":
    raise SystemExit(main())
