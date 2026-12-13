"""Tests that pinned disease lists and checklists under data/diseases/ parse and match manifest.json."""

from __future__ import annotations

import csv
import json
import re
from collections import Counter
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parents[1]
DISEASES_DIR = REPO_ROOT / "data" / "diseases"
MANIFEST_PATH = DISEASES_DIR / "manifest.json"

MONDO_RE = re.compile(r"^MONDO:\d{7}$")

EXPECTED_LARGE_SLUGS = {
    "parkinsons",
    "alzheimers",
    "type_2_diabetes",
    "type_1_diabetes",
    "rheumatoid_arthritis",
    "multiple_sclerosis",
    "asthma",
    "coronary_artery_disease",
    "tuberculosis",
    "colorectal_cancer",
}

CHECKLIST_SPECS = {
    "symptoms": (
        [
            "hpo_id",
            "hpo_label",
            "database_id",
            "disease_name",
            "match_scope",
            "mondo_id",
            "frequency",
            "onset",
            "evidence",
            "reference",
        ],
        "hpo_id",
    ),
    "genes": (
        [
            "gene_symbol",
            "hgnc_id",
            "mondo_id",
            "disease_title",
            "match_scope",
            "classification",
            "moi",
            "sources",
            "submitters",
            "score",
            "mendelian",
        ],
        "gene_symbol",
    ),
    "treatments": (
        [
            "parent_molecule_chembl_id",
            "molecule_name",
            "max_phase_for_ind",
            "mesh_id",
            "mesh_heading",
            "efo_id",
            "ref_types",
            "refs",
        ],
        "parent_molecule_chembl_id",
    ),
    "steps": (
        [
            "step_index",
            "name",
            "biological_scale",
            "cell_types",
            "locations",
            "biological_processes",
            "downstream_targets",
            "dismech_file",
            "dismech_match",
        ],
        "step_index",
    ),
}


def read_tsv(path: Path) -> tuple[list[str], list[dict[str, str]]]:
    with path.open(encoding="utf-8", newline="") as f:
        reader = csv.DictReader(f, delimiter="\t")
        assert reader.fieldnames is not None
        rows = list(reader)
        return list(reader.fieldnames), rows


def test_manifest_sources_and_structure() -> None:
    manifest = json.loads(MANIFEST_PATH.read_text(encoding="utf-8"))
    assert manifest["generated_date"]
    assert (REPO_ROOT / manifest["script"]).is_file()

    sources = manifest["sources"]
    for key in ("mondo", "hpo", "gencc", "clingen", "chembl", "dismech"):
        assert key in sources, f"Missing source {key}"
        src = sources[key]
        assert src["name"]
        assert src["version"]
        assert src["date"]
        assert src["url"].startswith("https://")


def test_large_diseases_list_matches_manifest() -> None:
    manifest = json.loads(MANIFEST_PATH.read_text(encoding="utf-8"))
    large_meta = manifest["lists"]["large"]
    large_path = REPO_ROOT / large_meta["path"]
    assert large_path.is_file()

    cols, rows = read_tsv(large_path)
    assert cols == [
        "slug",
        "name",
        "mondo_id",
        "mondo_label",
        "mesh_id",
        "dismech_file",
        "dismech_mondo_id",
        "dismech_match",
    ]
    assert len(rows) == 10 == large_meta["count"]
    assert {r["slug"] for r in rows} == EXPECTED_LARGE_SLUGS
    assert sum(1 for r in rows if r["dismech_file"]) == large_meta["with_dismech_count"]

    for row in rows:
        assert MONDO_RE.match(row["mondo_id"]), f"Bad MONDO ID: {row['mondo_id']}"
        assert row["mesh_id"].startswith("MESH:D")
        assert row["dismech_file"].endswith(".yaml")
        assert row["dismech_match"] in {"exact", "subtype"}


