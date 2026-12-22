"""G3.8, G3.13: the derivations that join a disease's checklist genes, treatments and symptoms to its model.

Reads a join links file (`data/evidence/<slug>_join_links.json`) and the statements the evidence
search rendered for it (`scripts/evidence/link_evidence.py run --lean ...`), and writes one
derivation per link that has a statement:

* a gene: `lit <statement>`; on a hand step (`data/diseases/joins/hand_steps.tsv`, G3.26-b-a: a step the link's
  `dismech_step` names by its index, "H1"), `viaProcess (lit <statement>) (lit <onward>)`, with `onward` the
  hand step's statement on to a checklist step, so the gene reaches the model. The onward statement lives in a
  module of `lean.join_imports`; while it has no statement there, the gene is not joined;
* a gene on a checklist sign with `lean.onward` (G3.21a-d-i-t-d-a-a: "LDLR lowers hypercholesterolemia", onward
  "hypercholesterolemia raises subendothelial LDL retention", the step the link's `dismech_step` names): `lit
  <statement>`, which reaches the sign as a symptom, and once the onward statement (in a module of
  `lean.join_imports`) is stated, `join_<name>_to_step`, the gene chained through the sign on to the step
  (`viaPhenotype`, or the rule for the sign's kind), so the gene joins through a step it acts on (D1);
* a treatment whose target is the amount of another checklist drug that has its own statement
  ("entacapone raises the amount of levodopa"): `viaAmount (lit <statement>) (lit <other>)`;
* any other treatment: no derivation. Its statement alone joins it, and a derivation from a drug to
  a symptom would make `scripts/coverage/g3.py` count the symptom as explained by a cause;
* a symptom (G3.13): the statement "step raises symptom", chained onto the derivation that leads to
  the step when the link names one (`lean.via`: `rule`, `viaPhenotype` or `viaProcess` by the kind
  of the step, and `from`, the derivation of the step), so the symptom is reached from a cause; else
  `lit <statement>`. Modules the `from` derivations need are listed in the file's `lean.join_imports`.

`scripts/coverage/g3.py` counts a gene or treatment as joined when each link used holds 2 sound
quotes from different papers.

Usage:
    uv run python scripts/diseases/render_joins.py data/evidence/parkinsons_join_links.json \\
        BioLean/Stress/Parkinsons/JoinStatements.lean BioLean/Stress/Parkinsons/Joins.lean
"""
from __future__ import annotations

import csv
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
HAND_STEPS = ROOT / "data/diseases/joins/hand_steps.tsv"
CLAIM = re.compile(r"^\.effect (\S+) \.(pos|neg) \(\.(\w+) (\S+)\)$")
VIA = {"process": "viaProcess", "phenotype": "viaPhenotype", "activity": "viaActivity", "amount": "viaAmount"}
MUL = {("pos", "pos"): "pos", ("pos", "neg"): "neg", ("neg", "pos"): "neg", ("neg", "neg"): "pos"}


def stated_in(path: Path) -> set[str]:
    """The statements a Lean file defines."""
    return set(re.findall(r"(?m)^def (\S+) : Statement where", path.read_text(encoding="utf-8")))


def hand_onward(links_path: Path, hand_steps: Path) -> dict[str, str]:
    """Each hand step of the links file's disease (`<slug>_join_links.json`): its index -> its onward statement."""
    slug = links_path.name.removesuffix("_join_links.json")
    with hand_steps.open(encoding="utf-8") as f:
        return {r["step_index"]: r["onward"] for r in csv.DictReader(f, delimiter="\t") if r["slug"] == slug}


