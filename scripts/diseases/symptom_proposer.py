"""G3.23: propose a step for each checklist symptom no import places, from HPO, and score the proposals against hand.

`symptom_placement.py` places a missing checklist term under a skeleton step when HPO's is_a or anatomy says so; the
rest a person placed by hand (`HAND`, `HAND_BRANCH`). This script asks whether the ontology could have made those
hand choices. For each term no import places it ranks the disease's steps by how alike, in HPO, the term is to the
symptoms each step leads to:

  score(term, step) = max over symptoms s the step reaches, directly or through k downstream steps,
                      of IC(most informative common HPO ancestor of term and s) * DECAY ** k

IC is Resnik's information content over HPO's own structure: -log(share of HPO terms at or under the ancestor), so
"Behavioral abnormality" counts for more than "Phenotypic abnormality". A step that leads to "Memory loss" therefore
ranks first for "Confusion". Anatomy is not used: of the 38 terms the hand placed in Rett and Alzheimer's, HPO
defines 25 on the whole nervous system, which every step of both skeletons sits in (G3.23 measured it).

G3.23-a: the symptoms a step leads to include, beyond the skeleton's links, every placement the disease has already
accepted (the imports' is_a and anatomy steps, and the hand's `HAND` and `HAND_BRANCH` agents, a symptom or `HAND_NODE`
agent standing for the steps that reach it). Scoring a term leaves out its own placement and every term placed by the
same hand decision (a whole branch for a `HAND_BRANCH` term), so agreement with the hand is measured leave-one-out.
`--skeleton-only` gives G3.23's ranking.

`propose` writes `data/diseases/joins/symptom_proposals.tsv` (the top 3 steps a term, for an agent to accept or reject,
with the hand placement beside it where there is one) and prints, per disease, how often the top step (and any of the
top 3) is one a person chose.

    uv run python scripts/diseases/symptom_proposer.py rett_syndrome alzheimers gaucher_disease
"""
from __future__ import annotations

import argparse
import csv
import math
import sys
from collections import Counter, defaultdict
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import skeleton_links as sl  # noqa: E402
import symptom_placement as sp  # noqa: E402
from build_disease_data import DEFAULT_CACHE_DIR, REPO_ROOT  # noqa: E402
from dismech_skeleton import Skeleton  # noqa: E402

OUT = REPO_ROOT / "data" / "diseases" / "joins" / "symptom_proposals.tsv"
DECAY = 0.5  # a symptom one step further downstream counts half
TOP = 3
COLUMNS = ["slug", "hpo_id", "label", "rank", "step", "score", "via", "hand_steps", "agrees", "baseline"]


class Resnik:
    """Information content of HPO terms from HPO's own structure (no annotation counts)."""

    def __init__(self, hp: sp.Obo) -> None:
        self.hp = hp
        under: Counter[str] = Counter()
        for term in hp.label:
            under.update(hp.ancestors(term) | {term})
        self.ic = {t: -math.log(n / len(hp.label)) for t, n in under.items()}

    def common(self, a: str, b: str) -> tuple[float, str]:
        """(IC, id) of the most informative common ancestor of `a` and `b` (each counts as its own ancestor)."""
        shared = (self.hp.ancestors(a) | {a}) & (self.hp.ancestors(b) | {b})
        return max(((self.ic.get(t, 0.0), t) for t in shared), default=(0.0, ""))


def reach(sk: Skeleton, extra: dict[str, list[str]] | None = None) -> dict[str, dict[str, tuple[int, list[str]]]]:
    """Step name -> HPO id of each skeleton symptom it leads to -> (steps between, path of step names), nearest kept.
    `extra` adds symptoms a step leads to directly beyond the skeleton's links (the accepted placements, G3.23-a)."""
    down: dict[str, list[str]] = defaultdict(list)
    symptoms: dict[str, list[str]] = defaultdict(list)
    for step, hids in (extra or {}).items():
        symptoms[step] += hids
    for link in sk.links:
        if link.source.node_kind != "step":
            continue
        if link.target.node_kind == "step":
            down[link.source.name].append(link.target.name)
        elif link.target.node_kind == "symptom":
            symptoms[link.source.name].append(sp.base(link.target.curie))
    out = {}
    for step in sk.steps:
        seen, frontier, found = {step.name: [step.name]}, [step.name], {}
        while frontier:  # breadth first, so the first path to a symptom is a shortest one
            nxt = []
            for name in frontier:
                for s in symptoms[name]:
                    found.setdefault(s, (len(seen[name]) - 1, seen[name]))
                for d in down[name]:
                    if d not in seen:
                        seen[d] = seen[name] + [d]
                        nxt.append(d)
            frontier = nxt
        out[step.name] = found
    return out


