"""G3.8, G3.12: ChEMBL mechanism of action (drug, action type, target, references) for diseases' treatments.

Large diseases read their treatments checklist, `data/diseases/checklists/<slug>/treatments.tsv`. Small diseases
have no checklists yet (G3.1 built them for the 10 large only), so for them this script imports the same thing G3.1
imports for a large disease: ChEMBL's approved indications (`max_phase_for_ind=4`) for the disease's MeSH ids, taken
from MONDO's `MONDO:equivalentTo` MeSH xrefs. It writes them to `data/diseases/small_treatments.tsv`.

Writes, per disease with a drug, `data/diseases/joins/<slug>_treatment_mechanisms.tsv`: one row per (drug, action
type, target). The mechanism says which protein a drug acts on and how; its references are mostly drug labels, so it
gives no quotes. Also writes `data/diseases/joins/chembl_targets.tsv`: each target's type, organism and protein
components (UniProt accession, gene symbol), which `target_steps.py` joins to the model's steps.

ChEMBL answers are cached under `data/lookup/diseases_cache/chembl/` (one call per drug, one per 50 targets).

Usage:
    uv run python scripts/diseases/chembl_mechanisms.py parkinsons
    uv run python scripts/diseases/chembl_mechanisms.py --all
"""
from __future__ import annotations

import argparse
import csv
import hashlib
import json
import sys
import time
import urllib.error
import urllib.request
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from build_disease_data import (  # noqa: E402
    CHEMBL_KNOWN_BAD_INDICATIONS,
    DEFAULT_CACHE_DIR,
    MONDO_OBO_URL,
    fetch_chembl_approved_drugs,
    fetch_chembl_molecule_names,
    fetch_to_cache,
)

ROOT = Path(__file__).resolve().parents[2]
DATA = ROOT / "data/diseases"
API = "https://www.ebi.ac.uk/chembl/api/data"
COLUMNS = ["parent_molecule_chembl_id", "molecule_name", "action_type", "target_chembl_id",
           "mechanism_of_action", "pubmed_refs", "other_refs"]  # fmt: skip
SMALL_COLUMNS = ["slug", "parent_molecule_chembl_id", "molecule_name", "max_phase_for_ind", "mesh_id",
                 "mesh_heading", "efo_id", "ref_types", "refs"]  # fmt: skip
TARGET_COLUMNS = ["target_chembl_id", "pref_name", "target_type", "organism", "tax_id", "accessions", "genes"]
PAUSE = 0.2  # seconds between uncached ChEMBL calls; the API asks for polite, sequential use


def fetch(url: str, cache: Path) -> dict:
    """GET a ChEMBL JSON answer, cached; retry 3 times on a server error or rate limit."""
    if cache.exists():
        return json.loads(cache.read_text(encoding="utf-8"))
    for attempt in range(4):
        try:
            req = urllib.request.Request(url, headers={"User-Agent": "BioLean/0.1 (G3.12)"})
            with urllib.request.urlopen(req, timeout=60) as r:
                data = json.load(r)
            break
        except urllib.error.HTTPError as e:
            if e.code not in (429, 500, 502, 503, 504) or attempt == 3:
                raise
            time.sleep(5 * (attempt + 1))
    time.sleep(PAUSE)
    cache.parent.mkdir(parents=True, exist_ok=True)
    cache.write_text(json.dumps(data) + "\n", encoding="utf-8")
    return data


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


def target_row(t: dict) -> dict[str, str]:
    """A ChEMBL target as one row: its protein components' UniProt accessions and gene symbols, sorted."""
    comps = [c for c in t.get("target_components") or [] if c.get("accession")]
    genes = {s["component_synonym"] for c in comps for s in c.get("target_component_synonyms") or []
             if s.get("syn_type") == "GENE_SYMBOL"}  # fmt: skip
    return {"target_chembl_id": t["target_chembl_id"], "pref_name": t.get("pref_name") or "",
            "target_type": t.get("target_type") or "", "organism": t.get("organism") or "",
            "tax_id": str(t.get("tax_id") or ""), "accessions": "; ".join(sorted({c["accession"] for c in comps})),
            "genes": "; ".join(sorted(genes))}  # fmt: skip


def mondo_mesh(obo: Path, mondo_ids: set[str]) -> dict[str, list[str]]:
    """MONDO id -> its MeSH ids, from `MONDO:equivalentTo` xrefs only (not broader or related ones)."""
    out: dict[str, list[str]] = {}
    cur = None
    for line in obo.open(encoding="utf-8"):
        if line.startswith("id: "):
            cur = line[4:].strip()
        elif cur in mondo_ids and line.startswith("xref: MESH:") and "MONDO:equivalentTo" in line:
            out.setdefault(cur, []).append(line.split()[1])
    return out


