"""Build the static BioLean GitHub Pages dashboard (`site/index.html` and `site/data.json`)
and static GitHub-compatible SVG progress charts (`docs/assets/progress-dark.svg`,
`docs/assets/progress-light.svg`).

Computes live G1, G2, and G3 coverage from repository data and compiled Lean sources,
reads `TODO.md` for active tasks and open decisions, auto-backfills any missing daily
snapshots from git history since the last entry in `site/history.json`, and renders
both the interactive dashboard and repository Markdown SVG charts.

Usage:
    uv run python scripts/pages/build_site.py
    uv run python scripts/pages/build_site.py --out-dir /tmp/biolean-site --no-docs-svg
"""

from __future__ import annotations

import argparse
import csv
import datetime as dt
import html as html_mod
import json
import re
import subprocess
import sys
from pathlib import Path
from typing import Any

REPO_ROOT = Path(__file__).resolve().parents[2]
COVERAGE_DIR = REPO_ROOT / "scripts" / "coverage"
if str(COVERAGE_DIR) not in sys.path:
    sys.path.insert(0, str(COVERAGE_DIR))
if str(REPO_ROOT) not in sys.path:
    sys.path.insert(0, str(REPO_ROOT))

import g1  # noqa: E402
import g3  # noqa: E402

GITHUB_REPO_URL = "https://github.com/dbolser/BioLean"
PAGES_DIR = Path(__file__).resolve().parent
DEFAULT_SITE_DIR = REPO_ROOT / "site"
DEFAULT_DOCS_ASSETS_DIR = REPO_ROOT / "docs" / "assets"
HISTORY_PATH = DEFAULT_SITE_DIR / "history.json"
TEMPLATE_PATH = PAGES_DIR / "template.html"

HISTORY_DISEASE_SLUGS = (
    "parkinsons",
    "rheumatoid_arthritis",
    "alzheimers",
    "multiple_sclerosis",
    "colorectal_cancer",
    "type_1_diabetes",
    "asthma",
    "coronary_artery_disease",
    "type_2_diabetes",
    "sickle_cell_disease",
    "malaria",
    "atypical_hemolytic_uremic_syndrome",
    "cystic_fibrosis",
    "cystinosis",
    "duchenne_muscular_dystrophy",
    "achondroplasia",
    "phenylketonuria",
    "fabry_disease",
    "huntington_disease",
    "rett_syndrome",
    "gaucher_disease",
    "chronic_granulomatous_disease",
)


def git_info(repo_root: Path = REPO_ROOT) -> dict[str, Any]:
    try:
        sha = subprocess.check_output(
            ["git", "rev-parse", "--short", "HEAD"], cwd=repo_root, text=True
        ).strip()
        iso = subprocess.check_output(
            ["git", "log", "-1", "--format=%cI"], cwd=repo_root, text=True
        ).strip()
        commit_count = int(
            subprocess.check_output(
                ["git", "rev-list", "--count", "HEAD"], cwd=repo_root, text=True
            ).strip()
        )
    except Exception:
        sha = "local"
        iso = dt.datetime.now(dt.timezone.utc).isoformat()
        commit_count = 0
    date_str = iso[:10]
    lean_files = sum(1 for _ in (repo_root / "BioLean").rglob("*.lean"))
    return {
        "sha": sha,
        "timestamp": iso,
        "date": date_str,
        "commit_count": commit_count,
        "lean_file_count": lean_files,
        "repo_url": GITHUB_REPO_URL,
    }


def compute_g1_summary(repo_root: Path = REPO_ROOT) -> dict[str, Any]:
    res = g1.counts(repo_root / "data" / "alevel" / "judge" / "verdicts.tsv")
    meta = res["_meta"]
    aqa = res["AQA knowledge rows (G1)"]
    written_dir = repo_root / "data" / "alevel" / "written"
    written_claims = 0
    for p in sorted(written_dir.glob("aqa-*.tsv")):
        with p.open(encoding="utf-8") as f:
            written_claims += sum(1 for _ in csv.DictReader(f, delimiter="\t"))
    local_terms = 0
    total_terms = 0
    ent_path = written_dir / "entities.tsv"
    if ent_path.exists():
        with ent_path.open(encoding="utf-8") as f:
            for r in csv.DictReader(f, delimiter="\t"):
                total_terms += 1
                if r["curie"].startswith("BLN:"):
                    local_terms += 1
    return {
        "share": round(aqa["share"] * 100, 1),
        "whole": aqa["whole"],
        "part": aqa["part"],
        "none": aqa["none"],
        "no_claims": aqa["no claims"],
        "stale": aqa["stale"],
        "rows": aqa["rows"],
        "heading_rows": meta["heading_rows"],
        "required_facts": meta["required_facts"],
        "facts_stated": meta["facts_stated"],
        "written_claims": written_claims,
        "total_terms": total_terms,
        "local_terms": local_terms,
        "ocr_check": {
            "rows": res["OCR A knowledge rows (check)"]["rows"],
            "part": res["OCR A knowledge rows (check)"]["part"],
            "whole": res["OCR A knowledge rows (check)"]["whole"],
        },
    }


def _parse_lean_theorem_nat(src: str, theorem_name: str) -> int | None:
    m = re.search(
        rf"theorem\s+{re.escape(theorem_name)}\s*:[^=]+=\s*(\d+)\s*:=",
        src,
    )
    return int(m.group(1)) if m else None


def compute_g2_summary(repo_root: Path = REPO_ROOT) -> dict[str, Any]:
    imm_dir = repo_root / "data" / "immunology"
    cells_lean = (repo_root / "BioLean" / "Lib" / "Immune" / "Cells.lean").read_text(
        encoding="utf-8"
    )
    cells_total = _parse_lean_theorem_nat(cells_lean, "cells_length") or 576
    cells_covered = _parse_lean_theorem_nat(cells_lean, "with_all_paper") or 0
    cells_no_mouse = _parse_lean_theorem_nat(cells_lean, "with_all_paper_no_mouse") or 0
    cells_markers = _parse_lean_theorem_nat(cells_lean, "with_markers") or 0
    cells_functions = _parse_lean_theorem_nat(cells_lean, "with_functions") or 0

    with (imm_dir / "go_stated.tsv").open(encoding="utf-8") as f:
        procs = [r for r in csv.DictReader(f, delimiter="\t") if r["list"] == "processes"]
    proc_total = len(procs)
    proc_covered = sum(
        (int(r["papers"]) > 0) or bool(r["other_libraries"].strip()) for r in procs
    )

    with (imm_dir / "genes.tsv").open(encoding="utf-8") as f:
        genes_total = sum(1 for _ in csv.DictReader(f, delimiter="\t"))
    genes_covered = genes_total

    with (imm_dir / "reactome_stated.tsv").open(encoding="utf-8") as f:
        rxns = list(csv.DictReader(f, delimiter="\t"))
    rxn_total = len(rxns)
    rxn_covered = sum(int(r["papers"]) > 0 and r["verdict"] != "none" for r in rxns)
    rxn_full = sum(int(r["papers"]) > 0 and r["verdict"] == "full" for r in rxns)
    rxn_statements = sum(int(r["statements"]) for r in rxns)

    with (imm_dir / "iei_stated.tsv").open(encoding="utf-8") as f:
        ieis = list(csv.DictReader(f, delimiter="\t"))
    iei_total = len(ieis)
    iei_covered = sum(r["stated"] == "yes" for r in ieis)
    iei_with_steps = sum(int(r["step_papers"]) > 0 for r in ieis)
    iei_with_symptoms = sum(int(r["symptom_papers"]) > 0 for r in ieis)

    lists = [
        {
            "key": "genes",
            "name": "Immune Genes (GO experimental)",
            "short": "Genes",
            "covered": genes_covered,
            "total": genes_total,
            "share": round(100.0 * genes_covered / genes_total, 1),
            "note": "1,326 human proteins + 38 miRNAs (3,999 GAF statements)",
        },
        {
            "key": "reactions",
            "name": "Reactome Immune Reactions",
            "short": "Reactions",
            "covered": rxn_covered,
            "total": rxn_total,
            "share": round(100.0 * rxn_covered / rxn_total, 1),
            "full_covered": rxn_full,
            "full_share": round(100.0 * rxn_full / rxn_total, 1),
            "note": f"{rxn_full:,}/{rxn_total:,} ({100.0 * rxn_full / rxn_total:.1f}%) stated in full · {rxn_statements:,} statements",
        },
        {
            "key": "iei",
            "name": "Inborn Errors of Immunity (IUIS)",
            "short": "Inborn Errors",
            "covered": iei_covered,
            "total": iei_total,
            "share": round(100.0 * iei_covered / iei_total, 1),
            "note": f"{iei_with_steps} with cited step · {iei_with_symptoms} with cited immune symptom",
        },
        {
            "key": "processes",
            "name": "Immune Processes (GO)",
            "short": "Processes",
            "covered": proc_covered,
            "total": proc_total,
            "share": round(100.0 * proc_covered / proc_total, 1),
            "note": "GOAnnotations + Cells + Reactome + GO-CAM (11,023 statements)",
        },
        {
            "key": "cells",
            "name": "Immune Cell Types (Cell Ontology)",
            "short": "CL Cells",
            "covered": cells_covered,
            "total": cells_total,
            "share": round(100.0 * cells_covered / cells_total, 1),
            "no_mouse": cells_no_mouse,
            "note": f"{cells_no_mouse} human/non-mouse · {cells_markers} with marker · {cells_functions} with function",
        },
    ]
    bottleneck = min(lists, key=lambda x: x["share"])
    return {
        "share": bottleneck["share"],
        "bottleneck": bottleneck["short"],
        "lists": lists,
    }


