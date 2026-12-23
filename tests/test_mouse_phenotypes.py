"""G3.21a-d-i-t-d: MGI knockout phenotypes as gene-to-symptom seeds (`mouse_phenotypes.py`)."""
from __future__ import annotations

import csv
import json
import re
import sys
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(REPO_ROOT / "scripts" / "diseases"))

import mouse_phenotypes as mp  # noqa: E402

JOINS = REPO_ROOT / "data/diseases/joins"


def write(path: Path, text: str) -> Path:
    path.write_text(text, encoding="utf-8")
    return path


def test_mapping_keeps_exact_matches_either_direction(tmp_path: Path) -> None:
    upheno = write(tmp_path / "u.tsv", "# meta\nsubject_id\tpredicate_id\tobject_id\n"
                   "MP:1\tsemapv:crossSpeciesExactMatch\tHP:1\nHP:2\tsemapv:crossSpeciesExactMatch\tMP:2\n"
                   "MP:1\tsemapv:crossSpeciesExactMatch\tZP:9\n")  # fmt: skip
    mgi = write(tmp_path / "m.tsv", "object_id\tpredicate_id\tsubject_id\n"
                "HP:3\tskos:exactMatch\tMP:3\nHP:4\tskos:broadMatch\tMP:4\n")  # fmt: skip
    assert mp.mp_to_hp([upheno, mgi]) == {"MP:1": {"HP:1"}, "MP:2": {"HP:2"}, "MP:3": {"HP:3"}}


def test_shared_upheno_pairs_exclude_exact_denied_and_non_equivalent_pairs(tmp_path: Path) -> None:
    exact = "semapv:crossSpeciesExactMatch"
    source = write(tmp_path / "shared.tsv", "subject_id\tpredicate_id\tobject_id\n"
                   f"MP:1\t{exact}\tUPHENO:1\nUPHENO:1\t{exact}\tHP:1\nHP:2\t{exact}\tUPHENO:1\n"
                   "HP:3\tsemapv:crossSpeciesBroadMatch\tUPHENO:1\n"
                   f"HP:4\t{exact}\tUPHENO:2\n"
                   f"MP:2\t{exact}\tZP:1\nHP:5\t{exact}\tZP:1\n"
                   f"MP:0004993\t{exact}\tUPHENO:3\nHP:0002797\t{exact}\tUPHENO:3\n")
    assert mp.mp_to_hp_shared(source, {"MP:1": {"HP:1"}}) == {"MP:1": {"HP:2"}}


def test_only_all_knockout_genotypes_count(tmp_path: Path) -> None:
    alleles = write(tmp_path / "a.rpt", "MGI:a1\tx\tx\tTargeted\tNull/knockout|Reporter\n"
                    "MGI:a2\tx\tx\tTargeted\tConditional ready\n")  # fmt: skip
    pheno = write(tmp_path / "g.rpt", "g\tA\tMGI:a1\tbg\tMP:1\t111\tMGI:m1\tMGI:g1\n"
                  "g\tA|B\tMGI:a1|MGI:a2\tbg\tMP:2\t222\tMGI:m1\tMGI:g2\n"
                  "g\tC\tMGI:a1\tbg\tMP:3\t\tMGI:m2\tMGI:g3\n")  # fmt: skip
    ko = mp.knockout_phenotypes(pheno, mp.knockout_alleles(alleles), {"MGI:m1"})
    assert {m: dict(v) for m, v in ko.items()} == {"MGI:m1": {"MP:1": {"111"}}}


def test_a_hit_is_subsumption_all_the_way() -> None:
    mp_up = mp.closure({"MP:leaf": ["MP:mid"], "MP:mid": ["MP:root"]})
    hp_up = mp.closure({"HP:narrow": ["HP:sign"], "HP:sign": ["HP:broad"]})
    mapping = {"MP:mid": {"HP:narrow"}, "MP:root": {"HP:broad"}}
    # leaf is a kind of mid = HP:narrow, a kind of HP:sign: a hit; HP:broad is above the sign, so root is no evidence.
    assert mp.shown_symptoms("MP:leaf", {"HP:sign"}, mp_up, hp_up, mapping) == {"HP:sign"}
    assert mp.shown_symptoms("MP:leaf", {"HP:sign"}, mp_up, hp_up, mapping, climb=False) == set()
    assert mp.shown_symptoms("MP:root", {"HP:sign"}, mp_up, hp_up, mapping) == set()


