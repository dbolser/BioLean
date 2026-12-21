"""G3.26-g: curated cancer- and disease-gene sources as seed papers for unjoined checklist genes.

Colorectal cancer's gene checklist (`data/diseases/checklists/colorectal_cancer/genes.tsv`) is joined one sentence
search at a time. Before more per-gene searches (TODO rule 4), this script checks the open, script-fetchable curated
sources that cite PubMed IDs behind a gene's cancer or Mendelian-syndrome call, measures how many unjoined checklist
genes get at least one seed, and can splice unread seeds into `<slug>_join_links.json`.

Sources excluded by licence or structure:
  - COSMIC Cancer Gene Census direct (`cancer.sanger.ac.uk/census`): redirects to `/cosmic/login` and restricts free
    use to internal non-profit academic R&D, with redistribution prohibited (`cosmickb.org/licensing/`).
  - OncoKB (`oncokb.org`) and Cancer Genome Interpreter (`cancergenomeinterpreter.org`): academic/non-commercial terms
    only, no redistribution.
  - IntOGen (`intogen.org`, CC0 1.0): computational mutational-driver pipeline (`Compendium_Cancer_Genes.tsv` has no
    PMID column; `cohorts.tsv` cites only consortium cohort papers such as TCGA Pan-Cancer 24071849 and ICGC 21930502).
  - Network of Cancer Genes (`www.network-cancer-genes.org`, `ncg.kcl.ac.uk`): host unreachable (connection timeout).

Usable open sources fetched here:
  cgc_hallmarks  Open Targets Platform v4 `target.hallmarks` (CC0 1.0; frozen 22.02 Cancer Gene Census gene-level
                 hallmarks and functional attributes, cleared for unrestricted use by all Open Targets users).
  cgc_somatic    Open Targets Platform v4 `disease.evidences(datasourceIds: ["cancer_gene_census"])` (CC0 1.0; COSMIC
                 somatic mutation studies in colorectal tumours, excluding D6 own-syndrome subtypes and non-colorectal
                 anal/appendiceal/melanoma/lymphoma/neuroendocrine descendants). Kept separate from `CALL_SOURCES`
                 because multi-gene exome screens dominate its counts (e.g. 439 PMIDs on BRAF).
  civic          CIViC nightly TSV releases (`civicdb.org`, CC0 1.0; ClinGen Somatic Cancer's curation platform),
                 accepted PubMed-backed colorectal evidence items.
  clingen        ClinGen Gene-Disease Validity CSV + online curation reports (`clinicalgenome.org`, CC0 1.0), positive
                 classifications (`Definitive`, `Strong`, `Moderate`, `Limited`) on matching syndromes.
  gencc          GenCC submissions TSV (`thegencc.org`, CC0 1.0), `Definitive`/`Strong`/`Moderate` rows on matching
                 syndromes citing `submitted_as_pmids`.
  uniprot        UniProtKB/Swiss-Prot reviewed human REST records (`uniprot.org`, CC BY 4.0), `DISEASE` comments for
                 matching syndromes citing PubMed IDs.

Usage:
    uv run python scripts/diseases/cancer_gene_seeds.py measure [colorectal_cancer]
    uv run python scripts/diseases/cancer_gene_seeds.py seed colorectal_cancer [--sources cgc_hallmarks,civic,...]
"""
from __future__ import annotations

import argparse
import csv
import hashlib
import io
import json
import re
import sys
import urllib.parse
import urllib.request
from collections import defaultdict
from pathlib import Path
from typing import Any

sys.path.insert(0, str(Path(__file__).resolve().parent))
sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "coverage"))
sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "evidence"))
import g3  # noqa: E402
import links_file as lf  # noqa: E402
from build_disease_data import DEFAULT_CACHE_DIR, OT_GRAPHQL_URL, OWN_SYNDROME_SUBTYPES, REPO_ROOT  # noqa: E402

EVIDENCE_DIR = REPO_ROOT / "data" / "evidence"
DISEASES_DIR = REPO_ROOT / "data" / "diseases"
OUT_TSV = DISEASES_DIR / "joins" / "cancer_gene_seeds.tsv"
SUMMARY_TSV = DISEASES_DIR / "joins" / "cancer_gene_seeds_summary.tsv"

