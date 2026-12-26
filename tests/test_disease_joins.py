"""G3.8: the joins of checklist genes and treatments to a disease model."""
from __future__ import annotations

import csv
import json
import sys
from pathlib import Path

import pytest

REPO_ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(REPO_ROOT / "scripts" / "diseases"))

from chembl_mechanisms import rows_for  # noqa: E402
from render_joins import CLAIM, render  # noqa: E402

LINKS = REPO_ROOT / "data/evidence/parkinsons_join_links.json"


def test_rows_for_pools_salt_forms_and_keeps_drugs_without_a_target() -> None:
    mech = [
        {"action_type": "INHIBITOR", "target_chembl_id": "CHEMBL2039", "mechanism_of_action": "MAO-B inhibitor",
         "mechanism_refs": [{"ref_type": "PubMed", "ref_id": "22"}, {"ref_type": "FDA", "ref_id": "x.pdf"}]},
        {"action_type": "INHIBITOR", "target_chembl_id": "CHEMBL2039", "mechanism_of_action": "MAO-B inhibitor",
         "mechanism_refs": [{"ref_type": "PubMed", "ref_id": "3"}]},
    ]  # fmt: skip
    rows = rows_for("CHEMBL1", "DRUG", mech)
    assert len(rows) == 1
    assert rows[0]["pubmed_refs"] == "3; 22" and rows[0]["other_refs"] == "FDA:x.pdf"
    assert rows_for("CHEMBL2", "NONE", [])[0]["target_chembl_id"] == ""


def test_render_joins(tmp_path: Path) -> None:
    links = {
        "lean": {"namespace": "N"},
        "links": [
            {"id": "G-A", "checklist": "genes", "lean": {"name": "gene_A", "claim": ".effect g_A .pos (.process p)"}},
            {"id": "G-B", "checklist": "genes", "lean": {"name": "gene_B", "claim": ".effect g_B .neg (.process p)"}},
            {"id": "T-x", "checklist": "treatments", "lean": {"name": "drug_x", "claim": ".effect x .neg (.process p)"}},
            {"id": "T-y", "checklist": "treatments", "lean": {"name": "drug_y", "claim": ".effect y .neg (.amount x)"}},
            {"id": "T-z", "checklist": "treatments", "lean": {"name": "drug_z", "claim": ".effect z .pos (.amount w)"}},
        ],
    }  # fmt: skip
    lp, sp = tmp_path / "links.json", tmp_path / "S.lean"
    lp.write_text(json.dumps(links), encoding="utf-8")
    sp.write_text("".join(f"def {n} : Statement where\n" for n in ("gene_A", "drug_x", "drug_y", "drug_z")), encoding="utf-8")
    out = render(lp, sp)
    assert "def join_gene_A : Derivation (.effect g_A .pos (.process p)) := lit gene_A" in out
    assert "def join_gene_B" not in out and "-- gene_B: no statement, no join." in out
    # A treatment stated directly on its target gets no derivation; one acting through another drug does.
    assert "def join_drug_x" not in out
    assert "def join_drug_y : Derivation (.effect y .pos (.process p)) :=\n  viaAmount (lit drug_y) (lit drug_x)" in out
    assert "def join_drug_z" not in out


def test_parkinsons_join_links_name_checklist_items() -> None:
    links = json.loads(LINKS.read_text(encoding="utf-8"))["links"]
    assert len({k["id"] for k in links}) == len(links)
    for kind, column in (("genes", "hgnc_id"), ("treatments", "parent_molecule_chembl_id")):
        with (REPO_ROOT / "data/diseases/checklists/parkinsons" / f"{kind}.tsv").open(encoding="utf-8") as f:
            ids = {r[column] for r in csv.DictReader(f, delimiter="\t")}
        ours = [k["item_id"] for k in links if k["checklist"] == kind]
        assert ours and set(ours) <= ids, kind


def test_render_symptom_joins(tmp_path: Path) -> None:
    links = {
        "lean": {"namespace": "N", "join_imports": ["M.Chain"]},
        "links": [
            {"id": "S-a", "checklist": "symptoms", "lean": {"name": "step_a", "claim": ".effect st .pos (.phenotype a)",
                                                             "via": {"rule": "viaPhenotype", "from": "lit up_st"}}},
            {"id": "S-b", "checklist": "symptoms", "lean": {"name": "step_b", "claim": ".effect st .pos (.phenotype b)"}},
            {"id": "S-c", "checklist": "symptoms", "lean": {"name": "step_c", "claim": ".effect st .pos (.phenotype c)"}},
        ],
    }  # fmt: skip
    lp, sp = tmp_path / "links.json", tmp_path / "S.lean"
    lp.write_text(json.dumps(links), encoding="utf-8")
    sp.write_text("".join(f"def {n} : Statement where\n" for n in ("step_a", "step_b")), encoding="utf-8")
    out = render(lp, sp)
    assert "import M.Chain\n" in out
    assert "def join_step_a :=\n  viaPhenotype (lit up_st) (lit step_a)" in out
    assert "def join_step_b : Derivation (.effect st .pos (.phenotype b)) := lit step_b" in out
    assert "-- step_c: no statement, no join." in out


