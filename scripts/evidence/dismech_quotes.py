"""G3.11: DisMech's own quotes first, through the G3.5 checker.

DisMech already cites papers on its links, each with a quoted snippet and SUPPORT or REFUTE. Before
any search, this script takes those snippets for one disease's skeleton links (G3.3) and runs them
through `link_evidence.py`'s checker: is the quote word for word in the paper, and does it say the
link? It then counts the links that reach G3's bar (2 sound supporting quotes from different papers
for a large disease) from DisMech alone, and what is left for the search.

    uv run python scripts/evidence/dismech_quotes.py --disease parkinsons \\
        --out data/evidence/parkinsons/dismech

Writes `links.json` and `quotes.tsv` (the checker's input), then `marks.tsv` and `summary.json`
(the checker's output, as `link_evidence.py check` writes them), then `report.json` (per link:
papers DisMech offers, papers with a sound quote, bar met or not). Every link is stated as its agent
raising its target, as in `data/evidence/parkinsons_links.json`: DisMech's "downstream" means the
agent leads to the target. Model calls and Europe PMC replies are cached, so a rerun is free.
"""

from __future__ import annotations

import argparse
import csv
import json
import sys
from pathlib import Path
from typing import Any

import yaml

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(ROOT / "scripts" / "diseases"))
import dismech_skeleton as ds  # noqa: E402
import link_evidence as le  # noqa: E402
from build_disease_data import DISMECH_RAW_BASE, fetch_to_cache  # noqa: E402

STANCE = {"supports": "support", "refutes": "oppose"}  # skeleton polarity to the checker's stance word
QUOTE_COLUMNS = ["id", "link", "pmid", "stance", "quote"]
BAR = {"large": 2, "small": 1}  # G3: sound supporting quotes from this many different papers per link


def meaning(link: ds.Link) -> str:
    kind = f" (DisMech link type {link.link_type})" if link.link_type else ""
    return (f"DisMech lists '{link.target.name}' downstream of '{link.source.name}'{kind}: the agent leads "
            "to the target, making it happen or worse. Read 'raises' in that sense.")  # fmt: skip


def links_and_quotes(sk: ds.Skeleton, context: str) -> tuple[dict[str, Any], list[dict[str, str]]]:
    """The checker's two inputs: a links file and a quotes table, one row per DisMech snippet."""
    links, quotes = [], []
    for link in sk.links:
        links.append({"id": link.ident, "agent": link.source.name, "effect": "raises",
                      "target": link.target.name, "meaning": meaning(link)})  # fmt: skip
        for i, (pmid, polarity, snippet) in enumerate(link.candidates, 1):
            quotes.append({"id": f"{link.ident}-{i:02d}", "link": link.ident, "pmid": str(pmid),
                           "stance": STANCE[polarity], "quote": " ".join(snippet.split())})  # fmt: skip
    about = ("Every link of the DisMech skeleton (scripts/diseases/dismech_skeleton.py), stated as the agent "
             "raising the target. Written by scripts/evidence/dismech_quotes.py.")  # fmt: skip
    return {"_about": about, "context": context, "links": links}, quotes


def known_ids(path: Path) -> dict[tuple[str, str], str]:
    """(agent, target) to program 12's link id, for the links that already have known marks."""
    if not path.exists():
        return {}
    return {(d["agent"], d["target"]): d["id"] for d in json.loads(path.read_text(encoding="utf-8"))["links"]}


