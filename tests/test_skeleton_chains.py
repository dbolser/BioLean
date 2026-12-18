"""G3.12d: chaining a skeleton disease's stated links into derivations to its symptoms."""
import json
import sys
from pathlib import Path

import pytest

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "scripts" / "diseases"))
import skeleton_chains as sc  # noqa: E402


def link(name, claim):
    return {"lean": {"name": name, "claim": claim}}


LINKS = [
    link("a_b", ".effect s_a .neg (.phenotype s_b)"),
    link("b_c", ".effect s_b .pos (.process s_c)"),
    link("c_x", ".effect s_c .pos (.phenotype p_x)"),
    link("c_y", ".effect s_c .pos (.phenotype p_y)"),
    link("d_c", ".effect s_d .pos (.process s_c)"),
]


def test_chain_runs_from_the_first_stated_step():
    got = dict(sc.chains(LINKS, {"a_b", "b_c", "c_x"}))
    assert got == {"c_x": "viaProcess (viaPhenotype (lit a_b) (lit b_c)) (lit c_x)"}


def test_unstated_link_breaks_the_chain():
    got = dict(sc.chains(LINKS, {"b_c", "c_y", "d_c"}))
    # b_c and d_c both lead to s_c, from two roots: one derivation each.
    assert got == {"c_y_from_s_b": "viaProcess (lit b_c) (lit c_y)", "c_y_from_s_d": "viaProcess (lit d_c) (lit c_y)"}


def test_one_root_keeps_the_longest_chain():
    links = LINKS + [link("a_c", ".effect s_a .pos (.process s_c)")]
    got = dict(sc.chains(links, {"a_b", "b_c", "a_c", "c_x"}))
    assert got == {"c_x": "viaProcess (viaPhenotype (lit a_b) (lit b_c)) (lit c_x)"}


def test_a_shorter_chain_through_a_new_step_is_kept():
    """G3.15o: a branch (a to e to c) beside the longest chain (a to b to c) keeps its own derivation, so e joins."""
    links = LINKS + [link("a_e", ".effect s_a .pos (.phenotype s_e)"), link("e_c", ".effect s_e .pos (.process s_c)")]
    got = dict(sc.chains(links, {"a_b", "b_c", "a_e", "e_c", "c_x"}))
    assert got == {"c_x": "viaProcess (viaPhenotype (lit a_b) (lit b_c)) (lit c_x)",
                   "c_x_via_s_e": "viaProcess (viaPhenotype (lit a_e) (lit e_c)) (lit c_x)"}


def test_chemical_step_chains_by_amount():
    links = [link("a_m", ".effect s_a .pos (.amount s_m)"), link("m_x", ".effect s_m .pos (.phenotype p_x)")]
    assert sc.chains(links, {"a_m", "m_x"}) == [("m_x", "viaAmount (lit a_m) (lit m_x)")]


def test_symptom_link_alone():
    assert sc.chains(LINKS, {"c_x"}) == [("c_x", "lit c_x")]


# Each disease and the links files its committed Chains.lean is rendered from, in order (step links, then the
# placed-symptom links where present, G3.15c).
@pytest.mark.parametrize("slug, module, extra", [
    ("atypical_hemolytic_uremic_syndrome", "AtypicalHemolyticUremicSyndrome", []),
    ("alzheimers", "Alzheimers", ["symptom"]),  # Alzheimer's: runs at the bar (G3.21a-c), placed symptoms (G3.21a-d)
])
def test_committed_chains_are_rendered(monkeypatch, slug, module, extra):
    monkeypatch.chdir(Path(__file__).resolve().parents[1])  # the header names repo-relative paths
    lean = Path(f"BioLean/Lib/Diseases/{module}")
    pairs = [(Path(f"data/evidence/{slug}_links.json"), lean / "Statements.lean")]
    for kind in extra:  # "symptom" -> <slug>_symptom_links.json + SymptomStatements.lean
        pairs.append((Path(f"data/evidence/{slug}_{kind}_links.json"), lean / f"{kind.capitalize()}Statements.lean"))
    assert sc.render(pairs) == (lean / "Chains.lean").read_text(encoding="utf-8")