def test_render_gene_joins_through_a_hand_step(tmp_path: Path) -> None:
    """G3.26-b-a: a gene on a hand step chains through the hand step's onward statement, and only once it is stated."""
    links = {
        "lean": {"namespace": "N", "join_imports": ["M.Steps"]},
        "links": [
            {"id": "G-A", "checklist": "genes", "dismech_step": "H1",
             "lean": {"name": "gene_A", "claim": ".effect g_A .pos (.process s_h)"}},
            {"id": "G-B", "checklist": "genes", "dismech_step": "H2",
             "lean": {"name": "gene_B", "claim": ".effect g_B .pos (.process s_h2)"}},
            {"id": "G-C", "checklist": "genes", "dismech_step": "1",
             "lean": {"name": "gene_C", "claim": ".effect g_C .pos (.phenotype s_1)"}},
        ],
    }  # fmt: skip
    lp, sp, hp = tmp_path / "d_join_links.json", tmp_path / "S.lean", tmp_path / "hand_steps.tsv"
    lp.write_text(json.dumps(links), encoding="utf-8")
    sp.write_text("".join(f"def {n} : Statement where\n" for n in ("gene_A", "gene_B", "gene_C")), encoding="utf-8")
    hp.write_text("slug\tstep_index\tonward\nd\tH1\tst_h_1\nd\tH2\tst_h2_1\nother\t1\tst_x\n", encoding="utf-8")
    (tmp_path / "M").mkdir()
    (tmp_path / "M/Steps.lean").write_text("def st_h_1 : Statement where\n", encoding="utf-8")
    out = render(lp, sp, hp, tmp_path)
    assert "import M.Steps\n" in out
    assert "def join_gene_A :=\n  viaProcess (lit gene_A) (lit st_h_1)" in out
    # H2's onward link has no statement: the gene's own statement alone ends at the hand step, so it is no join.
    assert "def join_gene_B" not in out
    assert "-- gene_B: on a hand step whose onward link st_h2_1 has no statement, no join." in out
    assert "def join_gene_C : Derivation (.effect g_C .pos (.phenotype s_1)) := lit gene_C" in out


def test_render_gene_joins_through_a_sign_on_to_a_step(tmp_path: Path) -> None:
    """G3.21a-d-i-t-d-a-a: a gene on a checklist sign keeps its own join (the sign as a symptom) and, once the sign's
    onward link is stated, also chains through the sign on to the step."""
    links = {
        "lean": {"namespace": "N", "join_imports": ["M.Statements"]},
        "links": [
            {"id": "G-A-sign", "checklist": "genes", "dismech_step": "2",
             "lean": {"name": "gene_A_sign", "claim": ".effect g_A .neg (.phenotype p_sign)",
                      "onward": "st_sign_step"}},
            {"id": "G-B-sign2", "checklist": "genes", "dismech_step": "1",
             "lean": {"name": "gene_B_sign2", "claim": ".effect g_B .neg (.phenotype p_sign2)",
                      "onward": "st_sign2_step"}},
        ],
    }  # fmt: skip
    lp, sp, hp = tmp_path / "d_join_links.json", tmp_path / "S.lean", tmp_path / "hand_steps.tsv"
    lp.write_text(json.dumps(links), encoding="utf-8")
    sp.write_text("".join(f"def {n} : Statement where\n" for n in ("gene_A_sign", "gene_B_sign2")), encoding="utf-8")
    hp.write_text("slug\tstep_index\tonward\n", encoding="utf-8")
    (tmp_path / "M").mkdir()
    (tmp_path / "M/Statements.lean").write_text("def st_sign_step : Statement where\n", encoding="utf-8")
    out = render(lp, sp, hp, tmp_path)
    assert "def join_gene_A_sign : Derivation (.effect g_A .neg (.phenotype p_sign)) := lit gene_A_sign" in out
    assert "def join_gene_A_sign_to_step :=\n  viaPhenotype (lit gene_A_sign) (lit st_sign_step)" in out
    # The second sign's onward link has no statement: the gene still reaches its sign, but no step.
    assert "def join_gene_B_sign2 : Derivation" in out
    assert "def join_gene_B_sign2_to_step" not in out
    assert "-- gene_B_sign2: its sign's onward link st_sign2_step has no statement, so it reaches no step." in out


def test_symptom_seeds_from_the_checklist_reference_column(tmp_path: Path) -> None:
    from symptom_seeds import add_seeds, hpo_pmids

    tsv = tmp_path / "symptoms.tsv"
    tsv.write_text("hpo_id\treference\nHP:1\tPMID:5;OMIM:9\nHP:1\tPMID:5;PMID:7\nHP:2\tORPHA:3\n", encoding="utf-8")
    pm = hpo_pmids(tsv)
    assert pm == {"HP:1": ["5", "7"]}
    links = {"links": [{"checklist": "symptoms", "item_id": "HP:1"}, {"checklist": "symptoms", "item_id": "HP:2"},
                       {"checklist": "genes", "item_id": "HGNC:1"}]}  # fmt: skip
    assert add_seeds(links, pm) == 1
    assert [k.get("seed_pmids") for k in links["links"]] == [["5", "7"], [], None]
    # G3.13d: imported papers follow HPO's, without repeats, and survive a rerun.
    links["links"][0]["imported_pmids"] = {"DisMech": ["7", "8"], "earlier search": [9]}
    assert add_seeds(links, pm) == 1
    assert links["links"][0]["seed_pmids"] == ["5", "7", "8", "9"]
    # A symptom a checklist rule dropped (D4, D6) keeps the seeds it had.
    assert add_seeds(links, {}) == 1
    assert links["links"][0]["seed_pmids"] == ["5", "7", "8", "9"]


def test_parkinsons_symptom_links_name_checklist_symptoms() -> None:
    links = json.loads((REPO_ROOT / "data/evidence/parkinsons_symptom_links.json").read_text(encoding="utf-8"))["links"]
    with (REPO_ROOT / "data/diseases/checklists/parkinsons/symptoms.tsv").open(encoding="utf-8") as f:
        ids = {r["hpo_id"] for r in csv.DictReader(f, delimiter="\t")}
    # D4 took symptoms annotated only to atypical syndromes off the checklist; their links stay in the model.
    manifest = json.loads((REPO_ROOT / "data/diseases/manifest.json").read_text(encoding="utf-8"))
    dropped = {i.split()[0] for d in manifest["checklists"]["parkinsons"]["symptoms"]["dropped"] for i in d["items"]}
    assert len({k["id"] for k in links}) == len(links) and len({k["lean"]["name"] for k in links}) == len(links)
    assert {k["item_id"] for k in links} <= ids | dropped