CIVIC_EVIDENCE_URL = "https://civicdb.org/downloads/nightly/nightly-ClinicalEvidenceSummaries.tsv"
CIVIC_MP_URL = "https://civicdb.org/downloads/nightly/nightly-MolecularProfileSummaries.tsv"
CIVIC_VARIANTS_URL = "https://civicdb.org/downloads/nightly/nightly-VariantSummaries.tsv"
CLINGEN_CSV_URL = "https://search.clinicalgenome.org/kb/gene-validity/download"
GENCC_TSV_URL = "https://search.thegencc.org/download/action/submissions-export-tsv"
UNIPROT_SEARCH_URL = "https://rest.uniprot.org/uniprotkb/search"

CALL_SOURCES = ("cgc_hallmarks", "civic", "clingen", "gencc", "uniprot")
ALL_SOURCES = (*CALL_SOURCES, "cgc_somatic")

CLINGEN_POSITIVE = frozenset({"Definitive", "Strong", "Moderate", "Limited"})
GENCC_POSITIVE = frozenset({"Definitive", "Strong", "Moderate"})

# Disease-matching rules per disease slug (colorectal cancer and its hereditary polyposis / Lynch syndromes).
DISEASE_TERMS: dict[str, tuple[str, ...]] = {
    "colorectal_cancer": (
        "colorectal", "colon", "rectal", "rectum", "cecum", "lynch", "mismatch repair", "polyposis",
    ),
}
DISEASE_EXCLUDES: dict[str, tuple[str, ...]] = {
    "colorectal_cancer": (
        "stromal", "neuroendocrine", "carcinoid", "melanoma", "lymphoma", "anal ", "anus ", "appendix", "appendiceal",
    ),
}

COLUMNS = [
    "slug", "gene", "hgnc_id", "link_id", "step_index", "source",
    "pmids", "new_seed_pmids", "unread_pmids", "detail",
]
SUMMARY_COLUMNS = [
    "slug", "source", "unjoined_genes", "with_seed", "placed_genes",
    "placed_with_seed", "placed_with_new_seed", "placed_with_unread_seed",
    "unplaced_with_seed", "distinct_pmids",
]

UA = {"User-Agent": "biolean/0.1 (cancer_gene_seeds.py)"}


def matches_disease(text: str, slug: str) -> bool:
    """Whether a disease label names `slug` or one of its syndromes without naming an excluded tumour type."""
    low = text.lower()
    terms = DISEASE_TERMS.get(slug, (slug.replace("_", " "),))
    excludes = DISEASE_EXCLUDES.get(slug, ())
    return any(t in low for t in terms) and not any(x in low for x in excludes)


def cached_get(url: str, cache_dir: Path, name: str, timeout: int = 45) -> str:
    path = cache_dir / name
    if not path.exists():
        path.parent.mkdir(parents=True, exist_ok=True)
        req = urllib.request.Request(url, headers=UA)
        with urllib.request.urlopen(req, timeout=timeout) as resp:
            path.write_bytes(resp.read())
    return path.read_text(encoding="utf-8", errors="replace")


def ot_post(query: str, variables: dict[str, Any] | None = None, timeout: int = 45) -> dict[str, Any]:
    payload = json.dumps({"query": query, "variables": variables or {}}).encode("utf-8")
    req = urllib.request.Request(OT_GRAPHQL_URL, payload, {"Content-Type": "application/json", **UA})
    with urllib.request.urlopen(req, timeout=timeout) as resp:
        body = json.load(resp)
    if "errors" in body:
        raise RuntimeError(f"Open Targets GraphQL error: {body['errors']}")
    return body["data"]


def resolve_ensembl_ids(genes_rows: list[dict[str, str]], cache_dir: Path) -> dict[str, str]:
    """Gene symbol -> Ensembl gene ID from checklist `submitters`, falling back to Open Targets search for GenCC rows."""
    out: dict[str, str] = {}
    missing: list[str] = []
    for row in genes_rows:
        sym = row["gene_symbol"].strip()
        parts = [p.strip() for p in row.get("submitters", "").split(";")]
        ensg = next((p for p in parts if p.startswith("ENSG")), "")
        if ensg:
            out[sym] = ensg
        else:
            missing.append(sym)
    if missing:
        cache_path = cache_dir / "ensembl_lookup.json"
        cached = json.loads(cache_path.read_text(encoding="utf-8")) if cache_path.exists() else {}
        for sym in missing:
            if sym not in cached:
                q = 'query($q: String!) { search(queryString: $q, entityNames: ["target"]) { hits { id name } } }'
                hits = ot_post(q, {"q": sym})["search"]["hits"]
                hit = next((h for h in hits if h.get("name") == sym), hits[0] if hits else None)
                if hit:
                    cached[sym] = hit["id"]
            if sym in cached:
                out[sym] = cached[sym]
        cache_path.parent.mkdir(parents=True, exist_ok=True)
        cache_path.write_text(json.dumps(cached, indent=2) + "\n", encoding="utf-8")
    return out


