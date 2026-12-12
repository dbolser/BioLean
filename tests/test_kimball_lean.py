"""Kimball claims to Lean (task G1.11b): the term check, the screen before Lean, and the committed modules.
No network and no model is called."""
from __future__ import annotations

import json
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts/textbook"))
import kimball_lean as kl  # noqa: E402

TERMS = {
    "CHEBI:16199": {"curie": "CHEBI:16199", "status": "ok", "label": "urea", "go_namespace": "", "synonyms": "carbamide"},
    "GO:0019814": {"curie": "GO:0019814", "status": "ok", "label": "immunoglobulin complex", "go_namespace": "cellular_component",
                   "synonyms": "antibody"},
    "GO:0000001": {"curie": "GO:0000001", "status": "obsolete", "label": "old", "go_namespace": "", "synonyms": ""},
}  # fmt: skip


def rec(ctor: str = "effect", subject: str = "CHEBI:16199", label: str = "urea", **ctx) -> dict:
    m3 = {"ctor": ctor, "subject": subject, "object": "GO:0019814", "mediator": None, "sign": "neg", "target": "activity",
          "blocker": None, "context": {"taxon": None, "anatomy": None, "cellType": None, "component": None, "stage": None,
                                       "condition": None, **ctx},
          "terms": [{"curie": subject, "label": label}, {"curie": "GO:0019814", "label": "Antibodies"}]}  # fmt: skip
    return {"id": "kimball-1.1-s53-1", "bin": "now", "m3": m3}


def test_label_or_synonym_passes_ignoring_case_and_plural() -> None:
    assert kl.term_problem("GO:0019814", "Antibodies", TERMS) is None
    assert kl.term_problem("CHEBI:16199", "Carbamide", TERMS) is None


def test_made_up_or_obsolete_terms_fail() -> None:
    assert kl.term_problem("CHEBI:16199", "glucose", TERMS) == "label is not the term's label or synonym"
    assert kl.term_problem("GO:0000001", "old", TERMS) == "term obsolete"
    assert kl.term_problem("CHEBI:99", "x", TERMS) == "term not looked up"


def test_screen_keeps_checked_claims_with_ontology_labels() -> None:
    keep, why = kl.screen([rec(), rec(ctor="none"), rec(label="glucose")], TERMS)
    assert len(keep) == 1 and keep[0]["entities"][0] == {"text": "urea", "curie": "CHEBI:16199"}
    assert why == {"no statement: none given": 1, "CURIE dropped: label is not the term's label or synonym": 1}


def test_a_claim_needing_context_it_cannot_hold_is_dropped() -> None:
    r = rec()
    r["m3"]["blocker"] = "context_required"
    keep, why = kl.screen([r], TERMS)
    assert not keep and why == {"context the fields cannot hold": 1}


def test_context_terms_are_checked_too() -> None:
    _, why = kl.screen([rec(taxon="NCBITaxon:9606")], TERMS)
    assert why == {"CURIE dropped: term not looked up": 1}


def test_committed_modules_are_small_and_reference_known_entities() -> None:
    mods = sorted(kl.LEAN_DIR.glob("Unit*.lean"))
    assert mods
    names = set()
    for p in (kl.R2_ENTITIES, kl.R3_ENTITIES, kl.LEAN_DIR / "Entities.lean"):
        names |= set(re.findall(r"^def (e_\w+) :", p.read_text(encoding="utf-8"), re.M))
    for p in mods:
        txt = p.read_text(encoding="utf-8")
        assert txt.count(": Statement where") <= 5000  # docs/c1-scale-test.md
        assert set(re.findall(r"\be_[A-Za-z]+_\w+", txt)) <= names, p


def test_every_module_is_a_default_build_root() -> None:
    from scripts.coverage import readback

    roots = readback.default_roots()
    for p in kl.LEAN_DIR.glob("*.lean"):
        assert f"BioLean.Lib.TextbookClaimsKimball.{p.stem}" in roots


def test_structured_records_keep_the_bulk_record() -> None:
    for p in sorted(kl.OUT.glob("unit-*.json")):
        for r in json.loads(p.read_text(encoding="utf-8")):
            assert r["bin"] in kl.BINS and r["source"] and r["licence"] == "CC BY 3.0"


def test_statements_the_read_back_check_marks_unsound_are_dropped() -> None:
    keep, why = kl.screen([rec()], TERMS, unsound={"kimball-1.1-s53-1": "agent changed"})
    assert not keep and why == {"read-back check: not implied by the sentence": 1}


def test_every_compiled_statement_has_a_fresh_sound_check() -> None:
    sys.path.insert(0, str(ROOT / "scripts/coverage"))
    import readback as rb

    src = {r["id"]: r for recs in kl.structured().values() for r in recs}
    checked = kl.load_check()
    for i, s in rb.statements().items():
        if i.startswith("kimball-"):
            assert checked[i]["verdict"] == "sound", i
            assert checked[i]["input_sha256"] == kl.check_sha(kl.check_input(src[i]["source"], rb.readback(i))), i


def test_a_changed_bulk_record_is_structured_again() -> None:
    bulk_rec = {"id": "kimball-1.1-s53-1", "source": "Urea blocks antibodies.", "bin": "now"}
    done = {**bulk_rec, "m3": rec()["m3"], "m3_prompt_version": kl.PROMPT_VERSION}
    assert not kl.needs_structure(bulk_rec, done)
    assert kl.needs_structure({**bulk_rec, "source": "Urea does not block antibodies."}, done)
    assert kl.needs_structure(bulk_rec, None)