def test_rheumatoid_arthritis_symptom_links_name_checklist_symptoms_and_model_entities() -> None:
    """G3.10b: every RA link is one counted checklist symptom, from a skeleton step, to an entity that exists.
    G3.10f: a symptom may have a second link, from another step (C-reactive protein, sedimentation rate).
    G3.10e: a symptom link may instead start at another linked symptom (neutropenia raises the Felty infections)."""
    links = json.loads((REPO_ROOT / "data/evidence/rheumatoid_arthritis_symptom_links.json").read_text(encoding="utf-8"))["links"]
    with (REPO_ROOT / "data/diseases/checklists/rheumatoid_arthritis/symptoms.tsv").open(encoding="utf-8") as f:
        ids = {r["hpo_id"] for r in csv.DictReader(f, delimiter="\t")}
    assert len({k["id"] for k in links}) == len(links) and len({k["lean"]["name"] for k in links}) == len(links)
    assert len({(k["item_id"], k["dismech_step"]) for k in links}) == len(links) and {k["item_id"] for k in links} <= ids
    lean = REPO_ROOT / "BioLean/Lib/Diseases"
    src = (lean / "RheumatoidArthritis.lean").read_text(encoding="utf-8")
    src += (lean / "RheumatoidArthritis/SymptomEntities.lean").read_text(encoding="utf-8")
    claims = [CLAIM.match(k["lean"]["claim"]).groups() for k in links]
    targets = {target for _, _, _, target in claims}
    for k, (agent, _, _, target) in zip(links, claims):
        assert (agent.startswith("s_") or agent in targets) and f"def {agent} :" in src, k["id"]
        assert f'def {target} : Entity .phenotype := ⟨"{k["item_id"]}"' in src, k["id"]


def test_rheumatoid_arthritis_treatment_links_name_checklist_drugs_and_model_entities() -> None:
    """G3.8c: every RA treatment link is one checklist drug (and gene link one checklist gene), with a CHEMBL.COMPOUND entity, on a step or symptom."""
    links = json.loads((REPO_ROOT / "data/evidence/rheumatoid_arthritis_join_links.json").read_text(encoding="utf-8"))["links"]
    genes = [k for k in links if k["checklist"] == "genes"]
    links = [k for k in links if k["checklist"] == "treatments"]
    with (REPO_ROOT / "data/diseases/checklists/rheumatoid_arthritis/genes.tsv").open(encoding="utf-8") as f:
        assert {k["item_id"] for k in genes} <= {r["hgnc_id"] for r in csv.DictReader(f, delimiter="\t")}
    with (REPO_ROOT / "data/diseases/checklists/rheumatoid_arthritis/treatments.tsv").open(encoding="utf-8") as f:
        ids = {r["parent_molecule_chembl_id"] for r in csv.DictReader(f, delimiter="\t")}
    # D6 took the drugs resting on a DailyMed label alone off the checklist; their links stay in the model.
    manifest = json.loads((REPO_ROOT / "data/diseases/manifest.json").read_text(encoding="utf-8"))
    meta = manifest["checklists"]["rheumatoid_arthritis"]["treatments"]
    ids |= {i.split()[0] for d in meta["dropped"] for i in d["items"]}
    assert len({k["item_id"] for k in links}) == len(links) and {k["item_id"] for k in links} <= ids
    assert len({k["lean"]["name"] for k in links}) == len(links)
    lean = REPO_ROOT / "BioLean/Lib/Diseases"
    src = (lean / "RheumatoidArthritis.lean").read_text(encoding="utf-8")
    src += (lean / "RheumatoidArthritis/SymptomEntities.lean").read_text(encoding="utf-8")
    ents = (lean / "RheumatoidArthritis/JoinEntities.lean").read_text(encoding="utf-8")
    for k in links:
        agent, sign, _, target = CLAIM.match(k["lean"]["claim"]).groups()
        assert sign == "neg" and f'def {agent} : Entity .chemical := ⟨"CHEMBL.COMPOUND:{k["item_id"]}"' in ents, k["id"]
        assert f"def {target} :" in src, k["id"]
    for k in genes:
        agent, _, _, target = CLAIM.match(k["lean"]["claim"]).groups()
        # the skeleton's genes, or (G3.8d, G3.8f) a GO-placed gene the skeleton lacks, in JoinEntities.lean
        assert f'def {agent} : Entity .gene := ⟨"{k["item_id"]}"' in (src + ents), k["id"]
        assert f"def {target} :" in src, k["id"]


def test_type_2_diabetes_join_links_name_checklist_items_and_model_steps() -> None:
    """G3.8c, G3.17a: each type 2 diabetes link is one checklist drug or gene, on a skeleton step (D1, D14: no symptom-only joins)."""
    links = json.loads((REPO_ROOT / "data/evidence/type_2_diabetes_join_links.json").read_text(encoding="utf-8"))["links"]
    checklists = REPO_ROOT / "data/diseases/checklists/type_2_diabetes"
    ids = {}
    for kind, col in (("treatments", "parent_molecule_chembl_id"), ("genes", "hgnc_id"), ("symptoms", "hpo_id")):
        with (checklists / f"{kind}.tsv").open(encoding="utf-8") as f:
            ids[kind] = {r[col] for r in csv.DictReader(f, delimiter="\t")}
    assert {k["checklist"] for k in links} == {"treatments", "genes"}
    assert len({k["item_id"] for k in links}) == len({k["lean"]["name"] for k in links}) == len(links)
    lean = REPO_ROOT / "BioLean/Lib/Diseases"
    src = (lean / "Type2Diabetes.lean").read_text(encoding="utf-8")
    ents = (lean / "Type2Diabetes/JoinEntities.lean").read_text(encoding="utf-8")
    steps = src.split("def steps : List Step")[1].split("\ndef ")[0].split("target := .")[1:]
    step_ents = {s.split()[1].rstrip(",") for s in steps}
    for k in links:
        assert k["item_id"] in ids[k["checklist"]], k["id"]
        agent, _, kind, target = CLAIM.match(k["lean"]["claim"]).groups()
        prefix = "Entity .chemical := ⟨\"CHEMBL.COMPOUND:" if k["checklist"] == "treatments" else "Entity .gene := ⟨\""
        # G3.17a: the skeleton's genes (TCF7L2, PPARG, KCNJ11, SLC30A8) are in Type2Diabetes.lean, the rest in JoinEntities.lean
        assert f'def {agent} : {prefix}{k["item_id"]}"' in (ents if k["checklist"] == "treatments" else src + ents), k["id"]
        assert target in step_ents, k["id"]