def small_treatments(cache: Path) -> list[dict[str, str]]:
    """ChEMBL approved indications for the 100 small diseases, as G3.1 builds `treatments.tsv` for a large one."""
    small = list(csv.DictReader((DATA / "small.tsv").open(encoding="utf-8"), delimiter="\t"))
    obo = fetch_to_cache(MONDO_OBO_URL, cache / "mondo.obo", False)
    mesh = mondo_mesh(obo, {r["mondo_id"] for r in small})
    per: dict[tuple[str, str], dict[str, object]] = {}
    for r in small:
        for m in mesh.get(r["mondo_id"], []):
            mid = m.removeprefix("MESH:")
            for ind in fetch_chembl_approved_drugs(mid, cache, False):
                pid = ind.get("parent_molecule_chembl_id") or ind.get("molecule_chembl_id")
                if not pid or (pid, ind.get("mesh_id", mid)) in CHEMBL_KNOWN_BAD_INDICATIONS:
                    continue
                row = per.setdefault((r["slug"], pid), {"ind": ind, "mesh": set(), "efo": set(), "types": set(),
                                                       "refs": set()})  # fmt: skip
                row["mesh"].add(f"MESH:{mid}")
                if ind.get("efo_id"):
                    row["efo"].add(ind["efo_id"])
                for ref in ind.get("indication_refs") or []:
                    row["types"].add(ref["ref_type"])
                    if ref["ref_type"] in ("ATC", "EMA", "FDA"):  # as G3.1: the ClinicalTrials id lists are long
                        row["refs"].add(f"{ref['ref_type']}:{ref['ref_id']}")
    names = fetch_chembl_molecule_names([pid for _, pid in per], cache, False)
    rows = [{"slug": slug, "parent_molecule_chembl_id": pid, "molecule_name": names.get(pid, pid),
             "max_phase_for_ind": str(v["ind"].get("max_phase_for_ind") or ""), "mesh_id": "; ".join(sorted(v["mesh"])),
             "mesh_heading": v["ind"].get("mesh_heading") or "", "efo_id": "; ".join(sorted(v["efo"])),
             "ref_types": "; ".join(sorted(v["types"])), "refs": "; ".join(sorted(v["refs"]))}
            for (slug, pid), v in per.items()]  # fmt: skip
    rows.sort(key=lambda r: (r["slug"], r["molecule_name"].lower(), r["parent_molecule_chembl_id"]))
    print(f"small diseases: {len(mesh)} of {len(small)} have a MeSH id; "
          f"{len({r['slug'] for r in rows})} have an approved drug ({len(rows)} rows)")
    return rows


def write_tsv(path: Path, columns: list[str], rows: list[dict[str, str]]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", encoding="utf-8", newline="") as f:
        w = csv.DictWriter(f, fieldnames=columns, delimiter="\t", lineterminator="\n")
        w.writeheader()
        w.writerows(rows)


def drugs_by_slug(slugs: list[str], cache: Path) -> dict[str, dict[str, str]]:
    large = {r["slug"] for r in csv.DictReader((DATA / "large.tsv").open(encoding="utf-8"), delimiter="\t")}
    out: dict[str, dict[str, str]] = {}
    small_rows = None
    for slug in slugs:
        if slug in large:
            with (DATA / "checklists" / slug / "treatments.tsv").open(encoding="utf-8") as f:
                out[slug] = {r["parent_molecule_chembl_id"]: r["molecule_name"] for r in csv.DictReader(f, delimiter="\t")}
        else:
            if small_rows is None:
                small_rows = small_treatments(cache)
                write_tsv(DATA / "small_treatments.tsv", SMALL_COLUMNS, small_rows)
            out[slug] = {r["parent_molecule_chembl_id"]: r["molecule_name"] for r in small_rows if r["slug"] == slug}
    return out


def main(argv: list[str]) -> int:
    p = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    p.add_argument("slugs", nargs="*")
    p.add_argument("--all", action="store_true", help="the 10 large and 100 small diseases")
    p.add_argument("--cache-dir", type=Path, default=DEFAULT_CACHE_DIR)
    a = p.parse_args(argv[1:])
    slugs = a.slugs
    if a.all:
        slugs = [r["slug"] for name in ("large.tsv", "small.tsv")
                 for r in csv.DictReader((DATA / name).open(encoding="utf-8"), delimiter="\t")]  # fmt: skip
    if not slugs:
        p.error("give disease slugs or --all")
    chembl = a.cache_dir / "chembl"
    targets: set[str] = set()
    for slug, drugs in drugs_by_slug(slugs, a.cache_dir).items():
        if not drugs:
            continue
        out: list[dict[str, str]] = []
        for cid, name in sorted(drugs.items()):
            data = fetch(f"{API}/mechanism.json?parent_molecule_chembl_id={cid}&limit=200",
                         chembl / "mechanism" / f"{cid}.json")  # fmt: skip
            out += rows_for(cid, name, data["mechanisms"])
        write_tsv(DATA / "joins" / f"{slug}_treatment_mechanisms.tsv", COLUMNS, out)
        targets |= {r["target_chembl_id"] for r in out if r["target_chembl_id"]}
        print(f"{slug}: {len(out)} rows, {len(drugs)} drugs, "
              f"{len({r['parent_molecule_chembl_id'] for r in out if r['target_chembl_id']})} with a target")
    # One target table for every disease run so far: keep rows from earlier runs.
    path = DATA / "joins" / "chembl_targets.tsv"
    rows = {r["target_chembl_id"]: r for r in csv.DictReader(path.open(encoding="utf-8"), delimiter="\t")} \
        if path.exists() else {}  # fmt: skip
    todo = sorted(targets)
    for i in range(0, len(todo), 50):
        batch = ",".join(todo[i : i + 50])
        key = hashlib.sha256(batch.encode()).hexdigest()[:16]
        data = fetch(f"{API}/target.json?target_chembl_id__in={batch}&limit=50", chembl / "target" / f"{key}.json")
        rows |= {t["target_chembl_id"]: target_row(t) for t in data["targets"]}
    write_tsv(path, TARGET_COLUMNS, [rows[k] for k in sorted(rows)])
    print(f"{path.relative_to(ROOT)}: {len(rows)} targets")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
