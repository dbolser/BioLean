#!/usr/bin/env python3
"""Generate pinned disease lists and outside checklists under data/diseases/.

Task G3.1 ("Disease lists and checklists as data"):
1. data/diseases/large.tsv: the 10 large diseases chosen by Dan with MONDO IDs,
   MeSH IDs, and DisMech YAML files.
2. data/diseases/small.tsv: 100 small diseases (50 inborn errors of immunity,
   20 A-level biology diseases, and 30 single-gene diseases with a DisMech file)
   with MONDO IDs and DisMech file names where one exists.
3. data/diseases/checklists/<slug>/{symptoms,genes,treatments,steps}.tsv:
   four outside checklists per large disease, imported from pinned public sources:
   - symptoms: HPO phenotype.hpoa (v2026-12-09) + hp-base.obo labels
   - genes: GenCC + ClinGen gene-disease validity (Definitive / Strong)
   - treatments: ChEMBL approved drug indications (max_phase_for_ind=4)
   - steps: DisMech YAML pathophysiology entries (pinned commit)
   Where the primary source has nothing for a disease (G3.1b), a second import fills it:
   - symptoms: the DisMech file's own phenotypes (HPO terms, frequency, PMIDs)
   - genes: Open Targets Platform genetic_association score >= OT_GENETIC_CUT
4. data/diseases/manifest.json: sources, versions, dates, URLs, row counts, and
   explicit "no_good_import" notes where no suitable public import exists.

Usage:
    uv run python scripts/diseases/build_disease_data.py
    uv run python scripts/diseases/build_disease_data.py --refresh
"""

from __future__ import annotations

import argparse
import csv
import json
import re
import urllib.parse
import urllib.request
from collections import defaultdict
from dataclasses import dataclass
from datetime import datetime, timezone
from pathlib import Path
from typing import Any

import yaml

REPO_ROOT = Path(__file__).resolve().parents[2]
DEFAULT_CACHE_DIR = REPO_ROOT / "data" / "lookup" / "diseases_cache"
OUT_DIR = REPO_ROOT / "data" / "diseases"

MONDO_VERSION = "v2026-12-01"
MONDO_OBO_URL = (
    f"https://github.com/monarch-initiative/mondo/releases/download/{MONDO_VERSION}/mondo.obo"
)

HPO_VERSION = "v2026-12-09"
HPO_HPOA_URL = (
    f"https://github.com/obophenotype/human-phenotype-ontology/releases/download/{HPO_VERSION}/phenotype.hpoa"
)
HPO_OBO_URL = (
    f"https://github.com/obophenotype/human-phenotype-ontology/releases/download/{HPO_VERSION}/hp-base.obo"
)

GENCC_URL = "https://search.thegencc.org/download/action/submissions-export-tsv"
CLINGEN_URL = "https://search.clinicalgenome.org/kb/gene-validity/download"

DISMECH_COMMIT = "6785e66b4f8f8b9e0bf142b911cedeb4504fa9d9"
DISMECH_TREE_SHA = "1ecdb81ea21f9425d906dcec4f5432d5589c3a0b"
DISMECH_TREE_URL = (
    f"https://api.github.com/repos/monarch-initiative/dismech/git/trees/{DISMECH_TREE_SHA}"
)
DISMECH_RAW_BASE = (
    f"https://raw.githubusercontent.com/monarch-initiative/dismech/{DISMECH_COMMIT}/kb/disorders"
)

CHEMBL_STATUS_URL = "https://www.ebi.ac.uk/chembl/api/data/status.json"
CHEMBL_API_BASE = "https://www.ebi.ac.uk/chembl/api/data"

# ChEMBL indication rows known to be wrong upstream, as (parent ChEMBL id, MeSH id) -> reason.
# Excluded from the checklists and listed in the manifest.
CHEMBL_KNOWN_BAD_INDICATIONS: dict[tuple[str, str], str] = {
    ("CHEMBL1447", "D009103"): "lincomycin for MS cites only FDA label 214962, the fingolimod (Tascenso ODT) label",
    ("CHEMBL866", "D009103"): "mycophenolic acid for MS cites only FDA label 214962, the fingolimod (Tascenso ODT) label",
}

# Checklist rules from Dan's decisions of 2026-12-13 (TODO.md, "Decided (Dan, 2026-12-13)"). Each rule is a named
# filter; what it drops is listed in the manifest under the checklist's "dropped", never left out silently. Join links
# already in a model stay there: only the checklist, the share's denominator, changes.
RULE_OWN_SYNDROME = "own_syndrome_subtype"  # D4, D6
RULE_DAILYMED_ONLY = "dailymed_label_only"  # D6
RULE_DIAGNOSTIC_AGENT = "diagnostic_agent_only"  # D13

# D4, D6: MONDO subtypes of a disease that are their own syndrome (an atypical monogenic syndrome, a contiguous-gene
# deletion syndrome, a congenital anomaly), as disease -> {subtype: reason}. HPO rows annotated to one of these (or to
# a MONDO descendant of one) are dropped, so a symptom annotated only to them leaves the checklist. Checked at build
# time: each subtype must be a MONDO descendant of its disease. Picked by hand from every checklist's subtype rows
# (2026-12-13); the Parkinson's eight are the ones D4 names (docs/g3-joins.md, "Step out").
OWN_SYNDROME_SUBTYPES: dict[str, dict[str, str]] = {
    "MONDO:0005180": {  # Parkinson disease
        "MONDO:0011706": "Kufor-Rakeb syndrome (ATP13A2, PARK9): atypical, with pyramidal signs and gaze palsy",
        "MONDO:0017809": "CLN12 disease (ATP13A2): a neuronal ceroid lipofuscinosis",
        "MONDO:0013060": "PLA2G6-associated neurodegeneration (PARK14): dystonia-parkinsonism with ataxia",
        "MONDO:0009830": "FBXO7 parkinsonian-pyramidal syndrome (PARK15)",
        "MONDO:0014231": "DNAJC6 atypical juvenile parkinsonism (PARK19A): seizures, intellectual disability",
        "MONDO:0014233": "SYNJ1 early-onset parkinsonism (PARK20): seizures, gaze palsy",
        "MONDO:0014796": "VPS13C early-onset parkinsonism (PARK23): rapid course, cognitive decline",
        "MONDO:0957576": "PTRHD1 parkinsonism with impaired intellectual development (PARK25)",
    },
    "MONDO:0008383": {  # rheumatoid arthritis
        "MONDO:0019436": "psoriasis-related juvenile idiopathic arthritis: psoriatic signs (nail pits, dactylitis)",
    },
    "MONDO:0005575": {  # colorectal cancer
        "MONDO:0008018": "Muir-Torre syndrome: sebaceous skin tumours",
    },
    "MONDO:0005010": {  # coronary artery disease
        "MONDO:0016081": "coronary arterial fistula: a congenital anomaly, not atherosclerotic disease",
    },
    "MONDO:0009061": {  # cystic fibrosis
        "MONDO:0009062": "cystic fibrosis-gastritis-megaloblastic anemia syndrome: a distinct syndrome, not CFTR",
    },
    "MONDO:0018975": {  # neurofibromatosis type 1
        "MONDO:0013357": "17q11 microdeletion syndrome: a contiguous-gene deletion syndrome",
    },
    "MONDO:0005002": {  # chronic obstructive pulmonary disease
        "MONDO:0007536": "congenital lobar emphysema: a congenital anomaly",
        "MONDO:0008887": "bronchiectasis with or without elevated sweat chloride 1 (SCNN1B): its own syndrome",
        "MONDO:0013087": "bronchiectasis with or without elevated sweat chloride 2 (SCNN1A): its own syndrome",
        "MONDO:0013112": "bronchiectasis with or without elevated sweat chloride 3 (SCNN1G): its own syndrome",
    },
}

# D13: a drug whose every ChEMBL mechanism is this one (an imaging agent) can never act on a step.
CHEMBL_DIAGNOSTIC_MECHANISM = "Diagnostic agent"

# Open Targets Platform (G3.1b): genes for diseases with no Mendelian GenCC/ClinGen record.
# The cut is on the genetic_association datatype score (GWAS credible sets with locus-to-gene,
# gene burden, ClinVar, Gene2Phenotype and others, combined by Open Targets), not the overall
# score, which also counts literature co-mentions and expression. Indirect evidence (descendant
# diseases) is included, as the MONDO descendants are for GenCC/ClinGen.
OT_GRAPHQL_URL = "https://api.platform.opentargets.org/api/v4/graphql"
OT_EXPECTED_DATA_VERSION = "26.09"
OT_GENETIC_CUT = 0.7
# Open Targets ids where the MONDO id itself is not an Open Targets disease. The id used must
# carry the MONDO id as a cross-reference (checked at build time).
OT_DISEASE_ID_OVERRIDES: dict[str, str] = {
    "MONDO:0005301": "EFO_0803536",  # Open Targets 26.09 files multiple sclerosis here
}

# DisMech phenotype frequency words -> HPO frequency terms, so g3.py's frequency filter applies.
DISMECH_FREQUENCY_TO_HPO: dict[str, str] = {
    "OBLIGATE": "HP:0040280",
    "VERY_FREQUENT": "HP:0040281",
    "FREQUENT": "HP:0040282",
    "OCCASIONAL": "HP:0040283",
    "VERY_RARE": "HP:0040284",
    "EXCLUDED": "HP:0040285",
}