def test_asthma_join_links_name_checklist_items_and_model_steps() -> None:
    """G3.8c: each asthma link is one checklist drug or gene, on a skeleton step (D1, D14: no symptom-only joins)."""
    links = json.loads((REPO_ROOT / "data/evidence/asthma_join_links.json").read_text(encoding="utf-8"))["links"]
    checklists = REPO_ROOT / "data/diseases/checklists/asthma"
    ids = {}
    for kind, col in (("treatments", "parent_molecule_chembl_id"), ("genes", "hgnc_id")):
        with (checklists / f"{kind}.tsv").open(encoding="utf-8") as f:
            ids[kind] = {r[col] for r in csv.DictReader(f, delimiter="\t")}
    assert {k["checklist"] for k in links} == {"treatments", "genes"}
    assert {k["item_id"] for k in links if k["checklist"] == "treatments"} == ids["treatments"]
    # G3.21a-d-i-t-b-a-a-a-e: a gene may carry a second link on another step (IL2, RUNX1), so uniqueness is by
    # (item_id, step), not item_id alone; link ids and Lean names stay one-to-one with the links
    assert len({k["id"] for k in links}) == len(links)
    assert len({(k["item_id"], k.get("dismech_step")) for k in links}) == len({k["lean"]["name"] for k in links}) == len(links)
    lean = REPO_ROOT / "BioLean/Lib/Diseases"
    src = (lean / "Asthma.lean").read_text(encoding="utf-8")
    ents = src + (lean / "Asthma/JoinEntities.lean").read_text(encoding="utf-8")
    steps = src.split("def steps : List Step")[1].split("\ndef ")[0].split("target := .")[1:]
    step_ents = {s.split()[1].rstrip(",") for s in steps}
    for k in links:
        assert k["item_id"] in ids[k["checklist"]], k["id"]
        agent, _, kind, target = CLAIM.match(k["lean"]["claim"]).groups()
        prefix = "Entity .chemical := ⟨\"CHEMBL.COMPOUND:" if k["checklist"] == "treatments" else "Entity .gene := ⟨\""
        assert f'def {agent} : {prefix}{k["item_id"]}"' in ents, k["id"]
        assert target in step_ents, k["id"]



PARTIAL_GENE_LINKS = {("copd", "genes")}


@pytest.mark.parametrize(("slug", "module"), [("friedreich_ataxia", "FriedreichAtaxia"), ("adrenoleukodystrophy", "Adrenoleukodystrophy"), ("gaucher_disease", "GaucherDisease"), ("fabry_disease", "FabryDisease"), ("alpha_mannosidosis", "AlphaMannosidosis"), ("cystinosis", "Cystinosis"), ("rett_syndrome", "RettSyndrome"), ("cystic_fibrosis", "CysticFibrosis"), ("achondroplasia", "Achondroplasia"), ("malaria", "Malaria"), ("phenylketonuria", "Phenylketonuria"), ("huntington_disease", "HuntingtonDisease"), ("duchenne_muscular_dystrophy", "DuchenneMuscularDystrophy"), ("copd", "Copd"), ("chronic_granulomatous_disease", "ChronicGranulomatousDisease"), ("neurofibromatosis_type_1", "NeurofibromatosisType1"), ("cerebrotendinous_xanthomatosis", "CerebrotendinousXanthomatosis"), ("smith_magenis_syndrome", "SmithMagenisSyndrome")])
def test_small_disease_join_links_cover_checklist_on_model_steps(slug: str, module: str) -> None:
    """G3.15d: one link per checklist gene and drug, each on a skeleton step, 1 sound paper a link (small disease)."""
    links = json.loads((REPO_ROOT / f"data/evidence/{slug}_join_links.json").read_text(encoding="utf-8"))["links"]
    checklists = REPO_ROOT / "data/diseases/checklists" / slug
    ids = {}
    for kind, col in (("treatments", "parent_molecule_chembl_id"), ("genes", "hgnc_id")):
        with (checklists / f"{kind}.tsv").open(encoding="utf-8") as f:
            ids[kind] = {r[col] for r in csv.DictReader(f, delimiter="\t")}
    for kind in ("treatments", "genes"):
        linked = {k["item_id"] for k in links if k["checklist"] == kind}
        # G3.43-a: COPD's 29 checklist genes are mostly GWAS loci with no step yet; its links name a subset of them
        assert linked <= ids[kind] if (slug, kind) in PARTIAL_GENE_LINKS else linked == ids[kind]
    assert len({k["lean"]["name"] for k in links}) == len(links)
    lean = REPO_ROOT / "BioLean/Lib/Diseases"
    src = (lean / f"{module}.lean").read_text(encoding="utf-8")
    ents = src + (lean / module / "JoinEntities.lean").read_text(encoding="utf-8")
    steps = src.split("def steps : List Step")[1].split("\ndef ")[0].split("target := .")[1:]
    step_ents = {s.split()[1].rstrip(",") for s in steps}
    # G3.41: a drug whose mechanism has no step (tetrabenazine's dopamine depletion in Huntington disease) sits on the
    # skeleton symptom it treats; g3.py joins a treatment by its statement alone, so no derivation reaches the symptom.
    symptom_ents = {line.split()[1] for line in src.splitlines() if line.startswith("def p_")}
    for k in links:
        assert k["need"] == 1, k["id"]
        agent, sign, kind, target = CLAIM.match(k["lean"]["claim"]).groups()
        prefix = "Entity .chemical := ⟨\"CHEMBL.COMPOUND:" if k["checklist"] == "treatments" else "Entity .gene := ⟨\""
        assert f'def {agent} : {prefix}{k["item_id"]}"' in ents, k["id"]
        on_symptom = k["checklist"] == "treatments" and kind == "phenotype" and target in symptom_ents
        assert target in step_ents or on_symptom, k["id"]
        assert (sign == "neg") == (k["effect"] == "lowers") and f" {k['effect']} " in k["lean"]["text"], k["id"]

