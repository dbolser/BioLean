"""Check that every disease marks folder is up to date with its recheck and its rejections (C25).

`link_evidence.py review` applies a recheck's marks and a reviewer's rejections to a folder's marks.tsv. A folder whose
recheck changed after its last `review` (colorectal joins, one merge behind `joins-opus`, found in the 2026-12-19
recheck sweep) still counts quotes the recheck turned down. This script applies each folder's recheck and rejections
in memory, as `review` would, and names every row that would change. Nothing is written.

Pairs, as the sweep used them (`changelog.d/2026-12-19-bug-recheck-study-type.md`): `<disease>/<folder>` with
`<folder>-opus` (joins, symptoms, steps, skeleton, hand-steps), `links` with `opus`; Alzheimer's joins and symptoms
with `-opus-combined` (any `<folder>-opus-combined` wins over `<folder>-opus`). A later task's recheck of new rows sits
in `<folder>-opus-<task>` (CAD joins have four); every one is checked too. Where two recheck the same quote, the newer
wins, by its marks.tsv's last commit (one not committed yet is newest): each quote takes its newest recheck's verdict,
applied once, so the check is the same however often `review` ran. Replaying them all in turn would not be: two that
disagree flip the row back and forth, nesting the reason. Before G3.21a-d-i-t-d-c-d-a-a-b only the first was checked. Rejections: `<folder>/rejected.tsv`,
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
from link_evidence import (apply_recheck, apply_rejections, lean_statements, load_links, load_recheck,  # noqa: E402
                           load_rejections, norm, read_tsv, reviewed_summary, summary_json)
from stamp_link_hash import links_file_for, links_files  # noqa: E402

EVIDENCE = Path("data/evidence")
FOLDERS = ("links", "joins", "symptoms", "steps", "skeleton", "hand-steps")


@dataclass
class Pair:
    out: Path  # the marks folder `review` writes
    rechecks: tuple[Path, ...]  # oldest first: a later one's verdict on a quote wins
    rejected: Path | None
    links: Path | None  # None: no single links file covers the folder's links

    def command(self, recheck: Path) -> str:
        rej = f" --rejected {self.rejected}" if self.rejected else ""
        return (f"uv run python scripts/evidence/link_evidence.py review --links {self.links} --out {self.out} "
                f"--recheck {recheck}{rej} --lean <the Lean file its 'Rendered by' line names>")  # fmt: skip


def recheck_of(out: Path) -> Path | None:
    names = ["opus"] if out.name == "links" else [f"{out.name}-opus-combined", f"{out.name}-opus"]
    return next((out.parent / n for n in names if (out.parent / n / "marks.tsv").exists()), None)


def committed_at(path: Path, root: Path = ROOT) -> float:
    """When `path` was last committed; infinity (newest) when it never was, or `root` is not a git checkout."""
    r = subprocess.run(["git", "log", "-1", "--format=%ct", "--", str(path)], cwd=root, capture_output=True, text=True)
    return float(r.stdout) if r.returncode == 0 and r.stdout.strip() else float("inf")


def rechecks_of(out: Path, root: Path = ROOT) -> list[Path]:
    """`recheck_of`, then each later task's `<folder>-opus-<task>` recheck, oldest commit first (relative to `root`)."""
    if (first := recheck_of(root / out)) is None:
        return []
    later = sorted(p for p in (root / out).parent.glob(f"{out.name}-opus-*")
                   if p != first and p.name != f"{out.name}-opus-combined" and (p / "marks.tsv").exists())  # fmt: skip
    if out.name == "links" or len(later) == 0:
        return [first.relative_to(root)]
    later.sort(key=lambda p: committed_at((p / "marks.tsv").relative_to(root), root))  # stable: ties by name
    return [first.relative_to(root)] + [p.relative_to(root) for p in later]


def rejected_of(out: Path) -> Path | None:
    side = "rejected.tsv" if out.name == "links" else f"{out.name}-rejected.tsv"
    return next((p for p in (out / "rejected.tsv", out.parent / side) if p.exists()), None)


def pairs(root: Path = ROOT, files: dict | None = None) -> list[Pair]:
    files = links_files() if files is None else files
    found = []
    for disease in sorted(p for p in (root / EVIDENCE).iterdir() if p.is_dir()):
        for name in FOLDERS:
            out = disease / name
            if not (out / "marks.tsv").exists() or not (rcs := rechecks_of(out.relative_to(root), root)):
                continue
            ids = {r["link"] for r in read_tsv(out / "marks.tsv")}
            f = links_file_for(out.relative_to(root) / "marks.tsv", ids, files)
            found.append(Pair(out.relative_to(root), tuple(rcs),
                              (rj := rejected_of(out)) and rj.relative_to(root), f))  # fmt: skip
    return found


def stale_rows(pair: Pair, root: Path = ROOT, files: dict | None = None) -> list[tuple[dict[str, str], dict[str, str]]]:
    """(row now, row after `review`) for every marks row the rechecks (each quote's newest) or rejections would change."""
    return [(a, b) for a, b, _ in _stale(pair, root, files)]


def _stale(pair: Pair, root: Path, files: dict | None) -> list[tuple[dict[str, str], dict[str, str], Path | None]]:
    files = links_files() if files is None else files
    rows = read_tsv(root / pair.out / "marks.tsv")
    links = list(files[pair.links].values())
    newest: dict[tuple[str, str, str], dict[str, str]] = {}
    source: dict[tuple[str, str, str], Path] = {}
    for rc in pair.rechecks:
        for k, v in load_recheck(root / rc, pair.out, links).items():
            newest[k], source[k] = v, rc
    new = apply_rejections(apply_recheck(copy.deepcopy(rows), newest),
                           load_rejections(root / pair.rejected if pair.rejected else None))  # fmt: skip
    return [(a, b, source.get((a["link"], a["pmid"], norm(a.get("quote", ""))))) for a, b in zip(rows, new) if a != b]


def stale_commands(pair: Pair, root: Path = ROOT, files: dict | None = None) -> list[str]:
    """The `review` runs, oldest recheck first, that bring the stale rows in: one per recheck that is the newest on a
    stale row; a row only a rejection changes needs a run with any recheck, so the newest."""
    used = {rc or pair.rechecks[-1] for _, _, rc in _stale(pair, root, files)}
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
        if diff := stale_rows(p, files=files):
            bad += 1
            cmds = "\n  ".join(stale_commands(p, files=files))
            print(f"{p.out}: {len(diff)} rows behind {', '.join(rc.name for rc in p.rechecks)}; run, in order\n  {cmds}")
            for a, b in diff[:5]:
                print(f"    {a['id'] or a['link']} ({a['pmid']}): {a['mark']}, sound {a['sound']}, study {a['study_type']} -> "
                      f"{b['mark']}, sound {b['sound']}, study {b['study_type']}")
    lean, unpaired = lean_provenance()
    drift = len(unpaired)
    for line in unpaired:
        print(line)
    for out in marks_folders(lean=lean):
        if stale := stale_renders(out, files=files, lean=lean):
            drift += 1
            cmd = render_command(out, files, lean)
            print(f"{out}: behind its marks: {', '.join(stale)}" + (f"; run\n  {cmd}" if cmd else ""))
    print(f"{bad} folders out of date" if bad else "every marks folder is up to date with its recheck")
    print(f"{drift} folders' Lean file or summary behind their marks" if drift
          else "every Lean file and summary matches its marks")
    return 1 if bad or drift else 0


if __name__ == "__main__":
    sys.exit(main())
