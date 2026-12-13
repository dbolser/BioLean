import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts/diseases"))
from stepout_imports import remainder  # noqa: E402


def link(agent, target):
    return {"id": f"{agent}__{target}", "agent": agent, "target": target}


def test_remainder_takes_fewest_links_to_a_covered_step_or_checklist_symptom():
    links = [link("A", "B"), link("B", "Done"), link("A", "Done"), link("C", "Tremor"),
             link("D", "Off checklist"), link("E", "E2")]
    plan = remainder(links, ["A", "B", "C", "D", "E", "Done"], covered={"Done"}, symptoms={"tremor"})
    assert plan["A"] == ["A__Done"]  # the shorter of two paths
    assert plan["B"] == ["B__Done"]
    assert plan["C"] == ["C__Tremor"]  # symptom names match case-blind
    assert plan["D"] is None  # ends at a symptom not on the checklist
    assert plan["E"] is None  # no path out
    assert "Done" not in plan