def test_render_step_chains(tmp_path: Path) -> None:
    from render_step_chains import render, stated

    def write(name: str, links: list[dict], stated_names: list[str]) -> tuple[Path, Path]:
        lp, sp = tmp_path / f"{name}.json", tmp_path / f"{name}.lean"
        lp.write_text(json.dumps({"lean": {"namespace": "N"}, "links": links}), encoding="utf-8")
        sp.write_text("".join(f"def {n} : Statement where\n" for n in stated_names), encoding="utf-8")
        return lp, sp

    def link(name: str, claim: str, checklist: str = "") -> dict:
        return {"id": name, "checklist": checklist, "lean": {"name": name, "claim": claim}}

    steps = write("steps", [link("a_b", ".effect a .pos (.process b)"), link("m_a", ".effect m .pos (.activity a)"),
                            link("x_b", ".effect x .pos (.phenotype b)")], ["a_b", "m_a"])  # fmt: skip
    symptoms = write("symptoms", [link("b_s", ".effect b .pos (.phenotype s)"), link("c_t", ".effect c .pos (.phenotype t)")],
                     ["b_s", "c_t"])  # fmt: skip
    joins = write("joins", [link("g_a", ".effect g .neg (.activity a)", "genes"), link("g_c", ".effect g .pos (.process c)", "genes"),
                            link("d_b", ".effect d .neg (.process b)", "treatments")], ["g_a", "g_c", "d_b"])  # fmt: skip
    out, counts = render(stated(*steps), stated(*symptoms), stated(*joins, "genes"), ["M"], "N", "test")
    # G3.21a-d-i-t-d-b-b-b-c: each symptom link alone is a derivation too, unless another module derives it alone.
    assert "def chain_b_s :=\n  lit b_s" in out and "def chain_c_t :=\n  lit c_t" in out
    assert counts == {"step_chains": 2, "symptom_links_alone": 2, "gene_chains": 2, "gene_chains_through_a_step_link": 1}
    lone = {"b_s", "c_t"}  # as RA's `SymptomJoins.lean` derives its symptom links alone
    out, counts = render(stated(*steps), stated(*symptoms), stated(*joins, "genes"), ["M"], "N", "test", elsewhere=lone)
    assert "chain_b_s :=" not in out and "chain_c_t :=" not in out
    # Every suffix ending at a symptom, chained by the kind of its middle target; x_b has no statement.
    assert "def chain_a_b_b_s :=\n  viaProcess (lit a_b) (lit b_s)" in out
    assert "def chain_m_a_a_b_b_s :=\n  viaActivity (lit m_a) (viaProcess (lit a_b) (lit b_s))" in out
    assert "x_b" not in out
    # A gene in front of a path, and a gene straight onto a step that has a symptom link; no treatment chains.
    assert "def chain_g_a_a_b_b_s :=\n  viaActivity (lit g_a) (viaProcess (lit a_b) (lit b_s))" in out
    assert "def chain_g_c_c_t :=\n  viaProcess (lit g_c) (lit c_t)" in out
    assert "d_b" not in out
    assert counts == {"step_chains": 2, "symptom_links_alone": 0, "gene_chains": 2, "gene_chains_through_a_step_link": 1}
    # With treatments (G3.8i): the drug on b chains onto b's symptom link, a read-out counted apart.
    out, counts = render(stated(*steps), stated(*symptoms), stated(*joins, "genes"), ["M"], "N", "test",
                         stated(*joins, "treatments"), elsewhere=lone)  # fmt: skip
    assert "def chain_d_b_b_s :=\n  viaProcess (lit d_b) (lit b_s)" in out
    assert counts["treatment_chains"] == 1 and counts["treatments_reaching_a_symptom"] == 1
    assert counts["gene_chains"] == 2
    # With `through` (G3.16a): only chains that use one of the named links.
    out, counts = render(stated(*steps), stated(*symptoms), stated(*joins, "genes"), ["M"], "N", "test",
                         through={"m_a"})  # fmt: skip
    assert "chain_m_a_a_b_b_s" in out and "chain_a_b_b_s :=" not in out and "chain_g_c_c_t" not in out
    assert counts == {"step_chains": 1, "symptom_links_alone": 0, "gene_chains": 0, "gene_chains_through_a_step_link": 0}
    # A new symptom link with no step before it is its own derivation, unless derived alone elsewhere.
    out, counts = render(stated(*steps), stated(*symptoms), [], ["M"], "N", "test", through={"c_t"})
    assert "def chain_c_t :=\n  lit c_t" in out and counts["symptom_links_alone"] == 1
    out, counts = render(stated(*steps), stated(*symptoms), [], ["M"], "N", "test", through={"c_t"}, elsewhere=lone)
    assert "chain_c_t :=" not in out
    # G3.17j-whole-body: a link with a `no_chains` reason keeps its statement but is not chained (IGF1R).
    cut = write("cut", [link("g_a", ".effect g .neg (.activity a)", "genes") | {"no_chains": "cells only"},
                        link("g_c", ".effect g .pos (.process c)", "genes")], ["g_a", "g_c"])  # fmt: skip
    assert [s.name for s in stated(*cut, "genes")] == ["g_c"]


