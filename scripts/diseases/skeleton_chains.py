"""G3.12d: chain a skeleton disease's stated links into derivations from a cause to each symptom.

Reads a links file whose links are a DisMech skeleton's (`data/evidence/<slug>_links.json`, each with
`lean.name` and `lean.claim` = `.effect AGENT .SIGN (.KIND TARGET)`) and the statements the evidence
search rendered for it (`scripts/evidence/link_evidence.py run --lean ...`). For each link to a symptom
(a `p_` entity) that has a statement, it writes one derivation: the link chained onto the longest run of
stated links that leads to its agent from a step nothing leads to (`viaProcess`, `viaPhenotype`,
`viaActivity` or `viaAmount` by the kind of the step between). A link with no statement breaks the chain there, so the
derivation starts at the first stated step. `scripts/coverage/g3.py` then counts the symptom, and every
step on the chain, once each link holds the bar's sound quotes.

    uv run python scripts/diseases/skeleton_chains.py data/evidence/X_links.json \\
        BioLean/Lib/Diseases/X/Statements.lean BioLean/Lib/Diseases/X/Chains.lean
"""
from __future__ import annotations

import json
import re
import sys
from pathlib import Path

CLAIM = re.compile(r"^\.effect (\w+) \.(pos|neg) \(\.(\w+) (\w+)\)$")
VIA = {"process": "viaProcess", "phenotype": "viaPhenotype", "activity": "viaActivity", "amount": "viaAmount"}


def stated_names(statements: str) -> set[str]:
    return set(re.findall(r"^def (\w+) : Statement", statements, re.M))


def chains(links: list[dict], stated: set[str]) -> list[tuple[str, str]]:
    """(name, derivation term) for each stated link to a symptom."""
    edges = []  # (agent, target, kind, statement name)
    for link in links:
        m = CLAIM.match(link["lean"]["claim"])
        if not m:
            raise SystemExit(f"{link['id']}: claim is not `.effect A .s (.k T)`: {link['lean']['claim']}")
        edges.append((m[1], m[4], m[3], link["lean"]["name"]))
    into = {}  # target -> stated edges into it
    for e in edges:
        if e[3] in stated:
            into.setdefault(e[1], []).append(e)
    kind_of = {t: k for _, t, k, _ in edges}

    def via(mid: str, before: str | None, name: str) -> str:
        """`name`'s link, chained onto `before` (a derivation ending at `mid`) when there is one."""
        if not before:
            return f"lit {name}"
        if kind_of[mid] not in VIA:
            raise SystemExit(f"{name}: no chaining rule through a step of kind {kind_of[mid]}")
        return f"{VIA[kind_of[mid]]} ({before}) (lit {name})"

    def term(agent: str, seen: frozenset[str]) -> tuple[int, str | None]:
        """Longest stated derivation ending at `agent` (length, term), or (0, None)."""
        best: tuple[int, str | None] = (0, None)
        for a, _, _, name in into.get(agent, []):
            if a in seen:
                continue
            n, before = term(a, seen | {a})
            if n + 1 > best[0]:
                best = (n + 1, via(a, before, name))
        return best

    out = []
    for a, t, _, name in edges:
        if name in stated and t.startswith("p_"):
            out.append((name, via(a, term(a, frozenset({a}))[1], name)))
    return out


def render(links_path: Path, statements_path: Path) -> str:
    data = json.loads(links_path.read_text(encoding="utf-8"))
    stmt_text = statements_path.read_text(encoding="utf-8")
    module = ".".join(statements_path.with_suffix("").parts)
    ns = data["lean"]["namespace"]
    lines = [f"import {module}", "",
             f"/-! Rendered by `scripts/diseases/skeleton_chains.py` from `{links_path}`. Do not edit by hand.",
             "One derivation per stated link to a symptom, chained from the first stated step that leads to it. -/",
             "", f"namespace {ns}", "open Derivation", ""]
    for name, t in chains(data["links"], stated_names(stmt_text)):
        lines.append(f"def chain_{name} := {t}")
    lines += ["", f"end {ns}", ""]
    return "\n".join(lines)


def main() -> None:
    links, statements, out = map(Path, sys.argv[1:4])
    out.write_text(render(links, statements), encoding="utf-8")
    print(f"{out}: {sum(1 for x in out.read_text().splitlines() if x.startswith('def '))} derivations")


if __name__ == "__main__":
    main()
