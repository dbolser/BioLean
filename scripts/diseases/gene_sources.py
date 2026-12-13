"""G3.17k: which Open Targets evidence puts each checklist gene on the list, a GWAS locus alone or the gene itself?

D12 takes a large disease's gene checklist from Open Targets genetic association at 0.7 or more. That score mixes two
kinds of evidence. A GWAS credible set names a locus, and Open Targets picks the likeliest gene at it; nothing there
says what the gene does. The other sources are about the gene itself: rare coding variants (gene burden, ClinVar) and
curated Mendelian disease (Genomics England, Gene2Phenotype, UniProt, Orphanet, ClinGen). This script asks Open
Targets for each checklist gene's sources and marks the genes with any of the second kind (`GENE_LEVEL`).

Writes `data/diseases/joins/gene_sources.tsv`: slug, gene, score, the sources with a score above 0, and
`gene_level` (yes or no). With `gene_routes.tsv` present it prints, per disease, how many genes of each kind a step
import places. Needs the network (one Open Targets GraphQL call per disease, the live release, not pinned).

    uv run python scripts/diseases/gene_sources.py                  # the 10 large diseases
    uv run python scripts/diseases/gene_sources.py type_2_diabetes
"""
from __future__ import annotations

import json
import sys
import urllib.request
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import target_steps as ts  # noqa: E402

API = "https://api.platform.opentargets.org/api/v4/graphql"
QUERY = """query($id: String!, $i: Int!) { disease(efoId: $id) { associatedTargets(
  page: {index: $i, size: 500}, orderByScore: "genetic_association") {
    rows { target { approvedSymbol } datatypeScores { id score } datasourceScores { id score } } } } }"""
GENE_LEVEL = {"gene_burden", "eva", "genomics_england", "gene2phenotype", "uniprot_literature", "uniprot_variants",
              "orphanet", "clingen"}  # fmt: skip
COLUMNS = ["slug", "gene", "score", "sources", "gene_level"]
STRICT = ("curated", "iea", "reactome", "reactome_up", "gocam")


def sources(disease_id: str, cut: float = 0.7) -> dict[str, set[str]]:
    """Gene symbol -> its Open Targets sources with a score above 0, for genes at or above the genetic cut."""
    out: dict[str, set[str]] = {}
    for page in range(20):
        body = json.dumps({"query": QUERY, "variables": {"id": disease_id, "i": page}}).encode()
        req = urllib.request.Request(API, body, {"Content-Type": "application/json", "User-Agent": "biolean"})
        with urllib.request.urlopen(req, timeout=120) as f:
            rows = json.load(f)["data"]["disease"]["associatedTargets"]["rows"]
        low = False
        for r in rows:
            genetic = next((x["score"] for x in r["datatypeScores"] if x["id"] == "genetic_association"), 0.0)
            low = low or genetic < cut - 0.05  # the list is ordered by this score; stop a little below the cut
            out[r["target"]["approvedSymbol"]] = {x["id"] for x in r["datasourceScores"] if x["score"] > 0}
        if low or not rows:
            break
    return out


def split(rows: list[dict[str, str]], routes: dict[tuple[str, str], dict[str, str]]) -> dict[str, int]:
    """Counts for one disease: genes of each kind, and how many of each a step import places."""
    out = {"genes": len(rows), "gene_level": 0, "gene_level_curated": 0, "gene_level_any": 0, "gwas_only": 0,
           "gwas_only_curated": 0}  # fmt: skip
    for r in rows:
        route = routes.get((r["slug"], r["gene"]), {})
        kind = "gene_level" if r["gene_level"] == "yes" else "gwas_only"
        out[kind] += 1
        out[f"{kind}_curated"] += route.get("curated") == "yes"
        if kind == "gene_level":
            out["gene_level_any"] += any(route.get(k) == "yes" for k in STRICT)
    return out


def main(argv: list[str]) -> int:
    checklists = json.loads((ts.DATA / "manifest.json").read_text(encoding="utf-8"))["checklists"]
    slugs = list(dict.fromkeys(argv)) or [r["slug"] for r in ts.read_tsv(ts.DATA / "large.tsv")]
    slugs = [s for s in slugs if checklists[s]["genes"]["status"] == "imported"]
    path = ts.JOINS / "gene_sources.tsv"
    rows = [r for r in (ts.read_tsv(path) if path.exists() else []) if r["slug"] not in slugs]
    for slug in slugs:
        genes = ts.read_tsv(ts.ROOT / checklists[slug]["genes"]["path"])
        by_gene = sources(genes[0]["submitters"].split(";")[0].strip())
        # A checklist gene the paged lookup never reached has no sources: unknown, not GWAS-only.
        if unseen := [g["gene_symbol"] for g in genes if g["gene_symbol"] not in by_gene]:
            raise SystemExit(f"{slug}: {len(unseen)} checklist genes not in the Open Targets pages read "
                             f"({', '.join(unseen[:10])}); nothing written")
        rows += [{"slug": slug, "gene": g["gene_symbol"], "score": g["score"],
                  "sources": "; ".join(sorted(by_gene.get(g["gene_symbol"], ()))),
                  "gene_level": "yes" if by_gene.get(g["gene_symbol"], set()) & GENE_LEVEL else "no"}
                 for g in genes]  # fmt: skip
    ts.write_tsv(path, COLUMNS, rows)
    routes_path = ts.JOINS / "gene_routes.tsv"
    routes = {(r["slug"], r["gene"]): r for r in (ts.read_tsv(routes_path) if routes_path.exists() else [])}
    # Placement counts need route data for every selected gene; without it they would read as zeros.
    if lacking := [(r["slug"], r["gene"]) for r in rows if r["slug"] in slugs and (r["slug"], r["gene"]) not in routes]:
        print(f"{routes_path.name} lacks {len(lacking)} of these genes (e.g. {lacking[0]}): run gene_routes.py for "
              f"{', '.join(sorted({s for s, _ in lacking}))} first; placement counts not printed", file=sys.stderr)
        return 1
    keys = list(split([], routes))
    print("\t".join(["slug", *keys]))
    for slug in slugs:
        n = split([r for r in rows if r["slug"] == slug], routes)
        print("\t".join([slug, *(str(n[k]) for k in keys)]))
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1:]))