def test_render_step_chains_lone_symptom_link_once(tmp_path: Path) -> None:
    # G3.21a-d-i-t-d-b-b-b-c (Gemini Carbon F1, PR 600): a sound symptom link off a step with no stated link in gets a
    # derivation of its own; a module beside the output that already derives it alone (`render_joins.py`) is not
    # repeated, and the output's own earlier render does not count.
    from render_step_chains import main

    def link(name: str, claim: str) -> dict:
        return {"id": name, "lean": {"name": name, "claim": claim}}

    sk, sks = tmp_path / "sk.json", tmp_path / "Sk.lean"
    sk.write_text(json.dumps({"lean": {"namespace": "N"}, "links": [
        link("a_b", ".effect s_a .pos (.process s_b)"), link("b_u", ".effect s_b .pos (.phenotype p_u)"),
        link("c_w", ".effect s_c .pos (.phenotype p_w)")]}), encoding="utf-8")  # fmt: skip
    sks.write_text("".join(f"def {n} : Statement where\n" for n in ("a_b", "b_u", "c_w")), encoding="utf-8")
    jl, js = tmp_path / "j.json", tmp_path / "J.lean"
    jl.write_text(json.dumps({"lean": {"namespace": "N"}, "links": []}), encoding="utf-8")
    js.write_text("", encoding="utf-8")
    out = tmp_path / "C.lean"
    args = ["--steps", str(sk), str(sks), "--joins", str(jl), str(js), "--out", str(out)]
    assert main(args) == 0
    text = out.read_text(encoding="utf-8")
    assert "def chain_c_w :=\n  lit c_w" in text and "def chain_b_u :=\n  lit b_u" in text
    assert main(args) == 0 and out.read_text(encoding="utf-8") == text  # a rerun reads its own output as no other module
    (tmp_path / "SymptomJoins.lean").write_text(
        "def join_c_w : Derivation (.effect s_c .pos (.phenotype p_w)) := lit c_w\n", encoding="utf-8")
    assert main(args) == 0
    text = out.read_text(encoding="utf-8")
    assert "chain_c_w :=" not in text and "def chain_b_u :=\n  lit b_u" in text
    # A sibling's multi-line lone derivation counts; a commented-out one does not.
    (tmp_path / "SymptomJoins.lean").write_text(
        "def other_b_u :=\n  lit b_u\n-- def join_c_w := lit c_w\n/- def join_c_w := lit c_w -/\n", encoding="utf-8")
    assert main(args) == 0
    text = out.read_text(encoding="utf-8")
    assert "chain_b_u :=" not in text and "def chain_c_w :=\n  lit c_w" in text
    from render_step_chains import lone_derivations

    assert lone_derivations("/- a /- nested -/ def ghost := lit g -/\n-- /- not a block\nprivate def real :\n"
                            "    Derivation T :=\n  lit r\ndef chained := viaProcess (lit a) (lit b)\n"
                            "def opened := lit o\nopen Derivation\n") == ["r", "o"]


DISEASE_DIRS = sorted({p.parent for p in [*REPO_ROOT.glob("BioLean/Lib/Diseases/*/Chains.lean"),
                                          REPO_ROOT / "BioLean/Stress/Parkinsons/Chains.lean"]})  # fmt: skip


@pytest.mark.parametrize("folder", DISEASE_DIRS, ids=lambda p: p.name)
def test_no_statement_is_derived_alone_twice(folder: Path) -> None:
    # Each link alone is one derivation per disease model (G3.21a-d-i-t-d-b-b-b-c): `render_joins.py`'s or a chain's.
    from collections import Counter

    from render_step_chains import lone_derivations

    alone = Counter(n for p in folder.glob("*.lean") for n in lone_derivations(p.read_text("utf-8")))
    assert [n for n, k in alone.items() if k > 1] == []


E, D = "data/evidence", "BioLean/Lib/Diseases"
# The committed `render_step_chains.py` outputs and the arguments that render each (docs/g3-joins.md).
STEP_CHAINS = {
    "Type1Diabetes": f"--steps {E}/type_1_diabetes_links.json {D}/Type1Diabetes/StepStatements.lean "
                     f"--symptoms {E}/type_1_diabetes_symptom_links.json {D}/Type1Diabetes/SymptomStatements.lean "
                     f"--joins {E}/type_1_diabetes_join_links.json {D}/Type1Diabetes/JoinStatements.lean --treatments "
                     "--mapping data/diseases/mappings/type_1_diabetes.tsv",
    "Type2Diabetes": f"--steps {E}/type_2_diabetes_links.json {D}/Type2Diabetes/StepStatements.lean "
                     f"--symptoms {E}/type_2_diabetes_symptom_links.json {D}/Type2Diabetes/SymptomStatements.lean "
                     f"--joins {E}/type_2_diabetes_join_links.json {D}/Type2Diabetes/JoinStatements.lean --treatments",
    "Asthma": f"--steps {E}/asthma_links.json {D}/Asthma/Statements.lean "
              f"--steps {E}/asthma_hand_step_links.json {D}/Asthma/HandStepStatements.lean "
              f"--symptoms {E}/asthma_symptom_links.json {D}/Asthma/SymptomStatements.lean "
              f"--joins {E}/asthma_join_links.json {D}/Asthma/JoinStatements.lean --treatments",
    "MultipleSclerosis": f"--steps {E}/multiple_sclerosis_links.json {D}/MultipleSclerosis/StepStatements.lean "
                         f"--joins {E}/multiple_sclerosis_join_links.json {D}/MultipleSclerosis/JoinStatements.lean "
                         "--treatments",
    "RheumatoidArthritis": f"--steps {E}/rheumatoid_arthritis_step_links.json {D}/RheumatoidArthritis/StepStatements.lean "
                           f"--symptoms {E}/rheumatoid_arthritis_symptom_links.json "
                           f"{D}/RheumatoidArthritis/SymptomStatements.lean "
                           f"--joins {E}/rheumatoid_arthritis_join_links.json {D}/RheumatoidArthritis/JoinStatements.lean",
    "Parkinsons": f"--steps {E}/parkinsons_links.json BioLean/Stress/Parkinsons/Statements.lean "
                  f"--steps {E}/parkinsons_step_links.json BioLean/Stress/Parkinsons/StepStatements.lean "
                  f"--symptoms {E}/parkinsons_symptom_links.json BioLean/Stress/Parkinsons/SymptomStatements.lean "
                  f"--symptoms {E}/parkinsons_step_links.json BioLean/Stress/Parkinsons/StepStatements.lean "
                  f"--joins {E}/parkinsons_join_links.json BioLean/Stress/Parkinsons/JoinStatements.lean "
                  f"--through {E}/parkinsons_step_links.json --namespace BioLean.Stress.Parkinsons",
}


