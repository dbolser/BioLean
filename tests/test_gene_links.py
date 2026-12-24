"""G3.17l: one writer for gene join links (`scripts/diseases/gene_steps.py links <slug>`)."""
from __future__ import annotations

import hashlib
import json
import sys
from pathlib import Path

import pytest

REPO_ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(REPO_ROOT / "scripts" / "diseases"))

import gene_links as gl  # noqa: E402

GO = gl.Go(
    names={"GO:1": "insulin secretion", "GO:2": "negative regulation of insulin secretion",
           "GO:3": "regulation of insulin secretion", "GO:0051260": "protein homooligomerization",
           "GO:5": "protein homotetramerization", "GO:6": "glucose homeostasis", "GO:7": "mitophagy",
           "GO:8": "insulin receptor signaling pathway"},
    parents={"GO:5": {"GO:0051260"}, "GO:0051260": set(), "GO:1": set(), "GO:2": set(), "GO:3": set(),
             "GO:6": set(), "GO:7": set(), "GO:8": set()},
)  # fmt: skip
STEPS = {
    "1": gl.Step("1", "Beta Cell Dysfunction", ".process s_beta", "Insulin secretion", "insulin secretion", "GO:1", {}),
    "2": gl.Step("2", "Mito Dysfunction", ".phenotype s_mito", "Mito", "mito dysfunction", "BIOLEAN:x", {"": "dysfunction"}),
    "3": gl.Step("3", "Hyperglycemia", ".process s_glc", "Glucose", "glucose homeostasis", "GO:6", {}),
    "4": gl.Step("4", "Amyloid", ".process s_amy", "Amyloid", "oligomers", "GO:0051260", {}),
    "5": gl.Step("5", "Insulin Resistance", ".phenotype s_ir", "IR", "insulin signalling", "BIOLEAN:y", {}),
}  # fmt: skip


def row(gene: str, step: str, step_go: str, via: str, evidence: str = "IMP", pmids: str = "", breadth: str = "10",
        curated: str = "yes") -> dict[str, str]:  # fmt: skip
    return {"slug": "d", "gene": gene, "hgnc_id": f"HGNC:{gene}", "accession": f"P{gene}", "step_index": step,
            "step_go": step_go, "step_go_proteins": breadth, "via": via, "evidence": evidence, "curated": curated,
            "pmids": pmids}  # fmt: skip


def run(rows, decisions=(), links=(), defs=None):
    return gl.plan("d", "d disease", list(rows), list(links), STEPS, list(decisions), dict(defs or {}), GO)


def by_id(p: gl.Plan) -> dict[str, dict]:
    return {k["id"]: k for k in p.links}


def test_rules_cut_iea_iep_and_self_oligomerisation() -> None:
    p = run([row("A", "4", "GO:0051260", "GO:5", "IDA", "7"), row("B", "3", "GO:6", "GO:6", "IEP", "8"),
             row("C", "1", "GO:1", "GO:1", "IEA", curated="no")])  # fmt: skip
    assert p.links == [] and p.missing == []
    assert dict(p.excluded) == {"A": "self-oligomerisation", "B": "IEP only"}  # C: IEA only is no candidate


def test_step_prefers_process_then_seeds_then_specific_go() -> None:
    p = run([row("A", "5", "GO:8", "GO:8", pmids="1", breadth="1"),  # phenotype step: last
             row("A", "3", "GO:6", "GO:6", breadth="5"),  # process, no seeds
             row("A", "1", "GO:1", "GO:1", pmids="2; 3", breadth="50")])  # process with seeds: picked
    k = by_id(p)["G-A"]
    assert (k["dismech_step"], k["effect"], k["seed_pmids"]) == ("1", "raises", ["2", "3"])
    assert k["lean"]["claim"] == ".effect g_a .pos (.process s_beta)"
    assert p.entities == [("g_a", "HGNC:A", "A")]


