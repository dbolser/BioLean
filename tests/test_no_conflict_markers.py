"""No tracked text file may contain a merge-conflict marker line (TODO bug, PRs 404 and 408).

An agent's merge of main twice left conflict markers in TSV and Markdown files on main. A marker is a whole line that
starts with seven `<`, `|` (diff3 base) or `>` followed by a space, or is exactly seven `=`. On 2026-12-19 no tracked
file has such a line, so nothing is excluded; binary files (a NUL byte in the first 8 KB) are skipped.
"""

import re
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
# Built from pieces so this file does not itself contain a marker line.
MARKER = re.compile(rb"^(?:(?:" + b"<" * 7 + rb"|" + rb"\|" * 7 + rb"|" + b">" * 7 + rb") |" + b"=" * 7 + rb"\r?$)")


def tracked_files() -> list[Path]:
    out = subprocess.run(["git", "ls-files", "-z"], cwd=ROOT, capture_output=True, check=True).stdout
    return [ROOT / n.decode() for n in out.split(b"\0") if n]


def marker_lines(data: bytes) -> list[int]:
    """1-based numbers of marker lines in `data`; none for binary data."""
    if b"\0" in data[:8192]:
        return []
    return [i for i, line in enumerate(data.split(b"\n"), 1) if MARKER.match(line)]


def test_marker_lines_found() -> None:
    lt, eq, gt = "<" * 7, "=" * 7, ">" * 7
    data = f"a\n{lt} HEAD\nb\n{eq}\nc\n{gt} main\n{eq} not a marker\n".encode()
    assert marker_lines(data) == [2, 4, 6]
    assert marker_lines(b"x\0\n" + eq.encode() + b"\n") == []


def test_no_conflict_markers_in_tracked_files() -> None:
    bad = []
    for path in tracked_files():
        if path.is_file():  # a deleted-but-tracked file has nothing to read
            bad += [f"{path.relative_to(ROOT)}:{n}" for n in marker_lines(path.read_bytes())]
    assert not bad, "conflict markers left by a merge:\n" + "\n".join(bad)