IEI_ROOT_MONDO = "MONDO:0003778"  # inborn error of immunity
VALID_GENE_CLASSES = {"Definitive", "Strong"}

# The 10 large diseases chosen by Dan (TODO.md "Decided", 2026-12-11).
# Each entry: (slug, display_name, mondo_id, mesh_id, dismech_file, dismech_match)
LARGE_DISEASES: list[tuple[str, str, str, str, str, str]] = [
    ("parkinsons", "Parkinson's disease", "MONDO:0005180", "D010300", "Parkinsons_Disease.yaml", "exact"),
    ("alzheimers", "Alzheimer's disease", "MONDO:0004975", "D000544", "Alzheimer_Disease.yaml", "exact"),
    ("type_2_diabetes", "Type 2 diabetes", "MONDO:0005148", "D003924", "Type_2_Diabetes_Mellitus.yaml", "exact"),
    ("type_1_diabetes", "Type 1 diabetes", "MONDO:0005147", "D003922", "Type_I_Diabetes.yaml", "exact"),
    ("rheumatoid_arthritis", "Rheumatoid arthritis", "MONDO:0008383", "D001172", "Rheumatoid_Arthritis.yaml", "exact"),
    ("multiple_sclerosis", "Multiple sclerosis", "MONDO:0005301", "D009103", "Multiple_Sclerosis.yaml", "exact"),
    ("asthma", "Asthma", "MONDO:0004979", "D001249", "Asthma.yaml", "exact"),
    (
        "coronary_artery_disease",
        "Coronary artery disease",
        "MONDO:0005010",
        "D003324",
        "Coronary_Artery_Disease.yaml",
        "subtype",
    ),
    ("tuberculosis", "Tuberculosis", "MONDO:0018076", "D014376", "Tuberculosis.yaml", "exact"),
    (
        "colorectal_cancer",
        "Colorectal cancer",
        "MONDO:0005575",
        "D015179",
        "Colon_Adenocarcinoma.yaml",
        "subtype",
    ),
]

# Small diseases with no DisMech file of their own whose steps come from a subtype's file (G3.12b), as CAD's and
# colorectal cancer's do. Checked at build time: the file's disease must be a MONDO descendant of the disease. HIV
# (AIDS) and poliomyelitis (paralytic poliomyelitis) used this until D3 swapped them off the small list.
SMALL_DISMECH_SUBTYPES: dict[str, str] = {}

# Diseases named in A-level biology (AQA 7402 / OCR A H420), excluding the 6
# already in LARGE_DISEASES (type 1 & 2 diabetes, asthma, CAD, TB, colorectal cancer).
ALEVEL_DISEASES: list[tuple[str, str, str]] = [
    ("malaria", "Malaria", "MONDO:0005136"),
    ("cystic_fibrosis", "Cystic fibrosis", "MONDO:0009061"),
    ("sickle_cell_disease", "Sickle cell disease", "MONDO:0011382"),
    ("hemophilia_a", "Hemophilia A", "MONDO:0010602"),
    ("phenylketonuria", "Phenylketonuria", "MONDO:0009861"),
    ("huntington_disease", "Huntington disease", "MONDO:0007739"),
    ("red_green_color_blindness", "Red-green color blindness", "MONDO:0010564"),
    ("lactose_intolerance", "Lactose intolerance", "MONDO:0100345"),
    ("copd", "Chronic obstructive pulmonary disease", "MONDO:0005002"),
    ("tay_sachs_disease", "Tay-Sachs disease", "MONDO:0010100"),
    ("duchenne_muscular_dystrophy", "Duchenne muscular dystrophy", "MONDO:0010679"),
    ("down_syndrome", "Down syndrome", "MONDO:0008608"),
]

# D3 (Dan, 2026-12-13): A-level diseases taken off the small list because they can never have all four checklists.
# Each is replaced by the next single-gene disease with a DisMech file whose four checklists are all imported.
ALEVEL_SWAPPED_OUT: dict[str, tuple[str, str, str]] = {
    "cholera": ("Cholera", "MONDO:0015766", "an infection: no Mendelian gene, and no Open Targets record"),
    "hiv_infectious_disease": ("HIV infectious disease", "MONDO:0005109", "an infection: no gene at the 0.7 cut"),
    "pulmonary_fibrosis": ("Pulmonary fibrosis", "MONDO:0002771", "no DisMech file for it or a MONDO subtype"),
    "pulmonary_emphysema": ("Pulmonary emphysema", "MONDO:0004849", "no DisMech file for it or a MONDO subtype"),
    "atherosclerosis": ("Atherosclerosis", "MONDO:0005311", "no DisMech file and no HPO or DisMech symptoms"),
    "influenza": ("Influenza", "MONDO:0005812", "an infection: no gene at the 0.7 cut"),
    "measles": ("Measles", "MONDO:0004619", "an infection: no gene at the 0.7 cut"),
    "poliomyelitis": ("Poliomyelitis", "MONDO:0017373", "an infection: no gene at the 0.7 cut"),
}


def fetch_to_cache(url: str, path: Path, refresh: bool = False) -> Path:
    path.parent.mkdir(parents=True, exist_ok=True)
    if path.exists() and not refresh:
        return path
    req = urllib.request.Request(url, headers={"User-Agent": "BioLean/0.1 (G3.1 disease lists)"})
    # Download to a temporary file so an interrupted run never leaves a partial cache entry.
    tmp_path = path.with_name(path.name + ".tmp")
    with urllib.request.urlopen(req, timeout=120) as resp, tmp_path.open("wb") as out:
        while True:
            chunk = resp.read(1024 * 256)
            if not chunk:
                break
            out.write(chunk)
    tmp_path.replace(path)
    return path


def cache_date(path: Path) -> str:
    """UTC date a cached file was downloaded (its modification time)."""
    return datetime.fromtimestamp(path.stat().st_mtime, tz=timezone.utc).strftime("%Y-%m-%d")


def norm_key(text: str) -> str:
    return re.sub(r"[^a-z0-9]+", "", text.lower())


def slugify(text: str) -> str:
    s = re.sub(r"[^a-z0-9]+", "_", text.lower()).strip("_")
    return re.sub(r"_+", "_", s)


def parse_mondo_obo(path: Path) -> tuple[dict[str, dict[str, Any]], dict[str, set[str]]]:
    terms: dict[str, dict[str, Any]] = {}
    children: dict[str, set[str]] = defaultdict(set)
    cur: dict[str, Any] | None = None
    with path.open(encoding="utf-8") as f:
        for raw in f:
            line = raw.rstrip("\n")
            if line == "[Term]":
                cur = {
                    "id": None,
                    "name": "",
                    "xrefs": set(),
                    "exact_xrefs": set(),
                    "is_a": [],
                    "obsolete": False,
                }
            elif line == "":
                if cur and cur["id"] and not cur["obsolete"]:
                    terms[cur["id"]] = cur
                    for parent in cur["is_a"]:
                        children[parent].add(cur["id"])
                cur = None
            elif cur is not None:
                if line.startswith("id: MONDO:"):
                    cur["id"] = line.split()[1]
                elif line.startswith("name: "):
                    cur["name"] = line[6:]
                elif line.startswith("is_obsolete: true"):
                    cur["obsolete"] = True
                elif line.startswith("is_a: MONDO:"):
                    cur["is_a"].append(line.split()[1])
                elif line.startswith("xref: "):
                    xref = line[6:].split()[0]
                    cur["xrefs"].add(xref)
                    if "MONDO:equivalentTo" in line:
                        cur["exact_xrefs"].add(xref)
    return terms, children


def parse_hpo_labels(path: Path) -> dict[str, str]:
    labels: dict[str, str] = {}
    cur_id: str | None = None
    cur_name: str | None = None
    with path.open(encoding="utf-8") as f:
        for raw in f:
            line = raw.rstrip("\n")
            if line == "[Term]":
                cur_id = None
                cur_name = None
            elif line == "":
                if cur_id and cur_name:
                    labels[cur_id] = cur_name
                cur_id = None
                cur_name = None
            elif line.startswith("id: HP:"):
                cur_id = line.split()[1]
            elif line.startswith("name: "):
                cur_name = line[6:]
    if cur_id and cur_name:
        labels[cur_id] = cur_name
    return labels


def get_descendants(root: str, children: dict[str, set[str]]) -> set[str]:
    seen = {root}
    stack = [root]
    while stack:
        node = stack.pop()
        for child in children.get(node, ()):
            if child not in seen:
                seen.add(child)
                stack.append(child)
    return seen


def xrefs_to_hpo_db_ids(xrefs: set[str]) -> set[str]:
    keys: set[str] = set()
    for x in xrefs:
        if x.startswith("OMIM:") or x.startswith("DECIPHER:"):
            keys.add(x)
        elif x.startswith("Orphanet:"):
            keys.add("ORPHA:" + x.split(":", 1)[1])
    return keys


