"""G3.15t: which unjoined checklist symptoms of four small diseases have a paper an outside annotation cites for them.

G3.15k (alpha-mannosidosis) and G3.15n (achondroplasia) search papers symptom by symptom. Before that search (TODO
rule 4), this asks whether two imports already name papers for the disease-symptom pairs:

  HPO      phenotype.hpoa's `reference` column (the checklist's): a PubMed id for this term in this disease.
  Orphanet product 4 (the G2 import's pinned download, `import_iei.PINS["orpha_pheno"]`): each disorder's HPO
           terms and the disorder's source papers. The papers are cited for the whole set, not for one term,
           so a symptom gets them when Orphanet lists it (frequency not "Excluded") for one of the checklist's
           ORPHA ids.

A symptom counts as unjoined when G3 does not cover it (`g3.evaluate_disease`), among the terms G3 counts
(`symptom_placement.kept_terms`: frequent or more, or no frequency). For each one the table also gives the links
that already target it (the DisMech skeleton's, `<slug>_links.json`, and the placed ones, `<slug>_symptom_links.json`)
and which cited papers those links have not yet read (no row for the link and paper in any marks.tsv under
`data/evidence/<slug>/`).

    uv run python scripts/diseases/symptom_seed_papers.py measure
    uv run python scripts/diseases/symptom_seed_papers.py seed alpha_mannosidosis

`measure` writes `data/diseases/joins/symptom_seed_papers.tsv` (one row per symptom and source) and
`symptom_seed_papers_summary.tsv` (one row a disease). `seed` adds a disease's unread cited papers to the
`seed_pmids` of the links that target each symptom, in both links files, so the G3.15k / G3.15n reruns read them
first (`link_evidence.py` reads seeds before it searches). A rerun of `skeleton_links.py` or `symptom_placement.py
links` rewrites `seed_pmids`; run `seed` again after one.
"""
from __future__ import annotations

import argparse
import csv
import json
import re
import sys
import xml.etree.ElementTree as ET
from collections import defaultdict
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "coverage"))
sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "immunology"))
import g3  # noqa: E402
import skeleton_links as sl  # noqa: E402
import symptom_placement as sp  # noqa: E402
from build_disease_data import DEFAULT_CACHE_DIR, REPO_ROOT  # noqa: E402

SLUGS = ("alpha_mannosidosis", "achondroplasia", "gaucher_disease", "fabry_disease", "sickle_cell_disease")  # G3.12m: + sickle cell
EVIDENCE = REPO_ROOT / "data" / "evidence"
OUT = REPO_ROOT / "data" / "diseases" / "joins" / "symptom_seed_papers.tsv"
SUMMARY = OUT.with_name("symptom_seed_papers_summary.tsv")
HPO, ORPHA = "HPO phenotype.hpoa", "Orphanet product 4"
COLUMNS = ["slug", "hpo_id", "label", "source", "pmids", "cited_for", "links", "unread_pmids"]
SUMMARY_COLUMNS = ["slug", "symptoms", "unjoined", "with_hpo_paper", "with_orphanet_paper", "with_either",
                   "distinct_papers", "linked", "linked_with_unread_paper", "unlinked_with_paper"]


def orphanet_papers(path: Path, orpha_ids: set[str], alt: dict[str, str]) -> dict[str, dict[str, set[str]]]:
    """Product 4: HPO id to {PubMed id: the ORPHA ids citing it} for the disorders in `orpha_ids` (as "ORPHA:n")."""
    out: dict[str, dict[str, set[str]]] = defaultdict(lambda: defaultdict(set))
    for s in ET.parse(path).getroot().iter("HPODisorderSetStatus"):
        d = s.find("Disorder")
        orpha = f"ORPHA:{d.findtext('OrphaCode')}"
        if orpha not in orpha_ids:
            continue
        pmids = [m[1] for x in (s.findtext("Source") or "").split("_")
                 if (m := re.fullmatch(r"\s*(\d+)\s*\[PMID[\])]\s*", x))]
        for a in d.iter("HPODisorderAssociation"):
            if a.findtext("HPOFrequency/Name", "").startswith("Excluded"):
                continue
            term = a.findtext("HPO/HPOId")
            for p in pmids:
                out[alt.get(term, term)][p].add(orpha)
    return out


def read_pairs(slug: str) -> set[tuple[str, str]]:
    """(link id, PubMed id) of every quote any search of the disease kept, in any marks.tsv under its folder."""
    return {(r["link"], r["pmid"]) for path in sorted((EVIDENCE / slug).glob("*/marks.tsv"))
            for r in g3.read_tsv(path)}


