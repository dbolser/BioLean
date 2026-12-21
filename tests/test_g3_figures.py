"""docs/g3-figures.md must be what g3.py writes from the repo as it stands (C27).

The per-disease G3 figures used to live in one very long TODO.md line that every G3 pull request edited, so
parallel agents conflicted on it. The file is generated; if this fails, run
`uv run python scripts/coverage/g3.py --write-figures` and commit the result. Offline: it reads Lean sources and
data files only.
"""

from scripts.coverage.g3 import FIGURES_PATH, REPO_ROOT, compute_g3_report, format_figures


def test_figures_file_is_current() -> None:
    expected = format_figures(compute_g3_report(repo_root=REPO_ROOT))
    assert FIGURES_PATH.read_text(encoding="utf-8") == expected, (
        "docs/g3-figures.md is stale: run `uv run python scripts/coverage/g3.py --write-figures`"
    )
