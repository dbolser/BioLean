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
- **MP to HPO.** Use exact cross-species matches from uPheno and MGI. Also use MP and HPO terms that uPheno maps
  to the same species-neutral class, after review and exclusions. Both modes give each row a `mapping_source`
  of `exact`, `shared_upheno`, or `exact|shared_upheno` when both supply support.
- **Hit.** An MP term M or an MP ancestor of M must map to an HPO term at or below the checklist symptom.
  `exact` and the summary's `*_hit_exact` count only support from the exact cross-species files with no MP climb.

Symptoms are the checklist as `g3.py` counts it (HPO rows with a frequent or no frequency).

Writes `data/diseases/joins/mouse_phenotype_seeds.tsv` (one row per disease, unjoined gene and checklist symptom)
and `mouse_phenotype_seeds_summary.tsv` (per disease).

`signs` (G3.21a-d-i-t-d-c) runs the same match the other way: per disease, the checklist symptoms not yet joined that
a mouse model of an already joined gene shows, each with MGI's reference PMIDs as seed papers for a gene-to-sign
sentence search. Seeds, not joins.

- **Signs.** "Unplaced" as `g3.py` reads the model: neither covered nor mapped (no link in the model reaches the
  term); "placed" are mapped but not covered (a link exists, its quotes do not yet pass). Covered terms are left out.
