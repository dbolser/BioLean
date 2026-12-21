#!/usr/bin/env python3
"""Which small diseases can have all four G3 checklists, and which diseases could replace those that cannot (G3.40).

`build_disease_data.py` writes a small disease's checklists only when ChEMBL has an approved drug for it (G3.12b), so a
disease with no approved drug has no checklist at all. This script runs the same four imports with nothing written
(`write_disease_checklists(..., write=False)`) and reports, per disease, what each would hold:

    data/diseases/small_sources.tsv     every small disease on the list
    data/diseases/small_swap_pool.tsv   single-gene diseases off the lists with a DisMech file named for them whose
                                        four checklists would all be imported (D3's replacement rule), ranked as
                                        build_disease_data.py ranks single-gene candidates (ClinGen first, then
                                        HPO richness)

No other route to a treatment checklist was found (G3.40): none of the diseases without a checklist has an approved
indication on a descendant's MeSH id, or on its own MONDO or Orphanet id as ChEMBL's efo_id; and drugs filed on a MONDO
parent are those of broad classes (bivalirudin and diltiazem for every "syndromic disease").

    uv run python scripts/diseases/small_sources.py
"""

from __future__ import annotations

import argparse
import csv
import json
import sys
from collections import defaultdict
from pathlib import Path
from typing import Any

sys.path.insert(0, str(Path(__file__).resolve().parent))
import build_disease_data as b  # noqa: E402

KINDS = ("symptoms", "genes", "treatments", "steps")
COLUMNS = ["slug", "name", "mondo_id", "category", "dismech_file", "causal_gene", "hpo_symptom_count"]
COLUMNS += [f"{k}_{f}" for k in KINDS for f in ("status", "items", "source")]
COLUMNS += ["all_four", "has_checklist"]


def load_sources(cache: Path) -> tuple[b.Sources, list[str]]:
    """The parsed imports `build_all` reads, and the DisMech file names at the pinned commit."""
    fetch = b.fetch_to_cache
    mondo_terms, mondo_children = b.parse_mondo_obo(fetch(b.MONDO_OBO_URL, cache / "mondo.obo"))
    hpo_by_db, hpoa_version = b.parse_hpoa(fetch(b.HPO_HPOA_URL, cache / "phenotype.hpoa"))
    clingen, _ = b.parse_clingen(fetch(b.CLINGEN_URL, cache / "clingen_gene_validity.csv"))
    src = b.Sources(
        cache_dir=cache,
        refresh=False,
        mondo_terms=mondo_terms,
        mondo_children=mondo_children,
        hpo_labels=b.parse_hpo_labels(fetch(b.HPO_OBO_URL, cache / "hp-base.obo")),
        hpo_by_db=hpo_by_db,
        hpoa_version=hpoa_version,
        gencc_by_mondo=b.parse_gencc(fetch(b.GENCC_URL, cache / "gencc_submissions.tsv")),
        clingen_by_mondo=clingen,
        ot_version=b.fetch_opentargets_version(cache, False),
    )
    tree = json.loads(fetch(b.DISMECH_TREE_URL, cache / "dismech_tree.json").read_text(encoding="utf-8"))["tree"]
    return src, sorted(e["path"] for e in tree if e["path"].endswith(".yaml"))


def approved_indications(src: b.Sources, mondo_id: str) -> list[dict[str, Any]]:
    """ChEMBL approved indications on the disease's exact MeSH xrefs, known-bad rows left out (as `build_all`)."""
    meshes = sorted(x for x in src.mondo_terms[mondo_id]["exact_xrefs"] if x.startswith("MESH:"))
    inds = [i for m in meshes for i in b.fetch_chembl_approved_drugs(m.removeprefix("MESH:"), src.cache_dir, False)]
    return [
        i for i in inds
        if (i.get("parent_molecule_chembl_id") or i.get("molecule_chembl_id"), i.get("mesh_id", ""))
        not in b.CHEMBL_KNOWN_BAD_INDICATIONS
    ]  # fmt: skip


