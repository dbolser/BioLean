"""Find preprints in our evidence and pin each to its published article (G3.22).

Collects every PMID that could count on a link (sound rows of every committed `marks.tsv`, and every
`pmid := N` in the Lean sources), asks PubMed (efetch XML, 200 at a time) which are preprints
(publication type Preprint) and which article each was updated in (`CommentsCorrections` of type
`UpdateIn`), and writes `data/evidence/paper_versions.tsv`: one `same` row per preprint with a
published version. Rows a person added (any reason not starting "PubMed:") are kept as they are.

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


def fetch_updates(pmids: set[str], pubmed: le.PubMed, batch: int = 200) -> dict[str, str]:
    ids = sorted(pmids, key=int)
    out: dict[str, str] = {}
    for i in range(0, len(ids), batch):
        body = pubmed.get(pubmed.url("efetch", db="pubmed", id=",".join(ids[i : i + batch]), retmode="xml"))
        if body:
            out |= preprint_updates(body)
        print(f"  {min(i + batch, len(ids))} of {len(ids)} PMIDs, {len(out)} preprints with a published version", file=sys.stderr)
    return out


def merged_rows(old: list[dict[str, str]], updates: dict[str, str]) -> list[dict[str, str]]:
    hand = [r for r in old if not r["reason"].startswith("PubMed:")]
    taken = {r["pmid"] for r in hand}
    auto = [{"pmid": p, "same_as": q, "verdict": "same", "reason": f"{AUTO} {q}"} for p, q in updates.items() if p not in taken]
    return sorted(hand + auto, key=lambda r: int(r["pmid"]))


def write(rows: list[dict[str, str]], path: Path = pv.VERSIONS_PATH) -> None:
    with path.open("w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=pv.COLUMNS, delimiter="\t", lineterminator="\n")
        w.writeheader()
        w.writerows(rows)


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
    ap.add_argument("--check", action="store_true", help="list undecided title twins only; no network")
    a = ap.parse_args(argv)
    if not a.check:
        updates = fetch_updates(our_pmids(), le.PubMed())
        rows = merged_rows(pv.read(), updates)
        write(rows)
        print(f"{pv.VERSIONS_PATH.relative_to(ROOT)}: {len(rows)} rows ({len(updates)} preprints PubMed links to an article)")
    twins = undecided_twins()
    for f, ts in twins:
        print(f"undecided title twins in {f}: {ts}")
    return 1 if twins else 0


if __name__ == "__main__":
    raise SystemExit(main())
