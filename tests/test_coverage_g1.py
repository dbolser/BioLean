"""Tests for the G1 read-back, judge records and coverage count (`scripts/coverage/`)."""
from __future__ import annotations

import collections
import dataclasses
import re

import pytest

from scripts.coverage import facts, g1, judge, readback, select_claims


def test_every_textbook_statement_reads_back() -> None:
    st = readback.statements()
    written = [s for s in st.values() if s.module.startswith("BioLean.Lib.ALevel.")]
    assert len(written) == 4945  # G1.9i-c: small organisms, small cells and large organisms by their ratio (3.3.1-1 F4). 4942 after G1.9j-a: the rank chain on local taxa, the rank-on-rank claim dropped. 4943 after G1.9l-a: DNA and protein as rival carriers of genetic information. 4942 after G1.9l: 5 revisions (lock and key, DNA once doubted) and DNA is a polymer of four kinds of monomer. 4936 after G1.9j: a species is in a genus (local taxa), and Homo is a genus. 4934 after G1.9i-a: 4 equations for 3.3.1-1 (SA:V = SA / V; a cube: 6L², L³, 6 / L) and a cell is smaller than a large organism. 4929 after G1.9i: 2 equations (NPP = GPP - R, N = I - (F + R)). 4927 after G1.13t, u: 12 claims for the facts 4 rows lost in G1.13s. 4915 after G1.13p: a somatic motor neurone's impulses start in the CNS. 4914 after G1.13o: somatic motor neurone is a motor neurone. 26 for 3.1's pinned rows (G1.4c); 1348 after the PR 113 review dropped 2 bipolar-neurone counts (connections are not parts); 1350 for the pinned facts of 3.6 and 3.8's heading rows (G1.13f, h: 974 in 3.6, 376 in 3.8); 3539 before. 840 for the pinned facts of 3.4, 3.5 and 3.7's heading rows and the last 4 rows of 3.2 (G1.13k); 2699 before. 924 for the pinned facts of 3.2 and 3.3's heading rows (G1.13j: 414 in 3.2, 510 in 3.3); 1775 before. Claims written per specification row: 399 for 3.1 (G1.4, G1.4b), 149 for 3.2 (G1.9a), 91 for 3.3 (G1.9b), 208 for 3.4 (G1.9c),
    # 252 for 3.5 (G1.9d), 120 for 3.6 (G1.9e), 116 for 3.7 (G1.9f), 240 for 3.8 (G1.9g; 37 for PCR, G1.9m);
    # 60 for the 9 margin rows (G1.12j: 11 in 3.1, 20 in 3.2, 6 in 3.3, 4 in 3.4, 19 in 3.6);
    # 88 for 7 more heading rows (G1.12k: 20 in 3.2, 25 in 3.4, 43 in 3.6); 52 for the T and B cell rows (G1.12l)
    kimball = [s for s in st.values() if s.module.startswith("BioLean.Lib.TextbookClaimsKimball.")]
    assert len(kimball) == 152  # Kimball now and with_context claims (task G1.11b)
    assert len(st) - len(written) - len(kimball) == 1965  # 2,071 definitions; 106 ids restated in round 3 replace round 2's
    assert all(s.compiled for s in st.values())
    for sid in st:
        text = readback.readback(sid)
        assert text and not re.search(r"\be_[A-Z]", text) and "⟨" not in text, (sid, text)


def test_a_revision_reads_back_the_old_view_as_once_held() -> None:
    """G1.9l: a `Revision` states the current claim and the one it replaced; the old one is never read as asserted."""
    old, now = ".rel Rel.hasPart e_CL_0000000 e_CHEBI_15377", ".notRel Rel.hasPart e_CL_0000000 e_CHEBI_15377"
    said = readback.render_statement(now, old)
    assert said == (
        f"scientists once held that {readback.render_statement(old)}; "
        f"that idea has since been replaced by this one: {readback.render_statement(now)}"
    )
    st = readback.statements()
    assert st["aqa-3.1.4.2-6.a"].old_src and not st["aqa-3.1.4.2-2.a"].old_src
    assert readback.readback("aqa-3.1.4.2-6.a").startswith("scientists once held that ")
    # The current claim of a revision is the same claim stated plainly elsewhere; only the revision names the old view.
    assert st["aqa-3.1.4.2-6.a"].claim_src == st["aqa-3.1.4.2-2.a"].claim_src
    revisions = [s for s in st.values() if s.old_src]
    assert sorted(s.id for s in revisions) == [
        "aqa-3.1.4.2-6.a", "aqa-3.1.4.2-6.b", "aqa-3.1.5.1-6.f", "aqa-3.1.5.1-6.g", "aqa-3.1.5.1-6.h",
    ]  # fmt: skip
    lean = (readback.ROOT / "BioLean/Lib/ALevel/AQA31.lean").read_text(encoding="utf-8")
    assert lean.count(" : Revision where") == len(revisions)


def test_a_rivalry_reads_back_its_rivals_as_hypotheses() -> None:
    """G1.9l-a: a written `Rivalry` is one statement; no rival is a statement of its own or read as asserted."""
    st = readback.statements()
    r = st["aqa-3.1.5.1-6.j"]
    assert r.claim_src == st["aqa-3.1.5.1-6.f"].claim_src and len(r.rivals_src) == 1
    assert readback.readback(r.id) == (
        "rival hypotheses, of which at most one is true: deoxyribonucleic acid is carrier of genetic information; "
        "protein is carrier of genetic information"
    )
    assert not any("(rival" in k for k in st)
    assert [s.id for s in st.values() if s.rivals_src] == [r.id]
    lean = (readback.ROOT / "BioLean/Lib/ALevel/AQA31.lean").read_text(encoding="utf-8")
    assert lean.count(" : Rivalry where") == 1


def test_readback_uses_the_lean_term_not_the_textbook_sentence() -> None:
    # Lean text field: "DNA is a polymer of nucleotide monomers"; the claim only says is_a polymer.
    assert readback.readback("molbio-m45473-27") == "deoxyribonucleic acid is a polymer"
    # Round 3 replaces round 2: the weakened "most" version is the one read back.
    assert readback.readback("cell-structure-and-function-m45429-11") == "in most cases: cell has part ribosome"


@pytest.mark.parametrize(
    ("src", "expected"),
    [
        (".rel Rel.isA e_CL_0000000 e_CL_0000000", "cell is a cell"),
        (".rel ⟨.bfo, 50, false⟩ e_CL_0000000 e_CL_0000000", "cell part of cell"),
        (".notRel ⟨.bfo, 51, false⟩ e_CL_0000000 e_CL_0000000", "it is not the case that cell has part cell"),
        (".effect e_CL_0000000 .neg (.amount e_CHEBI_15377)", "cell decreases the amount of water"),
        (".count (e_CL_0000000.inCtx { taxon := e_NCBITaxon_9606 }) e_CHEBI_15377 46",
         "every cell (in Homo sapiens) has exactly 46 water"),
        (".measure e_CL_0000000 e_CL_0000000 (1/10) 5 \"µm\"", "the cell of every cell is between 0.1 and 5 µm"),
        (".quant .some (.rel Rel.isA e_CL_0000000 e_CL_0000000)", "in some cases: cell is a cell"),
        # G1.9i: a quantity as a difference; the right-hand side of a difference is bracketed when compound.
        (".equation e_CL_0000000 (.sub (.of e_CL_0000000) (.of e_CHEBI_15377))", "cell equals cell minus water"),
        (".equation e_CL_0000000 (.sub (.of e_CL_0000000) (.add (.of e_CHEBI_15377) (.of e_CL_0000000)))",
         "cell equals cell minus (water plus cell)"),
        (".equation e_CL_0000000 (.add (.sub (.of e_CL_0000000) (.of e_CHEBI_15377)) (.of e_CL_0000000))",
         "cell equals cell minus water plus cell"),
        # G1.9i-a: products, quotients and numbers, with the usual precedence.
        (".equation e_CL_0000000 (.div (.of e_CL_0000000) (.of e_CHEBI_15377))", "cell equals cell divided by water"),
        (".equation e_CL_0000000 (.div (.num 6) (.of e_CHEBI_15377))", "cell equals 6 divided by water"),
        (".equation e_CL_0000000 (.mul (.num 6) (.mul (.of e_CHEBI_15377) (.of e_CHEBI_15377)))",
         "cell equals 6 times water times water"),
        (".equation e_CL_0000000 (.div (.of e_CL_0000000) (.mul (.of e_CHEBI_15377) (.num (1/2))))",
         "cell equals cell divided by (water times 0.5)"),
        (".equation e_CL_0000000 (.mul (.sub (.of e_CL_0000000) (.of e_CHEBI_15377)) (.num (-2)))",
         "cell equals (cell minus water) times -2"),
        (".equation e_CL_0000000 (.add (.of e_CL_0000000) (.div (.of e_CHEBI_15377) (.of e_CL_0000000)))",
         "cell equals cell plus water divided by cell"),
    ],
)  # fmt: skip
def test_render_forms(src: str, expected: str) -> None:
    assert readback.render_claim(readback.parse(src)) == expected


