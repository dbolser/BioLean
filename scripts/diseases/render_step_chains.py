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
Statements without a sound quote are not in the statements files, so they never appear. A link whose links file
gives it a `no_chains` reason starts or carries no chain (G3.17j-whole-body).

`--steps` and `--symptoms` may be given more than once (G3.16a: Parkinson's program 12 statements and its new
DisMech step links; a symptoms file's links of checklist "symptoms" only). `--through LINKS` keeps only the chains that
use at least one link of that file, so a model whose earlier chains are already rendered gains only the new ones; a
new symptom link is then a derivation on its own.

A DisMech skeleton's links file holds both kinds (G3.8n, asthma): the steps files' links to a symptom (a `p_` entity)
end the chains, while their other links are the steps. `--symptoms` adds hand-written symptom links beside them
(G3.8p: asthma's DisMech symptom links and `asthma_symptom_links.json` both end chains). With `--mapping`, a step the
disease's mapping file names as a checklist symptom ends chains as well (G3.21a-d-i-t-d-b-b-b: T1D's ketoacidosis is
its DKA step, which no link leads on from).

A symptom link alone is a derivation too (a sound link off a step with no sound link in). It is written here unless a
module beside `--out` already derives it alone (`def ... := lit NAME`, as `render_joins.py` writes a symptoms file's
joins: RA's and Parkinson's `SymptomJoins.lean`), so each is derived exactly once (G3.21a-d-i-t-d-b-b-b-c).

Usage:
    uv run python scripts/diseases/render_step_chains.py \\
        --steps data/evidence/rheumatoid_arthritis_step_links.json BioLean/Lib/Diseases/RheumatoidArthritis/StepStatements.lean \\
        --symptoms data/evidence/rheumatoid_arthritis_symptom_links.json BioLean/Lib/Diseases/RheumatoidArthritis/SymptomStatements.lean \\
        --joins data/evidence/rheumatoid_arthritis_join_links.json BioLean/Lib/Diseases/RheumatoidArthritis/JoinStatements.lean \\
        --out BioLean/Lib/Diseases/RheumatoidArthritis/Chains.lean
"""
from __future__ import annotations

import argparse
import csv
import json
import re
import sys
from dataclasses import dataclass
from pathlib import Path

from render_joins import CLAIM

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "coverage"))
import g3  # noqa: E402  (one reading of a Lean module's defs: g3.py's)

RULE = {"process": "viaProcess", "phenotype": "viaPhenotype", "activity": "viaActivity"}


@dataclass(frozen=True)
class Stated:
    name: str
    agent: str
    sign: str
    kind: str
    target: str


def stated(links_path: Path, statements_path: Path, checklist: str | None = None) -> list[Stated]:
    """The links of a file that have a statement, optionally only those of one checklist.

    A link with a `no_chains` reason is left out (G3.17j-whole-body): its statement and join stay, but evidence
    says the effect does not carry on through the model (IGF1R: sound in cells, opposite in the whole body)."""
    names = set(re.findall(r"(?m)^def (\S+) : Statement where", statements_path.read_text(encoding="utf-8")))
    out = []
    for link in json.loads(links_path.read_text(encoding="utf-8"))["links"]:
        if (checklist and link.get("checklist") != checklist) or link.get("no_chains"):
            continue
        name = link["lean"]["name"]
        m = CLAIM.match(link["lean"]["claim"])
        if m is None:
            raise ValueError(f"{link['id']}: cannot read claim {link['lean']['claim']!r}")
        if name in names:
            out.append(Stated(name, *m.groups()))
    return out


def mapped_steps(mapping: Path) -> set[str]:
    """The step entities a disease's mapping file names as checklist symptoms (T1D: ketoacidosis is the step DKA)."""
    with mapping.open(encoding="utf-8", newline="") as f:
        rows = [{k: (v or "").strip() for k, v in r.items()} for r in csv.DictReader(f, delimiter="\t")]
    return {r["lean_entity"] for r in rows if r["checklist"] == "symptoms" and r["lean_entity"].startswith("s_")}


def lone_derivations(lean: str) -> list[str]:
    """The statements a Lean module derives alone (`def x ... := lit y`), read as `scripts/coverage/g3.py` reads defs."""
    out = []
    for _, chunk in g3._split_top_level_defs(g3.strip_lean_comments(lean)):
        # the body is `lit NAME` alone on its line (a later top-level command such as `open` stays in g3's chunk)
        m = re.match(r"lit\s+(\w+)[ \t]*(?:\n|$)", chunk.split(":=", 1)[-1].strip()) if ":=" in chunk else None
        out += [m[1]] if m else []
    return out


def derived_alone(out: Path) -> set[str]:
    """Statements a module beside `out` already derives alone (`render_joins.py`: `def join_x : ... := lit x`)."""
    return {name for p in sorted(out.parent.glob("*.lean")) if p.resolve() != out.resolve()
            for name in lone_derivations(p.read_text(encoding="utf-8"))}  # fmt: skip


def paths(steps: list[Stated], end: Stated) -> list[list[Stated]]:
    """Every path of stated step links (0 or more, in order) that ends at `end`'s agent; no step twice."""
    found: list[list[Stated]] = [[]]

    def back(path: list[Stated], node: str, seen: frozenset[str]) -> None:
        for s in steps:
            if s.target == node and s.agent not in seen:
                p = [s, *path]
                found.append(p)
                back(p, s.agent, seen | {s.agent})

    back([], end.agent, frozenset({end.agent, end.target}))  # an end at a step (`--mapping`) is not walked through
    return found


def term(chain: list[Stated]) -> str:
    """`rule (lit a) (rule (lit b) (lit c))`: each link chained onto the derivation after it."""
    expr = f"lit {chain[-1].name}"
    for s in reversed(chain[:-1]):
        expr = f"{RULE[s.kind]} (lit {s.name}) ({expr})"
    return expr


def render(steps: list[Stated], symptoms: list[Stated], genes: list[Stated], imports: list[str], ns: str,
           source: str, treatments: list[Stated] = (), through: set[str] | None = None,
           elsewhere: set[str] = frozenset()) -> tuple[str, dict[str, int]]:  # fmt: skip
    """`elsewhere`: end links another module already derives alone, so no `chain_<end> := lit <end>` is written."""
    out = [*(f"import {m}" for m in imports), "",
           f"/-! Rendered by `scripts/diseases/render_step_chains.py` from {source}. Do not edit by hand.",
           "Step-to-step statements (task G3.10c) chained onto the symptom and gene joins: one derivation per path",
           "of stated links that ends at a symptom. -/", "",
           f"namespace {ns}", "open Derivation", ""]  # fmt: skip
    seen: set[str] = set()
    counts = {"step_chains": 0, "symptom_links_alone": 0, "gene_chains": 0, "gene_chains_through_a_step_link": 0}
    if treatments:
        counts |= {"treatment_chains": 0, "treatments_reaching_a_symptom": 0}
    reached: set[str] = set()
    for end in symptoms:
        for path in paths(steps, end):
            starts = [path[0].agent if path else end.agent]
            # a symptom link alone is a derivation once: here, unless another module derives it alone (`elsewhere`)
            heads = [[]] if path or end.name not in elsewhere else []
            heads += [[g] for g in [*genes, *treatments] if g.target in starts]
            for head in heads:
                chain = [*head, *path, end]
                if through is not None and not through & {s.name for s in chain}:
                    continue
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
                elif path:
                    counts["step_chains"] += 1
                else:
                    counts["symptom_links_alone"] += 1
    if treatments:
        counts["treatments_reaching_a_symptom"] = len(reached)
    if not seen:
        out.append("-- No path of stated links ends at a symptom yet.")
    return "\n".join(out + ["", f"end {ns}", ""]), counts


def module(path: Path) -> str:
    return ".".join(path.with_suffix("").parts)


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("--steps", nargs=2, required=True, action="append", metavar=("LINKS", "STATEMENTS"))
    ap.add_argument("--symptoms", nargs=2, action="append", metavar=("LINKS", "STATEMENTS"),
                    help="symptom links beside the steps files' own links to a symptom (`p_` entity)")
    ap.add_argument("--joins", nargs=2, required=True, metavar=("LINKS", "STATEMENTS"))
    ap.add_argument("--out", required=True)
    ap.add_argument("--namespace", help="Lean namespace (default: the first steps file's)")
    ap.add_argument("--through", help="links file: keep only chains using one of its links (G3.16a)")
    ap.add_argument("--treatments", action="store_true",
                    help="also chain the joins file's treatment links (read-outs; G3.8i)")
    ap.add_argument("--mapping", help="the disease's mapping TSV: a step it names as a checklist symptom ends chains "
                                      "too, as a symptom link does (G3.21a-d-i-t-d-b-b-b)")
    a = ap.parse_args(argv)
    steps = [(Path(x), Path(y)) for x, y in a.steps]
    symptoms = [(Path(x), Path(y)) for x, y in a.symptoms or []]
    jl, js = Path(a.joins[0]), Path(a.joins[1])
    ns = a.namespace or json.loads(steps[0][0].read_text(encoding="utf-8"))["lean"]["namespace"]
    treatments = stated(jl, js, "treatments") if a.treatments else []
    through = None
    if a.through:
        through = {x["lean"]["name"] for x in json.loads(Path(a.through).read_text(encoding="utf-8"))["links"]}
    multi = len(symptoms) > 1
    imports = list(dict.fromkeys(module(p) for _, p in [*steps, *symptoms, (jl, js)]))
    source = ", ".join(f"`{p}`" for p in dict.fromkeys(str(x) for x, _ in [*steps, *symptoms, (jl, js)]))
    step_links = [s for lp, sp in steps for s in stated(lp, sp)]
    # G3.21a-d-i-t-d-b-b-b: a step the mapping names as a checklist symptom (T1D: ketoacidosis is the step DKA) ends
    # chains too, so a link into it is on a derivation even when no link leads on (g3.step_symptom_reached joins the
    # symptom when a sound link reaches the step). It stays a step, so chains through it (hyperglycemia) are kept.
    symptom_steps = mapped_steps(Path(a.mapping)) if a.mapping else set()
    ends = [s for s in step_links if s.target.startswith("p_") or s.target in symptom_steps]
    step_links = [s for s in step_links if not s.target.startswith("p_")]
    ends += [s for lp, sp in symptoms for s in stated(lp, sp, "symptoms" if multi else None)]
    ends = list(dict.fromkeys(ends))  # a file given as both --steps and --symptoms ends each chain once
    # G3.30a: a sign-to-sign link (T1D: polyuria raises polydipsia) starts at a sign another link ends at, so that link
    # is a step of its chains too, as `skeleton_chains.py` chains a sign onto the link that joins its cause sign.
    causes = {e.agent for e in ends}
    step_links += [e for e in ends if e.target in causes and e not in step_links]
    text, counts = render(step_links, ends, stated(jl, js, "genes"), imports, ns, source, treatments,
                          through, derived_alone(Path(a.out)))  # fmt: skip
    Path(a.out).write_text(text, encoding="utf-8")
    print(f"{a.out}: {json.dumps(counts)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