def _serialize_disease(d: g3.DiseaseCoverage) -> dict[str, Any]:
    cl_out: dict[str, Any] = {}
    for k in g3.CHECKLIST_KINDS:
        c = d.checklists[k]
        cl_out[k] = {
            "status": c.status,
            "covered": c.covered,
            "total": c.total,
            "share": round(c.share * 100, 1) if c.share is not None else None,
        }
    ro = None
    if d.readouts is not None:
        ro = {
            "statements": d.readouts.statement_count,
            "evidence": d.readouts.evidence_count,
            "qualifying_links": d.readouts.qualifying_link_count,
            "verdicts": d.readouts.verdicts,
            "contested_or_against": d.readouts.links_with_sound_quote_against,
            "human_share": round(d.readouts.human_evidence_share * 100, 1),
            "unsigned_links": d.readouts.unsigned_link_count,
        }
    return {
        "slug": d.slug,
        "name": d.name,
        "mondo_id": d.mondo_id,
        "size": d.size,
        "min_quotes": d.min_quotes,
        "has_model": d.has_model,
        "lowest_share": round(d.lowest_share * 100, 1) if d.lowest_share is not None else 0.0,
        "all_checklists_imported": d.all_checklists_imported,
        "meets_headline": d.meets_headline,
        "checklists": cl_out,
        "readouts": ro,
    }


def compute_g3_summary(repo_root: Path = REPO_ROOT) -> dict[str, Any]:
    report = g3.compute_g3_report(repo_root=repo_root)
    large = [_serialize_disease(d) for d in report.large_diseases]
    small_with_checklists = [
        _serialize_disease(d)
        for d in report.small_diseases
        if d.has_model or any(c.status == "imported" and c.total > 0 for c in d.checklists.values())
    ]
    large.sort(key=lambda x: (-x["lowest_share"], not x["has_model"], x["name"]))
    small_with_checklists.sort(
        key=lambda x: (-x["lowest_share"], not x["has_model"], x["name"])
    )
    modeled_small = sum(1 for d in report.small_diseases if d.has_model)
    modeled_large = sum(1 for d in report.large_diseases if d.has_model)
    return {
        "large_at_90": report.large_at_90,
        "large_total": report.large_total,
        "large_modeled": modeled_large,
        "small_at_90": report.small_at_90,
        "small_total": report.small_total,
        "small_modeled": modeled_small,
        "small_checklists": len(small_with_checklists),
        "large_diseases": large,
        "small_diseases": small_with_checklists,
    }


def parse_todo_board(repo_root: Path = REPO_ROOT) -> dict[str, Any]:
    todo_text = (repo_root / "TODO.md").read_text(encoding="utf-8")
    sections: dict[str, list[str]] = {}
    current = ""
    for line in todo_text.splitlines():
        if line.startswith("## "):
            current = line[3:].strip()
            sections.setdefault(current, [])
        elif current:
            sections[current].append(line)

    in_progress: list[str] = []
    ip_buf: list[str] = []
    for line in sections.get("In progress", []):
        if line.startswith("- "):
            if ip_buf:
                in_progress.append(re.sub(r"\*\*", "", " ".join(x.strip() for x in ip_buf if x.strip()))[:180])
            ip_buf = [line[2:]]
        elif ip_buf and line.strip():
            ip_buf.append(line)
    if ip_buf:
        in_progress.append(re.sub(r"\*\*", "", " ".join(x.strip() for x in ip_buf if x.strip()))[:180])

    raw_blocked: list[str] = []
    buf: list[str] = []
    for line in sections.get("Blocked on Dan", []):
        if line.startswith("- "):
            if buf:
                raw_blocked.append(" ".join(x.strip() for x in buf if x.strip()))
            buf = [line[2:]]
        elif buf and line.strip():
            buf.append(line)
    if buf:
        raw_blocked.append(" ".join(x.strip() for x in buf if x.strip()))

    return {
        "in_progress": in_progress,
        "raw_blocked_count": len(raw_blocked),
        "raw_blocked": raw_blocked,
    }