def parse_cgc_hallmarks(targets_data: dict[str, Any]) -> dict[str, tuple[list[str], str]]:
    """Parse Open Targets `target.hallmarks` alias map -> {symbol: (pmids, detail)}."""
    out: dict[str, tuple[list[str], str]] = {}
    for key, target in sorted(targets_data.items()):
        if not key.startswith("t_") or not target:
            continue
        hm = target.get("hallmarks") or {}
        ch = hm.get("cancerHallmarks") or []
        attrs = hm.get("attributes") or []
        pmids = list(dict.fromkeys(
            str(x["pmid"]) for x in [*ch, *attrs] if x.get("pmid") and str(x["pmid"]).isdigit()
        ))
        if pmids:
            roles = list(dict.fromkeys(a["description"] for a in attrs if a.get("name") == "role in cancer" and a.get("description")))
            labels = list(dict.fromkeys(c["label"] for c in ch if c.get("label")))
            parts = []
            if roles:
                parts.append("role=" + "/".join(roles))
            if labels:
                parts.append("hallmarks=" + ", ".join(labels[:4]))
            out[target["approvedSymbol"]] = (pmids, "; ".join(parts) or "CGC attributes")
    return out


def fetch_cgc_hallmarks(ensg_by_gene: dict[str, str], cache_dir: Path) -> dict[str, tuple[list[str], str]]:
    key = hashlib.sha256(json.dumps(sorted(ensg_by_gene.items())).encode()).hexdigest()[:12]
    cache_path = cache_dir / f"ot_cgc_hallmarks_{key}.json"
    if not cache_path.exists():
        items = sorted(ensg_by_gene.items())
        data: dict[str, Any] = {}
        for chunk_start in range(0, len(items), 30):
            chunk = items[chunk_start:chunk_start + 30]
            aliases = "\n".join(
                f'  t_{chunk_start + i}: target(ensemblId: "{eid}") {{ approvedSymbol hallmarks {{ '
                f'attributes {{ name description pmid }} cancerHallmarks {{ label impact description pmid }} }} }}'
                for i, (_, eid) in enumerate(chunk)
            )
            data.update(ot_post(f"query {{\n{aliases}\n}}"))
        cache_path.parent.mkdir(parents=True, exist_ok=True)
        cache_path.write_text(json.dumps(data, indent=2) + "\n", encoding="utf-8")
    return parse_cgc_hallmarks(json.loads(cache_path.read_text(encoding="utf-8")))


def parse_cgc_somatic(rows: list[dict[str, Any]], slug: str, mondo_id: str) -> dict[str, tuple[list[str], str]]:
    """Parse Open Targets `cancer_gene_census` evidence rows -> {symbol: (pmids, detail)}."""
    excluded_subtypes = {k.replace(":", "_") for k in OWN_SYNDROME_SUBTYPES.get(mondo_id, {})}
    by_gene: dict[str, dict[str, None]] = defaultdict(dict)
    diseases: dict[str, dict[str, None]] = defaultdict(dict)
    for row in rows:
        disease = row.get("disease") or {}
        did = disease.get("id", "")
        dname = disease.get("name", "")
        if did in excluded_subtypes or not matches_disease(dname, slug):
            continue
        sym = (row.get("target") or {}).get("approvedSymbol", "")
        for pmid in row.get("literature") or []:
            s = str(pmid).strip()
            if s.isdigit():
                by_gene[sym][s] = None
                diseases[sym][dname] = None
    return {
        sym: (list(pmids), ", ".join(list(diseases[sym])[:3]))
        for sym, pmids in by_gene.items()
        if pmids
    }


