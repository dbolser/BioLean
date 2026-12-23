"""Tests for scripts/diseases/other_disease_quotes.py (G3.15s)."""

import sys
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts" / "diseases"))
import other_disease_quotes as odq  # noqa: E402
from other_disease_quotes import g3  # noqa: E402


def test_names_disease_by_alias_or_list_name():
    assert odq.names_disease("Chronic hemolysis in SCD leads to stones", "sickle_cell_disease", "x")
    assert odq.names_disease("in α-mannosidosis patients", "alpha_mannosidosis", "alpha-mannosidosis")
    assert odq.names_disease("Rett syndrome girls", "rett_syndrome", "Rett syndrome")
    assert not odq.names_disease("Oligosacchariduria, a hallmark of β-mannosidosis", "alpha_mannosidosis",
                                 "alpha-mannosidosis")


@pytest.mark.parametrize(
    ("slug", "name", "text"),
    [
        ("phenylketonuria", "Phenylketonuria", "In PKU, excess Phe is diverted"),
        ("phenylketonuria", "Phenylketonuria", "untreated hyperphenylalaninemia leads to microcephaly"),
        ("phenylketonuria", "Phenylketonuria", "maternal hyperphenylalaninaemia"),
        ("chronic_granulomatous_disease", "chronic granulomatous disease", "colitis in X-CGD mice"),
    ],
)
def test_pku_and_cgd_short_names(slug, name, text):
    assert odq.names_disease(text, slug, name)


@pytest.mark.parametrize(
    ("text", "named"),
    [
        ("Joint bleeding in hemophilia A mice", True),
        ("people with haemophilia", True),
        ("Gene therapy for Hemophilia A and B", True),
        ("in unspiked FVIII-deficient plasma", True),
        ("In the unspiked FVIII\u2010deficient plasma", True),
        ("congenital factor VIII deficiency", True),
        ("The deficiency or dysfunction of FVIII impairs clotting", True),
        ("AAV gene therapy for hemophilia B", False),
        ("acquired hemophilia A is caused by autoantibodies", False),
        ("Factor IX deficiency (haemophilia B) causes bleeding", False),
        ("Severe Acquired Factor VIII Deficiency With Concomitant Lupus Anticoagulant", False),
        ("acquired\u2010hemophilia A", False),
        ("acquired deficiency of FVIII", False),
        ("acquired deficiency of factor VIII", False),
        ("factor XI deficiency (hemophilia C)", False),
    ],
)
def test_hemophilia_a_names(text, named):
    assert odq.names_disease(text, "hemophilia_a", "Hemophilia A") is named


def test_reads_must_say_this_general_or_other(tmp_path):
    p = tmp_path / "reads.tsv"
    p.write_text("slug\tstatement\tpmid\tabout\tother_disease\treason\n"
                 "d\tst\t7\tother\tMPS I\twhy\n", encoding="utf-8")
    assert odq.load_reads(p)[("d", "st", 7)]["other_disease"] == "MPS I"
    p.write_text("slug\tstatement\tpmid\tabout\tother_disease\treason\nd\tst\t7\tmaybe\t\t\n", encoding="utf-8")
    with pytest.raises(ValueError):
        odq.load_reads(p)


def _ev(pmid: int, note: str) -> g3.LeanEvidence:
    return g3.LeanEvidence(pmid=pmid, year=2020, kind="review", polarity="supports", note=note)


def _disease(tmp_path, evidence_a, evidence_b) -> odq.Disease:
    """Two symptoms, each joined by one link from the same cause."""
    sym = tmp_path / "symptoms.tsv"
    sym.write_text("hpo_id\thpo_label\tfrequency\nHP:1\tbossing\t\nHP:2\tkyphosis\t\nHP:3\tunjoined\t\n",
                   encoding="utf-8")
    ents = {
        "s_cause": g3.LeanEntity("s_cause", "process", "BLN:cause", "cause", "M"),
        "p_a": g3.LeanEntity("p_a", "phenotype", "HP:1", "bossing", "M"),
        "p_b": g3.LeanEntity("p_b", "phenotype", "HP:2", "kyphosis", "M"),
    }
    stmts, derivs = {}, {}
    for name, target, ev in (("st_a", "p_a", evidence_a), ("st_b", "p_b", evidence_b)):
        claim = g3.LeanClaim("effect", "s_cause", target, "phenotype", "pos")
        stmts[name] = g3.LeanStatement(name, name, name, claim, ev, "M")
        br = g3.LeanDerivationBranch("s_cause", target, "phenotype", [name], {"s_cause", target})
        derivs["d_" + name] = g3.LeanDerivation("d_" + name, "M", [br])
    model = g3.LeanDiseaseModel(["M"], ["M"], ents, stmts, derivs)
    meta = {"symptoms": {"status": "imported", "path": str(sym)}}
    return odq.Disease("alpha_mannosidosis", "alpha-mannosidosis", "MONDO:1", meta, {"lean_modules": ["M"]}, model)


