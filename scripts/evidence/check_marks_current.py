"""Check that every disease marks folder is up to date with its recheck and its rejections (C25).

`link_evidence.py review` applies a recheck's marks and a reviewer's rejections to a folder's marks.tsv. A folder whose
recheck changed after its last `review` (colorectal joins, one merge behind `joins-opus`, found in the 2026-12-19
recheck sweep) still counts quotes the recheck turned down. This script applies each folder's recheck and rejections
in memory, as `review` would, and names every row that would change. Nothing is written.

Pairs, as the sweep used them (`changelog.d/2026-12-19-bug-recheck-study-type.md`): `<disease>/<folder>` with
`<folder>-opus` (joins, symptoms, steps, skeleton, hand-steps), `links` with `opus`; Alzheimer's joins and symptoms
with `-opus-combined` (any `<folder>-opus-combined` wins over `<folder>-opus`). A later task's recheck of new rows sits
in `<folder>-opus-<task>` (CAD joins have four); every one is checked too (before G3.21a-d-i-t-d-c-d-a-a-b only the
first was). A row is current when one recheck of its quote, applied by `review`, would leave it as it is: two that
agree on the verdict may differ in reason, and the row keeps whichever `review` ran last. Two that disagree on the verdict
(`VERDICT`) of a row no reviewer rejected are named instead: which to trust is a reading, and no order of `review` runs
settles it (replaying both flips the row and nests its reason each time). Rejections: `<folder>/rejected.tsv`,
else `<disease>/rejected.tsv` for `links` and `<disease>/<folder>-rejected.tsv` for the rest. The links file is the
one whose ids cover the folder's links (`stamp_link_hash.links_file_for`). A folder with no recheck is skipped; the
two-vote folders (`TWO_VOTE`) are never merged with their recheck, so they are not checked.

It also renders, from each disease marks folder's committed marks.tsv, what `review` would write beside it (C25-a): the
Lean statements (in the file whose `Rendered by ... from` line names that marks.tsv) and summary.json's per-link counts
and totals. A marks file edited, or reviewed without `--lean`, leaves these behind. A folder no Lean file names (MS joins and
T1D joins) has its summary checked only; one with no summary.json has its Lean file checked only.

    uv run python scripts/evidence/check_marks_current.py   # exit 1 and the `review` to run when a folder is stale
"""

from __future__ import annotations

import copy
import json
import re
import subprocess
import sys
from dataclasses import dataclass
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "scripts/evidence"))
from link_evidence import (VERDICT, apply_recheck, apply_rejections, lean_statements, load_links,  # noqa: E402
                           load_recheck, load_rejections, norm, read_tsv, reviewed_summary, summary_json)
from stamp_link_hash import links_file_for, links_files  # noqa: E402

EVIDENCE = Path("data/evidence")
FOLDERS = ("links", "joins", "symptoms", "steps", "skeleton", "hand-steps")


@dataclass
class Pair:
    out: Path  # the marks folder `review` writes
    rechecks: tuple[Path, ...]
    rejected: Path | None
    links: Path | None  # None: no single links file covers the folder's links

    def command(self, recheck: Path) -> str:
        rej = f" --rejected {self.rejected}" if self.rejected else ""
        return (f"uv run python scripts/evidence/link_evidence.py review --links {self.links} --out {self.out} "
                f"--recheck {recheck}{rej} --lean <the Lean file its 'Rendered by' line names>")  # fmt: skip


def recheck_of(out: Path) -> Path | None:
    names = ["opus"] if out.name == "links" else [f"{out.name}-opus-combined", f"{out.name}-opus"]
    return next((out.parent / n for n in names if (out.parent / n / "marks.tsv").exists()), None)


def rechecks_of(out: Path) -> list[Path]:
    """`recheck_of`, then each later task's `<folder>-opus-<task>` recheck, by name (`links` has none so far)."""
    first = recheck_of(out)
    later = [] if out.name == "links" else sorted(
        p for p in out.parent.glob(f"{out.name}-opus-*")
        if p != first and (p / "marks.tsv").exists())  # fmt: skip
    return ([first] if first else []) + later


def rejected_of(out: Path) -> Path | None:
    side = "rejected.tsv" if out.name == "links" else f"{out.name}-rejected.tsv"
    return next((p for p in (out / "rejected.tsv", out.parent / side) if p.exists()), None)


