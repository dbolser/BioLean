"""G3.6 report: false sound against the reference, cost per confirmed sound quote."""

import importlib.util
import json
import pathlib

ROOT = pathlib.Path(__file__).resolve().parents[1]
spec = importlib.util.spec_from_file_location("cheap_model_check", ROOT / "scripts/evidence/cheap_model_check.py")
cmc = importlib.util.module_from_spec(spec)
spec.loader.exec_module(cmc)


def tsv(path: pathlib.Path, rows: list[dict[str, str]]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    cols = list(rows[0])
    path.write_text("\t".join(cols) + "\n" + "".join("\t".join(r[c] for c in cols) + "\n" for r in rows))


def row(link: str, pmid: str, quote: str, sound: str, mark: str = "supports", **kw: str) -> dict[str, str]:
    return {"link": link, "pmid": pmid, "quote": quote, "sound": sound, "mark": mark, "found_in": "abstract", **kw}


def test_report(tmp_path: pathlib.Path) -> None:
    known = [row("L1", "1", "q one", "", known_from="program 12", known_sound="yes"),
             row("L1", "2", "q two", "", known_from="program 12", known_sound="no"),
             row("X", "3", "q three", "", known_from="DisMech", known_sound="no")]  # fmt: skip
    tsv(tmp_path / "known_quotes.tsv", known)
    tsv(tmp_path / "check-cheap/marks.tsv", [row("L1", "1", "q  one", "yes"), row("L1", "2", "q two", "yes"),
                                            row("X", "3", "q three", "no")])  # fmt: skip
    (tmp_path / "check-cheap/summary.json").write_text(json.dumps({"cost_checker_usd": 0.3}))
    search = [row("L1", "5", "a", "yes"), row("L1", "6", "b", "yes"), row("L1", "7", "c", "yes"), row("L1", "8", "d", "no")]
    tsv(tmp_path / "search-cheap/marks.tsv", search)
    (tmp_path / "search-cheap/summary.json").write_text(json.dumps({
        "searcher_model": "cheap", "checker_model": "cheap", "cost_searcher_usd": 0.5, "cost_checker_usd": 0.1,
        "cost_total_usd": 0.6, "links": [{"link": "L1", "papers_read": 10}]}))  # fmt: skip
    tsv(tmp_path / "search-cheap-ref/marks.tsv", [row("L1", "5", "a", "yes"), row("L1", "6", "b", "yes"),
                                                 row("L1", "7", "c", "no")])  # fmt: skip
    rep = cmc.main(["--dir", str(tmp_path), "--ref", "ref"])
    c = rep["checkers"]["cheap"]
    assert c["program12_held_out"] == {"quotes": 2, "agree": 1, "kappa": 0.0, "both_sound": 1, "false_sound": 1,
                                       "missed_sound": 0}  # fmt: skip
    assert c["cost_per_quote_usd"] == 0.1
    s = rep["searches"]["cheap"]
    assert (s["sound"], s["confirmed_sound"], s["false_sound"]) == (3, 2, 1)
    assert (s["links_at_bar_checker"], s["links_at_bar_confirmed"]) == (1, 1)
    assert s["cost_per_confirmed_sound_quote_usd"] == 0.3
    assert "search-cheap-ref" not in str(rep["searches"])
