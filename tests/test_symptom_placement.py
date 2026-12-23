"""G3.15c: placing checklist symptoms a DisMech skeleton lacks under one of its steps, from HPO and UBERON."""
import json
import re
import sys
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts" / "diseases"))
import skeleton_chains as sc  # noqa: E402
import symptom_placement as sp  # noqa: E402
from dismech_skeleton import Link, Node, Skeleton  # noqa: E402

HP = """\
[Term]
id: HP:1
name: Pain
synonym: "Ache" EXACT layperson []

[Term]
id: HP:2
name: Bone pain
synonym: "Ostealgia" EXACT []
is_a: HP:1 ! Pain

[Term]
id: HP:3
name: Limb pain
is_a: HP:1

[Term]
id: HP:4
name: Abnormal kidney morphology
intersection_of: PATO:0000001
intersection_of: RO:0000052 UBERON:10 ! kidney

[Term]
id: HP:5
name: Nephropathy
is_a: HP:4

[Term]
id: HP:6
name: Gone
is_obsolete: true
"""
UBERON = """\
[Term]
id: UBERON:10
name: kidney
relationship: part_of UBERON:11 ! renal system

[Term]
id: UBERON:11
name: renal system
"""


def obos(tmp_path):
    (tmp_path / "hp.obo").write_text(HP)
    (tmp_path / "uberon.obo").write_text(UBERON)
    return sp.Obo(tmp_path / "hp.obo", "HP"), sp.Obo(tmp_path / "uberon.obo", "UBERON")


def skeleton():
    def step(ident, name, *annotations):
        return Node(ident, name, "phenotype", f"BIOLEAN:x.{ident}", "", "step", "noTerm", list(annotations))

    bone = step("s_boneInfarction", "Bone Infarction")
    renal = step("s_renalStorage", "Renal Storage", ("locations", "UBERON:11", "renal system", ""))
    pain = Node("p_bonePain", "Bone pain", "phenotype", "HP:2", "", "symptom")
    return Skeleton("x", "X.yaml", ("MONDO:1", "X disease"), [bone, renal], [pain], [], [],
                    [Link("boneInfarction__bonePain", bone, pain, "", [], [])])


def test_obo_reads_ancestors_names_and_structures(tmp_path):
    hp, uberon = obos(tmp_path)
    assert hp.ancestors("HP:2") == {"HP:1"} and "HP:6" not in hp.label
    assert hp.names("HP:2") == ["Bone pain", "Ostealgia"] and hp.names("HP:1") == ["Pain"]  # no layperson synonym
    assert hp.structures("HP:5") == {"UBERON:10"}  # from its nearest defined ancestor
    assert uberon.ancestors("UBERON:10") == set() and uberon.ancestors("UBERON:10", part_of=True) == {"UBERON:11"}


def test_placements_by_is_a_and_by_anatomy(tmp_path, monkeypatch):
    hp, uberon = obos(tmp_path)
    kept = {"HP:1": ("Pain", []), "HP:2": ("Bone pain", []), "HP:3": ("Limb pain", ["77"]), "HP:5": ("Nephropathy", [])}
    monkeypatch.setattr(sp, "kept_terms", lambda slug: kept)
    rows = {r["hpo_id"]: r for r in sp.placements(skeleton(), "x", hp, uberon)}
    assert set(rows) == {"HP:1", "HP:3", "HP:5"}  # bone pain is in the model
    assert rows["HP:1"]["isa_steps"] == "Bone Infarction" and "(child)" in rows["HP:1"]["isa_relative"]
    assert rows["HP:3"]["isa_steps"] == "" and rows["HP:3"]["hpoa_pmids"] == "77"  # a sibling places nothing
    assert rows["HP:5"]["anatomy_steps"] == "Renal Storage" and rows["HP:5"]["anatomy"] == "UBERON:10 kidney"


def test_a_step_the_mapping_file_makes_the_term_does_not_place_it(tmp_path, monkeypatch):
    """G3.43-b-a-c: CGD's mapping file says recurrent infections *is* step 7, so step 7 -> recurrent infections would
    be the step causing itself. A row matches by entity name or by CURIE, as `g3` matches it."""
    hp, uberon = obos(tmp_path)
    kept = {"HP:1": ("Pain", []), "HP:5": ("Nephropathy", [])}
    monkeypatch.setattr(sp, "kept_terms", lambda slug: kept)
    (tmp_path / "x.tsv").write_text("checklist\titem_id\titem_label\tlean_entity\tlean_curie\tnote\n"
                                    "symptoms\tHP:1\tPain\ts_boneInfarction\t\t\n"
                                    "symptoms\tHP:5\tNephropathy\t\tBIOLEAN:x.s_renalStorage\t\n")
    (tmp_path / "models.json").write_text(json.dumps({"models": {"x": {"mapping_file": "x.tsv"}}}))
    monkeypatch.setattr(sp, "REPO_ROOT", tmp_path)
    monkeypatch.setattr(sp.g3, "MODELS_PATH", tmp_path / "models.json")
    rows = {r["hpo_id"]: r for r in sp.placements(skeleton(), "x", hp, uberon)}
    assert rows["HP:1"]["isa_steps"] == "" and rows["HP:5"]["anatomy_steps"] == ""
    assert sp.placements(skeleton(), "y", hp, uberon)[0]["isa_steps"] == "Bone Infarction"  # no mapping file


