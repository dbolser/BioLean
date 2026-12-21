"""G3.12: join each drug's ChEMBL target to the disease steps it acts in, through GO or Reactome.

A treatment row of a disease's checklist needs the drug joined to a step of the model. ChEMBL's mechanism of action
(`chembl_mechanisms.py`) gives the drug's target protein; this script finds the steps that protein works in:

- GO: a human GO annotation (HUMAN-uniprot.gaf, not NOT) of the target to a process that is the step's GO process
  or below it (is_a or part_of, `part`), or that regulates it (one `regulates` step in GO's own closure,
  `regulates`).
- Reactome: the target takes part in a Reactome reaction or lowest-level pathway that GO's `reactome2go` maps to
  such a process.

A step's GO processes are the `biological_processes` column of `data/diseases/checklists/<slug>/steps.tsv` (DisMech).
A broad process (more than MAX_SHARE of annotated human proteins at or below it) is left out: it would join any drug.
Every disease with a step checklist in `data/diseases/manifest.json` is joined: the 10 large diseases, and since
G3.12b the small diseases with an approved drug.

A row joined here is a candidate, not a covered row: the G3 measure (`scripts/coverage/g3.py`) counts a treatment
only when the model states the link with sound quotes. The join names the step a quote must be found for.

Writes `data/diseases/joins/chembl_target_steps.tsv` (one row per drug, target gene and step) and
`data/diseases/joins/chembl_target_steps_summary.tsv` (one row per disease).

Usage:
    uv run python scripts/diseases/target_steps.py
"""
from __future__ import annotations

import csv
import gzip
import json
import sys
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "scripts/immunology"))
sys.path.insert(0, str(ROOT / "scripts/ontology"))
import build_lists as bl  # noqa: E402
import obo  # noqa: E402

DATA = ROOT / "data/diseases"
JOINS = DATA / "joins"
bl.URL |= {
    "reactome2go": f"https://release.geneontology.org/{bl.GO_RELEASE}/ontology/external2go/reactome2go",
    "reactome_reactions": f"https://download.reactome.org/{bl.REACTOME_RELEASE}/UniProt2ReactomeReactions.txt",
    "reactome_pathways": f"https://download.reactome.org/{bl.REACTOME_RELEASE}/UniProt2Reactome.txt",
}
COLUMNS = ["slug", "parent_molecule_chembl_id", "molecule_name", "action_type", "target_chembl_id", "gene",
           "accession", "step_index", "step_name", "step_go", "step_go_proteins", "route", "relation", "via", "evidence", "pmids"]  # fmt: skip
SUMMARY = ["slug", "treatments", "with_target", "with_human_target", "joined", "joined_part", "joined_curated",
           "joined_curated_part", "joined_go", "joined_reactome", "steps", "steps_with_go", "steps_with_specific_go",
           "steps_reached"]  # fmt: skip
MAX_VIA, MAX_PMIDS = 5, 10
# A step's GO process joins a target only if at most this share of annotated human proteins are annotated to it or
# below it: "metabolic process" (12,180 proteins) or "immune response" (1,535) would join almost any drug to the step.
MAX_SHARE = 0.01


def go_graph() -> tuple[dict[str, set[str]], dict[str, set[str]], dict[str, str]]:
    """GO (go-basic): parents by is_a or part_of, regulated terms, and obsolete or alt ids to the current id."""
    up: dict[str, set[str]] = {}
    reg: dict[str, set[str]] = {}
    alias: dict[str, str] = {}
    for t in obo.terms(bl.fetch("go")):
        if t["obsolete"]:
            if t["replaced_by"]:
                alias[t["id"]] = t["replaced_by"][0]
            continue
        up[t["id"]] = set(t["is_a"]) | set(t["part_of"])
        reg[t["id"]] = set(t["regulates"])
        alias |= {a: t["id"] for a in t["alt_id"]}
    return up, reg, alias


def closure(term: str, up: dict[str, set[str]], memo: dict[str, frozenset[str]]) -> frozenset[str]:
    """The term and every term above it by is_a or part_of."""
    if term not in memo:
        memo[term] = frozenset({term}).union(*(closure(p, up, memo) for p in up.get(term, ())))
    return memo[term]


def reached(term: str, up, reg, memo) -> dict[str, str]:
    """Every process the term is part of (`part`), or regulates by one regulates step (`regulates`)."""
    part = closure(term, up, memo)
    out = dict.fromkeys(part, "part")
    for t in part:
        for r in reg.get(t, ()):
            for s in closure(r, up, memo):
                out.setdefault(s, "regulates")
    return out


