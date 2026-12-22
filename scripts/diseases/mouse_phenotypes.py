"""G3.21a-d-i-t-d: count unjoined checklist genes whose mouse knockout shows one of the disease's checklist symptoms.

G3.21a-d-i-t-a placed unplaced genes by their mouse ortholog's GO rows (`gene_steps.py mouse`). MGI also annotates
each mouse genotype with Mammalian Phenotype (MP) terms. This reads those annotations for knockouts and asks, per
G3 disease, how many checklist genes not yet joined have a knockout that shows a checklist symptom. Count only: a
row is a gene-to-sign seed (a mouse paper), not a join.

- **Genes.** The disease's checklist genes not covered by `g3.py` ("unjoined"); "unplaced" are the subset with no
  human GO row in `gene_steps.tsv` and no link in the model, as `gene_steps.py mouse` defines it. The mouse gene is
  HGNC's `mgd_id` (the same pinned HGNC set); `one_to_one` as in `gene_steps.py`.
- **Knockouts.** `MGI_GenePheno.rpt` (genotypes of one marker, conditional genotypes left out by MGI) whose every
  allele has the `Null/knockout` attribute in `MGI_PhenotypicAllele.rpt`. MGI publishes no dated copies of these
  reports: they are pinned by sha256 at the day of download (2026-12-22); a new download needs new pins.
- **MP to HPO.** Exact cross-species matches only: uPheno's `upheno-cross-species.sssom.tsv` (logical and lexical) and
  MGI's hand-curated `skos:exactMatch` rows (`mp_hp_mgi_all.sssom.tsv`, Mouse-Human Mapping Initiative).
- **Hit.** A knockout's MP term M shows checklist symptom H when M, or an MP ancestor of M, matches an HPO term at or
  below H (M is a kind of its ancestor, which equals an HPO term, which is a kind of H: every step is subsumption).
  `hit_exact` counts only the direct match of M, with no MP climb.

Symptoms are the checklist as `g3.py` counts it (HPO rows with a frequent or no frequency).

Writes `data/diseases/joins/mouse_phenotype_seeds.tsv` (one row per disease, unjoined gene and checklist symptom)
and `mouse_phenotype_seeds_summary.tsv` (per disease).

Usage:
    uv run python scripts/diseases/mouse_phenotypes.py
"""
from __future__ import annotations

import argparse
import json
import sys
from collections import defaultdict
from collections.abc import Iterable
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import gene_steps as gs  # noqa: E402
import target_steps as ts  # noqa: E402

MGI = "https://www.informatics.jax.org/downloads/reports"
PINS = {
    "genepheno": (f"{MGI}/MGI_GenePheno.rpt", "84659769df59c9e3d8e852b80d1bf4f3dbabf9f332df3bcfc8542d782c4a1f7e"),
    "alleles": (f"{MGI}/MGI_PhenotypicAllele.rpt", "ba61d423a497ac16ee4654d0390b6563abdc64a4fc20ade94ebdfb975afb45e6"),
    "upheno": ("https://raw.githubusercontent.com/obophenotype/upheno-dev/715fb94a42b61c10a4b34ce7aa0ebbece992dcea/"
               "src/mappings/upheno-cross-species.sssom.tsv",
               "0841cfcf50a6ebc255452a12b602e644b177d249aa279b986ec3dc76ca14b0ad"),
    "mgi_map": ("https://raw.githubusercontent.com/mapping-commons/mh_mapping_initiative/"
                "fd29f919bf314b8dfc08f8b5130ccf019ff13f35/mappings/mp_hp_mgi_all.sssom.tsv",
                "6b23131d80d596a8a5d5a5e6c3a3e94a63c83229059bc6b346888d6b9fd7a5de"),
    "mp": ("http://purl.obolibrary.org/obo/mp/releases/2026-12-03/mp.obo",
           "b3cfba542345d7d644bd8881caeae955a95cb954df4edee58642909fd0bb2f8d"),
    # The HPO release the checklists were built from (build_disease_data.HPO_VERSION).
    "hp": ("https://github.com/obophenotype/human-phenotype-ontology/releases/download/v2026-12-09/hp-base.obo",
           "30cd8b254d3bd7a957b13de732de96f15c0b9278470e7bf330b60b456f98b2ea"),
}
SEED_COLUMNS = ["slug", "gene", "ortholog_mgi", "one_to_one", "placement", "hpo_id", "hpo_label", "symptom_joined",
                "exact", "mp_ids", "pmids"]  # fmt: skip
SUMMARY = ["slug", "genes", "unjoined", "unjoined_with_ortholog", "unjoined_with_knockout", "unjoined_hit",
           "unjoined_hit_exact", "unplaced", "unplaced_hit", "symptoms", "symptoms_hit", "symptoms_unjoined",
           "symptoms_unjoined_hit", "pairs", "pairs_unjoined_symptom"]  # fmt: skip