def build_tech_tree(
    g1_sum: dict[str, Any], g2_sum: dict[str, Any], g3_sum: dict[str, Any]
) -> dict[str, Any]:
    g2_by_key = {x["key"]: x for x in g2_sum["lists"]}
    large_by_slug = {d["slug"]: d for d in g3_sum["large_diseases"]}
    pd_share = large_by_slug["parkinsons"]["lowest_share"]
    ra_share = large_by_slug["rheumatoid_arthritis"]["lowest_share"]
    ad_share = large_by_slug["alzheimers"]["lowest_share"]

    tiers = [
        {"id": 0, "title": "1 · Lean 4 Kernel", "subtitle": "Proved calculus & typed ontologies"},
        {"id": 1, "title": "2 · Formal Extensions", "subtitle": "Context, rivals, quantities, forms"},
        {"id": 2, "title": "3 · Pipelines & Verifiers", "subtitle": "Importers, quote search, read-back"},
        {"id": 3, "title": "4 · 90% Domain Tracks", "subtitle": "A-Level · Immunology · Diseases"},
        {"id": 4, "title": "5 · Frontier R&D", "subtitle": "Non-monotone defeat & explanation"},
    ]

    nodes = [
        # Tier 0 — Kernel
        {
            "id": "core-belief",
            "tier": 0,
            "track": "core",
            "status": "built",
            "title": "Subjective Logic over ℚ",
            "metric": "3,224+ kernel jobs",
            "progress": 100,
            "requires": [],
            "decisions": [],
            "summary": "Exact rational opinions (b, d, u) with b + d + u = 1 and u > 0 (induction never closes). Kernel-proved laws for cumulative fusion, discounting, and weakest-link chaining.",
            "learned": "Keeping evidence shape in the Lean kernel and numeric reliability weights in a swappable pseudo-count table lets Lean certify derivations without pretending p-values are axioms.",
            "files": ["BioLean/Belief.lean", "docs/formal-system.md"],
        },
        {
            "id": "core-ontology",
            "tier": 0,
            "track": "core",
            "status": "built",
            "title": "Ontologies & RO Chains",
            "metric": "13,758 terms · 642 RO",
            "progress": 100,
            "requires": [],
            "decisions": [],
            "summary": "12 typed entity kinds grounded in GO, ChEBI, UniProt, CL, UBERON, HP, MONDO, and NCBITaxon. Relation Ontology property chains (126 enabled, 38 bad chains blocked) plus a 16-subtree ancestor closure.",
            "learned": "Hand-auditing RO's 164 property chains caught 7 upstream RO logic bugs (reported as obo-relations #897–#900) and proved class-level existential claims cannot invert.",
            "files": ["BioLean/Ontology.lean", "BioLean/RO.lean", "BioLean/Ontology/IsA.lean"],
        },
        {
            "id": "core-claims",
            "tier": 0,
            "track": "core",
            "status": "built",
            "title": "Claims & Signed Derivations",
            "metric": "6 targets · decide_each",
            "progress": 100,
            "requires": ["core-belief", "core-ontology"],
            "decisions": [],
            "summary": "Signed causal effects (viaActivity, viaAmount, viaProcess, viaPhenotype) and typed relational claims (Claim.rel / notRel), with derivation read-outs (weakest link, strongest dissent).",
            "learned": "Splitting monolithic kernel proof lists into per-entry `decide_each` lemmas (task C16) cut peak Lean RAM on heavy stress modules from 20.8 GB down to 6.0 GB.",
            "files": ["BioLean/Claim.lean", "BioLean/Derivation.lean"],
        },
        # Tier 1 — Extensions
        {
            "id": "ext-context",
            "tier": 1,
            "track": "core",
            "status": "built",
            "title": "Context & Taxon Transport",
            "metric": "M2 · Type-checked",
            "progress": 100,
            "requires": ["core-ontology", "core-claims"],
            "decisions": ["dec-animal-only-links"],
            "summary": "Entity refinement (`Entity.inCtx` / `refine`) embeds cell type, tissue, life stage, and species inside the claim so mouse and human evidence cannot silently fuse.",
            "learned": "Four of six surveyed bio-formalisms silently pool mouse and human evidence. Explicit `Derivation.transport` discounts cross-species steps (e.g. NMN aged mice -> human = 0.21 belief).",
            "files": ["BioLean/Context.lean", "BioLean/Taxa.lean", "BioLean/Examples/Context.lean"],
        },
        {
            "id": "ext-rivalry",
            "tier": 1,
            "track": "core",
            "status": "built",
            "title": "Rivals, Revisions & Loops",
            "metric": "Rivalry + Revision.lean",
            "progress": 100,
            "requires": ["core-belief", "core-claims"],
            "decisions": [],
            "summary": "Hypothesis evidence at weight 0, `Claim.noEffect`, `Rivalry` among mutually exclusive hypotheses, `Revision` for superseded views (`G1.9l`), and `Claim.homeostasis` naming negative feedback loops.",
            "learned": "Adding `BioLean/Revision.lean` beside the core lets historical model replacements (lock-and-key to induced fit; protein vs DNA as genetic material) read back accurately without polluting `Claim`.",
            "files": ["BioLean/Rivalry.lean", "BioLean/Revision.lean", "BioLean/Examples/Chemiosmosis.lean"],
        },
        {
            "id": "ext-quantity",
            "tier": 1,
            "track": "core",
            "status": "built",
            "title": "Quantities & Equations",
            "metric": "6 equations · M3 built",
            "progress": 100,
            "requires": ["core-claims"],
            "decisions": ["dec-quantifier-often"],
            "summary": "Counts, cardinalities, intervals with units, stoichiometry yields, `some`/`most` quantifiers, and 6 explicit formula equations (differences, products, and quotients via `G1.9i` & `G1.9i-a`).",
            "learned": "Adding explicit equation constructors closed A-level formula rows (NPP = GPP - R, N = I - (F + R), cardiac output, magnification, surface-area-to-volume ratio).",
            "files": ["BioLean/Examples/Quantity.lean", "Tests/Equation.lean", "docs/programs/08-schema-gaps.md"],
        },
        {
            "id": "ext-protein",
            "tier": 1,
            "track": "core",
            "status": "built",
            "title": "Protein Forms (D11)",
            "metric": "2,511 UniProt chains",
            "progress": 100,
            "requires": ["core-ontology"],
            "decisions": [],
            "summary": "Canonical CURIEs encoding UniProt accession, cleaved residue range, and PSI-MOD post-translational modifications (`UniProtKB:P42226+MOD:00046@407`) with zero new relations.",
            "learned": "A single entity constructor lifted Reactome immune reactions stated without information loss from 26.3% (505) to 73.0% (1,399) immediately, and 92.8% (1,779) with polymer/class follow-ups.",
            "files": ["BioLean/ProteinForm.lean", "biolean/protein_form.py", "docs/g2-reactome-probe.md"],
        },
        {
            "id": "ext-eco",
            "tier": 1,
            "track": "core",
            "status": "built",
            "title": "ECO Weights, Dedup & Retractions",
            "metric": "2,200 ECO · Retraction gate",
            "progress": 95,
            "requires": ["core-belief"],
            "decisions": ["dec-contested-bar"],
            "summary": "Maps 2,200 ECO classes to 13 pseudo-count kinds, deduplicates per `(PMID, polarity)`, collapses preprints into published articles, and automatically turns down retracted PubMed papers (`G3.43-d-d`).",
            "learned": "Automated PubMed retraction screening caught and removed retracted papers still cited in secondary disease literature (e.g. MS memory impairment and Parkinson's ropinirole).",
            "files": ["BioLean/Evidence.lean", "biolean/evidence.py", "biolean/paper_versions.py"],
        },
        # Tier 2 — Pipelines & Verifiers
        {
            "id": "pipe-textbooks",
            "tier": 2,
            "track": "pipeline",
            "status": "built",
            "title": "CC-BY Textbook Pipeline",
            "metric": "10,692 claims extracted",
            "progress": 85,
            "requires": ["ext-context", "ext-quantity"],
            "decisions": [],
            "summary": "Structured claim extraction and grounding across OpenStax (2,071 compiled R2+R3 claims) and John Kimball's CC-BY 3.0 *Biology* (8,621 claims across 124 pages, free of anti-LLM clauses).",
            "learned": "Haiku matches Opus recall on Kimball textbook sentences (256/270) at 98.9% faithfulness for $1.39 total, whereas ungrounded plant/environment terms (PO, ENVO) are the main compile bottleneck.",
            "files": ["BioLean/Lib/TextbookClaimsR2.lean", "scripts/textbook/kimball_claims.py", "docs/g1-cc-by-textbooks.md"],
        },
        {
            "id": "pipe-imports",
            "tier": 2,
            "track": "pipeline",
            "status": "built",
            "title": "Curated DB Importers",
            "metric": "95k+ Lean statements",
            "progress": 100,
            "requires": ["ext-context", "ext-protein", "ext-eco"],
            "decisions": [],
            "summary": "Deterministic SHA-256-pinned importers for Reactome BioPAX, Noctua GO-CAM, Human & Mouse GAF, MGI phenotypes, Cell Ontology, HuBMAP, IUIS/OMIM/Orphanet, ChEMBL, Open Targets, and 31 DisMech skeletons.",
            "learned": "Seeding complex-disease gene placements from MGI mouse knockout phenotypes and curated GO biological processes unlocked fast, reproducible step anchoring across RA, AD, MS, T1D, Asthma, and CAD.",
            "files": ["scripts/immunology/import_reactome.py", "scripts/diseases/gene_steps.py", "scripts/diseases/dismech_skeleton.py"],
        },
        {
            "id": "pipe-quotes",
            "tier": 2,
            "track": "pipeline",
            "status": "built",
            "title": "Sentence & Full-Text Quote Verifier",
            "metric": "8,000+ checked PMIDs",
            "progress": 96,
            "requires": ["core-claims", "ext-eco"],
            "decisions": ["dec-hedged-quotes", "dec-human-marks"],
            "summary": "End-to-end causal link searcher (`link_evidence.py`): Europe PMC + NCBI PMC full-text sentence search, open-mirror SemMedDB seeding (`G3.31`), exact substring checks, and atomic model-call caching.",
            "learned": "Plain full-text sentence search + SemMedDB subject-predicate-object seeds broke past abstract keyword walls, scaling G3 from 15 to 30 modeled diseases in five days.",
            "files": ["scripts/evidence/link_evidence.py", "biolean/model_calls.py", "docs/g3-joins.md"],
        },
        {
            "id": "pipe-readback",
            "tier": 2,
            "track": "pipeline",
            "status": "built",
            "title": "English Read-Back Judge",
            "metric": "3-draw + Opus tiebreak",
            "progress": 100,
            "requires": ["core-claims", "ext-context"],
            "decisions": [],
            "summary": "Renders compiled Lean ASTs back into plain English (`readback.py`), selects top candidate claims via BM25 + LLM, and scores coverage with 3 Haiku draws + Opus tie-breaking + an 8-word copyright guard.",
            "learned": "Keyword mapping claimed 17.6% A-level coverage when true whole-statement coverage was 0.0%. Closed-loop read-back judging catches missing qualifiers and false universals automatically.",
            "files": ["scripts/coverage/readback.py", "scripts/coverage/judge.py", "docs/g1-judge.md"],
        },
        # Tier 3 — 90% Goal Tracks
        {
            "id": "g1-plain",
            "tier": 3,
            "track": "g1",
            "status": "built",
            "title": "G1 · Plain Spec Statements",
            "metric": "180 / 180 rows whole",
            "progress": 100,
            "requires": ["pipe-readback", "pipe-textbooks"],
            "decisions": [],
            "summary": "All 180 non-heading knowledge statements across AQA 7402 sections 3.1–3.8 formalized in Lean and audited by refuting Opus reviewers to eliminate false universal claims.",
            "learned": "Writing claims directly against specification paraphrases with an adversarial universal-quantifier review ('is every generator potential a depolarisation? no, rods hyperpolarise') compiled cleanly at >99%.",
            "files": ["BioLean/Lib/ALevel.lean", "data/alevel/spec.tsv"],
        },
        {
            "id": "g1-headings",
            "tier": 3,
            "track": "g1",
            "status": "built",
            "title": "G1 · Pinned Heading Facts",
            "metric": f"{g1_sum['share']}% ({g1_sum['whole']}/{g1_sum['rows']})",
            "progress": g1_sum["share"],
            "requires": ["g1-plain", "ext-quantity", "ext-rivalry"],
            "decisions": ["dec-d16-check"],
            "summary": f"121 topic-heading rows decomposed into {g1_sum['required_facts']} required facts ({g1_sum['facts_stated']} stated) across {g1_sum['written_claims']:,} compiled claims, exceeding the 90% G1 target.",
            "learned": "Auditing size/rate comparisons (`G1.9i-j`) hedged 14 asymmetric universals at both ends so read-back claims stay biologically honest even where one row shifts from whole to part.",
            "files": ["data/alevel/required_facts.tsv", "scripts/coverage/g1.py", "docs/g1-judge.md"],
        },
        {
            "id": "g1-checks",
            "tier": 3,
            "track": "g1",
            "status": "planned",
            "title": "G1 · Untuned Checks & Citations",
            "metric": "OCR A · Mark schemes",
            "progress": 20,
            "requires": ["g1-headings", "pipe-textbooks"],
            "decisions": [],
            "summary": "Next validation steps for G1: attach Kimball/GO/ChEBI evidence records to the written A-level claims (`G1.17`), score untuned OCR A H420 transfer (`G1.6`), and test 200 mark-scheme points (`G1.7`).",
            "learned": "Keeping OCR A H420 and past-paper mark schemes strictly out of the writing loop guards against overfitting claim granularity to AQA paraphrases.",
            "files": ["docs/plan-2026-12-goals.md", "data/alevel/mapping.tsv"],
        },
        {
            "id": "g2-reactions-genes",
            "tier": 3,
            "track": "g2",
            "status": "built",
            "title": "G2 · Genes, Reactions & GO-CAM",
            "metric": f"Genes 100% · Rxn {g2_by_key['reactions']['share']}%",
            "progress": g2_by_key["reactions"]["share"],
            "requires": ["pipe-imports", "ext-protein"],
            "decisions": [],
            "summary": f"1,364/1,364 immune genes, {g2_by_key['reactions']['covered']:,}/{g2_by_key['reactions']['total']:,} Reactome immune reactions ({g2_by_key['reactions']['full_share']}% in full), and 11,023 cited GO-CAM statements compiled in Lean.",
            "learned": "Splitting large imports into 5,000-statement Lean modules keeps per-module RAM under 3.7 GB while allowing kernel-checked count and provenance theorems.",
            "files": ["BioLean/Lib/Immune/Reactome.lean", "BioLean/Lib/Immune/GOCAM.lean", "BioLean/Lib/Immune/GOAnnotations.lean"],
        },
        {
            "id": "g2-iei",
            "tier": 3,
            "track": "g2",
            "status": "built" if g2_by_key["iei"]["share"] >= 90 else "active",
            "title": "G2 · Inborn Errors (IUIS)",
            "metric": f"{g2_by_key['iei']['share']}% ({g2_by_key['iei']['covered']}/{g2_by_key['iei']['total']})",
            "progress": g2_by_key["iei"]["share"],
            "requires": ["pipe-imports", "pipe-quotes"],
            "decisions": [],
            "summary": "559 IUIS monogenic immune disorders linked to causal gene, broken molecular step (GO, UniProt, Reactome, or paper), and PMID-cited immune phenotype (HPO, Orphanet, GeneReviews, or case reports).",
            "learned": "Case-report symptom searches (`G2.9h`, `G2.9l`) pushed IUIS inborn errors past the 90% goal (510/559 = 91.2%), making it the third G2 list above 90% alongside Genes and Reactions.",
            "files": ["BioLean/Lib/Immune/IEI.lean", "scripts/immunology/import_iei.py"],
        },
        {
            "id": "g2-processes",
            "tier": 3,
            "track": "g2",
            "status": "blocked",
            "title": "G2 · Immune Processes (GO)",
            "metric": f"{g2_by_key['processes']['share']}% ({g2_by_key['processes']['covered']}/{g2_by_key['processes']['total']})",
            "progress": g2_by_key["processes"]["share"],
            "requires": ["g2-reactions-genes", "pipe-quotes"],
            "decisions": ["dec-g2-processes"],
            "summary": f"662 GO immune system processes. Cross-library statements (GO, Cells, Reactome, GO-CAM) plus PMID-cited annotations lifted coverage from 39.0% to {g2_by_key['processes']['share']}%.",
            "learned": "149 missing processes have experimental mouse papers but zero human annotations, and 18 are arthropod/plant/avian-specific GO terms. Ruling on `G2.19` lifts imports directly to 75.3%.",
            "files": ["scripts/immunology/import_go.py", "data/immunology/go_stated.tsv"],
        },
        {
            "id": "g2-cells",
            "tier": 3,
            "track": "g2",
            "status": "blocked",
            "title": "G2 · Immune Cell Types (CL)",
            "metric": f"{g2_by_key['cells']['share']}% ({g2_by_key['cells']['covered']}/{g2_by_key['cells']['total']})",
            "progress": g2_by_key["cells"]["share"],
            "requires": ["pipe-imports", "pipe-quotes"],
            "decisions": ["dec-g2-cells-list", "dec-g2-place-axiom", "dec-g2-lineage-name"],
            "summary": f"Requires lineage, marker, and function—each with a paper—under strict D9 ({g2_by_key['cells']['no_mouse']} human/non-mouse). Currently sets the overall G2 headline share at {g2_by_key['cells']['share']}%.",
            "learned": "359 of CL's 576 leukocyte terms never appear in human single-cell atlases (mouse ImmGen gates, unquoted CD38/B220 splits, 'cell X of tissue Y'), capping the 576-term list near ~48%.",
            "files": ["BioLean/Lib/Immune/Cells.lean", "docs/g2-cells-route.md"],
        },
        {
            "id": "g3-small",
            "tier": 3,
            "track": "g3",
            "status": "active",
            "title": "G3 · Small Diseases (100)",
            "metric": f"{g3_sum['small_at_90']}/100 ≥90% · {g3_sum['small_modeled']}/21 modeled",
            "progress": 62,
            "requires": ["pipe-imports", "pipe-quotes"],
            "decisions": ["dec-g3-small-nodrug", "dec-steps-link-in", "dec-hemophilia-presents", "dec-d5-child-sign", "dec-other-disease-quotes"],
            "summary": f"All {g3_sum['small_modeled']} checklisted small diseases now have active Lean models. {g3_sum['small_at_90']} exceed 90% (Sickle cell 96.4%, Malaria 93.3%, aHUS 90.5%, Cystic fibrosis 90.5%, Cystinosis 90.2%), with Duchenne MD at 89.5%.",
            "learned": "All 79 remaining small diseases lack a ChEMBL approved drug (`G3.40`), making `G3.40-d` (allowing 'none approved' treatments + swapping 19 checklist-less entries) the primary gate to scaling beyond 21 models.",
            "files": ["BioLean/Lib/Diseases/", "scripts/coverage/g3.py", "docs/g3-figures.md"],
        },
        {
            "id": "g3-large",
            "tier": 3,
            "track": "g3",
            "status": "blocked",
            "title": "G3 · Large Diseases (10)",
            "metric": f"RA {ra_share}% · PD {pd_share}% · AD {ad_share}%",
            "progress": max(pd_share, ra_share),
            "requires": ["pipe-imports", "pipe-quotes"],
            "decisions": ["dec-gwas-genes", "dec-steps-link-in", "dec-dailymed-d6", "dec-hemophilia-presents"],
            "summary": f"9 of 10 complex diseases have active 2-paper Lean models: RA ({ra_share}%), Parkinson's ({pd_share}%), Alzheimer's ({ad_share}%), MS (53.3%), Colorectal (43.6%), T1D (41.9%), Asthma (27.4%), CAD (14.9%), T2D (13.6%).",
            "learned": "Every modeled large disease is now floored by D12's GWAS locus gene list (e.g. RA 55/72, PD 27/39, AD 35/51, T2D 33/243) while TB has 0 genes at Open Targets >= 0.7.",
            "files": ["BioLean/Stress/Parkinsons.lean", "scripts/diseases/gene_steps.py", "docs/g3-figures.md"],
        },
        # Tier 4 — Frontier R&D
        {
            "id": "front-attack",
            "tier": 4,
            "track": "frontier",
            "status": "prototype",
            "title": "Argument Attacks & Retractions",
            "metric": "P11/11b · 94/169 PASS",
            "progress": 56,
            "requires": ["ext-rivalry", "ext-eco"],
            "decisions": [],
            "summary": "Replaces arbitrary evidence expiration dates with formal statement-on-statement attacks (retractions, experimental artifacts, re-identifications) in `BioLean/Proto/Attack.lean`.",
            "learned": "Undercutting an old experiment zeroes its weight without adding disbelief, so cumulative fusion still leaves Slater's 1953 chemical intermediate unrefuted—an open formal problem.",
            "files": ["BioLean/Proto/Attack.lean", "BioLean/Proto/AttackRules.lean", "docs/programs/11-attack-and-reinstatement.md"],
        },
        {
            "id": "front-descent",
            "tier": 4,
            "track": "frontier",
            "status": "blocked",
            "title": "Clade Specificity & Defeat",
            "metric": "P01b · 01b-r ready",
            "progress": 35,
            "requires": ["ext-context"],
            "decisions": ["dec-clade-specificity"],
            "summary": "Phylogenetic bracketing (`Coverage.lean`) generalises traits across NCBITaxon, but secondary evolutionary losses (e.g. icefish losing haemoglobin) require non-monotone clade specificity.",
            "learned": "Fusing a narrow clade's loss record with a broader clade's positive generalisation yields 'contested' instead of 'refuted'. Specificity (`01b-r`) fixes 12/85 stress cases as BioLean's first defeating rule.",
            "files": ["BioLean/Coverage.lean", "BioLean/Stress/Descent.lean", "docs/programs/01b-descent-sketch.md"],
        },
        {
            "id": "front-reason",
            "tier": 4,
            "track": "frontier",
            "status": "planned",
            "title": "Explanatory Links & Null Rivals",
            "metric": "C12 · C3 · M8 ILP",
            "progress": 15,
            "requires": ["ext-rivalry", "ext-quantity", "pipe-quotes"],
            "decisions": [],
            "summary": "Three next-generation formal layers: `Claim A because Claim B` for structure-function explanations (`C12`), 3-rival null results (`raises` / `lowers` / `noEffect`, `C3`), and ILP hole abduction (`M8`).",
            "learned": "Forward-chaining over textbook claims (`closure.py`) already certified 60 derived theorems and exposed 8 missing-premise holes that behave directly as abductive biological hypotheses.",
            "files": ["STATUS.md", "ROADMAP.md", "docs/closure-search.md"],
        },
    ]

    edges = []
    for n in nodes:
        for req in n["requires"]:
            edges.append({"from": req, "to": n["id"]})

    return {"tiers": tiers, "nodes": nodes, "edges": edges}


