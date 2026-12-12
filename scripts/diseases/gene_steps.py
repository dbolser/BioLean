"""G3.8d: join each checklist gene to the disease steps its protein works in, through GO, with the papers GO cites.

A gene row of a disease's checklist is covered only when the model states *gene has a signed effect on a step* with
sound quotes (`docs/g3-joins.md`, "The design"). For a disease with no Mendelian gene the checklist is Open Targets
genetic association (GWAS loci), and an association paper never says which step a gene acts on. GO does: a human GO
annotation of the gene's protein to a process that is a step's GO process, below it, or regulating it is a candidate
step, and a curated annotation cites the paper that showed it, a seed paper for the quote search.

The join is G3.12's (`target_steps.py`) with the gene itself in place of a drug's target: same GO release, same
`part` and `regulates` relations, same cut of broad processes (MAX_SHARE). Only GO, not Reactome: Reactome names no
paper per protein.

Writes `data/diseases/joins/gene_steps.tsv` (one row per disease, gene and step GO term, with evidence codes and the
PMIDs of curated annotations) and `data/diseases/joins/gene_steps_summary.tsv` (one row per disease).

Usage:
    uv run python scripts/diseases/gene_steps.py [SLUG ...]
"""
from __future__ import annotations

import gzip
import json
import sys
from collections import defaultdict
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import target_steps as ts  # noqa: E402

bl = ts.bl
COLUMNS = ["slug", "gene", "hgnc_id", "accession", "step_index", "step_name", "step_go", "step_go_proteins",
           "relation", "via", "evidence", "curated", "pmids"]  # fmt: skip
SUMMARY = ["slug", "genes", "with_protein", "joined", "joined_part", "joined_curated", "joined_curated_pmid",
           "steps", "steps_with_specific_go", "steps_reached"]  # fmt: skip
# GO evidence codes from an experiment in a paper (and their high-throughput forms): an annotation with one of these
# names the paper that showed the gene in the process, so the PMID is a seed paper, not just a citation.
EXPERIMENTAL = {"EXP", "IDA", "IPI", "IMP", "IGI", "IEP", "HTP", "HDA", "HMP", "HGI", "HEP"}


def accessions_by_symbol(symbols: set[str]) -> dict[str, set[str]]:
    """Gene symbol -> the UniProt accessions the human GAF annotates under it."""
    out: dict[str, set[str]] = defaultdict(set)
    with gzip.open(bl.fetch("gaf"), "rt", encoding="utf-8") as f:
        for line in f:
            if not line.startswith("!"):
                c = line.split("\t", 3)
                if c[2] in symbols:
                    out[c[2]].add(c[1])
    return out


def main(argv: list[str]) -> int:
    checklists = json.loads((ts.DATA / "manifest.json").read_text(encoding="utf-8"))["checklists"]
    slugs = argv or [s for s, c in checklists.items()
                     if c["steps"]["status"] == "imported" and c["genes"]["status"] == "imported"]
    genes = {s: {r["gene_symbol"]: r.get("hgnc_id", "") for r in ts.read_tsv(ts.ROOT / checklists[s]["genes"]["path"])}
             for s in slugs}
    by_symbol = accessions_by_symbol({g for gs in genes.values() for g in gs})
    up, reg, alias = ts.go_graph()
    memo: dict[str, frozenset[str]] = {}
    gaf, breadth = ts.gaf_by_accession({a for accs in by_symbol.values() for a in accs}, alias, up, memo)
    max_breadth = ts.MAX_SHARE * breadth["_proteins"]
    reach_memo: dict[str, dict[str, str]] = {}

    def reach(term: str) -> dict[str, str]:
        if term not in reach_memo:
            reach_memo[term] = ts.reached(term, up, reg, memo) if term in up else {}
        return reach_memo[term]

    rows: list[dict[str, str]] = []
    summary: list[dict[str, str]] = []
    for slug in slugs:
        steps = ts.read_tsv(ts.DATA / "checklists" / slug / "steps.tsv")
        names = {s["step_index"]: s["name"] for s in steps}
        step_go = {s["step_index"]: [g for g in ts.step_terms(s) if breadth.get(g, 0) <= max_breadth] for s in steps}
        hits: dict[tuple, dict] = {}
        for gene in genes[slug]:
            for acc in sorted(by_symbol.get(gene, ())):
                for term, evidence, pmid in gaf.get(acc, ()):
                    r = reach(term)
                    for idx, gos in step_go.items():
                        for go in gos:
                            if go in r:
                                h = hits.setdefault((gene, acc, idx, go, r[go]), {"via": set(), "ev": set(), "pm": set()})
                                h["via"].add(term)
                                h["ev"].add(evidence)
                                if pmid and evidence in EXPERIMENTAL:
                                    h["pm"].add(pmid)
        best: dict[tuple, tuple] = {}  # part before regulates, per (gene, accession, step, GO)
        for key in sorted(hits, key=lambda k: k[4]):
            best.setdefault(key[:4], key)
        for key in sorted(best.values(), key=lambda k: (k[0], k[1], int(k[2]) if k[2].isdigit() else 0, k[3])):
            h = hits[key]
            rows.append({"slug": slug, "gene": key[0], "hgnc_id": genes[slug][key[0]], "accession": key[1],
                         "step_index": key[2], "step_name": names[key[2]], "step_go": key[3],
                         "step_go_proteins": str(breadth.get(key[3], 0)), "relation": key[4],
                         "via": "; ".join(sorted(h["via"])[: ts.MAX_VIA]), "evidence": "; ".join(sorted(h["ev"])),
                         "curated": "yes" if h["ev"] - {"IEA"} else "no",
                         "pmids": "; ".join(sorted(h["pm"], key=int)[: ts.MAX_PMIDS])})  # fmt: skip

        def count(pred) -> str:
            return str(len({k[0] for k in best.values() if pred(k, hits[k])}))

        summary.append({"slug": slug, "genes": str(len(genes[slug])),
                        "with_protein": str(sum(1 for g in genes[slug] if by_symbol.get(g))),
                        "joined": count(lambda k, h: True), "joined_part": count(lambda k, h: k[4] == "part"),
                        "joined_curated": count(lambda k, h: h["ev"] - {"IEA"}),
                        "joined_curated_pmid": count(lambda k, h: h["pm"]),
                        "steps": str(len(steps)), "steps_with_specific_go": str(sum(1 for g in step_go.values() if g)),
                        "steps_reached": str(len({k[2] for k in best.values()}))})  # fmt: skip
    ts.write_tsv(ts.JOINS / "gene_steps.tsv", COLUMNS, rows)
    ts.write_tsv(ts.JOINS / "gene_steps_summary.tsv", SUMMARY, summary)
    print("\t".join(SUMMARY))
    for s in summary:
        print("\t".join(s[c] for c in SUMMARY))
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1:]))