def test_a_second_links_file_chains_onto_the_first(tmp_path, monkeypatch):
    """G3.15c: symptom links placed under a skeleton step chain onto the skeleton's own stated links."""
    monkeypatch.chdir(tmp_path)
    for name, links, stated in (("A", LINKS[:2], ["a_b", "b_c"]), ("B", [link("c_z", ".effect s_c .pos (.phenotype p_z)")], ["c_z"])):
        Path(f"{name}.json").write_text(json.dumps({"lean": {"namespace": "N"}, "links": links}))
        Path(f"{name}.lean").write_text("".join(f"def {x} : Statement where\n" for x in stated))
    got = sc.render([(Path("A.json"), Path("A.lean")), (Path("B.json"), Path("B.lean"))])
    assert got.startswith("import A\nimport B\n")
    assert "def chain_c_z := viaProcess (viaPhenotype (lit a_b) (lit b_c)) (lit c_z)" in got


def test_a_run_at_the_bar_is_written_beside_a_longer_one_below_it():
    """G3.21a-c: on a cycle (a to b to c to a) the longest run to the symptom starts at r, through r_a below the bar,
    and fails g3.py whole; the run from a, every link at the bar, is written too."""
    links = [link("r_a", ".effect s_r .pos (.process s_a)"), link("a_b", ".effect s_a .pos (.process s_b)"),
             link("b_c", ".effect s_b .pos (.process s_c)"), link("c_a", ".effect s_c .pos (.process s_a)"),
             link("c_x", ".effect s_c .pos (.phenotype p_x)")]
    for x in links:
        x["need"] = 2
    stated = {x["lean"]["name"] for x in links}
    papers = {"r_a": 1, "a_b": 2, "b_c": 3, "c_a": 2, "c_x": 2}
    run = "viaProcess (viaProcess (lit a_b) (lit b_c)) (lit c_x)"
    assert dict(sc.chains(links, stated, papers)) == {
        "c_x": "viaProcess (viaProcess (viaProcess (lit r_a) (lit a_b)) (lit b_c)) (lit c_x)",
        "c_x_bar_from_s_a": run}
    # Every link at the bar: the longest run already counts, so nothing is added.
    assert sc.chains(links, stated, {**papers, "r_a": 2}) == sc.chains(links, stated)
    # The symptom link below the bar: no run can count, so nothing is added.
    assert sc.chains(links, stated, {**papers, "c_x": 1}) == sc.chains(links, stated)


def test_sound_papers_counts_as_g3_does():
    src = """def st_a : Statement where
  id := "a"
  text := "a"
  claim := .effect s_a .pos (.process s_b)
  evidence := [{ pmid := 1, year := 2000, kind := .review, polarity := .supports, note := "q" },
    { pmid := 1, year := 2000, kind := .review, polarity := .supports, note := "q2" },
    { pmid := 2, year := 2000, kind := .textMined, polarity := .supports, note := "q" },
    { pmid := 3, year := 2000, kind := .review, polarity := .refutes, note := "q" }]
"""
    assert sc.sound_papers(src) == {"st_a": 1}


def test_a_hand_intermediate_below_the_bar_is_never_a_bar_root():
    """G3.21a-d-f-a: a step feeds a phenotype intermediate (p_n), which feeds a symptom (p_x). When the step -> p_n
    link is below the bar, no run counts p_x: the fully stated run (from the step) fails g3.py, and the bar pass must
    not root a run at the disconnected p_n."""
    links = [link("s_n", ".effect s_step .pos (.phenotype p_n)"),
             link("n_x", ".effect p_n .pos (.phenotype p_x)")]
    for x in links:
        x["need"] = 2
    stated = {"s_n", "n_x"}
    # step -> p_n below the bar: only the fully stated run (from s_step) is written, and g3.py will reject it.
    got = dict(sc.chains(links, stated, {"s_n": 1, "n_x": 2}))
    assert got["n_x"] == "viaPhenotype (lit s_n) (lit n_x)"  # the one run, from the step
    assert not any("bar_from_p_n" in name for name in got)  # p_n is never a bar root
    # both links at the bar: the fully stated run counts, still no p_n-rooted bar run.
    got = dict(sc.chains(links, stated, {"s_n": 2, "n_x": 2}))
    assert got["n_x"] == "viaPhenotype (lit s_n) (lit n_x)"
    assert not any("bar_from_p_n" in name for name in got)
    # a genuine source phenotype (no incoming link) may still root a run.
    leaf = [link("n_x", ".effect p_n .pos (.phenotype p_x)")]
    leaf[0]["need"] = 2
    assert dict(sc.chains(leaf, {"n_x"}, {"n_x": 2})) == {"n_x": "lit n_x"}