def test_unknown_claim_form_raises() -> None:
    with pytest.raises(ValueError):
        readback.render_claim(readback.parse(".gradient e_CL_0000000"))
    with pytest.raises(ValueError):  # a formula has no power
        readback.render_claim(readback.parse(".equation e_CL_0000000 (.pow (.of e_CL_0000000) (.num 2))"))


def test_only_default_build_roots_count_as_compiled() -> None:
    roots = readback.default_roots()
    assert "BioLean.Lib.TextbookClaimsR2.MolecularBiology" in roots
    assert "BioLean.Lib.TextbookClaimsR3.MolecularBiology" in roots


def test_verdicts_are_fresh_and_cover_every_judgeable_row() -> None:
    rows = judge.load_rows()
    verdicts = judge.load_verdicts(g1.VERDICTS_TSV)
    todo = judge.judgeable(rows)
    assert {r.key for r in todo} == set(verdicts)
    stale = [r.key for r in todo if verdicts[r.key]["input_sha256"] != judge.input_sha256(r)]
    assert not stale, f"{len(stale)} stale verdicts: rerun scripts/coverage/judge.py run"
    assert {v["verdict"] for v in verdicts.values()} <= set(judge.VERDICTS)
    # G1's rows are each the vote of DRAWS judge draws (G1.12f); OCR A, the untuned check, may still hold one.
    g1_rows = [r.key for r in todo if r.board == "AQA" and r.kind in judge.KNOWLEDGE_KINDS]
    assert all(judge.drawn(verdicts[k]) == judge.DRAWS for k in g1_rows)
    # A row whose draws split on whole is settled by one tie-break draw, and only such a row (G1.12h).
    for k in g1_rows:
        v = verdicts[k]
        assert bool(v["tiebreak"]) == judge.split_on_whole(v["draw_verdicts"].split(";")), k
        assert not v["tiebreak"] or v["verdict"] == v["tiebreak"], k
        assert v["tiebreak_model"] == (judge.TIEBREAK if v["tiebreak"] else ""), k
    assert sum(bool(verdicts[k]["tiebreak"]) for k in g1_rows) == 25  # G1.9i-g: 3.3.1-1 and 3.3.1-3 no longer split (whole on 3 of 3 draws: both ends of 3 size comparisons hedged, 3.3.1-3.l, m on animals). 27 after G1.9i-j: 3.6.1.1-5 and 3.6.2.2-1 no longer split, 3.6.2.2-3 does (Opus: in part, F6 "always" against "usually needs no summation"). 28 after G1.9i-f: 3.3.1-1 and 3.3.2-1 split again on the Valonia hedges (Opus: whole). 26 after G1.9i-c: 3.3.1-1 no longer splits, 3.3.1-3 does (Opus: whole). G1.9l-a: 3.1.5.1-6 no longer splits (whole on 3 of 3 Haiku draws). 27 after G1.9l: 3.1.5.1-6 splits (Opus: in part, no "either could have been"). 26 after G1.9i-a: 3.3.1-1 splits (Opus: whole). 25 after G1.13v: 3.1.2-8 splits (Opus: whole). 24 after G1.13t, u: 3.3.4.1-7 and 3.4.2-2 split (Opus: whole). 22 after G1.13s: 3.2.4-15, 3.6.4.3-2, 3.8.4.3-3 split (Opus: whole), 3.3.4.1-7 and 3.8.4.3-2 no longer do. G1.13n, o: 3.6.1.1-5 (selector rerun) and 3.6.2.2-1 split, 3.6.2.1-1 no longer does. G1.4c: 3.1.3-5 split again (in part, whole, whole). PR 113 review: 3.6.1.2-4 split (whole, whole, in part) after 2 claims were dropped; 18 before. G1.13f, h: 7 rows of 3.6 and 3.8 split on whole. 11 before: review of PR 110: 3.7.1-6 split (whole, in part, whole) after its linked-cross claim was restated. G1.13k: 3.2.4-13 now whole on all 3 draws, 3.1.4.1-9's draws agree once the selector rerun changed its input; 12 after G1.13j. G1.13j after G1.13d, e, g: 12 rows split on whole (3.2.2-8, 3.2.3-6, 3.2.4-8, -12, -13, 3.3.2-10, 3.3.4.1-7, 3.3.4.2-1 new; 3.3.1-2 agrees now); 5 after G1.13b: 3.2.4-11's draws agree once its facts are pinned; 6 before; 8 before G1.12k (3 agree on whole, 3.2.4-11 split); 16 before G1.12j: 8 of them now agree on whole


def test_vote_takes_the_median_verdict_and_facts_stated_by_a_majority() -> None:
    d = lambda v, stated="": (v, f"says {v}", 0.01, "haiku (agent)", stated)  # noqa: E731
    assert judge.vote([d("yes"), d("partly"), d("yes")])[:2] == ("yes", "says yes")
    assert judge.vote([d("no"), d("yes"), d("partly")])[0] == "partly"  # all differ: the middle one
    assert judge.vote([d("no"), d("partly"), d("no")])[0] == "no"
    facts = ("F1", "F2", "F3")
    v = judge.vote([d("partly", "F1;F2"), d("yes", "F1;F2;F3"), d("partly", "F1")], facts)
    assert (v[0], v[4]) == ("partly", "F1;F2") and abs(v[2] - 0.03) < 1e-9 and v[1] == "says partly"
    assert judge.vote([d("yes", "F1;F2;F3"), d("no"), d("yes", "F3;F2;F1")], facts)[0] == "yes"


def test_tie_break_settles_only_a_split_on_whole() -> None:
    assert judge.split_on_whole(["yes", "partly", "yes"]) and judge.split_on_whole(["no", "yes", "no"])
    assert not judge.split_on_whole(["yes"] * 3) and not judge.split_on_whole(["partly", "no", "partly"])
    voted = ("yes", "says yes", 0.03, "haiku (agent)", "")
    tb = ("partly", "says partly", 0.05, "opus (agent)", "")
    v = judge.tie_break(voted, tb)
    assert v[:2] == ("partly", "says partly") and abs(v[2] - 0.08) < 1e-9 and v[3] == "haiku (agent),opus (agent)"


@pytest.mark.parametrize("name", ["sample50-opus", "sample50-sonnet", "sample50-haiku"])
def test_validation_sample_is_the_seeded_sample(name: str) -> None:
    rows = judge.load_rows(selected=False)  # the judge-choice runs read the keyword mapper's claims
    # The judge-choice runs predate required facts (G1.13): they read every row as a plain row.
    sample = [dataclasses.replace(r, facts=()) for r in judge.sample_rows(rows, 50)]
    got = judge.load_verdicts(judge.JUDGE_DIR / f"{name}.tsv")
    assert [r.key for r in sample] == list(got)
    assert all(got[r.key]["input_sha256"] == judge.input_sha256(r) for r in sample)


def test_control_inputs_hold_only_the_paraphrase() -> None:
    row = dataclasses.replace(judge.sample_rows(judge.load_rows(selected=False), 50)[0], facts=())
    assert judge.judge_input(row, control=True).endswith(f"Claims:\n1. {row.paraphrase}")
    got = judge.load_verdicts(judge.JUDGE_DIR / "control50-haiku.tsv")
    assert got[row.key]["input_sha256"] == judge.input_sha256(row, control=True)


def test_agreement() -> None:
    a = {("A", "1"): {"verdict": "yes"}, ("A", "2"): {"verdict": "no"}, ("A", "3"): {"verdict": "partly"}}
    b = {("A", "1"): {"verdict": "yes"}, ("A", "2"): {"verdict": "partly"}, ("A", "4"): {"verdict": "no"}}
    same, n, pairs = judge.agreement(a, b)
    assert (same, n) == (1, 2)
    assert pairs == collections.Counter({("yes", "yes"): 1, ("no", "partly"): 1})


def test_g1_counts_add_up() -> None:
    res = g1.counts()
    res.pop("_meta")
    assert res["AQA knowledge rows (G1)"]["rows"] == 301
    assert res["AQA all rows"]["rows"] == 405
    for c in res.values():
        assert sum(c[o] for o in g1.OUTCOMES) == c["rows"]
        assert c["stale"] == 0


def test_redact_masks_runs_shared_with_board_wording(monkeypatch: pytest.MonkeyPatch) -> None:
    runs = {("one", "two", "three", "four", "five", "six", "seven", "eight")}
    monkeypatch.setattr(judge, "board_wording", lambda: (runs, {8}))
    text = "Missing: One two three four five six seven eight nine, and more."
    assert judge.redact(text) == "Missing: [...] nine, and more."
    assert judge.redact("one two three") == "one two three"