def fetch_cgc_somatic(slug: str, mondo_id: str, ensg_by_gene: dict[str, str], cache_dir: Path) -> dict[str, tuple[list[str], str]]:
    efo_id = mondo_id.replace(":", "_")
    key = hashlib.sha256(json.dumps([efo_id, sorted(ensg_by_gene.values())]).encode()).hexdigest()[:12]
    cache_path = cache_dir / f"ot_cgc_somatic_{efo_id}_{key}.json"
    if not cache_path.exists():
        query = """
        query($efoId: String!, $ids: [String!]!, $cursor: String) {
          disease(efoId: $efoId) {
            evidences(ensemblIds: $ids, datasourceIds: ["cancer_gene_census"], enableIndirect: true, size: 500, cursor: $cursor) {
              cursor
              rows { target { approvedSymbol } disease { id name } literature }
            }
          }
        }
        """
        all_rows: list[dict[str, Any]] = []
        cursor = None
        ids = sorted(set(ensg_by_gene.values()))
        while True:
            ev = ot_post(query, {"efoId": efo_id, "ids": ids, "cursor": cursor})["disease"]["evidences"]
            rows = ev.get("rows") or []
            all_rows.extend(rows)
            cursor = ev.get("cursor")
            if not cursor or not rows:
                break
        cache_path.parent.mkdir(parents=True, exist_ok=True)
        cache_path.write_text(json.dumps(all_rows, indent=2) + "\n", encoding="utf-8")
    return parse_cgc_somatic(json.loads(cache_path.read_text(encoding="utf-8")), slug, mondo_id)


def parse_civic(evidence_tsv: str, mp_tsv: str, variants_tsv: str, slug: str) -> dict[str, tuple[list[str], str]]:
    """Parse CIViC nightly TSVs -> {symbol: (pmids, detail)} for accepted PubMed rows on `slug`."""
    var_to_gene = {
        r["variant_id"].strip(): r["gene"].strip()
        for r in csv.DictReader(io.StringIO(variants_tsv), delimiter="\t")
        if r.get("variant_id") and r.get("gene")
    }
    mp_to_genes: dict[str, list[str]] = {}
    for r in csv.DictReader(io.StringIO(mp_tsv), delimiter="\t"):
        genes = list(dict.fromkeys(
            var_to_gene[vid] for vid in re.findall(r"\d+", r.get("variant_ids", "")) if vid in var_to_gene
        ))
        if genes:
            mp_to_genes[r["molecular_profile_id"].strip()] = genes
    by_gene: dict[str, dict[str, None]] = defaultdict(dict)
    etypes: dict[str, dict[str, None]] = defaultdict(dict)
    for r in csv.DictReader(io.StringIO(evidence_tsv), delimiter="\t"):
        if r.get("evidence_status", "").strip().lower() != "accepted":
            continue
        if r.get("source_type", "").strip() != "PubMed":
            continue
        pmid = r.get("citation_id", "").strip()
        if not pmid.isdigit() or not matches_disease(r.get("disease", ""), slug):
            continue
        for gene in mp_to_genes.get(r.get("molecular_profile_id", "").strip(), ()):
            by_gene[gene][pmid] = None
            if r.get("evidence_type"):
                etypes[gene][r["evidence_type"].strip()] = None
    return {
        gene: (list(pmids), "/".join(etypes[gene]))
        for gene, pmids in by_gene.items()
        if pmids
    }


def fetch_civic(slug: str, cache_dir: Path) -> dict[str, tuple[list[str], str]]:
    ev = cached_get(CIVIC_EVIDENCE_URL, cache_dir, "civic_evidence.tsv")
    mp = cached_get(CIVIC_MP_URL, cache_dir, "civic_mp.tsv")
    va = cached_get(CIVIC_VARIANTS_URL, cache_dir, "civic_variants.tsv")
    return parse_civic(ev, mp, va, slug)


def parse_clingen_csv(csv_text: str, hgnc_to_gene: dict[str, str], slug: str, mondo_id: str) -> list[tuple[str, str, str, str]]:
    """Return matching positive ClinGen rows as `(gene, classification, disease_label, report_url)`."""
    excluded = set(OWN_SYNDROME_SUBTYPES.get(mondo_id, {}))
    lines = [ln for ln in csv_text.splitlines() if ln.strip() and not ln.startswith('"+')]
    start = next((i for i, ln in enumerate(lines) if ln.startswith('"GENE SYMBOL"')), None)
    if start is None:
        raise ValueError("ClinGen CSV header not found")
    out: list[tuple[str, str, str, str]] = []
    for r in csv.DictReader(lines[start:]):
        hgnc = r.get("GENE ID (HGNC)", "").strip()
        sym = hgnc_to_gene.get(hgnc) or r.get("GENE SYMBOL", "").strip()
        if sym not in hgnc_to_gene.values():
            continue
        cls = r.get("CLASSIFICATION", "").strip()
        d_mondo = r.get("DISEASE ID (MONDO)", "").strip()
        d_label = r.get("DISEASE LABEL", "").strip()
        url = r.get("ONLINE REPORT", "").strip()
        if cls not in CLINGEN_POSITIVE or d_mondo in excluded or not url:
            continue
        if d_mondo == mondo_id or matches_disease(d_label, slug):
            out.append((sym, cls, d_label, url))
    return out


