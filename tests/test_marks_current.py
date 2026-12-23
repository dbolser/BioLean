"""C25: every committed disease marks folder is up to date with its recheck and rejections, and the check sees a
folder that is not."""

from __future__ import annotations

import json
import pathlib
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts/evidence"))
import check_marks_current as cmc  # noqa: E402
import link_evidence as le  # noqa: E402


def test_every_marks_folder_is_up_to_date_with_its_recheck() -> None:
    files = cmc.links_files()
    ps = cmc.pairs(files=files)
    assert len(ps) >= 60  # the 2026-12-19 sweep's 60 disease folders
    assert not [p.out for p in ps if p.links is None], "no single links file covers these folders' links"
    drift = {p.out: (p, d) for p in ps if (d := cmc.drift(p, files=files)).stale or d.conflicts}
    conflicts = {str(o): [r["id"] for r, _ in d.conflicts] for o, (_, d) in drift.items() if d.conflicts}
    assert not conflicts, f"rows whose rechecks disagree on the verdict: {conflicts}"
    assert not drift, "marks behind their recheck; run:\n" + "\n".join(c for p, d in drift.values()
                                                                        for c in cmc.stale_commands(p, d))  # fmt: skip


def test_alzheimers_takes_the_combined_recheck() -> None:
    by_out = {p.out: p for p in cmc.pairs()}
    a = pathlib.Path("data/evidence/alzheimers")
    assert by_out[a / "joins"].rechecks[0] == a / "joins-opus-combined"
    assert a / "joins-opus" not in by_out[a / "joins"].rechecks  # the combined recheck replaces it
    assert by_out[a / "links"].rechecks == (a / "opus",)
    assert by_out[a / "links"].rejected == a / "rejected.tsv"
    assert by_out[a / "symptoms"].rejected == a / "symptoms-rejected.tsv"


def _row(link: le.Link, mark: str, sound: str, reason: str) -> dict[str, str]:
    r = dict.fromkeys(le.MARK_COLUMNS, "")
    r.update(id=f"{link.id}-01", link=link.id, pmid="111", quote="A raises B.", mark=mark, sound=sound,
             study_type="human", reason=reason, checker_model="haiku", found_in="abstract")  # fmt: skip
    return r


def test_a_folder_behind_its_recheck_is_named(tmp_path: pathlib.Path) -> None:
    link = le.Link(id="X1", agent="A", effect="raises", target="B", context="d")
    d = tmp_path / cmc.EVIDENCE / "d"
    le.write_marks(d / "joins" / "marks.tsv", [_row(link, "supports", "yes", "says so")])
    le.write_marks(d / "joins-opus" / "marks.tsv", [dict(_row(link, "irrelevant", "no", "never names A"),
                                                         checker_model="opus")])  # fmt: skip
    files = {pathlib.Path("data/evidence/d_join_links.json"): {"X1": link}}
    [p] = cmc.pairs(tmp_path, files)
    assert (p.rechecks, p.rejected) == ((pathlib.Path("data/evidence/d/joins-opus"),), None)
    [(before, after)] = cmc.stale_rows(p, tmp_path, files)
    assert (before["sound"], after["sound"]) == ("yes", "no")
    # once `review` has written the recheck in, the folder is current
    le.write_marks(d / "joins" / "marks.tsv", [after])
    assert cmc.stale_rows(p, tmp_path, files) == []