def test_prompt_changes_bump_the_version() -> None:
    """Verdict hashes cover PROMPT_VERSION, not the prompt text: an edited prompt needs a new
    version (and a rerun), then update this pin."""
    import hashlib
    import json

    text = judge.SYSTEM_PROMPT + json.dumps(judge.SCHEMA, sort_keys=True)
    assert judge.PROMPT_VERSION == "g1-judge-v1"
    assert hashlib.sha256(text.encode()).hexdigest() == "b8311b61d943c2b7378c1d61c81c8f2e6989d3ae7d2f9ce084e4a28564e27675"
    text = judge.FACTS_SYSTEM_PROMPT + json.dumps(judge.facts_schema(("F1", "F2")), sort_keys=True)
    assert judge.FACTS_PROMPT_VERSION == "g1-facts-v1"
    assert hashlib.sha256(text.encode()).hexdigest() == "a208a6477f9a27d36ef5746aa8430b119397fa3eebce1fda20cc2df32e627cf4"


def test_inverse_and_quantified_forms() -> None:
    assert readback.render_claim(readback.parse(".rel ⟨.bfo, 50, true⟩ e_CL_0000000 e_CHEBI_15377")) == (
        "water part of cell"
    )
    assert readback.rel_label("Rel.existenceOverlaps") == ("existence overlaps", False)
    src = ".quant .most (.count e_CL_0000000 e_CHEBI_15377 1)"
    assert readback.render_claim(readback.parse(src)) == "most cell has exactly 1 water"


def test_quality_label_ending_in_of() -> None:
    src = '.measure e_CL_0000000 e_PATO_0001555 40 60 "molecules"'
    assert readback.render_claim(readback.parse(src)) == "the has number of every cell is between 40 and 60 molecules"


# Heading rows and required facts (task G1.13)


def test_heading_rule() -> None:
    assert facts.is_heading("AQA", "x", "How arteries, arterioles and veins are built to suit their jobs.")
    assert facts.is_heading("AQA", "x", "Explain how the results of mitosis and meiosis differ.")
    assert facts.is_heading("AQA", "x", "Basic structure of the Pacinian corpuscle.")
    assert facts.is_heading("AQA", "x", "Understand how surface area to volume ratio relates to metabolic rate.")
    assert not facts.is_heading("AQA", "x", "Understand that enzymes drive a broad range of reactions.")
    assert not facts.is_heading("AQA", "x", "A polymer is a molecule built by linking many monomers.")
    # A topic noun followed by its content is a statement; the same noun alone is a heading.
    assert not facts.is_heading("AQA", "x", "Structure of ATP: one ribose, one adenine and three phosphate groups.")
    assert facts.is_heading("AQA", "3.7.3-7", "Allopatric speciation and sympatric speciation.")  # listed by hand
    assert not facts.is_heading("AQA", "3.6.2.1-6", "How fast an impulse travels depends on myelination.")


def test_heading_count_is_pinned() -> None:
    res = facts.summary("AQA")
    assert sum(s["rows"] for s in res.values()) == 301
    assert {k: s["headings"] for k, s in res.items()} == {
        "3.1": 12, "3.2": 20, "3.3": 21, "3.4": 10, "3.5": 5, "3.6": 28, "3.7": 12, "3.8": 13,
    }  # fmt: skip
    assert sum(s["headings"] for s in res.values()) == 121
    spec_ids = {r["spec_id"] for r in facts._read_tsv(facts.SPEC_TSV) if r["board"] == "AQA"}
    assert {i for _, i in facts.ALSO_HEADING | facts.NOT_HEADING} <= spec_ids


def test_required_facts_file() -> None:
    rows = facts._read_tsv(facts.FACTS_TSV)
    assert list(rows[0]) == facts.FACT_COLUMNS
    headings = {(r["board"], r["spec_id"]) for r in facts.heading_rows("AQA")}
    by_row = facts.load_facts()
    assert set(by_row) <= headings, "facts are pinned only for heading rows"
    for key, fs in by_row.items():
        assert [fid for fid, _ in fs] == [f"F{i}" for i in range(1, len(fs) + 1)], key
        assert len(fs) >= 2, key
        texts = [fact for _, fact in fs]
        assert len(set(texts)) == len(texts), key
        for fact in texts:
            assert fact == fact.strip() and fact.endswith("."), (key, fact)
            assert 4 <= len(fact.split()) <= facts.MAX_FACT_WORDS, (key, fact)
            # A fact must stand alone, so the judge can mark it without its neighbours.
            assert not re.match(r"(This|These|Those|It|They|Such|So|Therefore|Thus|Hence)\b", fact), (key, fact)
    # A section is written whole or not at all, so "3.1 is done" can be read off the file. 3.1 by hand (G1.13);
    # 3.2 and 3.3 by the merge route, then 8 facts dropped and 1 reworded after an Opus reader (G1.13b, G1.13c);
    # 3.4, 3.5 and 3.7 the same way, 1 dropped and 2 reworded (G1.13d, e, g). 3.6 and 3.8 the same way, 3 dropped and
    # 3 reworded after the reader, then 2 false facts and 1 over-long one reworded while writing claims (G1.13f, h).
    res = facts.summary("AQA")
    assert all(s["pinned"] in (0, s["headings"]) for s in res.values())
    assert {k for k, s in res.items() if s["pinned"]} == {"3.1", "3.2", "3.3", "3.4", "3.5", "3.6", "3.7", "3.8"}
    assert [res[k]["facts"] for k in ("3.1", "3.2", "3.3", "3.4", "3.5", "3.6", "3.7", "3.8")] == [73, 122, 136, 62, 29, 193, 75, 90]
    assert sum(s["facts"] for s in res.values()) == len(rows) == 780


def test_judge_input_for_a_row_with_required_facts() -> None:
    rows = {r.key: r for r in judge.load_rows()}
    row = rows[("AQA", "3.1.4.2-4")]
    assert [f for f, _ in row.facts] == ["F1", "F2", "F3", "F4"]
    text = judge.judge_input(row, control=True)
    assert "Required facts:\nF1. " in text
    assert text.endswith(f"4. {row.facts[3][1]}")
    dropped = judge.dropped_fact(row)
    assert dict(row.facts)[dropped] not in judge.judge_input(row, control=True, drop_one=True).split("Claims:")[1]
    # Pinning facts changes what the judge reads, so the old verdict goes stale; plain rows keep theirs.
    assert judge.input_sha256(row) != judge.input_sha256(dataclasses.replace(row, facts=()))
    plain = rows[("AQA", "3.1.1-3")]
    assert plain.facts == () and "Required facts" not in judge.judge_input(plain)
    # Every AQA heading row has pinned facts since G1.13f, h (a heading row with none would be judged as a plain row).
    assert all(rows[("AQA", h["spec_id"])].facts for h in facts.heading_rows("AQA"))


def test_verdict_follows_from_the_facts_stated() -> None:
    ids = ("F1", "F2", "F3")
    assert judge.verdict_from_facts(["F1", "F2", "F3"], ids) == "yes"
    assert judge.verdict_from_facts(["F2"], ids) == "partly"
    assert judge.verdict_from_facts([], ids) == "no"
    rows = {r.key: r for r in judge.load_rows()}
    for key, v in judge.load_verdicts(g1.VERDICTS_TSV).items():
        ids = tuple(f for f, _ in rows[key].facts)
        stated = [f for f in (v.get("facts_stated") or "").split(";") if f]
        assert set(stated) <= set(ids), key
        if ids:
            assert v["verdict"] == judge.verdict_from_facts(stated, ids), key


# G1.13f, h: with one fact left out, Haiku still finds every fact on 4 of 3.6's 28 rows (1 draw). On 3 the dropped
# fact overlaps a neighbour (3.6.1.1-5 F1 a reflex is fast and unconscious, F5; 3.6.1.2-1 F3 the stretch-mediated
# channels, F4; 3.6.2.1-5 F1 the refractory period defined, F2); on 3.6.2.2-4 (F4, drugs that raise release) it is a miss.
# On 2 more it misses a second fact as well as the dropped one (3.6.4.1-2 F4, 3.8.4.3-4 F5). What it found instead:
DROP_MISSES_HAIKU = {
    "3.6.1.1-5": "F1;F2;F3;F4;F5;F6", "3.6.2.1-5": "F1;F2;F3;F4;F5",
    "3.6.2.2-4": "F1;F2;F3;F4;F5;F6", "3.6.4.1-2": "F1;F2;F3;F5;F7", "3.8.4.3-4": "F1;F2;F3;F4;F6;F8",
}