def gaf_by_accession(accessions: set[str], alias: dict[str, str], up: dict[str, set[str]],
                     memo: dict[str, frozenset[str]]) -> tuple[dict[str, list[tuple[str, str, str]]], dict[str, int]]:
    """Human process annotations of the given proteins, accession -> [(GO id, evidence code, PMID or '')]; and for
    every GO process, how many human proteins are annotated to it or below it (its breadth)."""
    out: dict[str, list[tuple[str, str, str]]] = defaultdict(list)
    terms_of: dict[str, set[str]] = defaultdict(set)
    with gzip.open(bl.fetch("gaf"), "rt", encoding="utf-8") as f:
        for line in f:
            if line.startswith("!"):
                continue
            c = line.rstrip("\n").split("\t")
            if c[8] != "P" or "NOT" in c[3].split("|"):
                continue
            go = alias.get(c[4], c[4])
            terms_of[c[1]].add(go)
            if c[1] in accessions:
                pmid = next((r.removeprefix("PMID:") for r in c[5].split("|") if r.startswith("PMID:")), "")
                out[c[1]].append((go, c[6], pmid))
    breadth: dict[str, int] = defaultdict(int)
    for gos in terms_of.values():
        for t in set().union(*(closure(g, up, memo) for g in gos if g in up)):
            breadth[t] += 1
    breadth["_proteins"] = len(terms_of)
    return out, breadth


def reactome_by_accession(accessions: set[str], alias: dict[str, str]) -> dict[str, list[tuple[str, str, str]]]:
    """Human Reactome events of the given proteins mapped to GO processes: accession -> [(GO id, evidence, event)]."""
    to_go: dict[str, set[str]] = defaultdict(set)
    for line in bl.fetch("reactome2go").open(encoding="utf-8"):
        if line.startswith("Reactome:"):
            event, _, go = line.rstrip("\n").partition(" > ")
            to_go[event.removeprefix("Reactome:")].add(alias.get(go.rsplit("; ", 1)[-1], go.rsplit("; ", 1)[-1]))
    out: dict[str, list[tuple[str, str, str]]] = defaultdict(list)
    for key in ("reactome_reactions", "reactome_pathways"):
        for line in bl.fetch(key).open(encoding="utf-8"):
            c = line.rstrip("\n").split("\t")
            if len(c) < 6 or c[0] not in accessions or c[5] != "Homo sapiens":
                continue
            out[c[0]] += [(go, c[4], c[1]) for go in sorted(to_go.get(c[1], ()))]
    return out


def read_tsv(path: Path) -> list[dict[str, str]]:
    with path.open(encoding="utf-8") as f:
        return list(csv.DictReader(f, delimiter="\t"))


def gene_steps_of(slug: str) -> list[dict[str, str]]:
    """The steps a checklist gene may be placed on: the disease's checklist steps (DisMech), then its hand steps.

    A hand step (`data/diseases/joins/hand_steps.tsv`, G3.26-b) is a process the papers name that DisMech's steps
    lack, taken from an import by its GO term (colorectal cancer: mismatch repair, GO:0006298, which Reactome's
    R-HSA-5358508 maps to). Its index is not a number ("H1"). It is off the checklist: it counts as no step, and a
    gene placed on it is joined only when a sound link carries the hand step on to a checklist step or symptom."""
    return read_tsv(DATA / "checklists" / slug / "steps.tsv") + [
        r for r in read_tsv(JOINS / "hand_steps.tsv") if r["slug"] == slug]


def step_order(index: str) -> tuple[int, str]:
    """Sort key for a step index: checklist steps by number, then hand steps ("H1")."""
    return (int(index), "") if index.isdigit() else (10**6, index)


def step_terms(row: dict[str, str]) -> list[str]:
    return [p.split("|", 1)[0].strip() for p in row["biological_processes"].split(";") if p.strip().startswith("GO:")]


def write_tsv(path: Path, columns: list[str], rows: list[dict[str, str]]) -> None:
    with path.open("w", encoding="utf-8", newline="") as f:
        w = csv.DictWriter(f, fieldnames=columns, delimiter="\t", lineterminator="\n")
        w.writeheader()
        w.writerows(rows)