def test_shared_class_support_keeps_its_provenance_and_never_counts_as_exact() -> None:
    mp_up = mp.closure({"MP:leaf": ["MP:shared"]})
    hp_up = mp.closure({})
    exact = {"MP:exact": {"HP:sign"}}
    shared = {"MP:shared": {"HP:sign"}}

    def match(term, checklist, climb):
        return mp.shown_symptoms(term, checklist, mp_up, hp_up, exact, climb=climb)

    def match_shared(term, checklist, climb):
        return mp.shown_symptoms(term, checklist, mp_up, hp_up, shared, climb=climb)

    entries = [("MP:shared", "shared only", {"1"}), ("MP:leaf", "mixed", {"2"}), ("MP:exact", "mixed", {"3"})]
    assert mp.hits(entries, {"HP:sign"}, match, match_shared) == {
        ("HP:sign", "shared only"): mp.Hit({"MP:shared"}, {"1"}, {"shared_upheno"}, False),
        ("HP:sign", "mixed"): mp.Hit({"MP:leaf", "MP:exact"}, {"2", "3"}, {"exact", "shared_upheno"}, True),
    }


def test_committed_counts_are_nested_and_match_rows() -> None:
    with (JOINS / "mouse_phenotype_seeds.tsv").open(encoding="utf-8") as f:
        rows = list(csv.DictReader(f, delimiter="\t"))
    with (JOINS / "mouse_phenotype_seeds_summary.tsv").open(encoding="utf-8") as f:
        summary = list(csv.DictReader(f, delimiter="\t"))
    for s in summary:
        n = {k: int(v) for k, v in s.items() if k != "slug"}
        assert n["genes"] >= n["unjoined"] >= n["unjoined_with_ortholog"] >= n["unjoined_with_knockout"]
        assert n["unjoined_with_knockout"] >= n["unjoined_hit"] >= n["unjoined_hit_exact"]
        assert n["unjoined"] >= n["unplaced"] >= n["unplaced_hit"] and n["unjoined_hit"] >= n["unplaced_hit"]
        d = [r for r in rows if r["slug"] == s["slug"]]
        assert len(d) == n["pairs"] and len({r["gene"] for r in d}) == n["unjoined_hit"]
        assert len({r["hpo_id"] for r in d}) == n["symptoms_hit"] <= n["symptoms"]


# G3.21a-d-i-t-d-c: the `signs` mode, the same match run from joined genes to signs not yet joined.


def test_any_allele_genotypes_count_with_their_alleles(tmp_path: Path) -> None:
    alleles = write(tmp_path / "a.rpt", "# h\nMGI:a1\tG<ko>\tx\tTargeted\tNull/knockout|Reporter\n"
                    "MGI:a2\tG<Ach>\tx\tTargeted\tActivated|Humanized sequence\n")  # fmt: skip
    pheno = write(tmp_path / "g.rpt", "a1/a1\tA\tMGI:a1\tbg\tMP:1\t111\tMGI:m1\tMGI:g1\n"
                  "a1/+\tA\tMGI:a1\tbg\tMP:1\t444\tMGI:m1\tMGI:g4\n"
                  "a2/a2\tB\tMGI:a2\tbg\tMP:1\t222|333\tMGI:m1\tMGI:g2\n"
                  "a2/a2\tC\tMGI:a2\tbg\tMP:2\t\tMGI:m2\tMGI:g3\n")  # fmt: skip
    assert mp.allele_info(alleles) == {"MGI:a1": ("G<ko>", ["Null/knockout", "Reporter"]),
                                       "MGI:a2": ("G<Ach>", ["Activated", "Humanized sequence"])}  # fmt: skip
    # each genotype keeps its own papers (G3.21a-d-i-t-d-c review S1: a knockout's paper is no knock-in's, and a
    # heterozygote's is no homozygote's)
    g1, g4 = ("MGI:g1", "a1/a1", frozenset({"MGI:a1"})), ("MGI:g4", "a1/+", frozenset({"MGI:a1"}))
    g2 = ("MGI:g2", "a2/a2", frozenset({"MGI:a2"}))
    assert mp.genotype_phenotypes(pheno, {"MGI:m1"}) == {"MGI:m1": {"MP:1": {g1: {"111"}, g4: {"444"},
                                                                             g2: {"222", "333"}}}}  # fmt: skip
    assert mp.genotype_phenotypes(pheno, {"MGI:m1"}, keep={"MGI:a1"}) == {"MGI:m1": {"MP:1": {g1: {"111"},
                                                                                             g4: {"444"}}}}  # fmt: skip


