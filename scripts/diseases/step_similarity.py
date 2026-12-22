"""G3.44 (study): can GO overlap propose a step for a checklist gene that no step's GO process reaches?

`gene_steps.py` places a gene on a step only when a curated GO process of its protein is the step's process, below
it, or regulates it. This script measures the looser idea on the same data: score every step by how close the gene's
nearest process is to the step's nearest process (Lin similarity: twice the information content of their most
specific shared ancestor over the sum of their own; ancestors by `is_a`/`part_of`, plus one `regulates` step on the
gene's side, as `target_steps.reached`), and call a step clear when it scores at least CLEAR and leads the next step
by MARGIN. Information content is minus the log of the share of annotated human proteins at or below a term.

The test of the idea is the genes already placed by hand (`data/evidence/<slug>_join_links.json`, a gene link's
`dismech_step`): does the top step match? `--cells` adds the cell route: the CL cells GO's own definitions name for
the gene's processes (go-plus) and its annotation extensions, against the cells each step names.

Result (changelog.d/2026-12-22-G3.44.md): it does not work, so this stays a study and writes no file.

    uv run python scripts/diseases/step_similarity.py alzheimers -v          # every gene's top steps
    uv run python scripts/diseases/step_similarity.py --large                # the summary line per large disease
    uv run python scripts/diseases/step_similarity.py alzheimers --cells     # the cell route (downloads go-plus, 138 MB)
"""
from __future__ import annotations

import argparse
import gzip
import json
import math
import re
import sys
from collections import Counter, defaultdict
from collections.abc import Callable, Iterable
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import gene_steps as gs  # noqa: E402
import target_steps as ts  # noqa: E402

bl = ts.bl
bl.URL.setdefault("go_plus", f"https://release.geneontology.org/{bl.GO_RELEASE}/ontology/extensions/go-plus.json")
CLEAR, MARGIN = 0.8, 0.05
# Cells any gene's processes name: a match on one of these says nothing about which step.
BROAD_CELLS = {"CL:0000000", "CL:0000003", "CL:0000255", "CL:0000548", "CL:0000988", "CL:0002319", "CL:0002371"}
Scored = list[tuple[str, float, str, str, str]]  # step index, score, gene term, step term, shared ancestor


def rank_steps(gene_terms: Iterable[str], step_go: dict[str, list[str]], reach: Callable[[str], Iterable[str]],
               above: Callable[[str], Iterable[str]], ic: Callable[[str], float]) -> Scored:
    """Steps by the best Lin similarity between one of the gene's terms and one of the step's, best first (ties by
    step index). A step sharing no ancestor with the gene, or only ancestors of no information, is left out."""
    out: Scored = []
    reached = {a: set(reach(a)) for a in set(gene_terms)}
    for idx, gos in step_go.items():
        best = (0.0, "", "", "")
        for a, ra in sorted(reached.items()):
            for t in gos:
                common = ra & set(above(t))
                if not common:
                    continue
                m = max(sorted(common), key=ic)
                total = ic(a) + ic(t)
                score = min(1.0, 2 * ic(m) / total) if total else 0.0  # a regulates step can land below `a`
                if score > best[0]:
                    best = (score, a, t, m)
        if best[0] > 0:
            out.append((idx, *best))
    return sorted(out, key=lambda r: (-r[1], ts.step_order(r[0])))


def clear_step(ranked: Scored, clear: float = CLEAR, margin: float = MARGIN) -> str:
    """The one step that scores at least `clear` and leads the next by `margin`, or ''."""
    if not ranked or ranked[0][1] < clear or (len(ranked) > 1 and ranked[0][1] - ranked[1][1] < margin):
        return ""
    return ranked[0][0]


def hand_steps(slug: str) -> dict[str, set[str]]:
    """Gene symbol -> the checklist steps its join links name (`dismech_step`), for genes placed on one or more."""
    path = ts.ROOT / f"data/evidence/{slug}_join_links.json"
    links = json.loads(path.read_text(encoding="utf-8"))["links"] if path.exists() else []
    out: dict[str, set[str]] = defaultdict(set)
    for x in links:
        if x.get("checklist") == "genes" and str(x.get("dismech_step") or "").isdigit():
            out[x["item_label"]].add(x["dismech_step"])
    return dict(out)