def test_no_committed_symptom_link_starts_at_the_step_its_mapping_row_makes_the_symptom():
    models = json.loads(sp.g3.MODELS_PATH.read_text(encoding="utf-8"))["models"]
    for path in sorted((ROOT / "data" / "evidence").glob("*_symptom_links.json")):
        slug = path.name.removesuffix("_symptom_links.json")
        if not models.get(slug, {}).get("mapping_file"):
            continue
        rows = sp.g3.load_term_mappings(ROOT / models[slug]["mapping_file"])
        for x in json.loads(path.read_text(encoding="utf-8"))["links"]:
            agent = x["lean"]["claim"].split()[1]
            assert agent not in {e.lean_entity for e in rows.get(("symptoms", x["item_id"]), ())}, x["id"]


def test_naming_wants_whole_words():
    texts = {"1": "renal insufficiency followed", "2": "adrenal insufficiency followed", "3": "kidney failure"}
    assert sp.naming(["Renal insufficiency", "Kidney failure"], texts) == ["1", "3"]


def test_placed_links_are_chainable_and_seeded(tmp_path, monkeypatch):
    hp, uberon = obos(tmp_path)
    kept = {"HP:1": ("Pain", ["77"]), "HP:5": ("Nephropathy", [])}
    monkeypatch.setattr(sp, "kept_terms", lambda slug: kept)
    sk = skeleton()
    texts = {"10": "pain in bone", "11": "pain and nephropathy", "12": "no symptom"}
    data, lean = sp.placed_links(sk, "x", sp.placements(sk, "x", hp, uberon), hp, texts,
                                 {"Bone Infarction": {"11"}}, {})
    pain, kidney = data["links"]
    assert pain["id"] == "boneInfarction__pain" and pain["item_id"] == "HP:1" and pain["need"] == 1
    assert pain["seed_pmids"] == ["77", "11", "10"]  # HPO's paper, the step's own quoted paper, then the other
    assert kidney["agent"] == "Renal Storage" and kidney["seed_pmids"] == ["11"]
    assert kidney["placed_by"] == "anatomy: UBERON:10 kidney"
    assert "renal storage leads to nephropathy. The quote" in kidney["meaning"]
    assert "name nephropathy itself" in kidney["meaning"]
    assert all(sc.CLAIM.match(x["lean"]["claim"]) for x in data["links"])
    assert 'def p_pain : Entity .phenotype := ⟨"HP:1", "Pain"⟩' in lean
    again, _ = sp.placed_links(sk, "x", sp.placements(sk, "x", hp, uberon), hp, texts, {},
                               {"boneInfarction__pain": {"meaning": "by hand", "effect": "raises"}})
    assert again["links"][0]["meaning"] == "by hand"


def test_hand_placements_fill_what_no_import_places_and_add_to_the_rest(tmp_path, monkeypatch):
    """G3.12m: a person places a term no import does, under a step or a skeleton symptom (chained by viaPhenotype).
    G3.15p-gaucher-next-c: a term's own hand entry also adds a step beside an import's placement."""
    hp, uberon = obos(tmp_path)
    kept = {"HP:1": ("Pain", []), "HP:3": ("Limb pain", [])}
    monkeypatch.setattr(sp, "kept_terms", lambda slug: kept)
    monkeypatch.setattr(sp, "HAND", {"x": {"HP:1": [("Renal Storage", "beside is_a")],
                                           "HP:3": [("Bone pain", "limb bone pain")]}})
    monkeypatch.setattr(sp, "HAND_SEEDS", {"x": {"bonePain__limbPain": ["99"], "boneInfarction__pain": ["98"]}})
    sk = skeleton()
    data, lean = sp.placed_links(sk, "x", sp.placements(sk, "x", hp, uberon), hp, {}, {}, {})
    by = {x["item_id"]: x for x in data["links"][::-1]}  # a term's first link: the import's
    assert by["HP:1"]["agent"] == "Bone Infarction" and by["HP:1"]["placed_by"].startswith("is_a:")
    assert by["HP:1"]["seed_pmids"] == ["98"]  # hand seeds reach an imported placement too (G3.12n)
    assert [(x["agent"], x["placed_by"]) for x in data["links"] if x["item_id"] == "HP:1"][1:] == [
        ("Renal Storage", "hand (G3.12m): beside is_a")]
    limb = by["HP:3"]
    assert limb["agent"] == "Bone pain" and limb["placed_by"] == "hand (G3.12m): limb bone pain"
    assert limb["lean"]["claim"] == ".effect p_bonePain .pos (.phenotype p_limbPain)" and limb["seed_pmids"] == ["99"]
    assert "by a person" in data["_about"] and "by a person" in lean
    assert sc.chains(data["links"] + [{"id": "b", "lean": {"name": "st_b", "claim":
                     ".effect s_boneInfarction .pos (.phenotype p_bonePain)"}}], {"st_b", limb["lean"]["name"]})[0] == (
        limb["lean"]["name"], f"viaPhenotype (lit st_b) (lit {limb['lean']['name']})")


