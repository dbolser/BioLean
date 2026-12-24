"""G3.12f: a skeleton disease's DisMech links as a links file for the evidence search."""
from __future__ import annotations

import json
import re
import sys
from pathlib import Path

import pytest
import yaml

REPO_ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(REPO_ROOT / "scripts" / "diseases"))
import dismech_skeleton as ds  # noqa: E402
import skeleton_chains as sc  # noqa: E402
import skeleton_links as sl  # noqa: E402

DOC = yaml.safe_load(
    r"""
name: Toy Bleeding
disease_term: {term: {id: "MONDO:0000002", label: toy bleeding}}
pathophysiology:
  - name: Factor Deficiency
    gene: {term: {id: "hgnc:1", label: F1}}
    biological_processes:
      - {term: {id: "GO:0007596", label: blood coagulation}, modifier: DECREASED}
      - {term: {id: "GO:0007597", label: intrinsic pathway}, modifier: DECREASED}
    downstream:
      - target: Impaired Clotting
        evidence:
          - {reference: "PMID:111", supports: SUPPORT, snippet: s}
          - {reference: "PMID:111", supports: SUPPORT, snippet: again}
          - {reference: "PMID:222", supports: REFUTE, snippet: against}
  - name: Impaired Clotting
    biological_processes:
      - {term: {id: "GO:0007596", label: blood coagulation}, modifier: DECREASED}
    downstream:
      - target: Weak Clot
      - target: Bleeds
  - name: Weak Clot
    biological_processes:
      - {term: {id: "GO:0072378", label: "blood coagulation, fibrin clot formation"}, modifier: DECREASED}
    downstream:
      - target: Bleeds
  - name: Busy Platelets
    biological_processes:
      - {term: {id: "GO:0030168", label: platelet activation}, modifier: INCREASED}
    downstream:
      - target: Bleeds
phenotypes:
  - name: Bleeds
    phenotype_term: {term: {id: "HP:0001892", label: Abnormal bleeding}}
"""
)


def links() -> dict[str, dict]:
    data = sl.links_file(ds.convert(DOC, "toy_bleeding", "Toy.yaml"))
    return {link["id"]: link for link in data["links"]}


def test_a_step_marked_decreased_on_its_own_term_flips_the_sign():
    got = {i: link["lean"]["claim"] for i, link in links().items()}
    assert got == {
        # a local step (two terms) into a flipped one: one flip, lowers
        "factorDeficiency__impairedClotting": ".effect s_factorDeficiency .neg (.process s_impairedClotting)",
        # two flipped steps: raises
        "impairedClotting__weakClot": ".effect s_impairedClotting .pos (.process s_weakClot)",
        # a flipped step into a symptom: less coagulation, more bleeding
        "impairedClotting__bleeds": ".effect s_impairedClotting .neg (.phenotype p_bleeds)",
        "weakClot__bleeds": ".effect s_weakClot .neg (.phenotype p_bleeds)",
        # INCREASED is not a flip
        "busyPlatelets__bleeds": ".effect s_busyPlatelets .pos (.phenotype p_bleeds)",
    }


def test_text_seeds_and_need():
    got = links()
    one = got["factorDeficiency__impairedClotting"]
    assert one["lean"]["text"] == "factor deficiency lowers blood coagulation"
    assert one["lean"]["name"] == "st_factorDeficiency_impairedClotting"
    assert got["impairedClotting__bleeds"]["lean"]["text"] == "blood coagulation lowers abnormal bleeding"
    assert one["seed_pmids"] == ["111"]  # supporting PMIDs, once each; the refuting one is left out
    assert one["effect"] == "raises" and one["need"] == 1  # DisMech's reading, by step name
    assert one["agent"] == "Factor Deficiency" and one["target"] == "Impaired Clotting"
    assert "toy bleeding" in one["meaning"] and "factor deficiency" in one["meaning"]


def test_hand_seeds_follow_dismech_seeds(monkeypatch):
    """G3.12n: papers a person found are read after DisMech's, once each."""
    monkeypatch.setattr(sl, "HAND_SEEDS", {"toy_bleeding": {"factorDeficiency__impairedClotting": ["111", "222"]}})
    assert links()["factorDeficiency__impairedClotting"]["seed_pmids"] == ["111", "222"]