@pytest.mark.parametrize("name", ["facts-control-haiku", "facts-drop-haiku", "facts-drop-opus"])
def test_fact_controls(name: str) -> None:
    """Claims are the row's own facts: all of them (every fact found), or all but one (only that
    one missing). Both judges pass every pinned row of section 3.1; Haiku also every row of 3.2 and 3.3 (G1.13b, c)."""
    drop = "drop" in name
    rows = [r for r in judge.load_rows() if r.facts]
    if "opus" in name:  # Opus ran once, to choose the judge (G1.13); Haiku, the judge, runs on every pinned row
        rows = [r for r in rows if facts.section(r.spec_id) == "3.1"]
    got = judge.load_verdicts(judge.JUDGE_DIR / f"{name}.tsv")
    assert [r.key for r in rows] == list(got)
    for r in rows:
        assert got[r.key]["input_sha256"] == judge.input_sha256(r, control=True, drop_one=drop)
        want = [f for f, _ in r.facts if not (drop and f == judge.dropped_fact(r))]
        if name == "facts-drop-haiku" and r.spec_id in DROP_MISSES_HAIKU:
            assert got[r.key]["facts_stated"] == DROP_MISSES_HAIKU[r.spec_id], r.key
            continue
        assert got[r.key]["facts_stated"].split(";") == want, r.key


def test_g1_reports_heading_rows() -> None:
    meta = g1.counts()["_meta"]
    assert (meta["heading_rows"], meta["heading_rows_pinned"], meta["required_facts"]) == (121, 121, 780)  # 80, 497 before G1.13f, h; 53, 331 before G1.13d, e, g; 12, 73 before G1.13b, c
    # Claims written for section 3.1 (G1.4) state 63 of its 73 facts after the G1.9d selector rerun (62 after G1.9b's,
    # 59 after G1.9c's, 57 before, 58 on G1.4's own run; 65 after G1.9f's, 66 after G1.9g's, 64 after G1.4b's:
    # 3.1.3-6 lost F3 and 3.1.3-9 lost F1 for Haiku; 65 after G1.11e's: 3.1.3-9 has F1 again; 62 after G1.9m's: 3.1.4.1-7
    # lost F1, 3.1.4.1-9 lost F3, selector noise); 63 after G1.12h's Opus tie-break on rows whose draws split on
    # whole: 3.1.4.1-7 loses F7, 3.1.4.1-9 F3 and F4, 3.1.4.2-5 gains F6; before G1.4, none was stated.
    # G1.13b, c pinned 3.2 and 3.3: of their 34 rows with claims, 15 of 217 facts are stated (14 in 3.2, 1 in 3.3).
    # G1.13d, e, g pinned 3.4, 3.5 and 3.7: of their 22 rows with claims, 25 of 136 facts are stated (19, 0, 6).
    assert (meta["pinned_rows_judged"], meta["facts_judged"], meta["facts_stated"]) == (121, 780, 765)  # G1.9i-j: 3.6.2.2-3 F6 (one impulse "always" fires the fibre; the claim says "usually", Opus tie-break). 766 after G1.9l-a: 3.1.5.1-6 F3 (DNA and protein as rival carriers). 765 after G1.9i-a: 3.3.1-1 F1 and F3 (a quotient), F4 lost on 2 of 3 draws but the Opus tie-break states all 4. 763 after G1.13q: 3.8.2.3-1 F5 (Haiku reads "in some cases" as short of "often", on all 3 new draws; F5 was stated on the old ones). 764 before G1.13q. G1.13v: 3.2.1.1-1 F4, F6, F7, F8 (Haiku reads the hedged claims as short; it did so on the old wording too). 768 after G1.13t, u: claims for the 6 facts G1.13s lost; all stated again. 762 after G1.13s: closure rebuilt, 15 rows re-judged; Haiku misses 3.3.4.1-7 F2, F8, 3.4.2-2 F3, 3.4.2-7 F3, F4 and 3.8.4.3-2 F1 (the last two from ontology labels: primary transcript, minisatellite); 768 before. G1.13p: 3.6.2.1-1 F1 (somatic case) and F3 stated. G1.13n, o: facts reworded to the biology; 3.1.4.2-4 F4, 3.6.1.2-1 F1, 3.6.4.3-3 F1, 3.8.4.3-2 F7 now stated, 3.6.2.1-1 F1, F3 and 3.8.2.3-1 F7 not. G1.4c: 3.1's pinned rows, 66 to 71 of 73. G1.13f, h: claims written to 3.6 and 3.8's facts, 279 of 283 stated. 80, 497, 480 before. G1.13k: claims written to 3.4, 3.5 and 3.7's facts, all 166 stated; all 122 of 3.2. 75, 467, 332 before. G1.13j: claims written to 3.2 and 3.3's facts, 241 of their 258 stated (68, 426, 106 before; 46, 290, 81 before G1.13d, e, g); 12, 73, 66 before G1.13b  # 63 before G1.12j (3.1.4.1-7 F7; 3.1.4.1-9 F3, F4)


# Choosing claims with the judge in the loop (task G1.12)


def test_retrieval_ranks_the_matching_claim_first() -> None:
    top = select_claims.retrieve("Copying of DNA happens during interphase.", k=5)
    assert "DNA replication happens during interphase" in [readback.readback(c) for c in top]
    assert select_claims.retrieve("zzzz qqqq") == []


def test_candidates_keep_the_mapper_claims_and_drop_repeated_readbacks() -> None:
    rows = {r.key: r for r in select_claims.mapped_rows()}
    row = next(r for r in rows.values() if len(r.claim_ids) >= 2)
    cands = select_claims.candidates(row)
    assert cands[: len(row.claim_ids)] == list(row.claim_ids)
    new = [readback.readback(c) for c in cands[len(row.claim_ids) :]]
    assert len(new) == select_claims.TOP_K and len(set(new)) == len(new)


def test_selections_are_fresh_and_cover_every_aqa_knowledge_row() -> None:
    rows = select_claims.mapped_rows()
    saved = select_claims.load()
    assert [r.key for r in rows] == list(saved)
    for r in rows:
        v = saved[r.key]
        cands, kept, new = select_claims.plan(r, v)
        assert v["input_sha256"] == select_claims.input_sha256(r), r.key
        assert not new, r.key  # every candidate has been offered: a run would make no call
        assert kept == select_claims.ids(v["chosen_ids"]), r.key  # every chosen claim still compiles
        assert set(kept) <= set(cands) <= set(select_claims.ids(v["candidate_ids"])), r.key


def _with_claim(monkeypatch: pytest.MonkeyPatch, sid: str, like: str, text: str) -> None:
    """Add a compiled claim `sid` that reads back as `like` and whose textbook sentence is `text`."""
    rb = select_claims.readback  # the module the selector imported, not this file's `readback`
    st = dict(rb.statements())
    st[sid] = dataclasses.replace(st[like], id=sid, text=text)
    monkeypatch.setattr(rb, "statements", lambda: st)
    select_claims._index.cache_clear()
    monkeypatch.setattr(select_claims, "_index", select_claims._index.__wrapped__)


ROW = ("AQA", "3.1.4.1-9")  # haemoglobin; G1.9m's 37 PCR claims reselected it with no change to its candidates


def test_an_unrelated_claim_leaves_a_selection_unchanged(monkeypatch: pytest.MonkeyPatch) -> None:
    """G1.12d: a claim that is no candidate for a row (here one about PCR, which also shifts every BM25 weight)
    makes no selector call for the row and keeps its chosen claims, in order."""
    row = next(r for r in select_claims.mapped_rows() if r.key == ROW)
    saved = select_claims.load()[ROW]
    _with_claim(monkeypatch, "test-unrelated", "aqa-3.8.4.1-4.a", "PCR heats DNA so the strands separate.")
    assert "test-unrelated" in select_claims._index()[0]  # it is in the index, so every BM25 weight moved
    cands, kept, new = select_claims.plan(row, saved)
    assert "test-unrelated" not in cands
    assert new == [] and kept == select_claims.ids(saved["chosen_ids"])


def test_a_new_candidate_may_only_join_a_selection(monkeypatch: pytest.MonkeyPatch, tmp_path) -> None:
    """A claim new to a row is offered, and the selector's answer may add it but not drop or swap earlier choices."""
    row = next(r for r in select_claims.mapped_rows() if r.key == ROW)
    saved = select_claims.load()
    _with_claim(monkeypatch, "test-related", "aqa-3.8.4.1-4.a", f"{row.paraphrase} {row.paraphrase}")
    _, kept, new = select_claims.plan(row, saved[ROW])
    assert new == ["test-related"]
    out = tmp_path / "selected.tsv"
    monkeypatch.setattr(select_claims.judge, "board_wording", lambda: (set(), set()))  # the module it imported
    monkeypatch.setattr(select_claims.judge, "redact", lambda text: text)
    with out.open("w", encoding="utf-8") as f:
        f.write("\t".join(select_claims.COLUMNS) + "\n" + "\t".join(saved[ROW][c] for c in select_claims.COLUMNS) + "\n")
    first_only = lambda model, r, c: ([c[0]] + [x for x in c if x == "test-related"], "test", 0.0, "fake")  # noqa: E731
    monkeypatch.setattr(select_claims, "call", first_only)
    select_claims.main(["run", "--model", "fake", "--rows", ROW[1], "--out", str(out)])
    after = select_claims.load(out)[ROW]
    assert select_claims.ids(after["chosen_ids"]) == [*kept, "test-related"]
    assert "test-related" in select_claims.ids(after["candidate_ids"])


