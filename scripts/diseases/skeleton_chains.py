"""G3.12d: chain a skeleton disease's stated links into derivations from a cause to each symptom.

Reads a links file whose links are a DisMech skeleton's (`data/evidence/<slug>_links.json`, each with
`lean.name` and `lean.claim` = `.effect AGENT .SIGN (.KIND TARGET)`) and the statements the evidence
search rendered for it (`scripts/evidence/link_evidence.py run --lean ...`). For each link to a symptom
(a `p_` entity) that has a statement, it writes one derivation: the link chained onto the longest run of
stated links that leads to its agent from a step nothing leads to (`viaProcess`, `viaPhenotype`, `viaActivity` or
`viaAmount` by the kind of the step between). A shorter run is written too (`..._via_<step>`) when it passes a step no
longer run covers (G3.15o: Gaucher's stromal secretome branch). When several such roots reach the link (G3.12e: C3 gain of
function and DGKE loss), it writes one derivation per root, so each root's steps join. A link with no statement breaks
the chain there, so the derivation starts at the first stated step. `scripts/coverage/g3.py` then counts the symptom, and every
step on the chain, once each link holds the bar's sound quotes.

G3.21a-c: the longest run is chosen by structure alone, so on a dense, cyclic skeleton it can wind through a link below
the bar and fail g3.py whole while a shorter run, every link at the bar, is never written. So the same choice runs again
over the links at the bar alone (a link's `need` sound papers, as g3.py counts them), and a run it finds is written too
(`..._bar_from_<root>`) when it reaches a step, or the symptom, that no written run at the bar already reaches. Where every
run at the bar is already written, the output is as before.

    uv run python scripts/diseases/skeleton_chains.py data/evidence/X_links.json \\
        BioLean/Lib/Diseases/X/Statements.lean BioLean/Lib/Diseases/X/Chains.lean

More links files may follow, each with its statements (G3.15c: the symptom links `symptom_placement.py` places under
a skeleton step): their links chain onto the same steps.

    ... Chains.lean data/evidence/X_symptom_links.json BioLean/Lib/Diseases/X/SymptomStatements.lean
"""
from __future__ import annotations

import json
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "coverage"))
import g3  # noqa: E402  (one definition of a sound paper: g3.py's)

CLAIM = re.compile(r"^\.effect (\w+) \.(pos|neg) \(\.(\w+) (\w+)\)$")
VIA = {"process": "viaProcess", "phenotype": "viaPhenotype", "activity": "viaActivity", "amount": "viaAmount"}


def stated_names(statements: str) -> set[str]:
    return set(re.findall(r"^def (\w+) : Statement", statements, re.M))


def sound_papers(statements: str) -> dict[str, int]:
    """Statement name -> distinct papers with a sound supporting quote, counted as `scripts/coverage/g3.py` counts them."""
    found: dict[str, g3.LeanStatement] = {}
    g3._parse_statements(g3._split_top_level_defs(g3.strip_lean_comments(statements)), "", {}, found)
    return {name: len(st.sound_support_pmids) for name, st in found.items()}


