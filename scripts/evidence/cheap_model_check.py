"""G3.6: is a cheap model good enough for the evidence search? One report from the runs' marks files.

Reads, under one folder (default `data/evidence/parkinsons/g3.6`):
    known_quotes.tsv       the known quotes: program 12's (agent marks) and DisMech's (Haiku marks, G3.11)
    check-<model>/         `link_evidence.py check` on the known quotes, one folder per checker model
    search-<model>/        `link_evidence.py run` on the 20 links, one folder per searcher model
    search-<model>-ref/    `link_evidence.py check` by the reference model on that search's sound quotes

Writes `report.json` there and prints it. "False sound" is a quote a model marked sound that the
reference marks not sound: the costly error, since a false sound quote becomes evidence in Lean.

    uv run python scripts/evidence/cheap_model_check.py [--dir data/evidence/parkinsons/g3.6] [--ref opus]
"""
from __future__ import annotations

import argparse
import json
import sys
from collections import Counter
from pathlib import Path
from typing import Any

sys.path.insert(0, str(Path(__file__).resolve().parent))
from link_evidence import compare, kappa, known_rows, norm, read_tsv  # noqa: E402

ROOT = Path(__file__).resolve().parents[2]
PROGRAM12 = ROOT / "data/stress/12/chain/marks.tsv"

TUNED = {"L4", "L8a", "L8c"}  # the 32 quotes the stricter checker prompt was written against (G3.5)


def key(r: dict[str, str]) -> tuple[str, str, str]:
    return r["link"], r["pmid"], norm(r["quote"])


def agreement(pairs: list[tuple[str, str]]) -> dict[str, Any]:
    """Pairs of (reference sound, model sound), each "yes" or "no"."""
    c = Counter(pairs)
    k = kappa(pairs)
    return {
        "quotes": len(pairs), "agree": c[("yes", "yes")] + c[("no", "no")],
        "kappa": None if k is None else round(k, 2),
        "both_sound": c[("yes", "yes")], "false_sound": c[("no", "yes")], "missed_sound": c[("yes", "no")],
    }  # fmt: skip


def checker_report(d: Path, known: list[dict[str, str]], ref: str) -> dict[str, Any]:
    """Each checker on the known quotes: against program 12's marks (held-out and tuned links apart),
    and against the reference model on all known quotes."""
    runs = {p.name.removeprefix("check-"): p for p in sorted(d.glob("check-*")) if (p / "marks.tsv").exists()}
    marks = {m: {key(r): r for r in read_tsv(p / "marks.tsv")} for m, p in runs.items()}
    p12 = [r for r in known if r["known_from"] == "program 12"]
    out: dict[str, Any] = {}
    for m, rows in marks.items():
        s = json.loads((runs[m] / "summary.json").read_text())
        n = len(rows)
        res: dict[str, Any] = {"model": m, "cost_usd": s["cost_checker_usd"],
                               "cost_per_quote_usd": round(s["cost_checker_usd"] / n, 4) if n else None}  # fmt: skip
        for name, subset in (("program12_held_out", [r for r in p12 if r["link"] not in TUNED]),
                             ("program12_tuned", [r for r in p12 if r["link"] in TUNED])):  # fmt: skip
            res[name] = agreement([(r["known_sound"], rows[key(r)]["sound"]) for r in subset if key(r) in rows])
        if ref in marks and m != ref:
            res[f"vs_{ref}_all_known"] = agreement([(marks[ref][k]["sound"], r["sound"]) for k, r in rows.items()
                                                    if k in marks[ref]])  # fmt: skip
        out[m] = res
    return out


def search_report(d: Path, ref: str) -> dict[str, Any]:
    """Each searcher's whole run: sound quotes, how many the reference confirms, links at G3's bar
    (2 papers with a confirmed sound supporting quote), and cost per confirmed sound quote."""
    out: dict[str, Any] = {}
    for p in sorted(d.glob("search-*")):
        if p.name.endswith("-ref") or not (p / "marks.tsv").exists():
            continue
        m = p.name.removeprefix("search-")
        rows, s = read_tsv(p / "marks.tsv"), json.loads((p / "summary.json").read_text())
        sound = [r for r in rows if r["sound"] == "yes"]
        refp = d / f"{p.name}-ref" / "marks.tsv"
        refm = {key(r): r for r in read_tsv(refp)} if refp.exists() else {}
        confirmed = [r for r in sound if key(r) in refm and refm[key(r)]["sound"] == "yes"]
        links = sorted({r["link"] for r in rows} | {x["link"] for x in s["links"]})

        def papers(rs: list[dict[str, str]], link: str) -> int:
            return len({r["pmid"] for r in rs if r["link"] == link and r["mark"] == "supports"})

        total = s["cost_total_usd"]
        out[m] = {
            "searcher": s["searcher_model"], "checker": s["checker_model"], "links": len(links),
            "papers_read": sum(x.get("papers_read") or 0 for x in s["links"]),  # a waiting link has none
            "quotes_proposed": len(rows),
            "quotes_found_in_paper": sum(r["found_in"] not in ("", "not found") for r in rows),
            "sound": len(sound), "checked_by_reference": sum(key(r) in refm for r in sound),
            "confirmed_sound": len(confirmed), "false_sound": len(sound) - len(confirmed) if refm else None,
            "links_with_confirmed_sound": len({r["link"] for r in confirmed}),
            "links_at_bar_checker": sum(papers(sound, k) >= 2 for k in links),
            "links_at_bar_confirmed": sum(papers(confirmed, k) >= 2 for k in links),
            "cost_searcher_usd": s["cost_searcher_usd"], "cost_checker_usd": s["cost_checker_usd"],
            "cost_total_usd": total,
            "cost_per_sound_quote_usd": round(total / len(sound), 3) if sound else None,
            "cost_per_confirmed_sound_quote_usd": round(total / len(confirmed), 3) if confirmed else None,
            "vs_program12": program12_links(rows),
            "per_link": {k: {"sound_papers": papers(sound, k), "confirmed_papers": papers(confirmed, k)} for k in links},
        }  # fmt: skip
    return out


def program12_links(rows: list[dict[str, str]]) -> dict[str, Any]:
    """On program 12's 12 links: does the search reach G3's bar where program 12 did, and with which
    papers? (Few quotes coincide, since the search finds its own papers.)"""
    known = known_rows(PROGRAM12)
    ids = sorted({r["link"] for r in known})
    c = compare(known, [r for r in rows if r["link"] in ids], ids)
    return {
        "links": len(ids), "quotes_in_common": c["quotes_compared"], "sound_agree": c["sound_agree"],
        "links_at_bar_program12": sum(x["known_meets_bar"] for x in c["links"]),
        "links_at_bar_search": sum(x["ours_meets_bar"] for x in c["links"]),
        "links_bar_agree": c["links_bar_agree"],
        "papers_in_common": sum(x["shared_papers"] for x in c["links"]),
    }  # fmt: skip


def main(argv: list[str] | None = None) -> dict[str, Any]:
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("--dir", default="data/evidence/parkinsons/g3.6")
    ap.add_argument("--ref", default="opus", help="reference checker model (folder suffix)")
    a = ap.parse_args(argv)
    d = Path(a.dir)
    known = read_tsv(d / "known_quotes.tsv")
    rep = {"reference": a.ref, "checkers": checker_report(d, known, a.ref), "searches": search_report(d, a.ref)}
    (d / "report.json").write_text(json.dumps(rep, indent=1) + "\n", encoding="utf-8")
    print(json.dumps(rep, indent=1))
    return rep


if __name__ == "__main__":
    main()