def pairs(root: Path = ROOT, files: dict | None = None) -> list[Pair]:
    files = links_files() if files is None else files
    found = []
    for disease in sorted(p for p in (root / EVIDENCE).iterdir() if p.is_dir()):
        for name in FOLDERS:
            out = disease / name
            if not (out / "marks.tsv").exists() or not (rcs := rechecks_of(out)):
                continue
            ids = {r["link"] for r in read_tsv(out / "marks.tsv")}
            f = links_file_for(out.relative_to(root) / "marks.tsv", ids, files)
            found.append(Pair(out.relative_to(root), tuple(rc.relative_to(root) for rc in rcs),
                              (rj := rejected_of(out)) and rj.relative_to(root), f))  # fmt: skip
    return found


@dataclass
class Drift:
    stale: list[tuple[dict[str, str], dict[str, str], Path | None]]  # (row now, row after `review`, the recheck to run)
    conflicts: list[tuple[dict[str, str], list[Path]]]  # (row, the rechecks that disagree on its verdict)


def drift(pair: Pair, root: Path = ROOT, files: dict | None = None) -> Drift:
    """The rows `review` with one of the folder's rechecks (or its rejections alone) would change, and the rows whose
    rechecks disagree."""
    files = links_files() if files is None else files
    links = list(files[pair.links].values())
    rejected = load_rejections(root / pair.rejected if pair.rejected else None)
    loaded = [(rc, load_recheck(root / rc, pair.out, links)) for rc in pair.rechecks]
    out = Drift([], [])
    for row in read_tsv(root / pair.out / "marks.tsv"):
        key = (row["link"], row["pmid"], norm(row.get("quote", "")))
        covering = [(rc, m[key]) for rc, m in loaded if key in m]
        settled = row["reason"].startswith("rejected in review") or key in rejected or key[:2] in rejected
        if len({tuple(s.get(k, "") for k in VERDICT) for _, s in covering}) > 1 and not settled:
            out.conflicts.append((row, [rc for rc, _ in covering]))
            continue
        after = [(rc, apply_rejections(apply_recheck([copy.deepcopy(row)], {key: s}), rejected)[0]) for rc, s in covering]
        after = after or [(None, apply_rejections([copy.deepcopy(row)], rejected)[0])]
        if all(a != row for _, a in after):
            out.stale.append((row, after[0][1], after[0][0]))
    return out


def stale_rows(pair: Pair, root: Path = ROOT, files: dict | None = None) -> list[tuple[dict[str, str], dict[str, str]]]:
    """(row now, row after `review`) for every marks row a recheck or the rejections would change."""
    return [(a, b) for a, b, _ in drift(pair, root, files).stale]


def stale_commands(pair: Pair, d: Drift) -> list[str]:
    """One `review` per recheck a stale row needs (any recheck, so the first, for a row only a rejection changes). None
    while rechecks disagree on a row: a `review` with either would write its verdict there, settling the reading unseen."""
    if d.conflicts or not d.stale:
        return []
    used = {rc for _, _, rc in d.stale if rc} or {pair.rechecks[0]}  # each `review` applies the rejections too
    return [pair.command(rc) for rc in pair.rechecks if rc in used]


RENDERED = re.compile(r"Rendered by `scripts/evidence/link_evidence\.py` from `([^`]+)`")
# Any line that looks like that one, however spaced or quoted: one RENDERED does not match is a provenance line gone bad,
# and would otherwise drop its Lean file from the check unseen.
RENDERED_LOOSE = re.compile(r"Rendered\s+by\W*scripts/evidence/link_evidence\.py")


def lean_provenance(root: Path = ROOT) -> tuple[dict[Path, Path], list[str]]:
    """({marks.tsv: the committed Lean file `link_evidence.py` rendered from it}, relative to `root`; a line for each Lean
    file the check cannot pair with its marks: its `Rendered by` line does not parse, or names a marks.tsv another file
    names too)."""
    out = subprocess.run(["git", "ls-files", "-z", "*.lean"], cwd=root, check=True, capture_output=True, text=True).stdout
    found: dict[Path, Path] = {}
    bad = []
    for f in filter(None, out.split("\0")):
        text = (root / f).read_text(encoding="utf-8")
        if m := RENDERED.search(text):
            if (first := found.setdefault(Path(m[1]), Path(f))) != Path(f):
                bad.append(f"{f}: names {m[1]}, as {first} does; one marks.tsv renders one Lean file")
        elif RENDERED_LOOSE.search(text):
            bad.append(f"{f}: its `Rendered by` line does not parse, so it is not checked; restore "
                       "`Rendered by `scripts/evidence/link_evidence.py` from `<marks.tsv>``")  # fmt: skip
    return found, bad


