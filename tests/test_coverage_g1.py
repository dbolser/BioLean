"""Tests for the G1 read-back, judge records and coverage count (`scripts/coverage/`)."""
from __future__ import annotations

import collections
import re

import pytest

from scripts.coverage import g1, judge, readback


def test_every_textbook_statement_reads_back() -> None:
    st = readback.statements()
    assert len(st) == 1965  # 2,071 definitions; 106 ids restated in round 3 replace round 2's
    assert all(s.compiled for s in st.values())
    for sid in st:
        text = readback.readback(sid)
        assert text and not re.search(r"\be_[A-Z]", text) and "⟨" not in text, (sid, text)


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
    ],
)  # fmt: skip
def test_render_forms(src: str, expected: str) -> None:
    assert readback.render_claim(readback.parse(src)) == expected


def test_unknown_claim_form_raises() -> None:
    with pytest.raises(ValueError):
        readback.render_claim(readback.parse(".gradient e_CL_0000000"))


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


@pytest.mark.parametrize("name", ["sample50-opus", "sample50-sonnet", "sample50-haiku"])
def test_validation_sample_is_the_seeded_sample(name: str) -> None:
    rows = judge.load_rows()
    sample = judge.sample_rows(rows, 50)
    got = judge.load_verdicts(judge.JUDGE_DIR / f"{name}.tsv")
    assert [r.key for r in sample] == list(got)
    assert all(got[r.key]["input_sha256"] == judge.input_sha256(r) for r in sample)


def test_control_inputs_hold_only_the_paraphrase() -> None:
    row = judge.sample_rows(judge.load_rows(), 50)[0]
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