def survey(src: b.Sources, row: dict[str, Any], dismech_file: str) -> dict[str, Any]:
    """The four checklists the disease would get, by status, item count and source; nothing is written."""
    mid = row["mondo_id"]
    inds = approved_indications(src, mid)
    names = b.fetch_chembl_molecule_names(
        [i.get("parent_molecule_chembl_id") or i.get("molecule_chembl_id") for i in inds], src.cache_dir, False
    )
    entry = b.write_disease_checklists(
        src, b.OUT_DIR, "_survey", row["name"], mid, dismech_file, "exact" if dismech_file else "", inds, names,
        write=False,
    )  # fmt: skip
    out = dict(row)
    for k in KINDS:
        out[f"{k}_status"] = entry[k]["status"]
        out[f"{k}_items"] = entry[k]["unique_item_count"]
        out[f"{k}_source"] = entry[k]["source"]
    out["all_four"] = "yes" if all(entry[k]["status"] == "imported" for k in KINDS) else "no"
    return out


def write_rows(path: Path, rows: list[dict[str, Any]]) -> None:
    with path.open("w", encoding="utf-8", newline="") as f:
        w = csv.DictWriter(f, fieldnames=COLUMNS, delimiter="\t", extrasaction="ignore", lineterminator="\n")
        w.writeheader()
        w.writerows(rows)


def pool_candidates(src: b.Sources, yamls: list[str], used: set[str]) -> list[dict[str, Any]]:
    """Single-gene diseases off the lists with a DisMech file named for them, ranked as `build_all` ranks them."""
    genes: dict[str, set[str]] = defaultdict(set)
    for by_mondo in (src.gencc_by_mondo, src.clingen_by_mondo):
        for mid, rows in by_mondo.items():
            genes[mid] |= {r["gene_symbol"] for r in rows if r["gene_symbol"]}
    by_norm = {b.norm_key(y[:-5]): y for y in yamls}
    ranked = []
    for mid, gs in genes.items():
        term = src.mondo_terms.get(mid)
        dm = by_norm.get(b.norm_key(term["name"])) if term else None
        if not dm or mid in used or len(gs) != 1:
            continue
        hpo = b.count_hpo_symptoms_for_mondo(mid, src.mondo_terms, src.hpo_by_db)
        rank = (0 if mid in src.clingen_by_mondo else 1, -hpo, mid)
        ranked.append((rank, {"slug": b.slugify(term["name"]), "name": term["name"], "mondo_id": mid,
                              "category": "single_gene_dismech", "dismech_file": dm, "causal_gene": next(iter(gs)),
                              "hpo_symptom_count": hpo}))  # fmt: skip
    return [r for _rank, r in sorted(ranked, key=lambda t: t[0])]


def main() -> None:
    p = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    p.add_argument("--cache-dir", type=Path, default=b.DEFAULT_CACHE_DIR)
    p.add_argument("--no-pool", action="store_true", help="Skip the swap pool (about 1,500 ChEMBL look-ups).")
    args = p.parse_args()
    src, yamls = load_sources(args.cache_dir)
    small = list(csv.DictReader((b.OUT_DIR / "small.tsv").open(encoding="utf-8"), delimiter="\t"))
    have = {d.name for d in (b.OUT_DIR / "checklists").iterdir()}
    rows = []
    for r in small:
        out = survey(src, r, r["dismech_file"])
        out["has_checklist"] = "yes" if r["slug"] in have else "no"
        rows.append(out)
    write_rows(b.OUT_DIR / "small_sources.tsv", rows)
    print(f"small_sources.tsv: {sum(r['all_four'] == 'yes' for r in rows)} of {len(rows)} have all four")
    if args.no_pool:
        return
    used = {r["mondo_id"] for name in ("small.tsv", "large.tsv")
            for r in csv.DictReader((b.OUT_DIR / name).open(encoding="utf-8"), delimiter="\t")}  # fmt: skip
    pool = []
    for cand in pool_candidates(src, yamls, used):
        if not approved_indications(src, cand["mondo_id"]):
            continue  # no approved drug: cannot have all four
        out = survey(src, cand, cand["dismech_file"])
        if out["all_four"] == "yes":
            out["has_checklist"] = "no"
            pool.append(out)
    write_rows(b.OUT_DIR / "small_swap_pool.tsv", pool)
    print(f"small_swap_pool.tsv: {len(pool)} single-gene DisMech diseases off the lists have all four")


if __name__ == "__main__":
    main()
