"""C25: every committed disease marks folder is up to date with its recheck and rejections, and the check sees a
folder that is not."""

from __future__ import annotations

import pathlib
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
    stale = {str(p.out): p.command() for p in ps if cmc.stale_rows(p, files=files)}
    assert not stale, "marks behind their recheck; run:\n" + "\n".join(stale.values())


def test_alzheimers_takes_the_combined_recheck() -> None:
    by_out = {p.out: p for p in cmc.pairs()}
    a = pathlib.Path("data/evidence/alzheimers")
    assert by_out[a / "joins"].recheck == a / "joins-opus-combined"
    assert by_out[a / "links"].recheck == a / "opus"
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
    assert (p.recheck, p.rejected) == (pathlib.Path("data/evidence/d/joins-opus"), None)
    [(before, after)] = cmc.stale_rows(p, tmp_path, files)
    assert (before["sound"], after["sound"]) == ("yes", "no")
    # once `review` has written the recheck in, the folder is current
    le.write_marks(d / "joins" / "marks.tsv", [after])
    assert cmc.stale_rows(p, tmp_path, files) == []