def test_history_survives_when_every_candidate_is_new(monkeypatch: pytest.MonkeyPatch, tmp_path) -> None:
    """An unchanged row with no kept claim whose candidates are all new keeps its earlier offers (Codex, PR 80), so a
    candidate it once rejected is not new when it comes back."""
    row = next(r for r in select_claims.mapped_rows() if r.key == ROW)
    saved = dict(select_claims.load()[ROW], chosen_ids="", candidate_ids="old-a;old-b")
    out = tmp_path / "selected.tsv"
    monkeypatch.setattr(select_claims.judge, "board_wording", lambda: (set(), set()))
    monkeypatch.setattr(select_claims.judge, "redact", lambda text: text)
    with out.open("w", encoding="utf-8") as f:
        f.write("\t".join(select_claims.COLUMNS) + "\n" + "\t".join(saved[c] for c in select_claims.COLUMNS) + "\n")
    monkeypatch.setattr(select_claims, "candidates", lambda r, keep=(): ["new-c"])
    monkeypatch.setattr(select_claims, "call", lambda model, r, c: (["new-c"], "test", 0.0, "fake"))
    select_claims.main(["run", "--model", "fake", "--rows", ROW[1], "--out", str(out)])
    after = select_claims.load(out)[ROW]
    assert select_claims.ids(after["chosen_ids"]) == ["new-c"]
    assert select_claims.ids(after["candidate_ids"]) == ["new-c", "old-a", "old-b"]


def test_rows_read_mapper_claims_then_chosen_then_written_ones() -> None:
    mapped = {r.key: r for r in judge.load_rows(selected=False)}
    both = {r.key: r for r in judge.load_rows()}
    chosen = judge.load_selected()
    written = judge.load_written()
    for key, r in both.items():
        want = list(mapped[key].claim_ids)
        for more in (chosen.get(key, ()), written.get(key, ())):
            want += [c for c in more if c not in want]
        assert r.claim_ids == tuple(want), key
    assert all(r.claim_ids == mapped[r.key].claim_ids for r in both.values() if r.board == "OCR")


def test_g1_after_selection() -> None:
    g = g1.counts()["AQA knowledge rows (G1)"]
    assert (g["whole"], g["part"], g["none"], g["no claims"]) == (296, 4, 1, 0)  # after G1.9i-j (3.6.2.2-3 in part by the Opus tie-break, F6 "always" against "usually"; 14 comparisons hedged at both ends); 297, 3, 1, 0 after G1.9l-a (3.1.5.1-6, DNA once doubted, whole on 3 of 3 Haiku draws: DNA and protein as rivals); 296, 4, 1, 0 after G1.9l (3.1.4.2-6, ideas about enzymes revised, whole on 3 of 3 draws: 2 revisions; no row is without a claim); 295, 4, 1, 1 after G1.9i-a (3.3.1-1 whole by the Opus tie-break: SA:V = SA / V and a cube's 6 / L); 294, 5, 1, 1 after G1.13v (3.2.1.1-1 in part on 3 of 3 Haiku draws, as on the old wording; Opus whole); 295, 4, 1, 1 after G1.13t, u (claims for the facts lost in G1.13s: 3.3.4.1-7, 3.4.2-2, 3.4.2-7, 3.8.4.3-2 whole again); 291, 8, 1, 1 after G1.13s (closure rebuilt on the pinned releases, 15 rows re-judged: 3.3.4.1-7, 3.4.2-2, 3.4.2-7, 3.8.4.3-2 in part); 295, 4, 1, 1 after G1.13p (3.6.2.1-1 whole: F1 reworded to the somatic case, one claim added); 294, 5, 1, 1 after G1.13n, o (3.1.4.2-4, 3.6.1.2-1, 3.6.4.3-3, 3.8.4.3-2 whole; 3.6.2.1-1 and 3.8.2.3-1 now in part); 292, 7, 1, 1 after G1.4c (3.1.2-4, 3.1.2-8, 3.1.3-6, 3.1.4.1-6 whole); 288, 11, 1, 1 after G1.13f, h (3.6 and 3.8's heading rows pinned and claims written to their facts: 38 of 41 whole); 259, 23, 6, 13 after G1.13k (claims written to the pinned facts of 3.4, 3.5 and 3.7: all 27 heading rows whole; 3.2.3-6, 3.2.4-2, -9, -13 whole); 229, 37, 17, 18 after G1.13j (claims written to the pinned facts of 3.2 and 3.3: 34 of their 41 heading rows whole); 195, 40, 41, 25 after G1.13d, e, g (3.4, 3.5, 3.7 heading rows judged fact by fact: 7 whole rows lost, all headings); 202, 38, 33, 28 after G1.13b, c (3.2 and 3.3 heading rows judged fact by fact: 8 whole rows lost, all headings); 210, 50, 10, 31 after G1.12l (claims for the T and B cell responses: 3.2.4-4, 3.2.4-7 and 3.2.4-5, antigen-presenting cells, whole); 207, 51, 11, 32 after G1.12k (claims for 4 heading rows Opus found short and the 3 tie-break rows not whole: all 7 whole); 201, 57, 11, 32 after G1.12j (claims for what Opus found missing on 9 margin rows: all 9 whole, 3.2.4-11 and 3.6.4.2-7 not at all to in part); 192, 63, 14, 32 after G1.12h (Opus settles the 16 rows whose 3 draws split on whole; 10 moved); 199, 57, 13, 32 after G1.12f (3 judge draws a row, voted; 5 rows moved); 197, 58, 14, 32 after G1.12d (steady selector: G1.9m rerun from G1.11e's choices); 194, 62, 13, 32 after G1.9m (PCR; 3 rows lost to selector noise); 197, 58, 14, 32 after G1.11e (Kimball selectable); 197, 57, 13, 34 after G1.4b (3.1's plain rows); 195 after G1.9g, 165 after G1.9f, 146 after G1.9e, 133 after G1.9d, 112 after G1.9b, 102 after G1.9c, 61 after G1.9a, 38 after G1.4


def test_select_prompt_changes_bump_the_version() -> None:
    import hashlib
    import json

    text = select_claims.SYSTEM_PROMPT + json.dumps(select_claims.SCHEMA, sort_keys=True)
    assert select_claims.PROMPT_VERSION == "g1-select-v1"
    assert hashlib.sha256(text.encode()).hexdigest() == "b75a05785266248278ccfec16768bbc446e0d91f56f6d2e628b264084a5aeac8"


# Claims written per row (task G1.4)


# Heading rows given claims for what Opus found missing on the margin rows (G1.12j); 3.1's two are pinned rows.
# G1.12k: 4 more heading rows Opus found short, and the 3 tie-break rows that were not whole.
MARGIN_HEADINGS = {"3.2.4-8", "3.2.4-9", "3.3.1-3", "3.4.3-6", "3.6.1.2-1", "3.6.4.2-1", "3.6.4.2-2",
                   "3.2.4-11", "3.6.4.2-7", "3.4.3-5", "3.6.4.1-3", "3.4.2-2", "3.4.3-8", "3.6.2.1-1",
                   "3.2.4-4", "3.2.4-5", "3.2.4-7"}  # G1.12l: the T and B cell responses, and antigen-presenting cells


def _margin(section: str) -> set[str]:
    return {r for r in MARGIN_HEADINGS if r.startswith(section + ".")}


