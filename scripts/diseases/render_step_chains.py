"""G3.10c: chain a disease's step-to-step statements onto its symptom and gene joins.

A step-to-step statement ("synovial hypoxia raises glycolytic reprogramming") counts for G3 only on a
derivation that ends at a symptom. This script reads the statements the evidence search rendered for
three links files (steps, symptoms, joins) and writes one derivation per path through the stated
links:

* every path of 1 or more stated step links that ends in a stated symptom link
  ("hypoxia raises glycolysis, glycolysis raises cytokines, cytokines raise anemia"), so every step on
  it lies on a derivation from a cause to a symptom;
* every such path, of 0 or more step links, with a stated gene link in front ("PADI4 raises NET
  formation, NETs raise ACPA positivity"), so the gene is joined through the model to a symptom;
* with `--treatments` (G3.8i), the same with a stated treatment link in front ("metformin lowers hepatic
  glucose overproduction, which raises type 2 diabetes"). A treatment counts for G3 by its join to a step
  alone, so these chains are read-outs: they say which symptom each drug reaches through the model.

Each suffix of a path is its own derivation: `scripts/coverage/g3.py` counts a derivation only when
every link on it holds 2 sound quotes, so a short path can count while a longer one does not. The
chaining rule follows the kind of the middle target (`viaProcess`, `viaPhenotype`, `viaActivity`).
Statements without a sound quote are not in the statements files, so they never appear.

Usage:
    uv run python scripts/diseases/render_step_chains.py \\
        --steps data/evidence/rheumatoid_arthritis_step_links.json BioLean/Lib/Diseases/RheumatoidArthritis/StepStatements.lean \\
        --symptoms data/evidence/rheumatoid_arthritis_symptom_links.json BioLean/Lib/Diseases/RheumatoidArthritis/SymptomStatements.lean \\
        --joins data/evidence/rheumatoid_arthritis_join_links.json BioLean/Lib/Diseases/RheumatoidArthritis/JoinStatements.lean \\
        --out BioLean/Lib/Diseases/RheumatoidArthritis/Chains.lean
"""
from __future__ import annotations

import argparse
import json
import re
from dataclasses import dataclass
from pathlib import Path

from render_joins import CLAIM

RULE = {"process": "viaProcess", "phenotype": "viaPhenotype", "activity": "viaActivity"}


@dataclass(frozen=True)
class Stated:
    name: str
    agent: str
    sign: str
    kind: str
    target: str


def stated(links_path: Path, statements_path: Path, checklist: str | None = None) -> list[Stated]:
    """The links of a file that have a statement, optionally only those of one checklist."""
    names = set(re.findall(r"(?m)^def (\S+) : Statement where", statements_path.read_text(encoding="utf-8")))
    out = []
    for link in json.loads(links_path.read_text(encoding="utf-8"))["links"]:
        if checklist and link.get("checklist") != checklist:
            continue
        name = link["lean"]["name"]
        m = CLAIM.match(link["lean"]["claim"])
        if m is None:
            raise ValueError(f"{link['id']}: cannot read claim {link['lean']['claim']!r}")
        if name in names:
            out.append(Stated(name, *m.groups()))
    return out


def paths(steps: list[Stated], end: Stated) -> list[list[Stated]]:
    """Every path of stated step links (0 or more, in order) that ends at `end`'s agent; no step twice."""
    found: list[list[Stated]] = [[]]

    def back(path: list[Stated], node: str, seen: frozenset[str]) -> None:
        for s in steps:
            if s.target == node and s.agent not in seen:
                p = [s, *path]
                found.append(p)
                back(p, s.agent, seen | {s.agent})

    back([], end.agent, frozenset({end.agent}))
    return found


def term(chain: list[Stated]) -> str:
    """`rule (lit a) (rule (lit b) (lit c))`: each link chained onto the derivation after it."""
    expr = f"lit {chain[-1].name}"
    for s in reversed(chain[:-1]):
        expr = f"{RULE[s.kind]} (lit {s.name}) ({expr})"
    return expr


def render(steps: list[Stated], symptoms: list[Stated], genes: list[Stated], imports: list[str], ns: str,
           source: str, treatments: list[Stated] = ()) -> tuple[str, dict[str, int]]:  # fmt: skip
    out = [*(f"import {m}" for m in imports), "",
           f"/-! Rendered by `scripts/diseases/render_step_chains.py` from {source}. Do not edit by hand.",
           "Step-to-step statements (task G3.10c) chained onto the symptom and gene joins: one derivation per path",
           "of stated links that ends at a symptom. -/", "",
           f"namespace {ns}", "open Derivation", ""]  # fmt: skip
    seen: set[str] = set()
    counts = {"step_chains": 0, "gene_chains": 0, "gene_chains_through_a_step_link": 0}
    if treatments:
        counts |= {"treatment_chains": 0, "treatments_reaching_a_symptom": 0}
    reached: set[str] = set()
    for end in symptoms:
        for path in paths(steps, end):
            starts = [path[0].agent if path else end.agent]
            heads = [[]] if path else []
            heads += [[g] for g in [*genes, *treatments] if g.target in starts]
            for head in heads:
                chain = [*head, *path, end]
                name = "chain_" + "_".join(s.name for s in chain)
                if name in seen:
                    raise ValueError(f"two chains named {name}")
                seen.add(name)
                out.append(f"def {name} :=\n  {term(chain)}")
                if head and head[0] in treatments:
                    counts["treatment_chains"] += 1
                    reached.add(head[0].name)
                elif head:
                    counts["gene_chains"] += 1
                    counts["gene_chains_through_a_step_link"] += bool(path)
                else:
                    counts["step_chains"] += 1
    if treatments:
        counts["treatments_reaching_a_symptom"] = len(reached)
    if not seen:
        out.append("-- No path of stated links ends at a symptom yet.")
    return "\n".join(out + ["", f"end {ns}", ""]), counts


def module(path: Path) -> str:
    return ".".join(path.with_suffix("").parts)


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("--steps", nargs=2, required=True, metavar=("LINKS", "STATEMENTS"))
    ap.add_argument("--symptoms", nargs=2, required=True, metavar=("LINKS", "STATEMENTS"))
    ap.add_argument("--joins", nargs=2, required=True, metavar=("LINKS", "STATEMENTS"))
    ap.add_argument("--out", required=True)
    ap.add_argument("--treatments", action="store_true",
                    help="also chain the joins file's treatment links (read-outs; G3.8i)")
    a = ap.parse_args(argv)
    (sl, ss), (yl, ys), (jl, js) = ((Path(x), Path(y)) for x, y in (a.steps, a.symptoms, a.joins))
    ns = json.loads(sl.read_text(encoding="utf-8"))["lean"]["namespace"]
    treatments = stated(jl, js, "treatments") if a.treatments else []
    text, counts = render(stated(sl, ss), stated(yl, ys), stated(jl, js, "genes"),
                          [module(ss), module(ys), module(js)], ns, f"`{sl}`, `{yl}` and `{jl}`",
                          treatments)  # fmt: skip
    Path(a.out).write_text(text, encoding="utf-8")
    print(f"{a.out}: {json.dumps(counts)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