def main() -> int:
    checklists = json.loads((DATA / "manifest.json").read_text(encoding="utf-8"))["checklists"]
    slugs = [slug for slug, c in checklists.items() if c["steps"]["status"] == "imported"]
    targets = {r["target_chembl_id"]: r for r in read_tsv(JOINS / "chembl_targets.tsv")}
    human = {t: r for t, r in targets.items() if r["tax_id"] == "9606" and r["accessions"]}
    accessions = {a for r in human.values() for a in r["accessions"].split("; ")}
    up, reg, alias = go_graph()
    memo: dict[str, frozenset[str]] = {}
    gaf, breadth = gaf_by_accession(accessions, alias, up, memo)
    sources = {"GO": gaf, "Reactome": reactome_by_accession(accessions, alias)}
    max_breadth = MAX_SHARE * breadth["_proteins"]

    def specific(go: str) -> bool:
        return breadth.get(go, 0) <= max_breadth
    # accession -> {step GO term: [(route, relation, via, evidence, pmid)]}, for every annotated term
    reach_memo: dict[str, dict[str, str]] = {}

    def reach(term: str) -> dict[str, str]:
        if term not in reach_memo:
            reach_memo[term] = reached(term, up, reg, memo) if term in up else {}
        return reach_memo[term]

    rows: list[dict[str, str]] = []
    summary: list[dict[str, str]] = []
    for slug in slugs:
        steps = read_tsv(DATA / "checklists" / slug / "steps.tsv")
        treatments = read_tsv(DATA / "checklists" / slug / "treatments.tsv")
        mech_path = JOINS / f"{slug}_treatment_mechanisms.tsv"
        # Only drugs still on the checklist: a mechanism file may hold drugs a checklist rule has since dropped.
        on_list = {t["parent_molecule_chembl_id"] for t in treatments}
        mechs = [m for m in (read_tsv(mech_path) if mech_path.exists() else []) if m["parent_molecule_chembl_id"] in on_list]
        all_go = {s["step_index"]: step_terms(s) for s in steps}
        step_go = {i: [g for g in gos if specific(g)] for i, gos in all_go.items()}
        hits: dict[tuple, dict] = {}
        for m in mechs:
            t = human.get(m["target_chembl_id"])
            if not t:
                continue
            genes = t["genes"].split("; ") if t["genes"] else []
            for acc in t["accessions"].split("; "):
                # ChEMBL gives a component's gene symbols together; name the one that is the accession's when known
                gene = genes[0] if len(genes) == 1 else t["pref_name"]
                for route, by_acc in sources.items():
                    for term, evidence, ref in by_acc.get(acc, ()):
                        r = reach(term)
                        for idx, gos in step_go.items():
                            for go in gos:
                                if go not in r:
                                    continue
                                key = (m["parent_molecule_chembl_id"], m["action_type"], m["target_chembl_id"], acc,
                                       idx, go, route, r[go])  # fmt: skip
                                h = hits.setdefault(key, {"m": m, "gene": gene, "via": set(), "ev": set(), "pm": set()})
                                h["via"].add(term if route == "GO" else f"{ref}>{term}")
                                h["ev"].add(evidence)
                                if route == "GO" and ref:
                                    h["pm"].add(ref)
        names = {s["step_index"]: s["name"] for s in steps}
        # Keep the strongest relation per (drug, target, accession, step, GO, route): part before regulates.
        best: dict[tuple, tuple] = {}
        for key in sorted(hits, key=lambda k: k[7]):
            best.setdefault(key[:7], key)
        for key in sorted(best.values(), key=lambda k: (k[0], k[2], k[3], int(k[4]) if k[4].isdigit() else 0, k[5], k[6])):
            h = hits[key]
            m = h["m"]
            rows.append({"slug": slug, "parent_molecule_chembl_id": key[0], "molecule_name": m["molecule_name"],
                         "action_type": key[1], "target_chembl_id": key[2], "gene": h["gene"], "accession": key[3],
                         "step_index": key[4], "step_name": names[key[4]], "step_go": key[5], "step_go_proteins": str(breadth.get(key[5], 0)), "route": key[6],
                         "relation": key[7], "via": "; ".join(sorted(h["via"])[:MAX_VIA]),
                         "evidence": "; ".join(sorted(h["ev"])),
                         "pmids": "; ".join(sorted(h["pm"], key=int)[:MAX_PMIDS])})  # fmt: skip

        def drugs(pred) -> int:
            return len({k[0] for k in best.values() if pred(k, hits[k])})

        def curated(h) -> bool:
            return bool(h["ev"] - {"IEA"})

        with_target = {m["parent_molecule_chembl_id"] for m in mechs if m["target_chembl_id"]}
        with_human = {m["parent_molecule_chembl_id"] for m in mechs if m["target_chembl_id"] in human}
        summary.append({"slug": slug, "treatments": str(len(treatments)), "with_target": str(len(with_target)),
                        "with_human_target": str(len(with_human)), "joined": str(drugs(lambda k, h: True)),
                        "joined_part": str(drugs(lambda k, h: k[7] == "part")),
                        "joined_curated": str(drugs(lambda k, h: curated(h))),
                        "joined_curated_part": str(drugs(lambda k, h: curated(h) and k[7] == "part")),
                        "joined_go": str(drugs(lambda k, h: k[6] == "GO")),
                        "joined_reactome": str(drugs(lambda k, h: k[6] == "Reactome")),
                        "steps": str(len(steps)), "steps_with_go": str(sum(1 for g in all_go.values() if g)),
                        "steps_with_specific_go": str(sum(1 for g in step_go.values() if g)),
                        "steps_reached": str(len({k[4] for k in best.values()}))})  # fmt: skip
    write_tsv(JOINS / "chembl_target_steps.tsv", COLUMNS, rows)
    write_tsv(JOINS / "chembl_target_steps_summary.tsv", SUMMARY, summary)
    for s in summary:
        print("\t".join(s[c] for c in SUMMARY))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
