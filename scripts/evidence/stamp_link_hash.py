"""Give committed marks rows the `link_hash` of the link they were judged under (C21-e-fa-c), without changing a verdict.

`link_evidence.py` writes `link_hash` (a hash of the link as the checker was shown it: statement, context, meaning) on
every row it checks since C21-e-fa-c. Rows from before have none. This script finds, for each such row, which version
of its link the verdict answers: every version of the link in the links file's git history is a candidate, and the
model cache's "same" record (`CachedModel`, filed under what the call asks: the link's text, the PMID and the quote)
says what each model answered for that version. The newest version whose cached answer has the row's mark and study type
is the one the row was judged under. A row the checker never saw (quote not found, paper not found) answers no question
and takes today's hash, as does a row of a link that was never committed with other words (the cache may predate
C17 or a prompt change). A row whose line was last written (`git blame`) before the link took its current wording is
stale, and takes the wording of that commit. Any other row no cached answer matches stays blank, and is counted.

The marks folder's links file is the one whose ids cover the folder's links (`<disease>_links.json` for `links` and
`opus`, `_join_links.json` for `joins`, `_symptom_links.json` for `symptoms`, when more than one does). The column is
appended to each line, so no other byte moves.

    uv run python scripts/evidence/stamp_link_hash.py              # report only
    uv run python scripts/evidence/stamp_link_hash.py --write --skip data/evidence/gaucher_disease
"""

from __future__ import annotations

import argparse
import functools
import json
import subprocess
import sys
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "scripts/evidence"))
from link_evidence import (CACHE_VERSION, DEFAULT_CACHE, LINK_HASH_COLUMN, Cache, Link, _key, check_schema, judged,
                           judged_elsewhere, verdict_reason, link_hash, link_text, parse_links, read_tsv, systems)  # fmt: skip  # noqa: E402

MODELS = ("haiku", "opus", "sonnet")  # the checker aliases the runs used; a summary's checker_model adds its own
SUFFIX = {"links": "_links.json", "opus": "_links.json", "search": "_links.json", "joins": "_join_links.json", "symptoms": "_symptom_links.json"}


def git(*args: str) -> str:
    return subprocess.run(["git", *args], cwd=ROOT, check=True, capture_output=True, text=True).stdout


def links_files() -> dict[Path, dict[str, Link]]:
    out = {}
    for f in git("ls-files", "data/*links*.json").split():
        try:
            out[Path(f)] = {k.id: k for k in parse_links(json.loads((ROOT / f).read_text(encoding="utf-8")))}
        except (KeyError, TypeError, ValueError, AttributeError):
            continue  # not a links file
    return out


class History:
    """A links file's committed versions, newest first: (commit, {id: link})."""

    def __init__(self, path: Path):
        self.commits: list[tuple[str, dict[str, Link]]] = []
        lines = [x for x in git("log", "--format=%H", "--name-only", "--follow", "--", str(path)).split("\n") if x]
        for sha, name in zip(lines[::2], lines[1::2]):
            try:
                self.commits.append((sha, {k.id: k for k in parse_links(json.loads(git("show", f"{sha}:{name}")))}))
            except (subprocess.CalledProcessError, KeyError, TypeError, ValueError):
                continue

    def versions(self, link: Link) -> list[Link]:
        """`link` and every other wording of it the file has held, newest first."""
        out = [link]
        for _, links in self.commits:
            k = links.get(link.id)
            if k is not None and all(link_text(k) != link_text(v) for v in out):
                out.append(k)
        return out

    def since(self, link: Link) -> str | None:
        """The commit that gave the link its current wording, in place of another (None: it came new to the file with
        it, perhaps from another file, or never had another)."""
        first = None
        for sha, links in self.commits:
            if link.id not in links:
                return None
            if link_text(links[link.id]) != link_text(link):
                return first
            first = sha
        return None

    def at(self, sha: str, link_id: str) -> Link | None:
        """The link as the file held it at commit `sha`."""
        return next((links.get(link_id) for c, links in self.commits if before(c, sha) or c == sha), None)


@functools.cache
def before(a: str, b: str) -> bool:
    """Commit `a` is an ancestor of commit `b` (or is `b`)."""
    return subprocess.run(["git", "merge-base", "--is-ancestor", a, b], cwd=ROOT).returncode == 0


def blame(path: Path) -> list[str]:
    """The commit that last wrote each data line of a committed file."""
    return [x.split()[0].lstrip("^") for x in git("blame", "-s", "-l", "--", str(path)).splitlines()[1:]]


def links_file_for(marks: Path, ids: set[str], files: dict[Path, dict[str, Link]]) -> Path | None:
    """The one links file whose ids cover `ids`. A `search` folder takes only its disease's `<disease>_links.json`: its
    Lean render comes from that file, and another covering file (e.g. `g3.6/links.json`, no `lean` entries) would
    render an empty Lean file (PR 451 review)."""
    sub = marks.parent.name.removesuffix("-opus")
    if sub == "search":
        own = marks.parent.parent.with_name(marks.parent.parent.name + SUFFIX[sub])
        return own if own in files and ids <= files[own].keys() else None
    cands = [f for f, links in files.items() if ids <= links.keys()]
    if len(cands) > 1:
        named = [f for f in cands if f.name == marks.parent.parent.name + SUFFIX.get(sub, "")
                 or f.parent == marks.parent]  # fmt: skip
        cands = named if len(named) == 1 else cands
    return cands[0] if len(cands) == 1 else None