def test_a_hand_node_stands_between_a_step_and_the_symptoms_placed_on_it(tmp_path, monkeypatch):
    """G3.21a-d-f-a: an HPO term off the checklist (`HAND_NODE`) gets an entity and its own link from a step, and the
    terms placed on it chain through it by viaPhenotype; it is not a checklist row."""
    hp, uberon = obos(tmp_path)
    monkeypatch.setattr(sp, "kept_terms", lambda slug: {"HP:3": ("Limb pain", [])})
    monkeypatch.setattr(sp, "HAND_NODE", {"x": {"HP:4": ()}})
    monkeypatch.setattr(sp, "HAND", {"x": {"HP:4": [("Renal Storage", "storage injures the kidney")],
                                           "HP:3": [("Abnormal kidney morphology", "renal limb pain")]}})
    sk = skeleton()
    rows = sp.placements(sk, "x", hp, uberon)
    assert {r["hpo_id"] for r in rows} == {"HP:3"}
    data, lean = sp.placed_links(sk, "x", rows, hp, {}, {}, {})
    node, limb = data["links"]
    assert node["id"] == "renalStorage__abnormalKidneyMorphology" and node["item_id"] == "HP:4"
    assert limb["lean"]["claim"] == ".effect p_abnormalKidneyMorphology .pos (.phenotype p_limbPain)"
    assert lean.count("def p_abnormalKidneyMorphology ") == 1
    stated = {node["lean"]["name"], limb["lean"]["name"]}
    assert (limb["lean"]["name"], f"viaPhenotype (lit {node['lean']['name']}) (lit {limb['lean']['name']})") in \
        sc.chains(data["links"], stated)


def test_a_placed_term_can_be_the_agent_of_another_placed_term(tmp_path, monkeypatch):
    """G3.30a: a checklist term placed under a step may itself be a `HAND` agent (by its label), so a sign-to-sign
    link starts from a sign no DisMech step names, and chains through that term's own link by viaPhenotype."""
    hp, uberon = obos(tmp_path)
    kept = {"HP:3": ("Limb pain", []), "HP:5": ("Nephropathy", [])}
    monkeypatch.setattr(sp, "kept_terms", lambda slug: kept)
    monkeypatch.setattr(sp, "HAND", {"x": {"HP:5": [("Renal Storage", "storage injures the kidney")],
                                           "HP:3": [("Nephropathy", "renal limb pain")]}})
    sk = skeleton()
    data, lean = sp.placed_links(sk, "x", sp.placements(sk, "x", hp, uberon), hp, {}, {}, {})
    by = {x["id"]: x for x in data["links"]}
    kidney, limb = by["renalStorage__nephropathy"], by["nephropathy__limbPain"]
    assert limb["lean"]["claim"] == ".effect p_nephropathy .pos (.phenotype p_limbPain)"
    assert kidney["lean"]["claim"].endswith("(.phenotype p_nephropathy)") and lean.count("def p_nephropathy ") == 1
    assert (limb["lean"]["name"], f"viaPhenotype (lit {kidney['lean']['name']}) (lit {limb['lean']['name']})") in \
        sc.chains(data["links"], {kidney["lean"]["name"], limb["lean"]["name"]})


def test_a_hand_node_off_hpo_takes_the_names_given(tmp_path, monkeypatch):
    """G3.15ah-d: where HPO has no term for the intermediate, a local id takes the names given (label first), which
    seed the search and word its meaning."""
    hp, uberon = obos(tmp_path)
    monkeypatch.setattr(sp, "kept_terms", lambda slug: {"HP:3": ("Limb pain", [])})
    node_id = "BIOLEAN:x.dopaminergic_deficit"
    monkeypatch.setattr(sp, "HAND_NODE", {"x": {node_id: ("Dopaminergic deficit", "dopamine deficiency")}})
    monkeypatch.setattr(sp, "HAND", {"x": {node_id: [("Renal Storage", "storage lowers dopamine")],
                                           "HP:3": [("Dopaminergic deficit", "low dopamine gives limb pain")]}})
    sk = skeleton()
    data, lean = sp.placed_links(sk, "x", sp.placements(sk, "x", hp, uberon), hp,
                                 {"10": "a dopamine deficiency", "11": "nothing"}, {}, {})
    node, limb = data["links"]
    assert node["item_id"] == node_id and node["target"] == "Dopaminergic deficit" and node["seed_pmids"] == ["10"]
    assert "leads to dopaminergic deficit (or: dopamine deficiency)." in node["meaning"]
    assert f'def p_dopaminergicDeficit : Entity .phenotype := ⟨"{node_id}", "Dopaminergic deficit"⟩' in lean
    assert limb["lean"]["claim"] == ".effect p_dopaminergicDeficit .pos (.phenotype p_limbPain)"
    assert (limb["lean"]["name"], f"viaPhenotype (lit {node['lean']['name']}) (lit {limb['lean']['name']})") in \
        sc.chains(data["links"], {node["lean"]["name"], limb["lean"]["name"]})


