"""G3.22: the join bar counts distinct supporting papers, and a preprint and its article are one paper.

The two cases are PR 228's (Codex review): GRN passed on a bioRxiv preprint (PMID 36865171) and its
published article (37974165); CD33 was called joined on one supporting and one refuting paper.
"""

from __future__ import annotations

import sys
from pathlib import Path

from biolean import paper_versions as pv
from scripts.coverage import g3

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts/evidence"))
import link_evidence as le  # noqa: E402
import paper_versions as pv_script  # noqa: E402

GRN_PREPRINT, GRN_ARTICLE = 36865171, 37974165
GRN_TITLE = "Multi-modal proteomic characterization of lysosomal function and proteostasis in progranulin-deficient neurons."


def _ev(pmid: int, polarity: str = "supports") -> g3.LeanEvidence:
    return g3.LeanEvidence(pmid=pmid, year=2023, kind="inVitro", polarity=polarity, note="a quote")


def _stmt(*evidence: g3.LeanEvidence) -> g3.LeanStatement:
    return g3.LeanStatement(name="s", stmt_id="s", text="", claim=None, evidence=list(evidence), module="M")


def _row(pmid: int, mark: str = "supports", title: str = GRN_TITLE, link: str = "G-GRN") -> dict[str, str]:
    return {"link": link, "pmid": str(pmid), "title": title, "sound": "yes", "mark": mark}


def test_committed_map_pins_grn_preprint_to_article() -> None:
    assert pv.load()[str(GRN_PREPRINT)] == str(GRN_ARTICLE)


def test_g3_counts_grn_preprint_and_article_as_one_paper() -> None:
    stmt = _stmt(_ev(GRN_PREPRINT), _ev(GRN_ARTICLE))
    assert stmt.sound_support_pmids == {GRN_ARTICLE}
    assert len(stmt.distinct_evidence()) == 1  # the opinion is not fused twice from one paper


def test_g3_never_counts_a_refute_as_support() -> None:
    cd33 = _stmt(_ev(111), _ev(222, "refutes"))
    assert len(cd33.sound_support_pmids) == 1 < g3.LARGE_MIN_QUOTES
    assert cd33.sound_refute_pmids == {222}


def test_link_evidence_counts_grn_preprint_and_article_as_one_paper() -> None:
    rows = [_row(GRN_PREPRINT), _row(GRN_ARTICLE)]
    assert le.sound_pmids(rows, "G-GRN", "supports") == {str(GRN_ARTICLE)}


def test_link_summary_cd33_one_support_one_refute_misses_the_bar() -> None:
    link = le.Link(id="G-CD33", agent="CD33", effect="increases", target="microglial activation", context="")
    rows = [_row(111, title="a", link="G-CD33"), _row(222, mark="refutes", title="b", link="G-CD33")]
    for r in rows:
        r["found_in"] = "abstract"
    s = le.link_summary(link, rows, le.Costs(), None)
    assert (s["papers_with_sound_support"], s["sound_refutes"], s["meets_g3_large_bar"]) == (1, 1, False)


def test_lean_statements_render_one_version_of_a_paper() -> None:
    link = le.Link(id="G-GRN", agent="GRN", effect="decreases", target="lysosomal function", context="",
                   lean={"name": "grnJoin", "claim": "c"})  # fmt: skip
    rows = [_row(GRN_PREPRINT) | {"year": "2023", "study_type": "cell", "quote": "q1"},
            _row(GRN_ARTICLE) | {"year": "2023", "study_type": "cell", "quote": "q2"}]  # fmt: skip
    assert le.lean_statements([link], rows, {}, "x").count("pmid :=") == 1


def test_title_twins_finds_same_title_pairs_on_one_link() -> None:
    rows = [_row(GRN_PREPRINT, title=GRN_TITLE.upper()), _row(GRN_ARTICLE), _row(5, title=GRN_TITLE, link="other"),
            _row(6, mark="refutes")]  # fmt: skip
    assert pv.title_twins(rows) == {frozenset({str(GRN_PREPRINT), str(GRN_ARTICLE)})}


def test_load_follows_chains(tmp_path: Path) -> None:
    p = tmp_path / "v.tsv"
    p.write_text("pmid\tsame_as\tverdict\treason\n1\t2\tsame\tx\n2\t3\tsame\ty\n4\t5\tdifferent\tz\n")
    assert pv.load(p) == {"1": "3", "2": "3"}
    assert pv.decided(p) == {frozenset({"1", "2"}), frozenset({"2", "3"}), frozenset({"4", "5"})}


def test_preprint_updates_reads_pubmed_xml() -> None:
    xml = """<PubmedArticleSet>
      <PubmedArticle><MedlineCitation><PMID Version="1">36865171</PMID><Article>
        <PublicationTypeList><PublicationType>Preprint</PublicationType></PublicationTypeList></Article>
        <CommentsCorrectionsList><CommentsCorrections RefType="Cites"><PMID>1</PMID></CommentsCorrections>
        <CommentsCorrections RefType="UpdateIn"><PMID Version="1">37974165</PMID></CommentsCorrections>
        </CommentsCorrectionsList></MedlineCitation></PubmedArticle>
      <PubmedArticle><MedlineCitation><PMID Version="1">41609669</PMID><Article>
        <PublicationTypeList><PublicationType>Journal Article</PublicationType></PublicationTypeList></Article>
        <CommentsCorrectionsList><CommentsCorrections RefType="UpdateOf"><PMID>38463994</PMID></CommentsCorrections>
        </CommentsCorrectionsList></MedlineCitation></PubmedArticle>
    </PubmedArticleSet>"""
    assert pv_script.preprint_updates(xml) == {"36865171": "37974165"}


def test_no_undecided_title_twins_in_committed_marks() -> None:
    """Two PMIDs with one title among a link's sound supports may be one paper counted twice. Decide each
    pair in data/evidence/paper_versions.tsv (`same` or `different`)."""
    assert pv_script.undecided_twins() == []