def test_sign_from_go_flips_on_a_dysfunction_step_and_needs_data_when_open() -> None:
    p = run([row("N", "1", "GO:1", "GO:2"), row("M", "2", "GO:7", "GO:7"), row("R", "1", "GO:1", "GO:3"),
             row("X", "1", "GO:1", "GO:1; GO:2")])  # fmt: skip
    got = by_id(p)
    assert got["G-N"]["effect"] == "lowers"  # negative regulation
    assert got["G-M"]["effect"] == "lowers" and "flipped" in got["G-M"]["basis"]  # takes part in mitophagy
    assert {m.split(":")[0] for m in p.missing} == {"R", "X"}  # bare regulation; both directions
    # PR 127 review: a bare-regulation row beside a directed one does not block its sign; opposite rows still do.
    p = run([row("P", "1", "GO:1", "GO:1"), row("P", "1", "GO:1", "GO:3"),
             row("Q", "1", "GO:1", "GO:1"), row("Q", "1", "GO:1", "GO:2")])  # fmt: skip
    assert by_id(p)["G-P"]["effect"] == "raises"
    assert {m.split(":")[0] for m in p.missing} == {"Q"}


def test_a_step_go_term_that_is_not_the_lean_entity_needs_a_reading() -> None:
    p = run([row("A", "5", "GO:8", "GO:8")])  # phenotype entity, no row saying how GO:8 reads on it
    assert p.links == [] and "GO:8 reads on it" in p.missing[0]
    steps = dict(STEPS)
    steps["5"] = gl.Step("5", "Insulin Resistance", ".phenotype s_ir", "IR", "insulin signalling", "BIOLEAN:y",
                         {"GO:8": "normal"})  # fmt: skip
    p = gl.plan("d", "d", [row("A", "5", "GO:8", "GO:8")], [], steps, [], {}, GO)
    assert by_id(p)["G-A"]["effect"] == "raises"


def test_decisions_override_step_sign_and_exclude_and_linked_genes_are_skipped() -> None:
    rows = [row("A", "1", "GO:1", "GO:1", pmids="1"), row("A", "3", "GO:6", "GO:6"), row("B", "3", "GO:6", "GO:6"),
            row("C", "1", "GO:1", "GO:3"), row("L", "1", "GO:1", "GO:1")]  # fmt: skip
    decisions = [{"slug": "d", "gene": "A", "step_index": "3", "effect": "lowers", "exclude": "", "reason": "r1"},
                 {"slug": "d", "gene": "B", "step_index": "", "effect": "", "exclude": "off-tissue", "reason": "r2"},
                 {"slug": "d", "gene": "C", "step_index": "", "effect": "raises", "exclude": "", "reason": "r3"},
                 {"slug": "other", "gene": "L", "step_index": "", "effect": "", "exclude": "other", "reason": "x"}]
    links = [{"id": "G-L", "checklist": "genes", "item_id": "HGNC:L"}]
    p = run(rows, decisions, links, defs={"g_c_old": "HGNC:C"})
    got = by_id(p)
    assert set(got) == {"G-A", "G-C"} and dict(p.excluded) == {"B": "off-tissue: r2"}
    assert (got["G-A"]["dismech_step"], got["G-A"]["effect"]) == ("3", "lowers") and "seed_pmids" not in got["G-A"]
    assert got["G-C"]["lean"]["claim"] == ".effect g_c_old .pos (.process s_beta)"  # an existing entity is reused
    assert "decision: r3" in got["G-C"]["basis"]


def test_target_is_the_phrase_not_another_links_failure_wording() -> None:
    """PR 136: a loss-worded link on the step ("Loss of PINK1 raises Mitochondrial Dysfunction") gives the Lean entity,
    not the target text; a gene link's target names the normal process its effect is on."""
    pink1 = {"id": "G-PINK1", "checklist": "genes", "dismech_step": "5", "target": "Mitochondrial Dysfunction",
             "lean": {"claim": ".effect g_pink1 .pos (.process oxPhos)"}}  # fmt: skip
    reads = [{"slug": "d", "step_index": "5", "step_go": "GO:0007005", "reads": "normal", "phrase": "mitochondrial function",
              "lean": ""}]  # fmt: skip
    s = gl.steps_for("d", {"5": "Mitochondrial Dysfunction"}, [pink1], None, reads)["5"]
    assert (s.claim_target, s.target) == (".process oxPhos", "Mitochondrial function (the step Mitochondrial Dysfunction)")


def test_add_entities_goes_before_the_namespace_end() -> None:
    src = "namespace N\n\ndef a : Entity .gene := ⟨\"HGNC:1\", \"A\"⟩\n\nend N\n"
    out = gl.add_entities(src, "N", [("g_b", "HGNC:2", "B")])
    assert out.endswith('"A"⟩\n\n-- Checklist genes placed on a step by curated GO (scripts/diseases/gene_steps.py links).\n'
                        'def g_b : Entity .gene := ⟨"HGNC:2", "B"⟩\n\nend N\n')
    assert gl.add_entities(src, "N", []) == src


