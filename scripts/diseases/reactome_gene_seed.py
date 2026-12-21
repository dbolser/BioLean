"""G3.17v: can Reactome's reactions seed the gene searches of G3.17b, d and e?

`gene_steps.py` places a checklist gene on a disease step by a curated human GO process annotation. For coronary
artery disease, Alzheimer's and colorectal cancer, 86 such genes wait on paper searches. This script asks, per placed
gene and step, whether the protein is a participant in a human Reactome reaction that joins that step.

GO's `reactome2go` maps every human Reactome reaction to a molecular function only (6,591 of 6,591 lines, GO release
2026-07-26); processes come from pathways. So a reaction joins a step when a lowest-level pathway that contains it maps
to a process reaching the step (`is_a`/`part_of`, one `regulates` step, the 1 percent breadth cut, as gene_steps.py).

  same_step   the reaction joins the step curated GO placed the gene on (a seed for that gene link).
  other_step  it joins only other steps of the same disease.

The reaction's PubMed references (`ReactionPMIDS.txt`, the pinned release) are the candidate seed papers. A pathway's
reactions come from Reactome's content service (live release, cached once). Writes
`data/diseases/joins/reactome_gene_seeds.tsv`, one row per (disease, gene, step, reaction), and prints the count per
disease.

    uv run python scripts/diseases/reactome_gene_seed.py            # the three diseases
    uv run python scripts/diseases/reactome_gene_seed.py alzheimers
"""
from __future__ import annotations

import argparse
import sys
from collections import defaultdict
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import gene_routes as gr  # noqa: E402
import target_steps as ts  # noqa: E402
from gene_steps import merge_by_slug  # noqa: E402

bl = ts.bl
bl.URL.setdefault("reactome_pmids", f"https://download.reactome.org/{bl.REACTOME_RELEASE}/ReactionPMIDS.txt")
SLUGS = ["coronary_artery_disease", "alzheimers", "colorectal_cancer"]
COLUMNS = ["slug", "gene", "accession", "step_index", "step_name", "match", "pathway", "pathway_name", "go",
           "reaction", "reaction_name", "pmids"]  # fmt: skip
CONTAINED = "https://reactome.org/ContentService/data/pathway/{}/containedEvents/stId"


def reactome_to_go(alias: dict[str, str]) -> dict[str, set[str]]:
    to_go: dict[str, set[str]] = defaultdict(set)
    for line in bl.fetch("reactome2go").open(encoding="utf-8"):
        if line.startswith("Reactome:"):
            event, _, go = line.rstrip("\n").partition(" > ")
            go = go.rsplit("; ", 1)[-1]
            to_go[event.removeprefix("Reactome:")].add(alias.get(go, go))
    return to_go


def events(key: str, accessions: set[str]) -> dict[str, dict[str, str]]:
    """accession -> {human event stable id: name} from UniProt2ReactomeReactions or UniProt2Reactome (lowest)."""
    out: dict[str, dict[str, str]] = defaultdict(dict)
    for line in bl.fetch(key).open(encoding="utf-8"):
        c = line.rstrip("\n").split("\t")
        if len(c) >= 6 and c[0] in accessions and c[5] == "Homo sapiens":
            out[c[0]][c[1]] = c[3]
    return out


def reaction_pmids() -> dict[str, list[str]]:
    out: dict[str, set[str]] = defaultdict(set)
    for line in bl.fetch("reactome_pmids").open(encoding="utf-8"):
        c = line.split()
        if len(c) == 2 and c[0].startswith("R-HSA-") and c[1].isdigit():
            out[c[0]].add(c[1])
    return {k: sorted(v, key=int) for k, v in out.items()}


def contained(pathway: str) -> set[str]:
    """Every event inside the pathway, at any depth, from Reactome's content service; cached."""
    path = bl.CACHE / "reactome_contained" / f"{pathway}.txt"
    if not path.exists():
        body = bl.get(CONTAINED.format(pathway)).decode("utf-8")
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(body, encoding="utf-8")
    return {x.strip() for x in path.read_text(encoding="utf-8").strip("[] \n").split(",") if x.strip()}