def test_spliced_seeds_and_their_sentences_survive_a_rerun(tmp_path):
    """G3.28-b: `sentence_search.py seed` spliced 5 papers into cystic_fibrosis_links.json's mucus plugging link and
    the rerun dropped them (no HAND_SEEDS entry). A rerun keeps a link's old seeds in their order, its
    `seed_sentences` after `seed_pmids` and its `query_filter`; an untouched link is written as before, at the file's
    own indent."""
    sk = ds.convert(DOC, "toy_bleeding", "Toy.yaml")
    first = sl.links_file(sk)
    path = tmp_path / "toy_links.json"
    path.write_text(json.dumps(first, indent=2) + "\n")
    sl.lf.write(path, sl.links_file(sk, sl.lf.read(path)))
    assert path.read_text() == json.dumps(first, indent=2) + "\n"  # a rerun that changes nothing rewrites nothing
    old = sl.lf.read(path)
    old["factorDeficiency__impairedClotting"] |= {"seed_pmids": ["999"], "seed_sentences": {"999": ["F1 loss."]},
                                                  "query_filter": "toy"}
    got = {x["id"]: x for x in sl.links_file(sk, old)["links"]}
    one = got["factorDeficiency__impairedClotting"]
    assert one["seed_pmids"] == ["999", "111"] and one["seed_sentences"] == {"999": ["F1 loss."]}  # old first, then DisMech's
    assert list(one).index("seed_sentences") == list(one).index("seed_pmids") + 1 and list(one)[-1] == "query_filter"
    assert got["impairedClotting__bleeds"] == {x["id"]: x for x in first["links"]}["impairedClotting__bleeds"]


def test_hand_written_meaning_survives_a_rerun():
    sk = ds.convert(DOC, "toy_bleeding", "Toy.yaml")
    old = {"weakClot__bleeds": {"meaning": "by hand", "target": "Bleeding (HP:0001892)"}}
    got = {link["id"]: link for link in sl.links_file(sk, old)["links"]}
    assert got["weakClot__bleeds"]["meaning"] == "by hand"
    assert got["weakClot__bleeds"]["target"] == "Bleeding (HP:0001892)"  # a target narrowed to its term (G3.17g-a-next-2-ms-genes-c-next-b)
    assert got["busyPlatelets__bleeds"]["meaning"] != "by hand"
    assert got["busyPlatelets__bleeds"]["target"] != "Bleeding (HP:0001892)"


def test_committed_links_files_parse_for_the_chainer():
    # Every claim of a committed skeleton links file is in the shape skeleton_chains.py reads.
    for slug in ("hemophilia_a", "atypical_hemolytic_uremic_syndrome"):
        data = json.loads((REPO_ROOT / "data" / "evidence" / f"{slug}_links.json").read_text(encoding="utf-8"))
        for link in data["links"]:
            assert sc.CLAIM.match(link["lean"]["claim"]), link["id"]
            assert link["need"] == 1 and link["meaning"]


T2D = yaml.safe_load(
    r"""
name: Toy Diabetes
disease_term: {term: {id: "MONDO:0000003", label: toy diabetes}}
pathophysiology:
  - name: Beta Cell Dysfunction
    biological_processes:
      - {term: {id: "GO:0030073", label: insulin secretion}}
    downstream:
      - target: Chronic Hyperglycemia
  - name: Chronic Hyperglycemia
    biological_processes:
      - {term: {id: "GO:0042593", label: glucose homeostasis}, modifier: ABNORMAL}
    downstream:
      - target: Retinopathy
  - name: Tissue Inflammation
    biological_processes:
      - {term: {id: "GO:0006954", label: inflammatory response}, modifier: INCREASED}
      - {term: {id: "GO:0032640", label: tumor necrosis factor production}, modifier: INCREASED}
    downstream:
      - target: Insulin-Stimulated Adipocyte Fatty Acid Uptake via FATP1
  - name: Insulin-Stimulated Adipocyte Fatty Acid Uptake via FATP1
    biological_processes:
      - {term: {id: "GO:0044539", label: long-chain fatty acid import into cell}, modifier: DECREASED}
      - {term: {id: "GO:0008286", label: insulin receptor signaling pathway}}
phenotypes:
  - name: Retinopathy
    phenotype_term: {term: {id: "HP:0000488", label: Retinopathy}}
"""
)