def test_skeleton_steps_and_entity_def() -> None:
    src = (REPO_ROOT / "BioLean/Lib/Diseases/Type2Diabetes.lean").read_text(encoding="utf-8")
    steps = gl.skeleton_steps(src)
    assert steps[4] == ("Beta Cell Dysfunction", ".process s_betaCellDysfunction")
    assert gl.entity_def(src, "s_betaCellDysfunction") == ("GO:0030073", "insulin secretion")


def go_cached() -> bool:
    url = gl.ts.bl.URL["go"]
    return (gl.ts.bl.CACHE / hashlib.sha256(url.encode()).hexdigest()[:12] / url.rsplit("/", 1)[-1]).exists()


@pytest.mark.skipif(not go_cached(), reason="GO not downloaded (scripts/immunology/build_lists.py fetch)")
def test_reproduces_the_g3_17a_type_2_diabetes_gene_links() -> None:
    """From the links file without G3.17a's 35 gene links, the writer gives back the same ids, steps, signs, seeds
    and Lean claims; its 7 genes left out are G3.17a's. G3.17n's three hand links (SLC2A2, HNF1B, GLP1R) come
    through IEA GO, Reactome and GO-CAM, not curated GO, so the curated-only writer cannot produce them: skip them.
    G3.21a-d-i-t-a-b's two (ACVR1C, MC4R) come from mouse-ortholog MGI rows (`gene_steps.py mouse`): skip them too."""
    g3_17n = {"G-SLC2A2", "G-HNF1B", "G-GLP1R", "G-ACVR1C", "G-MC4R"}
    data = json.loads((REPO_ROOT / "data/evidence/type_2_diabetes_join_links.json").read_text(encoding="utf-8"))
    done = {k["id"]: k for k in data["links"] if k["checklist"] == "genes" and k["id"] not in {"G-GCK"} | g3_17n}
    data["links"] = [k for k in data["links"] if k["id"] not in done]
    p, _ = gl.plan_from_repo("type_2_diabetes", data, gl.Go.load())
    assert p.missing == [] and p.entities == []  # G3.17a's entities are already in JoinEntities.lean

    def key(k: dict) -> tuple:
        return k["item_id"], k["dismech_step"], k["effect"], k["lean"]["claim"]

    planned = by_id(p)
    assert {i: key(k) for i, k in planned.items()} == {i: key(k) for i, k in done.items()}
    # Hand seeds added by `sentence_search.py seed` record their sentence in `seed_sentences`; the writer's never do
    # (G3.21a-d-i-t-b-a-a). Leave those out, then the writer's seeds must come back exactly.
    for i, k in planned.items():
        hand = done[i].get("seed_sentences", {})
        assert [s for s in done[i].get("seed_pmids", []) if s not in hand] == k.get("seed_pmids", []), i
    assert {g for g, _ in p.excluded} == {"AKAP6", "BEND3", "HCN1", "SLC1A2", "TFAP2B", "TTN", "ZNF236"}


def test_links_carry_the_disease_bar() -> None:
    """G3.15d: a small disease's gene links need 1 sound paper; `link_evidence.py` reads a missing `need` as 2."""
    assert gl.sound_papers_needed("type_2_diabetes") == 2
    assert gl.sound_papers_needed("friedreich_ataxia") == 1


@pytest.mark.parametrize(
    "slug", ["coronary_artery_disease", "alzheimers", "colorectal_cancer", "multiple_sclerosis", "type_1_diabetes"]
)
def test_registers_a_disease_from_its_skeleton(slug: str) -> None:
    """G3.17m: a disease with no join links file gets one from its DisMech skeleton, as G3.8c wrote by hand."""
    data, ent_src = gl.new_links_file(slug)
    ns = data["lean"]["namespace"]
    ent_module = data["lean"]["imports"][1]
    assert data["links"] == [] and ent_module.endswith(".JoinEntities")
    assert f"import {ent_module.removesuffix('.JoinEntities')}\n" in ent_src
    skeleton = gl.module_path(ent_module.removesuffix(".JoinEntities")).read_text(encoding="utf-8")
    names = [r["name"] for r in gl.ts.read_tsv(gl.ts.DATA / "checklists" / slug / "steps.tsv")]
    assert [n for n, _ in gl.skeleton_steps(skeleton)] == names
    assert "def g : Entity .gene" in gl.add_entities(ent_src, ns, [("g", "HGNC:1", "G")])