DECISIONS: list[dict[str, Any]] = [
    {
        "id": "dec-g3-small-nodrug",
        "code": "G3.40-d",
        "area": "G3 Diseases",
        "priority": "high",
        "node": "g3-small",
        "title": "How should G3 handle the 79 remaining small diseases that have no ChEMBL approved drug?",
        "impact": "Unlocks 60+ additional small diseases (all 21 with 4 checklists are already modeled)",
        "context": "All 21 small diseases with all four checklists now have Lean models (5 >= 90%, DMD 89.5%). None of the remaining 79 small diseases has an approved ChEMBL drug, though 60 have symptoms, genes, and DisMech steps.",
        "options": [
            "(a) Swap all 79 under D3 (shrinks the list's 50 inborn errors of immunity down to ~6).",
            "(b) Mark treatments 'none approved' when ChEMBL has none and score the lowest share across the other three checklists (60 diseases become checkable).",
            "(c) Both: apply (b) for the 60 with 3 checklists, and swap only the 19 lacking a gene or DisMech skeleton (~37 IEIs stay).",
        ],
        "recommended": "Option (c): score over 3 checklists when no approved drug exists, swapping only the 19 missing a gene or skeleton.",
        "doc": "docs/g3-small-sources.md",
    },
    {
        "id": "dec-gwas-genes",
        "code": "G3.17k / G3.17s / G3.8s",
        "area": "G3 Diseases",
        "priority": "high",
        "node": "g3-large",
        "title": "Narrow large-disease gene checklists from GWAS locus guesses to mechanism-backed genes?",
        "impact": "Unlocks 90% path for RA (76.4%), Parkinson's (69.2%), Alzheimer's (68.6%), MS (53.3%) & TB",
        "context": "Every modeled large disease is now floored by D12's Open Targets >= 0.7 gene list: 663 of 784 checklist genes sit on GWAS loci with no known step mechanism (RA 55/72, PD 27/39, AD 35/51, T2D 33/243), while TB has 0 genes at 0.7.",
        "options": [
            "(a) Keep D12 as-is; complex GWAS diseases remain permanently capped below 90%.",
            "(b) Headline checklist = genes with gene-level evidence (Mendelian / coding variants), reporting GWAS locus-only genes beside.",
            "(c) As (b), plus locus genes backed by an animal model or clinical drug target (225 genes across 9 diseases), and IUIS mycobacterial-susceptibility genes for TB.",
        ],
        "recommended": "Option (c) (with IUIS Mendelian mycobacterial susceptibility genes for TB).",
        "doc": "docs/g3-joins.md",
    },
    {
        "id": "dec-g2-cells-list",
        "code": "G2.18",
        "area": "G2 Immunology",
        "priority": "high",
        "node": "g2-cells",
        "title": "Which cell list defines the G2 90% immune-cells denominator?",
        "impact": "Unlocks G2 90% path (576-term CL ceiling is ~48%, currently 47.6%)",
        "context": "359 of Cell Ontology's 576 leukocyte terms never appear in human single-cell atlases (mouse ImmGen sorting gates, unquoted CD38/B220 splits, 'cell X of tissue Y'). Even dropping paper rules and inheriting ancestor markers caps at 85.6%.",
        "options": [
            "(a) Keep all 576 CL terms and accept a ~48% ceiling (G2 never hits 90%).",
            "(b) Measure headline on the 217 cells observed in human data (CELLxGENE + HuBMAP; ~52%+ now, 74–81% reachable), printing the 576 count beside.",
            "(c) Measure on HuBMAP's 84 immune cells only (75.0% now, too narrow and overlaps our marker source).",
        ],
        "recommended": "Option (b): 217 human-observed cells as headline, 576 reported beside.",
        "doc": "docs/g2-cells-route.md",
    },
    {
        "id": "dec-g2-processes",
        "code": "G2.19",
        "area": "G2 Immunology",
        "priority": "high",
        "node": "g2-processes",
        "title": "Allow mouse process annotations, child-process derivation, and non-human taxon pruning in G2?",
        "impact": "Lifts G2 Processes from 58.5% -> 75.3%+ via imports alone",
        "context": "Of the missing GO immune processes, 149 have experimental mouse papers but no human GAF line, 85 follow logically from stated child processes (`B cell homeostasis -> lymphocyte homeostasis`), and 18 are restricted by GO to arthropods, plants, or birds.",
        "options": [
            "(1c) Count mouse experimental papers in `inMouse` context (printing human-only beside): +89 processes.",
            "(2b) Count parent processes derived in Lean from stated child processes (on their own line): +85 processes.",
            "(3) Drop the 18 arthropod/plant/bird-only GO terms (662 -> 644 denominator).",
        ],
        "recommended": "Accept all three (1c + 2b + 3), lifting imported coverage past 75.3%.",
        "doc": "docs/g2-processes-route.md",
    },
    {
        "id": "dec-steps-link-in",
        "code": "G3.21a-steps / G3.42-c-a",
        "area": "G3 Diseases",
        "priority": "high",
        "node": "g3-small",
        "title": "Require covered non-root steps to have a sound link in, and count drug-rooted treatment branches?",
        "impact": "Governs Duchenne MD crossing 90% (89.5% -> 94.9%) vs strict step rule (AD 68.6->61.3%)",
        "context": "Two step-accounting questions: (1) 35 covered steps across 14 diseases start mid-chain without a sound incoming causal link; (2) Duchenne MD stands at 89.5% (17/19 steps) solely because steps 3–4 (ASO exon skipping -> restored dystrophin) are rooted at the 4 joined ASO drugs rather than the DMD mutation.",
        "options": [
            "(1b) Require a sound link in for any non-root DisMech step (honest cause-to-symptom derivation; AD 68.6 -> 61.3%, DMD 89.5 -> 84.2% until linked).",
            "(2a/b) Count steps on chains rooted at a joined drug (or omit treatment-only steps from the pathophysiological step denominator), lifting Duchenne MD from 89.5% to 94.9% (6th small disease >= 90%).",
            "(3b) Count steps on chains ending at a step that stands for a covered symptom (`G3.21a-d-i-t-d-b-b-b-b`, T1D steps 7 -> 9 of 13).",
        ],
        "recommended": "Adopt all three so step coverage reflects complete causal or therapeutic chains.",
        "doc": "docs/g3-joins.md",
    },
    {
        "id": "dec-hemophilia-presents",
        "code": "G3.12i / G3.30a",
        "area": "G3 Diseases",
        "priority": "high",
        "node": "g3-small",
        "title": "Allow disease-level 'presents with' symptom links when literature never states a step-level cause?",
        "impact": "Unblocks 12 dark Hemophilia A bleeds (currently capped at 37.5%) & presenting signs in CRC",
        "context": "After clot-word sentence searches across 1,450+ papers (`G3.30a-hemophilia-next-a..c`), Hemophilia A rose from 8.3% to 37.5% (9/24 symptoms), but 12 mucosal/hematoma bleeds are only ever written as manifestations of factor VIII deficiency or hemophilia rather than unstable fibrin clots.",
        "options": [
            "(a) Keep strict step-to-symptom mechanism requirement (Hemophilia A stays capped near 37.5%).",
            "(b) Allow a direct deficiency/disease -> symptom 'presents with' link when no mechanistic link joins it (counted in or beside the share).",
        ],
        "recommended": "Weigh (b) reported beside the mechanistic share (matching D14 and G3.15c).",
        "doc": "docs/g3-joins.md",
    },
    {
        "id": "dec-g2-place-axiom",
        "code": "G2.18e",
        "area": "G2 Immunology",
        "priority": "high",
        "node": "g2-cells",
        "title": "May Cell Ontology anatomical place or cell-state axioms stand where a surface marker would?",
        "impact": "+29 immune cells immediately with zero literature search",
        "context": "97 of the 197 markerless CL cells are defined by anatomical location (`located_in` / `part_of` UBERON, e.g. meningeal macrophage) or state (PATO, e.g. cycling T cell) rather than a membrane protein.",
        "options": [
            "(a) Require a molecular gene/protein marker for every cell.",
            "(b) Accept CL place or state axioms (with the same paper rule), reported on their own line (+29 cells at once).",
        ],
        "recommended": "Option (b).",
        "doc": "docs/g2-cells-route.md",
    },
    {
        "id": "dec-d5-child-sign",
        "code": "G3.D5-count / G3.15x",
        "area": "G3 Diseases",
        "priority": "medium",
        "node": "g3-small",
        "title": "Under D5, may a joined HPO child sign or child-sign quote count for its parent checklist sign?",
        "impact": "+44 checklist symptoms across 18 diseases (776 -> 820 of 1,463; 0 new >=90% crossings)",
        "context": "`scripts/diseases/d5_count.py` (PR #648) measured every child-for-parent case across all 30 modeled diseases: 43 unjoined checklist signs already have a joined HPO child on the same checklist (21 are broad 'Abnormality of X' groupings) and turned-down quotes add 1 more (ALD peripheral electrophysiology).",
        "options": [
            "(a) Keep strict exact-term D5 (776 / 1,463 symptoms).",
            "(b) Allow child signs on the target side, excluding broad 'Abnormality of X' grouping terms (+23 specific signs).",
            "(c) Allow all HPO child signs (+44 symptoms, 820 / 1,463).",
        ],
        "recommended": "Option (b) (true-path entailment without broad grouping inflation).",
        "doc": "docs/g3-joins.md",
    },
    {
        "id": "dec-dailymed-d6",
        "code": "PR 102 / D6",
        "area": "G3 Diseases",
        "priority": "medium",
        "node": "g3-large",
        "title": "Undo D6's blanket DailyMed-only drug drop and blocklist known bad labels instead?",
        "impact": "Restores 21 CAD drugs (all statins, aspirin, ticagrelor) & 15 valid RA drugs",
        "context": "D6 dropped drugs whose sole ChEMBL indication source is DailyMed to remove 5 junk RA rows, but inadvertently removed 68 drugs including every statin and aspirin from Coronary Artery Disease (cutting CAD treatments from 25 to 2).",
        "options": [
            "(a) Keep the blanket DailyMed exclusion.",
            "(b) Undo the blanket rule and add the named junk rows to `CHEMBL_KNOWN_BAD_INDICATIONS`.",
        ],
        "recommended": "Option (b): undo blanket filter and blocklist specific bad rows.",
        "doc": "scripts/diseases/build_disease_data.py",
    },
    {
        "id": "dec-hedged-quotes",
        "code": "Quote Standard",
        "area": "Core & Logic",
        "priority": "medium",
        "node": "pipe-quotes",
        "title": "Standardize whether hedged causal quotes ('may', 'might', 'likely') count toward link bars",
        "impact": "Harmonizes verdicts across G2 and G3 (RA, Fabry, Sickle Cell, Cystinosis)",
        "context": "Landing audits currently vary: general mechanistic hedges ('may play a pivotal role') were kept in Parkinson's, RA, and Fabry, while 'presumed'/'likely' were rejected in Sickle Cell and G2.18d.",
        "options": [
            "(a) Never count hedged quotes toward coverage bars.",
            "(b) Count hedged general mechanisms in reviews/studies, reject hedged guesses about single patients (de facto practice).",
            "(c) Weight a hedged quote at 0.5 papers.",
        ],
        "recommended": "Option (b), codified explicitly in checker/audit rules.",
        "doc": "docs/g3-joins.md",
    },
    {
        "id": "dec-clade-specificity",
        "code": "Program 01b (01b-r)",
        "area": "Core & Logic",
        "priority": "medium",
        "node": "front-descent",
        "title": "Prototype non-monotone clade specificity so subclade evolutionary losses defeat ancestor generalisations?",
        "impact": "Fixes 12 / 85 phylogenetic stress cases (16 -> 28 PASS); first non-monotone rule",
        "context": "Fusing Antarctic icefish haemoglobin loss with 'Euteleostomi has haemoglobin' currently yields 'contested' rather than 'refuted'. Clade specificity replaces a wider generalisation when a strictly nested clade carries a loss record.",
        "options": [
            "(a) Keep monotone fusion in the core.",
            "(b) Prototype specificity in `BioLean/Proto/` on all 85 cases first; adopt only with zero regressions.",
            "(c) Wait for full common-descent retention defaults (option k).",
        ],
        "recommended": "Option (b): prototype outside the core first.",
        "doc": "docs/programs/01b-descent-sketch.md",
    },
    {
        "id": "dec-g2-lineage-name",
        "code": "G2.16f / G2.18c",
        "area": "G2 Immunology",
        "priority": "medium",
        "node": "g2-cells",
        "title": "Allow a cell's own name to supply parent qualifiers for `is_a` lineage statements?",
        "impact": "Unlocks ~11 well-known cells (B cell, T cell, CD4+ helper T, mature T, mature NKT)",
        "context": "Reviews write 'B cells are a type of lymphocyte' while CL's parent is 'lymphocyte of B lineage'; similarly `mature T cell is_a T cell` is tautological in prose so no paper states it explicitly.",
        "options": [
            "(a) Require a single sentence stating every word of the CL parent.",
            "(b) Accept quotes stating the parent kind when remaining qualifiers are in the child's name, and report tautological name-entailed `is_a` beside.",
        ],
        "recommended": "Option (b).",
        "doc": "docs/g2-cells-route.md",
    },
    {
        "id": "dec-animal-only-links",
        "code": "C26-b",
        "area": "Core & Logic",
        "priority": "low",
        "node": "ext-context",
        "title": "Should disease links backed solely by animal model quotes continue to count toward G3?",
        "impact": "Affects 119 of 2,539 qualifying links (4.7%: AD 19, MS 16, Rett 14, PD 12)",
        "context": "`C26` audited species provenance across all G3 models: 95.3% of qualifying links include human or species-general quotes, while 119 rest on knockout/transgenic animal experiments alone (human share is already printed beside each model).",
        "options": [
            "(a) Keep counting animal-backed mechanistic links while printing human share beside (current practice).",
            "(b) Require at least one human quote per link for headline G3.",
            "(c) Emit animal links in `in_taxon` mouse/rat context with explicit `Derivation.transport` to human.",
        ],
        "recommended": "Option (a) now; weigh (c) as a structured species-transport upgrade.",
        "doc": "docs/g3-joins.md",
    },
    {
        "id": "dec-other-disease-quotes",
        "code": "G3.15s / D5",
        "area": "G3 Diseases",
        "priority": "medium",
        "node": "g3-small",
        "title": "Exclude symptom quotes whose sentence is explicitly about a different named disease?",
        "impact": "Tightens D5 rigor (moves 10 small-disease joins—9 in alpha-mannosidosis—to 'beside')",
        "context": "9 of alpha-mannosidosis's joined symptoms rest on sentences about mucopolysaccharidoses or pycnodysostosis rather than glycoprotein storage in general or alpha-mannosidosis itself.",
        "options": [
            "(a) Keep current joins.",
            "(b) Require sentence-level scope to be this disease, a superclass containing it, or the symptom mechanism in general; report other-disease quotes beside.",
        ],
        "recommended": "Option (b) (judged at sentence level, preserving general mechanism quotes in aHUS).",
        "doc": "docs/g3-joins.md",
    },
    {
        "id": "dec-contested-bar",
        "code": "G3.17q",
        "area": "Core & Logic",
        "priority": "medium",
        "node": "ext-eco",
        "title": "Should contested or refuted links (strong counter-evidence) still count toward G3 coverage?",
        "impact": "Aligns coverage metric with belief verdicts (affects Parkinson's GPNMB, MS IL7R, Cystinosis)",
        "context": "Parkinson's GPNMB has 3 papers that it lowers MAPK and 6 that it raises MAPK; Cystinosis's storage-to-tubule link also has counter-quotes (though a direct CTNS -> tubule backup holds 2 papers).",
        "options": [
            "(a) Count any link with >= 2 supporting papers regardless of opposing papers.",
            "(b) Count a link toward coverage only when its subjective-logic verdict is not contested or refuted.",
        ],
        "recommended": "Option (b) for disease joins (after adding Cystinosis's direct tubule backup link).",
        "doc": "docs/g3-joins.md",
    },
    {
        "id": "dec-quantifier-often",
        "code": "G1.13q-a",
        "area": "Core & Logic",
        "priority": "low",
        "node": "ext-quantity",
        "title": "Add an `often` quantifier between `some` and `most`, or reword 4 pinned A-level facts?",
        "impact": "Closes remaining Haiku/Opus split on AQA 3.8.2.3-1",
        "context": "Lean's `Quantifier` has `some` ('in some cases') and `most` ('in most cases'). Haiku rejects 'in some cases' when a pinned fact says malignant tumours 'often' receive chemotherapy/radiotherapy.",
        "options": [
            "(a) Add `Quantifier.often` to `BioLean/Claim.lean` (core rebuild).",
            "(b) Reword those 4 pinned facts to 'can / in some cases' where 'most' would overstate.",
            "(c) Leave as-is (Opus already marks the row whole).",
        ],
        "recommended": "Option (b) or (c) (avoids a core change for 1 row).",
        "doc": "docs/g1-judge.md",
    },
    {
        "id": "dec-d16-check",
        "code": "D16 Audit",
        "area": "Human Audit",
        "priority": "high",
        "node": "g1-headings",
        "title": "Human 20-row spot-check of A-level required facts (`data/alevel/required_facts.tsv`)",
        "impact": "Validates the Sonnet+Opus merge route powering 109 A-level heading rows (~30 min)",
        "context": "20 representative heading rows across sections 3.2 (cells/immunity) and 3.3 (exchange/transport) are pre-selected in `TODO.md` to verify no fact is wrong, off-topic, or missing.",
        "options": [
            "Review the 20 pre-selected rows in `spec.tsv` vs `required_facts.tsv` and log any corrections.",
        ],
        "recommended": "30-minute human review pass.",
        "doc": "TODO.md",
    },
    {
        "id": "dec-human-marks",
        "code": "Quote Audit",
        "area": "Human Audit",
        "priority": "high",
        "node": "pipe-quotes",
        "title": "Human 50-quote calibration audit of Haiku + Opus evidence marks",
        "impact": "Establishes human inter-annotator ground truth across G2 & G3 quotes (~1 hour)",
        "context": "Over 8,000 PMIDs have been extracted and audited by Opus + reviewer passes, plus `C26-a` recommends making the 44-second `pytest` CI workflow a required branch check on `main`.",
        "options": [
            "Sample 50 accepted/rejected quotes across Parkinson's, RA, aHUS, and CL cells, and enable `pytest` as a required GitHub check (`C26-a`).",
        ],
        "recommended": "1-hour human calibration pass + enable required `pytest` branch check.",
        "doc": "data/evidence/README.md",
    },
]

