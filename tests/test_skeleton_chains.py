"""G3.12d: chaining a skeleton disease's stated links into derivations to its symptoms."""
import sys
from pathlib import Path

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


def test_chemical_step_chains_by_amount():
    links = [link("a_m", ".effect s_a .pos (.amount s_m)"), link("m_x", ".effect s_m .pos (.phenotype p_x)")]
    assert sc.chains(links, {"a_m", "m_x"}) == [("m_x", "viaAmount (lit a_m) (lit m_x)")]


def test_symptom_link_alone():
    assert sc.chains(LINKS, {"c_x"}) == [("c_x", "lit c_x")]


def test_committed_chains_are_rendered(monkeypatch):
    monkeypatch.chdir(Path(__file__).resolve().parents[1])  # the header names repo-relative paths
    slug, module = "atypical_hemolytic_uremic_syndrome", "AtypicalHemolyticUremicSyndrome"
    links = Path(f"data/evidence/{slug}_links.json")
    lean = Path(f"BioLean/Lib/Diseases/{module}")
    assert sc.render(links, lean / "Statements.lean") == (lean / "Chains.lean").read_text(encoding="utf-8")
