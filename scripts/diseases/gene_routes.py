"""G3.17k: which import would place more checklist genes on a disease's steps than curated GO does?

`gene_steps.py` places a checklist gene on a step when a curated (non-IEA) human GO process annotation of its protein
reaches a step's specific GO process. For type 2 diabetes that places 43 of 243 genes. This script measures, on the
same genes and the same steps, every other route the board named, so the choice rests on counts:

  curated     gene_steps.py's rule (the baseline).
  iea         the same rule with electronic (IEA) annotations let in.
  broad       the curated rule without the breadth cut: step processes above 1 percent of human proteins
              ("inflammatory response", "protein transport") also place a gene.
  reactome    the protein takes part in a Reactome reaction or lowest-level pathway that GO's `reactome2go` maps to
              a process reaching a step (target_steps.py's Reactome route).
  reactome_up the same, with the protein also counted in every pathway above its own (UniProt2Reactome_All_Levels).
  gocam       in a production human GO-CAM model, an activity the protein enables is part of a process reaching a
              step; `gocam_paper` only when that part_of edge cites a PMID.
  gocam_near  weaker: the protein is in a GO-CAM model that also holds a process reaching a step.

Each route uses the steps' specific GO processes, `is_a`/`part_of` and one `regulates` step, as gene_steps.py does
(`broad` alone drops the breadth cut). A gene with a join link in `data/evidence/<slug>_join_links.json` is `linked`.

Writes `data/diseases/joins/gene_routes.tsv` (one row per disease and gene, a yes/no column per route, the Open
Targets score) and `gene_routes_summary.tsv`. `--terms N` also prints, per disease, the N specific GO processes that
hold the most genes no route places: the processes a new step would have to name.

    uv run python scripts/diseases/gene_routes.py                    # the 10 large diseases
    uv run python scripts/diseases/gene_routes.py type_2_diabetes --terms 25
"""
from __future__ import annotations

import argparse
import json
import sys
from collections import Counter, defaultdict
from collections.abc import Callable, Iterable
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import gene_steps as gs  # noqa: E402
import target_steps as ts  # noqa: E402

bl = ts.bl
bl.URL.setdefault("reactome_all_levels",
                  f"https://download.reactome.org/{bl.REACTOME_RELEASE}/UniProt2Reactome_All_Levels.txt")  # fmt: skip
ROUTES = ["curated", "iea", "broad", "reactome", "reactome_up", "gocam", "gocam_paper", "gocam_near"]
NEW = ["iea", "reactome", "reactome_up", "gocam"]  # routes that keep the specific-step rule
COLUMNS = ["slug", "gene", "hgnc_id", "score", "linked", "any_curated_process", *ROUTES, "steps"]
SUMMARY = ["slug", "genes", "linked", "not_linked", *ROUTES, "strict_any", "new_on_not_linked",
           "no_curated_process"]  # fmt: skip
PART_OF = "BFO:0000050"


def placed(terms: Iterable[str], step_go: dict[str, list[str]], reach: Callable[[str], dict[str, str]]) -> set[str]:
    """The steps (indexes) that any of the GO terms reaches."""
    out: set[str] = set()
    for term in terms:
        r = reach(term)
        out |= {idx for idx, gos in step_go.items() if any(go in r for go in gos)}
    return out


def reactome_all_levels(accessions: set[str], alias: dict[str, str]) -> dict[str, set[str]]:
    """accession -> GO processes of every human Reactome pathway the protein is in, at any level."""
    to_go: dict[str, set[str]] = defaultdict(set)
    for line in bl.fetch("reactome2go").open(encoding="utf-8"):
        if line.startswith("Reactome:"):
            event, _, go = line.rstrip("\n").partition(" > ")
            to_go[event.removeprefix("Reactome:")].add(alias.get(go.rsplit("; ", 1)[-1], go.rsplit("; ", 1)[-1]))
    out: dict[str, set[str]] = defaultdict(set)
    for line in bl.fetch("reactome_all_levels").open(encoding="utf-8"):
        c = line.rstrip("\n").split("\t")
        if len(c) >= 6 and c[0] in accessions and c[5] == "Homo sapiens":
            out[c[0]] |= to_go.get(c[1], set())
    return out