def test_a_hand_root_is_a_variant_cause_that_starts_its_own_chains(tmp_path, monkeypatch):
    """G3.43-c-a-d-b: a hand root (`HAND_ROOT`, a lesion such as a contiguous-gene deletion) gets a variant entity
    with no placement of its own; terms placed on it start their derivation there (a cause, not a sign g3.py drops)."""
    hp, uberon = obos(tmp_path)
    monkeypatch.setattr(sp, "kept_terms", lambda slug: {"HP:3": ("Limb pain", [])})
    root_id = "BIOLEAN:x.deletion"
    monkeypatch.setattr(sp, "HAND_ROOT", {"x": {root_id: "Contiguous-Gene Deletion at 1q1"}})
    monkeypatch.setattr(sp, "HAND", {"x": {"HP:3": [("Contiguous-Gene Deletion at 1q1", "a co-deleted gene")]}})
    sk = skeleton()
    data, lean = sp.placed_links(sk, "x", sp.placements(sk, "x", hp, uberon), hp, {}, {}, {})
    (limb,) = data["links"]
    assert limb["id"] == "contiguousGeneDeletionAt1q1__limbPain" and limb["effect"] == "raises"
    assert limb["lean"]["claim"] == ".effect v_contiguousGeneDeletionAt1q1 .pos (.phenotype p_limbPain)"
    assert f'def v_contiguousGeneDeletionAt1q1 : Entity .variant := ⟨"{root_id}", "Contiguous-Gene Deletion at 1q1"⟩' \
        in lean
    assert sc.chains(data["links"], {limb["lean"]["name"]}) == [(limb["lean"]["name"], f"lit {limb['lean']['name']}")]
    monkeypatch.setitem(sp.DROPPED, "x", {"contiguousGeneDeletionAt1q1__limbPain"})  # every link of the root dropped
    data, lean = sp.placed_links(sk, "x", sp.placements(sk, "x", hp, uberon), hp, {}, {}, {})
    assert data["links"] == [] and "v_contiguousGeneDeletionAt1q1" not in lean


def test_committed_symptom_links_name_checklist_terms_on_skeleton_steps():
    for path in sorted((ROOT / "data" / "evidence").glob("*_symptom_links.json")):
        data = json.loads(path.read_text(encoding="utf-8"))
        if "symptom_placement.py" not in data.get("_about", ""):
            continue
        slug = path.name.removesuffix("_symptom_links.json")
        kept = sp.kept_terms(slug)
        for x in data["links"]:
            if x["item_id"] not in sp.HAND_NODE.get(slug, ()):  # a hand intermediate is off the checklist
                assert x["item_id"] in kept and kept[x["item_id"]][0] == x["target"], x["id"]
            assert sc.CLAIM.match(x["lean"]["claim"]) and x["placed_by"], x["id"]
            assert x["target"].lower() in x["meaning"].lower(), x["id"]  # D5: the meaning names the symptom itself


def test_a_synonym_missing_the_qualifier_or_naming_a_broader_term_is_dropped(tmp_path):
    """G3.12r-l: HPO's legacy EXACT synonyms can name a broader sign ("Pulmonary infection" on Recurrent pneumonia);
    a meaning that lists one lets a quote on the broader sign pass."""
    (tmp_path / "hp.obo").write_text("""\
[Term]
id: HP:1
name: Lower respiratory tract infection
synonym: "Infections, chest" EXACT []

[Term]
id: HP:2
name: Recurrent pneumonia
synonym: "Multiple pulmonary infections" EXACT []
synonym: "Pulmonary infections" EXACT []
synonym: "Chronic pneumonia" EXACT []
synonym: "Pneumonia, recurrent episodes" EXACT []
is_a: HP:3

[Term]
id: HP:3
name: Pneumonia
synonym: "Lung inflammation" EXACT []
synonym: "Chest infections" EXACT []
synonym: "PNA" EXACT abbreviation []
is_a: HP:1
""")
    hp = sp.Obo(tmp_path / "hp.obo", "HP")
    assert hp.names("HP:2") == ["Recurrent pneumonia", "Multiple pulmonary infections", "Pneumonia, recurrent episodes"]
    assert hp.names("HP:3") == ["Pneumonia", "Lung inflammation", "PNA"]  # "Chest infections" names HP:1
    assert not sp.widens("Early-onset non-progressive night blindness", "Congenital stationary night blindness", set())
    assert sp.widens("Reduced progressive sperm motility", "Non-progressive sperm motility", set())
    assert not sp.widens("Bruising susceptibility", "Bruisability", set())  # "susceptibility" only keeps recurrence
    assert not sp.widens("Stage 5 chronic kidney disease", "End-stage renal disease", set())
    assert sp.widens("Generalized myoclonic seizure", "Myoclonus seizures", set())
    assert not sp.widens("Generalized hypotonia", "Hypotonia, generalised", set())