def rank(term: str, reached: dict[str, dict[str, tuple[int, list[str]]]], res: Resnik) -> list[tuple[str, float, str]]:
    """Every step as (name, score, why), best first; ties keep the skeleton's step order."""
    out = []
    for step, symptoms in reached.items():
        best, why = 0.0, ""
        for s, (k, path) in symptoms.items():
            ic, anc = res.common(term, s)
            if ic * DECAY ** k > best:
                best = ic * DECAY ** k
                why = (f"{s} {res.hp.label.get(s, '')} shares {anc} {res.hp.label.get(anc, '')}"
                       + (f", via {' > '.join(path[1:])}" if k else ""))
        out.append((step, best, why))
    return sorted(out, key=lambda x: -x[1])


def busiest(reached: dict[str, dict[str, tuple[int, list[str]]]]) -> list[str]:
    """The baseline: steps by how many skeleton symptoms they link to directly, most first (ties in skeleton order)."""
    return sorted(reached, key=lambda step: -sum(k == 0 for k, _ in reached[step].values()))


def hand_steps(sk: Skeleton, slug: str, hid: str, hp: sp.Obo) -> list[str]:
    """The steps a person chose for `hid` (its `HAND` entry, else its `HAND_BRANCH`, as `placed_links` uses them), an
    agent that is a symptom or a `HAND_NODE` standing for the steps it resolves to (`to_steps`)."""
    return list(dict.fromkeys(step for agent, _ in sp.hand_placed(slug, hid, hp)
                              for step in to_steps(sk, slug, agent, hp)))


def decisions(slug: str, hid: str, hp: sp.Obo) -> set[str]:
    """The hand decisions that place `hid`: its own `HAND` entry (keyed by the term), else each `HAND_BRANCH` root it is
    at or under (one decision for the whole branch, so leaving it out leaves out every term it placed)."""
    if hid in sp.HAND.get(slug, {}):
        return {hid}
    return {root for root, _, _ in sp.HAND_BRANCH.get(slug, []) if root == hid or root in hp.ancestors(hid)}


def to_steps(sk: Skeleton, slug: str, agent: str, hp: sp.Obo, seen: frozenset[str] = frozenset()) -> list[str]:
    """The skeleton steps a hand agent stands for: a step itself; a skeleton symptom, the steps that link to it; a
    `HAND_NODE` (named by its label: its first given name, else HPO's), the steps its own `HAND` entry resolves to."""
    if agent in {s.name for s in sk.steps}:
        return [agent]
    linked = [l.source.name for l in sk.links if l.source.node_kind == "step" and l.target.name == agent]
    if linked:
        return list(dict.fromkeys(linked))
    for hid, given in sp.HAND_NODE.get(slug, {}).items():
        if (given[0] if given else hp.label.get(hid, "")).lower() == agent.lower() and hid not in seen:
            return list(dict.fromkeys(step for a, _ in sp.HAND.get(slug, {}).get(hid, [])
                                      for step in to_steps(sk, slug, a, hp, seen | {hid})))
    return []


def accepted(sk: Skeleton, slug: str, rows: list[dict], hp: sp.Obo) -> list[tuple[str, str, set[str]]]:
    """(HPO id, step, the decisions behind it) for every placement already accepted for the disease: the imports' steps
    (is_a, anatomy), each a decision of its own, and the hand's (`HAND`, else `HAND_BRANCH` when no import places the
    term, as `symptom_placement.placed_links` applies them)."""
    out = []
    for r in rows:
        hid = r["hpo_id"]
        imported = [n for n in (r["isa_steps"] + "; " + r["anatomy_steps"]).split("; ") if n]
        out += [(hid, step, {"import " + hid}) for step in dict.fromkeys(imported)]
        if imported and hid not in sp.HAND.get(slug, {}):
            continue
        for agent, _ in sp.hand_placed(slug, hid, hp):
            out += [(hid, step, decisions(slug, hid, hp)) for step in to_steps(sk, slug, agent, hp)]
    return out