def test_written_claims_are_emitted_compiled_and_mapped() -> None:
    from scripts.alevel import emit_written

    files = emit_written.render()
    assert all(p.read_text(encoding="utf-8") == text for p, text in files.items()), "rerun emit_written.py"
    st = readback.statements()
    spec = {r.key: r for r in judge.load_rows()}
    claims = emit_written.load_claims()
    assert len({c["id"] for c in claims}) == len(claims)
    for c in claims:
        assert st[c["id"]].compiled, c["id"]
        assert all(("AQA", row) in spec for row in c["rows"]), c["id"]
    # Section 3.1: every knowledge row has written claims (the history of ideas about enzymes since G1.9l).
    rows = [r for r in spec.values() if r.board == "AQA" and r.spec_id.startswith("3.1.") and r.kind in judge.KNOWLEDGE_KINDS]
    assert [r.spec_id for r in rows if r.key not in judge.load_written()] == []
    # Section 3.2 (G1.9a): every plain row has written claims; the heading rows wait for their required facts.
    rows = [r for r in spec.values() if r.board == "AQA" and r.spec_id.startswith("3.2.") and r.kind in judge.KNOWLEDGE_KINDS]
    plain = [r.spec_id for r in rows if not facts.is_heading(*r.key, r.paraphrase)]
    pinned = {r.spec_id for r in rows if r.facts}  # G1.13j: every pinned heading row has claims written to its facts
    assert len(plain) == 21 and len(pinned) == 20 and _margin("3.2") <= pinned
    assert {r for f in claims if f["file"] == "aqa-3.2" for r in f["rows"]} == {*plain, *pinned, "3.4.3-6", "3.3.3-3", "3.3.4.1-7", "3.3.4.2-1", "3.8.2.2-4", "3.8.2.3-2"}  # tumour claims of 3.2.2-9 serve 3.8.2.2-4 and 3.8.2.3-2 (G1.13h); mitosis claims of 3.2.2-4 serve 3.4.3-6 too; membrane transport claims serve 3 rows of 3.3
    # Section 3.3 (G1.9b): the same; only 5 of its 26 knowledge rows are plain.
    rows = [r for r in spec.values() if r.board == "AQA" and r.spec_id.startswith("3.3.") and r.kind in judge.KNOWLEDGE_KINDS]
    plain = [r.spec_id for r in rows if not facts.is_heading(*r.key, r.paraphrase)]
    pinned = {r.spec_id for r in rows if r.facts}
    assert len(plain) == 5 and len(pinned) == 21 and _margin("3.3") <= pinned
    assert {r for f in claims if f["file"] == "aqa-3.3" for r in f["rows"]} == {*plain, *pinned} - {"3.3.2-10"}  # correlation and cause: no claim form (G1.13j)
    # Section 3.6 (G1.9e): the same; 14 of its 42 knowledge rows are plain.
    rows = [r for r in spec.values() if r.board == "AQA" and r.spec_id.startswith("3.6.") and r.kind in judge.KNOWLEDGE_KINDS]
    plain = [r.spec_id for r in rows if not facts.is_heading(*r.key, r.paraphrase)]
    pinned = {r.spec_id for r in rows if r.facts}  # G1.13f: every pinned heading row has claims written to its facts
    assert len(plain) == 14 and len(pinned) == 28 and _margin("3.6") <= pinned
    assert {r for f in claims if f["file"] == "aqa-3.6" for r in f["rows"]} == {*plain, *pinned}
    # Section 3.7 (G1.9f): the same; 19 of its 31 knowledge rows are plain.
    rows = [r for r in spec.values() if r.board == "AQA" and r.spec_id.startswith("3.7.") and r.kind in judge.KNOWLEDGE_KINDS]
    plain = [r.spec_id for r in rows if not facts.is_heading(*r.key, r.paraphrase)]
    pinned = {r.spec_id for r in rows if r.facts}  # G1.13k: every pinned heading row has claims written to its facts
    assert len(plain) == 19 and len(pinned) == 12
    assert {r for f in claims if f["file"] == "aqa-3.7" for r in f["rows"]} == {*plain, *pinned, "3.4.4-3", "3.4.4-10"}  # selection claims serve 3.4.4 too (G1.13k)
    # Section 3.8 (G1.9g): the same; 25 of its 38 knowledge rows are plain. One heading row has claims too: 3.8.4.1-4,
    # the principles of PCR (G1.9m), which has no pinned facts, so it is judged as a plain row.
    rows = [r for r in spec.values() if r.board == "AQA" and r.spec_id.startswith("3.8.") and r.kind in judge.KNOWLEDGE_KINDS]
    plain = [r.spec_id for r in rows if not facts.is_heading(*r.key, r.paraphrase)]
    pinned = {r.spec_id for r in rows if r.facts}  # G1.13h: 3.8.4.1-4 (PCR) is pinned now, with the other 12
    assert len(plain) == 25 and len(pinned) == 13
    assert {r for f in claims if f["file"] == "aqa-3.8" for r in f["rows"]} == {*plain, *pinned}
    # Section 3.4 (G1.9c): the same.
    rows = [r for r in spec.values() if r.board == "AQA" and r.spec_id.startswith("3.4.") and r.kind in judge.KNOWLEDGE_KINDS]
    plain = [r.spec_id for r in rows if not facts.is_heading(*r.key, r.paraphrase)]
    pinned = {r.spec_id for r in rows if r.facts}
    assert len(plain) == 34 and len(pinned) == 10 and _margin("3.4") <= pinned
    assert {r for f in claims if f["file"] == "aqa-3.4" for r in f["rows"]} == {*plain, *pinned, "3.2.1.1-1", "3.7.3-4", "3.7.3-9", "3.7.3-11", "3.7.3-12", "3.7.4-10"}  # the nuclear DNA claims of 3.4.1-2 serve 3.2.1.1-1 too (G1.13j); mutation and selection claims serve 3.7.3 and 3.7.4 (G1.13k)
    # Section 3.5 (G1.9d): the same; 21 of its 26 knowledge rows are plain.
    rows = [r for r in spec.values() if r.board == "AQA" and r.spec_id.startswith("3.5.") and r.kind in judge.KNOWLEDGE_KINDS]
    plain = [r.spec_id for r in rows if not facts.is_heading(*r.key, r.paraphrase)]
    pinned = {r.spec_id for r in rows if r.facts}
    assert len(plain) == 21 and len(pinned) == 5 and {r for f in claims if f["file"] == "aqa-3.5" for r in f["rows"]} == {*plain, *pinned}


def test_local_terms_name_things_not_facts() -> None:
    """A `BLN:` label is a noun phrase, as an ontology term would be: no sentence, no "so" or "because"."""
    from scripts.alevel import emit_written

    ents = emit_written.read_tsv(emit_written.ENTITIES_TSV)
    assert sum(e["curie"].startswith("BLN:") for e in ents) == 2159 and len(ents) == 2850  # G1.9i-c: small cell and small ratio of surface area to volume. 2157 and 2848 after G1.9j-a: family to domain as local taxa, the 8 TAXRANK ranks dropped. 2151 and 2850 after G1.9l: polymer built from only four kinds of monomer. 2150 and 2849 after G1.9j: genus (a taxon). 2149 and 2848 after G1.9i-a: 4 cube quantities (side length, surface area, volume, ratio). 2145 and 2844 after G1.13v: somatic cell and mitotic chromosome decondensation local (CL and GO retired them), animal cell now cell in Metazoa. 2143 and 2845 after G1.13t, u: VNTR, near every cell, unreturned tissue fluid, codon lookup. 2139 and 2841 after G1.13o: somatic motor neurone. G1.4c: 14 new local terms. G1.13f, h: 767 new terms (661 local). 1463 and 2059 before. review of PR 110: the duplicate saprobionts alias dropped. G1.13k: 432 new terms (409 local); 1055 and 1628 before; 1054 and 1627 before the constant region of one class (review of PR 109); 605 and 1032 before G1.13j; 596 and 1009 before G1.12l; 579 and 968 before G1.12k
    for e in ents:
        assert not e["label"].endswith(".") and len(e["label"].split()) <= 12, e
        assert not re.search(r"\b(is|are|has|have|because|so that|therefore|which)\b", e["label"]), e


def test_refinement_reads_back() -> None:
    src = ".rel Rel.isA (e_CL_0000000.refine Rel.partOf e_CL_0000000) e_CHEBI_15377"
    assert readback.render_claim(readback.parse(src)) == "cell (part of cell) is a water"