def rendered_lean(root: Path = ROOT) -> dict[Path, Path]:
    """{marks.tsv: the committed Lean file `link_evidence.py` rendered from it}, both relative to `root`."""
    return lean_provenance(root)[0]


def marks_folders(root: Path = ROOT, lean: dict[Path, Path] | None = None) -> list[Path]:
    """Every disease marks folder `review` writes, and every marks folder a Lean file names, relative to `root`."""
    lean = rendered_lean(root) if lean is None else lean
    found = [p.parent.relative_to(root) for name in FOLDERS for p in (root / EVIDENCE).glob(f"*/{name}/marks.tsv")]
    found += [m.parent for m in lean if m.parent not in found]
    return sorted(found)


def stale_renders(out: Path, root: Path = ROOT, files: dict | None = None,
                  lean: dict[Path, Path] | None = None) -> list[str]:  # fmt: skip
    """The files beside a marks folder (its Lean file, its summary.json) that rendering its committed marks would change."""
    files = links_files() if files is None else files
    lean = rendered_lean(root) if lean is None else lean
    rows = read_tsv(root / out / "marks.tsv")
    if (f := links_file_for(out / "marks.tsv", {r["link"] for r in rows}, files)) is None:
        return ["no single links file covers its links"]
    links, lean_cfg = load_links(root / f)
    bad = []
    lf = lean.get(out / "marks.tsv")
    # bytes, not text: read_text would read a CRLF file as the LF one `review` writes
    if lf and lean_statements(links, rows, lean_cfg, str(out / "marks.tsv")).encode() != (root / lf).read_bytes():
        bad.append(f"{lf} (from {f})")
    sp = root / out / "summary.json"
    if sp.exists() and summary_json(reviewed_summary(json.loads(raw := sp.read_bytes()), links, rows)).encode() != raw:
        bad.append(str(out / "summary.json"))
    return bad


def render_command(out: Path, files: dict, lean: dict[Path, Path], root: Path = ROOT) -> str | None:
    """The `review` that renders the folder again, or None when no single links file covers its links or the folder has
    no summary.json (`review` reads it first)."""
    ids = {r["link"] for r in read_tsv(root / out / "marks.tsv")}
    if (f := links_file_for(out / "marks.tsv", ids, files)) is None or not (root / out / "summary.json").exists():
        return None
    lf = lean.get(out / "marks.tsv")
    return f"uv run python scripts/evidence/link_evidence.py review --links {f} --out {out}" + (f" --lean {lf}" if lf else "")


def main() -> int:
    files = links_files()
    bad = 0
    for p in pairs(files=files):
        if p.links is None:
            print(f"{p.out}: no single links file covers its links")
            bad += 1
            continue
        d = drift(p, files=files)
        bad += bool(d.conflicts or d.stale)
        if d.conflicts:
            print(f"{p.out}: {len(d.conflicts)} rows whose rechecks disagree on the verdict; decide which to trust, and "
                  "correct or reject the other")  # fmt: skip
            for r, rcs in d.conflicts[:5]:
                print(f"    {r['id'] or r['link']} ({r['pmid']}): {', '.join(rc.name for rc in rcs)}")
        if d.stale:
            behind = ", ".join(sorted({rc.name if rc else "its rejections" for _, _, rc in d.stale}))
            todo = "settle the disagreements first" if d.conflicts else "run\n  " + "\n  ".join(stale_commands(p, d))
            print(f"{p.out}: {len(d.stale)} rows behind {behind}; {todo}")
            for a, b, _ in d.stale[:5]:
                print(f"    {a['id'] or a['link']} ({a['pmid']}): {a['mark']}, sound {a['sound']}, study {a['study_type']} -> "
                      f"{b['mark']}, sound {b['sound']}, study {b['study_type']}")
    lean, unpaired = lean_provenance()
    renders = len(unpaired)
    for line in unpaired:
        print(line)
    for out in marks_folders(lean=lean):
        if stale := stale_renders(out, files=files, lean=lean):
            renders += 1
            cmd = render_command(out, files, lean)
            print(f"{out}: behind its marks: {', '.join(stale)}" + (f"; run\n  {cmd}" if cmd else ""))
    print(f"{bad} folders out of date" if bad else "every marks folder is up to date with its recheck")
    print(f"{renders} folders' Lean file or summary behind their marks" if renders
          else "every Lean file and summary matches its marks")
    return 1 if bad or renders else 0


if __name__ == "__main__":
    sys.exit(main())