def test_step_chains_with_symptom_steps_render_with_the_mapping() -> None:
    from render_step_chains import mapped_steps

    models = json.loads((REPO_ROOT / "data/diseases/lean_models.json").read_text("utf-8"))["models"]
    for slug, cfg in models.items():
        name = next(m for m in cfg["lean_modules"] if m.endswith(".Chains")).split(".")[-2]
        if name in STEP_CHAINS and cfg.get("mapping_file") and mapped_steps(REPO_ROOT / cfg["mapping_file"]):
            assert f"--mapping {cfg['mapping_file']}" in STEP_CHAINS[name], slug


def test_every_step_chains_file_is_listed() -> None:
    found = {p.parent.name for p in [*REPO_ROOT.glob("BioLean/Lib/Diseases/*/Chains.lean"),
                                     REPO_ROOT / "BioLean/Stress/Parkinsons/Chains.lean"]
             if "render_step_chains.py" in p.read_text("utf-8").split("Do not edit")[0]}  # fmt: skip
    assert found == set(STEP_CHAINS)


@pytest.mark.parametrize("name", sorted(STEP_CHAINS))
def test_committed_step_chains_are_rendered(name: str, tmp_path: Path, monkeypatch: pytest.MonkeyPatch) -> None:
    # No stale Chains.lean (T2D, asthma and Parkinson's were, before G3.21a-d-i-t-d-b-b-b-c): rendering it again from
    # main's own inputs gives the committed file. Its sibling modules are copied beside a fresh output, so the lone
    # derivations they hold are seen as in the checkout.
    import shutil

    from render_step_chains import main

    monkeypatch.chdir(REPO_ROOT)  # the header names repo-relative paths
    folder = Path("BioLean/Stress/Parkinsons" if name == "Parkinsons" else f"{D}/{name}")
    for p in folder.glob("*.lean"):
        if p.name != "Chains.lean":
            shutil.copy(p, tmp_path / p.name)
    assert main([*STEP_CHAINS[name].split(), "--out", str(tmp_path / "Chains.lean")]) == 0
    assert (tmp_path / "Chains.lean").read_text("utf-8") == (folder / "Chains.lean").read_text("utf-8")


def test_render_step_chains_one_skeleton_file(tmp_path: Path) -> None:
    # G3.8n: a DisMech skeleton's links file holds step and symptom links; without --symptoms its `p_` links end chains.
    from render_step_chains import main

    def link(name: str, claim: str, checklist: str = "") -> dict:
        return {"id": name, "checklist": checklist, "lean": {"name": name, "claim": claim}}

    sk, sks = tmp_path / "sk.json", tmp_path / "Sk.lean"
    sk.write_text(json.dumps({"lean": {"namespace": "N"}, "links": [
        link("a_b", ".effect s_a .neg (.process s_b)"), link("b_w", ".effect s_b .pos (.phenotype p_w)")]}), encoding="utf-8")
    sks.write_text("def a_b : Statement where\ndef b_w : Statement where\n", encoding="utf-8")
    jl, js = tmp_path / "j.json", tmp_path / "J.lean"
    jl.write_text(json.dumps({"lean": {"namespace": "N"}, "links": [
        link("d_a", ".effect d .neg (.phenotype s_a)", "treatments")]}), encoding="utf-8")
    js.write_text("def d_a : Statement where\n", encoding="utf-8")
    out = tmp_path / "C.lean"
    assert main(["--steps", str(sk), str(sks), "--joins", str(jl), str(js), "--out", str(out), "--treatments"]) == 0
    text = out.read_text(encoding="utf-8")
    assert "def chain_a_b_b_w :=\n  viaProcess (lit a_b) (lit b_w)" in text
    assert "def chain_d_a_a_b_b_w :=" in text
    assert "chain_a_b :=" not in text  # a step link alone ends at no symptom
    assert text.count(f"import {'.'.join(sks.with_suffix('').parts)}") == 1
    # G3.8p: a hand-written symptoms file beside it; both its links and the skeleton's `p_` links end chains.
    sy, sys_ = tmp_path / "sy.json", tmp_path / "Sy.lean"
    sy.write_text(json.dumps({"lean": {"namespace": "N"}, "links": [
        link("b_c", ".effect s_b .pos (.phenotype p_c)", "symptoms")]}), encoding="utf-8")
    sys_.write_text("def b_c : Statement where\n", encoding="utf-8")
    assert main(["--steps", str(sk), str(sks), "--symptoms", str(sy), str(sys_), "--joins", str(jl), str(js),
                 "--out", str(out)]) == 0
    text = out.read_text(encoding="utf-8")
    assert "def chain_a_b_b_w :=" in text and "def chain_a_b_b_c :=\n  viaProcess (lit a_b) (lit b_c)" in text
    # The skeleton file given as --symptoms too: its `p_` links end each chain once, not as two chains of one name.
    assert main(["--steps", str(sk), str(sks), "--symptoms", str(sk), str(sks), "--joins", str(jl), str(js),
                 "--out", str(out)]) == 0
    assert out.read_text(encoding="utf-8").count("def chain_a_b_b_w :=") == 1