def test_conditional_genotypes_need_the_gene_and_only_recombinases_beside_it(tmp_path: Path) -> None:
    # G3.21a-d-i-t-d-c-d: MGI_PhenoGenoMP.rpt has no allele-id column, so alleles are looked up by symbol.
    alleles = write(tmp_path / "a.rpt", "# h\nMGI:a1\tG<fl>\tx\tTargeted\tConditional ready\t\tMGI:m1\n"
                    "MGI:a2\tTg(X-cre)1\tx\tTransgenic\tRecombinase\t\tMGI:t1\n"
                    "MGI:a3\tH<ko>\tx\tTargeted\tNull/knockout\t\tMGI:m2\n"
                    "MGI:a4\tK<cre>\tx\tTargeted\tRecombinase\t\tMGI:m3\n"
                    "MGI:a5\tG/H<fl>\tx\tTargeted\tConditional ready\t\tMGI:m1\n"
                    "MGI:a6\tG/H<fl>\tx\tTargeted\tConditional ready\t\tMGI:m2\n")  # fmt: skip
    symbols = mp.allele_symbols(alleles)
    assert symbols["G<fl>"] == ("MGI:a1", "MGI:m1") and symbols["Tg(X-cre)1"] == ("MGI:a2", "MGI:t1")
    assert "G/H<fl>" not in symbols  # one allele over two genes: no single gene's model
    pheno = write(tmp_path / "p.rpt",
                  "G<fl>/G<fl>,Tg(X-cre)1/0\tG<fl>|Tg(X-cre)1\tbg\tMP:1\t11|12\tMGI:m1|MGI:t1\tMGI:g1\n"
                  "G<fl>/G<+>,K<cre>/K<+>\tG<fl>|G<+>|K<cre>|K<+>\tbg\tMP:1\t13\tMGI:m3|MGI:m1\tMGI:g2\n"
                  "G<fl>/G<fl>,H<ko>/H<ko>,Tg(X-cre)1/0\tG<fl>|H<ko>|Tg(X-cre)1\tbg\tMP:1\t14\tMGI:m1|MGI:m2|MGI:t1\tMGI:g3\n"
                  "G<fl>/G<fl>\tG<fl>\tbg\tMP:1\t15\tMGI:m1\tMGI:g4\n"
                  "G<fl>/G<fl>,Q<x>/Q<x>\tG<fl>|Q<x>\tbg\tMP:1\t16\tMGI:m1|MGI:q\tMGI:g5\n"
                  "K<cre>/K<+>,Tg(X-cre)1/0\tK<cre>|K<+>|Tg(X-cre)1\tbg\tMP:2\t17\tMGI:m3|MGI:t1\tMGI:g6\n"
                  "G/H<fl>/G/H<fl>,Tg(X-cre)1/0\tG/H<fl>|Tg(X-cre)1\tbg\tMP:1\t18\tMGI:m1|MGI:m2|MGI:t1\tMGI:g7\n")  # fmt: skip
    got = mp.conditional_phenotypes(pheno, {"MGI:m1", "MGI:m2"}, symbols, {"MGI:a2", "MGI:a4"})
    g1 = ("MGI:g1", "G<fl>/G<fl>,Tg(X-cre)1/0", frozenset({"MGI:a1", "MGI:a2"}))
    g2 = ("MGI:g2", "G<fl>/G<+>,K<cre>/K<+>", frozenset({"MGI:a1", "MGI:a4"}))  # wild-type alleles are no mutants
    # g3 also knocks out H (not the gene's phenotype alone, for G or for H), g4 has no driver (MGI_GenePheno.rpt's
    # kind), g5 carries an allele the allele report does not list, g6 is no genotype of a wanted marker, g7's allele
    # spans G and H.
    assert got == {"MGI:m1": {"MP:1": {g1: {"11", "12"}, g2: {"13"}}}}