def gocam_processes(accessions: set[str], alias: dict[str, str]) -> dict[str, dict[str, set[str]]]:
    """accession -> {"own": processes its activities are part of, "paper": those whose part_of edge cites a PMID,
    "near": every process in a model that names the protein}; production human GO-CAM models."""
    sys.path.insert(0, str(ts.ROOT / "scripts" / "immunology"))
    import import_gocam as ig

    out: dict[str, dict[str, set[str]]] = defaultdict(lambda: {"own": set(), "paper": set(), "near": set()})
    models, _ = ig.human_models()  # downloads the pinned archive on a fresh cache
    for mid, (_, d) in models.items():
        m = ig.Model(mid, d)
        acc_of = {i: c.split(":", 1)[1] for i, c in m.cls.items() if c.startswith("UniProtKB:")}
        here = set(acc_of.values()) & accessions
        if not here:
            continue
        processes = {alias.get(c, c) for i, c in m.cls.items() if m.kind(i) == "process"}
        for acc in here:
            out[acc]["near"] |= processes
        for f in m.facts:
            if f["property"] != PART_OF or m.kind(f["subject"]) != "function" or m.kind(f["object"]) != "process":
                continue
            go = alias.get(m.cls[f["object"]], m.cls[f["object"]])
            cited = any(r.startswith("PMID:") for _, r in m.evidence(f))
            for e in m.enablers[f["subject"]]:
                if acc_of.get(e) in accessions:
                    out[acc_of[e]]["own"].add(go)
                    if cited:
                        out[acc_of[e]]["paper"].add(go)
    return out


def linked_genes(slug: str) -> set[str]:
    path = ts.ROOT / "data" / "evidence" / f"{slug}_join_links.json"
    if not path.exists():
        return set()
    return {x["item_label"] for x in json.loads(path.read_text(encoding="utf-8"))["links"] if x["checklist"] == "genes"}


def summarise(slug: str, rows: list[dict[str, str]]) -> dict[str, str]:
    """One summary row. Route counts are over all checklist genes; `new_on_not_linked` is the genes with no join
    link that a strict new route (NEW) places and curated GO does not."""
    rest = [r for r in rows if r["linked"] == "no"]
    out = {"slug": slug, "genes": str(len(rows)), "linked": str(len(rows) - len(rest)), "not_linked": str(len(rest))}
    out |= {k: str(sum(r[k] == "yes" for r in rows)) for k in ROUTES}
    out["strict_any"] = str(sum(any(r[k] == "yes" for k in ["curated", *NEW]) for r in rows))
    out["new_on_not_linked"] = str(sum(r["curated"] == "no" and any(r[k] == "yes" for k in NEW) for r in rest))
    out["no_curated_process"] = str(sum(r["any_curated_process"] == "no" for r in rest))
    return out