def report_pmids(report_html: str) -> list[str]:
    """Extract PubMed IDs linked on a ClinGen gene-validity report page, in first-seen order."""
    return list(dict.fromkeys(re.findall(r"pubmed\.ncbi\.nlm\.nih\.gov/(\d+)", report_html)))


def fetch_clingen(slug: str, mondo_id: str, hgnc_to_gene: dict[str, str], cache_dir: Path) -> dict[str, tuple[list[str], str]]:
    csv_text = cached_get(CLINGEN_CSV_URL, cache_dir, "clingen_validity.csv")
    by_gene: dict[str, dict[str, None]] = defaultdict(dict)
    details: dict[str, list[str]] = defaultdict(list)
    for gene, cls, d_label, url in parse_clingen_csv(csv_text, hgnc_to_gene, slug, mondo_id):
        tag = re.sub(r"[^A-Za-z0-9_.-]", "_", url.rsplit("/", 1)[-1])[:80]
        html = cached_get(url, cache_dir / "clingen_reports", f"{tag}.html")
        pmids = report_pmids(html)
        for p in pmids:
            by_gene[gene][p] = None
        if pmids:
            details[gene].append(f"{cls}: {d_label}")
    return {g: (list(ps), "; ".join(dict.fromkeys(details[g]))) for g, ps in by_gene.items() if ps}


def parse_gencc(tsv_text: str, hgnc_to_gene: dict[str, str], slug: str, mondo_id: str) -> dict[str, tuple[list[str], str]]:
    """Parse GenCC TSV -> {symbol: (pmids, detail)} for positive rows on `slug`."""
    excluded = set(OWN_SYNDROME_SUBTYPES.get(mondo_id, {}))
    by_gene: dict[str, dict[str, None]] = defaultdict(dict)
    subs: dict[str, dict[str, None]] = defaultdict(dict)
    for r in csv.DictReader(io.StringIO(tsv_text), delimiter="\t"):
        hgnc = r.get("gene_curie", "").strip()
        gene = hgnc_to_gene.get(hgnc) or r.get("gene_symbol", "").strip()
        if gene not in hgnc_to_gene.values():
            continue
        cls = r.get("classification_title", "").strip()
        d_curie = r.get("disease_curie", "").strip()
        d_title = f"{r.get('disease_title', '')} {r.get('submitted_as_disease_name', '')}".strip()
        if cls not in GENCC_POSITIVE or d_curie in excluded:
            continue
        if d_curie != mondo_id and not matches_disease(d_title, slug):
            continue
        pmids = re.findall(r"\b\d{5,9}\b", r.get("submitted_as_pmids", ""))
        for p in pmids:
            by_gene[gene][p] = None
        if pmids and r.get("submitter_title"):
            subs[gene][f"{r['submitter_title'].strip()} ({cls})"] = None
    return {g: (list(ps), "; ".join(subs[g])) for g, ps in by_gene.items() if ps}


def fetch_gencc(slug: str, mondo_id: str, hgnc_to_gene: dict[str, str], cache_dir: Path) -> dict[str, tuple[list[str], str]]:
    return parse_gencc(cached_get(GENCC_TSV_URL, cache_dir, "gencc.tsv"), hgnc_to_gene, slug, mondo_id)


def parse_uniprot(results: list[dict[str, Any]], target_genes: set[str], slug: str) -> dict[str, tuple[list[str], str]]:
    """Parse UniProt JSON `results` -> {symbol: (pmids, detail)} from matching `DISEASE` comments."""
    by_gene: dict[str, dict[str, None]] = defaultdict(dict)
    diseases: dict[str, dict[str, None]] = defaultdict(dict)
    for entry in results:
        names = [g["geneName"]["value"] for g in entry.get("genes", []) if "geneName" in g]
        gene = next((n for n in names if n in target_genes), None)
        if not gene:
            continue
        for comment in entry.get("comments", []):
            if comment.get("commentType") != "DISEASE":
                continue
            d_obj = comment.get("disease") or {}
            d_id = d_obj.get("diseaseId", "")
            if not matches_disease(d_id, slug):
                continue
            for ev in d_obj.get("evidences", []) + [
                ev for note in comment.get("texts", []) for ev in note.get("evidences", [])
            ]:
                if ev.get("source") == "PubMed" and str(ev.get("id", "")).isdigit():
                    by_gene[gene][str(ev["id"])] = None
                    diseases[gene][d_id] = None
    return {g: (list(ps), "; ".join(diseases[g])) for g, ps in by_gene.items() if ps}