def sssom_rows(path: Path) -> Iterable[dict[str, str]]:
    """Rows of an SSSOM TSV (the `#` metadata block skipped)."""
    with path.open(encoding="utf-8") as f:
        lines = (line for line in f if not line.startswith("#"))
        header = next(lines).rstrip("\n").split("\t")
        for line in lines:
            yield dict(zip(header, line.rstrip("\n").split("\t"), strict=False))


def mp_to_hp(paths: Iterable[Path]) -> dict[str, set[str]]:
    """MP id -> the HPO ids it matches exactly (uPheno `crossSpeciesExactMatch`, curated `skos:exactMatch`), either
    direction."""
    out: dict[str, set[str]] = defaultdict(set)
    for path in paths:
        for r in sssom_rows(path):
            if r.get("predicate_id") not in ("semapv:crossSpeciesExactMatch", "skos:exactMatch"):
                continue
            s, o = r["subject_id"], r["object_id"]
            if s.startswith("HP:") and o.startswith("MP:"):
                s, o = o, s
            if s.startswith("MP:") and o.startswith("HP:"):
                out[s].add(o)
    return out


def knockout_alleles(path: Path) -> set[str]:
    """MGI allele ids whose attributes include `Null/knockout` (MGI_PhenotypicAllele.rpt, column 5)."""
    out = set()
    with path.open(encoding="utf-8") as f:
        for line in f:
            if line.startswith("#"):
                continue
            c = line.rstrip("\n").split("\t")
            if len(c) > 4 and "Null/knockout" in c[4].split("|"):
                out.add(c[0])
    return out


def knockout_phenotypes(path: Path, null: set[str], markers: set[str]) -> dict[str, dict[str, set[str]]]:
    """MGI marker -> MP id -> PMIDs, from MGI_GenePheno.rpt rows of the given markers whose every allele is a knockout."""
    out: dict[str, dict[str, set[str]]] = defaultdict(lambda: defaultdict(set))
    with path.open(encoding="utf-8") as f:
        for line in f:
            c = line.rstrip("\n").split("\t")
            if len(c) < 7 or c[6] not in markers:
                continue
            alleles = [a for a in c[2].split("|") if a]
            if alleles and all(a in null for a in alleles):
                out[c[6]][c[4]].update(p for p in c[5].split("|") if p)
    return out


def closure(terms: dict[str, list[str]]):
    """A memoised function: term -> the term and all its is_a ancestors."""
    memo: dict[str, frozenset[str]] = {}

    def up(t: str) -> frozenset[str]:
        if t not in memo:
            memo[t] = frozenset()  # a cycle guard; OBO is_a has none
            memo[t] = frozenset({t}).union(*(up(p) for p in terms.get(t, [])))
        return memo[t]

    return up


def shown_symptoms(mp: str, checklist: set[str], mp_up, hp_up, mapping: dict[str, set[str]],
                   climb: bool = True) -> set[str]:
    """The checklist HPO ids that MP term `mp` shows: an HPO match of `mp` (or of an MP ancestor, when `climb`) at or
    below the checklist term."""
    hps = set().union(*(mapping.get(m, set()) for m in (mp_up(mp) if climb else {mp})))
    return {h for x in hps for h in hp_up(x) if h in checklist}


def checklist_symptoms(path: Path) -> dict[str, str]:
    """HPO id -> label of a symptoms checklist, kept as `g3.py` keeps it (a frequent or no frequency)."""
    import g3

    by_hpo: dict[str, list[dict[str, str]]] = defaultdict(list)
    for r in g3.read_tsv(path):
        if r["hpo_id"].strip():
            by_hpo[r["hpo_id"].strip()].append(r)
    out = {}
    for hid, rows in by_hpo.items():
        freqs = [r["frequency"].strip() for r in rows if r["frequency"].strip()]
        if not freqs or any(g3.is_frequent_hpo_value(f) for f in freqs):
            out[hid] = rows[0].get("hpo_label", "").strip()
    return out


def obo_is_a(path: Path) -> dict[str, list[str]]:
    import obo

    out = {}
    for t in obo.terms(path):
        out[t["id"]] = t["is_a"]
        for a in t["alt_id"]:
            out.setdefault(a, [t["id"]])
    return out


