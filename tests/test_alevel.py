"""Tests for A-level specification data, extraction helpers, and textbook claim mapping."""
from __future__ import annotations

import csv
import pathlib
import random
import re

import pytest

from scripts.alevel.extract_spec import SPEC_COLUMNS, VALID_KINDS, classify_kind, clean_whitespace, statement_sha256
from scripts.alevel.map_claims import extract_content_stems, normalize_bio_text

ROOT = pathlib.Path(__file__).resolve().parents[1]
SPEC_TSV = ROOT / "data/alevel/spec.tsv"
MAPPING_TSV = ROOT / "data/alevel/mapping.tsv"
SAMPLE_TSV = ROOT / "data/alevel/validation_sample_30.tsv"
VERBATIM_TSV = ROOT / "data/alevel/source/spec_verbatim.tsv"  # git-ignored, exact board wording
MAX_SHARED_WORDS = 7  # a committed paraphrase may share at most 7 consecutive words with the source


def _read_tsv(path: pathlib.Path) -> list[dict[str, str]]:
    with path.open(encoding="utf-8") as f:
        return list(csv.DictReader(f, delimiter="\t"))


def test_spec_tsv_schema_and_uniqueness() -> None:
    rows = _read_tsv(SPEC_TSV)
    assert len(rows) > 600
    assert list(rows[0].keys()) == SPEC_COLUMNS

    boards = {r["board"] for r in rows}
    assert boards == {"AQA", "OCR"}

    seen_keys: set[tuple[str, str]] = set()
    for r in rows:
        key = (r["board"], r["spec_id"])
        assert key not in seen_keys, f"Duplicate (board, spec_id): {key}"
        seen_keys.add(key)
        assert r["topic"].strip()
        assert len(r["paraphrase"].strip()) >= 10
        assert re.fullmatch(r"[0-9a-f]{64}", r["statement_sha256"])
        assert r["kind"] in VALID_KINDS

    # Check representative spec_ids from both boards
    assert ("AQA", "3.1.4.1-1") in seen_keys
    assert ("AQA", "RP 1") in seen_keys
    assert ("AQA", "MS 0.1") in seen_keys
    assert ("AQA", "AT a") in seen_keys
    assert ("AQA", "PS 1.1") in seen_keys
    assert ("OCR", "2.1.1(g)") in seen_keys
    assert ("OCR", "5.2.2(h)") in seen_keys
    assert ("OCR", "M0.1") in seen_keys


def test_extract_helpers_and_kind_classifier() -> None:
    assert clean_whitespace("enzyme- controlled  ( d )") == "enzyme-controlled (d)"
    # Our own example sentences, not specification text.
    assert classify_kind("Required practical 3: measure how temperature changes reaction rate.") == "skill/practical"
    assert classify_kind("The biuret test detects protein.") == "skill/practical"
    assert classify_kind("Apply the Hardy–Weinberg principle to work out allele frequencies") == "maths"
    assert classify_kind("Gross primary production (GPP) is the energy fixed by plants per unit area per year.") == "quantity"
    assert classify_kind("Two amino acids join in a condensation reaction that forms a peptide bond.") == "process"
    assert classify_kind("A polymer is built from many repeating monomer units.") == "fact"


def test_bio_normalization() -> None:
    norm = normalize_bio_text("Haemoglobin and neurones in the Krebs cycle produce reduced NAD across the cell-surface membrane.")
    stems = extract_content_stems(norm)
    assert "hemoglobin" in stems
    assert "neuron" in stems
    assert "citric" in norm
    assert "nadh" in stems
    assert "plasma" in stems


def test_mapping_tsv_integrity_and_compiled_ids() -> None:
    spec_rows = _read_tsv(SPEC_TSV)
    map_rows = _read_tsv(MAPPING_TSV)
    assert len(map_rows) == len(spec_rows)

    compiled_ids: set[str] = set()
    for folder in ("BioLean/Lib/TextbookClaimsR2", "BioLean/Lib/TextbookClaimsR3"):
        for p in (ROOT / folder).glob("*.lean"):
            compiled_ids.update(re.findall(r'id := "([^"]+)"', p.read_text(encoding="utf-8")))

    rank = {"not covered": 0, "partly": 1, "covered": 2}
    for sr, mr in zip(spec_rows, map_rows, strict=True):
        assert (mr["board"], mr["spec_id"]) == (sr["board"], sr["spec_id"])
        assert (mr["topic"], mr["kind"], mr["paraphrase"]) == (sr["topic"], sr["kind"], sr["paraphrase"])
        assert mr["status"] in rank
        assert mr["all_textbook_status"] in rank
        assert rank[mr["all_textbook_status"]] >= rank[mr["status"]]

        cids = [x for x in mr["matching_claim_ids"].split(";") if x]
        if mr["status"] == "not covered":
            assert cids == []
        else:
            assert len(cids) >= 1
            for cid in cids:
                assert cid in compiled_ids, f"Uncompiled claim ID {cid} in matching_claim_ids"