def test_a_task_suffixed_recheck_is_checked_and_disagreeing_rechecks_are_named(tmp_path: pathlib.Path) -> None:
    """G3.21a-d-i-t-d-c-d-a-a-b: a later task's recheck sits in `joins-opus-<task>`; before, only `joins-opus` was read, so
    CAD joins sat 10 study types behind `joins-opus-g3.21a-d-i-t-d-a-c` unseen."""
    link = le.Link(id="X1", agent="A", effect="raises", target="B", context="d")
    d = tmp_path / cmc.EVIDENCE / "d"
    e = pathlib.Path("data/evidence/d")
    files = {pathlib.Path("data/evidence/d_join_links.json"): {"X1": link}}
    le.write_marks(d / "joins" / "marks.tsv", [_row(link, "supports", "yes", "says so")])
    le.write_marks(d / "joins-opus-g9" / "marks.tsv", [dict(_row(link, "supports", "yes", "mouse"), study_type="animal",
                                                            checker_model="opus")])  # fmt: skip
    [p] = cmc.pairs(tmp_path, files)
    assert p.rechecks == (e / "joins-opus-g9",)  # a task recheck with no `joins-opus` beside it
    le.write_marks(d / "joins-opus" / "marks.tsv", [])
    [p] = cmc.pairs(tmp_path, files)
    assert p.rechecks == (e / "joins-opus", e / "joins-opus-g9")
    [(before, after)] = cmc.stale_rows(p, tmp_path, files)
    assert (before["study_type"], after["study_type"]) == ("human", "animal")
    [cmd] = cmc.stale_commands(p, cmc.drift(p, tmp_path, files))  # joins-opus has nothing to bring in
    assert f"--recheck {e / 'joins-opus-g9'} " in cmd
    le.write_marks(d / "joins" / "marks.tsv", [after])
    assert cmc.drift(p, tmp_path, files) == cmc.Drift([], [])
    # a second recheck that agrees on the verdict, in other words: the row keeps the reason of the one `review` ran
    le.write_marks(d / "joins-opus-g10" / "marks.tsv", [dict(_row(link, "supports", "yes", "a mouse knockout"),
                                                             study_type="animal", checker_model="opus")])  # fmt: skip
    [p] = cmc.pairs(tmp_path, files)
    assert cmc.drift(p, tmp_path, files) == cmc.Drift([], [])
    # one that disagrees is named, not settled by an order of `review` runs
    le.write_marks(d / "joins-opus-g10" / "marks.tsv", [dict(_row(link, "supports", "yes", "human"), checker_model="opus")])
    got = cmc.drift(p, tmp_path, files)
    assert (got.stale, [rcs for _, rcs in got.conflicts]) == ([], [[e / "joins-opus-g10", e / "joins-opus-g9"]])
    # no `review` is offered while a reading is open, even for another stale row: it would write either verdict there
    assert cmc.stale_commands(p, cmc.Drift([(after, after, e / "joins-opus-g10")], got.conflicts)) == []
    # unless a reviewer rejected the row, which neither recheck then changes
    le.write_marks(d / "joins" / "marks.tsv", [dict(after, sound="no", reason="rejected in review (x): off-tissue.")])
    assert cmc.drift(p, tmp_path, files) == cmc.Drift([], [])
    # or listed it in rejected.tsv, before `review` has written that in
    le.write_marks(d / "joins" / "marks.tsv", [after])
    (d / "joins" / "rejected.tsv").write_text("link\tpmid\treason\tby\nX1\t111\toff-tissue\tx\n")
    [p] = cmc.pairs(tmp_path, files)
    assert cmc.drift(p, tmp_path, files).conflicts == []


def test_every_lean_file_and_summary_matches_its_marks() -> None:
    """C25-a: rendering each folder's committed marks, as `review` would, changes no Lean file and no summary.json."""
    files, lean = cmc.links_files(), cmc.rendered_lean()
    folders = cmc.marks_folders(lean=lean)
    assert len(lean) >= 62 and len(folders) >= 63
    a = pathlib.Path("data/evidence")
    assert a / "multiple_sclerosis/joins-opus" in folders  # MS joins render from their recheck folder
    assert a / "parkinsons/search" in folders  # C25-b: rendered again from parkinsons_links.json
    stale = {str(o): s for o in folders if (s := cmc.stale_renders(o, files=files, lean=lean))}
    assert not stale, f"Lean files or summaries behind their marks: {stale}"


