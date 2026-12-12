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