def test_render_step_chains_sign_to_sign(tmp_path: Path) -> None:
    # G3.30a: a sign-to-sign link (polyuria raises polydipsia) chains onto the link that ends at its cause sign.
    from render_step_chains import main

    def link(name: str, claim: str) -> dict:
        return {"id": name, "lean": {"name": name, "claim": claim}}

    sk, sks = tmp_path / "sk.json", tmp_path / "Sk.lean"
    sk.write_text(json.dumps({"lean": {"namespace": "N"}, "links": [
        link("a_b", ".effect s_a .pos (.phenotype s_b)"), link("b_u", ".effect s_b .pos (.phenotype p_u)"),
        link("u_d", ".effect p_u .pos (.phenotype p_d)")]}), encoding="utf-8")
    sks.write_text("".join(f"def {n} : Statement where\n" for n in ("a_b", "b_u", "u_d")), encoding="utf-8")
    jl, js = tmp_path / "j.json", tmp_path / "J.lean"
    jl.write_text(json.dumps({"lean": {"namespace": "N"}, "links": []}), encoding="utf-8")
    js.write_text("", encoding="utf-8")
    out = tmp_path / "C.lean"
    assert main(["--steps", str(sk), str(sks), "--joins", str(jl), str(js), "--out", str(out)]) == 0
    text = out.read_text(encoding="utf-8")
    assert "def chain_b_u_u_d :=\n  viaPhenotype (lit b_u) (lit u_d)" in text
    assert "def chain_a_b_b_u_u_d :=\n  viaPhenotype (lit a_b) (viaPhenotype (lit b_u) (lit u_d))" in text
    assert "def chain_a_b_b_u :=" in text  # the cause sign's own chain stays


def test_render_step_chains_mapped_step_ends_chains(tmp_path: Path) -> None:
    # G3.21a-d-i-t-d-b-b-b: a step the mapping file names as a checklist symptom (T1D: ketoacidosis is the step DKA)
    # ends chains as a `p_` symptom does, though no link leads on from it; it stays a step for chains through it.
    from render_step_chains import main

    def link(name: str, claim: str) -> dict:
        return {"id": name, "lean": {"name": name, "claim": claim}}

    sk, sks = tmp_path / "sk.json", tmp_path / "Sk.lean"
    sk.write_text(json.dumps({"lean": {"namespace": "N"}, "links": [
        link("a_l", ".effect s_a .pos (.phenotype s_l)"), link("l_k", ".effect s_l .pos (.phenotype s_k)"),
        link("a_h", ".effect s_a .pos (.phenotype s_h)"), link("h_u", ".effect s_h .pos (.phenotype p_u)")]}),
        encoding="utf-8")  # fmt: skip
    sks.write_text("".join(f"def {n} : Statement where\n" for n in ("a_l", "l_k", "a_h", "h_u")), encoding="utf-8")
    jl, js = tmp_path / "j.json", tmp_path / "J.lean"
    jl.write_text(json.dumps({"lean": {"namespace": "N"}, "links": []}), encoding="utf-8")
    js.write_text("", encoding="utf-8")
    mp = tmp_path / "m.tsv"
    mp.write_text("checklist\titem_id\titem_label\tlean_entity\tlean_curie\tnote\n"
                  "symptoms\tHP:1\tK\ts_k\t\t\nsymptoms\tHP:2\tH\ts_h\t\t\ngenes\tHGNC:1\tG\ts_l\t\t\n",
                  encoding="utf-8")  # fmt: skip
    out = tmp_path / "C.lean"
    args = ["--steps", str(sk), str(sks), "--joins", str(jl), str(js), "--out", str(out)]
    assert main(args) == 0
    assert "l_k" not in out.read_text(encoding="utf-8")  # without the mapping, s_k ends nothing
    assert main([*args, "--mapping", str(mp)]) == 0
    text = out.read_text(encoding="utf-8")
    assert "def chain_a_l_l_k :=\n  viaPhenotype (lit a_l) (lit l_k)" in text
    assert "def chain_l_k :=\n  lit l_k" in text  # a link into the step alone is a derivation: no joins file has it
    assert "def chain_a_h :=\n  lit a_h" in text
    assert "def chain_a_h_h_u :=" in text  # s_h stays a step for the chain through it
    assert "chain_a_l :=" not in text  # a genes row names no symptom step, so s_l ends nothing
    # a link out of the mapped step back into the chain (a cycle) is not walked through the end: no step twice
    sk.write_text(json.dumps({"lean": {"namespace": "N"}, "links": [
        link("a_l", ".effect s_a .pos (.phenotype s_l)"), link("l_k", ".effect s_l .pos (.phenotype s_k)"),
        link("k_a", ".effect s_k .pos (.phenotype s_a)")]}), encoding="utf-8")  # fmt: skip
    sks.write_text("".join(f"def {n} : Statement where\n" for n in ("a_l", "l_k", "k_a")), encoding="utf-8")
    assert main([*args, "--mapping", str(mp)]) == 0
    text = out.read_text(encoding="utf-8")
    assert "def chain_a_l_l_k :=" in text and "chain_k_a_a_l_l_k" not in text
