"""G3.23: proposing a step for each checklist symptom no import places, by HPO similarity, scored against hand."""
import math
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts" / "diseases"))
import symptom_placement as sp  # noqa: E402
import symptom_proposer as pr  # noqa: E402
from dismech_skeleton import Link, Node, Skeleton  # noqa: E402

# Phenotype > Behaviour > {Memory loss, Confusion}; Phenotype > Movement > {Tremor, Rigidity}
HP = "".join(f"[Term]\nid: HP:{i}\nname: {name}\n" + (f"is_a: HP:{parent}\n" if parent else "") + "\n"
             for i, name, parent in [(1, "Phenotype", 0), (2, "Behaviour", 1), (3, "Memory loss", 2),
                                     (4, "Confusion", 2), (5, "Movement", 1), (6, "Tremor", 5), (7, "Rigidity", 5)])


def hp(tmp_path):
    (tmp_path / "hp.obo").write_text(HP)
    (tmp_path / "uberon.obo").write_text("")
    return sp.Obo(tmp_path / "hp.obo", "HP"), sp.Obo(tmp_path / "uberon.obo", "UBERON")


def skeleton():
    def step(name):
        return Node("s_" + name.lower(), name, "phenotype", f"BIOLEAN:x.{name}", "", "step")

    def symptom(i, name):
        return Node("p_" + name.lower().replace(" ", ""), name, "phenotype", f"HP:{i}", "", "symptom")

    root, plaques, tangles, nigra = step("Root"), step("Plaques"), step("Tangles"), step("Nigra")
    memory, tremor = symptom(3, "Memory loss"), symptom(6, "Tremor")
    links = [Link("a", root, plaques, "", [], []), Link("b", plaques, memory, "", [], []),
             Link("c", tangles, memory, "", [], []), Link("d", nigra, tremor, "", [], [])]
    return Skeleton("x", "X.yaml", ("MONDO:1", "X disease"), [root, plaques, tangles, nigra], [memory, tremor],
                    [], [], links)


def test_information_content_grows_with_depth(tmp_path):
    res = pr.Resnik(hp(tmp_path)[0])
    assert res.ic["HP:1"] == 0 and res.ic["HP:2"] == -math.log(3 / 7) < res.ic["HP:3"] == -math.log(1 / 7)
    assert res.common("HP:3", "HP:4") == (res.ic["HP:2"], "HP:2")
    assert res.common("HP:3", "HP:6") == (0.0, "HP:1")


def test_reach_keeps_the_nearest_path_to_each_symptom():
    reached = pr.reach(skeleton())
    assert reached["Root"] == {"HP:3": (1, ["Root", "Plaques"])}
    assert reached["Plaques"] == {"HP:3": (0, ["Plaques"])}
    assert reached["Nigra"] == {"HP:6": (0, ["Nigra"])}


def test_rank_puts_the_step_whose_symptom_is_nearest_in_hpo_first(tmp_path):
    res, reached = pr.Resnik(hp(tmp_path)[0]), pr.reach(skeleton())
    ranked = pr.rank("HP:7", reached, res)  # rigidity is a movement sign, like tremor
    assert ranked[0][0] == "Nigra" and "HP:5 Movement" in ranked[0][2]
    confusion = pr.rank("HP:4", reached, res)  # like memory loss: the direct steps, then the one a step upstream
    assert [s for s, _, _ in confusion] == ["Plaques", "Tangles", "Root", "Nigra"]
    assert confusion[2][1] == confusion[0][1] * pr.DECAY and "via Plaques" in confusion[2][2]
    assert pr.busiest(reached) == ["Plaques", "Tangles", "Nigra", "Root"]


def test_proposals_skip_import_placed_terms_and_score_against_hand(tmp_path, monkeypatch):
    hpo, uberon = hp(tmp_path)
    # Confusion has no relative a step links to (its sibling memory loss is not its parent or child), so no import
    # places it; neither are rigidity's. Behaviour is memory loss's parent, so is_a places it.
    monkeypatch.setattr(sp, "kept_terms", lambda slug: {"HP:2": ("Behaviour", []), "HP:4": ("Confusion", []),
                                                        "HP:7": ("Rigidity", [])})
    monkeypatch.setattr(sp, "hand_reached", lambda sk, slug: set())
    monkeypatch.setattr(sp, "HAND", {"x": {"HP:4": [("Tangles", "tangles confuse")],
                                           "HP:7": [("Plaques", "a hand choice the ontology does not see")]}})
    monkeypatch.setattr(sp, "HAND_BRANCH", {})
    rows = pr.proposals(skeleton(), "x", hpo, uberon, pr.Resnik(hpo), learn=False)
    assert {r["hpo_id"] for r in rows} == {"HP:4", "HP:7"} and len(rows) == 2 * pr.TOP
    first = {r["hpo_id"]: r for r in rows if r["rank"] == 1}
    assert first["HP:4"]["step"] == "Plaques" and first["HP:4"]["agrees"] == "no"
    assert first["HP:7"]["step"] == "Nigra" and first["HP:7"]["hand_steps"] == "Plaques"
    assert pr.agreement(rows) == {"placed": 2, "top1": 0, "top3": 2, "base1": 1, "base3": 2}
    assert pr.agreement(rows, {"HP:4"})["placed"] == 1