def test_a_loss_named_by_the_step_flips_the_sign_and_abnormal_makes_the_step_local():
    # G3.8i: DisMech's type 2 diabetes file marks no step DECREASED, but "Beta Cell Dysfunction" is GO's insulin
    # secretion (the name says the loss), and a local step named for a function whose process is DECREASED (FATP1
    # uptake) is that function. "Chronic Hyperglycemia" is glucose homeostasis marked only ABNORMAL, which gives no
    # direction, so the step is its own local phenotype and is not flipped (PR 132 review).
    data = sl.links_file(ds.convert(T2D, "toy_diabetes", "Toy.yaml"))
    got = {link["id"]: link["lean"]["claim"] for link in data["links"]}
    assert got == {
        "betaCellDysfunction__chronicHyperglycemia": ".effect s_betaCellDysfunction .neg (.phenotype s_chronicHyperglycemia)",
        "chronicHyperglycemia__retinopathy": ".effect s_chronicHyperglycemia .pos (.phenotype p_retinopathy)",
        "tissueInflammation__insulinStimulatedAdipocyteFattyAcidUptakeViaFATP1":
            ".effect s_tissueInflammation .neg (.phenotype s_insulinStimulatedAdipocyteFattyAcidUptakeViaFATP1)",
    }
    # the search text reads in step-name terms: inflammation lowers the uptake the FATP1 step is named for (PR 111)
    effects = {link["id"]: link["effect"] for link in data["links"]}
    assert effects["tissueInflammation__insulinStimulatedAdipocyteFattyAcidUptakeViaFATP1"] == "lowers"
    assert effects["chronicHyperglycemia__retinopathy"] == "raises"


def test_asthma_sirt1_protects():
    # G3.8n: DisMech's SIRT1 step "exerts protective effects in asthma"; its four links lower their targets, and
    # the default meaning says so.
    data = json.loads((REPO_ROOT / "data" / "evidence" / "asthma_links.json").read_text(encoding="utf-8"))
    sirt1 = [link for link in data["links"] if link["id"].startswith("sirt1")]
    assert len(sirt1) == 4 and all(link["effect"] == "lowers" and ".neg " in link["lean"]["claim"] for link in sirt1)
    others = [link for link in data["links"] if not link["id"].startswith("sirt1")]
    assert all(link["effect"] == "raises" and ".pos " in link["lean"]["claim"] for link in others)
    assert "lowers" in sl.meaning("asthma", "A", "B", "lowers")


def test_a_compound_step_name_lets_a_quote_name_one_part():
    # G3.21a-d-i-t-d-a-a-c: no sentence names "X and Y" whole, so the default meaning lets one part name a local step
    plain = sl.meaning("toy disease", "Endothelial Dysfunction", "Plaque Rupture", local=(True, True))
    assert plain == ("In toy disease, endothelial dysfunction leads to plaque rupture. The quote must name both and say "
                     "that the first causes or raises the second (in this disease or in general).")
    second = sl.meaning("toy disease", "Endothelial Dysfunction", "Coronary Endothelial Injury and LDL Retention",
                        local=(True, True))
    assert second.startswith(plain[:plain.index(" leads to")])
    assert second.endswith('"Coronary Endothelial Injury and LDL Retention" joins several things with "and" or "with": '
                           "for the second, a quote that names any one of them names it, and the others need not appear.")
    first = sl.meaning("toy disease", "Advanced Atheroma with Necrotic Core", "Angina", "lowers", (True, False))
    assert "lowers, suppresses" in first and "for the first, a quote that names any one of them names it" in first
    both = sl.meaning("toy disease", "A and B", "C with D", local=(True, True))
    assert '"A and B" and "C with D" each join' in both and "for each end, a quote that names any one of them" in both
    assert "any one of them" not in sl.meaning("toy disease", "Andersen Bandwidth", "Withering", local=(True, True))
    # a symptom, biomarker or grounded step is its term: part of its label does not name it
    assert "any one of them" not in sl.meaning("toy disease", "A and B", "C with D")