def test_sign_seeds_skip_joined_signs_and_mark_placement() -> None:
    work = {"d": {"joined": {"G": "HGNC:1", "H": "HGNC:2"}, "symptoms": {"HP:u": "u", "HP:p": "p", "HP:j": "j"},
                  "joined_sym": {"HP:j"}, "placed_sym": {"HP:p"}}}  # fmt: skip
    orth, named_by = {"HGNC:1": {"MGI:m1"}}, {"MGI:m1": {"HGNC:1"}}
    a1, a2 = ("MGI:g1", "a1/a1", frozenset({"MGI:a1"})), ("MGI:g2", "a2/a2", frozenset({"MGI:a2"}))
    models = {"MGI:m1": {"MP:u": {a1: {"9", "10"}, a2: {"4"}}, "MP:p": {a1: {"7"}}, "MP:j": {a1: {"5"}}}}
    alleles = {"MGI:a1": ("G<Ach>", ["Activated"]), "MGI:a2": ("G<ko>", ["Null/knockout"])}

    def match(m: str, checklist: set[str], climb: bool) -> set[str]:  # each MP term shows the sign of its name,
        return set() if m == "MP:p" and not climb else {"HP:" + m[3:]} & checklist  # MP:p only through an ancestor

    rows, summary = mp.sign_seeds(work, orth, named_by, models, alleles, match)
    assert [(r["hpo_id"], r["placement"], r["pmids"], r["alleles"], r["allele_attributes"]) for r in rows] == [
        ("HP:u", "unplaced", "9|10", "G<Ach>", "Activated"), ("HP:u", "unplaced", "4", "G<ko>", "Null/knockout"),
        ("HP:p", "placed", "7", "G<Ach>", "Activated")]
    assert {r["conditional"] for r in rows} == {"no"}
    assert summary == [{"slug": "d", "joined_genes": 2, "joined_with_ortholog": 1, "joined_with_model": 1,
                        "symptoms": 3, "symptoms_placed": 1, "symptoms_unplaced": 1, "unplaced_hit": 1,
                        "unplaced_hit_exact": 1, "unplaced_hit_conditional_only": 0, "unplaced_hit_readable": 0,
                        "placed_hit": 1, "placed_hit_exact": 0, "placed_hit_conditional_only": 0,
                        "placed_hit_readable": 0, "rows": 3, "pmids_unplaced": 3, "pmids_unplaced_pmc": 0,
                        "pmids_unplaced_open_access": 0}]  # fmt: skip
    # G3.21a-d-i-t-d-c-d: with g1 conditional, HP:p rests on a conditional genotype alone; HP:u has g2 as well.
    rows, summary = mp.sign_seeds(work, orth, named_by, models, alleles, match, conditional={"MGI:g1"})
    assert [(r["hpo_id"], r["genotype"], r["conditional"]) for r in rows] == [
        ("HP:u", "MGI:g1", "yes"), ("HP:u", "MGI:g2", "no"), ("HP:p", "MGI:g1", "yes")]
    assert (summary[0]["unplaced_hit_conditional_only"], summary[0]["placed_hit_conditional_only"]) == (0, 1)


def test_fetch_epmc_papers_caches_and_runs_offline(tmp_path: Path) -> None:
    cache = tmp_path / "epmc.json"
    calls: list[str] = []

    def fake_fetch(url: str) -> str:
        calls.append(url)
        return json.dumps({"resultList": {"result": [
            {"pmid": "10", "pmcid": "PMC10", "isOpenAccess": "Y", "abstractText": "<h4>Results</h4>Mice show gliosis."},
            {"pmid": "20", "pmcid": "PMC20", "isOpenAccess": "N", "abstractText": "No &amp; mention."},
        ]}})

    got = mp.fetch_epmc_papers(["20", "10", "30"], cache, fetch=fake_fetch, batch_size=2)
    assert len(calls) == 2  # batches [10, 20] and [30]
    assert got == {
        "10": mp.PaperMeta(pmcid="PMC10", open_access=True, abstract="Results Mice show gliosis."),
        "20": mp.PaperMeta(pmcid="PMC20", open_access=False, abstract="No & mention."),
        "30": mp.PaperMeta(pmcid="", open_access=False, abstract=""),
    }

    def offline_fail(url: str) -> str:
        raise AssertionError(f"unexpected network call: {url}")

    assert mp.fetch_epmc_papers(["10", "20", "30"], cache, fetch=offline_fail) == got
    assert mp.fetch_epmc_papers([], cache, fetch=offline_fail) == {}

    refreshed = mp.fetch_epmc_papers(["10"], cache, fetch=lambda _: json.dumps({"resultList": {"result": [
        {"pmid": "10", "pmcid": "PMC10", "isOpenAccess": "N", "abstractText": "Updated."},
    ]}}), refresh=True)
    assert refreshed == {"10": mp.PaperMeta(pmcid="PMC10", open_access=False, abstract="Updated.")}
    # Refreshing one PMID keeps unrelated cached PMIDs intact offline.
    assert mp.fetch_epmc_papers(["20"], cache, fetch=offline_fail)["20"].pmcid == "PMC20"