def test_small_diseases_list_matches_manifest() -> None:
    manifest = json.loads(MANIFEST_PATH.read_text(encoding="utf-8"))
    small_meta = manifest["lists"]["small"]
    small_path = REPO_ROOT / small_meta["path"]
    assert small_path.is_file()

    _, large_rows = read_tsv(REPO_ROOT / manifest["lists"]["large"]["path"])
    large_mondos = {r["mondo_id"] for r in large_rows}
    large_slugs = {r["slug"] for r in large_rows}

    cols, rows = read_tsv(small_path)
    assert cols == [
        "slug",
        "name",
        "mondo_id",
        "mondo_label",
        "category",
        "dismech_file",
        "causal_gene",
        "hpo_symptom_count",
    ]
    assert len(rows) == 100 == small_meta["count"]
    assert len({r["slug"] for r in rows}) == len(rows)
    assert len({r["mondo_id"] for r in rows}) == len(rows)
    assert not ({r["mondo_id"] for r in rows} & large_mondos)
    assert not ({r["slug"] for r in rows} & large_slugs)

    by_cat = Counter(r["category"] for r in rows)
    assert dict(by_cat) == small_meta["by_category"]
    assert by_cat["inborn_error_of_immunity"] == 50
    assert by_cat["alevel"] >= 12  # D3 swapped 8 of the 20 for single-gene diseases
    assert by_cat["single_gene_dismech"] >= 20
    assert sum(1 for r in rows if r["dismech_file"]) == small_meta["with_dismech_count"]

    for row in rows:
        assert MONDO_RE.match(row["mondo_id"]), f"Bad MONDO ID: {row['mondo_id']}"
        if row["dismech_file"]:
            assert row["dismech_file"].endswith(".yaml")
        if row["category"] == "single_gene_dismech":
            assert row["dismech_file"]
            assert row["causal_gene"]
        assert int(row["hpo_symptom_count"]) >= 0


def test_disease_checklists_match_manifest() -> None:
    manifest = json.loads(MANIFEST_PATH.read_text(encoding="utf-8"))
    checklists = manifest["checklists"]
    _, small_rows = read_tsv(REPO_ROOT / manifest["lists"]["small"]["path"])
    assert EXPECTED_LARGE_SLUGS <= set(checklists)
    # G3.12b: the other checklists are the small diseases with an approved drug.
    assert set(checklists) - EXPECTED_LARGE_SLUGS <= {r["slug"] for r in small_rows}

    for slug, entry in checklists.items():
        assert MONDO_RE.match(entry["mondo_id"])
        for kind, (expected_cols, unique_col) in CHECKLIST_SPECS.items():
            meta = entry[kind]
            path = REPO_ROOT / meta["path"]
            assert path.is_file(), f"Missing checklist file {path}"
            cols, rows = read_tsv(path)
            assert cols == expected_cols, f"Header mismatch in {path}"
            assert len(rows) == meta["row_count"], f"Row count mismatch in {path}"
            unique_vals = {r[unique_col] for r in rows if r[unique_col]}
            assert len(unique_vals) == meta["unique_item_count"], f"Unique count mismatch in {path}"

            if meta["row_count"] == 0:
                assert meta["status"] == "no_good_import", f"Empty checklist must say no_good_import: {slug}/{kind}"
                assert meta.get("note"), f"Empty checklist must include a note: {slug}/{kind}"
            else:
                assert meta["status"] == "imported", f"Non-empty checklist must say imported: {slug}/{kind}"


def test_small_checklists_are_the_small_diseases_with_an_approved_drug() -> None:
    """G3.12b: one checklist set per small disease with a drug, and the drugs are G3.12's ChEMBL import."""
    manifest = json.loads(MANIFEST_PATH.read_text(encoding="utf-8"))
    small = set(manifest["checklists"]) - EXPECTED_LARGE_SLUGS
    _, drug_rows = read_tsv(DISEASES_DIR / "small_treatments.tsv")
    drugs: dict[str, set[str]] = {}
    for r in drug_rows:
        drugs.setdefault(r["slug"], set()).add(r["parent_molecule_chembl_id"])
    assert small == set(drugs)
    for slug in small:
        meta = manifest["checklists"][slug]["treatments"]
        _, rows = read_tsv(REPO_ROOT / meta["path"])
        dropped = {item.split()[0] for d in meta.get("dropped", []) for item in d["items"]}
        assert {r["parent_molecule_chembl_id"] for r in rows} | dropped == drugs[slug], slug
        assert not ({r["parent_molecule_chembl_id"] for r in rows} & dropped), slug


def test_every_rule_drop_is_reported_and_gone_from_its_checklist() -> None:
    """D4, D6, D13: a dropped item is listed with its count and is not on the checklist."""
    manifest = json.loads(MANIFEST_PATH.read_text(encoding="utf-8"))
    assert set(manifest["rules"]) >= {"own_syndrome_subtype", "dailymed_label_only", "diagnostic_agent_only"}
    for slug, entry in manifest["checklists"].items():
        for kind, (_cols, unique_col) in CHECKLIST_SPECS.items():
            _, rows = read_tsv(REPO_ROOT / entry[kind]["path"])
            on_list = {r[unique_col] for r in rows}
            for d in entry[kind].get("dropped", []):
                assert d["rule"] in manifest["rules"]
                assert d["count"] == len(d["items"]) and d["rows"] >= d["count"] > 0, (slug, kind)
                assert not ({item.split()[0] for item in d["items"]} & on_list), (slug, kind, d["rule"])


