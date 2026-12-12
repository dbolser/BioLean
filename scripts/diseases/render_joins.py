"""G3.8: the derivations that join a disease's checklist genes and treatments to its model.

Reads a join links file (`data/evidence/<slug>_join_links.json`) and the statements the evidence
search rendered for it (`scripts/evidence/link_evidence.py run --lean ...`), and writes one
derivation per link that has a statement:

* a gene: `lit <statement>`;
* a treatment whose target is the amount of another checklist drug that has its own statement
  ("entacapone raises the amount of levodopa"): `viaAmount (lit <statement>) (lit <other>)`;
* any other treatment: no derivation. Its statement alone joins it, and a derivation from a drug to
  a symptom would make `scripts/coverage/g3.py` count the symptom as explained by a cause.

`scripts/coverage/g3.py` counts a gene or treatment as joined when each link used holds 2 sound
quotes from different papers.

Usage:
    uv run python scripts/diseases/render_joins.py data/evidence/parkinsons_join_links.json \\
        BioLean/Stress/Parkinsons/JoinStatements.lean BioLean/Stress/Parkinsons/Joins.lean
"""
from __future__ import annotations

import json
import re
import sys
from pathlib import Path

CLAIM = re.compile(r"^\.effect (\S+) \.(pos|neg) \(\.(\w+) (\S+)\)$")
MUL = {("pos", "pos"): "pos", ("pos", "neg"): "neg", ("neg", "pos"): "neg", ("neg", "neg"): "pos"}


def render(links_path: Path, statements_path: Path) -> str:
    data = json.loads(links_path.read_text(encoding="utf-8"))
    stated = set(re.findall(r"(?m)^def (\S+) : Statement where", statements_path.read_text(encoding="utf-8")))
    ns = data["lean"]["namespace"]
    module = ".".join(statements_path.with_suffix("").parts)
    claims = {}
    genes = {link["lean"]["name"] for link in data["links"] if link.get("checklist") == "genes"}
    for link in data["links"]:
        m = CLAIM.match(link["lean"]["claim"])
        if m is None:
            raise ValueError(f"{link['id']}: cannot read claim {link['lean']['claim']!r}")
        claims[link["lean"]["name"]] = m.groups()
    by_agent = {agent: name for name, (agent, _, kind, _) in claims.items() if kind != "amount" and name in stated}
    out = [f"import {module}", "",
           f"/-! Rendered by `scripts/diseases/render_joins.py` from `{links_path}`. Do not edit by hand.",
           "One derivation per checklist gene or treatment whose link has a statement (task G3.8). -/", "",
           f"namespace {ns}", "open Derivation", ""]  # fmt: skip
    for name, (agent, sign, kind, target) in claims.items():
        if name not in stated:
            out.append(f"-- {name}: no statement, no join.")
        elif kind != "amount" and name not in genes:
            out.append(f"-- {name}: a treatment stated directly on its target; the statement is the join.")
        elif kind != "amount":
            out.append(f"def join_{name} : Derivation ({data_claim(agent, sign, kind, target)}) := lit {name}")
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