def test_abstract_names_sign_matches_whole_words_and_synonyms() -> None:
    assert mp.abstract_names_sign("Mutant mice develop reactive gliosis in cortex.", ["Gliosis"])
    assert not mp.abstract_names_sign("Mutant mice develop microgliosis in cortex.", ["Gliosis"])
    assert mp.abstract_names_sign("Patients had blood in urine at age 5.", ["Hematuria", "Blood in urine"])
    assert not mp.abstract_names_sign("", ["Hematuria"])
    assert not mp.abstract_names_sign("Mice had normal findings.", [])


def test_sign_seeds_mark_readability_from_cached_papers() -> None:
    work = {"d": {"joined": {"G": "HGNC:1"},
                  "symptoms": {"HP:oa": "Cataract", "HP:abs": "Gliosis", "HP:none": "Ataxia", "HP:p": "Hematuria"},
                  "joined_sym": set(), "placed_sym": {"HP:p"}}}
    orth, named_by = {"HGNC:1": {"MGI:m1"}}, {"MGI:m1": {"HGNC:1"}}
    g1 = ("MGI:g1", "a1/a1", frozenset({"MGI:a1"}))
    g2 = ("MGI:g2", "a2/a2", frozenset({"MGI:a2"}))
    models = {"MGI:m1": {
        "MP:oa": {g1: {"1", "2"}},   # multi-PMID: 1 is OA in PMC, 2 is not
        "MP:abs": {g1: {"3"}},       # non-PMC, but abstract names an exact synonym
        "MP:none": {g1: {"4"}, g2: set()},  # non-OA PMC (no abstract mention) + IMPC row (no PMID)
        "MP:p": {g1: {"5"}},
    }}
    alleles = {"MGI:a1": ("G<ko>", ["Null/knockout"]), "MGI:a2": ("G<impc>", ["Null/knockout"])}
    papers = {
        "1": mp.PaperMeta(pmcid="PMC1", open_access=True, abstract="Lens findings in knockouts."),
        "2": mp.PaperMeta(pmcid="", open_access=False, abstract="Unrelated summary."),
        "3": mp.PaperMeta(pmcid="", open_access=False, abstract="Mice showed cerebral gliosis."),
        "4": mp.PaperMeta(pmcid="PMC4", open_access=False, abstract="Motor deficits in mice."),
        "5": mp.PaperMeta(pmcid="", open_access=False, abstract="Marked blood in urine."),
    }
    sign_names = {
        "HP:oa": ["Cataract"],
        "HP:abs": ["Gliosis", "Cerebral gliosis"],
        "HP:none": ["Ataxia"],
        "HP:p": ["Hematuria", "Blood in urine"],
    }

    def match(m: str, checklist: set[str], climb: bool) -> set[str]:
        return {"HP:" + m[3:]} & checklist

    rows, summary = mp.sign_seeds(work, orth, named_by, models, alleles, match, papers=papers, sign_names=sign_names)
    by_key = {(r["hpo_id"], r["genotype"]): (r["pmcids"], r["open_access"], r["abstract_names_sign"]) for r in rows}
    assert by_key == {
        ("HP:oa", "MGI:g1"): ("PMC1", "yes", "no"),
        ("HP:abs", "MGI:g1"): ("", "no", "yes"),
        ("HP:none", "MGI:g1"): ("PMC4", "no", "no"),
        ("HP:none", "MGI:g2"): ("", "no", "no"),
        ("HP:p", "MGI:g1"): ("", "no", "yes"),
    }
    assert summary[0]["unplaced_hit"] == 3
    assert summary[0]["unplaced_hit_readable"] == 3  # PMC4 is not open access but its full text is readable
    assert summary[0]["placed_hit"] == 1
    assert summary[0]["placed_hit_readable"] == 1
    assert summary[0]["pmids_unplaced"] == 4
    assert summary[0]["pmids_unplaced_pmc"] == 2
    assert summary[0]["pmids_unplaced_open_access"] == 1