SETTLED_DECISIONS: list[dict[str, str]] = [
    {"code": "S1", "date": "2026-12-11", "summary": "Three 90% goals measured against external pinned lists; headline is always the lowest sub-list share."},
    {"code": "G1 Text", "date": "2026-12-11", "summary": "Never commit verbatim exam-board wording; store SHA-256 hashes + original paraphrases enforced by an 8-word copy test."},
    {"code": "G1 Scope", "date": "2026-12-12", "summary": "Headline G1 denominator = AQA 7402 knowledge rows; practical skills and OCR A check reported beside."},
    {"code": "D1", "date": "2026-12-13", "summary": "Genes join a disease model only via a mechanistic step they act on (GWAS association alone reported beside)."},
    {"code": "D3 & D4", "date": "2026-12-13", "summary": "Swapped 8 uncheckable small diseases for monogenic diseases with full checklists; dropped atypical monogenic subtype symptoms from Parkinson's (124 -> 58)."},
    {"code": "D5", "date": "2026-12-13", "summary": "No `is_a` inheritance of symptom quotes: the supporting sentence must name the checklist symptom itself."},
    {"code": "D8 & D9", "date": "2026-12-13", "summary": "Mouse evidence counts for CL cells (human-only printed beside), but parent/child cell stand-in markers and papers are forbidden."},
    {"code": "D11", "date": "2026-12-13", "summary": "Added `ProteinForm` (UniProt accession, range, PSI-MOD sites) to Lean core (`BioLean/ProteinForm.lean`, PR #104)."},
    {"code": "D12 & D13", "date": "2026-12-13", "summary": "Large-disease gene lists use Open Targets >= 0.7 + Mendelian tag; ChEMBL diagnostic imaging agents excluded."},
    {"code": "D16 & D17", "date": "2026-12-13", "summary": "Approved Sonnet+Opus merge route for 109 A-level heading rows and CC-BY Kimball *Biology* extraction."},
]