def main(argv: list[str] | None = None) -> int:
    p = argparse.ArgumentParser(description="Count knockout-phenotype seeds for unjoined checklist genes (MGI MP).")
    p.add_argument("--out-dir", type=Path, default=ts.JOINS, help="Output directory (default: data/diseases/joins).")
    args = p.parse_args(argv)
    import import_cl  # scripts/immunology: sha256-checked, cached fetch
    import import_iei  # the pinned HGNC complete set

    sys.path.insert(0, str(ts.ROOT / "scripts/coverage"))
    import g3

    path = {k: import_cl.fetch(*v) for k, v in PINS.items()}
    checklists = json.loads((ts.DATA / "manifest.json").read_text(encoding="utf-8"))["checklists"]
    report = g3.compute_g3_report()
    diseases = {d.slug: d for d in (*report.large_diseases, *report.small_diseases)}
    human = defaultdict(set)
    for r in ts.read_tsv(ts.JOINS / "gene_steps.tsv"):
        human[r["slug"]].add(r["gene"])

    def item_ids(items: Iterable[str]) -> set[str]:
        return {i.split(" (", 1)[0] for i in items}

    work = {}
    for slug, c in checklists.items():
        if c["genes"]["status"] != "imported" or c["symptoms"]["status"] != "imported" or slug not in diseases:
            continue
        d = diseases[slug]
        gc, sc = d.checklists["genes"], d.checklists["symptoms"]
        genes = {r["gene_symbol"]: r.get("hgnc_id", "") for r in ts.read_tsv(ts.ROOT / c["genes"]["path"])}
        covered, linked = item_ids(gc.covered_items), item_ids(gc.mapped_uncovered_items)
        unjoined = {g: h for g, h in genes.items() if g not in covered}
        unplaced = {g for g in unjoined if g not in human[slug] and g not in linked}
        work[slug] = (len(genes), unjoined, unplaced, checklist_symptoms(ts.ROOT / c["symptoms"]["path"]),
                      item_ids(sc.covered_items))

    orth, named_by = gs.mouse_orthologs({h for w in work.values() for h in w[1].values()},
                                        import_cl.fetch(*import_iei.PINS["hgnc"]))
    ko = knockout_phenotypes(path["genepheno"], knockout_alleles(path["alleles"]),
                             {m for ms in orth.values() for m in ms})
    mapping = mp_to_hp([path["upheno"], path["mgi_map"]])
    mp_up, hp_up = closure(obo_is_a(path["mp"])), closure(obo_is_a(path["hp"]))

    rows, summary = [], []
    for slug, (n_genes, unjoined, unplaced, symptoms, joined_sym) in work.items():
        checklist = set(symptoms)
        with_orth = with_ko = 0
        hit_genes, exact_genes = set(), set()
        for gene, hgnc in sorted(unjoined.items()):
            mgis = orth.get(hgnc, set())
            with_orth += bool(mgis)
            with_ko += any(m in ko for m in mgis)
            pairs: dict[str, tuple[set[str], set[str], bool]] = {}
            for m in mgis:
                for mp, pmids in ko.get(m, {}).items():
                    exact = shown_symptoms(mp, checklist, mp_up, hp_up, mapping, climb=False)
                    for h in shown_symptoms(mp, checklist, mp_up, hp_up, mapping):
                        mps, pms, ex = pairs.setdefault(h, (set(), set(), False))
                        mps.add(mp)
                        pms.update(pmids)
                        pairs[h] = (mps, pms, ex or h in exact)
            if pairs:
                hit_genes.add(gene)
            if any(ex for _, _, ex in pairs.values()):
                exact_genes.add(gene)
            one = len(mgis) == 1 and named_by[next(iter(mgis))] == {hgnc}
            for h, (mps, pms, ex) in sorted(pairs.items()):
                rows.append({"slug": slug, "gene": gene, "ortholog_mgi": "|".join(sorted(mgis)),
                             "one_to_one": "yes" if one else "no",
                             "placement": "unplaced" if gene in unplaced else "placed",
                             "hpo_id": h, "hpo_label": symptoms[h], "symptom_joined": "yes" if h in joined_sym else "no",
                             "exact": "yes" if ex else "no", "mp_ids": "|".join(sorted(mps)),
                             "pmids": "|".join(sorted(pms, key=int))})  # fmt: skip
        d_rows = [r for r in rows if r["slug"] == slug]
        hit_sym = {r["hpo_id"] for r in d_rows}
        summary.append({"slug": slug, "genes": n_genes, "unjoined": len(unjoined), "unjoined_with_ortholog": with_orth,
                        "unjoined_with_knockout": with_ko, "unjoined_hit": len(hit_genes),
                        "unjoined_hit_exact": len(exact_genes), "unplaced": len(unplaced),
                        "unplaced_hit": len(hit_genes & unplaced), "symptoms": len(checklist),
                        "symptoms_hit": len(hit_sym), "symptoms_unjoined": len(checklist - joined_sym),
                        "symptoms_unjoined_hit": len(hit_sym - joined_sym), "pairs": len(d_rows),
                        "pairs_unjoined_symptom": sum(r["symptom_joined"] == "no" for r in d_rows)})  # fmt: skip
    summary = [{k: str(v) for k, v in s.items()} for s in summary]
    args.out_dir.mkdir(parents=True, exist_ok=True)
    ts.write_tsv(args.out_dir / "mouse_phenotype_seeds.tsv", SEED_COLUMNS, rows)
    ts.write_tsv(args.out_dir / "mouse_phenotype_seeds_summary.tsv", SUMMARY, summary)
    print("\t".join(SUMMARY))
    for s in summary:
        print("\t".join(s[c] for c in SUMMARY))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