def test_committed_sign_counts_are_nested_and_match_rows() -> None:
    with (JOINS / "mouse_sign_seeds.tsv").open(encoding="utf-8") as f:
        rows = list(csv.DictReader(f, delimiter="\t"))
    with (JOINS / "mouse_sign_seeds_summary.tsv").open(encoding="utf-8") as f:
        summary = list(csv.DictReader(f, delimiter="\t"))
    assert {r["slug"] for r in rows} <= {s["slug"] for s in summary}
    for s in summary:
        n = {k: int(v) for k, v in s.items() if k != "slug"}
        assert n["joined_genes"] >= n["joined_with_ortholog"] >= n["joined_with_model"]
        assert n["symptoms"] >= n["symptoms_placed"] + n["symptoms_unplaced"]
        assert n["symptoms_unplaced"] >= n["unplaced_hit"] >= n["unplaced_hit_exact"]
        assert n["unplaced_hit"] >= n["unplaced_hit_readable"]
        assert n["symptoms_placed"] >= n["placed_hit"] >= n["placed_hit_exact"]
        assert n["placed_hit"] >= n["placed_hit_readable"]
        assert n["pmids_unplaced"] >= n["pmids_unplaced_pmc"] >= n["pmids_unplaced_open_access"]
        d = [r for r in rows if r["slug"] == s["slug"]]
        for kind in ("unplaced", "placed"):
            by = {c: {r["hpo_id"] for r in d if r["placement"] == kind and r["conditional"] == c} for c in ("yes", "no")}
            assert n[f"{kind}_hit_conditional_only"] == len(by["yes"] - by["no"])
            readable = {r["hpo_id"] for r in d if r["placement"] == kind
                        and (r["pmcids"] or r["abstract_names_sign"] == "yes")}
            assert n[f"{kind}_hit_readable"] == len(readable)
        assert len(d) == n["rows"] == len({(r["hpo_id"], r["gene"], r["genotype"]) for r in d})
        assert len({r["hpo_id"] for r in d if r["placement"] == "unplaced"}) == n["unplaced_hit"]
        assert len({r["hpo_id"] for r in d if r["placement"] == "placed"}) == n["placed_hit"]
        assert len({c for r in d if r["placement"] == "unplaced"
                    for c in r["pmcids"].split("|") if c}) == n["pmids_unplaced_pmc"]
        assert all(r["genotype"] and r["alleles"] for r in d)  # an IMPC screen row has no PMID
        assert all(r["mapping_source"] in ("exact", "shared_upheno", "exact|shared_upheno") for r in d)
        assert all(r["open_access"] in ("yes", "no") and r["abstract_names_sign"] in ("yes", "no") for r in d)
        assert all(all(re.fullmatch(r"PMC\d+", c) for c in r["pmcids"].split("|") if c) for r in d)
        assert all(r["pmcids"] == "" and r["open_access"] == "no" and r["abstract_names_sign"] == "no"
                   for r in d if not r["pmids"])
        assert all(bool(r["pmcids"]) for r in d if r["open_access"] == "yes")
        # a conditional genotype names a recombinase beside the gene's own allele
        assert all("Recombinase" in r["allele_attributes"] and "," in r["composition"]
                   for r in d if r["conditional"] == "yes")
    assert {r["conditional"] for r in rows} == {"yes", "no"}
    assert sum(int(s["unplaced_hit_conditional_only"]) + int(s["placed_hit_conditional_only"]) for s in summary) > 0
    assert sum(int(s["unplaced_hit_readable"]) for s in summary) > 0
