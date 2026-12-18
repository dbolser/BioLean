#!/usr/bin/env python3
"""Print BioLean's changelog or done-log, newest first, from their fragment files (C19).

Each finding or finished task is its own file, so concurrent pull requests never edit the same lines:

- `changelog.d/YYYY-MM-DD-<task>.md`: a finding, starting `## YYYY-MM-DD (<task>: <headline>)`.
- `done.d/YYYY-MM-DD-<task>.md`: the done-log line, starting `- YYYY-MM-DD pull request N (<task>, <model>): ...`.

    uv run scripts/dev/changelog.py              # the whole changelog
    uv run scripts/dev/changelog.py --done -d 7  # the done-log for the last 7 days
"""

from __future__ import annotations

import argparse
import datetime as dt
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
DIRS = {"changelog": ROOT / "changelog.d", "done": ROOT / "done.d"}
NAME = re.compile(r"(\d{4}-\d{2}-\d{2})-[A-Za-z0-9][A-Za-z0-9._-]*\.md")
FIRST = {"changelog": "## ", "done": "- "}  # what a fragment's first line starts with, before its date


def fragments(kind: str, days: int | None = None, today: dt.date | None = None) -> list[Path]:
    """The fragment files of one kind, newest date first (names sort by date, then task)."""
    files = sorted((p for p in DIRS[kind].glob("*.md") if NAME.fullmatch(p.name)), reverse=True)
    if days is not None:
        since = (today or dt.date.today()) - dt.timedelta(days=days - 1)
        files = [p for p in files if dt.date.fromisoformat(p.name[:10]) >= since]
    return files


def problems(kind: str) -> list[str]:
    """Fragments whose name or first line is off: a bad name, or a first line not `<prefix><same date>`."""
    out = []
    for p in sorted(DIRS[kind].iterdir()):
        if p.name == "README.md":
            continue
        m = NAME.fullmatch(p.name)
        if not m:
            out.append(f"{p.name}: name is not YYYY-MM-DD-<task>.md")
            continue
        first = p.read_text(encoding="utf-8").split("\n", 1)[0]
        if not first.startswith(FIRST[kind] + m.group(1)):
            out.append(f"{p.name}: first line should start '{FIRST[kind]}{m.group(1)}', is '{first[:40]}'")
    return out


def render(kind: str, days: int | None = None) -> str:
    sep = "\n\n" if kind == "changelog" else "\n"
    return sep.join(p.read_text(encoding="utf-8").strip("\n") for p in fragments(kind, days)) + "\n"


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--done", action="store_true", help="the done-log (done.d/) instead of the changelog")
    ap.add_argument("-d", "--days", type=int, help="only the last N days, today included")
    ap.add_argument("--check", action="store_true", help="list misnamed or misformatted fragments; exit 1 if any")
    args = ap.parse_args()
    kind = "done" if args.done else "changelog"
    if args.check:
        bad = problems("changelog") + problems("done")
        print("\n".join(bad) or "ok")
        raise SystemExit(1 if bad else 0)
    print(render(kind, args.days), end="")


if __name__ == "__main__":
    main()
