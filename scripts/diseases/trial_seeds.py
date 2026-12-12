"""G3.8d: randomised trials of a drug in the disease, as seed papers for a treatment link.

The evidence search (`scripts/evidence/link_evidence.py`) writes its own Europe PMC queries, and for old drugs (NSAIDs,
glucocorticoids in rheumatoid arthritis) the papers it ranks first are pharmacology, formulation and side-effect
studies; few abstracts say the drug relieves the disease (`docs/g3-joins.md`, "G3.8c"). A randomised controlled trial
of the drug in the disease is the paper most likely to say it. This script asks Europe PMC for such trials (title or
abstract names the drug and the disease; publication type randomised controlled trial; with an abstract) and writes
their PubMed ids into each named link's `seed_pmids`, after any it already has, so `link_evidence.py` reads them
before it searches.

Usage:
    uv run python scripts/diseases/trial_seeds.py LINKS.json "rheumatoid arthritis" LINK_ID[,LINK_ID...] \\
        [--n 8] [--topic pain] [--any-type]

A link's drug name is its `agent` up to any bracket; the query asks for it in the title or abstract. `--topic` asks
for one of some words as well (pain for an NSAID on joint pain; interleukin, cytokine for a glucocorticoid on cytokine
production), and `--any-type` drops the trial filter.
"""
from __future__ import annotations

import argparse
import json
import sys
import urllib.parse
import urllib.request
from pathlib import Path

SEARCH = "https://www.ebi.ac.uk/europepmc/webservices/rest/search"


def query(drug: str, disease: str, topic: list[str], trials_only: bool) -> str:
    q = f'(TITLE_ABS:"{drug}") AND (TITLE_ABS:"{disease}")'
    if topic:
        q += " AND (" + " OR ".join(f'TITLE_ABS:"{t}"' for t in topic) + ")"
    if trials_only:
        q += ' AND (PUB_TYPE:"Randomized Controlled Trial")'
    return q + " AND (HAS_ABSTRACT:y) AND (SRC:MED)"


def trials(drug: str, disease: str, n: int, topic: list[str] = (), trials_only: bool = True) -> list[str]:
    """PubMed ids of the first n matching papers, Europe PMC relevance order."""
    q = query(drug, disease, list(topic), trials_only)
    url = SEARCH + "?" + urllib.parse.urlencode({"query": q, "format": "json", "pageSize": n,
                                                 "resultType": "lite"})  # fmt: skip
    with urllib.request.urlopen(url, timeout=60) as r:
        return [h["pmid"] for h in json.load(r)["resultList"]["result"] if h.get("pmid")]


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("links", type=Path)
    ap.add_argument("disease")
    ap.add_argument("ids")
    ap.add_argument("--n", type=int, default=8, help="papers per drug")
    ap.add_argument("--topic", default="", help="comma-separated words, one of which the title or abstract must name")
    ap.add_argument("--any-type", action="store_true", help="any publication type, not only randomised trials")
    a = ap.parse_args()
    data = json.loads(a.links.read_text(encoding="utf-8"))
    ids = set(a.ids.split(","))
    by_id = {link["id"]: link for link in data["links"]}
    if missing := ids - set(by_id):
        sys.exit(f"unknown link ids: {sorted(missing)}")
    for i in sorted(ids):
        link = by_id[i]
        drug = link["agent"].split(" (")[0]  # "Cortisone (given as cortisone acetate)" -> "Cortisone"
        found = trials(drug, a.disease, a.n, [t for t in a.topic.split(",") if t], not a.any_type)
        link["seed_pmids"] = list(dict.fromkeys([*link.get("seed_pmids", []), *found]))
        print(f"{i}\t{len(found)} trials\t{' '.join(found)}")
    a.links.write_text(json.dumps(data, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