def render(links_path: Path, statements_path: Path, hand_steps: Path = HAND_STEPS, root: Path = ROOT) -> str:
    data = json.loads(links_path.read_text(encoding="utf-8"))
    stated = stated_in(statements_path)
    onward = hand_onward(links_path, hand_steps)
    onward_stated = set().union(*(stated_in(p) for m in data["lean"].get("join_imports", [])
                                  if (p := root / (m.replace(".", "/") + ".lean")).exists()))  # fmt: skip
    ns = data["lean"]["namespace"]
    module = ".".join(statements_path.with_suffix("").parts)
    claims = {}
    genes = {link["lean"]["name"] for link in data["links"] if link.get("checklist") == "genes"}
    on_hand = {link["lean"]["name"]: onward[link["dismech_step"]] for link in data["links"]
               if link.get("checklist") == "genes" and link.get("dismech_step") in onward}  # fmt: skip
    via = {link["lean"]["name"]: link["lean"].get("via") for link in data["links"] if link.get("checklist") == "symptoms"}
    on_sign = {link["lean"]["name"]: link["lean"]["onward"] for link in data["links"]
               if link.get("checklist") == "genes" and link["lean"].get("onward")}  # fmt: skip
    for link in data["links"]:
        m = CLAIM.match(link["lean"]["claim"])
        if m is None:
            raise ValueError(f"{link['id']}: cannot read claim {link['lean']['claim']!r}")
        claims[link["lean"]["name"]] = m.groups()
    by_agent = {agent: name for name, (agent, _, kind, _) in claims.items() if kind != "amount" and name in stated}
    imports = [module] + data["lean"].get("join_imports", [])
    out = [*(f"import {m}" for m in imports), "",
           f"/-! Rendered by `scripts/diseases/render_joins.py` from `{links_path}`. Do not edit by hand.",
           "One derivation per checklist gene, treatment or symptom whose link has a statement (tasks G3.8, G3.13). -/", "",
           f"namespace {ns}", "open Derivation", ""]  # fmt: skip
    for name, (agent, sign, kind, target) in claims.items():
        if name not in stated:
            out.append(f"-- {name}: no statement, no join.")
        elif name in via and via[name]:
            out.append(f"def join_{name} :=\n  {via[name]['rule']} ({via[name]['from']}) (lit {name})")
        elif name in via:
            out.append(f"def join_{name} : Derivation ({data_claim(agent, sign, kind, target)}) := lit {name}")
        elif name in on_hand and on_hand[name] in onward_stated:
            out.append(f"def join_{name} :=\n  viaProcess (lit {name}) (lit {on_hand[name]})")
        elif name in on_hand:
            out.append(f"-- {name}: on a hand step whose onward link {on_hand[name]} has no statement, no join.")
        elif kind != "amount" and name not in genes:
            out.append(f"-- {name}: a treatment stated directly on its target; the statement is the join.")
        elif kind != "amount":
            out.append(f"def join_{name} : Derivation ({data_claim(agent, sign, kind, target)}) := lit {name}")
            if name in on_sign and on_sign[name] in onward_stated:
                out.append(f"def join_{name}_to_step :=\n  {VIA[kind]} (lit {name}) (lit {on_sign[name]})")
            elif name in on_sign:
                out.append(f"-- {name}: its sign's onward link {on_sign[name]} has no statement, so it reaches no step.")
        elif target in by_agent:
            _, sign2, kind2, target2 = claims[by_agent[target]]
            out.append(f"def join_{name} : Derivation ({data_claim(agent, MUL[sign, sign2], kind2, target2)}) :=\n"
                       f"  viaAmount (lit {name}) (lit {by_agent[target]})")  # fmt: skip
        else:
            out.append(f"-- {name}: {target} has no statement of its own, no join.")
    return "\n".join(out + ["", f"end {ns}", ""])


def data_claim(agent: str, sign: str, kind: str, target: str) -> str:
    return f".effect {agent} .{sign} (.{kind} {target})"


def main(argv: list[str]) -> int:
    links, statements, out = (Path(p) for p in argv[1:4])
    out.write_text(render(links, statements), encoding="utf-8")
    print(f"{out}: {out.read_text(encoding='utf-8').count('def join_')} joins")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