def test_the_committed_proposals_are_for_skeleton_steps():
    rows = sp.g3.read_tsv(pr.OUT)
    assert rows and {r["slug"] for r in rows} >= {"rett_syndrome", "alzheimers", "gaucher_disease"}
    for r in rows:
        assert r["hpo_id"].startswith("HP:") and r["step"] and r["agrees"] in ("", "yes", "no")


def test_reach_counts_extra_symptoms_as_direct():
    reached = pr.reach(skeleton(), {"Nigra": ["HP:4"]})
    assert reached["Nigra"] == {"HP:6": (0, ["Nigra"]), "HP:4": (0, ["Nigra"])}


def test_hand_agents_resolve_to_steps(tmp_path, monkeypatch):
    hpo = hp(tmp_path)[0]
    # "Movement", an HPO intermediate placed under Nigra; a local one with its own names placed under Tangles
    monkeypatch.setattr(sp, "HAND_NODE", {"x": {"HP:5": (), "BIOLEAN:x.deficit": ("Deficit", "a deficit")}})
    monkeypatch.setattr(sp, "HAND", {"x": {"HP:5": [("Nigra", "")], "BIOLEAN:x.deficit": [("Tangles", "")]}})
    sk = skeleton()
    assert pr.to_steps(sk, "x", "Tangles", hpo) == ["Tangles"]
    assert pr.to_steps(sk, "x", "Memory loss", hpo) == ["Plaques", "Tangles"]  # a symptom: the steps linking to it
    assert pr.to_steps(sk, "x", "Movement", hpo) == ["Nigra"]
    assert pr.to_steps(sk, "x", "Deficit", hpo) == ["Tangles"]
    assert pr.to_steps(sk, "x", "Nowhere", hpo) == []


def test_learning_leaves_out_the_term_and_its_hand_decision(tmp_path, monkeypatch):
    hpo, uberon = hp(tmp_path)
    monkeypatch.setattr(sp, "kept_terms", lambda slug: {"HP:4": ("Confusion", []), "HP:7": ("Rigidity", []),
                                                        "HP:2": ("Behaviour", [])})
    monkeypatch.setattr(sp, "hand_reached", lambda sk, slug: set())
    monkeypatch.setattr(sp, "HAND_NODE", {})
    # Rigidity's hand step is Plaques; Confusion's is Tangles. Behaviour is is_a-placed on Plaques and Tangles.
    monkeypatch.setattr(sp, "HAND", {"x": {"HP:4": [("Tangles", "")], "HP:7": [("Plaques", "")]}})
    monkeypatch.setattr(sp, "HAND_BRANCH", {})
    sk, res = skeleton(), pr.Resnik(hpo)
    known = pr.accepted(sk, "x", sp.placements(sk, "x", hpo, uberon), hpo)
    assert ("HP:2", "Plaques", {"import HP:2"}) in known and ("HP:7", "Plaques", {"HP:7"}) in known
    first = {r["hpo_id"]: r["step"] for r in pr.proposals(sk, "x", hpo, uberon, res) if r["rank"] == 1}
    # Rigidity does not see its own placement on Plaques, so movement still points at Nigra (leave-one-out)
    assert first["HP:7"] == "Nigra"
    # A branch decision is left out whole: both terms under Behaviour share it
    monkeypatch.setattr(sp, "HAND", {"x": {}})
    monkeypatch.setattr(sp, "HAND_BRANCH", {"x": [("HP:1", "Nigra", "")]})
    assert pr.decisions("x", "HP:4", hpo) == pr.decisions("x", "HP:7", hpo) == {"HP:1"}
    known = pr.accepted(sk, "x", sp.placements(sk, "x", hpo, uberon), hpo)
    assert {(h, s) for h, s, why in known if why == {"HP:1"}} == {("HP:4", "Nigra"), ("HP:7", "Nigra")}