def test_validation_sample_reproducibility() -> None:
    map_rows = _read_tsv(MAPPING_TSV)
    sample_rows = _read_tsv(SAMPLE_TSV)
    assert len(sample_rows) == 30

    expected = random.Random(20261211).sample(map_rows, 30)
    for exp, got in zip(expected, sample_rows, strict=True):
        assert (got["board"], got["spec_id"]) == (exp["board"], exp["spec_id"])
        assert got["mapper_status"] == exp["status"]
        assert got["human_status"] in {"covered", "partly", "not covered"}
        assert got["agree"] == ("yes" if got["mapper_status"] == got["human_status"] else "no")

    exact_matches = sum(1 for r in sample_rows if r["agree"] == "yes")
    assert exact_matches == 25


def _words(text: str) -> list[str]:
    return re.findall(r"[a-z0-9]+", text.lower())


def _ngrams(text: str, n: int = MAX_SHARED_WORDS + 1) -> set[tuple[str, ...]]:
    w = _words(text)
    return {tuple(w[i : i + n]) for i in range(len(w) - n + 1)}


def test_ngrams() -> None:
    assert _ngrams("a b c", 2) == {("a", "b"), ("b", "c")}
    assert _ngrams("Cells, divide!", 2) == {("cells", "divide")}
    assert _ngrams("one two", 3) == set()


@pytest.mark.skipif(not VERBATIM_TSV.exists(), reason="exact specification text not downloaded (data/alevel/README.md)")
def test_no_committed_text_copies_the_specification() -> None:
    """Committed text must be our own words: no run of 8+ consecutive words from a board statement."""
    verbatim = {(r["board"], r["spec_id"]): r["statement"] for r in _read_tsv(VERBATIM_TSV)}
    spec_rows = _read_tsv(SPEC_TSV)
    assert set(verbatim) == {(r["board"], r["spec_id"]) for r in spec_rows}

    committed: list[tuple[str, str]] = []  # (where, text)
    for r in spec_rows:
        key = (r["board"], r["spec_id"])
        assert r["statement_sha256"] == statement_sha256(verbatim[key]), f"{key}: statement changed; rerun extract_spec.py"
        committed += [(f"spec.tsv {key} paraphrase", r["paraphrase"]), (f"spec.tsv {key} topic", r["topic"])]
    committed += [(f"mapping.tsv {r['board']} {r['spec_id']}", r["paraphrase"]) for r in _read_tsv(MAPPING_TSV)]
    for r in _read_tsv(SAMPLE_TSV):
        committed += [(f"validation sample {r['spec_id']} {col}", r[col]) for col in ("paraphrase", "note")]
    for p in sorted((ROOT / "data/alevel/judge").glob("*.tsv")):
        committed += [(f"{p.name} {r['spec_id']} reason", r["reason"]) for r in _read_tsv(p)]
    facts_tsv = ROOT / "data/alevel/required_facts.tsv"
    committed += [(f"required_facts.tsv {r['spec_id']} {r['fact_id']}", r["fact"]) for r in _read_tsv(facts_tsv)]
    for p in sorted((ROOT / "data/alevel/trials").glob("*.tsv")):  # model-written facts, notes, judge reasons
        committed += [(f"trials/{p.name} {r['spec_id']} {col}", r[col]) for r in _read_tsv(p)
                      for col in ("fact", "reason", "dropped", "note") if col in r]
    for p in sorted((ROOT / "data/alevel/written").glob("*.tsv")):  # hand-written claims and local term labels
        committed += [(f"written/{p.name} {col}", r[col]) for r in _read_tsv(p) for col in ("text", "label") if col in r]
    for doc in ("docs/alevel-baseline.md", "docs/g1-judge.md", "data/alevel/README.md", "CHANGELOG.md", "TODO.md"):
        committed.append((doc, (ROOT / doc).read_text(encoding="utf-8")))
    for p in sorted((ROOT / "changelog.d").glob("*.md")) + sorted((ROOT / "done.d").glob("*.md")):  # C19 fragments
        committed.append((f"{p.parent.name}/{p.name}", p.read_text(encoding="utf-8")))

    # Any committed text is checked against every statement, so a row quoted under the wrong id is caught too.
    # A statement shorter than the window (5 to 7 words) fails if it appears whole.
    source = {g: key for key, stmt in verbatim.items() for g in _ngrams(stmt)}
    source |= {tuple(_words(stmt)): key for key, stmt in verbatim.items() if 5 <= len(_words(stmt)) <= MAX_SHARED_WORDS}
    sizes = {len(g) for g in source}
    failures = sorted(
        {
            f"{where}: copies '{' '.join(g)}' from {source[g]}"
            for where, text in committed
            for n in sizes
            for g in _ngrams(text, n)
            if g in source
        }
    )
    assert not failures, "\n".join(failures)