def test_audit_drops_joins_resting_only_on_other_disease_quotes(tmp_path):
    d = _disease(
        tmp_path,
        [_ev(1, "pycnodysostosis skull: late suture closure causes frontal bossing")],
        [_ev(2, "MPS storage leads to kyphosis"), _ev(3, "wedged vertebrae result in kyphosis")],
    )
    reads = {
        ("alpha_mannosidosis", "st_a", 1): {"about": "other", "other_disease": "pycnodysostosis",
                                                "quote": "pycnodysostosis skull: late suture closure causes frontal bossing"},
        ("alpha_mannosidosis", "st_b", 2): {"about": "other", "other_disease": "mucopolysaccharidoses",
                                                "quote": "MPS storage leads to kyphosis"},
    }
    quotes = odq.joined_quotes(d, reads, {3: "Kyphosis in alpha-mannosidosis"})
    assert [(q.statement, q.pmid, q.about) for q in quotes] == [
        ("st_a", 1, "other"), ("st_b", 2, "other"), ("st_b", 3, "this")]
    r = odq.audit(d, quotes)
    assert (r.joined, r.total, r.after) == (2, 3, 1)
    assert r.lost == ["HP:1 (bossing)"]
    assert r.about == {"this": 1, "general": 0, "other": 2} and r.unread == 0
    # The model itself is untouched: the audit works on a copy.
    assert len(d.model.statements["st_a"].evidence) == 1


def test_unread_quotes_are_counted_not_dropped(tmp_path):
    d = _disease(tmp_path, [_ev(1, "suture closure causes frontal bossing")], [_ev(2, "kyphosis")])
    quotes = odq.joined_quotes(d, {}, {})
    r = odq.audit(d, quotes)
    assert r.unread == 2 and r.lost == []


def test_committed_reads_are_well_formed():
    reads = odq.load_reads()
    assert reads, "G3.15s reads file is missing"
    for (slug, statement, pmid), row in reads.items():
        assert statement.startswith("st_") and pmid > 0
        assert (row["about"] == "other") == bool(row["other_disease"].strip()), (slug, statement, pmid)
        assert row["reason"].strip()


def test_write_with_one_disease_is_refused():
    with pytest.raises(SystemExit):
        odq.main(["--write", "--disease", "fabry_disease"])


def test_committed_reads_carry_the_sentence_they_read():
    rows = list(g3.read_tsv(odq.READS_PATH))
    assert rows and all(r.get("quote", "").strip() for r in rows)


def test_a_read_does_not_carry_over_to_a_new_sentence(tmp_path):
    d = _disease(tmp_path, [_ev(1, "a new sentence on frontal bossing")], [_ev(2, "kyphosis")])
    reads = {("alpha_mannosidosis", "st_a", 1): {"about": "other", "quote": "the old sentence"}}
    q = odq.joined_quotes(d, reads, {})[0]
    assert (q.pmid, q.about) == (1, "")


def test_committed_quotes_file_is_current(tmp_path):
    """data/diseases/joins/other_disease_quotes.tsv must be what `--write` makes from the repo as it stands (C28).

    Every join that adds or changes a quote on a small disease's joined link moves this file (and the
    "under the G3.15s line" figures agents quote). If this fails, run
    `uv run python scripts/diseases/other_disease_quotes.py --write` and commit the result. Offline.
    """
    fresh = tmp_path / "other_disease_quotes.tsv"
    odq.write_quotes(odq.audit_all()[1], fresh)
    assert odq.QUOTES_PATH.read_text(encoding="utf-8") == fresh.read_text(encoding="utf-8"), (
        "data/diseases/joins/other_disease_quotes.tsv is stale: "
        "run `uv run python scripts/diseases/other_disease_quotes.py --write`"
    )
