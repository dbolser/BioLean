"""G3.20: does the ChEMBL target route pick the step a person picked for each joined treatment?

Every treatment link in `data/evidence/<slug>_join_links.json` names the step a person chose. The automatic route is
ChEMBL's mechanism of action (`<slug>_treatment_mechanisms.tsv`: target and action) joined to the disease steps the
target protein works in (`chembl_target_steps.tsv`, G3.12) and, when the target is a checklist gene, the curated-GO
gene placement (`gene_steps.tsv`, G3.17). This script compares the two, one row per hand link:

- `agree`: the route's first pick is the hand step. The first pick is the step reached by `part` before `regulates`,
  curated before IEA-only, then the narrowest step process (fewest human proteins), as G3.12 proposed.
- `in_set`: the hand step is among the steps the route reaches, but not the first pick.
- `other_step`: the route reaches steps, none of them the hand step.
- `no_go_route`: the drug has a human protein target, and no GO or Reactome line puts it in a step's process.
- `pathogen_target`: every target is in another organism (a parasite or a bacterium).
- `non_protein_target`: the target is human but not a protein (a substrate, DNA, a gene).
- `no_mechanism`: ChEMBL has no mechanism row with a target for the drug.
- `hand_not_a_step`: the hand link is on a symptom, not a step, so there is nothing to compare.

Writes `data/diseases/joins/treatment_step_check.tsv` and prints the counts.

Usage:
    uv run python scripts/diseases/treatment_step_check.py
"""
from __future__ import annotations

import csv
import json
import re
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
JOINS = ROOT / "data/diseases/joins"
EVIDENCE = ROOT / "data/evidence"
OUT = JOINS / "treatment_step_check.tsv"
COLUMNS = ["slug", "chembl_id", "drug", "action", "targets", "organisms", "hand_steps", "hand_effect", "first_pick",
           "route_steps", "gene_steps", "result"]  # fmt: skip
RESULTS = ["agree", "in_set", "other_step", "no_go_route", "pathogen_target", "non_protein_target", "no_mechanism",
           "hand_not_a_step"]  # fmt: skip


def read(path: Path) -> list[dict[str, str]]:
    with path.open(encoding="utf-8") as f:
        return list(csv.DictReader(f, delimiter="\t"))


def squash(name: str) -> str:
    return re.sub(r"[^a-z0-9]", "", name.lower())


def hand_steps(link: dict, steps_by_name: dict[str, str]) -> set[str]:
    """The step indexes a hand link is on: its `dismech_step`, else "(step N)" in its target, else the step whose
    name is the link's Lean step symbol (`s_factorVIIIDeficiency`). Empty when the link is on a symptom."""
    if link.get("dismech_step"):
        return set(re.findall(r"\d+", str(link["dismech_step"])))
    if m := re.search(r"\(steps? ([\d, and]+)\)", link.get("target", "")):
        return set(re.findall(r"\d+", m.group(1)))
    if m := re.search(r"\bs_(\w+)", link.get("lean", {}).get("claim", "")):
        return {steps_by_name[m.group(1).lower()]} if m.group(1).lower() in steps_by_name else set()
    return set()


def first_pick(rows: list[dict[str, str]]) -> str:
    """The route's one best step: `part` before `regulates`, curated before IEA-only, then the narrowest process."""
    if not rows:
        return ""
    best = min(rows, key=lambda r: (r["relation"] != "part", r["evidence"] == "IEA", int(r["step_go_proteins"]),
                                    int(r["step_index"])))  # fmt: skip
    return best["step_index"]


def classify(hand: set[str], pick: str, route: set[str], targets: list[dict[str, str]]) -> str:
    if not hand:
        return "hand_not_a_step"
    if pick in hand:
        return "agree"
    if hand & route:
        return "in_set"
    if route:
        return "other_step"
    if not targets:
        return "no_mechanism"
    human = [t for t in targets if t["tax_id"] == "9606"]
    if not human:
        return "pathogen_target"
    if not any("PROTEIN" in t["target_type"] for t in human):
        return "non_protein_target"
    return "no_go_route"


def ordered(steps: set[str]) -> str:
    return "; ".join(sorted(steps, key=int))


def check(link_files: list[Path]) -> list[dict[str, str]]:
    target_rows = {r["target_chembl_id"]: r for r in read(JOINS / "chembl_targets.tsv")}
    route_rows: dict[tuple[str, str], list[dict[str, str]]] = defaultdict(list)
    for r in read(JOINS / "chembl_target_steps.tsv"):
        route_rows[r["slug"], r["parent_molecule_chembl_id"]].append(r)
    placed: dict[tuple[str, str], set[str]] = defaultdict(set)
    for r in read(JOINS / "gene_steps.tsv"):
        if r["curated"] == "yes":
            placed[r["slug"], r["gene"]].add(r["step_index"])
    out = []
    for path in link_files:
        slug = path.name.removesuffix("_join_links.json")
        steps_by_name = {squash(r["name"]): r["step_index"] for r in read(ROOT / f"data/diseases/checklists/{slug}/steps.tsv")}
        mechanisms: dict[str, list[dict[str, str]]] = defaultdict(list)
        mech_file = JOINS / f"{slug}_treatment_mechanisms.tsv"
        for r in read(mech_file) if mech_file.exists() else []:
            mechanisms[r["parent_molecule_chembl_id"]].append(r)
        for link in json.loads(path.read_text(encoding="utf-8"))["links"]:
            if link.get("checklist") != "treatments":
                continue
            mechs = mechanisms.get(link["item_id"], [])
            targets = [target_rows[m["target_chembl_id"]] for m in mechs if m["target_chembl_id"] in target_rows]
            rows = route_rows.get((slug, link["item_id"]), [])
            route = {r["step_index"] for r in rows}
            hand = hand_steps(link, steps_by_name)
            genes = {g for t in targets for g in t["genes"].split("; ") if g}
            out.append({
                "slug": slug, "chembl_id": link["item_id"], "drug": link["item_label"],
                "action": "; ".join(sorted({m["action_type"] for m in mechs if m["action_type"]})),
                "targets": "; ".join(sorted({t["genes"] or t["pref_name"] for t in targets})),
                "organisms": "; ".join(sorted({t["organism"] for t in targets})),
                "hand_steps": ordered(hand), "hand_effect": link.get("effect", ""), "first_pick": first_pick(rows),
                "route_steps": ordered(route),
                "gene_steps": ordered({s for g in genes for s in placed.get((slug, g), ())}),
                "result": classify(hand, first_pick(rows), route, targets),
            })  # fmt: skip
    return out


def main() -> None:
    rows = check(sorted(EVIDENCE.glob("*_join_links.json")))
    with OUT.open("w", encoding="utf-8", newline="") as f:
        w = csv.DictWriter(f, COLUMNS, delimiter="\t", lineterminator="\n")
        w.writeheader()
        w.writerows(rows)
    counts = Counter(r["result"] for r in rows)
    print(f"{len(rows)} hand-joined treatments in {len({r['slug'] for r in rows})} diseases")
    for k in RESULTS:
        print(f"  {k}\t{counts[k]}")
    print(f"wrote {OUT.relative_to(ROOT)}")


if __name__ == "__main__":
    main()
