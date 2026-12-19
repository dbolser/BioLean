"""Check that every disease marks folder is up to date with its recheck and its rejections (C25).

`link_evidence.py review` applies a recheck's marks and a reviewer's rejections to a folder's marks.tsv. A folder whose
recheck changed after its last `review` (colorectal joins, one merge behind `joins-opus`, found in the 2026-12-19
recheck sweep) still counts quotes the recheck turned down. This script applies each folder's recheck and rejections
in memory, as `review` would, and names every row that would change. Nothing is written.

Pairs, as the sweep used them (`changelog.d/2026-12-19-bug-recheck-study-type.md`): `<disease>/<folder>` with
`<folder>-opus` (joins, symptoms, steps, skeleton, hand-steps), `links` with `opus`; Alzheimer's joins and symptoms
with `-opus-combined` (any `<folder>-opus-combined` wins over `<folder>-opus`). Rejections: `<folder>/rejected.tsv`,
else `<disease>/rejected.tsv` for `links` and `<disease>/<folder>-rejected.tsv` for the rest. The links file is the
one whose ids cover the folder's links (`stamp_link_hash.links_file_for`). A folder with no recheck is skipped; the
two-vote folders (`TWO_VOTE`) are never merged with their recheck, so they are not checked.

    uv run python scripts/evidence/check_marks_current.py   # exit 1 and the `review` to run when a folder is stale
"""

from __future__ import annotations

import copy
import sys
from dataclasses import dataclass
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "scripts/evidence"))
from link_evidence import apply_recheck, apply_rejections, load_recheck, load_rejections, read_tsv  # noqa: E402
from stamp_link_hash import links_file_for, links_files  # noqa: E402

EVIDENCE = Path("data/evidence")
FOLDERS = ("links", "joins", "symptoms", "steps", "skeleton", "hand-steps")


@dataclass
class Pair:
    out: Path  # the marks folder `review` writes
    recheck: Path
    rejected: Path | None
    links: Path | None  # None: no single links file covers the folder's links

    def command(self) -> str:
        rej = f" --rejected {self.rejected}" if self.rejected else ""
        return (f"uv run python scripts/evidence/link_evidence.py review --links {self.links} --out {self.out} "
                f"--recheck {self.recheck}{rej} --lean <the Lean file its 'Rendered by' line names>")  # fmt: skip


def recheck_of(out: Path) -> Path | None:
    names = ["opus"] if out.name == "links" else [f"{out.name}-opus-combined", f"{out.name}-opus"]
    return next((out.parent / n for n in names if (out.parent / n / "marks.tsv").exists()), None)


def rejected_of(out: Path) -> Path | None:
    side = "rejected.tsv" if out.name == "links" else f"{out.name}-rejected.tsv"
    return next((p for p in (out / "rejected.tsv", out.parent / side) if p.exists()), None)


def pairs(root: Path = ROOT, files: dict | None = None) -> list[Pair]:
    files = links_files() if files is None else files
    found = []
    for disease in sorted(p for p in (root / EVIDENCE).iterdir() if p.is_dir()):
        for name in FOLDERS:
            out = disease / name
            if not (out / "marks.tsv").exists() or (rc := recheck_of(out)) is None:
                continue
            ids = {r["link"] for r in read_tsv(out / "marks.tsv")}
            f = links_file_for(out.relative_to(root) / "marks.tsv", ids, files)
            found.append(Pair(out.relative_to(root), rc.relative_to(root),
                              (rj := rejected_of(out)) and rj.relative_to(root), f))  # fmt: skip
    return found


def stale_rows(pair: Pair, root: Path = ROOT, files: dict | None = None) -> list[tuple[dict[str, str], dict[str, str]]]:
    """(row now, row after `review`) for every marks row the recheck or rejections would change."""
    files = links_files() if files is None else files
    rows = read_tsv(root / pair.out / "marks.tsv")
    links = list(files[pair.links].values())
    new = apply_rejections(apply_recheck(copy.deepcopy(rows), load_recheck(root / pair.recheck, pair.out, links)),
                           load_rejections(root / pair.rejected if pair.rejected else None))  # fmt: skip
    return [(a, b) for a, b in zip(rows, new) if a != b]


def main() -> int:
    files = links_files()
    bad = 0
    for p in pairs(files=files):
        if p.links is None:
            print(f"{p.out}: no single links file covers its links")
            bad += 1
            continue
        if diff := stale_rows(p, files=files):
            bad += 1
            print(f"{p.out}: {len(diff)} rows behind {p.recheck.name}; run\n  {p.command()}")
            for a, b in diff[:5]:
                print(f"    {a['id'] or a['link']} ({a['pmid']}): {a['mark']}, sound {a['sound']} -> {b['mark']}, sound {b['sound']}")
    print(f"{bad} folders out of date" if bad else "every marks folder is up to date with its recheck")
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