MILESTONES: list[dict[str, str]] = [
    {
        "date": "2026-12-24",
        "title": "5 Small Diseases >= 90% & All 30 Checklisted Diseases Modeled",
        "detail": "Cystinosis crossed 90.2% (83/92 symptoms), joining Sickle cell (96.4%), Malaria (93.3%), aHUS (90.5%), and Cystic fibrosis (90.5%); Duchenne MD reached 89.5% (1 step short). All 21 checklisted small diseases and 9/10 large diseases now compile in Lean.",
    },
    {
        "date": "2026-12-22–23",
        "title": "Large-Disease Gene Surge, SemMedDB Seeding & Retraction Gate",
        "detail": "Full-text sentence search + MGI knockout/GO step seeding lifted RA to 76.4%, Parkinson's to 69.2%, Alzheimer's to 68.6%, MS to 53.3%, Colorectal to 43.6%, and T1D to 41.9%. Added PubMed retraction screening (G3.43-d-d) and G2 CL cells reached 47.6%.",
    },
    {
        "date": "2026-12-21",
        "title": "Post-Outage Recovery, Malaria 93.3% & Cystic Fibrosis 90.5%",
        "detail": "Resumed coordinator after Dec 19–21 T3 server crash; made model-call cache writes atomic (`model_calls.py`), split `docs/g3-figures.md` & `changelog.d/` to eliminate PR merge conflicts, and pushed Malaria and CF past 90%.",
    },
    {
        "date": "2026-12-18–19",
        "title": "IUIS Inborn Errors > 90%, `Revision.lean` & GitHub Pages Launch",
        "detail": "IUIS inborn errors of immunity crossed 91.2% (510/559, 3rd G2 list >= 90%); `BioLean/Revision.lean` formalized superseded scientific theories (`G1.9l`); launched interactive tech-tree dashboard.",
    },
    {
        "date": "2026-12-13–16",
        "title": "G1 > 97%, `ProteinForm` (D11), aHUS 90.5% & Sickle Cell 96.4%",
        "detail": "AQA 7402 read-back coverage passed 97.7% (301 rows); D11 `ProteinForm` lifted full Reactome reactions from 26.3% to 92.8%; first two G3 disease models crossed 90%.",
    },
]