def go_cells() -> dict[str, set[str]]:
    """GO process -> the CL cells its go-plus axioms name (logical definitions and existential edges)."""
    graph = json.loads(bl.fetch("go_plus").read_text(encoding="utf-8"))["graphs"][0]
    curie = lambda iri: iri.rsplit("/", 1)[-1].replace("_", ":", 1)  # noqa: E731
    pairs = [(e["sub"], e["obj"]) for e in graph.get("edges", ())]
    pairs += [(a["definedClassId"], r["fillerId"]) for a in graph.get("logicalDefinitionAxioms", ())
              for r in a.get("restrictions", ()) if r]
    out: dict[str, set[str]] = defaultdict(set)
    for s, o in pairs:
        if curie(s).startswith("GO:") and curie(o).startswith("CL:"):
            out[curie(s)].add(curie(o))
    return out


def cell_steps(cells: set[str], step_cells: dict[str, set[str]], cl_above: Callable[[str], Iterable[str]]) -> set[str]:
    """Steps naming a cell that one of the gene's cells is, or is a kind of."""
    above = set().union(*(set(cl_above(c)) for c in cells)) if cells else set()
    return {idx for idx, named in step_cells.items() if named & above}


def study(slug: str, graph, verbose: bool, cells: bool) -> dict[str, int]:
    up, reg, alias, name = graph
    memo: dict[str, frozenset[str]] = {}
    genes = [r["gene_symbol"] for r in ts.read_tsv(ts.DATA / "checklists" / slug / "genes.tsv")]
    steps = ts.read_tsv(ts.DATA / "checklists" / slug / "steps.tsv")
    by_symbol = gs.accessions_by_symbol(set(genes))
    accessions = set().union(*by_symbol.values()) if by_symbol else set()
    gaf, breadth = ts.gaf_by_accession(accessions, alias, up, memo)
    ic = lambda t: -math.log(max(breadth.get(t, 0), 1) / breadth["_proteins"])  # noqa: E731
    step_go = {s["step_index"]: [g for g in (alias.get(x, x) for x in ts.step_terms(s)) if g in up] for s in steps}
    step_name = {s["step_index"]: s["name"] for s in steps}
    curated = {g: {t for a in by_symbol.get(g, ()) for t, e, _ in gaf.get(a, ()) if e != "IEA" and t in up}
               for g in genes}
    ranked = {g: rank_steps(curated[g], step_go, lambda t: ts.reached(t, up, reg, memo),
                            lambda t: ts.closure(t, up, memo), ic) for g in genes}
    hand = {g: s for g, s in hand_steps(slug).items() if g in ranked}
    tops = {g: {r[0] for r in rk if r[1] == rk[0][1]} for g, rk in ranked.items() if rk}
    clear = {g: clear_step(rk) for g, rk in ranked.items()}
    unplaced = [g for g in genes if g not in hand]
    # Steps the strict rule (`gene_steps.tsv`) already gives the gene: agreement there is the same join read twice.
    strict: dict[str, set[str]] = defaultdict(set)
    for r in ts.read_tsv(ts.JOINS / "gene_steps.tsv"):
        if r["slug"] == slug:
            strict[r["gene"]].add(r["step_index"])
    loose = [g for g, s in hand.items() if not s & strict[g]]  # hand-placed where the strict rule reaches no hand step
    out = {
        "genes": len(genes), "hand": len(hand),
        "hand_top": sum(len(tops.get(g, ())) == 1 and tops[g] <= s for g, s in hand.items()),
        "hand_top_tied": sum(bool(s & tops.get(g, set())) for g, s in hand.items()),
        "hand_top3": sum(bool(s & {r[0] for r in ranked[g][:3]}) for g, s in hand.items()),
        "hand_commonest": max(Counter(x for s in hand.values() for x in s).values(), default=0),
        "hand_clear": sum(bool(clear[g]) for g in hand), "hand_clear_agrees": sum(clear[g] in s for g, s in hand.items()),
        "loose": len(loose), "loose_top_tied": sum(bool(hand[g] & tops.get(g, set())) for g in loose),
        "loose_clear": sum(bool(clear[g]) for g in loose), "loose_clear_agrees": sum(clear[g] in hand[g] for g in loose),
        "unplaced": len(unplaced), "unplaced_no_term": sum(not curated[g] for g in unplaced),
        "unplaced_clear": sum(bool(clear[g]) for g in unplaced),
        "unplaced_clear_new": sum(bool(clear[g]) and clear[g] not in strict[g] for g in unplaced),
    }
    if cells:
        cl_up = {t["id"]: set(t["is_a"]) for t in ts.obo.terms(bl.fetch("cl")) if not t["obsolete"]}
        cl_memo: dict[str, frozenset[str]] = {}
        of_go = go_cells()
        extension: dict[str, set[str]] = defaultdict(set)
        with gzip.open(bl.fetch("gaf"), "rt", encoding="utf-8") as f:
            for line in f:
                c = line.rstrip("\n").split("\t")
                if len(c) > 15 and c[1] in accessions and c[8] == "P":
                    extension[c[1]] |= set(re.findall(r"CL:\d+", c[15]))
        step_cells = {s["step_index"]: set(re.findall(r"CL:\d+", s["cell_types"])) for s in steps}
        gene_cells = {
            g: (set().union(*(extension[a] for a in by_symbol.get(g, ())),
                            *(of_go.get(x, set()) for t in curated[g] for x in ts.reached(t, up, reg, memo)))
                - BROAD_CELLS) for g in genes}
        on = {g: cell_steps(gene_cells[g], step_cells, lambda c: ts.closure(c, cl_up, cl_memo)) for g in genes}
        out |= {"hand_with_cell_step": sum(bool(on[g]) for g in hand),
                "hand_cell_step_agrees": sum(bool(s & on[g]) for g, s in hand.items()),
                "hand_one_cell_step": sum(len(on[g]) == 1 for g in hand),
                "unplaced_with_cell_step": sum(bool(on[g]) for g in unplaced),
                "steps_naming_commonest_cell": max(Counter(c for v in step_cells.values() for c in v).values(), default=0)}
    if verbose:
        for g in genes:
            tag = f"hand step {','.join(sorted(hand[g], key=ts.step_order))}" if g in hand else "no step"
            print(f"{g} ({tag}; {len(curated[g])} curated processes; clear: {clear[g] or 'none'}"
                  + (f"; cell steps: {','.join(sorted(on[g], key=ts.step_order)) or 'none'}" if cells else "") + ")")
            for idx, score, a, t, m in ranked[g][:3]:
                print(f"    {score:.2f}  #{idx} {step_name[idx]}: {name[a]} ~ {name[t]}, sharing {name[m]}")
    print(slug, " ".join(f"{k}={v}" for k, v in out.items()))
    return out


def main(argv: list[str] | None = None) -> int:
    p = argparse.ArgumentParser(description=__doc__.split("\n", 1)[0])
    p.add_argument("slugs", nargs="*")
    p.add_argument("--large", action="store_true", help="the 10 large diseases")
    p.add_argument("--cells", action="store_true", help="also the CL cell route (downloads go-plus)")
    p.add_argument("-v", "--verbose", action="store_true", help="every gene's top 3 steps")
    args = p.parse_args(argv)
    slugs = args.slugs + ([r["slug"] for r in ts.read_tsv(ts.DATA / "large.tsv")] if args.large else [])
    if not slugs:
        p.error("name a disease or pass --large")
    up, reg, alias = ts.go_graph()
    name = {t["id"]: t["name"] for t in ts.obo.terms(bl.fetch("go"))}
    for slug in dict.fromkeys(slugs):
        study(slug, (up, reg, alias, name), args.verbose, args.cells)
    return 0


if __name__ == "__main__":
    sys.exit(main())