def test_only_local_steps_get_the_compound_clause():
    doc = yaml.safe_load(
        r"""
name: Toy Compound
disease_term: {term: {id: "MONDO:0000003", label: toy compound}}
pathophysiology:
  - name: Injury and Retention
    downstream:
      - target: Clotting and Fibrinolysis
  - name: Clotting and Fibrinolysis
    biological_processes:
      - {term: {id: "GO:0007596", label: blood coagulation}, modifier: INCREASED}
    downstream:
      - target: Bleeds and Bruises
phenotypes:
  - name: Bleeds and Bruises
    phenotype_term: {term: {id: "HP:0001892", label: Abnormal bleeding}}
"""
    )
    got = {x["id"]: x["meaning"] for x in sl.links_file(ds.convert(doc, "toy_compound", "Toy.yaml"))["links"]}
    local_to_grounded = got["injuryAndRetention__clottingAndFibrinolysis"]
    assert '"Injury and Retention" joins' in local_to_grounded and "for the first," in local_to_grounded
    assert "Clotting and Fibrinolysis\"" not in local_to_grounded
    assert "any one of them" not in got["clottingAndFibrinolysis__bleedsAndBruises"]


def test_need_follows_the_disease_size():
    assert sl.need("type_2_diabetes") == 2 and sl.need("hemophilia_a") == 1
    data = json.loads((REPO_ROOT / "data" / "evidence" / "type_2_diabetes_links.json").read_text(encoding="utf-8"))
    assert all(link["need"] == 2 for link in data["links"])


FRDA = yaml.safe_load(
    r"""
name: Toy Ataxia
disease_term: {term: {id: "MONDO:0000004", label: toy ataxia}}
pathophysiology:
  - name: Repeat Expansion and Silencing
    biological_processes:
      - {term: {id: "GO:0010468", label: regulation of gene expression}, modifier: DECREASED}
      - {term: {id: "GO:0006325", label: chromatin organization}, modifier: DYSREGULATED}
    downstream:
      - target: Frataxin Deficiency
  - name: Frataxin Deficiency
    biological_processes:
      - {term: {id: "GO:0016226", label: iron-sulfur cluster assembly}, modifier: DECREASED}
      - {term: {id: "GO:0006119", label: oxidative phosphorylation}, modifier: DECREASED}
    downstream:
      - target: Mitochondrial Injury
  - name: Mitochondrial Injury
    biological_processes:
      - {term: {id: "GO:0006119", label: oxidative phosphorylation}, modifier: DECREASED}
      - {term: {id: "GO:0000423", label: mitophagy}, modifier: DECREASED}
    downstream:
      - target: Ataxia
phenotypes:
  - name: Ataxia
    phenotype_term: {term: {id: "HP:0001251", label: Ataxia}}
"""
)


def test_a_local_step_is_the_disease_state_its_name_says():
    # PR 122 review: local steps (more than one term, so the entity is the step itself) named for a disease state ("Mitochondrial Injury") whose processes DisMech marks
    # DECREASED were read as the lost function, so the expansion "lowered" the deficiency and the chain "lowered" ataxia.
    data = sl.links_file(ds.convert(FRDA, "toy_ataxia", "Toy.yaml"))
    assert {link["id"]: link["lean"]["text"] for link in data["links"]} == {
        "repeatExpansionAndSilencing__frataxinDeficiency": "repeat expansion and silencing raises frataxin deficiency",
        "frataxinDeficiency__mitochondrialInjury": "frataxin deficiency raises mitochondrial injury",
        "mitochondrialInjury__ataxia": "mitochondrial injury raises ataxia",
    }
    assert all(".pos" in link["lean"]["claim"] and link["effect"] == "raises" for link in data["links"])