- **Genes.** The disease's checklist genes `g3.py` covers (joined), mouse ortholog as above.
- **Models.** Every single-marker genotype of `MGI_GenePheno.rpt`, any allele type (knockouts, knock-ins, point
  mutations, humanized sequences). That report leaves out conditional genotypes, so `MGI_PhenoGenoMP.rpt` (every
  genotype) adds them (G3.21a-d-i-t-d-c-d): a genotype counts for a gene when it carries a mutant allele of the gene
  and every other mutant allele has MGI's `Recombinase` attribute (a Cre or Flp driver). That is all the filter
  checks: not where or when the driver acts (a germline deleter gives a whole-body deletion), and not what else the
  driver does (a knock-in driver also disrupts one copy of the driver gene). A genotype with any other mutant allele
  outside the gene that lacks the attribute (a second gene's knockout, a transgene that is no recombinase) stays
  out: its phenotype is not the gene's alone. An allele that spans several genes (one symbol, several markers)
  counts as unknown, so its genotypes stay out too. Each row
  names the alleles and their MGI attributes, so a reader sees which way the model perturbs the gene (an `Fgfr3`
  knockout is no achondroplasia model, its `Ach` knock-in is), and `conditional` marks the rows from a conditional
  genotype.
- **Papers.** The PMIDs MGI cites for the genotype's MP term; a row from an IMPC screen alone has none.
- **Readability (G3.21a-d-i-t-d-c-e).** `link_evidence.py` reads PMC full text (plus the abstract), while MGI
  often cites older paywalled papers whose abstracts do not mention the sign. Each row adds Europe PMC metadata
  (cached locally in `$XDG_CACHE_HOME/biolean/diseases/mouse_sign_epmc.json` so reruns and tests stay offline):
  `pmcids` (the row's PMIDs that have a PMC id), `open_access` (`yes` when at least one PMID on the row is open
  access in Europe PMC), and `abstract_names_sign` (`yes` when at least one PMID's abstract names the sign by its
  HPO label or a non-widening exact synonym, whole words). A row is readable when it has a PMC id (`link_evidence.py`
  fetches full text for any PMCID, author manuscripts included, open access or not) or `abstract_names_sign` is
  `yes`; otherwise a hand task should go straight to the seed's open citers (`CITES:`).

Writes `mouse_sign_seeds.tsv` (one row per disease, symptom, joined gene and genotype) and
`mouse_sign_seeds_summary.tsv`.

Usage:
    uv run python scripts/diseases/mouse_phenotypes.py          # genes: unjoined genes, knockouts
    uv run python scripts/diseases/mouse_phenotypes.py signs    # signs: unjoined signs, joined genes, any allele
"""
from __future__ import annotations

import argparse
import html
import json
import os
import re
import sys
import time
import urllib.error
import urllib.parse
import urllib.request
from collections import defaultdict
from collections.abc import Callable, Iterable, Mapping
from dataclasses import dataclass, field
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import gene_steps as gs  # noqa: E402
import target_steps as ts  # noqa: E402

MGI = "https://www.informatics.jax.org/downloads/reports"
EPMC_SEARCH = "https://www.ebi.ac.uk/europepmc/webservices/rest/search"
EPMC_BATCH = 25
_HTML_TAG = re.compile(r"<[^>]+>")
UPHENO_MAPPINGS = ("https://raw.githubusercontent.com/obophenotype/upheno-dev/"
                   "715fb94a42b61c10a4b34ce7aa0ebbece992dcea/src/mappings")
PINS = {
    "genepheno": (f"{MGI}/MGI_GenePheno.rpt", "84659769df59c9e3d8e852b80d1bf4f3dbabf9f332df3bcfc8542d782c4a1f7e"),
    "alleles": (f"{MGI}/MGI_PhenotypicAllele.rpt", "ba61d423a497ac16ee4654d0390b6563abdc64a4fc20ade94ebdfb975afb45e6"),
    "phenogeno": (f"{MGI}/MGI_PhenoGenoMP.rpt", "168a4a58ae4fb10970fc4207df5d9c2698e84832a6759db4fcf876db0f864364"),
    "upheno": (f"{UPHENO_MAPPINGS}/upheno-cross-species.sssom.tsv",
               "0841cfcf50a6ebc255452a12b602e644b177d249aa279b986ec3dc76ca14b0ad"),
    "upheno_shared": (f"{UPHENO_MAPPINGS}/upheno-species-independent.sssom.tsv",
                      "f7f9727eb8b1d424688d9926920aa6e75f0b47a8c8223b151fc11fede04c6144"),
    "mgi_map": ("https://raw.githubusercontent.com/mapping-commons/mh_mapping_initiative/"
                "fd29f919bf314b8dfc08f8b5130ccf019ff13f35/mappings/mp_hp_mgi_all.sssom.tsv",
                "6b23131d80d596a8a5d5a5e6c3a3e94a63c83229059bc6b346888d6b9fd7a5de"),
    "mp": ("http://purl.obolibrary.org/obo/mp/releases/2026-12-03/mp.obo",
           "b3cfba542345d7d644bd8881caeae955a95cb954df4edee58642909fd0bb2f8d"),
    # The HPO release the checklists were built from (build_disease_data.HPO_VERSION).
    "hp": ("https://github.com/obophenotype/human-phenotype-ontology/releases/download/v2026-12-09/hp-base.obo",
           "30cd8b254d3bd7a957b13de732de96f15c0b9278470e7bf330b60b456f98b2ea"),
}
# Pairs rejected on review of the 314 additions at this pin. The reasons refer to the pinned MP and HPO definitions.
UPHENO_SHARED_DENY = frozenset({
    ("MP:0000001", "HP:0000118"),  # MP root includes normal phenotypes.
    ("MP:0000547", "HP:0008873"),  # Short limbs alone do not establish disproportionate stature.
    ("MP:0001186", "HP:0001000"),  # Pigmentation in any tissue does not establish skin involvement.
    ("MP:0001242", "HP:0007543"),  # Obsolete HPO term.
    ("MP:0004993", "HP:0002797"),  # Decreased bone resorption is opposite to osteolysis.
    ("MP:0005370", "HP:0001392"),  # A biliary phenotype need not affect the liver.
    ("MP:0005371", "HP:0040064"),  # A tail phenotype need not affect the limbs.
    ("MP:0005375", "HP:0009124"),  # Adipose physiology need not affect morphology.
    ("MP:0005386", "HP:0000708"),  # Neurological abnormalities need not affect voluntary behavior.
    ("MP:0005476", "HP:0032209"),  # Total T3 does not establish free T3.
    ("MP:0005477", "HP:0008247"),  # Elevated T4 does not establish a euthyroid state.
    ("MP:0005479", "HP:0032210"),  # Decreased total T3 does not establish decreased free T3.
    ("MP:0005480", "HP:0011788"),  # Increased total T3 does not establish increased free T3.
    ("MP:0005564", "HP:0001900"),  # Total hemoglobin content does not establish concentration.
    ("MP:0009171", "HP:0004510"),  # Islet enlargement does not establish hyperplasia.
    ("MP:0010923", "HP:0006514"),  # Alveolar calcification need not be nodular.
    ("MP:0011410", "HP:0000028"),  # Ectopic testis need not be in the inguinal canal.
    ("MP:0030168", "HP:0000219"),  # Reduced lip soft tissue does not establish reduced vermilion height.
    ("MP:0030608", "HP:0009804"),  # Fewer teeth need not be congenital.
    ("MP:0030865", "HP:0005262"),  # A joint cavity abnormality need not affect the synovial membrane.
})
SEED_COLUMNS = ["slug", "gene", "ortholog_mgi", "one_to_one", "placement", "hpo_id", "hpo_label", "symptom_joined",
                "exact", "mp_ids", "pmids", "mapping_source"]  # fmt: skip
SUMMARY = ["slug", "genes", "unjoined", "unjoined_with_ortholog", "unjoined_with_knockout", "unjoined_hit",
           "unjoined_hit_exact", "unplaced", "unplaced_hit", "symptoms", "symptoms_hit", "symptoms_unjoined",
           "symptoms_unjoined_hit", "pairs", "pairs_unjoined_symptom"]  # fmt: skip
SIGN_COLUMNS = ["slug", "hpo_id", "hpo_label", "placement", "gene", "ortholog_mgi", "one_to_one", "exact", "mp_ids",
                "genotype", "composition", "alleles", "allele_attributes", "conditional", "pmids", "mapping_source",
                "pmcids", "open_access", "abstract_names_sign"]  # fmt: skip
Genotype = tuple[str, str, frozenset[str]]  # MGI genotype id, allelic composition, allele ids
SymptomMatch = Callable[[str, set[str], bool], set[str]]
SIGN_SUMMARY = ["slug", "joined_genes", "joined_with_ortholog", "joined_with_model", "symptoms", "symptoms_placed",
                "symptoms_unplaced", "unplaced_hit", "unplaced_hit_exact", "unplaced_hit_conditional_only",
                "unplaced_hit_readable", "placed_hit", "placed_hit_exact", "placed_hit_conditional_only",
                "placed_hit_readable", "rows", "pmids_unplaced", "pmids_unplaced_pmc",
                "pmids_unplaced_open_access"]  # fmt: skip


@dataclass(frozen=True)
class PaperMeta:
    pmcid: str = ""
    open_access: bool = False
    abstract: str = ""


def default_epmc_cache() -> Path:
    return (Path(os.environ.get("XDG_CACHE_HOME", Path.home() / ".cache"))
            / "biolean" / "diseases" / "mouse_sign_epmc.json")


def plain_text(text: str) -> str:
    """Remove HTML/XML markup, decode entities, and collapse whitespace."""
    return " ".join(html.unescape(_HTML_TAG.sub(" ", text or "")).split())


def _http_get(url: str, tries: int = 4) -> str:
    req = urllib.request.Request(url, headers={"User-Agent": "biolean-mouse-phenotypes/0.1"})
    for attempt in range(tries):
        try:
            with urllib.request.urlopen(req, timeout=60) as r:
                return r.read().decode("utf-8")
        except urllib.error.HTTPError as e:
            if e.code not in (429, 502, 503, 504) or attempt == tries - 1:
                raise
            time.sleep(min(30.0, 2.0**attempt))
        except (urllib.error.URLError, TimeoutError):
            if attempt == tries - 1:
                raise
            time.sleep(min(30.0, 2.0**attempt))
    raise AssertionError("unreachable")


def fetch_epmc_papers(pmids: Iterable[str], cache_path: Path | None = None, *,
                      fetch: Callable[[str], str] | None = None, refresh: bool = False,
                      batch_size: int = EPMC_BATCH) -> dict[str, PaperMeta]:
    """Fetch PMC id, open-access flag, and abstract text for `pmids` from Europe PMC, reading and updating a JSON
    cache at `cache_path` when given so reruns and tests stay offline."""
    wanted = sorted({str(p).strip() for p in pmids if str(p).strip()},
                    key=lambda p: (int(p), p) if p.isdigit() else (10**18, p))
    if not wanted:
        return {}
    cached: dict[str, dict[str, object]] = {}
    if cache_path is not None and cache_path.exists():
        cached = json.loads(cache_path.read_text(encoding="utf-8"))
    missing = wanted if refresh else [p for p in wanted if p not in cached]
    if missing:
        get = fetch or _http_get
        for i in range(0, len(missing), batch_size):
            batch = missing[i:i + batch_size]
            batch_set = set(batch)
            query = "(" + " OR ".join(f"EXT_ID:{p}" for p in batch) + ") AND SRC:MED"
            url = EPMC_SEARCH + "?" + urllib.parse.urlencode({
                "query": query, "resultType": "core", "pageSize": max(100, batch_size * 2), "format": "json",
            })
            data = json.loads(get(url))
            seen: set[str] = set()
            for hit in data.get("resultList", {}).get("result", []):
                pmid = str(hit.get("pmid") or "").strip()
                if pmid in batch_set:
                    cached[pmid] = {
                        "pmcid": str(hit.get("pmcid") or "").strip(),
                        "open_access": hit.get("isOpenAccess") == "Y",
                        "abstract": plain_text(str(hit.get("abstractText") or "")),
                    }
                    seen.add(pmid)
            for pmid in batch:
                if pmid not in seen:
                    cached[pmid] = {"pmcid": "", "open_access": False, "abstract": ""}
        if cache_path is not None:
            cache_path.parent.mkdir(parents=True, exist_ok=True)
            tmp = cache_path.with_suffix(cache_path.suffix + ".tmp")
            tmp.write_text(json.dumps(cached, indent=2, sort_keys=True, ensure_ascii=False) + "\n", encoding="utf-8")
            tmp.replace(cache_path)
    return {
        p: PaperMeta(pmcid=str(cached[p].get("pmcid") or ""), open_access=bool(cached[p].get("open_access")),
                     abstract=str(cached[p].get("abstract") or ""))
        for p in wanted if p in cached
    }


def abstract_names_sign(abstract: str, names: Iterable[str]) -> bool:
    """Whether `abstract` mentions any of `names` (HPO label or non-widening exact synonym) as whole words."""
    if not abstract:
        return False
    low = abstract.lower()
    for name in names:
        n = name.strip().lower()
        if not n:
            continue
        left = r"\b" if n[0].isalnum() else r"(?:^|\W)"
        right = r"\b" if n[-1].isalnum() else r"(?:\W|$)"
        if re.search(left + re.escape(n) + right, low):
            return True
    return False


def apply_readability(rows: list[dict], summary: list[dict], papers: Mapping[str, PaperMeta],
                      sign_names: Mapping[str, Iterable[str]] | None = None) -> None:
    """Populate `pmcids`, `open_access`, `abstract_names_sign` on `rows` and per-disease readability counts on
    `summary` from `papers`."""
    by_slug: dict[str, list[dict]] = defaultdict(list)
    for r in rows:
        row_pmids = [p for p in r["pmids"].split("|") if p]
        names = list(sign_names[r["hpo_id"]]) if sign_names and r["hpo_id"] in sign_names else [r["hpo_label"]]
        metas = [papers[p] for p in row_pmids if p in papers]
        pmcids = list(dict.fromkeys(m.pmcid for m in metas if m.pmcid))
        r["pmcids"] = "|".join(pmcids)
        r["open_access"] = "yes" if any(m.open_access for m in metas) else "no"
        r["abstract_names_sign"] = "yes" if any(abstract_names_sign(m.abstract, names) for m in metas) else "no"
        by_slug[r["slug"]].append(r)

    for s in summary:
        d_rows = by_slug.get(s["slug"], [])

        def readable_hits(kind: str) -> int:
            return len({r["hpo_id"] for r in d_rows
                        if r["placement"] == kind
                        and (r["pmcids"] or r["abstract_names_sign"] == "yes")})

        u_pmids = {p for r in d_rows if r["placement"] == "unplaced" for p in r["pmids"].split("|") if p}
        s["unplaced_hit_readable"] = readable_hits("unplaced")
        s["placed_hit_readable"] = readable_hits("placed")
        s["pmids_unplaced_pmc"] = sum(bool(papers[p].pmcid) for p in u_pmids if p in papers)
        s["pmids_unplaced_open_access"] = sum(papers[p].open_access for p in u_pmids if p in papers)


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


def mp_to_hp_shared(path: Path, exact: dict[str, set[str]]) -> dict[str, set[str]]:
    """Additional MP -> HP pairs whose terms map to the same species-neutral uPheno class."""
    mp_classes: dict[str, set[str]] = defaultdict(set)
    hp_classes: dict[str, set[str]] = defaultdict(set)
    for row in sssom_rows(path):
        if row["predicate_id"] != "semapv:crossSpeciesExactMatch":
            continue
        term, neutral = row["subject_id"], row["object_id"]
        if term.startswith("UPHENO:"):
            term, neutral = neutral, term
        if not neutral.startswith("UPHENO:"):
            continue
        if term.startswith("MP:"):
            mp_classes[neutral].add(term)
        elif term.startswith("HP:"):
            hp_classes[neutral].add(term)

    out: dict[str, set[str]] = defaultdict(set)
    for neutral in mp_classes.keys() & hp_classes.keys():
        for mp in mp_classes[neutral]:
            for hp in hp_classes[neutral] - exact.get(mp, set()):
                if (mp, hp) not in UPHENO_SHARED_DENY:
                    out[mp].add(hp)
    return out


def allele_info(path: Path) -> dict[str, tuple[str, list[str]]]:
    """MGI allele id -> (symbol, attributes) from MGI_PhenotypicAllele.rpt (columns 1, 2 and 5)."""
    out = {}
    with path.open(encoding="utf-8") as f:
        for line in f:
            if line.startswith("#"):
                continue
            c = line.rstrip("\n").split("\t")
            if len(c) > 4:
                out[c[0]] = (c[1], [a for a in c[4].split("|") if a])
    return out


def allele_symbols(path: Path) -> dict[str, tuple[str, str]]:
    """MGI allele symbol -> (allele id, MGI marker id) from MGI_PhenotypicAllele.rpt (columns 2, 1 and 7); a
    transgene's marker is its own. A symbol on more than one row is an allele spanning several genes (one id and
    marker per gene): it is left out, so a lookup treats it as unknown."""
    out: dict[str, tuple[str, str]] = {}
    repeated = set()
    with path.open(encoding="utf-8") as f:
        for line in f:
            c = line.rstrip("\n").split("\t")
            if not line.startswith("#") and len(c) > 6:
                if c[1] in out:
                    repeated.add(c[1])
                out[c[1]] = (c[0], c[6])
    return {s: v for s, v in out.items() if s not in repeated}


def knockout_alleles(path: Path) -> set[str]:
    """MGI allele ids whose attributes include `Null/knockout` (MGI_PhenotypicAllele.rpt, column 5)."""
    return {a for a, (_, attrs) in allele_info(path).items() if "Null/knockout" in attrs}


def genotype_phenotypes(path: Path, markers: set[str], keep: set[str] | None = None) -> dict[
        str, dict[str, dict[Genotype, set[str]]]]:
    """MGI marker -> MP id -> genotype -> PMIDs, from MGI_GenePheno.rpt rows of the given markers (one
    marker a row: the two multi-marker rows miss the lookup); with `keep`, only genotypes whose every allele is in
    it."""
    out: dict[str, dict[str, dict[Genotype, set[str]]]] = defaultdict(lambda: defaultdict(dict))
    with path.open(encoding="utf-8") as f:
        for line in f:
            c = line.rstrip("\n").split("\t")
            if len(c) < 8 or c[6] not in markers:
                continue
            alleles = [a for a in c[2].split("|") if a]
            if not alleles or (keep is not None and not all(a in keep for a in alleles)):
                continue
            genotype = (c[7], c[0], frozenset(alleles))
            out[c[6]][c[4]].setdefault(genotype, set()).update(p for p in c[5].split("|") if p)
    return out


def conditional_phenotypes(path: Path, markers: set[str], symbols: dict[str, tuple[str, str]],
                           recombinases: set[str]) -> dict[str, dict[str, dict[Genotype, set[str]]]]:
    """MGI marker -> MP id -> genotype -> PMIDs, from the conditional genotypes of MGI_PhenoGenoMP.rpt (columns:
    composition, allele symbols, background, MP id, PMIDs, markers, genotype id) for the given markers: the genotype
    carries a mutant allele of the marker and at least one other mutant allele, every one of them in `recombinases`
    (allele ids). Wild-type alleles (`<+>`) are not mutant; an allele MGI_PhenotypicAllele.rpt does not list is no
    known recombinase, so its genotype is left out."""
    out: dict[str, dict[str, dict[Genotype, set[str]]]] = defaultdict(lambda: defaultdict(dict))
    with path.open(encoding="utf-8") as f:
        for line in f:
            c = line.rstrip("\n").split("\t")
            if len(c) < 7 or not markers.intersection(c[5].split("|")):
                continue
            mutant = [symbols.get(a, ("", "")) for a in c[1].split("|") if a and not a.endswith("<+>")]
            for m in markers.intersection(c[5].split("|")):
                others = [a for a, marker in mutant if marker != m]
                if others and len(others) < len(mutant) and all(a in recombinases for a in others):
                    genotype = (c[6], c[0], frozenset(a for a, _ in mutant))
                    out[m][c[3]].setdefault(genotype, set()).update(p for p in c[4].split("|") if p)
    return out


def knockout_phenotypes(path: Path, null: set[str], markers: set[str]) -> dict[str, dict[str, set[str]]]:
    """MGI marker -> MP id -> PMIDs, from MGI_GenePheno.rpt rows of the given markers whose every allele is a knockout."""
    return {m: {mp: set().union(*by.values()) for mp, by in v.items()}
            for m, v in genotype_phenotypes(path, markers, null).items()}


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


def one_to_one(mgis: set[str], hgnc: str, named_by: dict[str, set[str]]) -> bool:
    """The human gene has one mouse ortholog, and that mouse gene stands for no other human gene."""
    return len(mgis) == 1 and named_by[next(iter(mgis))] == {hgnc}


@dataclass
class Hit:
    mp_ids: set[str] = field(default_factory=set)
    pmids: set[str] = field(default_factory=set)
    sources: set[str] = field(default_factory=set)
    exact: bool = False


def hits(entries: Iterable[tuple[str, object, set[str]]], checklist: set[str], match: SymptomMatch,
         match_shared: SymptomMatch | None = None) -> dict[tuple[str, object], Hit]:
    """Collect support over (MP id, key, PMIDs) entries; `key` keeps apart
    what a row must not merge (the MGI marker and genotype in `signs`)."""
    out: dict[tuple[str, object], Hit] = defaultdict(Hit)
    for mp, key, pmids in entries:
        exact = match(mp, checklist, False)
        matches = {"exact": match(mp, checklist, True)}
        if match_shared is not None:
            matches["shared_upheno"] = match_shared(mp, checklist, True)
        for source, symptoms in matches.items():
            for h in symptoms:
                hit = out[h, key]
                hit.mp_ids.add(mp)
                hit.pmids.update(pmids)
                hit.sources.add(source)
                hit.exact |= h in exact
    return out


def gene_seeds(work, orth, named_by, ko, match: SymptomMatch,
               match_shared: SymptomMatch | None = None) -> tuple[list[dict], list[dict]]:
    """Rows and per-disease summary of the `genes` mode: unjoined genes whose knockout shows a checklist symptom."""
    rows, summary = [], []
    for slug, w in work.items():
        unjoined, unplaced, symptoms, joined_sym = w["unjoined"], w["unplaced"], w["symptoms"], w["joined_sym"]
        checklist = set(symptoms)
        with_orth = with_ko = 0
        hit_genes, exact_genes = set(), set()
        d_rows = []
        for gene, hgnc in sorted(unjoined.items()):
            mgis = orth.get(hgnc, set())
            with_orth += bool(mgis)
            with_ko += any(m in ko for m in mgis)
            entries = ((mp, None, pmids) for m in mgis for mp, pmids in ko.get(m, {}).items())
            pairs = {h: v for (h, _), v in hits(entries, checklist, match, match_shared).items()}
            if pairs:
                hit_genes.add(gene)
            if any(hit.exact for hit in pairs.values()):
                exact_genes.add(gene)
            for h, hit in sorted(pairs.items()):
                d_rows.append({"slug": slug, "gene": gene, "ortholog_mgi": "|".join(sorted(mgis)),
                               "one_to_one": "yes" if one_to_one(mgis, hgnc, named_by) else "no",
                               "placement": "unplaced" if gene in unplaced else "placed",
                               "hpo_id": h, "hpo_label": symptoms[h],
                               "symptom_joined": "yes" if h in joined_sym else "no",
                               "exact": "yes" if hit.exact else "no", "mp_ids": "|".join(sorted(hit.mp_ids)),
                               "mapping_source": "|".join(sorted(hit.sources)),
                               "pmids": "|".join(sorted(hit.pmids, key=int))})  # fmt: skip
        rows += d_rows
        hit_sym = {r["hpo_id"] for r in d_rows}
        summary.append({"slug": slug, "genes": w["n_genes"], "unjoined": len(unjoined),
                        "unjoined_with_ortholog": with_orth, "unjoined_with_knockout": with_ko,
                        "unjoined_hit": len(hit_genes), "unjoined_hit_exact": len(exact_genes),
                        "unplaced": len(unplaced), "unplaced_hit": len(hit_genes & unplaced),
                        "symptoms": len(checklist), "symptoms_hit": len(hit_sym),
                        "symptoms_unjoined": len(checklist - joined_sym),
                        "symptoms_unjoined_hit": len(hit_sym - joined_sym), "pairs": len(d_rows),
                        "pairs_unjoined_symptom": sum(r["symptom_joined"] == "no" for r in d_rows)})  # fmt: skip
    return rows, summary


def sign_seeds(work, orth, named_by, models, alleles, match: SymptomMatch,
               conditional: frozenset[str] | set[str] = frozenset(), *,
               match_shared: SymptomMatch | None = None,
               papers: Mapping[str, PaperMeta] | None = None,
               sign_names: Mapping[str, Iterable[str]] | None = None) -> tuple[list[dict], list[dict]]:
    """Rows and per-disease summary of the `signs` mode: checklist symptoms not yet joined that a mouse model (any
    allele) of a joined gene shows; one row per symptom, gene and MGI genotype, so papers stay with their
    model. `conditional` holds the MGI ids of the conditional genotypes."""
    rows, summary = [], []
    for slug, w in work.items():
        symptoms, joined_sym, placed_sym = w["symptoms"], w["joined_sym"], w["placed_sym"]
        open_signs = {h for h in symptoms if h not in joined_sym}
        d_rows = []
        with_orth = with_model = 0
        for gene, hgnc in sorted(w["joined"].items()):
            mgis = orth.get(hgnc, set())
            with_orth += bool(mgis)
            with_model += any(m in models for m in mgis)
            entries = ((mp, (m, g), pmids) for m in mgis for mp, by in models.get(m, {}).items()
                       for g, pmids in by.items())
            for (h, (m, (gid, composition, als))), support in hits(entries, open_signs, match, match_shared).items():
                names = sorted(alleles.get(a, (a, []))[0] for a in als)
                attrs = sorted({x for a in als for x in alleles.get(a, ("", []))[1]})
                d_rows.append({"slug": slug, "hpo_id": h, "hpo_label": symptoms[h],
                               "placement": "placed" if h in placed_sym else "unplaced", "gene": gene,
                               "ortholog_mgi": m,
                               "one_to_one": "yes" if one_to_one(mgis, hgnc, named_by) else "no",
                               "exact": "yes" if support.exact else "no", "mp_ids": "|".join(sorted(support.mp_ids)),
                               "mapping_source": "|".join(sorted(support.sources)),
                               "genotype": gid, "composition": composition,
                               "alleles": "|".join(names), "allele_attributes": "|".join(attrs),
                               "conditional": "yes" if gid in conditional else "no",
                               "pmids": "|".join(sorted(support.pmids, key=int))})  # fmt: skip
        d_rows.sort(key=lambda r: (r["placement"] != "unplaced", r["hpo_id"], r["gene"], r["genotype"]))
        rows += d_rows

        def hit(kind: str, exact: bool = False) -> int:
            return len({r["hpo_id"] for r in d_rows if r["placement"] == kind and (not exact or r["exact"] == "yes")})

        def conditional_only(kind: str) -> int:
            """Signs of the kind that only a conditional genotype shows."""
            of = {c: {r["hpo_id"] for r in d_rows if r["placement"] == kind and r["conditional"] == c}
                  for c in ("yes", "no")}
            return len(of["yes"] - of["no"])

        summary.append({"slug": slug, "joined_genes": len(w["joined"]), "joined_with_ortholog": with_orth,
                        "joined_with_model": with_model, "symptoms": len(symptoms),
                        "symptoms_placed": len(placed_sym & open_signs),
                        "symptoms_unplaced": len(open_signs - placed_sym), "unplaced_hit": hit("unplaced"),
                        "unplaced_hit_exact": hit("unplaced", True),
                        "unplaced_hit_conditional_only": conditional_only("unplaced"), "placed_hit": hit("placed"),
                        "placed_hit_exact": hit("placed", True),
                        "placed_hit_conditional_only": conditional_only("placed"), "rows": len(d_rows),
                        "pmids_unplaced": len({p for r in d_rows if r["placement"] == "unplaced"
                                               for p in r["pmids"].split("|") if p})})  # fmt: skip
    apply_readability(rows, summary, papers or {}, sign_names)
    return rows, summary


def main(argv: list[str] | None = None) -> int:
    p = argparse.ArgumentParser(description="MGI mouse-phenotype seeds for unjoined genes or signs.")
    p.add_argument("mode", nargs="?", choices=("genes", "signs"), default="genes",
                   help="genes: unjoined genes' knockouts (default); signs: unjoined signs off joined genes' models.")
    p.add_argument("--out-dir", type=Path, default=ts.JOINS, help="Output directory (default: data/diseases/joins).")
    p.add_argument("--epmc-cache", type=Path, default=None,
                   help="JSON cache of Europe PMC paper metadata for `signs` mode.")
    p.add_argument("--refresh-epmc", action="store_true",
                   help="Re-query Europe PMC for the `signs` seed PMIDs instead of using cached entries.")
    args = p.parse_args(argv)
    import import_cl  # scripts/immunology: sha256-checked, cached fetch
    import import_iei  # the pinned HGNC complete set

    sys.path.insert(0, str(ts.ROOT / "scripts/coverage"))
    import g3

    path = {k: import_cl.fetch(*v) for k, v in PINS.items() if k != "phenogeno" or args.mode == "signs"}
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
        work[slug] = {"n_genes": len(genes), "unjoined": unjoined,
                      "joined": {g: h for g, h in genes.items() if g in covered},
                      "unplaced": {g for g in unjoined if g not in human[slug] and g not in linked},
                      "symptoms": checklist_symptoms(ts.ROOT / c["symptoms"]["path"]),
                      "joined_sym": item_ids(sc.covered_items), "placed_sym": item_ids(sc.mapped_uncovered_items)}

    want = "joined" if args.mode == "signs" else "unjoined"
    orth, named_by = gs.mouse_orthologs({h for w in work.values() for h in w[want].values()},
                                        import_cl.fetch(*import_iei.PINS["hgnc"]))
    markers = {m for ms in orth.values() for m in ms}
    mapping = mp_to_hp([path["upheno"], path["mgi_map"]])
    shared = mp_to_hp_shared(path["upheno_shared"], mapping)
    mp_up, hp_up = closure(obo_is_a(path["mp"])), closure(obo_is_a(path["hp"]))

    def match(mp: str, checklist: set[str], climb: bool) -> set[str]:
        return shown_symptoms(mp, checklist, mp_up, hp_up, mapping, climb=climb)

    def match_shared(mp: str, checklist: set[str], climb: bool) -> set[str]:
        return shown_symptoms(mp, checklist, mp_up, hp_up, shared, climb=climb)

    if args.mode == "signs":
        alleles = allele_info(path["alleles"])
        models = genotype_phenotypes(path["genepheno"], markers)
        recombinases = {a for a, (_, attrs) in alleles.items() if "Recombinase" in attrs}
        conditional = set()  # genotype ids; MGI_GenePheno.rpt has no conditional genotype, so none is in `models`
        for m, by_mp in conditional_phenotypes(path["phenogeno"], markers, allele_symbols(path["alleles"]),
                                               recombinases).items():
            for mp, by in by_mp.items():
                models[m][mp].update(by)
                conditional.update(g[0] for g in by)
        rows, summary = sign_seeds(work, orth, named_by, models, alleles, match, conditional, match_shared=match_shared)
        import symptom_placement as sp

        pmids = {p for r in rows for p in r["pmids"].split("|") if p}
        papers = fetch_epmc_papers(pmids, args.epmc_cache or default_epmc_cache(), refresh=args.refresh_epmc)
        hp = sp.Obo(path["hp"], "HP")
        sign_names = {h: hp.names(h) for h in {r["hpo_id"] for r in rows} if h in hp.label}
        apply_readability(rows, summary, papers, sign_names)
        names, columns, header = ("mouse_sign_seeds.tsv", "mouse_sign_seeds_summary.tsv"), SIGN_COLUMNS, SIGN_SUMMARY
    else:
        ko = knockout_phenotypes(path["genepheno"], knockout_alleles(path["alleles"]), markers)
        rows, summary = gene_seeds(work, orth, named_by, ko, match, match_shared)
        names = ("mouse_phenotype_seeds.tsv", "mouse_phenotype_seeds_summary.tsv")
        columns, header = SEED_COLUMNS, SUMMARY
    summary = [{k: str(v) for k, v in s.items()} for s in summary]
    args.out_dir.mkdir(parents=True, exist_ok=True)
    ts.write_tsv(args.out_dir / names[0], columns, rows)
    ts.write_tsv(args.out_dir / names[1], header, summary)
    print("\t".join(header))
    for s in summary:
        print("\t".join(s[c] for c in header))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