def parse_hpoa(path: Path) -> tuple[dict[str, list[dict[str, str]]], str]:
    by_db: dict[str, list[dict[str, str]]] = defaultdict(list)
    version = HPO_VERSION
    with path.open(encoding="utf-8") as f:
        for raw in f:
            if raw.startswith("#version:"):
                version = raw.split(":", 1)[1].strip()
                continue
            if raw.startswith("#") or raw.startswith("database_id\t"):
                continue
            parts = raw.rstrip("\n").split("\t")
            if len(parts) < 12:
                continue
            # Phenotype-aspect rows only, excluding negated ("NOT") annotations.
            if parts[10] != "P" or parts[2] == "NOT":
                continue
            by_db[parts[0]].append(
                {
                    "database_id": parts[0],
                    "disease_name": parts[1],
                    "qualifier": parts[2],
                    "hpo_id": parts[3],
                    "reference": parts[4],
                    "evidence": parts[5],
                    "onset": parts[6],
                    "frequency": parts[7],
                }
            )
    return by_db, version


def parse_gencc(path: Path) -> dict[str, list[dict[str, str]]]:
    by_mondo: dict[str, list[dict[str, str]]] = defaultdict(list)
    with path.open(encoding="utf-8") as f:
        for row in csv.DictReader(f, delimiter="\t"):
            cls = row.get("classification_title", "").strip()
            if cls not in VALID_GENE_CLASSES:
                continue
            curie = row.get("disease_curie", "").strip()
            if not curie.startswith("MONDO:"):
                continue
            by_mondo[curie].append(
                {
                    "gene_symbol": row.get("gene_symbol", "").strip(),
                    "hgnc_id": row.get("gene_curie", "").strip(),
                    "mondo_id": curie,
                    "disease_title": row.get("disease_title", "").strip(),
                    "classification": cls,
                    "moi": row.get("moi_title", "").strip(),
                    "source": "GenCC",
                    "submitter": row.get("submitter_title", "").strip(),
                }
            )
    return by_mondo


def parse_clingen(path: Path) -> tuple[dict[str, list[dict[str, str]]], str]:
    by_mondo: dict[str, list[dict[str, str]]] = defaultdict(list)
    file_date = ""
    with path.open(encoding="utf-8") as f:
        lines = f.readlines()
    header_idx = None
    for idx, line in enumerate(lines):
        if "FILE CREATED:" in line:
            m = re.search(r"FILE CREATED:\s*([0-9-]+)", line)
            if m:
                file_date = m.group(1)
        if line.startswith('"GENE SYMBOL"') or line.startswith("GENE SYMBOL"):
            header_idx = idx
            break
    if header_idx is None:
        return by_mondo, file_date
    for row in csv.DictReader(lines[header_idx:]):
        cls = (row.get("CLASSIFICATION") or "").strip()
        if cls not in VALID_GENE_CLASSES:
            continue
        curie = (row.get("DISEASE ID (MONDO)") or "").strip()
        if not curie.startswith("MONDO:"):
            continue
        by_mondo[curie].append(
            {
                "gene_symbol": (row.get("GENE SYMBOL") or "").strip(),
                "hgnc_id": (row.get("GENE ID (HGNC)") or "").strip(),
                "mondo_id": curie,
                "disease_title": (row.get("DISEASE LABEL") or "").strip(),
                "classification": cls,
                "moi": (row.get("MOI") or "").strip(),
                "source": "ClinGen",
                "submitter": (row.get("GCEP") or "ClinGen").strip(),
            }
        )
    return by_mondo, file_date


def fetch_chembl_approved_drugs(
    mesh_id: str, cache_dir: Path, refresh: bool
) -> list[dict[str, Any]]:
    cache_path = cache_dir / "chembl" / f"indications_{mesh_id}.json"
    if cache_path.exists() and not refresh:
        return json.loads(cache_path.read_text(encoding="utf-8"))
    results: list[dict[str, Any]] = []
    offset = 0
    limit = 500
    while True:
        url = (
            f"{CHEMBL_API_BASE}/drug_indication.json"
            f"?mesh_id={urllib.parse.quote(mesh_id)}&max_phase_for_ind=4"
            f"&limit={limit}&offset={offset}"
        )
        req = urllib.request.Request(url, headers={"User-Agent": "BioLean/0.1 (G3.1)"})
        with urllib.request.urlopen(req, timeout=30) as resp:
            payload = json.loads(resp.read().decode("utf-8"))
        batch = payload.get("drug_indications", [])
        results.extend(batch)
        if not payload.get("page_meta", {}).get("next"):
            break
        offset += limit
    cache_path.parent.mkdir(parents=True, exist_ok=True)
    cache_path.write_text(json.dumps(results, indent=2) + "\n", encoding="utf-8")
    return results


def fetch_chembl_molecule_names(
    chembl_ids: list[str], cache_dir: Path, refresh: bool
) -> dict[str, str]:
    cache_path = cache_dir / "chembl" / "molecule_names.json"
    names: dict[str, str] = {}
    if cache_path.exists() and not refresh:
        names = json.loads(cache_path.read_text(encoding="utf-8"))
    missing = sorted(cid for cid in set(chembl_ids) if cid and cid not in names)
    batch_size = 50
    for i in range(0, len(missing), batch_size):
        chunk = missing[i : i + batch_size]
        joined = ",".join(chunk)
        url = (
            f"{CHEMBL_API_BASE}/molecule.json"
            f"?molecule_chembl_id__in={urllib.parse.quote(joined)}&limit=100"
        )
        req = urllib.request.Request(url, headers={"User-Agent": "BioLean/0.1 (G3.1)"})
        with urllib.request.urlopen(req, timeout=30) as resp:
            payload = json.loads(resp.read().decode("utf-8"))
        for mol in payload.get("molecules", []):
            cid = mol.get("molecule_chembl_id")
            if cid:
                names[cid] = mol.get("pref_name") or cid
        for cid in chunk:
            names.setdefault(cid, cid)
    cache_path.parent.mkdir(parents=True, exist_ok=True)
    cache_path.write_text(json.dumps(names, indent=2, sort_keys=True) + "\n", encoding="utf-8")
    return names


def ot_graphql(query: str, variables: dict[str, Any]) -> dict[str, Any]:
    body = json.dumps({"query": query, "variables": variables}).encode("utf-8")
    req = urllib.request.Request(
        OT_GRAPHQL_URL,
        data=body,
        headers={"Content-Type": "application/json", "User-Agent": "BioLean/0.1 (G3.1b)"},
    )
    with urllib.request.urlopen(req, timeout=120) as resp:
        payload = json.loads(resp.read().decode("utf-8"))
    if payload.get("errors"):
        raise RuntimeError(f"Open Targets GraphQL error: {payload['errors']}")
    return payload["data"]


OT_ASSOC_QUERY = """
query($id: String!, $index: Int!, $size: Int!) {
  disease(efoId: $id) {
    id
    name
    dbXRefs
    associatedTargets(
      page: {index: $index, size: $size}
      orderByScore: "genetic_association"
      enableIndirect: true
    ) {
      count
      rows {
        score
        target { id approvedSymbol dbXrefs { id source } }
        datatypeScores { id score }
      }
    }
  }
}
"""


def check_opentargets_version(meta: dict[str, Any]) -> str:
    dv = meta["dataVersion"]
    version = f"{dv['year']}.{dv['month']}"
    if version != OT_EXPECTED_DATA_VERSION:
        raise RuntimeError(
            f"Open Targets data version {version} != pinned {OT_EXPECTED_DATA_VERSION}; "
            "check the overrides and cut, then update OT_EXPECTED_DATA_VERSION."
        )
    return version


def live_opentargets_meta() -> dict[str, Any]:
    return ot_graphql("{ meta { dataVersion { year month } } }", {})["meta"]


def fetch_opentargets_version(cache_dir: Path, refresh: bool) -> str:
    cache_path = cache_dir / "opentargets" / "meta.json"
    if cache_path.exists() and not refresh:
        meta = json.loads(cache_path.read_text(encoding="utf-8"))
    else:
        meta = live_opentargets_meta()
        cache_path.parent.mkdir(parents=True, exist_ok=True)
        cache_path.write_text(json.dumps(meta, indent=2) + "\n", encoding="utf-8")
    return check_opentargets_version(meta)


def fetch_opentargets_genetic_targets(
    mondo_id: str, cache_dir: Path, refresh: bool
) -> dict[str, Any]:
    """Targets of a disease ordered by genetic_association score, down to OT_GENETIC_CUT."""
    ot_id = OT_DISEASE_ID_OVERRIDES.get(mondo_id, mondo_id.replace(":", "_"))
    cache_path = cache_dir / "opentargets" / f"genetic_{ot_id}.json"
    if cache_path.exists() and not refresh:
        cached = json.loads(cache_path.read_text(encoding="utf-8"))
        if cached.get("data_version") != OT_EXPECTED_DATA_VERSION:
            raise RuntimeError(
                f"{cache_path} holds Open Targets {cached.get('data_version')}, not the pinned "
                f"{OT_EXPECTED_DATA_VERSION}; rerun with --refresh."
            )
        return cached
    # The endpoint is unversioned: check the live release before every download.
    data_version = check_opentargets_version(live_opentargets_meta())
    rows: list[dict[str, Any]] = []
    disease: dict[str, Any] | None = None
    index, size = 0, 200
    while True:
        disease = ot_graphql(OT_ASSOC_QUERY, {"id": ot_id, "index": index, "size": size})["disease"]
        if disease is None and ot_id in OT_DISEASE_ID_OVERRIDES.values():
            raise RuntimeError(f"Open Targets has no disease {ot_id} (for {mondo_id})")
        if disease is None:  # Open Targets leaves out some MONDO diseases (cholera): no genes from it
            disease = {"id": ot_id, "name": "", "associatedTargets": {"rows": []}}
        batch = disease["associatedTargets"]["rows"]
        rows.extend(batch)
        if not batch or genetic_score(batch[-1]) < OT_GENETIC_CUT:
            break
        index += 1
    if ot_id != mondo_id.replace(":", "_") and mondo_id not in (disease.get("dbXRefs") or []):
        raise RuntimeError(f"Open Targets {ot_id} does not cross-reference {mondo_id}")
    result = {
        "data_version": data_version,
        "ot_id": disease["id"],
        "name": disease["name"],
        "rows": [r for r in rows if genetic_score(r) >= OT_GENETIC_CUT],
    }
    cache_path.parent.mkdir(parents=True, exist_ok=True)
    cache_path.write_text(json.dumps(result, indent=2) + "\n", encoding="utf-8")
    return result