HPO_OBO = sp.DEFAULT_CACHE_DIR / "hp-base.obo"


@pytest.mark.skipif(not HPO_OBO.exists(), reason="hp-base.obo not cached (symptom_placement.py measure fetches it)")
def test_no_symptom_meaning_lists_a_synonym_that_widens_it():
    """Every placed link's meaning, as written in its links file, lists none of the exact synonyms `Obo.names` drops
    (G3.12r-l)."""
    hp = sp.Obo(HPO_OBO, "HP")
    for path in sorted((ROOT / "data" / "evidence").glob("*_symptom_links.json")):
        for x in json.loads(path.read_text(encoding="utf-8"))["links"]:
            symptom = x["meaning"].split(" leads to ", 1)[-1]  # past the step's own "(or: ...)", if it has one
            if (listed := re.search(r" \(or: (.+?)\)\. ", symptom)) is None or x["item_id"] not in hp.label:
                continue
            rest = ", " + listed[1].lower() + ", "
            for name in sorted(hp.names(x["item_id"]), key=len, reverse=True):  # a kept name may hold a dropped one
                rest = rest.replace(f", {name.lower()}, ", ", , ")
            for name in set(hp.synonyms[x["item_id"]]) - set(hp.names(x["item_id"])):
                assert f", {name.lower()}, " not in rest, (x["id"], name)


def test_a_placed_link_words_its_step_as_the_earlier_search_did(tmp_path, monkeypatch):
    monkeypatch.setattr(sp.sl, "EVIDENCE_DIR", tmp_path)
    note = '"A and B" is one DisMech step with two parts; a quote names it if it names either part (a, or b).'
    (tmp_path / "x_links.json").write_text(json.dumps({"links": [{"agent": "A and B", "meaning": (
        f"In X disease, a or b in the kidney leads to proteinuria. {note} The quote must name both ends.")}]}))
    wording = sp.step_wording("x", "X disease")
    assert wording == {"A and B": ("a or b in the kidney", note + " ")}
    got = sp.symptom_meaning("X disease", "A and B", ["Bone pain", "Ostealgia"], False, wording["A and B"])
    assert got.startswith(f"In X disease, a or b in the kidney leads to bone pain (or: Ostealgia). {note} The quote must")


def test_a_step_note_stops_before_the_other_ends_wording(tmp_path, monkeypatch):
    monkeypatch.setattr(sp.sl, "EVIDENCE_DIR", tmp_path)
    note = '"A and B" is one DisMech step with two parts; a quote names it if it names either part (a, or b).'
    note2 = '"C and D" is one DisMech step with two parts; a quote names it if it names either part (c, or d).'
    (tmp_path / "x_links.json").write_text(json.dumps({"links": [{"agent": "A and B", "meaning": (
        f"In X disease, a or b leads to kidney failure. First end: {note} Second end: renal failure. The quote must.")},
        {"agent": "C and D", "meaning": (f"In X disease, c leads to rickets. {note2} Here the first end must be c, not rickets. "
                                         "The quote must.")}]}))
    assert sp.step_wording("x", "X disease") == {"A and B": ("a or b", note + " "), "C and D": ("c", note2 + " ")}


def test_a_step_wording_never_runs_past_the_first_sentence(tmp_path, monkeypatch):
    """CGD (G3.43-b-a-b-a): a link worded "... forms granulomas, so ..." has no "leads to" in its first sentence, so
    the match ran on into that link's own demand on its target, which every step-8 placement then inherited."""
    monkeypatch.setattr(sp.sl, "EVIDENCE_DIR", tmp_path)
    (tmp_path / "x_links.json").write_text(json.dumps({"links": [
        {"agent": "A", "meaning": "In X disease, a forms b, so patients have c. The quote must name c itself and say "
                                  "that a causes or leads to it."},
        {"agent": "A", "meaning": "In X disease, a in tissues leads to d. The quote must name both ends."},
        {"agent": "E", "meaning": "In X disease, e makes f. The quote must name f and say e leads to it."}]}))
    assert sp.step_wording("x", "X disease") == {"A": ("a in tissues", "")}


def test_a_step_note_is_found_when_its_name_differs_in_case(tmp_path, monkeypatch):
    monkeypatch.setattr(sp.sl, "EVIDENCE_DIR", tmp_path)
    note = '"A and loss" is one DisMech step with two parts; a quote names it if it names either part (a, or b).'
    (tmp_path / "x_links.json").write_text(json.dumps({"links": [{"agent": "A and Loss", "meaning": (
        f"In X disease, a and loss leads to rickets. {note} The quote must name both ends.")}]}))
    assert sp.step_wording("x", "X disease") == {"A and Loss": ("a and loss", note + " ")}