def fetch_uniprot(slug: str, genes: set[str], cache_dir: Path) -> dict[str, tuple[list[str], str]]:
    ordered = sorted(genes)
    key = hashlib.sha256(" ".join(ordered).encode()).hexdigest()[:12]
    cache_path = cache_dir / f"uniprot_{key}.json"
    if not cache_path.exists():
        results: list[dict[str, Any]] = []
        for i in range(0, len(ordered), 45):
            chunk = ordered[i:i + 45]
            query = "reviewed:true AND organism_id:9606 AND (" + " OR ".join(f"gene_exact:{g}" for g in chunk) + ")"
            url = UNIPROT_SEARCH_URL + "?" + urllib.parse.urlencode({"query": query, "format": "json", "size": "100"})
            req = urllib.request.Request(url, headers=UA)
            with urllib.request.urlopen(req, timeout=45) as resp:
                results.extend(json.load(resp).get("results", []))
        cache_path.parent.mkdir(parents=True, exist_ok=True)
        cache_path.write_text(json.dumps(results, indent=2) + "\n", encoding="utf-8")
    return parse_uniprot(json.loads(cache_path.read_text(encoding="utf-8")), genes, slug)


def read_pairs(slug: str) -> set[tuple[str, str]]:
    """(link id, PMID) already present in any `marks.tsv` under `data/evidence/<slug>/`."""
    folder = EVIDENCE_DIR / slug
    if not folder.exists():
        return set()
    return {
        (r["link"], r["pmid"])
        for path in sorted(folder.glob("*/marks.tsv"))
        for r in g3.read_tsv(path)
    }


def disease_state(slug: str) -> tuple[str, dict[str, str], dict[str, dict[str, Any]], list[dict[str, str]]]:
    """Return `(mondo_id, unjoined_hgnc_by_gene, placed_gene_links_by_gene, checklist_gene_rows)`."""
    manifest = json.loads((DISEASES_DIR / "manifest.json").read_text(encoding="utf-8"))
    models = json.loads((DISEASES_DIR / "lean_models.json").read_text(encoding="utf-8"))["models"]
    large_rows = {r["slug"]: r for r in g3.read_tsv(REPO_ROOT / manifest["lists"]["large"]["path"])}
    small_rows = {r["slug"]: r for r in g3.read_tsv(REPO_ROOT / manifest["lists"]["small"]["path"])}
    tier = "large" if slug in large_rows else "small"
    info = large_rows.get(slug) or small_rows.get(slug)
    if info is None:
        raise SystemExit(f"unknown disease slug: {slug!r}")
    cov = g3.evaluate_disease(
        slug, info["name"], info["mondo_id"], tier, manifest["checklists"].get(slug), models.get(slug)
    ).checklists["genes"]
    covered_hgnc = {x.split("(")[-1].rstrip(")") for x in cov.covered_items}
    genes_rows = g3.read_tsv(REPO_ROOT / manifest["checklists"][slug]["genes"]["path"])
    unjoined = {
        r["gene_symbol"].strip(): r["hgnc_id"].strip()
        for r in genes_rows
        if r["hgnc_id"].strip() not in covered_hgnc
    }
    links_path = EVIDENCE_DIR / f"{slug}_join_links.json"
    placed: dict[str, dict[str, Any]] = {}
    if links_path.exists():
        for lk in json.loads(links_path.read_text(encoding="utf-8"))["links"]:
            if lk.get("checklist") == "genes" and lk.get("item_label") in unjoined:
                placed[lk["item_label"]] = lk
    return info["mondo_id"], unjoined, placed, genes_rows