def hand_symptom_links(written: list[dict], symptoms: dict[str, str]) -> list[tuple[str, str]]:
    """(symptom curie, link id) of the hand links (G3.15m, n) that end at a skeleton symptom. DisMech lacks these
    links, so the symptom is found by the Lean target of the claim (`... .pos (.phenotype p_x)`)."""
    out = []
    for x in written:
        m = re.search(r"\(\.phenotype (\w+)\)$", x["lean"]["claim"]) if x.get("hand") else None
        if m and m[1] in symptoms:
            out.append((symptoms[m[1]], x["id"]))
    return out


def symptom_links(slug: str, cache_dir: Path) -> dict[str, list[tuple[Path, str]]]:
    """HPO id to the (links file, link id) of the links whose target is that symptom."""
    out: dict[str, list[tuple[Path, str]]] = defaultdict(list)
    skeleton = sl.EVIDENCE_DIR / f"{slug}_links.json"
    if skeleton.exists():
        written = json.loads(skeleton.read_text(encoding="utf-8"))["links"]
        ids = {x["id"] for x in written}
        skel = sl.load(slug, cache_dir)
        for link in skel.links:
            if link.target.node_kind == "symptom" and link.ident in ids:
                out[sp.base(link.target.curie)].append((skeleton, link.ident))
        for curie, ident in hand_symptom_links(written, {n.ident: n.curie for n in skel.symptoms}):
            out[sp.base(curie)].append((skeleton, ident))
    placed = sl.EVIDENCE_DIR / f"{slug}_symptom_links.json"
    if placed.exists():
        for x in json.loads(placed.read_text(encoding="utf-8"))["links"]:
            out[x["item_id"]].append((placed, x["id"]))
    return out


def unjoined(slug: str) -> tuple[int, dict[str, tuple[str, list[str]]]]:
    """How many symptoms G3 counts, and the ones it does not cover: HPO id to (label, HPO's cited PubMed ids)."""
    diseases = REPO_ROOT / "data" / "diseases"
    manifest = json.loads((diseases / "manifest.json").read_text(encoding="utf-8"))
    models = json.loads((diseases / "lean_models.json").read_text(encoding="utf-8"))["models"]
    row = next(r for r in g3.read_tsv(REPO_ROOT / manifest["lists"]["small"]["path"]) if r["slug"] == slug)
    cov = g3.evaluate_disease(slug, row["name"], row["mondo_id"], "small", manifest["checklists"].get(slug),
                              models.get(slug)).checklists["symptoms"]
    covered = {c.split(" ", 1)[0] for c in cov.covered_items}
    kept = sp.kept_terms(slug)
    if len(kept) != cov.total:
        raise SystemExit(f"{slug}: {len(kept)} kept terms but G3 counts {cov.total} symptoms")
    return len(kept), {h: v for h, v in kept.items() if h not in covered}


def disease_rows(slug: str, terms: dict[str, tuple[str, list[str]]], orpha: dict[str, dict[str, set[str]]],
                 links: dict[str, list[tuple[Path, str]]], read: set[tuple[str, str]]) -> list[dict[str, str]]:
    """One row per unjoined symptom and source that cites a paper for it."""
    rows = []
    for hid, (label, hpo_pmids) in sorted(terms.items()):
        ids = [i for _, i in links.get(hid, [])]
        for source, pmids, cited in ((HPO, hpo_pmids, ""),
                                     (ORPHA, sorted(orpha.get(hid, {}), key=int),
                                      "; ".join(sorted({o for s in orpha.get(hid, {}).values() for o in s})))):
            if not pmids:
                continue
            unread = [p for p in pmids if any((i, p) not in read for i in ids)]
            rows.append({"slug": slug, "hpo_id": hid, "label": label, "source": source, "pmids": "; ".join(pmids),
                         "cited_for": cited or f"{slug} (term and disease)", "links": str(len(ids)),
                         "unread_pmids": "; ".join(unread)})
    return rows


def summary(slug: str, total: int, terms: dict, rows: list[dict[str, str]], links: dict) -> dict[str, str]:
    by = defaultdict(set)
    for r in rows:
        by[r["source"]].add(r["hpo_id"])
    either = by[HPO] | by[ORPHA]
    linked = {h for h in terms if links.get(h)}
    return {k: str(v) for k, v in {
        "slug": slug, "symptoms": total, "unjoined": len(terms), "with_hpo_paper": len(by[HPO]),
        "with_orphanet_paper": len(by[ORPHA]), "with_either": len(either),
        "distinct_papers": len({p for r in rows for p in r["pmids"].split("; ")}),
        "linked": len(linked), "linked_with_unread_paper": len({r["hpo_id"] for r in rows if r["unread_pmids"]}),
        "unlinked_with_paper": len(either - linked)}.items()}