def test_a_meaning_keeps_the_capitals_of_symbols_and_acronyms():
    assert sp.lowered("Abnormal circulating vitamin D concentration") == "abnormal circulating vitamin D concentration"
    assert sp.lowered("EMG: myopathic abnormalities") == "EMG: myopathic abnormalities"
    assert sp.lowered("Recurrent corneal erosions") == "recurrent corneal erosions"
    assert sp.lowered("Elevated circulating C-reactive protein concentration") == ("elevated circulating C-reactive "
                                                                                 "protein concentration")
    assert sp.lowered("Decreased circulating vitamin B12 concentration") == "decreased circulating vitamin B12 concentration"
    assert sp.lowered("Aplasia/Hypoplasia of the corpus callosum") == "aplasia/hypoplasia of the corpus callosum"
    assert sp.lowered("Type I diabetes mellitus") == "type I diabetes mellitus"


def test_a_branch_placement_stands_in_for_one_hand_entry_a_term(tmp_path, monkeypatch):
    """G3.21a-d-c: one `HAND_BRANCH` row places every checklist term under an HPO root; a term's own `HAND` entry wins
    (an empty one keeps it out), and a skeleton symptom no link reaches is placed on its own entity."""
    hp, uberon = obos(tmp_path)
    kept = {"HP:1": ("Pain", []), "HP:3": ("Limb pain", []), "HP:5": ("Nephropathy", [])}
    monkeypatch.setattr(sp, "kept_terms", lambda slug: kept)
    monkeypatch.setattr(sp, "HAND", {"x": {}})
    monkeypatch.setattr(sp, "HAND_BRANCH", {"x": [("HP:1", "Renal Storage", "ignored for pain: is_a places it"),
                                                  ("HP:4", "Bone Infarction", "ignored: anatomy places it")]})
    sk = skeleton()
    sk.symptoms.append(Node("p_limbAche", "Limb ache", "phenotype", "HP:3", "", "symptom"))  # named, but no link
    rows = sp.placements(sk, "x", hp, uberon)
    assert {r["hpo_id"] for r in rows} == {"HP:1", "HP:3", "HP:5"}
    data, lean = sp.placed_links(sk, "x", rows, hp, {}, {}, {})
    by = {x["item_id"]: x for x in data["links"]}
    assert by["HP:1"]["agent"] == "Bone Infarction" and by["HP:5"]["agent"] == "Renal Storage"  # the imports' steps
    limb = by["HP:3"]
    assert limb["agent"] == "Renal Storage" and limb["placed_by"].startswith("hand, HPO branch HP:1 Pain (G3.21a-d-c)")
    assert limb["lean"]["claim"].endswith("(.phenotype p_limbAche)") and "p_limbAche" not in lean and "p_pain" in lean
    monkeypatch.setattr(sp, "HAND", {"x": {"HP:3": []}})
    data, _ = sp.placed_links(sk, "x", rows, hp, {}, {}, {})
    assert "HP:3" not in {x["item_id"] for x in data["links"]}


def test_a_branch_does_not_place_a_term_under_the_step_its_mapping_row_makes_it(tmp_path, monkeypatch):
    """G3.43-b-a-b: a branch rooted at or above a term the mapping file says *is* a step (CGD: Unusual infection, above
    recurrent infections, which is step 7) does not link that step to it, as the imports do not."""
    hp, uberon = obos(tmp_path)
    kept = {"HP:1": ("Pain", []), "HP:3": ("Limb pain", [])}
    monkeypatch.setattr(sp, "kept_terms", lambda slug: kept)
    monkeypatch.setattr(sp, "HAND", {"x": {}})
    monkeypatch.setattr(sp, "HAND_BRANCH", {"x": [("HP:1", "Renal Storage", "pain under the kidney")]})
    (tmp_path / "x.tsv").write_text("checklist\titem_id\titem_label\tlean_entity\tlean_curie\tnote\n"
                                    "symptoms\tHP:3\tLimb pain\ts_renalStorage\t\t\n")
    (tmp_path / "models.json").write_text(json.dumps({"models": {"x": {"mapping_file": "x.tsv"}}}))
    monkeypatch.setattr(sp, "REPO_ROOT", tmp_path)
    monkeypatch.setattr(sp.g3, "MODELS_PATH", tmp_path / "models.json")
    sk = skeleton()
    rows = sp.placements(sk, "x", hp, uberon)
    data, _ = sp.placed_links(sk, "x", rows, hp, {}, {}, {})
    assert {x["item_id"] for x in data["links"]} == {"HP:1"}  # pain by is_a; limb pain is the step itself