def report(sk: ds.Skeleton, marks: list[dict[str, str]], known: dict[tuple[str, str], str],
           min_papers: int) -> dict[str, Any]:  # fmt: skip
    per_link = []
    for link in sk.links:
        rows = [r for r in marks if r["link"] == link.ident]
        offered = {str(p) for p, pol, _ in link.candidates if pol == "supports"}
        sound_sup = le.sound_pmids(marks, link.ident, "supports")
        per_link.append({
            "link": link.ident, "agent": link.source.name, "target": link.target.name,
            "known_as": known.get((link.source.name, link.target.name), ""),
            "quotes": len(rows),
            "quotes_found_in_paper": sum(r["found_in"] not in ("", "not found") for r in rows),
            "papers_offered_support": len(offered),
            "papers_offered_refute": len({str(p) for p, pol, _ in link.candidates if pol == "refutes"}),
            "papers_sound_support": len(sound_sup),
            "papers_sound_refute": len(le.sound_pmids(marks, link.ident, "refutes")),
            "meets_bar": len(sound_sup) >= min_papers,
            "papers_still_needed": max(0, min_papers - len(sound_sup)),
        })  # fmt: skip

    def tally(items: list[dict[str, Any]]) -> dict[str, int]:
        return {
            "links": len(items),
            "links_with_a_dismech_quote": sum(x["quotes"] > 0 for x in items),
            "links_offered_bar": sum(x["papers_offered_support"] >= min_papers for x in items),
            "links_meeting_bar": sum(x["meets_bar"] for x in items),
            "links_one_paper_short": sum(x["papers_still_needed"] == 1 for x in items),
            "links_with_no_sound_quote": sum(x["papers_sound_support"] == 0 for x in items),
            "papers_still_needed": sum(x["papers_still_needed"] for x in items),
            "papers_needed_before": min_papers * len(items),
        }  # fmt: skip

    sound = [r for r in marks if r["sound"] == "yes"]
    cost = sum(float(r["checker_cost_usd"] or 0) for r in marks)
    return {
        "bar_papers": min_papers,
        "quotes": len(marks),
        "quotes_found_in_paper": sum(r["found_in"] not in ("", "not found") for r in marks),
        "quotes_found_in_abstract": sum(r["found_in"] == "abstract" for r in marks),
        "quotes_paper_missing": sum(r["reason"] == "paper not found in Europe PMC" for r in marks),
        "quotes_sound_support": sum(r["mark"] == "supports" for r in sound),
        "quotes_sound_refute": sum(r["mark"] == "refutes" for r in sound),
        "checker_models": sorted({r["checker_model"] for r in marks if r["checker_model"]}),
        "checker_cost_usd": round(cost, 4),
        "all_links": tally(per_link),
        "known_links": tally([x for x in per_link if x["known_as"]]),
        "other_links": tally([x for x in per_link if not x["known_as"]]),
        "links": per_link,
    }


def load_skeleton(slug: str, cache_dir: Path) -> tuple[ds.Skeleton, str, str]:
    """The skeleton of one pinned disease, its size and its name."""
    picked = {s: (size, f) for s, size, f in ds.pinned_diseases()}
    if slug not in picked:
        raise SystemExit(f"{slug}: not one of the {len(picked)} pinned DisMech diseases")
    size, dismech_file = picked[slug]
    path = fetch_to_cache(f"{DISMECH_RAW_BASE}/{dismech_file}", cache_dir / "dismech" / dismech_file)
    sk = ds.convert(yaml.safe_load(path.read_text(encoding="utf-8")), slug, dismech_file)
    return sk, size, sk.disease[1]


def main(argv: list[str] | None = None, checker: le.Model | None = None, epmc: le.EuropePMC | None = None,
         skeleton: tuple[ds.Skeleton, str, str] | None = None) -> dict[str, Any]:  # fmt: skip
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("--disease", default="parkinsons", help="slug of a pinned DisMech disease")
    ap.add_argument("--out", required=True, help="output directory")
    ap.add_argument("--known", default=str(ROOT / "data/evidence/parkinsons_links.json"),
                    help="links file whose links already have known marks (matched by agent and target)")
    ap.add_argument("--checker-model", default="haiku", help="claude CLI model alias or id (default haiku)")
    ap.add_argument("--workers", type=int, default=4)
    ap.add_argument("--cache", default=str(le.DEFAULT_CACHE))
    ap.add_argument("--no-cache", action="store_true")
    ap.add_argument("--dismech-cache", type=Path, default=ds.DEFAULT_CACHE_DIR)
    a = ap.parse_args(argv)

    sk, size, name = skeleton or load_skeleton(a.disease, a.dismech_cache)
    out = Path(a.out)
    out.mkdir(parents=True, exist_ok=True)
    links, quotes = links_and_quotes(sk, name)
    (out / "links.json").write_text(json.dumps(links, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")
    with (out / "quotes.tsv").open("w", encoding="utf-8", newline="") as f:
        w = csv.DictWriter(f, fieldnames=QUOTE_COLUMNS, delimiter="\t", lineterminator="\n")
        w.writeheader()
        w.writerows(quotes)

    check_args = argparse.Namespace(links=str(out / "links.json"), quotes=str(out / "quotes.tsv"), out=str(out),
                                    ids=None, lean=None, checker_model=a.checker_model, workers=a.workers,
                                    cache=a.cache, no_cache=a.no_cache)  # fmt: skip
    le.cmd_check(check_args, checker, epmc)
    min_papers = BAR[size]
    rep = {"disease": a.disease, "size": size, "dismech_file": sk.source_file,
           **report(sk, le.read_tsv(out / "marks.tsv"), known_ids(Path(a.known)), min_papers)}  # fmt: skip
    (out / "report.json").write_text(json.dumps(rep, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")
    print(json.dumps({k: v for k, v in rep.items() if k != "links"}, indent=1))
    return rep


if __name__ == "__main__":
    main()