def write_tsv(path: Path, columns: list[str], rows: list[dict[str, str]]) -> None:
    with path.open("w", encoding="utf-8", newline="") as f:
        w = csv.DictWriter(f, columns, delimiter="\t", lineterminator="\n")
        w.writeheader()
        w.writerows(rows)


def orphanet_source(slugs: tuple[str, ...]) -> dict[str, dict[str, set[str]]]:
    import build_lists as bl
    import import_iei as ii
    def fetch(key: str) -> Path:
        bl.URL[key] = ii.PINS[key][0]
        path = bl.fetch(key)
        if bl.sha256(path) != ii.PINS[key][1]:
            raise SystemExit(f"{path}: sha256 differs from import_iei.PINS[{key!r}]")
        return path
    _, alt, _, _ = bl.ontology(fetch("hp"))
    ids = {r["database_id"] for s in slugs for r in g3.read_tsv(sp.CHECKLISTS / s / "symptoms.tsv")
           if r["database_id"].startswith("ORPHA:")}
    return orphanet_papers(fetch("orpha_pheno"), ids, alt)


def cmd_measure(a: argparse.Namespace) -> None:
    orpha = orphanet_source(SLUGS)
    rows, sums = [], []
    for slug in SLUGS:
        total, terms = unjoined(slug)
        mine_ids = {r["database_id"] for r in g3.read_tsv(sp.CHECKLISTS / slug / "symptoms.tsv")}
        mine = {h: {p: o & mine_ids for p, o in ps.items() if o & mine_ids} for h, ps in orpha.items()}
        links = symptom_links(slug, a.cache_dir)
        r = disease_rows(slug, terms, mine, links, read_pairs(slug))
        rows += r
        sums.append(summary(slug, total, terms, r, links))
    write_tsv(OUT, COLUMNS, rows)
    write_tsv(SUMMARY, SUMMARY_COLUMNS, sums)
    print("\t".join(SUMMARY_COLUMNS))
    for s in sums:
        print("\t".join(s[c] for c in SUMMARY_COLUMNS))
    print(f"{OUT.relative_to(REPO_ROOT)}: {len(rows)} rows; {SUMMARY.relative_to(REPO_ROOT)}")


def add_seeds(data: dict, seeds: dict[str, list[str]]) -> int:
    """Append each link's new seed papers (link id to PubMed ids) to its `seed_pmids`; return how many were added."""
    added = 0
    for x in data["links"]:
        old = [str(p) for p in x.get("seed_pmids", [])]
        new = [p for p in seeds.get(x["id"], []) if p not in old]
        if new:
            x["seed_pmids"] = old + new
            added += len(new)
    return added


def cmd_seed(a: argparse.Namespace) -> None:
    links = symptom_links(a.slug, a.cache_dir)
    read = read_pairs(a.slug)
    per_file: dict[Path, dict[str, list[str]]] = defaultdict(lambda: defaultdict(list))
    for r in g3.read_tsv(OUT):
        if r["slug"] != a.slug or not r["unread_pmids"]:
            continue
        for path, ident in links.get(r["hpo_id"], []):
            per_file[path][ident] += [p for p in r["unread_pmids"].split("; ") if (ident, p) not in read]
    for path, seeds in per_file.items():
        text = path.read_text(encoding="utf-8")
        data = json.loads(text)
        n = add_seeds(data, seeds)
        indent = len(text.splitlines()[1]) - len(text.splitlines()[1].lstrip(" "))  # keep the file's own layout
        path.write_text(json.dumps(data, indent=indent, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"{path.relative_to(REPO_ROOT)}: {n} seed papers added to {len(seeds)} links")


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--cache-dir", type=Path, default=DEFAULT_CACHE_DIR)
    sub = parser.add_subparsers(dest="cmd", required=True)
    sub.add_parser("measure", help="count and write the seed table for the four diseases").set_defaults(fn=cmd_measure)
    s = sub.add_parser("seed", help="add one disease's unread cited papers to its links' seed_pmids")
    s.add_argument("slug", choices=SLUGS)
    s.set_defaults(fn=cmd_seed)
    a = parser.parse_args()
    a.fn(a)


if __name__ == "__main__":
    main()
