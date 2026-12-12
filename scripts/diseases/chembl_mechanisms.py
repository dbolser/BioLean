"""G3.8: ChEMBL mechanism of action (drug, action type, target, references) for a disease's treatments.

Reads `data/diseases/checklists/<slug>/treatments.tsv` and writes
`data/diseases/joins/<slug>_treatment_mechanisms.tsv`, one row per (drug, action type, target).
The mechanism says which protein a drug acts on and how; it is the import that picks the model
step a treatment is joined to. Its references are mostly drug labels, so it gives no quotes.

Usage:
    uv run python scripts/diseases/chembl_mechanisms.py parkinsons
"""
from __future__ import annotations

import csv
import json
import sys
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
API = "https://www.ebi.ac.uk/chembl/api/data"
COLUMNS = ["parent_molecule_chembl_id", "molecule_name", "action_type", "target_chembl_id",
           "mechanism_of_action", "pubmed_refs", "other_refs"]  # fmt: skip


def fetch(url: str) -> dict:
    with urllib.request.urlopen(url, timeout=60) as r:
        return json.load(r)


def rows_for(chembl_id: str, name: str, mechanisms: list[dict]) -> list[dict[str, str]]:
    """One row per (action type, target); references pooled over the drug's salt forms."""
    merged: dict[tuple[str, str], dict[str, object]] = {}
    for m in mechanisms:
        key = (m.get("action_type") or "", m.get("target_chembl_id") or "")
        row = merged.setdefault(key, {"moa": m.get("mechanism_of_action") or "", "pm": set(), "other": set()})
        for ref in m.get("mechanism_refs") or []:
            (row["pm"] if ref["ref_type"] == "PubMed" else row["other"]).add(
                ref["ref_id"] if ref["ref_type"] == "PubMed" else f"{ref['ref_type']}:{ref['ref_id']}")  # fmt: skip
    if not merged:
        return [dict.fromkeys(COLUMNS, "") | {"parent_molecule_chembl_id": chembl_id, "molecule_name": name}]
    return [{"parent_molecule_chembl_id": chembl_id, "molecule_name": name, "action_type": a, "target_chembl_id": t,
             "mechanism_of_action": str(v["moa"]), "pubmed_refs": "; ".join(sorted(v["pm"], key=int)),
             "other_refs": "; ".join(sorted(v["other"]))} for (a, t), v in sorted(merged.items())]  # fmt: skip


def main(argv: list[str]) -> int:
    slug = argv[1]
    with (ROOT / "data/diseases/checklists" / slug / "treatments.tsv").open(encoding="utf-8") as f:
        drugs = {r["parent_molecule_chembl_id"]: r["molecule_name"] for r in csv.DictReader(f, delimiter="\t")}
    out: list[dict[str, str]] = []
    for cid, name in sorted(drugs.items()):
        data = fetch(f"{API}/mechanism.json?parent_molecule_chembl_id={cid}&limit=200")
        out += rows_for(cid, name, data["mechanisms"])
    path = ROOT / "data/diseases/joins" / f"{slug}_treatment_mechanisms.tsv"
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", encoding="utf-8", newline="") as f:
        w = csv.DictWriter(f, fieldnames=COLUMNS, delimiter="\t", lineterminator="\n")
        w.writeheader()
        w.writerows(out)
    print(f"{path.relative_to(ROOT)}: {len(out)} rows, {len(drugs)} drugs, "
          f"{len({r['parent_molecule_chembl_id'] for r in out if r['target_chembl_id']})} with a target")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