def test_hand_symptom_links_finds_the_symptom_by_its_lean_target():
    written = [
        {"id": "a__p_x", "hand": True, "lean": {"claim": ".effect s_a .pos (.phenotype p_x)"}},
        {"id": "a__p_y", "lean": {"claim": ".effect s_a .pos (.phenotype p_y)"}},  # not a hand link
        {"id": "a__s_b", "hand": True, "lean": {"claim": ".effect s_a .pos (.phenotype s_b)"}},  # a step
    ]
    assert sp.hand_symptom_links(written, {"p_x": "HP:1", "p_y": "HP:2"}) == [("HP:1", "a__p_x")]


def test_a_skeleton_symptom_a_hand_link_reaches_is_not_placed_again(tmp_path, monkeypatch):
    """G3.15ad: achondroplasia's hand links (G3.15n) sit in the skeleton links file, which DisMech's links do not show."""
    hp, uberon = obos(tmp_path)
    monkeypatch.setattr(sp, "kept_terms", lambda slug: {"HP:3": ("Limb pain", [])})
    monkeypatch.setattr(sp.sl, "EVIDENCE_DIR", tmp_path)
    sk = skeleton()
    sk.symptoms.append(Node("p_limbAche", "Limb ache", "phenotype", "HP:3", "", "symptom"))  # named, but no link
    assert [r["hpo_id"] for r in sp.placements(sk, "x", hp, uberon)] == ["HP:3"]
    (tmp_path / "x_links.json").write_text(json.dumps({"links": [{"id": "h", "hand": True, "lean": {
        "claim": ".effect s_boneInfarction .pos (.phenotype p_limbAche)"}}]}))
    assert sp.placements(sk, "x", hp, uberon) == []


def test_a_hand_entity_sign_a_hand_link_reaches_is_not_placed_again(tmp_path, monkeypatch):
    """G3.41-b: Huntington's hyperactivity has its entity in HandEntities.lean, not the skeleton, and a hand link in
    the skeleton links file reaches it; placing it again would define its entity twice."""
    hp, uberon = obos(tmp_path)
    monkeypatch.setattr(sp, "kept_terms", lambda slug: {"HP:3": ("Limb pain", [])})
    monkeypatch.setattr(sp.sl, "EVIDENCE_DIR", tmp_path)
    monkeypatch.setattr(sp, "LEAN_DIR", tmp_path)
    monkeypatch.setattr(sp, "module_name", lambda slug: "X")
    (tmp_path / "x_links.json").write_text(json.dumps({"links": [{"id": "h", "hand": True, "lean": {
        "claim": ".effect s_boneInfarction .pos (.phenotype p_limbPain)"}}]}))
    sk = skeleton()
    assert [r["hpo_id"] for r in sp.placements(sk, "x", hp, uberon)] == ["HP:3"]
    (tmp_path / "X").mkdir()
    (tmp_path / "X" / "HandEntities.lean").write_text('def p_limbPain : Entity .phenotype := ⟨"HP:3", "Limb pain"⟩\n')
    assert sp.hand_entities("x") == {"p_limbPain": "HP:3"}
    assert sp.placements(sk, "x", hp, uberon) == []


def test_a_named_for_function_step_says_lowers_only_without_hand_wording(tmp_path, monkeypatch):
    """G3.15p-gaucher-next-j: a step named for its function reads "loss of <step> leads to" and so "lowers"; once a
    skeleton link words it as the disease state ("disturbed ... leads to"), the link "raises", as its meaning says,
    whatever `effect` the old file had. The Lean claim keeps the function's `.neg` either way."""
    hp, uberon = obos(tmp_path)
    monkeypatch.setattr(sp, "kept_terms", lambda slug: {"HP:5": ("Nephropathy", [])})
    monkeypatch.setattr(sp.sl, "EVIDENCE_DIR", tmp_path)
    monkeypatch.setattr(sp.sl, "flipped", lambda node: node.name == "Renal Storage")
    sk = skeleton()

    def link(old):
        data, _ = sp.placed_links(sk, "x", sp.placements(sk, "x", hp, uberon), hp, {}, {}, old)
        return data["links"][0]

    bare = link({})
    assert bare["effect"] == "lowers" and "loss of renal storage leads to nephropathy" in bare["meaning"]
    (tmp_path / "x_links.json").write_text(json.dumps({"links": [{"agent": "Renal Storage", "meaning": (
        "In X disease, disturbed renal storage leads to proteinuria. The quote must name both ends.")}]}))
    worded = link({bare["id"]: dict(bare, meaning="kept")})
    assert worded["effect"] == "raises" and worded["meaning"] == "kept"
    fresh = link({bare["id"]: {"effect": "lowers"}})
    assert fresh["effect"] == "raises" and fresh["meaning"].startswith("In X disease, disturbed renal storage leads to nephropathy.")
    assert worded["lean"]["claim"] == bare["lean"]["claim"] == ".effect s_renalStorage .neg (.phenotype p_nephropathy)"


