"""Tests for the GitHub Pages site builder (`scripts/pages/build_site.py`)."""

from __future__ import annotations

import importlib.util
import json
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parents[1]
SCRIPT_PATH = REPO_ROOT / "scripts" / "pages" / "build_site.py"


def _load_builder():
    spec = importlib.util.spec_from_file_location("build_site", SCRIPT_PATH)
    assert spec and spec.loader
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


def test_render_site_produces_valid_dashboard_and_svgs(tmp_path: Path) -> None:
    builder = _load_builder()
    svg_dir = tmp_path / "assets"
    payload = builder.render_site(out_dir=tmp_path, docs_assets_dir=svg_dir)

    index_html = (tmp_path / "index.html").read_text(encoding="utf-8")
    data_json = json.loads((tmp_path / "data.json").read_text(encoding="utf-8"))

    assert "__BIOLEAN_INLINE_DATA__" not in index_html
    assert "Interactive Architecture &amp; Research Tech Tree" in index_html
    assert "Progress Log &amp; Key Milestones" in index_html
    assert (tmp_path / ".nojekyll").exists()

    for svg_path in (
        tmp_path / "progress-dark.svg",
        tmp_path / "progress-light.svg",
        svg_dir / "progress-dark.svg",
        svg_dir / "progress-light.svg",
    ):
        assert svg_path.exists()
        svg_txt = svg_path.read_text(encoding="utf-8")
        assert svg_txt.startswith("<svg ")
        assert "BioLean Formalization Trajectory" in svg_txt

    assert data_json["g1"]["rows"] == 301
    assert data_json["g1"]["share"] >= 90.0
    assert len(data_json["g2"]["lists"]) == 5
    assert data_json["g3"]["large_total"] == 10
    assert data_json["g3"]["small_total"] == 100
    assert data_json["g3"]["small_at_90"] >= 4

    node_ids = {n["id"] for n in payload["tech_tree"]["nodes"]}
    assert len(node_ids) >= 20
    for edge in payload["tech_tree"]["edges"]:
        assert edge["from"] in node_ids
        assert edge["to"] in node_ids

    dec_ids = {d["id"] for d in payload["decisions"]}
    for node in payload["tech_tree"]["nodes"]:
        for d_id in node["decisions"]:
            assert d_id in dec_ids

    dates = [row["date"] for row in payload["history"]]
    assert dates == sorted(dates)
    assert len(set(dates)) == len(dates)
    assert "2026-12-22" in dates
    assert "2026-12-23" in dates