def proposals(sk: Skeleton, slug: str, hp: sp.Obo, uberon: sp.Obo, res: Resnik, learn: bool = True) -> list[dict]:
    """The top steps for each missing term that neither import places (`symptom_placement.placements`). With `learn`
    (G3.23-a) every other accepted placement counts as a symptom its step leads to directly, leaving out the term
    itself and every term placed by the same hand decision; the baseline then counts them too."""
    placed = sp.placements(sk, slug, hp, uberon)
    known = accepted(sk, slug, placed, hp) if learn else []
    rows = []
    for r in placed:
        if r["isa_steps"] or r["anatomy_steps"]:
            continue
        mine = decisions(slug, r["hpo_id"], hp)
        extra: dict[str, list[str]] = defaultdict(list)
        for hid, step, why in known:
            if hid != r["hpo_id"] and not why & mine:
                extra[step].append(hid)
        reached = reach(sk, extra)
        baseline = busiest(reached)[:TOP]
        hand = hand_steps(sk, slug, r["hpo_id"], hp)
        for i, (step, score, why) in enumerate(rank(r["hpo_id"], reached, res)[:TOP], 1):
            rows.append({"slug": slug, "hpo_id": r["hpo_id"], "label": r["label"], "rank": i, "step": step,
                         "score": f"{score:.2f}", "via": why, "hand_steps": "; ".join(hand),
                         "agrees": ("yes" if step in hand else "no") if hand else "",
                         "baseline": baseline[i - 1]})
    return rows


def agreement(rows: list[dict], own: set[str] = frozenset()) -> dict[str, int]:
    """Of the terms a person placed: how many, how many with a step among the hand's choices (the rest hang on a node or
    a symptom the proposer cannot name), and how many have the hand's step first, or in the top 3. `own` restricts to
    those ids (the terms with their own `HAND` entry, so a branch placement counts once a term, not ten times)."""
    by: dict[str, list[dict]] = defaultdict(list)
    for r in rows:
        if r["hand_steps"] and (not own or r["hpo_id"] in own):
            by[r["hpo_id"]].append(r)
    return {
        "placed": len(by),
        "top1": sum(rs[0]["agrees"] == "yes" for rs in by.values()),
        "top3": sum(any(r["agrees"] == "yes" for r in rs) for rs in by.values()),
        "base1": sum(rs[0]["baseline"] in rs[0]["hand_steps"].split("; ") for rs in by.values()),
        "base3": sum(bool({r["baseline"] for r in rs} & set(rs[0]["hand_steps"].split("; "))) for rs in by.values()),
    }


def cmd_propose(a: argparse.Namespace) -> None:
    hp, uberon = sp.ontologies(a.cache_dir)
    res = Resnik(hp)
    rows = []
    print("disease\tterms no import places\tplaced by hand\ttop step is a hand step\thand step in top 3"
          "\tbaseline top 1, top 3\town HAND entries only: placed, top 1, top 3 (baseline top 1, top 3)")
    for slug in a.slugs:
        mine = proposals(sl.load(slug, a.cache_dir), slug, hp, uberon, res, learn=not a.skeleton_only)
        rows += mine
        terms = {r["hpo_id"] for r in mine}
        every, own = agreement(mine), agreement(mine, set(sp.HAND.get(slug, {})))
        print(f"{slug}\t{len(terms)}\t{every['placed']}\t{every['top1']}\t{every['top3']}"
              f"\t{every['base1']}, {every['base3']}\t{own['placed']}, {own['top1']}, {own['top3']}"
              f" ({own['base1']}, {own['base3']})")
    with a.out.open("w", encoding="utf-8", newline="") as f:
        w = csv.DictWriter(f, COLUMNS, delimiter="\t", lineterminator="\n")
        w.writeheader()
        w.writerows(rows)
    print(f"{a.out.relative_to(REPO_ROOT) if a.out.is_relative_to(REPO_ROOT) else a.out}: {len(rows)} proposals")


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("slugs", nargs="+")
    parser.add_argument("--cache-dir", type=Path, default=DEFAULT_CACHE_DIR)
    parser.add_argument("--out", type=Path, default=OUT)
    parser.add_argument("--skeleton-only", action="store_true",
                        help="G3.23's ranking: the skeleton's own symptom links only, no accepted placements")
    a = parser.parse_args()
    cmd_propose(a)


if __name__ == "__main__":
    main()