def test_parkinsons_symptoms_keep_no_atypical_syndrome_only_term() -> None:
    """D4: 164 HPO terms less the 82 annotated only to the 8 atypical syndromes (g3.py's frequency filter: 124 to 58)."""
    manifest = json.loads(MANIFEST_PATH.read_text(encoding="utf-8"))
    meta = manifest["checklists"]["parkinsons"]["symptoms"]
    (drop,) = meta["dropped"]
    assert drop["rule"] == "own_syndrome_subtype" and drop["count"] == 82
    assert meta["unique_item_count"] == 82
    atypical = set(manifest["rules"]["own_syndrome_subtypes"]["MONDO:0005180"])
    assert len(atypical) == 8
    _, rows = read_tsv(REPO_ROOT / meta["path"])
    by_term: dict[str, set[str]] = {}
    for r in rows:
        by_term.setdefault(r["hpo_id"], set()).add(r["mondo_id"])
    assert all(mondos - atypical for mondos in by_term.values())


def test_no_diagnostic_agent_or_dailymed_only_drug_on_a_checklist() -> None:
    """D13: ioflupane and the amyloid tracers are gone; D6: no drug rests on a DailyMed label alone."""
    manifest = json.loads(MANIFEST_PATH.read_text(encoding="utf-8"))
    for slug, entry in manifest["checklists"].items():
        _, rows = read_tsv(REPO_ROOT / entry["treatments"]["path"])
        assert all(r["ref_types"] != "DailyMed" for r in rows), slug
        assert "CHEMBL1945778" not in {r["parent_molecule_chembl_id"] for r in rows}, slug  # ioflupane
    pd_drops = {d["rule"]: d["items"] for d in manifest["checklists"]["parkinsons"]["treatments"]["dropped"]}
    assert pd_drops["diagnostic_agent_only"] == ["CHEMBL1945778 IOFLUPANE"]


def test_large_gene_checklists_are_open_targets_with_mendelian_marked() -> None:
    """D12: every large disease's genes are Open Targets genetic association >= 0.7; Mendelian genes are marked, and
    kept with no score when below the cut."""
    manifest = json.loads(MANIFEST_PATH.read_text(encoding="utf-8"))
    for slug in EXPECTED_LARGE_SLUGS:
        meta = manifest["checklists"][slug]["genes"]
        assert meta["source"] in {"opentargets", "opentargets+mendelian"}, slug
        _, rows = read_tsv(REPO_ROOT / meta["path"])
        assert all(float(r["score"]) >= 0.7 for r in rows if r["score"]), slug
        assert all(r["mendelian"] in {"Definitive", "Strong"} for r in rows if not r["score"]), slug
        assert len({r["gene_symbol"] for r in rows if r["mendelian"]}) == meta["mendelian_count"], slug
    _, pd = read_tsv(REPO_ROOT / manifest["checklists"]["parkinsons"]["genes"]["path"])
    marked = {r["gene_symbol"] for r in pd if r["mendelian"]}
    assert {"SNCA", "LRRK2", "PRKN", "PINK1"} <= marked and len(marked) == 15


def test_d3_swapped_small_diseases_have_all_four_checklists() -> None:
    """D3: the 8 A-level diseases that could never reach the bar are off the list; their replacements are complete."""
    manifest = json.loads(MANIFEST_PATH.read_text(encoding="utf-8"))
    swapped = manifest["lists"]["small"]["swapped"]
    assert {s["out"] for s in swapped} == {"cholera", "hiv_infectious_disease", "influenza", "measles",
                                          "poliomyelitis", "atherosclerosis", "pulmonary_emphysema",
                                          "pulmonary_fibrosis"}  # fmt: skip
    _, small = read_tsv(REPO_ROOT / manifest["lists"]["small"]["path"])
    slugs = {r["slug"] for r in small}
    for s in swapped:
        assert s["out"] not in slugs and s["out"] not in manifest["checklists"]
        assert s["in"] in slugs
        entry = manifest["checklists"][s["in"]]
        assert all(entry[k]["status"] == "imported" for k in CHECKLIST_SPECS), s["in"]
