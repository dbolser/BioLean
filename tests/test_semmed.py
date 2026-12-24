"""G3.31: SemMedDB's causal sentences between two HPO signs, and `sentence_search.py semmed`."""

from __future__ import annotations

import csv
import json
import sys
import urllib.parse
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts/evidence"))
import link_evidence as le  # noqa: E402
import semmed as sm  # noqa: E402
import sentence_search as ss  # noqa: E402

OBO = """format-version: 1.2

[Term]
id: HP:0000389
name: Chronic otitis media
synonym: "Chronic infections of the middle ear" EXACT layperson []
synonym: "Middle ear disease" RELATED []
xref: UMLS:C0271441

[Term]
id: HP:0000365
name: Hearing impairment
synonym: "Hearing loss" EXACT []
xref: SNOMEDCT_US:15188001
xref: UMLS:C0018772

[Term]
id: HP:0000001
name: Gone
is_obsolete: true

[Typedef]
id: part_of
"""
# two triples as the mirror gives them (2026-12-19), cut to the fields read
CAUSES = {"_id": "C0271441-CAUSES-C0018772", "predicate": "CAUSES",
          "subject": {"umls": "C0271441", "name": "Chronic otitis media"},
          "object": {"umls": "C0018772", "name": "Hearing Loss, Partial"},
          "predication": [
              {"pmid": 111, "sentence": "Chronic otitis media  causes hearing loss.", "subject_text": "Chronic otitis media",
               "object_text": "hearing loss"},
              {"pmid": 111, "sentence": "Chronic otitis media causes hearing loss.", "subject_text": "x", "object_text": "y"},
              {"pmid": 222, "sentence": "MAIN OUTCOME MEASURES: Hearing loss due to chronic otitis media was common.", "subject_text": "chronic otitis media",
               "object_text": "Hearing loss"}]}
MANIFESTS = {"_id": "C0011053-MANIFESTATION_OF-C0271441", "predicate": "MANIFESTATION_OF",
             "subject": {"umls": "C0011053", "name": "Deafness"}, "object": {"umls": "C0271441"},
             "predication": [{"pmid": 333, "sentence": "Deafness is a manifestation of chronic otitis media.",
                              "subject_text": "Deafness", "object_text": "chronic otitis media"}]}


class FakeMirror:
    """Answers the three kinds of query `SemMedDB` sends: a name facet, one concept's name, the triples."""

    def __init__(self):
        self.asked: list[str] = []

    def __call__(self, url: str) -> str:
        p = {k: v[0] for k, v in urllib.parse.parse_qs(urllib.parse.urlsplit(url).query).items()}
        q = p["q"]
        self.asked.append(q)
        if "facets" in p:  # the concepts filed under a name: one exact (Deafness has "hearing loss"? no), one not
            side = p["facets"].split(".")[0]
            terms = [{"term": "c0011053", "count": 9}] if side == "subject" and "hearing" in q else []
            return json.dumps({"total": 9, "hits": [], "facets": {p["facets"]: {"terms": terms}}})
        if p.get("size") == "1":
            return json.dumps({"hits": [{"subject": {"name": ["Hearing impairment", "Deafness"]}}]})
        if p.get("size") == "0":
            return json.dumps({"total": 42, "hits": []})
        if "MANIFESTATION_OF" in q:
            return json.dumps({"hits": [MANIFESTS] if "C0011053" in q else []})
        return json.dumps({"hits": [CAUSES]})


def db(tmp_path: Path) -> tuple[sm.SemMedDB, FakeMirror]:
    mirror = FakeMirror()
    return sm.SemMedDB(le.Cache(tmp_path / "cache"), mirror), mirror


def test_hpo_terms_reads_labels_exact_synonyms_and_umls_ids():
    hpo = sm.hpo_terms(OBO)
    assert set(hpo) == {"HP:0000389", "HP:0000365"}  # the obsolete term is left out
    assert hpo["HP:0000389"] == sm.Term("Chronic otitis media", ("Chronic infections of the middle ear",), ("C0271441",))
    assert hpo["HP:0000365"].names == ["hearing impairment", "hearing loss"]


def test_pair_rows_gives_each_sentence_once_with_its_triple(tmp_path: Path):
    hpo = sm.hpo_terms(OBO)
    semmed, mirror = db(tmp_path)
    rows = sm.pair_rows(semmed, hpo["HP:0000389"], hpo["HP:0000365"])
    assert [(r["pmid"], r["predicate"]) for r in rows] == [
        ("111", "CAUSES"), ("222", "CAUSES"), ("333", "MANIFESTATION_OF (effect is the subject)")]
    assert rows[0]["sentence"] == "Chronic otitis media causes hearing loss."  # spaces squeezed, so the repeat is dropped
    assert rows[1]["sentence"] == "Hearing loss due to chronic otitis media was common."  # the abstract heading cut
    assert rows[0]["where"] == "semmeddb" and rows[0]["subject"] == "Chronic otitis media"
    # the effect as a subject takes SemMedDB's own concept for one of its names beside HPO's
    assert semmed.cuis("subject", hpo["HP:0000365"]) == ["C0018772", "C0011053"]
    forward = next(q for q in mirror.asked if "CAUSES OR PREDISPOSES OR PRECEDES" in q)
    assert forward.startswith("subject.umls:(C0271441) AND object.umls:(C0018772)")


