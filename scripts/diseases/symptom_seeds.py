"""G3.13: the papers HPO cites for each checklist symptom, as seed papers for the evidence search.

HPO's phenotype.hpoa annotates a disease with a phenotype and cites where it read it; for
Parkinson's subtypes many citations are PubMed ids. The disease build keeps that `reference`
column in the symptoms checklist (`data/diseases/checklists/<slug>/symptoms.tsv`). This script
writes the PubMed ids of each symptom link's HPO term into the link as `seed_pmids`, so
`scripts/evidence/link_evidence.py` reads those papers before it searches Europe PMC (TODO.md
rule 4: import before grinding). A link may also carry `imported_pmids`, papers from other sources by
source name (DisMech's citations, papers an earlier search quoted for a sibling link; G3.13d): they
follow HPO's in `seed_pmids`, so a rerun of this script keeps them.

Usage:
    uv run python scripts/diseases/symptom_seeds.py data/evidence/parkinsons_symptom_links.json \\
        data/diseases/checklists/parkinsons/symptoms.tsv
"""
from __future__ import annotations

import csv
import json
import sys
from collections import defaultdict
from pathlib import Path


def hpo_pmids(symptoms_tsv: Path) -> dict[str, list[str]]:
    """HPO id to the PubMed ids its annotations cite, in first-seen order."""
    out: dict[str, dict[str, None]] = defaultdict(dict)
    with symptoms_tsv.open(encoding="utf-8") as f:
        for r in csv.DictReader(f, delimiter="\t"):
            for ref in r["reference"].split(";"):
                ref = ref.strip()
                if ref.startswith("PMID:"):
                    out[r["hpo_id"].strip()][ref.removeprefix("PMID:")] = None
    return {k: list(v) for k, v in out.items()}


def add_seeds(links: dict, pmids: dict[str, list[str]]) -> int:
    """Set `seed_pmids` on every symptom link (HPO's papers, then its `imported_pmids`); return how many links got
    at least one. A link whose symptom a checklist rule has since dropped keeps the seeds it had."""
    n = 0
    for link in links["links"]:
        if link.get("checklist") != "symptoms":
            continue
        imported = [str(p) for ps in link.get("imported_pmids", {}).values() for p in ps]
        hpo = pmids.get(link["item_id"], link.get("seed_pmids", []))
        link["seed_pmids"] = list(dict.fromkeys(hpo + imported))
        n += bool(link["seed_pmids"])
    return n


def main(argv: list[str]) -> int:
    links_path, symptoms = Path(argv[1]), Path(argv[2])
    links = json.loads(links_path.read_text(encoding="utf-8"))
    n = add_seeds(links, hpo_pmids(symptoms))
    links_path.write_text(json.dumps(links, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")
    total = sum(link.get("checklist") == "symptoms" for link in links["links"])
    print(f"{links_path}: {n} of {total} symptom links have HPO-cited papers")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