def test_a_rejection_lapses_when_its_record_is_corrected(tmp_path, monkeypatch) -> None:
    r = {**rec(), "source": "Urea blocks antibodies."}
    monkeypatch.setattr(kl, "CHECK_TSV", tmp_path / "check.tsv")
    kl.CHECK_TSV.write_text("\t".join(kl.CHECK_COLUMNS) + "\n" + "\t".join(
        [r["id"], "x", "unsound", "agent changed", "m", kl.record_sha(r)]) + "\n", encoding="utf-8")  # fmt: skip
    assert kl.unsound_ids({r["id"]: r}) == {r["id"]: "agent changed"}
    fixed = {**r, "m3": {**r["m3"], "sign": "pos"}}
    assert kl.unsound_ids({r["id"]: fixed}) == {}


def test_a_batch_answer_missing_a_verdict_is_reported() -> None:
    ids = ["kimball-1.1-s53-1", "kimball-1.1-s54-1"]
    src = {i: {**rec(), "id": i, "source": "s"} for i in ids}
    inputs = {i: "Sentence: s\nStatement: t" for i in ids}
    saved: dict = {}
    missing = kl.apply_verdicts(ids, [{"n": 1, "verdict": "sound", "reason": "ok"}], inputs, src, saved, "m")
    assert missing == ["kimball-1.1-s54-1"] and list(saved) == ["kimball-1.1-s53-1"]
    assert saved["kimball-1.1-s53-1"]["record_sha256"] == kl.record_sha(src["kimball-1.1-s53-1"])


def test_every_structured_unit_has_a_module_and_a_build_root() -> None:
    from scripts.coverage import readback

    roots = readback.default_roots()
    for u in kl.structured():
        assert (kl.LEAN_DIR / f"Unit{u}.lean").exists(), u
        assert f"BioLean.Lib.TextbookClaimsKimball.Unit{u}" in roots, u


def test_every_check_row_records_what_it_judged() -> None:
    recs = {r["id"]: r for rs in kl.structured().values() for r in rs}
    for i, row in kl.load_check().items():
        assert row["record_sha256"] == kl.record_sha(recs[i]), i


def test_a_structure_answer_with_duplicate_numbers_is_refused(monkeypatch) -> None:
    import pytest

    batch = [{"id": "a", "page": "1.1"}, {"id": "b", "page": "1.1"}]
    claim = {"n": 1, "ctor": "none", "quant": None, "subject": None, "relation": None, "object": None, "sign": None,
             "target": None, "mediator": None, "mediator_target": None, "context": {}, "blocker": "other", "terms": []}  # fmt: skip
    monkeypatch.setattr(kl, "prompt", lambda b, c: "")
    monkeypatch.setattr(kl.kimball_claims, "call", lambda *a: ({"claims": [claim, claim]}, 0.0, "m"))
    with pytest.raises(ValueError):
        kl.structure_batch("m", batch, {})
    monkeypatch.setattr(kl.kimball_claims, "call", lambda *a: ({"claims": [{**claim, "n": 2}, claim]}, 0.0, "m"))
    out, _ = kl.structure_batch("m", batch, {})
    assert [r["m3"]["blocker"] for r in out] == ["other", "other"]


def test_stereo_signs_keep_labels_apart() -> None:
    terms = {"CHEBI:2365": {"curie": "CHEBI:2365", "status": "ok", "label": "(+)-abscisic acid", "go_namespace": "",
                            "synonyms": ""}}  # fmt: skip
    assert kl.term_problem("CHEBI:2365", "(+)-Abscisic acid", terms) is None
    assert kl.term_problem("CHEBI:2365", "(-)-abscisic acid", terms) == "label is not the term's label or synonym"


def test_check_refuses_lean_that_the_records_no_longer_give() -> None:
    assert kl.stale_statements({"a": ".x", "b": ".y"}, {"a": ".x", "b": ".y"}) == []
    assert kl.stale_statements({"a": ".x", "b": ".z"}, {"a": ".x", "b": ".y", "c": ".w"}) == ["b", "c"]


def test_verdicts_of_claims_gone_from_the_corpus_are_pruned(tmp_path, monkeypatch) -> None:
    monkeypatch.setattr(kl, "CHECK_TSV", tmp_path / "check.tsv")
    row = dict.fromkeys(kl.CHECK_COLUMNS, "x")
    kl.write_check({"a": {**row, "id": "a"}, "gone": {**row, "id": "gone"}}, {"a": {}})
    assert list(kl.load_check()) == ["a"]


def test_a_statement_just_rejected_is_not_stale_while_check_retries() -> None:
    assert kl.stale_statements({"a": ".x"}, {"a": ".x", "b": ".y"}, rejected={"b": "agent changed"}) == []
    assert kl.stale_statements({"a": ".x", "b": ".z"}, {"a": ".x", "b": ".y"}, rejected={"b": "agent changed"}) == ["b"]


def test_a_disease_target_needs_a_disease(tmp_path) -> None:
    import emit_lean_m3 as m3

    r = rec(subject="CHEBI:16199")
    r["m3"].update(object="GO:0019814", target="disease", sign="pos", quant=None, relation=None,
                   mediator_target=None, curie_changes=[])  # fmt: skip
    (tmp_path / "unit-01.json").write_text(json.dumps([r]), encoding="utf-8")
    stmts, skipped, _ = m3.statements(str(tmp_path), {"GO:0019814": "cellular_component"}, skip_tsv=str(tmp_path / "none.tsv"),
                                      targets=kl.TARGETS)  # fmt: skip
    assert not stmts and skipped == {"disease target on a term that is not a disease": 1}


def test_a_reused_verdict_records_the_current_record() -> None:
    r = {**rec(), "source": "s"}
    saved = {r["id"]: {"id": r["id"], "verdict": "sound", "record_sha256": "old"}}
    kl.reuse_verdicts(saved, {r["id"]}, {r["id"]: r})
    assert saved[r["id"]]["record_sha256"] == kl.record_sha(r)