def test_second_judge_on_the_written_sections() -> None:
    """Opus as a second judge. Section 3.1 (G1.4): 39 whole against Haiku's 37, the same verdict on 44 of 52, on
    G1.4's run; the G1.9d rerun re-judged the 16 rows whose claims had changed since: 42 whole, Haiku 40, the same
    verdict on 44 of 52; after the G1.9e rerun (14 re-judged) 44 whole, Haiku 41, the same verdict on 45. Section 3.2
    (G1.9a), current inputs: 21 whole, Haiku 21; the same verdict on all 35 judgeable rows (the history-of-science row
    3.2.1.3-5 moves between whole and in part for Opus from run to run; the heading row 3.2.3-6 was whole for Haiku
    before G1.9e). The G1.9c, G1.9b, G1.9d and G1.9e reruns re-judged the 16, 11, 6 and 4 rows whose claims changed."""
    rows = {r.key: r for r in judge.load_rows()}
    opus31 = judge.load_verdicts(judge.JUDGE_DIR / "written-3.1-opus.tsv")
    assert len(opus31) == 53 and all(v["input_sha256"] == judge.input_sha256(rows[k]) for k, v in opus31.items())
    assert sum(v["verdict"] == "yes" for v in opus31.values()) == 51  # G1.9l: 3.1.4.2-6 whole (2 revisions), 3.1.5.1-6 still in part; 50 after G1.4c: 3.1.2-4, -8, 3.1.3-6, 3.1.4.1-6, 3.1.4.2-4 whole; 43 before G1.12j (3.1.4.1-7, -9 whole); 45 before the G1.11e rerun (12 re-judged), 46 before the G1.4b rerun (7 re-judged), 42 before G1.9g's (16)
    opus = judge.load_verdicts(judge.JUDGE_DIR / "written-3.2-opus.tsv")
    haiku = judge.load_verdicts(g1.VERDICTS_TSV)
    # After the G1.11e rerun (Kimball selectable; 14 re-judged): 3.2.4-12 gained a claim, 3.2.1.3-5 whole again for Opus.
    # G1.12l: 3.2.4-5 (antigen-presenting cells) gained claims, 38 judgeable rows.
    # G1.13b: 3.2's heading rows judged fact by fact; 3.2.1.3-1 and 3.2.4-13 gained claims, 40 judgeable rows.
    # G1.13j: claims written to every pinned fact; 3.2.1.1-3 gained claims, 41 judgeable rows.
    assert len(opus) == 41 and all(v["input_sha256"] == judge.input_sha256(rows[k]) for k, v in opus.items())
    # After the G1.4b rerun 3.2.1.3-5 is in part for Opus again (a cached verdict for the same input): Opus 20.
    assert sum(v["verdict"] == "yes" for v in opus.values()) == 38  # G1.13k: 38 of 41 (3.2.1.3-1, 3.2.3-2, 3.2.4-11 in part); G1.13j: 34 of 41 (3.2.1.3-1, 3.2.3-2, 3.2.3-6, 3.2.4-2, -9, -11, -13 in part); G1.13b: 21 plain rows and 3.2.4-8 (Haiku in part); 27 before; G1.12l: 3.2.4-4, -5, -7 whole; 24 before; 23 before G1.12k (3.2.4-11 whole); 21 before G1.12j (3.2.4-8, -9 whole)
    assert sum(haiku[k]["verdict"] == "yes" for k in opus) == 40  # G1.13v: all but 3.2.1.1-1 (Haiku in part on the hedges; Opus whole). G1.13k: all 41; G1.13j: all but 3.2.3-6, 3.2.4-13 (Opus tie-break in part), 3.2.4-2 and -9; G1.13b: the 21 plain rows; 27 before; G1.12l: 3.2.4-4, -5, -7 whole on all 3 draws; 24 after G1.12k: 3.2.4-11 whole by the tie-break; 23 after G1.12j: 3.2.4-8, -9 whole on all 3 draws; 21 after G1.12h: 3.2.4-8, -9 in part by the Opus tie-break; 23 after G1.12f, 21 before G1.12f's vote (3.2.4-8, -9 whole 2 of 3)
    assert sum(haiku[k]["verdict"] == v["verdict"] for k, v in opus.items()) == 37  # G1.13v: and 3.2.1.1-1 (Haiku in part, Opus whole). G1.13k: 3.2.1.3-1, 3.2.3-2, 3.2.4-11 whole for Haiku, in part for Opus; G1.13j: 3.2.1.3-1, 3.2.3-2, 3.2.4-11 whole for Haiku, in part for Opus; G1.13b: 3.2.3-6, 3.2.4-2 (Haiku in part, Opus no), 3.2.4-8 differ; 38 before; G1.12l: all 38 agree (3.2.4-4, -5, -7 whole for both); 36 after G1.12k: 3.2.4-11 agrees, 3.2.4-4 now differs (Haiku not at all, Opus in part); G1.12j: 3.2.4-11 gained a claim (Haiku in part, Opus not at all); 37 after G1.12h; 35 after G1.12f, 37 before G1.12f, 34 before G1.11e, 35 before G1.4b, 36 before G1.9g
    # Section 3.4 (G1.9c), selector and judges run through C13's subagent route (model "<m> (agent)"): Opus 35 whole
    # of 42 judgeable rows (all 34 plain rows), Haiku 36; the same verdict on 40 of 42. After the G1.9b selector rerun
    # (10 rows re-judged): Opus 36, Haiku 37, the same verdict on 40. After the G1.9d rerun (7 rows re-judged; the
    # heading row 3.4.5-5 lost its claims): 41 judgeable rows, Opus 36, Haiku 38, the same verdict on 39.
    opus34 = judge.load_verdicts(judge.JUDGE_DIR / "written-3.4-opus.tsv")
    # After the G1.11e rerun (3 re-judged): 3.4.4-8 gained claims (both in part), 43 judgeable rows.
    assert len(opus34) == 44 and all(v["input_sha256"] == judge.input_sha256(rows[k]) for k, v in opus34.items())
    # After the G1.9g rerun (13 re-judged): Opus 35, Haiku 39, the same on 38.
    assert sum(v["verdict"] == "yes" for v in opus34.values()) == 43  # G1.13t, u: 3.4.2-2, 3.4.2-7 whole again. 41 after G1.13s: 3.4.2-2, 3.4.2-7 in part; G1.13k: all but 3.4.3-6 (in part); G1.13d: 3.4.2-2, 3.4.3-5, -6, -8, 3.4.4-3 judged fact by fact; 39 before; 36 before G1.12k (3.4.2-2, 3.4.3-5, -8 whole); 35 before G1.12j (3.4.3-6 whole)
    assert sum(haiku[k]["verdict"] == "yes" for k in opus34) == 44  # G1.13t, u: 3.4.2-2 (Opus tie-break), 3.4.2-7 whole again. 42 after G1.13s: 3.4.2-2, 3.4.2-7 in part; G1.13k: all 44; G1.13d: 34 plain rows and 3.4.3-6 (Opus in part); 40 before; G1.12k: 3.4.2-2, 3.4.3-8 whole on all 3 draws; 38 after G1.12j: 3.4.3-6 whole on all 3 draws; 37 after G1.12h: 3.4.3-6 in part by the tie-break; 38 after G1.12f, 39 before G1.12f's vote (3.4.2-2 in part 2 of 3)
    assert sum(haiku[k]["verdict"] == v["verdict"] for k, v in opus34.items()) == 43  # G1.13k: 3.4.3-6 differs; G1.13d: 3.4.2-7, 3.4.3-6, -7, 3.4.5-5 differ; 41 before; 40 before G1.12k; 39 before G1.12h, 38 before G1.12f
    # Section 3.3 (G1.9b): all 5 plain rows whole for both judges; of 19 judgeable rows Opus 6 whole, Haiku 7 (the
    # heading row 3.3.2-4); the same verdict on 15 of 19, 14 after the G1.9d rerun (10 rows re-judged).
    plain33 = {"3.3.1-2", "3.3.3-1", "3.3.3-2", "3.3.4.1-1", "3.3.4.1-3"}
    opus33 = judge.load_verdicts(judge.JUDGE_DIR / "written-3.3-opus.tsv")
    assert len(opus33) == 26 and all(v["input_sha256"] == judge.input_sha256(rows[k]) for k, v in opus33.items())
    assert all(opus33[("AQA", r)]["verdict"] == haiku[("AQA", r)]["verdict"] == "yes" for r in plain33)
    assert sum(v["verdict"] == "yes" for v in opus33.values()) == 21  # G1.9i-a: 3.3.1-1 whole. 20 after G1.13j: claims written to 3.3's facts, 26 judgeable rows; 5 after G1.13c: the 5 plain rows (3.3.1-3, 3.3.2-4 judged fact by fact); 7 before; 6 before G1.12j (3.3.1-3 whole)
    assert sum(haiku[k]["verdict"] == "yes" for k in opus33) == 24  # G1.9i-a: 3.3.1-1 whole (Opus tie-break). 23 after G1.13u: 3.3.4.1-7 whole again (Opus tie-break). 22 after G1.13s: 3.3.4.1-7 in part for Haiku only; G1.13j; 5 after G1.13c; 7 before; G1.12j: 3.3.1-3; 6 after G1.11e, 7 before G1.11e (3.3.2-4 in part again)
    assert sum(haiku[k]["verdict"] == v["verdict"] for k, v in opus33.items()) == 23  # G1.13u: 3.3.4.1-7 whole for both again. 22 after G1.13s: 3.3.4.1-7 differs (Haiku in part); G1.13j: 3.3.4.1-11, 3.3.4.2-3, 3.3.4.2-4 whole for Haiku, in part for Opus; 18 after G1.13c: 3.3.1-1, 3.3.2-4 differ (Haiku no, Opus in part); 16 before; 15 before G1.12h (3.3.1-3 not at all by the tie-break); 13 before G1.11e, 14 before the G1.9g rerun (2 re-judged)
    # Section 3.5 (G1.9d): all 21 plain rows whole for both judges, after one round of fixes; the two heading rows
    # judged as plain (3.5.1-4, 3.5.4-4) are not, for either. After the G1.9e rerun (8 rows re-judged): 3.5.3-5 (NPP = GPP - R) is in part for both, which say the subtraction is never stated; it gained one claim
    # from the selector and the core cannot state a difference of quantities.
    opus35 = judge.load_verdicts(judge.JUDGE_DIR / "written-3.5-opus.tsv")
    # After the G1.9g rerun (6 re-judged; two heading rows gained claims): 24 judgeable rows, Opus 21, the same on 23.
    assert len(opus35) == 26 and all(v["input_sha256"] == judge.input_sha256(rows[k]) for k, v in opus35.items())
    assert sum(v["verdict"] == "yes" for v in opus35.values()) == 26  # G1.13k: all 5 heading rows whole; 21 before
    assert sum(haiku[k]["verdict"] == v["verdict"] for k, v in opus35.items()) == 26  # G1.13k: all 26 whole for both; G1.13e: all 4 heading rows with claims not at all for both; 23 before; after G1.12f's vote (3.5.4-5 Haiku in part 2 of 3); 24 after G1.12d, 23 after G1.9m (3.5.4-5 Haiku in part; not at all again after G1.12d), 24 before G1.9m (3.5.4-5: Haiku in part, Opus not at all), 23 before G1.11e
    # Section 3.6 (G1.9e): all 14 plain rows whole for both judges; of 33 judgeable rows Opus 14 whole, Haiku 16 (the
    # heading rows 3.6.4.1-2 and 3.6.4.2-1, whole for Haiku before G1.9e); the same verdict on 30 of 33.
    plain36 = {"3.6.1.1-1", "3.6.1.1-2", "3.6.1.1-4", "3.6.1.2-3", "3.6.2.1-3", "3.6.2.1-6", "3.6.3-1", "3.6.4.1-1",
               "3.6.4.1-4", "3.6.4.1-5", "3.6.4.2-3", "3.6.4.2-4", "3.6.4.2-5", "3.6.4.3-1"}
    opus36 = judge.load_verdicts(judge.JUDGE_DIR / "written-3.6-opus.tsv")
    assert len(opus36) == 42  # G1.13f: every one of the 28 heading rows has claims; 35 before; 34 before G1.4b (3.6.2.2-2 gained a claim: Opus no, Haiku in part)
    assert all(v["input_sha256"] == judge.input_sha256(rows[k]) for k, v in opus36.items())
    assert all(opus36[("AQA", r)]["verdict"] == haiku[("AQA", r)]["verdict"] == "yes" for r in plain36)
    assert sum(v["verdict"] == "yes" for v in opus36.values()) == 41  # G1.9i-j: 3.6.2.2-3 in part (F6, "always" against "usually"; the cached tie-break answer). 42 after G1.13n: all whole after the facts were reworded; 40 before. G1.13f: 3.6.2.2-1 (mitochondria only in some knobs) and 3.6.4.3-3 (collecting duct not part of the nephron) in part; 21 before. G1.12k: 3.6.2.1-1, 3.6.4.1-3, 3.6.4.2-7 whole; 18 after G1.12j: 3.6.1.2-1, 3.6.4.2-1, -2 whole; 15 after G1.12d, 14 after G1.9m, 15 again after G1.12d (G1.11e's choices); 15 before G1.9m (3.6.4.1-2 in part again for Opus), 14 before G1.11e
    assert sum(haiku[k]["verdict"] == "yes" for k in opus36) == 41  # G1.9i-j: 3.6.2.2-3 in part (the Opus tie-break settles its split draws). 42 after G1.13p: 3.6.2.1-1 whole, 3 of 3 draws. 41 after G1.13n, o: 3.6.2.1-1 in part (F1, CNS to effector, holds for somatic motor neurones only). G1.13f: 3.6.1.2-1 and 3.6.4.3-3 in part; 21 before. G1.12k: the same 3 rows, all 3 draws whole; 18 after G1.12j: the same 3 rows, all 3 draws whole; 15 after G1.12h: 3.6.1.2-1, 3.6.4.2-1, -2 in part by the tie-break; 18 after G1.12f's vote (3.6.1.2-1 whole 2 of 3); 17 before; 16 after G1.9m (3.6.4.2-2 in part, selector noise), 17 again after G1.12d, 16 before the G1.9g rerun (7 re-judged)
    assert sum(haiku[k]["verdict"] == v["verdict"] for k, v in opus36.items()) == 42  # G1.13p: the judges agree on every row of 3.6. 41 after G1.13n, o: 3.6.2.1-1 differs (Haiku in part, Opus whole). G1.13f: 3.6.1.2-1 (Haiku in part, Opus whole) and 3.6.2.2-1 (Haiku whole, Opus in part) differ; 34 after G1.12k (3.6.4.2-7: in part and not at all before); 33 after G1.12h; 30 after G1.12f, 31 before G1.12f, 29 before G1.11e, 31 before
    # Section 3.7 (G1.9f): all 19 plain rows whole for both judges, after one fix (3.7.4-3: competition and predation
    # change the carrying capacity, not only population size); of 26 judgeable rows Opus 21, Haiku 21, the same on 25.
    opus37 = judge.load_verdicts(judge.JUDGE_DIR / "written-3.7-opus.tsv")
    plain37 = {"3.7.1-1", "3.7.1-2", "3.7.1-3", "3.7.1-4", "3.7.1-5", "3.7.2-1", "3.7.2-2", "3.7.3-1", "3.7.3-2", "3.7.3-3",
               "3.7.3-5", "3.7.3-6", "3.7.4-1", "3.7.4-2", "3.7.4-3", "3.7.4-5", "3.7.4-7", "3.7.4-8", "3.7.4-9"}
    assert len(plain37) == 19 and len(opus37) == 31  # 27 before G1.13k
    assert all(v["input_sha256"] == judge.input_sha256(rows[k]) for k, v in opus37.items())
    assert all(opus37[("AQA", r)]["verdict"] == haiku[("AQA", r)]["verdict"] == "yes" for r in plain37)
    assert sum(v["verdict"] == "yes" for v in opus37.values()) == 31  # G1.13k: all 12 heading rows whole too; G1.13g: the 19 plain rows; 21 before
    assert sum(haiku[k]["verdict"] == "yes" for k in opus37) == 31  # G1.13k; G1.13g; 21 before
    assert sum(haiku[k]["verdict"] == v["verdict"] for k, v in opus37.items()) == 31  # G1.13k: all 31 whole for both; G1.13g: 3.7.4-6 differs (Haiku in part, Opus no); 25 before
    # Section 3.8 (G1.9g): all 25 plain rows whole for both judges at the first reading; of 33 judgeable rows Opus 27,
    # Haiku 27 (the heading rows 3.8.2.1-6, unipotent cells and cardiomyocytes, and 3.8.2.2-2, epigenetic control),
    # the same on 32 (3.8.2.3-2, tumours: Haiku in part, Opus not at all). The heading row 3.8.4.2-3 lost its claims on
    # the last selector rerun; its Opus verdict was dropped by hand.
    opus38 = judge.load_verdicts(judge.JUDGE_DIR / "written-3.8-opus.tsv")
    plain38 = {"3.8.1-1", "3.8.1-2", "3.8.1-3", "3.8.1-4", "3.8.2.1-1", "3.8.2.1-2", "3.8.2.1-3", "3.8.2.1-4", "3.8.2.1-5",
               "3.8.2.1-7", "3.8.2.2-1", "3.8.2.2-3", "3.8.2.2-5", "3.8.3-1", "3.8.3-2", "3.8.3-3", "3.8.3-4", "3.8.4.1-1",
               "3.8.4.1-2", "3.8.4.1-3", "3.8.4.1-5", "3.8.4.1-6", "3.8.4.1-7", "3.8.4.1-8", "3.8.4.3-1"}
    assert len(plain38) == 25 and len(opus38) == 38  # G1.13h: all 13 heading rows have claims; 33 before
    assert all(v["input_sha256"] == judge.input_sha256(rows[k]) for k, v in opus38.items())
    assert all(opus38[("AQA", r)]["verdict"] == haiku[("AQA", r)]["verdict"] == "yes" for r in plain38)
    assert sum(v["verdict"] == "yes" for v in opus38.values()) == 38  # G1.13n: all whole after the facts were reworded. G1.13h: 3.8.2.3-1 (capsule as cause) and 3.8.4.3-2 in part; 27 before; 26 before G1.9m (3.8.4.1-4, PCR); 27 before G1.11e (3.8.2.2-2 lost claims: no)
    assert sum(haiku[k]["verdict"] == "yes" for k in opus38) == 37  # G1.13t: 3.8.4.3-2 whole again (a VNTR term, minisatellite is a VNTR). 36 after G1.13s: 3.8.4.3-2 in part (F1: "minisatellite" no longer reads as VNTR); G1.13n: 3.8.2.3-1 in part (F7, treatments "in some cases"), 3.8.4.3-2 whole. G1.13h: 3.8.4.3-2 in part (F7, every band matches a parent's); 27 before
    assert sum(haiku[k]["verdict"] == v["verdict"] for k, v in opus38.items()) == 37  # G1.13t: 3.8.4.3-2 whole for both again. 36 after G1.13s: 3.8.4.3-2 differs; G1.13n: 3.8.2.3-1 differs (Haiku in part, Opus whole). G1.13h: 3.8.2.3-1 differs (Haiku whole, Opus in part); 31 before; 30 before G1.9m (3.8.4.1-4 whole for both), 31 before G1.11e, 32 before G1.4b (3.8.4.3-2: Opus no, Haiku in part)