def _git_show_text(repo_root: Path, rev_path: str) -> str | None:
    try:
        return subprocess.check_output(
            ["git", "show", rev_path],
            cwd=repo_root,
            text=True,
            stderr=subprocess.DEVNULL,
        )
    except Exception:
        return None


def _snapshot_from_git_commit(
    repo_root: Path, sha: str, date_str: str, fallback: dict[str, Any]
) -> dict[str, Any] | None:
    g3_fig = _git_show_text(repo_root, f"{sha}:docs/g3-figures.md")
    todo_txt = _git_show_text(repo_root, f"{sha}:TODO.md")
    if not g3_fig and not todo_txt:
        return None

    point = dict(fallback)
    point["date"] = date_str
    point["label"] = dt.date.fromisoformat(date_str).strftime("%b %d")

    if todo_txt:
        m_g1 = re.search(r"\|\s*G1\s*\|\s*([0-9.]+)\s*percent", todo_txt)
        if m_g1:
            point["g1"] = float(m_g1.group(1))
        m_g2 = re.search(r"\|\s*G2\s*\|\s*([0-9.]+)\s*percent", todo_txt)
        if m_g2:
            val = float(m_g2.group(1))
            point["g2_min"] = val
            point["g2_cells"] = val

    cells_lean = _git_show_text(repo_root, f"{sha}:BioLean/Lib/Immune/Cells.lean")
    if cells_lean:
        c_tot = _parse_lean_theorem_nat(cells_lean, "cells_length") or 576
        c_cov = _parse_lean_theorem_nat(cells_lean, "with_all_paper")
        if c_cov is not None and c_tot > 0:
            c_pct = round(100.0 * c_cov / c_tot, 1)
            point["g2_cells"] = c_pct
            point["g2_min"] = min(c_pct, point.get("g2_processes", 100.0))

    if g3_fig:
        m_head = re.search(
            r"Headline:\s*(\d+)\s+of\s+10\s+large[^,]*,\s*(\d+)\s+of\s+100\s+small",
            g3_fig,
        )
        if m_head:
            point["g3_large_90"] = int(m_head.group(1))
            point["g3_small_90"] = int(m_head.group(2))
        for m_d in re.finditer(
            r"\(`([a-z0-9_]+)`\):\s*lowest\s+([0-9.]+)\s+percent", g3_fig
        ):
            slug, pct = m_d.group(1), float(m_d.group(2))
            if slug in HISTORY_DISEASE_SLUGS:
                point[slug] = pct

    return point


def _backfill_missing_git_days(
    repo_root: Path, history: list[dict[str, Any]], live_date_str: str
) -> list[dict[str, Any]]:
    if not history:
        return history
    known_dates = {row["date"] for row in history}
    latest_known = max(known_dates)
    if latest_known >= live_date_str:
        return history

    try:
        log_out = subprocess.check_output(
            [
                "git",
                "log",
                f"--since={latest_known}T00:00:00Z",
                "--format=%H %cI",
            ],
            cwd=repo_root,
            text=True,
            stderr=subprocess.DEVNULL,
        )
    except Exception:
        return history

    end_of_day_sha: dict[str, str] = {}
    for line in log_out.splitlines():
        parts = line.strip().split()
        if len(parts) != 2:
            continue
        sha, iso = parts
        d_str = iso[:10]
        if latest_known < d_str < live_date_str and d_str not in known_dates:
            # git log is reverse-chronological, so first seen for a date is end-of-day
            end_of_day_sha.setdefault(d_str, sha)

    if not end_of_day_sha:
        return history

    history_sorted = sorted(history, key=lambda r: r["date"])
    last_point = history_sorted[-1]
    for d_str in sorted(end_of_day_sha):
        snap = _snapshot_from_git_commit(
            repo_root, end_of_day_sha[d_str], d_str, last_point
        )
        if snap is not None:
            history_sorted.append(snap)
            last_point = snap
    return history_sorted


def update_history(
    history_path: Path,
    date_str: str,
    g1_sum: dict[str, Any],
    g2_sum: dict[str, Any],
    g3_sum: dict[str, Any],
    repo_root: Path = REPO_ROOT,
) -> list[dict[str, Any]]:
    history: list[dict[str, Any]] = []
    if history_path.exists():
        history = json.loads(history_path.read_text(encoding="utf-8"))

    history = _backfill_missing_git_days(repo_root, history, date_str)

    g2_map = {x["key"]: x for x in g2_sum["lists"]}
    d_map = {
        d["slug"]: d["lowest_share"]
        for d in (g3_sum["large_diseases"] + g3_sum["small_diseases"])
    }
    parsed = dt.date.fromisoformat(date_str)
    label = parsed.strftime("%b %d")

    live_point: dict[str, Any] = {
        "date": date_str,
        "label": label,
        "g1": g1_sum["share"],
        "g2_min": g2_sum["share"],
        "g2_cells": g2_map["cells"]["share"],
        "g2_processes": g2_map["processes"]["share"],
        "g2_iei": g2_map["iei"]["share"],
        "g2_reactions": g2_map["reactions"]["share"],
        "g2_reactions_full": g2_map["reactions"]["full_share"],
        "g2_genes": g2_map["genes"]["share"],
        "g3_large_90": g3_sum["large_at_90"],
        "g3_small_90": g3_sum["small_at_90"],
    }
    for slug in HISTORY_DISEASE_SLUGS:
        live_point[slug] = d_map.get(slug, 0.0)

    replaced = False
    for idx, row in enumerate(history):
        if row["date"] == date_str:
            history[idx] = live_point
            replaced = True
            break
    if not replaced:
        history.append(live_point)
    history.sort(key=lambda r: r["date"])
    return history