def test_registration_matches_the_hand_registered_files() -> None:
    """The files G3.8c, G3.12e and G3.15e registered by hand name the namespace and imports the rule gives."""
    for path in sorted((REPO_ROOT / "data/evidence").glob("*_join_links.json")):
        slug = path.name.removesuffix("_join_links.json")
        data = json.loads(path.read_text(encoding="utf-8"))
        if not data["lean"]["namespace"].startswith("BioLean.Diseases."):
            continue  # Parkinson's lives in BioLean.Stress
        # `join_imports` is added later, when a join chains through another module (G3.26-b-a: a hand step).
        lean = {k: v for k, v in data["lean"].items() if k != "join_imports"}
        assert gl.new_links_file(slug)[0]["lean"] == lean, slug


def test_hand_step_takes_genes_and_sorts_after_checklist_steps() -> None:
    """G3.26-b: a hand step (`hand_steps.tsv`, index "H1") is a step a gene may be placed on, after the checklist's."""
    steps = gl.ts.gene_steps_of("colorectal_cancer")
    assert [s["step_index"] for s in steps][-1] == "H1" and gl.ts.step_terms(steps[-1]) == ["GO:0006298"]
    assert [s["step_index"] for s in gl.ts.gene_steps_of("parkinsons")] == [  # no hand step: the checklist alone
        r["step_index"] for r in gl.ts.read_tsv(gl.ts.DATA / "checklists/parkinsons/steps.tsv")]
    assert sorted(["H1", "10", "2"], key=gl.ts.step_order) == ["2", "10", "H1"]
    hand = {**STEPS, "H1": gl.Step("H1", "Mismatch Repair", ".process s_mmr", "MMR", "DNA mismatch repair", "GO:7", {})}
    p = gl.plan("d", "d disease", [row("A", "H1", "GO:7", "GO:7", "IDA", "4")], [], hand, [], {}, GO)
    k = by_id(p)["G-A"]
    assert (k["dismech_step"], k["effect"], k["lean"]["claim"]) == ("H1", "raises", ".effect g_a .pos (.process s_mmr)")
    # a checklist step wins over a hand step, even with a broader term and no seeds
    both = [row("B", "H1", "GO:7", "GO:7", "IDA", "4", breadth="1"), row("B", "3", "GO:6", "GO:6", breadth="90")]
    assert by_id(gl.plan("d", "d disease", both, [], hand, [], {}, GO))["G-B"]["dismech_step"] == "3"


def test_colorectal_mismatch_repair_gene_links_are_on_the_hand_step() -> None:
    """G3.26-b: GO:0006298 places the four Lynch genes with seed papers; MUTYH and PMS1 are excluded; EPCAM is hand-placed (G3.26-j-a-a)."""
    links = {k["id"]: k for k in json.loads(
        (gl.ts.ROOT / "data/evidence/colorectal_cancer_join_links.json").read_text(encoding="utf-8"))["links"]}
    on = {i for i, k in links.items() if k.get("dismech_step") == "H1"}
    assert on == {"G-MLH1", "G-MLH3", "G-MSH2", "G-MSH6", "G-PMS2", "G-EPCAM"}  # PMS1 excluded, G3.26-b-b; EPCAM hand-placed, G3.26-j-a-a
    assert all(links[f"G-{g}"].get("seed_pmids") for g in ("MLH1", "MSH2", "MSH6", "PMS2"))
    assert all(links[i]["lean"]["claim"].endswith(".pos (.process s_mismatchRepair)") for i in on)
    # MUTYH is not on H1 (base excision repair, not the MutS/MutL pathway); G3.26-j-a places it by hand on step 1.
    assert "G-MUTYH" not in on and links["G-MUTYH"]["dismech_step"] == "1"
    assert "G-PMS1" not in links
    # EPCAM is not an MMR gene and has no gene_steps row; G3.26-j-a-a hand-places it on H1 (a 3' EPCAM deletion silences MSH2).
    assert links["G-EPCAM"]["effect"] == "raises" and links["G-EPCAM"].get("seed_pmids")
    h1 = {r["gene"] for r in gl.ts.read_tsv(gl.ts.JOINS / "gene_steps.tsv")
          if r["slug"] == "colorectal_cancer" and r["step_index"] == "H1"}
    assert "MUTYH" in h1 and "EPCAM" not in h1