def genetic_score(row: dict[str, Any]) -> float:
    return next(
        (d["score"] for d in row.get("datatypeScores") or [] if d["id"] == "genetic_association"),
        0.0,
    )


def opentargets_gene_rows(
    ot: dict[str, Any], mondo_id: str, ot_version: str
) -> list[dict[str, Any]]:
    out: list[dict[str, Any]] = []
    for r in ot["rows"]:
        tgt = r["target"]
        hgnc = next(
            (x["id"] for x in tgt.get("dbXrefs") or [] if x["source"] == "HGNC"), ""
        )
        if hgnc and not hgnc.startswith("HGNC:"):
            hgnc = f"HGNC:{hgnc}"
        out.append(
            {
                "gene_symbol": tgt["approvedSymbol"],
                "hgnc_id": hgnc,
                "mondo_id": mondo_id,
                "disease_title": ot["name"],
                "match_scope": "exact" if ot["ot_id"] == mondo_id.replace(":", "_") else "xref",
                "classification": f"genetic_association >= {OT_GENETIC_CUT}",
                "moi": "",
                "sources": f"Open Targets {ot_version}",
                "submitters": f"{ot['ot_id']}; {tgt['id']}",
                "score": f"{genetic_score(r):.4f}",
            }
        )
    out.sort(key=lambda row: (-float(row["score"]), row["gene_symbol"]))
    return out


def dismech_symptom_rows(
    dm_doc: dict[str, Any], dismech_file: str, mondo_id: str, dm_mondo_id: str
) -> tuple[list[dict[str, Any]], list[str]]:
    """HPO-coded phenotypes from a DisMech file, one row each; also the names with no HPO term."""
    by_hpo: dict[str, dict[str, Any]] = {}
    unmapped: list[str] = []
    disease_name = ((dm_doc.get("disease_term") or {}).get("term") or {}).get("label", "")
    for ph in dm_doc.get("phenotypes") or []:
        if not isinstance(ph, dict):
            continue
        term = (ph.get("phenotype_term") or {}).get("term") or {}
        hpo_id = term.get("id", "")
        name = (ph.get("name") or "").strip()
        if not hpo_id.startswith("HP:"):
            unmapped.append(name)
            continue
        pmids = {
            ev["reference"]
            for ev in ph.get("evidence") or []
            if isinstance(ev, dict)
            and str(ev.get("reference", "")).startswith("PMID:")
            and ev.get("supports") == "SUPPORT"
        }
        freq = DISMECH_FREQUENCY_TO_HPO.get(str(ph.get("frequency") or ""), "")
        entry = by_hpo.setdefault(
            hpo_id,
            {"label": term.get("label", ""), "names": [], "freqs": set(), "pmids": set()},
        )
        entry["names"].append(name)
        entry["pmids"] |= pmids
        if freq:
            entry["freqs"].add(freq)
    rows = [
        {
            "hpo_id": hpo_id,
            "hpo_label": e["label"],
            "database_id": f"DisMech:{dismech_file}",
            "disease_name": disease_name,
            "match_scope": "exact" if dm_mondo_id == mondo_id else "subtype",
            "mondo_id": dm_mondo_id,
            # Two DisMech names on one HPO term: keep the more frequent (lower HP id).
            "frequency": min(e["freqs"]) if e["freqs"] else "",
            "onset": "",
            "evidence": "DisMech: " + "; ".join(e["names"]),
            "reference": "; ".join(sorted(e["pmids"])),
        }
        for hpo_id, e in sorted(by_hpo.items())
    ]
    return rows, unmapped