def answered(cache: Cache, link: Link, row: dict[str, str], models: tuple[str, ...]) -> bool:
    """Some model's cached answer to this version of the link, for this paper and quote, is the row's verdict: its mark,
    study type and reason (`verdict_reason`: not the overruled first checker's, which a recheck's reason quotes,
    C21-e-fa-i). The reason tells apart two models' answers, or one model's answers to two versions, that share a mark
    (C21-e-fa-a's discarded recheck is cached too)."""
    for quote in dict.fromkeys((row["quote"], " ".join(row["quote"].split()))):
        for m in models:
            hit = cache.get("same", _key([m, CACHE_VERSION, systems(link)[2], ["check", link_text(link), row["pmid"], quote],
                                          check_schema(link)]))  # fmt: skip
            o = hit and hit["output"]
            if o and o["mark"] == row["mark"] and o["study_type"] == row["study_type"] and " ".join(o["reason"].split()) == verdict_reason(row["reason"]):
                return True
    return False


def stamp(rows: list[dict[str, str]], now: dict[str, Link], past: History, written: list[str], cache: Cache,
          models: tuple[str, ...]) -> tuple[list[str], Counter[str]]:  # fmt: skip
    """Each row's hash ("" when unknown) and the count of fresh, stale, unknown and unchecked rows. `written`: the
    commit that last wrote each row's line. A row last written before its link took its current wording is stale even
    when the cache cannot say which wording it answers: it takes the wording of that commit. That is the newest wording
    the verdict can answer, not always the one it does (a line rewritten without a new verdict), but it is never today's,
    so the row is named stale either way; a blank would hide that (Sol S2 on PR 387, declined)."""
    hashes, n = [], Counter()
    for r, wrote in zip(rows, written, strict=True):
        link = now[r["link"]]
        if not judged(r):
            hashes.append(link_hash(link))
            n["unchecked"] += 1
            continue
        versions = past.versions(link)
        hit = next((v for v in versions if answered(cache, v, r, models)), None)
        if hit is None and len(versions) == 1:  # the link has never been committed with other words: judged under these
            hit, how = link, "fresh, one version"
        elif hit is None and (v := past.since(link)) and before(wrote, v) and wrote != v and past.at(wrote, link.id):
            hit = past.at(wrote, link.id)
            how = "fresh" if link_text(hit) == link_text(link) else "stale, by date"
            hit = link if how == "fresh" else hit
        else:
            how = "unknown" if hit is None else "fresh" if hit is link else "stale"
        hashes.append(link_hash(hit) if hit else "")
        n[how] += 1
    return hashes, n


def appendable(path: Path, n_rows: int) -> bool:
    """Each row is one line with the header's number of fields, so a column can be appended to the lines."""
    lines = path.read_text(encoding="utf-8").split("\n")
    return lines[-1] == "" and len(lines) - 2 == n_rows and len({x.count("\t") for x in lines[:-1]}) == 1


def append_column(path: Path, hashes: list[str]) -> None:
    lines = path.read_text(encoding="utf-8").split("\n")
    assert appendable(path, len(hashes)), f"{path}: a field spans lines, or a row has more fields than the header"
    head = [lines[0] + "\t" + LINK_HASH_COLUMN]
    path.write_text("\n".join(head + [x + "\t" + h for x, h in zip(lines[1:-1], hashes)]) + "\n", encoding="utf-8")


def main(argv: list[str] | None = None) -> None:
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("--write", action="store_true", help="append the column (default: report only)")
    ap.add_argument("--skip", action="append", default=[], help="a folder whose marks are reported but not written")
    ap.add_argument("--only", action="append", default=[], help="only marks under this folder")
    ap.add_argument("--cache", default=str(DEFAULT_CACHE))
    a = ap.parse_args(argv)
    cache, files = Cache(Path(a.cache)), links_files()
    pasts: dict[Path, History] = {}
    total: Counter[str] = Counter()
    for m in map(Path, git("ls-files", "*marks.tsv").split()):
        if a.only and not any(m.is_relative_to(o) for o in a.only):
            continue
        rows = read_tsv(ROOT / m)
        if not rows or "quote" not in rows[0] or "link" not in rows[0]:
            continue
        if LINK_HASH_COLUMN in rows[0]:
            bad = []
            if (f := links_file_for(m, {r["link"] for r in rows}, files)) is not None:
                bad = [r for r in rows if judged_elsewhere(r, files[f][r["link"]])]
            print(f"{m}: stamped already; {len(bad)} rows judged under another link")
            total["stale"] += len(bad)
            continue
        f = links_file_for(m, {r["link"] for r in rows}, files)
        if f is None:
            print(f"{m}: no single links file covers its links; left alone")
            total["no links file"] += len(rows)
            continue
        if f not in pasts:
            pasts[f] = History(f)
        past = pasts[f]
        s = ROOT / m.parent / "summary.json"
        extra = (json.loads(s.read_text(encoding="utf-8")).get("checker_model", ""),) if s.exists() else ()
        hashes, n = stamp(rows, files[f], past, blame(m), cache, tuple(dict.fromkeys(MODELS + extra)))
        total.update(n)
        skipped = any(m.is_relative_to(x) for x in a.skip)
        stale = [f"{r['id'] or r['link']} ({r['pmid']})" for r, h in zip(rows, hashes) if h and h != link_hash(files[f][r["link"]])]
        print(f"{m} ({f.name}): " + ", ".join(f"{k} {v}" for k, v in sorted(n.items()))
              + (f"; stale: {'; '.join(stale)}" if stale else "") + ("; skipped" if skipped else ""))
        if a.write and not skipped:
            if appendable(ROOT / m, len(rows)):
                append_column(ROOT / m, hashes)
            else:
                print(f"{m}: some row is not one line with the header's fields; left alone")
    print("total: " + ", ".join(f"{k} {v}" for k, v in sorted(total.items())))


if __name__ == "__main__":
    main()