def build_rows(
    slug: str,
    unjoined: dict[str, str],
    placed: dict[str, dict[str, Any]],
    source_hits: dict[str, dict[str, tuple[list[str], str]]],
    seen_marks: set[tuple[str, str]],
) -> tuple[list[dict[str, str]], list[dict[str, str]]]:
    """Build per-(gene, source) rows and per-source + union summary rows."""
    rows: list[dict[str, str]] = []
    for source in ALL_SOURCES:
        hits = source_hits.get(source, {})
        for gene in sorted(unjoined):
            if gene not in hits:
                continue
            pmids, detail = hits[gene]
            if not pmids:
                continue
            lk = placed.get(gene)
            lid = lk["id"] if lk else ""
            step = lk.get("dismech_step", "") if lk else ""
            old_seeds = {str(p) for p in (lk.get("seed_pmids") or [])} if lk else set()
            new_seeds = [p for p in pmids if p not in old_seeds] if lk else []
            unread = [p for p in pmids if (lid, p) not in seen_marks] if lid else []
            rows.append({
                "slug": slug,
                "gene": gene,
                "hgnc_id": unjoined[gene],
                "link_id": lid,
                "step_index": step,
                "source": source,
                "pmids": "; ".join(pmids),
                "new_seed_pmids": "; ".join(new_seeds),
                "unread_pmids": "; ".join(unread),
                "detail": detail,
            })

    def summarize(label: str, allowed: set[str]) -> dict[str, str]:
        sub = [r for r in rows if r["source"] in allowed]
        genes_with_seed = {r["gene"] for r in sub}
        placed_seed = {r["gene"] for r in sub if r["link_id"]}
        placed_new = {r["gene"] for r in sub if r["link_id"] and r["new_seed_pmids"]}
        placed_unread = {r["gene"] for r in sub if r["link_id"] and r["unread_pmids"]}
        all_pmids = {p for r in sub for p in r["pmids"].split("; ") if p}
        return {
            "slug": slug,
            "source": label,
            "unjoined_genes": str(len(unjoined)),
            "with_seed": str(len(genes_with_seed)),
            "placed_genes": str(len(placed)),
            "placed_with_seed": str(len(placed_seed)),
            "placed_with_new_seed": str(len(placed_new)),
            "placed_with_unread_seed": str(len(placed_unread)),
            "unplaced_with_seed": str(len(genes_with_seed - set(placed))),
            "distinct_pmids": str(len(all_pmids)),
        }

    summaries = [summarize(src, {src}) for src in ALL_SOURCES]
    summaries.append(summarize("call_sources_union", set(CALL_SOURCES)))
    summaries.append(summarize("all_sources_union", set(ALL_SOURCES)))
    return rows, summaries


def add_gene_seeds(
    data: dict[str, Any],
    rows: list[dict[str, str]],
    sources: tuple[str, ...] = CALL_SOURCES,
    link_ids: set[str] | None = None,
    read: set[tuple[str, str]] = frozenset(),
) -> tuple[int, int]:
    """Add unread curated PMIDs to matching gene links' `imported_pmids` and `seed_pmids`.

    `read` is the current (link id, PubMed id) pairs with a kept quote: the TSV's `unread_pmids` can be stale,
    so a paper read since `measure` ran is skipped here rather than seeded (and paid for) again.

    Preserves earlier `seed_pmids`, `seed_sentences`, and `HAND_FIELDS` via `links_file.keep_seeds`.
    Returns `(links_updated, seeds_added)`.
    """
    by_link: dict[str, dict[str, list[str]]] = defaultdict(dict)
    allowed = set(sources)
    for r in rows:
        lid = r.get("link_id", "")
        src = r.get("source", "")
        if not lid or src not in allowed or (link_ids is not None and lid not in link_ids):
            continue
        unread = [p for p in r.get("unread_pmids", "").split("; ") if p and (lid, p) not in read]
        if unread:
            by_link[lid][src] = unread

    links_updated = 0
    seeds_added = 0
    for i, old in enumerate(data["links"]):
        if old.get("checklist") != "genes" or old["id"] not in by_link:
            continue
        src_map = by_link[old["id"]]
        imported = {k: [str(p) for p in v] for k, v in (old.get("imported_pmids") or {}).items()}
        for src in sources:
            if src in src_map:
                imported[src] = list(dict.fromkeys([*imported.get(src, []), *src_map[src]]))
        old_seeds = [str(p) for p in old.get("seed_pmids", [])]
        incoming = [p for src in sources for p in src_map.get(src, ())]
        new_seeds = [p for p in dict.fromkeys(incoming) if p not in old_seeds]
        merged = dict(old)
        merged["imported_pmids"] = imported
        merged["seed_pmids"] = old_seeds + new_seeds
        data["links"][i] = lf.keep_seeds(merged, old)
        if new_seeds or imported != (old.get("imported_pmids") or {}):
            links_updated += 1
            seeds_added += len(new_seeds)
    return links_updated, seeds_added