def test_a_hand_agent_named_like_a_skeleton_symptom_can_mean_the_step(tmp_path, monkeypatch):
    """G3.12r-j: a step and a skeleton symptom share a name (cystic fibrosis: CF-Related Diabetes). A hand agent of that
    name is the symptom unless `HAND_STEP_AGENT` lists it; then the link starts at the step, so chains into it go on."""
    hp, _ = obos(tmp_path)
    monkeypatch.setattr(sp, "HAND", {"x": {"HP:3": [("Renal Storage", "why")]}})
    monkeypatch.setattr(sp, "HAND_BRANCH", {})
    sk = skeleton()
    sk.symptoms.append(Node("p_renalStorage", "Renal Storage", "phenotype", "HP:5", "", "symptom"))
    row = {"slug": "x", "hpo_id": "HP:3", "label": "Limb pain", "isa_relative": "", "isa_steps": "", "anatomy": "",
           "anatomy_steps": "", "hpoa_pmids": ""}
    monkeypatch.setattr(sp, "HAND_STEP_AGENT", set())
    data, _ = sp.placed_links(sk, "x", [row], hp, {}, {}, {})
    assert data["links"][0]["lean"]["claim"].startswith(".effect p_renalStorage ")
    monkeypatch.setattr(sp, "HAND_STEP_AGENT", {("x", "Renal Storage")})
    data, _ = sp.placed_links(sk, "x", [row], hp, {}, {}, {})
    assert data["links"][0]["lean"]["claim"].startswith(".effect s_renalStorage ")


def test_a_plain_rerun_keeps_the_files_order_and_each_links_seeds():
    """G3.43-b-a-d: a plain `links` rerun (`ids` None) is `--ids` for every placement: the file's order, new links at
    the end, a link no longer placed dropped, and a kept link's seeds and cached papers frozen (the marks the cached
    "earlier quoted papers" come from grow with every search)."""
    def link(i, seeds, cached, **hand):
        return {"id": i, "seed_pmids": seeds, "imported_pmids": {"k": cached}, **hand}

    by_hand = {"seed_sentences": {"2": ["found"]}, "query_filter": "q"}
    old = [link("b", ["5"], ["5"]), link("gone", ["4"], []), link("a", ["1", "2"], ["2"], **by_hand)]
    new = [link("a", ["1", "2", "9"], ["9"]), link("b", ["5", "6"], ["6"]), link("c", ["8"], ["8"])]
    out = sp.only(old, new, None, {"a": ["7"]})
    assert [x["id"] for x in out] == ["b", "a", "c"]
    assert out[0] == old[0] and out[2] == new[2]
    assert out[1] == link("a", ["1", "2", "7"], ["2"], **by_hand)  # plus its new hand seed; the drifted "9" not added


def test_a_dropped_placement_is_not_written_and_its_term_gets_no_entity(tmp_path, monkeypatch):
    hp, uberon = obos(tmp_path)
    monkeypatch.setattr(sp, "kept_terms", lambda slug: {"HP:1": ("Pain", []), "HP:5": ("Nephropathy", [])})
    sk = skeleton()
    rows = sp.placements(sk, "x", hp, uberon)
    monkeypatch.setitem(sp.DROPPED, "x", {"boneInfarction__pain"})
    data, lean = sp.placed_links(sk, "x", rows, hp, {}, {}, {})
    assert [x["id"] for x in data["links"]] == ["renalStorage__nephropathy"]
    assert "p_pain" not in lean and "p_nephropathy" in lean


def cached_for_rerun() -> bool:
    sp.bl.URL["uberon"] = sp.UBERON_URL  # as `ontologies` sets it
    uberon = sp.bl.cache_path("uberon")
    files = {s: f for s, _, f in sp.sl.pinned_diseases()}
    return HPO_OBO.exists() and uberon.exists() and all(
        (sp.DEFAULT_CACHE_DIR / "dismech" / files[s]).exists() for s in sp.SLUGS)


@pytest.mark.skipif(not cached_for_rerun(), reason="hp-base.obo, UBERON or the DisMech files not cached")
def test_a_plain_rerun_rewrites_the_committed_files_byte_for_byte():
    """G3.43-b-a-d: each committed symptom links file and its entities module is what a plain `links` rerun writes.
    The one paper text names every checklist term, so each link finds a cached paper: a kept link must ignore it."""
    hp, uberon = sp.ontologies(sp.DEFAULT_CACHE_DIR)
    for slug in sp.SLUGS:
        texts = {"99999999": " ".join(label for label, _ in sp.kept_terms(slug).values()).lower()}
        data, lean = sp.rerun(sp.sl.load(slug), slug, hp, uberon, texts, {})
        text = sp.links_path(slug).read_text(encoding="utf-8")
        assert json.dumps(data, indent=sp.lf.indent_of(text), ensure_ascii=False) + "\n" == text, slug
        assert lean == sp.entities_path(slug).read_text(encoding="utf-8"), slug