def test_answers_are_cached(tmp_path: Path):
    hpo = sm.hpo_terms(OBO)
    semmed, mirror = db(tmp_path)
    sm.pair_rows(semmed, hpo["HP:0000389"], hpo["HP:0000365"])
    again = sm.SemMedDB(le.Cache(tmp_path / "cache"), lambda url: (_ for _ in ()).throw(AssertionError(url)))
    assert len(sm.pair_rows(again, hpo["HP:0000389"], hpo["HP:0000365"])) == 3


def test_no_concept_on_one_side_asks_nothing(tmp_path: Path):
    semmed, mirror = db(tmp_path)
    assert semmed.triples([], ["C0018772"], sm.FORWARD) == [] and mirror.asked == []


def test_the_semmed_tsv_seeds_a_link(tmp_path: Path):
    hpo = sm.hpo_terms(OBO)
    semmed, _ = db(tmp_path)
    out = tmp_path / "s.tsv"
    sm.write_tsv(out, sm.COLUMNS, sm.pair_rows(semmed, hpo["HP:0000389"], hpo["HP:0000365"]))
    with out.open(encoding="utf-8", newline="") as f:
        assert next(csv.reader(f, delimiter="\t"))[:6] == ss.COLUMNS  # `seed --from` reads the same columns
    assert ss.chosen(out, ["222"]) == {"222": ["Hearing loss due to chronic otitis media was common."]}


def test_sentence_search_semmed_writes_the_pair_s_tsv(tmp_path: Path, monkeypatch, capsys):
    monkeypatch.setattr(sm, "load_hpo", lambda: sm.hpo_terms(OBO))
    semmed, _ = db(tmp_path)
    monkeypatch.setattr(sm, "SemMedDB", lambda cache: semmed)
    out = tmp_path / "out.tsv"
    ss.main(["semmed", "--cause", "HP:0000389", "--effect", "HP:0000365", "--out", str(out), "--cache", str(tmp_path)])
    assert "3 SemMedDB sentences in 3 papers for Chronic otitis media -> Hearing impairment" in capsys.readouterr().out
    assert set(ss.chosen(out, [])) == {"111", "222", "333"}


def test_an_effect_with_no_concept_is_unresolved_not_zero(tmp_path: Path):
    semmed, mirror = db(tmp_path)
    assert semmed.causes_of([]) == "" and mirror.asked == []  # no empty `object.umls:()` query sent
    assert semmed.causes_of(["C0018772"]) == 42


def test_pmids_keep_the_shown_sentence_s_paper():
    ps = [{"pmid": 999}] + [{"pmid": n} for n in (104, 103, 102, 101, 100)]
    assert sm.pmids(ps) == "999,100,101,102,103"
    assert sm.pmids([{"pmid": 5}, {"pmid": 5}, {"pmid": 1}]) == "5,1" and sm.pmids([]) == ""


def test_propose_reads_unplaced_unjoined_symptoms(tmp_path: Path, monkeypatch, capsys):
    """G3.31-a-b: an unjoined symptom no model entity places is a candidate effect too, marked `effect_placed`."""
    hpo = sm.hpo_terms(OBO)
    semmed, _ = db(tmp_path)
    monkeypatch.setattr(sm, "load_hpo", lambda: hpo)
    monkeypatch.setattr(sm, "SemMedDB", lambda cache: semmed)
    sym = {"covered_items": ["HP:0000389 (Chronic otitis media)"], "mapped_uncovered_items": [],
           "unplaced_items": ["HP:0000365 (Hearing impairment)"]}
    g3 = tmp_path / "g3.json"
    g3.write_text(json.dumps({"large_diseases": [], "small_diseases": [
        {"slug": "x", "has_model": True, "checklists": {"symptoms": sym}}]}), encoding="utf-8")
    out = tmp_path / "p.tsv"
    sm.main(["propose", "--g3", str(g3), "--out", str(out), "--cache", str(tmp_path / "cache")])
    with out.open(encoding="utf-8", newline="") as f:
        rows = list(csv.DictReader(f, delimiter="\t"))
    assert [(r["cause_hpo"], r["effect_hpo"], r["effect_placed"]) for r in rows] == [
        ("HP:0000389", "HP:0000365", "no")]
    assert "1 unplaced" in capsys.readouterr().err