def chains(links: list[dict], stated: set[str], papers: dict[str, int] | None = None) -> list[tuple[str, str]]:
    """(name, derivation term) for each stated link to a symptom, one per root that reaches it.

    With several roots the name carries the root (`<link>_from_<root>`), so each cause has its own chain. With `papers`
    (statement -> sound papers), runs whose every link holds its `need` are written as well where they add a step."""
    edges = []  # (agent, target, kind, statement name)
    need = {}  # statement name -> sound papers the bar asks of it
    for link in links:
        m = CLAIM.match(link["lean"]["claim"])
        if not m:
            raise SystemExit(f"{link['id']}: claim is not `.effect A .s (.k T)`: {link['lean']['claim']}")
        edges.append((m[1], m[4], m[3], link["lean"]["name"]))
        need[link["lean"]["name"]] = link.get("need", g3.LARGE_MIN_QUOTES)

    def at_bar(name: str) -> bool:
        return papers is not None and papers.get(name, 0) >= need[name]

    into: dict[str, list] = {}  # target -> stated edges into it
    into_bar: dict[str, list] = {}  # target -> stated edges at the bar into it
    for e in edges:
        if e[3] in stated:
            into.setdefault(e[1], []).append(e)
            if at_bar(e[3]):
                into_bar.setdefault(e[1], []).append(e)
    kind_of = {t: k for _, t, k, _ in edges}

    def via(mid: str, before: str | None, name: str) -> str:
        """`name`'s link, chained onto `before` (a derivation ending at `mid`) when there is one."""
        if not before:
            return f"lit {name}"
        if kind_of[mid] not in VIA:
            raise SystemExit(f"{name}: no chaining rule through a step of kind {kind_of[mid]}")
        return f"{VIA[kind_of[mid]]} ({before}) (lit {name})"

    def paths(agent: str, seen: frozenset[str], into: dict[str, list]) -> list[tuple[str, tuple[str, ...], str | None, bool]]:
        """Every stated derivation over `into` ending at `agent` from a root (a step no such link leads into), as (root,
        the steps it passes through from the root, term, every link at the bar); `agent` alone when nothing leads in."""
        out = []
        for a, _, _, name in into.get(agent, []):
            if a not in seen:
                out += [(root, (*steps, a), via(a, before, name), ok and at_bar(name))
                        for root, steps, before, ok in paths(a, seen | {a}, into)]
        return out or [(agent, (), None, True)]

    out = []
    for a, t, _, name in edges:
        if name in stated and t.startswith("p_"):
            found = paths(a, frozenset({a}), into)
            roots = list(dict.fromkeys(p[0] for p in found))
            found.sort(key=lambda p: -len(p[1]))  # stable: link order breaks ties, as before
            covered: set[str] = set()
            reached: set[str] | None = None  # steps on a written run at the bar; None while there is none
            for root in roots:  # per root the longest derivation, then (G3.15o) any that passes a step none covers
                for i, (_, steps, before, ok) in enumerate(p for p in found if p[0] == root):
                    new = [s for s in steps if s not in covered]
                    if i and not new:
                        continue
                    covered |= {root, *steps}
                    if ok and at_bar(name):
                        reached = (reached or set()) | {root, *steps}
                    suffix = f"_from_{root}" if len(roots) > 1 else ""
                    out.append((name + suffix + (f"_via_{new[0]}" if i else ""), via(a, before, name)))
            if not at_bar(name):
                continue
            # G3.21a-c: the longest runs at the bar, where they reach a step no written run at the bar reaches.
            names = {n for n, _ in out}
            for root, steps, before, _ in sorted(paths(a, frozenset({a}), into_bar), key=lambda p: -len(p[1])):
                # G3.21a-d-f-a: a run at the bar must still root at a cause on the skeleton backbone. An intermediate
                # phenotype (a hand node, G3.21a-d-f-a, or a skeleton symptom used as an agent, G3.10e) is a `p_` entity
                # with an incoming stated link; when that link is below the bar it is absent from `into_bar`, so the
                # node would otherwise become a root here and count its symptoms with nothing at the bar tying it to the
                # disease. Skip it: the fully stated runs (over `into`) still cover the symptom when every link holds.
                if root.startswith("p_") and into.get(root):
                    continue
                new = [s for s in (root, *steps) if s not in (reached or set())]
                if reached is not None and not new:
                    continue
                reached = (reached or set()) | {root, *steps}
                bar_name = f"{name}_bar_from_{root}"
                if bar_name in names:
                    bar_name += f"_via_{new[0]}"
                names.add(bar_name)
                out.append((bar_name, via(a, before, name)))
    return out


def render(pairs: list[tuple[Path, Path]]) -> str:
    """`pairs`: (links file, its statements), the skeleton's own first."""
    data = [json.loads(links.read_text(encoding="utf-8")) for links, _ in pairs]
    sources = [statements.read_text(encoding="utf-8") for _, statements in pairs]
    stated = set().union(*map(stated_names, sources))
    papers = {name: n for src in sources for name, n in sound_papers(src).items()}
    ns = data[0]["lean"]["namespace"]
    lines = [*(f"import {'.'.join(statements.with_suffix('').parts)}" for _, statements in pairs), "",
             f"/-! Rendered by `scripts/diseases/skeleton_chains.py` from "
             f"{' and '.join(f'`{links}`' for links, _ in pairs)}. Do not edit by hand.",
             "One derivation per stated link to a symptom and per first stated step (root) that leads to it. -/",
             "", f"namespace {ns}", "open Derivation", ""]
    for name, t in chains([link for d in data for link in d["links"]], stated, papers):
        lines.append(f"def chain_{name} := {t}")
    lines += ["", f"end {ns}", ""]
    return "\n".join(lines)


def main() -> None:
    links, statements, out, *more = map(Path, sys.argv[1:])
    if len(more) % 2:
        raise SystemExit("more links files come in pairs: LINKS STATEMENTS")
    out.write_text(render([(links, statements), *zip(more[::2], more[1::2])]), encoding="utf-8")
    print(f"{out}: {sum(1 for x in out.read_text().splitlines() if x.startswith('def '))} derivations")


if __name__ == "__main__":
    main()