def skeleton_links_files() -> list[Path]:
    return [p for p in sorted((REPO_ROOT / "data" / "evidence").glob("*_links.json"))
            if "DisMech links of" in json.loads(p.read_text(encoding="utf-8"))["_about"]]


def test_every_skeleton_chain_raises_its_symptom():
    # Each chain from a root to a symptom, with every link stated, has a positive product of signs: the root's disease
    # state raises the symptom. The one exception is a root whose Lean entity is the normal function its step loses
    # (the claim's text names the term, not the step: aHUS's "negative regulation of complement activation"); losing it
    # raises the symptom, so the product is negative. So is a root named for a protective function (asthma's SIRT1
    # deacetylation, `NAMED_FOR_FUNCTION`, which also holds colorectal's hand step, mismatch repair, G3.26-b-a): it
    # lowers the symptom.
    files = skeleton_links_files()
    assert len(files) >= 12
    for path in files:
        links = json.loads(path.read_text(encoding="utf-8"))["links"]
        by_name = {link["lean"]["name"]: link for link in links}
        for name, term in sc.chains(links, set(by_name)):
            steps = [by_name[x] for x in re.findall(r"lit (\w+)", term)]
            sign = 1
            for link in steps:
                sign *= -1 if ".neg " in link["lean"]["claim"] else 1
            root = steps[0]
            as_term = not root["lean"]["text"].lower().startswith(root["agent"].lower())
            as_term = as_term or root["agent"] in sl.NAMED_FOR_FUNCTION
            assert sign == (-1 if as_term else 1), (path.name, name, [link["lean"]["text"] for link in steps])


ALD = yaml.safe_load(
    r"""
name: Toy Adrenal
disease_term: {term: {id: "MONDO:0000005", label: toy adrenal}}
pathophysiology:
  - name: Adrenocortical dysfunction
    biological_processes:
      - {term: {id: "GO:0035929", label: steroid hormone secretion}, modifier: DECREASED}
      - {term: {id: "GO:0006694", label: steroid biosynthetic process}, modifier: DECREASED}
    downstream:
      - target: Cortisol
      - target: ACTH
      - target: Reduced cortisol binding
biochemical:
  - name: Cortisol
    presence: DECREASED
    biomarker_term: {term: {id: "CHEBI:17650", label: cortisol}}
  - name: ACTH
    presence: INCREASED
    biomarker_term: {term: {id: "CHEBI:3892", label: corticotropin}}
  - name: Reduced cortisol binding
    presence: DECREASED
"""
)


def test_a_biomarker_dismech_says_is_low_flips_the_sign():
    # G3.15b (adrenoleukodystrophy): "Cortisol" with presence DECREASED read "adrenocortical dysfunction raises
    # cortisol", against DisMech's own quote ("low serum cortisol"). A name that already says the fall is not flipped.
    data = sl.links_file(ds.convert(ALD, "toy_adrenal", "Toy.yaml"))
    got = {link["id"]: (link["effect"], link["lean"]["text"]) for link in data["links"]}
    assert got == {
        "adrenocorticalDysfunction__cortisol": ("lowers", "adrenocortical dysfunction lowers cortisol"),
        "adrenocorticalDysfunction__acth": ("raises", "adrenocortical dysfunction raises corticotropin"),
        "adrenocorticalDysfunction__reducedCortisolBinding": ("raises", "adrenocortical dysfunction raises reduced cortisol binding"),
    }


def test_dismech_presence_is_read_in_any_case():
    # G3.12u: phenylketonuria and cerebrotendinous xanthomatosis write "Decreased", not "DECREASED", so "relative
    # tyrosine deficiency raises blood tyrosine" until the flip ignored case.
    toy = yaml.safe_load(yaml.safe_dump(ALD).replace("DECREASED", "Decreased").replace("INCREASED", "Elevated"))
    data = sl.links_file(ds.convert(toy, "toy_adrenal", "Toy.yaml"))
    got = {link["id"]: link["effect"] for link in data["links"]}
    assert got["adrenocorticalDysfunction__cortisol"] == "lowers"
    assert got["adrenocorticalDysfunction__acth"] == "raises"