def main(argv: list[str]) -> int:
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("slugs", nargs="*", help="Disease slugs (default: the 10 large diseases).")
    p.add_argument("--terms", type=int, default=0, help="Print the N processes holding the most unplaced genes.")
    p.add_argument("--out-dir", type=Path, default=ts.JOINS)
    args = p.parse_args(argv)
    checklists = json.loads((ts.DATA / "manifest.json").read_text(encoding="utf-8"))["checklists"]
    slugs = list(dict.fromkeys(args.slugs)) or [r["slug"] for r in ts.read_tsv(ts.DATA / "large.tsv")]
    slugs = [s for s in slugs if checklists[s]["steps"]["status"] == "imported"
             and checklists[s]["genes"]["status"] == "imported"]  # fmt: skip
    genes = {s: ts.read_tsv(ts.ROOT / checklists[s]["genes"]["path"]) for s in slugs}

    by_symbol = gs.accessions_by_symbol({r["gene_symbol"] for rows in genes.values() for r in rows})
    accessions = {a for accs in by_symbol.values() for a in accs}
    up, reg, alias = ts.go_graph()
    memo: dict[str, frozenset[str]] = {}
    gaf, breadth = ts.gaf_by_accession(accessions, alias, up, memo)
    max_breadth = ts.MAX_SHARE * breadth["_proteins"]
    reactome = ts.reactome_by_accession(accessions, alias)
    reactome_up = reactome_all_levels(accessions, alias)
    gocam = gocam_processes(accessions, alias)
    reach_memo: dict[str, dict[str, str]] = {}
    labels = {t["id"]: t["name"] for t in ts.obo.terms(bl.fetch("go"))}

    def reach(term: str) -> dict[str, str]:
        if term not in reach_memo:
            reach_memo[term] = ts.reached(term, up, reg, memo) if term in up else {}
        return reach_memo[term]

    rows: list[dict[str, str]] = []
    summary: list[dict[str, str]] = []
    for slug in slugs:
        steps = ts.read_tsv(ts.DATA / "checklists" / slug / "steps.tsv")
        all_go = {s["step_index"]: [alias.get(g, g) for g in ts.step_terms(s)] for s in steps}
        step_go = {i: [g for g in gos if breadth.get(g, 0) <= max_breadth] for i, gos in all_go.items()}
        linked = linked_genes(slug)
        d_rows: list[dict[str, str]] = []
        loose: Counter[str] = Counter()  # specific curated processes of the genes no strict route places
        for g in genes[slug]:
            accs = sorted(by_symbol.get(g["gene_symbol"], ()))
            curated = {t for a in accs for t, ev, _ in gaf.get(a, ()) if ev != "IEA"}
            every = {t for a in accs for t, _, _ in gaf.get(a, ())}
            steps_by = {
                "curated": placed(curated, step_go, reach),
                "iea": placed(every, step_go, reach),
                "broad": placed(curated, all_go, reach),
                "reactome": placed({t for a in accs for t, _, _ in reactome.get(a, ())}, step_go, reach),
                "reactome_up": placed({t for a in accs for t in reactome_up.get(a, ())}, step_go, reach),
                "gocam": placed({t for a in accs for t in gocam[a]["own"]}, step_go, reach),
                "gocam_paper": placed({t for a in accs for t in gocam[a]["paper"]}, step_go, reach),
                "gocam_near": placed({t for a in accs for t in gocam[a]["near"]}, step_go, reach),
            }  # fmt: skip
            row = {"slug": slug, "gene": g["gene_symbol"], "hgnc_id": g.get("hgnc_id", ""), "score": g.get("score", ""),
                   "linked": "yes" if g["gene_symbol"] in linked else "no",
                   "any_curated_process": "yes" if curated - {"GO:0008150"} else "no",
                   **{k: "yes" if v else "no" for k, v in steps_by.items()},
                   "steps": "; ".join(f"{k}:{','.join(sorted(v, key=int))}" for k, v in steps_by.items() if v)}  # fmt: skip
            d_rows.append(row)
            if not any(steps_by[k] for k in ["curated", *NEW]):
                above = set().union(*(ts.closure(t, up, memo) for t in curated if t in up)) if curated else set()
                loose.update(t for t in above if breadth.get(t, 0) <= max_breadth)
        rows += d_rows
        summary.append(summarise(slug, d_rows))
        if args.terms:
            print(f"{slug}: specific processes holding the most genes no strict route places")
            for t, n in loose.most_common(args.terms):
                print(f"  {n:>3}  {t}  {labels.get(t, '')}  ({breadth.get(t, 0)} human proteins)")

    args.out_dir.mkdir(parents=True, exist_ok=True)
    for name, cols, new in (("gene_routes.tsv", COLUMNS, rows), ("gene_routes_summary.tsv", SUMMARY, summary)):
        path = args.out_dir / name  # other diseases' rows are kept, as gene_steps.py and gene_sources.py do
        kept = [r for r in (ts.read_tsv(path) if path.exists() else []) if r["slug"] not in slugs]
        order = {r["slug"]: i for i, r in enumerate(ts.read_tsv(ts.DATA / "large.tsv"))}
        ts.write_tsv(path, cols, sorted(kept + new, key=lambda r: order.get(r["slug"], len(order))))
    print("\t".join(SUMMARY))
    for s in summary:
        print("\t".join(s[c] for c in SUMMARY))
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1:]))
