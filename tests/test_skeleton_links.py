"""G3.12f: a skeleton disease's DisMech links as a links file for the evidence search."""
from __future__ import annotations

import json
import sys
from pathlib import Path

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


def test_hand_written_meaning_survives_a_rerun():
    sk = ds.convert(DOC, "toy_bleeding", "Toy.yaml")
    old = {"weakClot__bleeds": {"meaning": "by hand"}}
    got = {link["id"]: link["meaning"] for link in sl.links_file(sk, old)["links"]}
    assert got["weakClot__bleeds"] == "by hand"
    assert got["busyPlatelets__bleeds"] != "by hand"


def test_committed_links_files_parse_for_the_chainer():
    # Every claim of a committed skeleton links file is in the shape skeleton_chains.py reads.
    for slug in ("hemophilia_a", "atypical_hemolytic_uremic_syndrome"):
        data = json.loads((REPO_ROOT / "data" / "evidence" / f"{slug}_links.json").read_text(encoding="utf-8"))
        for link in data["links"]:
            assert sc.CLAIM.match(link["lean"]["claim"]), link["id"]
            assert link["need"] == 1 and link["meaning"]