def write_tsv(path: Path, fieldnames: list[str], rows: list[dict[str, Any]]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", encoding="utf-8", newline="") as f:
        writer = csv.DictWriter(
            f, fieldnames=fieldnames, delimiter="\t", lineterminator="\n", extrasaction="ignore"
        )
        writer.writeheader()
        for row in rows:
            writer.writerow({k: "" if row.get(k) is None else str(row.get(k)) for k in fieldnames})


def format_term_list(items: Any) -> str:
    if not isinstance(items, list):
        return ""
    out: list[str] = []
    for item in items:
        if not isinstance(item, dict):
            continue
        term = item.get("term") or {}
        tid = term.get("id") or ""
        label = term.get("label") or item.get("preferred_term") or ""
        if tid and label:
            out.append(f"{tid}|{label}")
        elif tid:
            out.append(tid)
        elif label:
            out.append(label)
    return "; ".join(out)


def count_hpo_symptoms_for_mondo(
    mondo_id: str,
    terms: dict[str, dict[str, Any]],
    hpo_by_db: dict[str, list[dict[str, str]]],
) -> int:
    term = terms.get(mondo_id)
    if not term:
        return 0
    db_ids = xrefs_to_hpo_db_ids(term["exact_xrefs"])
    return len({r["hpo_id"] for db in db_ids for r in hpo_by_db.get(db, ())})


@dataclass
class Sources:
    """The parsed pinned imports one disease's checklists are built from."""

    cache_dir: Path
    refresh: bool
    mondo_terms: dict[str, dict[str, Any]]
    mondo_children: dict[str, set[str]]
    hpo_labels: dict[str, str]
    hpo_by_db: dict[str, list[dict[str, str]]]
    hpoa_version: str
    gencc_by_mondo: dict[str, list[dict[str, str]]]
    clingen_by_mondo: dict[str, list[dict[str, str]]]
    ot_version: str


def load_dismech(dismech_file: str, cache_dir: Path, refresh: bool) -> tuple[dict[str, Any], str]:
    """A DisMech YAML file at the pinned commit, and the MONDO id of its disease term."""
    dm_cache = cache_dir / "dismech_yaml" / dismech_file
    fetch_to_cache(f"{DISMECH_RAW_BASE}/{dismech_file}", dm_cache, refresh)
    dm_doc = yaml.safe_load(dm_cache.read_text(encoding="utf-8"))
    dm_term = (dm_doc.get("disease_term") or {}).get("term") or {}
    return dm_doc, dm_term.get("id", "")


def symptom_checklist(
    src: Sources, mondo_id: str, dm_doc: dict[str, Any] | None, dismech_file: str, dm_mondo_id: str
) -> tuple[list[dict[str, Any]], str, list[str]]:
    """HPO phenotype.hpoa rows for the disease and its MONDO subtypes; else the DisMech file's HPO-coded
    phenotypes (G3.1b). Returns the rows, their source, and DisMech phenotype names with no HPO term."""
    rows: list[dict[str, Any]] = []
    seen: set[tuple[str, str, str]] = set()
    for mid in sorted(get_descendants(mondo_id, src.mondo_children)):
        scope = "exact" if mid == mondo_id else "subtype"
        for db_id in sorted(xrefs_to_hpo_db_ids(src.mondo_terms[mid]["exact_xrefs"])):
            for rec in src.hpo_by_db.get(db_id, ()):
                key = (rec["hpo_id"], rec["database_id"], rec["reference"])
                if key in seen:
                    continue
                seen.add(key)
                rows.append(
                    {
                        "hpo_id": rec["hpo_id"],
                        "hpo_label": src.hpo_labels.get(rec["hpo_id"], ""),
                        "database_id": rec["database_id"],
                        "disease_name": rec["disease_name"],
                        "match_scope": scope,
                        "mondo_id": mid,
                        "frequency": rec["frequency"],
                        "onset": rec["onset"],
                        "evidence": rec["evidence"],
                        "reference": rec["reference"],
                    }
                )
    source, unmapped = "hpo", []
    if not rows and dm_doc is not None:
        rows, unmapped = dismech_symptom_rows(dm_doc, dismech_file, mondo_id, dm_mondo_id)
        source = "dismech"
    rows.sort(
        key=lambda r: (0 if r["match_scope"] == "exact" else 1, r["hpo_id"], r["database_id"], r["reference"])
    )
    return rows, source, unmapped


def gene_checklist(
    src: Sources, mondo_id: str, large: bool = False
) -> tuple[list[dict[str, Any]], str, dict[str, Any] | None]:
    """A small disease's genes are its GenCC and ClinGen Definitive or Strong genes (of it and its MONDO subtypes), else
    Open Targets genes at or above the genetic association cut (G3.1b). A large disease's are the Open Targets genes
    with the Mendelian ones marked, plus any Mendelian gene below the cut, marked too (D12). Every row's `mendelian`
    says the gene's best GenCC or ClinGen class, or is empty. Returns the rows, their source and the Open Targets
    answer."""
    gene_agg: dict[tuple[str, str], dict[str, Any]] = {}
    for mid in sorted(get_descendants(mondo_id, src.mondo_children)):
        scope = "exact" if mid == mondo_id else "subtype"
        for rec in src.gencc_by_mondo.get(mid, []) + src.clingen_by_mondo.get(mid, []):
            gsym = rec["gene_symbol"]
            if not gsym:
                continue
            entry = gene_agg.setdefault(
                (gsym, mid),
                {
                    "gene_symbol": gsym,
                    "hgnc_id": rec["hgnc_id"],
                    "mondo_id": mid,
                    "disease_title": rec["disease_title"],
                    "match_scope": scope,
                    "classifications": set(),
                    "mois": set(),
                    "sources": set(),
                    "submitters": set(),
                },
            )
            if not entry["hgnc_id"] and rec["hgnc_id"]:
                entry["hgnc_id"] = rec["hgnc_id"]
            entry["classifications"].add(rec["classification"])
            if rec["moi"]:
                entry["mois"].add(rec["moi"])
            entry["sources"].add(rec["source"])
            if rec["submitter"]:
                entry["submitters"].add(rec["submitter"])
    rows: list[dict[str, Any]] = [
        {
            "gene_symbol": e["gene_symbol"],
            "hgnc_id": e["hgnc_id"],
            "mondo_id": e["mondo_id"],
            "disease_title": e["disease_title"],
            "match_scope": e["match_scope"],
            "classification": "Definitive" if "Definitive" in e["classifications"] else "Strong",
            "moi": "; ".join(sorted(e["mois"])),
            "sources": "; ".join(sorted(e["sources"])),
            "submitters": "; ".join(sorted(e["submitters"])),
            "mendelian": "Definitive" if "Definitive" in e["classifications"] else "Strong",
        }
        for e in gene_agg.values()
    ]
    rows.sort(
        key=lambda r: (
            0 if r["match_scope"] == "exact" else 1,
            0 if r["classification"] == "Definitive" else 1,
            r["gene_symbol"],
            r["mondo_id"],
        )
    )
    if rows and not large:
        return rows, "gencc+clingen", None
    ot_disease = fetch_opentargets_genetic_targets(mondo_id, src.cache_dir, src.refresh)
    ot_rows = opentargets_gene_rows(ot_disease, mondo_id, src.ot_version)
    if not large:
        return ot_rows, "opentargets", ot_disease
    best: dict[str, str] = {}  # rows are sorted Definitive first
    for r in rows:
        best.setdefault(r["gene_symbol"], r["mendelian"])
    for r in ot_rows:
        r["mendelian"] = best.get(r["gene_symbol"], "")
    on_ot = {r["gene_symbol"] for r in ot_rows}
    below_cut = [r for r in rows if r["gene_symbol"] not in on_ot]
    return ot_rows + below_cut, "opentargets+mendelian" if rows else "opentargets", ot_disease


def treatment_checklist(
    indications: list[dict[str, Any]], chembl_names: dict[str, str]
) -> list[dict[str, Any]]:
    """One row per approved drug (ChEMBL indications, max_phase_for_ind=4), pooled over the disease's MeSH ids."""
    drug_agg: dict[str, dict[str, Any]] = {}
    for ind in indications:
        pid = ind.get("parent_molecule_chembl_id") or ind.get("molecule_chembl_id")
        if not pid or (pid, ind.get("mesh_id", "")) in CHEMBL_KNOWN_BAD_INDICATIONS:
            continue
        entry = drug_agg.setdefault(
            pid,
            {
                "parent_molecule_chembl_id": pid,
                "molecule_name": chembl_names.get(pid, pid),
                "max_phase_for_ind": str(ind.get("max_phase_for_ind", "4.0")),
                "mesh_ids": set(),
                "mesh_heading": ind.get("mesh_heading") or "",
                "efo_ids": set(),
                "ref_types": set(),
                "refs": set(),
            },
        )
        entry["mesh_ids"].add(f"MESH:{ind['mesh_id']}")
        if ind.get("efo_id"):
            entry["efo_ids"].add(ind["efo_id"])
        for ref in ind.get("indication_refs") or []:
            rt = ref.get("ref_type")
            rid = ref.get("ref_id")
            if rt:
                entry["ref_types"].add(rt)
            # Keep concise regulatory refs (skip long ClinicalTrials NCT / DailyMed UUID lists)
            if rt in {"ATC", "EMA", "FDA"} and rid:
                entry["refs"].add(f"{rt}:{rid}")
    rows = [
        {
            "parent_molecule_chembl_id": e["parent_molecule_chembl_id"],
            "molecule_name": e["molecule_name"],
            "max_phase_for_ind": e["max_phase_for_ind"],
            "mesh_id": "; ".join(sorted(e["mesh_ids"])),
            "mesh_heading": e["mesh_heading"],
            "efo_id": "; ".join(sorted(e["efo_ids"])),
            "ref_types": "; ".join(sorted(e["ref_types"])),
            "refs": "; ".join(sorted(e["refs"])),
        }
        for e in drug_agg.values()
    ]
    rows.sort(key=lambda r: (r["molecule_name"].lower(), r["parent_molecule_chembl_id"]))
    return rows


def fetch_chembl_mechanisms(chembl_id: str, cache_dir: Path, refresh: bool) -> list[dict[str, Any]]:
    """ChEMBL's mechanisms of a parent molecule, cached where `chembl_mechanisms.py` caches them."""
    cache_path = cache_dir / "chembl" / "mechanism" / f"{chembl_id}.json"
    if not cache_path.exists() or refresh:
        url = f"{CHEMBL_API_BASE}/mechanism.json?parent_molecule_chembl_id={chembl_id}&limit=200"
        req = urllib.request.Request(url, headers={"User-Agent": "BioLean/0.1 (G3.1)"})
        with urllib.request.urlopen(req, timeout=60) as resp:
            payload = json.loads(resp.read().decode("utf-8"))
        cache_path.parent.mkdir(parents=True, exist_ok=True)
        cache_path.write_text(json.dumps(payload) + "\n", encoding="utf-8")
    return json.loads(cache_path.read_text(encoding="utf-8"))["mechanisms"]


def dropped_entry(rule: str, decision: str, kept: list[dict[str, Any]], dropped: list[dict[str, Any]],
                  key: str, label: str, why: dict[str, str] | None = None) -> dict[str, Any]:  # fmt: skip
    """What a rule took off a checklist: the items no kept row still carries, and the rows removed."""
    kept_keys = {r[key] for r in kept}
    gone = {r[key]: r[label] for r in dropped if r[key] not in kept_keys}
    entry: dict[str, Any] = {
        "rule": rule,
        "decision": decision,
        "count": len(gone),
        "rows": len(dropped),
        "items": [f"{k} {v}".strip() for k, v in sorted(gone.items())],
    }
    if why:
        entry["because"] = dict(sorted(why.items()))
    return entry


def own_syndrome_subtypes(src: Sources, mondo_id: str) -> dict[str, str]:
    """The disease's own-syndrome subtypes (OWN_SYNDROME_SUBTYPES) and their MONDO descendants, each with its reason."""
    subtypes = get_descendants(mondo_id, src.mondo_children) - {mondo_id}
    out: dict[str, str] = {}
    for sub, reason in OWN_SYNDROME_SUBTYPES.get(mondo_id, {}).items():
        assert sub in subtypes, f"{sub} is not a MONDO subtype of {mondo_id}"
        for d in get_descendants(sub, src.mondo_children):
            out.setdefault(d, f"{sub} {reason}")
    return out


def drop_own_syndrome_symptoms(
    rows: list[dict[str, Any]], excluded: dict[str, str]
) -> tuple[list[dict[str, Any]], dict[str, Any]]:
    """D4, D6: drop a symptom annotated only to subtypes that are their own syndrome. A symptom that any other subtype
    (or the disease) carries keeps all its rows, so its frequency still counts the syndromes' annotations: dropping
    only their rows would push 6 joined Parkinson's features (Lewy bodies, cognitive impairment, ...) below g3.py's
    frequency filter, where only a young-onset row says "occasional"."""
    shared = {r["hpo_id"] for r in rows if r["mondo_id"] not in excluded}
    kept = [r for r in rows if r["hpo_id"] in shared]
    dropped = [r for r in rows if r["hpo_id"] not in shared]
    why = {m: excluded[m] for m in {r["mondo_id"] for r in dropped}}
    return kept, dropped_entry(RULE_OWN_SYNDROME, "D4, D6", kept, dropped, "hpo_id", "hpo_label", why)


def drop_diagnostic_agents(
    rows: list[dict[str, Any]], mechanisms: dict[str, list[dict[str, Any]]]
) -> tuple[list[dict[str, Any]], dict[str, Any]]:
    """D13: drop a drug whose ChEMBL mechanisms are all "Diagnostic agent" (an imaging agent acts on no step)."""

    def diagnostic(cid: str) -> bool:
        moas = {m.get("mechanism_of_action") or "" for m in mechanisms.get(cid, [])}
        return moas == {CHEMBL_DIAGNOSTIC_MECHANISM}

    kept = [r for r in rows if not diagnostic(r["parent_molecule_chembl_id"])]
    dropped = [r for r in rows if diagnostic(r["parent_molecule_chembl_id"])]
    entry = dropped_entry(RULE_DIAGNOSTIC_AGENT, "D13", kept, dropped, "parent_molecule_chembl_id", "molecule_name")
    return kept, entry


def drop_dailymed_only_drugs(rows: list[dict[str, Any]]) -> tuple[list[dict[str, Any]], dict[str, Any]]:
    """D6: drop a drug whose only indication reference is a DailyMed label (no trial, agency, ATC or USAN record)."""
    kept = [r for r in rows if r["ref_types"] != "DailyMed"]
    dropped = [r for r in rows if r["ref_types"] == "DailyMed"]
    entry = dropped_entry(RULE_DAILYMED_ONLY, "D6", kept, dropped, "parent_molecule_chembl_id", "molecule_name")
    return kept, entry


def step_checklist(dm_doc: dict[str, Any] | None, dismech_file: str, dismech_match: str) -> list[dict[str, Any]]:
    """One row per DisMech pathophysiology entry, in file order."""
    rows: list[dict[str, Any]] = []
    for idx, step in enumerate((dm_doc or {}).get("pathophysiology") or [], start=1):
        if not isinstance(step, dict):
            continue
        downstream = [
            d.get("target", "") for d in (step.get("downstream") or []) if isinstance(d, dict) and d.get("target")
        ]
        rows.append(
            {
                "step_index": idx,
                "name": (step.get("name") or "").strip(),
                "biological_scale": (step.get("biological_scale") or "").strip(),
                "cell_types": format_term_list(step.get("cell_types")),
                "locations": format_term_list(step.get("locations")),
                "biological_processes": format_term_list(step.get("biological_processes")),
                "downstream_targets": "; ".join(downstream),
                "dismech_file": dismech_file,
                "dismech_match": dismech_match,
            }
        )
    return rows


SYMPTOM_COLUMNS = ["hpo_id", "hpo_label", "database_id", "disease_name", "match_scope", "mondo_id", "frequency",
                   "onset", "evidence", "reference"]  # fmt: skip
GENE_COLUMNS = ["gene_symbol", "hgnc_id", "mondo_id", "disease_title", "match_scope", "classification", "moi",
                "sources", "submitters", "score", "mendelian"]  # fmt: skip
TREATMENT_COLUMNS = ["parent_molecule_chembl_id", "molecule_name", "max_phase_for_ind", "mesh_id", "mesh_heading",
                     "efo_id", "ref_types", "refs"]  # fmt: skip
STEP_COLUMNS = ["step_index", "name", "biological_scale", "cell_types", "locations", "biological_processes",
                "downstream_targets", "dismech_file", "dismech_match"]  # fmt: skip


def write_disease_checklists(
    src: Sources,
    out_dir: Path,
    slug: str,
    display_name: str,
    mondo_id: str,
    dismech_file: str,
    dismech_match: str,
    indications: list[dict[str, Any]],
    chembl_names: dict[str, str],
    large: bool = False,
    write: bool = True,
) -> dict[str, Any]:
    """Write a disease's four checklists to `checklists/<slug>/` and return its manifest entry.

    `dismech_file` may be empty (no DisMech file for the disease or a MONDO subtype): the steps checklist is then
    empty and says so, and symptoms have no DisMech fallback. With `write` false nothing is written (D3's check that a
    candidate small disease has all four checklists).
    """
    dm_doc, dm_mondo_id = load_dismech(dismech_file, src.cache_dir, src.refresh) if dismech_file else (None, "")
    chk_dir = out_dir / "checklists" / slug

    def entry(
        kind: str, rows: list[dict[str, Any]], unique_col: str, source: str, dropped: list[dict[str, Any]] = ()
    ) -> dict[str, Any]:
        path = chk_dir / f"{kind}.tsv"
        if write:
            write_tsv(path, CHECKLIST_COLUMNS[kind], rows)
        out = {
            "path": str(path.relative_to(REPO_ROOT)),
            "status": "imported" if rows else "no_good_import",
            "row_count": len(rows),
            "unique_item_count": len({r[unique_col] for r in rows}),
            "source": source,
        }
        if any(d["rows"] for d in dropped):
            out["dropped"] = [d for d in dropped if d["rows"]]
        return out

    symptom_rows, symptom_source, dm_unmapped = symptom_checklist(src, mondo_id, dm_doc, dismech_file, dm_mondo_id)
    symptom_rows, own_syndrome = drop_own_syndrome_symptoms(symptom_rows, own_syndrome_subtypes(src, mondo_id))
    sym_entry = entry("symptoms", symptom_rows, "hpo_id", symptom_source, [own_syndrome])
    if symptom_source == "dismech":
        sym_entry["note"] = (
            f"HPO phenotype.hpoa ({src.hpoa_version}) has no rows for {mondo_id} or its MONDO "
            f"descendants, so symptoms are the HPO-coded phenotypes of DisMech {dismech_file}"
            + (
                f"; DisMech phenotypes without an HPO term left out: {', '.join(dm_unmapped)}"
                if dm_unmapped
                else ""
            )
            + "."
        )
    if not symptom_rows:
        sym_entry["note"] = (
            f"No phenotype-aspect rows in HPO phenotype.hpoa ({src.hpoa_version}) for "
            f"{mondo_id} or its MONDO descendants; HPO annotates OMIM/ORPHA/DECIPHER "
            "rare/Mendelian diseases rather than common complex or infectious diseases."
            + ("" if dismech_file else " No DisMech file to fall back on.")
        )

    gene_rows, gene_source, ot_disease = gene_checklist(src, mondo_id, large)
    gene_entry = entry("genes", gene_rows, "gene_symbol", gene_source)
    if large:
        on_ot = {r["gene_symbol"] for r in gene_rows if r.get("score")}
        gene_entry["mendelian_count"] = len({r["gene_symbol"] for r in gene_rows if r["mendelian"]})
        gene_entry["mendelian_below_cut"] = sorted({r["gene_symbol"] for r in gene_rows if not r.get("score")})
        gene_entry["note"] = (
            f"Open Targets {src.ot_version} targets of {ot_disease['ot_id']} ({ot_disease['name']}, indirect evidence "
            f"included) with genetic_association score >= {OT_GENETIC_CUT} ({len(on_ot)} genes), for every large "
            f"disease (D12). Column `mendelian` marks the GenCC or ClinGen Definitive or Strong genes of {mondo_id} "
            "and its MONDO descendants; those below the cut are kept too, with no score."
            + ("" if gene_rows else " Open Targets has no target at or above the cut, and there is no Mendelian gene.")
        )
    elif ot_disease is not None:
        gene_entry["opentargets_id"] = ot_disease["ot_id"]
        gene_entry["note"] = (
            f"No Definitive or Strong Mendelian gene-disease validity records in GenCC "
            f"or ClinGen for {mondo_id} or its MONDO descendants, so genes are Open Targets {src.ot_version} "
            f"targets of {ot_disease['ot_id']} ({ot_disease['name']}, indirect evidence included) "
            f"with genetic_association score >= {OT_GENETIC_CUT}."
        )
        if not ot_disease["name"]:
            gene_entry["note"] = (
                f"No Definitive or Strong Mendelian gene-disease validity records in GenCC or ClinGen for {mondo_id} "
                f"or its MONDO descendants, and Open Targets {src.ot_version} has no disease {ot_disease['ot_id']}."
            )
        elif not gene_rows:
            gene_entry["note"] += " Open Targets has no target at or above the cut either."

    treatment_rows = treatment_checklist(indications, chembl_names)
    mechanisms = {
        r["parent_molecule_chembl_id"]: fetch_chembl_mechanisms(r["parent_molecule_chembl_id"], src.cache_dir, src.refresh)
        for r in treatment_rows
    }
    treatment_rows, diagnostic = drop_diagnostic_agents(treatment_rows, mechanisms)
    treatment_rows, dailymed = drop_dailymed_only_drugs(treatment_rows)
    treat_entry = entry("treatments", treatment_rows, "parent_molecule_chembl_id", "chembl", [diagnostic, dailymed])

    step_rows = step_checklist(dm_doc, dismech_file, dismech_match)
    step_entry = entry("steps", step_rows, "step_index", "dismech")
    if dismech_file:
        step_entry |= {"dismech_file": dismech_file, "dismech_match": dismech_match}
    if dismech_match == "subtype":
        step_entry["note"] = (
            f"DisMech has no exact file for {mondo_id}; imported closest DisMech subtype "
            f"{dismech_file} ({dm_mondo_id})."
        )
    if not dismech_file:
        step_entry["note"] = (
            f"DisMech (commit {DISMECH_COMMIT[:7]}) has no file named for {mondo_id}, and no subtype's file is "
            "named for it in SMALL_DISMECH_SUBTYPES (scripts/diseases/build_disease_data.py)."
        )

    return {
        "name": display_name,
        "mondo_id": mondo_id,
        "symptoms": sym_entry,
        "genes": gene_entry,
        "treatments": treat_entry,
        "steps": step_entry,
    }


CHECKLIST_COLUMNS = {
    "symptoms": SYMPTOM_COLUMNS,
    "genes": GENE_COLUMNS,
    "treatments": TREATMENT_COLUMNS,
    "steps": STEP_COLUMNS,
}


def build_all(cache_dir: Path, out_dir: Path, refresh: bool = False) -> dict[str, Any]:
    out_dir = out_dir.resolve()
    try:
        out_dir.relative_to(REPO_ROOT)
    except ValueError as exc:
        raise ValueError(f"--out-dir must be inside the repository ({REPO_ROOT})") from exc
    print("1. Fetching / loading pinned reference datasets...")
    mondo_path = fetch_to_cache(MONDO_OBO_URL, cache_dir / "mondo.obo", refresh)
    hpoa_path = fetch_to_cache(HPO_HPOA_URL, cache_dir / "phenotype.hpoa", refresh)
    hpo_obo_path = fetch_to_cache(HPO_OBO_URL, cache_dir / "hp-base.obo", refresh)
    gencc_path = fetch_to_cache(GENCC_URL, cache_dir / "gencc_submissions.tsv", refresh)
    clingen_path = fetch_to_cache(CLINGEN_URL, cache_dir / "clingen_gene_validity.csv", refresh)
    dismech_tree_path = fetch_to_cache(DISMECH_TREE_URL, cache_dir / "dismech_tree.json", refresh)
    chembl_status_path = fetch_to_cache(
        CHEMBL_STATUS_URL, cache_dir / "chembl" / "status.json", refresh
    )

    chembl_status = json.loads(chembl_status_path.read_text(encoding="utf-8"))
    ot_version = fetch_opentargets_version(cache_dir, refresh)
    mondo_terms, mondo_children = parse_mondo_obo(mondo_path)
    hpo_labels = parse_hpo_labels(hpo_obo_path)
    hpo_by_db, hpoa_version = parse_hpoa(hpoa_path)
    gencc_by_mondo = parse_gencc(gencc_path)
    clingen_by_mondo, clingen_date = parse_clingen(clingen_path)
    src = Sources(
        cache_dir=cache_dir,
        refresh=refresh,
        mondo_terms=mondo_terms,
        mondo_children=mondo_children,
        hpo_labels=hpo_labels,
        hpo_by_db=hpo_by_db,
        hpoa_version=hpoa_version,
        gencc_by_mondo=gencc_by_mondo,
        clingen_by_mondo=clingen_by_mondo,
        ot_version=ot_version,
    )


    dismech_tree = json.loads(dismech_tree_path.read_text(encoding="utf-8"))["tree"]
    dismech_yamls = sorted(e["path"] for e in dismech_tree if e["path"].endswith(".yaml"))
    dismech_set = set(dismech_yamls)
    dismech_by_norm = {norm_key(y[:-5]): y for y in dismech_yamls}

    # Combine GenCC + ClinGen genes per MONDO ID for small disease selection
    all_valid_genes: dict[str, set[str]] = defaultdict(set)
    for mid, rows in gencc_by_mondo.items():
        for r in rows:
            if r["gene_symbol"]:
                all_valid_genes[mid].add(r["gene_symbol"])
    for mid, rows in clingen_by_mondo.items():
        for r in rows:
            if r["gene_symbol"]:
                all_valid_genes[mid].add(r["gene_symbol"])

    # 2. Build large.tsv and checklists for the 10 large diseases
    print("2. Building large.tsv and checklists for the 10 large diseases...")
    large_rows: list[dict[str, Any]] = []
    large_mondo_ids: set[str] = set()
    checklist_manifest: dict[str, Any] = {}

    # Pre-fetch ChEMBL indications for all 10 large diseases so we can batch-resolve molecule names
    chembl_indications_by_slug: dict[str, list[dict[str, Any]]] = {}
    all_parent_chembl_ids: list[str] = []
    for slug, _name, _mid, mesh_id, _dm_file, _dm_match in LARGE_DISEASES:
        inds = fetch_chembl_approved_drugs(mesh_id, cache_dir, refresh)
        chembl_indications_by_slug[slug] = inds
        for ind in inds:
            pid = ind.get("parent_molecule_chembl_id") or ind.get("molecule_chembl_id")
            if pid:
                all_parent_chembl_ids.append(pid)
    chembl_names = fetch_chembl_molecule_names(all_parent_chembl_ids, cache_dir, refresh)

    for slug, display_name, mondo_id, mesh_id, dismech_file, dismech_match in LARGE_DISEASES:
        assert mondo_id in mondo_terms, f"MONDO ID not found: {mondo_id}"
        assert dismech_file in dismech_set, f"DisMech file not found: {dismech_file}"
        large_mondo_ids.add(mondo_id)
        mondo_label = mondo_terms[mondo_id]["name"]

        _dm_doc, dm_mondo_id = load_dismech(dismech_file, cache_dir, refresh)

        large_rows.append(
            {
                "slug": slug,
                "name": display_name,
                "mondo_id": mondo_id,
                "mondo_label": mondo_label,
                "mesh_id": f"MESH:{mesh_id}",
                "dismech_file": dismech_file,
                "dismech_mondo_id": dm_mondo_id,
                "dismech_match": dismech_match,
            }
        )
        checklist_manifest[slug] = write_disease_checklists(
            src, out_dir, slug, display_name, mondo_id, dismech_file, dismech_match,
            chembl_indications_by_slug[slug], chembl_names, large=True,
        )  # fmt: skip

    large_path = out_dir / "large.tsv"
    write_tsv(
        large_path,
        [
            "slug",
            "name",
            "mondo_id",
            "mondo_label",
            "mesh_id",
            "dismech_file",
            "dismech_mondo_id",
            "dismech_match",
        ],
        large_rows,
    )

    # 3. Build small.tsv: 100 small diseases (50 IEI + 20 A-level + 30 single-gene DisMech)
    print("3. Building small.tsv (100 small diseases)...")
    used_mondo = set(large_mondo_ids)
    used_slugs = {r["slug"] for r in large_rows}
    small_rows: list[dict[str, Any]] = []

    def make_unique_slug(base: str, mondo_id: str) -> str:
        s = slugify(base)
        if s not in used_slugs:
            used_slugs.add(s)
            return s
        s2 = f"{s}_{mondo_id.split(':')[1]}"
        used_slugs.add(s2)
        return s2

    # 3a. 50 inborn errors of immunity (descendants of MONDO:0003778)
    iei_desc = sorted(get_descendants(IEI_ROOT_MONDO, mondo_children) - {IEI_ROOT_MONDO})
    iei_candidates: list[tuple[int, int, int, str, str, str, str]] = []
    for mid in iei_desc:
        if mid in used_mondo:
            continue
        label = mondo_terms[mid]["name"]
        dm = dismech_by_norm.get(norm_key(label), "")
        genes = sorted(all_valid_genes.get(mid, ()))
        hpo_cnt = count_hpo_symptoms_for_mondo(mid, mondo_terms, hpo_by_db)
        # Rank: has DisMech file first, then single-gene Definitive/Strong, then HPO richness
        iei_candidates.append(
            (
                0 if dm else 1,
                0 if len(genes) == 1 else 1,
                -hpo_cnt,
                mid,
                label,
                dm,
                genes[0] if len(genes) == 1 else "; ".join(genes),
            )
        )
    iei_candidates.sort()
    for _r0, _r1, neg_hpo, mid, label, dm, gene_str in iei_candidates[:50]:
        used_mondo.add(mid)
        small_rows.append(
            {
                "slug": make_unique_slug(label, mid),
                "name": label,
                "mondo_id": mid,
                "mondo_label": label,
                "category": "inborn_error_of_immunity",
                "dismech_file": dm,
                "causal_gene": gene_str,
                "hpo_symptom_count": -neg_hpo,
            }
        )

    # 3b. 20 A-level biology diseases
    for slug, display_name, mid in ALEVEL_DISEASES:
        assert mid in mondo_terms, f"A-level MONDO ID not found: {mid}"
        if mid in used_mondo:
            continue
        used_mondo.add(mid)
        used_slugs.add(slug)
        label = mondo_terms[mid]["name"]
        dm = dismech_by_norm.get(norm_key(label), "")
        genes = sorted(all_valid_genes.get(mid, ()))
        hpo_cnt = count_hpo_symptoms_for_mondo(mid, mondo_terms, hpo_by_db)
        small_rows.append(
            {
                "slug": slug,
                "name": display_name,
                "mondo_id": mid,
                "mondo_label": label,
                "category": "alevel",
                "dismech_file": dm,
                "causal_gene": genes[0] if len(genes) == 1 else "; ".join(genes),
                "hpo_symptom_count": hpo_cnt,
            }
        )

    # 3c. Single-gene diseases with a DisMech file to reach 100 small diseases total
    target_sg = 100 - len(small_rows)
    sg_candidates: list[tuple[int, int, str, str, str, str]] = []
    for mid, genes in sorted(all_valid_genes.items()):
        if mid in used_mondo or mid not in mondo_terms:
            continue
        if len(genes) != 1:
            continue
        label = mondo_terms[mid]["name"]
        dm = dismech_by_norm.get(norm_key(label), "")
        if not dm:
            continue
        in_clingen = 0 if mid in clingen_by_mondo else 1
        hpo_cnt = count_hpo_symptoms_for_mondo(mid, mondo_terms, hpo_by_db)
        sg_candidates.append((in_clingen, -hpo_cnt, mid, label, dm, next(iter(genes))))
    sg_candidates.sort()

    def disease_indications(mid: str) -> list[dict[str, Any]]:
        """ChEMBL approved indications for a disease's MeSH ids (MONDO equivalentTo xrefs), known-bad rows left out."""
        meshes = sorted(x for x in mondo_terms[mid]["exact_xrefs"] if x.startswith("MESH:"))
        inds = [ind for m in meshes for ind in fetch_chembl_approved_drugs(m.removeprefix("MESH:"), cache_dir, refresh)]
        return [
            ind for ind in inds
            if (ind.get("parent_molecule_chembl_id") or ind.get("molecule_chembl_id"), ind.get("mesh_id", ""))
            not in CHEMBL_KNOWN_BAD_INDICATIONS
        ]  # fmt: skip

    def has_all_four(mid: str, label: str, dm: str) -> bool:
        """D3: would the disease's four checklists all be imported (rules applied)?"""
        inds = disease_indications(mid)
        if not inds:
            return False
        names = fetch_chembl_molecule_names(
            [ind.get("parent_molecule_chembl_id") or ind.get("molecule_chembl_id") for ind in inds], cache_dir, refresh
        )
        e = write_disease_checklists(src, out_dir, "_candidate", label, mid, dm, "exact", inds, names, write=False)
        return all(e[k]["status"] == "imported" for k in CHECKLIST_COLUMNS)

    # The first single-gene diseases as before; then D3's replacements, the next ones with all four checklists.
    n_first = target_sg - len(ALEVEL_SWAPPED_OUT)
    picked = list(sg_candidates[:n_first])
    replacements: list[tuple[int, int, str, str, str, str]] = []
    for cand in sg_candidates[n_first:]:
        if len(replacements) == len(ALEVEL_SWAPPED_OUT):
            break
        if has_all_four(cand[2], cand[3], cand[4]):
            replacements.append(cand)
    assert len(replacements) == len(ALEVEL_SWAPPED_OUT), "too few single-gene diseases with all four checklists"
    slug_of: dict[str, str] = {}
    for _cg, neg_hpo, mid, label, dm, gene_sym in picked + replacements:
        used_mondo.add(mid)
        slug_of[mid] = make_unique_slug(label, mid)
        small_rows.append(
            {
                "slug": slug_of[mid],
                "name": label,
                "mondo_id": mid,
                "mondo_label": label,
                "category": "single_gene_dismech",
                "dismech_file": dm,
                "causal_gene": gene_sym,
                "hpo_symptom_count": -neg_hpo,
            }
        )
    swapped = [
        {"out": out_slug, "out_mondo_id": out_mid, "reason": reason, "in": slug_of[cand[2]], "in_mondo_id": cand[2]}
        for (out_slug, (_name, out_mid, reason)), cand in zip(ALEVEL_SWAPPED_OUT.items(), replacements)
    ]

    small_path = out_dir / "small.tsv"
    write_tsv(
        small_path,
        [
            "slug",
            "name",
            "mondo_id",
            "mondo_label",
            "category",
            "dismech_file",
            "causal_gene",
            "hpo_symptom_count",
        ],
        small_rows,
    )

    by_category: dict[str, int] = defaultdict(int)
    for r in small_rows:
        by_category[r["category"]] += 1

    # 3d. Checklists for the small diseases with an approved drug (G3.12b). Treatments are ChEMBL's approved
    # indications for the disease's MeSH ids (MONDO equivalentTo xrefs), as chembl_mechanisms.py imports them; steps
    # are the disease's DisMech file, else the file of its nearest MONDO subtype (as CAD and colorectal cancer use).
    print("3d. Building checklists for the small diseases with an approved drug...")
    small_indications: dict[str, list[dict[str, Any]]] = {}
    for r in small_rows:
        inds = disease_indications(r["mondo_id"])
        if inds:
            small_indications[r["slug"]] = inds
    small_names = fetch_chembl_molecule_names(
        [ind.get("parent_molecule_chembl_id") or ind.get("molecule_chembl_id") for v in small_indications.values()
         for ind in v],
        cache_dir,
        refresh,
    )  # fmt: skip
    for r in small_rows:
        if r["slug"] not in small_indications:
            continue
        dismech_file, dismech_match = r["dismech_file"], "exact" if r["dismech_file"] else ""
        if not dismech_file and r["slug"] in SMALL_DISMECH_SUBTYPES:
            dismech_file, dismech_match = SMALL_DISMECH_SUBTYPES[r["slug"]], "subtype"
            assert dismech_file in dismech_set, f"DisMech file not found: {dismech_file}"
            _dm_doc, dm_mondo_id = load_dismech(dismech_file, cache_dir, refresh)
            assert dm_mondo_id in get_descendants(r["mondo_id"], mondo_children) - {r["mondo_id"]}, (
                f"{dismech_file} ({dm_mondo_id}) is not a MONDO subtype of {r['mondo_id']}"
            )
        checklist_manifest[r["slug"]] = write_disease_checklists(
            src, out_dir, r["slug"], r["name"], r["mondo_id"], dismech_file, dismech_match,
            small_indications[r["slug"]], small_names,
        )  # fmt: skip
    print(f"   {len(small_indications)} of {len(small_rows)} small diseases have an approved drug")

    # 4. Write manifest.json
    print("4. Writing manifest.json...")
    generated_date = datetime.now(timezone.utc).strftime("%Y-%m-%d")
    manifest: dict[str, Any] = {
        "generated_date": generated_date,
        "script": "scripts/diseases/build_disease_data.py",
        "sources": {
            "mondo": {
                "name": "Mondo Disease Ontology",
                "version": MONDO_VERSION,
                "date": "2026-12-01",
                "url": MONDO_OBO_URL,
                "license": "CC BY 4.0",
            },
            "hpo": {
                "name": "Human Phenotype Ontology Annotations (phenotype.hpoa)",
                "version": hpoa_version,
                "date": "2026-12-09",
                "url": HPO_HPOA_URL,
                "ontology_url": HPO_OBO_URL,
                "license": "HPO License (attribution + version required)",
            },
            "gencc": {
                "name": "Gene Curation Coalition (GenCC) submissions export",
                "version": f"export-{cache_date(gencc_path)}",
                "date": cache_date(gencc_path),
                "url": GENCC_URL,
                "license": "CC0 1.0",
            },
            "clingen": {
                "name": "ClinGen Gene-Disease Validity",
                "version": f"export-{clingen_date or generated_date}",
                "date": clingen_date or generated_date,
                "url": CLINGEN_URL,
                "license": "CC0 1.0",
            },
            "chembl": {
                "name": "ChEMBL Drug Indications (max_phase_for_ind=4)",
                "excluded_known_bad": [
                    {"chembl_id": c, "mesh_id": f"MESH:{m}", "reason": r}
                    for (c, m), r in sorted(CHEMBL_KNOWN_BAD_INDICATIONS.items())
                ],
                "version": chembl_status.get("chembl_db_version", "ChEMBL_37"),
                "date": chembl_status.get("chembl_release_date", "2026-05-01"),
                "url": f"{CHEMBL_API_BASE}/drug_indication.json",
                "license": "CC BY-SA 3.0",
            },
            "opentargets": {
                "name": "Open Targets Platform (associatedTargets, genetic_association datatype)",
                "version": ot_version,
                "date": cache_date(cache_dir / "opentargets" / "meta.json"),
                "url": OT_GRAPHQL_URL,
                "cut": f"genetic_association >= {OT_GENETIC_CUT}",
                "license": "CC0 1.0",
            },
            "dismech": {
                "name": "Monarch DisMech disorder YAML models",
                "version": f"commit:{DISMECH_COMMIT[:7]}",
                "commit": DISMECH_COMMIT,
                "date": "2026-12-11",
                "url": f"https://github.com/monarch-initiative/dismech/tree/{DISMECH_COMMIT}/kb/disorders",
                "license": "CC BY 4.0 (web pages; bulk terms open per S2 survey)",
            },
        },
        "lists": {
            "large": {
                "path": str(large_path.relative_to(REPO_ROOT)),
                "count": len(large_rows),
                "with_dismech_count": sum(1 for r in large_rows if r["dismech_file"]),
            },
            "small": {
                "path": str(small_path.relative_to(REPO_ROOT)),
                "count": len(small_rows),
                "by_category": dict(sorted(by_category.items())),
                "with_dismech_count": sum(1 for r in small_rows if r["dismech_file"]),
                "swapped": swapped,
            },
        },
        "rules": {
            RULE_OWN_SYNDROME: "D4, D6: symptoms annotated only to a MONDO subtype that is its own syndrome",
            RULE_DIAGNOSTIC_AGENT: f"D13: drugs whose only ChEMBL mechanism is '{CHEMBL_DIAGNOSTIC_MECHANISM}'",
            RULE_DAILYMED_ONLY: "D6: drugs whose only indication reference is a DailyMed label",
            "own_syndrome_subtypes": OWN_SYNDROME_SUBTYPES,
        },
        "checklists": checklist_manifest,
    }
    manifest_path = out_dir / "manifest.json"
    manifest_path.write_text(json.dumps(manifest, indent=2) + "\n", encoding="utf-8")
    print(f"Done! Wrote {large_path}, {small_path}, {4 * len(checklist_manifest)} checklist TSVs, and {manifest_path}.")
    return manifest


def main() -> None:
    parser = argparse.ArgumentParser(description="Build pinned disease lists and checklists (G3.1).")
    parser.add_argument(
        "--cache-dir",
        type=Path,
        default=DEFAULT_CACHE_DIR,
        help="Directory for caching downloaded upstream files.",
    )
    parser.add_argument(
        "--out-dir",
        type=Path,
        default=OUT_DIR,
        help="Output directory for pinned disease data.",
    )
    parser.add_argument(
        "--refresh",
        action="store_true",
        help="Re-download all upstream files instead of using cached copies.",
    )
    args = parser.parse_args()
    build_all(cache_dir=args.cache_dir, out_dir=args.out_dir, refresh=args.refresh)


if __name__ == "__main__":
    main()