def render_progress_svg(payload: dict[str, Any], theme: str = "dark") -> str:
    """Render a standalone GitHub-compatible SVG summarizing trajectory & standings."""
    is_dark = theme == "dark"
    bg = "#0d1117" if is_dark else "#ffffff"
    card_bg = "#161b22" if is_dark else "#f6f8fa"
    border = "#30363d" if is_dark else "#d0d7de"
    fg = "#e6edf3" if is_dark else "#1f2328"
    muted = "#8b949e" if is_dark else "#57606a"
    grid = "#21262d" if is_dark else "#eaeef2"

    c_blue = "#58a6ff" if is_dark else "#0969da"
    c_green = "#3fb950" if is_dark else "#1a7f37"
    c_teal = "#39c5cf" if is_dark else "#097c87"
    c_cyan = "#79c0ff" if is_dark else "#218bff"
    c_amber = "#d29922" if is_dark else "#9a6700"
    c_orange = "#f78166" if is_dark else "#cf222e"
    c_purple = "#bc8cff" if is_dark else "#8250df"
    c_pink = "#ff7b72" if is_dark else "#bf3989"

    hist = payload["history"]
    g1_sum = payload["g1"]
    g2_sum = payload["g2"]
    g3_sum = payload["g3"]
    meta = payload["meta"]

    W, H = 980, 420
    out: list[str] = [
        f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {W} {H}" width="{W}" height="{H}" font-family="-apple-system,BlinkMacSystemFont,\'Segoe UI\',Helvetica,Arial,sans-serif">',
        f'  <rect width="{W}" height="{H}" rx="10" fill="{bg}" stroke="{border}" stroke-width="1"/>',
    ]

    # Header bar
    title_txt = "BioLean Formalization Trajectory &amp; Benchmark Standings"
    sub_txt = (
        f"As of {html_mod.escape(meta['date'])} ({html_mod.escape(meta['sha'])}) · "
        f"{meta['lean_file_count']} Lean modules · "
        f"G1 {g1_sum['share']:.1f}% ✓ · "
        f"G2 {g2_sum['share']:.1f}% · "
        f"G3 {g3_sum['small_at_90']}/100 small ≥90% ({g3_sum['large_modeled'] + g3_sum['small_modeled']} diseases modeled)"
    )
    out.append(f'  <text x="24" y="30" font-size="15" font-weight="700" fill="{fg}">{title_txt}</text>')
    out.append(f'  <text x="24" y="48" font-size="11.5" fill="{muted}">{sub_txt}</text>')

    # Left card: Trajectory line chart
    lx, ly, lw, lh = 20, 62, 575, 340
    out.append(f'  <rect x="{lx}" y="{ly}" width="{lw}" height="{lh}" rx="8" fill="{card_bg}" stroke="{border}" stroke-width="1"/>')
    out.append(f'  <text x="{lx + 16}" y="{ly + 24}" font-size="12.5" font-weight="700" fill="{fg}">Coverage Trajectory Over Time (90% Target Dashed)</text>')

    px0, py0, pw, ph = lx + 44, ly + 42, lw - 64, 210
    times = [
        dt.date.fromisoformat(h["date"]).toordinal()
        for h in hist
    ]
    t_min = min(times) if times else 0
    t_max = max(times) if times else 1

    def x_of(idx: int) -> float:
        if t_max == t_min:
            return px0 + pw / 2
        return px0 + ((times[idx] - t_min) / (t_max - t_min)) * pw

    def y_of(pct: float) -> float:
        clamped = max(0.0, min(100.0, pct))
        return py0 + ph - (clamped / 100.0) * ph

    for pct in (0, 25, 50, 75, 100):
        yy = y_of(pct)
        out.append(f'  <line x1="{px0}" y1="{yy:.1f}" x2="{px0 + pw}" y2="{yy:.1f}" stroke="{grid}" stroke-width="1"/>')
        out.append(f'  <text x="{px0 - 7}" y="{yy + 3.5:.1f}" text-anchor="end" font-size="10" fill="{muted}">{pct}%</text>')

    y90 = y_of(90)
    out.append(f'  <line x1="{px0}" y1="{y90:.1f}" x2="{px0 + pw}" y2="{y90:.1f}" stroke="{muted}" stroke-width="1.3" stroke-dasharray="5 4"/>')
    out.append(f'  <text x="{px0 + 5}" y="{y90 - 4:.1f}" font-size="9.5" font-weight="600" fill="{muted}">90% goal</text>')

    # X-axis ticks (avoid crowding by labelling key dates)
    label_indices = {0, len(hist) - 1}
    step = max(1, len(hist) // 6)
    for idx in range(0, len(hist), step):
        label_indices.add(idx)
    if len(hist) > 4:
        label_indices.discard(len(hist) - 2)
    for idx in sorted(label_indices):
        xx = x_of(idx)
        out.append(f'  <text x="{xx:.1f}" y="{py0 + ph + 16:.1f}" text-anchor="middle" font-size="9.5" fill="{muted}">{html_mod.escape(hist[idx]["label"])}</text>')

    series_cfg = [
        ("g1", "G1 A-Level", c_blue, ""),
        ("sickle_cell_disease", "Sickle Cell", c_green, ""),
        ("malaria", "Malaria", c_teal, ""),
        ("cystinosis", "Cystinosis", c_cyan, ""),
        ("duchenne_muscular_dystrophy", "Duchenne MD", c_pink, "4 2"),
        ("rheumatoid_arthritis", "Rheumatoid Arth.", c_orange, ""),
        ("parkinsons", "Parkinson's", c_amber, ""),
        ("g2_min", "G2 Immune (min)", c_purple, ""),
    ]

    for key, _lbl, col, dash in series_cfg:
        pts = " ".join(f"{x_of(i):.1f},{y_of(float(h.get(key, 0.0))):.1f}" for i, h in enumerate(hist))
        dash_attr = f' stroke-dasharray="{dash}"' if dash else ""
        out.append(f'  <polyline fill="none" stroke="{col}" stroke-width="2.2"{dash_attr} stroke-linejoin="round" stroke-linecap="round" points="{pts}"/>')
        if hist:
            last_v = float(hist[-1].get(key, 0.0))
            out.append(f'  <circle cx="{x_of(len(hist) - 1):.1f}" cy="{y_of(last_v):.1f}" r="3.2" fill="{col}"/>')

    # Compact 2-row legend inside Left Card
    leg_y0 = py0 + ph + 34
    for idx, (key, lbl, col, _dash) in enumerate(series_cfg):
        col_idx = idx % 4
        row_idx = idx // 4
        lx_i = lx + 16 + col_idx * 138
        ly_i = leg_y0 + row_idx * 18
        val = float(hist[-1].get(key, 0.0)) if hist else 0.0
        out.append(f'  <rect x="{lx_i}" y="{ly_i - 7}" width="10" height="3" rx="1.5" fill="{col}"/>')
        out.append(f'  <text x="{lx_i + 14}" y="{ly_i - 2}" font-size="10" fill="{fg}">{html_mod.escape(lbl)} <tspan fill="{muted}">{val:.1f}%</tspan></text>')

    # Right card: Standings bars (G2 5 lists + Top Large & Small G3 models)
    rx, ry, rw, rh = 609, 62, 351, 340
    out.append(f'  <rect x="{rx}" y="{ry}" width="{rw}" height="{rh}" rx="8" fill="{card_bg}" stroke="{border}" stroke-width="1"/>')
    out.append(f'  <text x="{rx + 16}" y="{ry + 24}" font-size="12.5" font-weight="700" fill="{fg}">Current Sub-List &amp; Lead Disease Floors</text>')

    g2_map = {x["key"]: x["share"] for x in g2_sum["lists"]}
    d_map = {
        d["slug"]: d["lowest_share"]
        for d in (g3_sum["large_diseases"] + g3_sum["small_diseases"])
    }
    bars = [
        ("G2 · Immune Genes (1,364)", g2_map["genes"], c_green),
        ("G2 · Reactome Reactions (1,917)", g2_map["reactions"], c_green),
        ("G1 · AQA Biology Rows (301)", g1_sum["share"], c_blue),
        ("G3 · Sickle Cell (small)", d_map.get("sickle_cell_disease", 0.0), c_green),
        ("G3 · Malaria (small)", d_map.get("malaria", 0.0), c_green),
        ("G2 · IUIS Inborn Errors (559)", g2_map["iei"], c_green),
        ("G3 · aHUS &amp; Cystic Fibrosis", d_map.get("cystic_fibrosis", 0.0), c_green),
        ("G3 · Cystinosis (small)", d_map.get("cystinosis", 0.0), c_green),
        ("G3 · Duchenne MD (small)", d_map.get("duchenne_muscular_dystrophy", 0.0), c_teal),
        ("G3 · Rheumatoid Arthritis (large)", d_map.get("rheumatoid_arthritis", 0.0), c_orange),
        ("G3 · Parkinson's / Alzheimer's", d_map.get("parkinsons", 0.0), c_amber),
        ("G2 · GO Processes / CL Cells", g2_map["cells"], c_purple),
    ]

    bx0 = rx + 16
    bw = rw - 32
    by = ry + 40
    for label_html, val, col in bars:
        out.append(f'  <text x="{bx0}" y="{by}" font-size="10" fill="{fg}">{label_html}</text>')
        out.append(f'  <text x="{bx0 + bw}" y="{by}" text-anchor="end" font-size="10" font-weight="600" fill="{muted}">{val:.1f}%</text>')
        out.append(f'  <rect x="{bx0}" y="{by + 4}" width="{bw}" height="6" rx="3" fill="{grid}"/>')
        fill_w = max(2.0, min(1.0, val / 100.0) * bw)
        out.append(f'  <rect x="{bx0}" y="{by + 4}" width="{fill_w:.1f}" height="6" rx="3" fill="{col}"/>')
        tick_x = bx0 + 0.90 * bw
        out.append(f'  <line x1="{tick_x:.1f}" y1="{by + 2.5:.1f}" x2="{tick_x:.1f}" y2="{by + 11.5:.1f}" stroke="{muted}" stroke-width="1.2"/>')
        by += 24

    out.append("</svg>\n")
    return "\n".join(out)


def build_site_payload(
    repo_root: Path = REPO_ROOT, history_path: Path = HISTORY_PATH
) -> dict[str, Any]:
    git = git_info(repo_root)
    g1_sum = compute_g1_summary(repo_root)
    g2_sum = compute_g2_summary(repo_root)
    g3_sum = compute_g3_summary(repo_root)
    board = parse_todo_board(repo_root)
    tree = build_tech_tree(g1_sum, g2_sum, g3_sum)
    history = update_history(
        history_path, git["date"], g1_sum, g2_sum, g3_sum, repo_root=repo_root
    )

    return {
        "meta": git,
        "g1": g1_sum,
        "g2": g2_sum,
        "g3": g3_sum,
        "board": {
            "in_progress": board["in_progress"],
            "raw_blocked_count": board["raw_blocked_count"],
        },
        "tech_tree": tree,
        "decisions": DECISIONS,
        "settled_decisions": SETTLED_DECISIONS,
        "milestones": MILESTONES,
        "history": history,
    }


def render_site(
    out_dir: Path = DEFAULT_SITE_DIR,
    repo_root: Path = REPO_ROOT,
    history_path: Path = HISTORY_PATH,
    docs_assets_dir: Path | None = None,
) -> dict[str, Any]:
    payload = build_site_payload(repo_root=repo_root, history_path=history_path)
    out_dir.mkdir(parents=True, exist_ok=True)
    data_json = json.dumps(payload, indent=2, ensure_ascii=False)
    (out_dir / "data.json").write_text(data_json + "\n", encoding="utf-8")
    (out_dir / ".nojekyll").write_text("", encoding="utf-8")

    dark_svg = render_progress_svg(payload, theme="dark")
    light_svg = render_progress_svg(payload, theme="light")
    (out_dir / "progress-dark.svg").write_text(dark_svg, encoding="utf-8")
    (out_dir / "progress-light.svg").write_text(light_svg, encoding="utf-8")

    if docs_assets_dir is not None:
        docs_assets_dir.mkdir(parents=True, exist_ok=True)
        (docs_assets_dir / "progress-dark.svg").write_text(dark_svg, encoding="utf-8")
        (docs_assets_dir / "progress-light.svg").write_text(light_svg, encoding="utf-8")

    template = TEMPLATE_PATH.read_text(encoding="utf-8")
    inline_json = json.dumps(payload, ensure_ascii=False).replace("</", "<\\/")
    html = template.replace("__BIOLEAN_INLINE_DATA__", inline_json)
    (out_dir / "index.html").write_text(html, encoding="utf-8")
    return payload


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--out-dir",
        type=Path,
        default=DEFAULT_SITE_DIR,
        help="Output directory for index.html and data.json (default: site/).",
    )
    parser.add_argument(
        "--no-docs-svg",
        action="store_true",
        help="Skip updating docs/assets/progress-{dark,light}.svg.",
    )
    args = parser.parse_args(argv)
    assets_dir = None if args.no_docs_svg else DEFAULT_DOCS_ASSETS_DIR
    payload = render_site(out_dir=args.out_dir, docs_assets_dir=assets_dir)
    print(
        f"Built site in {args.out_dir}: "
        f"G1={payload['g1']['share']}%, "
        f"G2={payload['g2']['share']}%, "
        f"G3={payload['g3']['large_at_90']}/10 large & {payload['g3']['small_at_90']}/100 small, "
        f"{len(payload['tech_tree']['nodes'])} tech-tree nodes, "
        f"{len(payload['decisions'])} decisions, "
        f"{len(payload['history'])} history points."
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