def test_a_lean_file_or_summary_behind_its_marks_is_named(tmp_path: pathlib.Path) -> None:
    data = {"context": "d", "lean": {"imports": ["BioLean"]},
            "links": [{"id": "X1", "agent": "A", "effect": "raises", "target": "B",
                       "lean": {"name": "a_b", "claim": "True"}}]}  # fmt: skip
    rel_links = pathlib.Path("data/evidence/d_join_links.json")
    (tmp_path / rel_links).parent.mkdir(parents=True)
    (tmp_path / rel_links).write_text(json.dumps(data))
    [link] = le.parse_links(data)
    files = {rel_links: {"X1": link}}
    out = cmc.EVIDENCE / "d" / "joins"
    rows = [_row(link, "supports", "yes", "says so")]
    le.write_marks(tmp_path / out / "marks.tsv", rows)
    summary = {"cost_searcher_usd": 0.0, "cost_checker_usd": 0.0, "links": [le.link_summary(link, rows, le.Costs(), 3)]}
    (tmp_path / out / "summary.json").write_text(le.summary_json(le.reviewed_summary(summary, [link], rows)))
    lean_file = pathlib.Path("BioLean/D.lean")
    (tmp_path / lean_file).parent.mkdir()
    (tmp_path / lean_file).write_text(le.lean_statements([link], rows, data["lean"], str(out / "marks.tsv")))
    lean = {out / "marks.tsv": lean_file}
    assert cmc.stale_renders(out, tmp_path, files, lean) == []
    # the quote turned down by hand, without `review`: both the Lean file and the summary are behind
    le.write_marks(tmp_path / out / "marks.tsv", [dict(rows[0], sound="no")])
    assert cmc.stale_renders(out, tmp_path, files, lean) == [f"{lean_file} (from {rel_links})", str(out / "summary.json")]
    # with no Lean file naming the folder (MS joins), the summary alone is checked
    assert cmc.stale_renders(out, tmp_path, files, {}) == [str(out / "summary.json")]
    # CRLF is not the LF `review` writes, though read_text would read the two alike
    le.write_marks(tmp_path / out / "marks.tsv", rows)
    crlf = (tmp_path / lean_file).read_bytes().replace(b"\n", b"\r\n")
    (tmp_path / lean_file).write_bytes(crlf)
    assert cmc.stale_renders(out, tmp_path, files, lean) == [f"{lean_file} (from {rel_links})"]
    # no single links file covers the folder: named, and no `review --links None` offered
    assert cmc.stale_renders(out, tmp_path, {}, lean) == ["no single links file covers its links"]
    assert cmc.render_command(out, {}, lean, tmp_path) is None
    assert cmc.render_command(out, files, lean, tmp_path).startswith(
        f"uv run python scripts/evidence/link_evidence.py review --links {rel_links} --out {out}")


def test_a_lean_file_the_check_cannot_pair_with_its_marks_is_named(tmp_path: pathlib.Path) -> None:
    """A respaced or requoted provenance line, or a second file naming the same marks.tsv, would drop a Lean file from
    the check unseen; each is reported instead. A Lean file that only mentions the script (CellGOFunctions) is neither."""
    line = "/-! Rendered by `scripts/evidence/link_evidence.py` from `d/joins/marks.tsv`. -/\n"
    (tmp_path / "Good.lean").write_text(line)
    (tmp_path / "Twin.lean").write_text(line)
    (tmp_path / "Bad.lean").write_text(line.replace("` from", "`  from"))
    (tmp_path / "Quoted.lean").write_text(line.replace("`", '"'))
    (tmp_path / "With space.lean").write_text("/-! a search (`scripts/evidence/link_evidence.py`) found it. -/\n")
    subprocess.run(["git", "init", "-q"], cwd=tmp_path, check=True)
    subprocess.run(["git", "add", "."], cwd=tmp_path, check=True)
    found, bad = cmc.lean_provenance(tmp_path)
    assert found == {pathlib.Path("d/joins/marks.tsv"): pathlib.Path("Good.lean")}
    assert [b.split(":")[0] for b in bad] == ["Bad.lean", "Quoted.lean", "Twin.lean"]
    assert "as Good.lean does" in bad[2]


def test_no_review_command_for_a_folder_without_a_summary(tmp_path: pathlib.Path) -> None:
    """`review` reads summary.json first, so the command it prints would fail."""
    link = le.Link(id="X1", agent="A", effect="raises", target="B", context="d")
    out = cmc.EVIDENCE / "d" / "joins"
    le.write_marks(tmp_path / out / "marks.tsv", [_row(link, "supports", "yes", "says so")])
    files = {pathlib.Path("data/evidence/d_join_links.json"): {"X1": link}}
    assert cmc.render_command(out, files, {}, tmp_path) is None
    (tmp_path / out / "summary.json").write_text("{}")
    assert cmc.render_command(out, files, {}, tmp_path) is not None


def test_no_committed_lean_file_is_unpaired() -> None:
    assert cmc.lean_provenance()[1] == []