def write_tsv(path: Path, columns: list[str], rows: list[dict[str, str]]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", encoding="utf-8", newline="") as f:
        writer = csv.DictWriter(f, columns, delimiter="\t", lineterminator="\n")
        writer.writeheader()
        writer.writerows(rows)


def cmd_measure(args: argparse.Namespace) -> int:
    mondo_id, unjoined, placed, genes_rows = disease_state(args.slug)
    hgnc_to_gene = {r["hgnc_id"].strip(): r["gene_symbol"].strip() for r in genes_rows}
    ensg_by_gene = resolve_ensembl_ids(genes_rows, args.cache_dir)
    ensg_unjoined = {g: ensg_by_gene[g] for g in unjoined if g in ensg_by_gene}

    source_hits = {
        "cgc_hallmarks": fetch_cgc_hallmarks(ensg_unjoined, args.cache_dir),
        "cgc_somatic": fetch_cgc_somatic(args.slug, mondo_id, ensg_unjoined, args.cache_dir),
        "civic": fetch_civic(args.slug, args.cache_dir),
        "clingen": fetch_clingen(args.slug, mondo_id, hgnc_to_gene, args.cache_dir),
        "gencc": fetch_gencc(args.slug, mondo_id, hgnc_to_gene, args.cache_dir),
        "uniprot": fetch_uniprot(args.slug, set(unjoined), args.cache_dir),
    }
    rows, summaries = build_rows(args.slug, unjoined, placed, source_hits, read_pairs(args.slug))

    existing = [r for r in (g3.read_tsv(args.out) if args.out.exists() else []) if r["slug"] != args.slug]
    existing_sum = [r for r in (g3.read_tsv(args.summary) if args.summary.exists() else []) if r["slug"] != args.slug]
    write_tsv(args.out, COLUMNS, existing + rows)
    write_tsv(args.summary, SUMMARY_COLUMNS, existing_sum + summaries)

    print("\t".join(SUMMARY_COLUMNS))
    for s in summaries:
        print("\t".join(s[c] for c in SUMMARY_COLUMNS))
    print(f"\nwrote {args.out} ({len(rows)} rows) and {args.summary}")
    return 0


def cmd_seed(args: argparse.Namespace) -> int:
    if not args.tsv.exists():
        raise SystemExit(f"{args.tsv} not found: run `measure {args.slug}` first")
    raw_sources = tuple(s.strip() for s in args.sources.split(",") if s.strip())
    sources = ALL_SOURCES if raw_sources == ("all",) else raw_sources
    unknown = set(sources) - set(ALL_SOURCES)
    if unknown:
        raise SystemExit(f"unknown source(s) {sorted(unknown)}; choose from {[*ALL_SOURCES, 'all']}")
    links_path = args.links or (EVIDENCE_DIR / f"{args.slug}_join_links.json")
    data = json.loads(links_path.read_text(encoding="utf-8"))
    rows = [r for r in g3.read_tsv(args.tsv) if r["slug"] == args.slug]
    ids = {x.strip() for x in args.ids.split(",") if x.strip()} if args.ids else None
    updated, added = add_gene_seeds(data, rows, sources=sources, link_ids=ids, read=read_pairs(args.slug))
    if not args.dry_run and updated:
        lf.write(links_path, data)
    prefix = "[dry-run] " if args.dry_run else ""
    print(f"{prefix}{links_path}: {added} new seed PMID(s) across {updated} gene link(s) from {', '.join(sources)}")
    return 0


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--cache-dir", type=Path, default=DEFAULT_CACHE_DIR / "cancer_gene_seeds")
    sub = parser.add_subparsers(dest="cmd", required=True)

    m = sub.add_parser("measure", help="fetch open curated sources and write per-gene seed counts")
    m.add_argument("slug", nargs="?", default="colorectal_cancer")
    m.add_argument("--out", type=Path, default=OUT_TSV)
    m.add_argument("--summary", type=Path, default=SUMMARY_TSV)
    m.set_defaults(fn=cmd_measure)

    s = sub.add_parser("seed", help="add unread curated PMIDs to a disease's <slug>_join_links.json")
    s.add_argument("slug")
    s.add_argument("--sources", default=",".join(CALL_SOURCES),
                   help=f"comma-separated sources (default: {','.join(CALL_SOURCES)})")
    s.add_argument("--ids", default="", help="optional comma-separated link IDs, e.g. G-BRAF,G-NRAS")
    s.add_argument("--links", type=Path, help="default: data/evidence/<slug>_join_links.json")
    s.add_argument("--tsv", type=Path, default=OUT_TSV)
    s.add_argument("--dry-run", action="store_true")
    s.set_defaults(fn=cmd_seed)

    args = parser.parse_args(argv)
    return args.fn(args)


if __name__ == "__main__":
    raise SystemExit(main())