def test_no_skeleton_link_is_a_term_acting_on_itself():
    # G3.15d: Gaucher's "Impaired Sphingolipid Catabolism raises Glucosylsphingosine Accumulation" was a claim of
    # sphingolipid catabolism on itself, both steps grounded on GO:0030149. Since G3.4b no two steps share a term, so
    # no DisMech link between steps has one entity at both ends; the Gaucher link now reads as the steps do. (A step to
    # a biomarker can: Smith-Lemli-Opitz's 7-DHC accumulation to serum 7-DHC, both CHEBI:17759.)
    cache = ds.DEFAULT_CACHE_DIR / "dismech"
    picked = ds.pinned_diseases()
    if not all((cache / p[2]).exists() for p in picked):
        import pytest
        pytest.skip("DisMech files not cached; run scripts/diseases/dismech_skeleton.py")
    for slug, _, _ in picked:
        sk = sl.load(slug)
        assert not [link.ident for link in sk.links if link.target.node_kind == "step"
                    and link.source.curie.split("&")[0] == link.target.curie.split("&")[0]], slug
    claims = {link["id"]: link["lean"]["claim"] for link in sl.links_file(sl.load("gaucher_disease"))["links"]}
    assert claims["impairedSphingolipidCatabolism__glucosylsphingosineAccumulation"] == (
        ".effect s_impairedSphingolipidCatabolism .neg (.phenotype s_glucosylsphingosineAccumulation)")


def test_a_hand_link_survives_a_rerun():
    # G3.15m: a link DisMech lacks, marked `"hand": true` in the links file, is kept as it is; an unmarked one is dropped.
    hand = {"id": "frataxinDeficiency__ataxia", "hand": True, "agent": "Frataxin Deficiency", "effect": "raises",
            "target": "Ataxia", "meaning": "m", "seed_pmids": [], "lean": {}, "need": 1}
    stale = hand | {"id": "gone__ataxia", "hand": False}
    data = sl.links_file(ds.convert(FRDA, "toy_ataxia", "Toy.yaml"), {x["id"]: x for x in (hand, stale)})
    assert [link["id"] for link in data["links"]][-1] == "frataxinDeficiency__ataxia"
    assert data["links"][-1] == hand and "gone__ataxia" not in {link["id"] for link in data["links"]}


def test_a_rerun_keeps_the_files_notes_and_hand_imports():
    # G3.28-d: what later tasks did to a file goes in `_notes`, and a hand-added Lean import (a symptom-entities module)
    # stays; the generated `_about` is rewritten.
    top = {"_about": "old", "_notes": "G9 did a thing.",
           "lean": {"imports": ["BioLean", "BioLean.Lib.Diseases.ToyAtaxia", "BioLean.Lib.Diseases.ToyAtaxia.Extra"]}}
    data = sl.links_file(ds.convert(FRDA, "toy_ataxia", "Toy.yaml"), {}, top)
    assert list(data)[:2] == ["_about", "_notes"] and data["_notes"] == "G9 did a thing."
    assert sl.OWN in data["_about"]
    assert data["lean"]["imports"] == top["lean"]["imports"]
    assert "_notes" not in sl.links_file(ds.convert(FRDA, "toy_ataxia", "Toy.yaml"))


def test_the_script_rewrites_only_its_own_files(tmp_path, monkeypatch):
    # G3.28-d: parkinsons_links.json (program 12) and the aHUS file were written by hand; a rerun would lose links.
    out = tmp_path / "x_links.json"
    out.write_text(json.dumps({"_about": "Written by hand.", "links": []}), encoding="utf-8")
    monkeypatch.setattr(sys, "argv", ["skeleton_links.py", "parkinsons", "--out", str(out)])
    with pytest.raises(SystemExit, match="does not name this script"):
        sl.main()
    for path in skeleton_links_files():
        about = json.loads(path.read_text(encoding="utf-8"))["_about"]
        assert sl.OWN in about or "not by scripts/diseases/skeleton_links.py" in about, path