def seed_rows(slug, placed, pathways, reactions, to_go, step_go, reach, inside, cited) -> list[dict[str, str]]:
    """Rows for one disease: every (gene, step, pathway, reaction) where a lowest pathway of the protein joins a step
    of the disease and holds a reaction the protein takes part in."""
    names = {r["step_index"]: r["step_name"] for r in placed}
    curated_steps: dict[tuple[str, str], set[str]] = defaultdict(set)
    for r in placed:
        curated_steps[(r["gene"], r["accession"])].add(r["step_index"])
    rows: list[dict[str, str]] = []
    for (gene, acc), steps in sorted(curated_steps.items()):
        for pw, pw_name in sorted(pathways.get(acc, {}).items()):
            for go in sorted(to_go.get(pw, ())):
                hit = gr.placed([go], step_go, reach)
                if not hit:
                    continue
                for rx in sorted(set(reactions.get(acc, {})) & inside(pw)):
                    for idx in sorted(hit, key=int):
                        rows.append({"slug": slug, "gene": gene, "accession": acc, "step_index": idx,
                                     "step_name": names.get(idx, ""),
                                     "match": "same_step" if idx in steps else "other_step",
                                     "pathway": pw, "pathway_name": pw_name, "go": go, "reaction": rx,
                                     "reaction_name": reactions[acc][rx], "pmids": "; ".join(cited.get(rx, []))})  # fmt: skip
    return rows


def main(argv: list[str]) -> int:
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("slugs", nargs="*", default=SLUGS)
    p.add_argument("--out", type=Path, default=ts.JOINS / "reactome_gene_seeds.tsv")
    args = p.parse_args(argv)
    placed = [r for r in ts.read_tsv(ts.JOINS / "gene_steps.tsv") if r["slug"] in args.slugs and r["curated"] == "yes"]
    accessions = {r["accession"] for r in placed}
    up, reg, alias = ts.go_graph()
    memo: dict[str, frozenset[str]] = {}
    _, breadth = ts.gaf_by_accession(set(), alias, up, memo)
    max_breadth = ts.MAX_SHARE * breadth["_proteins"]
    to_go = reactome_to_go(alias)
    pathways, reactions = events("reactome_pathways", accessions), events("reactome_reactions", accessions)
    cited = reaction_pmids()
    reach_memo: dict[str, dict[str, str]] = {}

    def reach(term: str) -> dict[str, str]:
        if term not in reach_memo:
            reach_memo[term] = ts.reached(term, up, reg, memo) if term in up else {}
        return reach_memo[term]

    rows: list[dict[str, str]] = []
    print("slug\tplaced_genes\tsame_step\tsame_step_cited\tother_step_only")
    for slug in args.slugs:
        steps = ts.read_tsv(ts.DATA / "checklists" / slug / "steps.tsv")
        step_go = {s["step_index"]: [g for g in (alias.get(x, x) for x in ts.step_terms(s))
                                     if breadth.get(g, 0) <= max_breadth] for s in steps}  # fmt: skip
        mine = [r for r in placed if r["slug"] == slug and r["step_index"] in step_go]  # not hand steps
        d_rows = seed_rows(slug, mine, pathways, reactions, to_go, step_go, reach, contained, cited)
        rows += d_rows
        same = {r["gene"] for r in d_rows if r["match"] == "same_step"}
        same_cited = {r["gene"] for r in d_rows if r["match"] == "same_step" and r["pmids"]}
        other = {r["gene"] for r in d_rows} - same
        print(f"{slug}\t{len({r['gene'] for r in mine})}\t{len(same)}\t{len(same_cited)}\t{len(other)}")
    existing = ts.read_tsv(args.out) if args.out.exists() else []
    ts.write_tsv(args.out, COLUMNS, merge_by_slug(existing, rows, args.slugs))  # a subset run keeps other diseases
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1:]))
