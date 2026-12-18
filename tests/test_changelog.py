"""The changelog and done-log fragments (C19) are named and headed so the reader script finds and orders them."""
from __future__ import annotations

import datetime as dt

from scripts.dev.changelog import fragments, problems, render


def test_fragments_well_formed():
    assert problems("changelog") == []
    assert problems("done") == []


def test_render_newest_first():
    files = fragments("changelog")
    assert files and [p.name[:10] for p in files] == sorted((p.name[:10] for p in files), reverse=True)
    assert render("changelog").startswith("## " + files[0].name[:10])


def test_days_window():
    today = dt.date(2026, 12, 18)
    recent = fragments("done", days=7, today=today)
    assert recent and all(p.name[:10] >= "2026-12-12" for p in recent)
    assert len(recent) < len(fragments("done"))
