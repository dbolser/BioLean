"""G3.D5-count: counting the turned-down quotes that name an HPO child or parent of a checklist sign."""
import sys
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts" / "diseases"))
import d5_count as d5  # noqa: E402
from symptom_placement import Obo  # noqa: E402

HP = """\
[Term]
id: HP:1
name: Abnormal bleeding

[Term]
id: HP:2
name: Fever
synonym: "Pyrexia" EXACT []
is_a: HP:9

[Term]
id: HP:3
name: Persistent fever
is_a: HP:2

[Term]
id: HP:4
name: Pathologic fracture
is_a: HP:5

[Term]
id: HP:5
name: Increased susceptibility to fractures
is_a: HP:9

[Term]
id: HP:6
name: Gingival bleeding
is_a: HP:1

[Term]
id: HP:9
name: Constitutional symptom
"""


@pytest.fixture
def h(tmp_path):
    path = tmp_path / "hp.obo"
    path.write_text(HP, encoding="utf-8")
    return d5.Hierarchy(Obo(path, "HP"))


def test_fold_plurals_and_ical():
    assert d5.fold("Pathological fractures") == ["pathologic", "fracture"]


def test_descendants(h):
    assert h.descendants("HP:9") == {"HP:2", "HP:3", "HP:4", "HP:5"}


def test_child_named_inside_its_own_name(h):
    assert d5.named_relative(h, "HP:2", "The infarct causes persistent fever.") == ("child", "HP:3", "Persistent fever")


def test_child_in_another_wording(h):
    hit = d5.named_relative(h, "HP:5", "Bone weakening leads to pathological fractures.")
    assert hit == ("child", "HP:4", "Pathologic fracture")


def test_sign_itself_named_is_not_a_d5_row(h):
    assert d5.named_relative(h, "HP:2", "Fever is common; some have persistent fever.") is None
    assert d5.named_relative(h, "HP:6", "Low platelets cause gingival bleeding and other abnormal bleeding.") is None
    assert d5.named_relative(h, "HP:2", "Pyrexia follows the crisis.") is None


def test_parent_named_only_without_the_sign(h):
    assert d5.named_relative(h, "HP:6", "Low platelets cause abnormal bleeding.") == ("parent", "HP:1", "Abnormal bleeding")


def row(reason, **kw):
    return {"reason": reason, "says_link": "no", "right_direction": "not applicable", **kw}


def test_reason_relative():
    assert d5.reason_relative(row('D5: names "low-grade fever", the HPO child of fever')) == ("target", "child")
    assert d5.reason_relative(row("names dyslipidemia, a broader sign")) == ("target", "parent")
    assert d5.reason_relative(row("the agent named is a narrower step")) == ("cause", "child")
    # the meaning's own wording, a paper's "children", and "because" are not verdicts
    assert d5.reason_relative(row("it is not a broader, narrower or neighbouring sign, only co-occurrence")) is None
    assert d5.reason_relative(row("particularly in children, an association")) is None
    assert d5.reason_relative(row("a narrower term, because the quote says so")) == ("target", "child")


def test_reason_relative_ignores_the_replaced_verdict():
    r = row("recheck: co-occurrence, not a cause. First checker (haiku) said: names a narrower sign")
    assert d5.reason_relative(r) is None


def test_tier():
    assert d5.tier(row("rejected in review (lead): D5: names a child term")) == "firm"
    assert d5.tier(row("rejected in review (lead): one-patient inference")) == "named"
    assert d5.tier(row("a narrower sign", says_link="yes", right_direction="yes")) == "stated"
    assert d5.tier(row("co-occurrence only", says_link="partly", right_direction="yes")) == "named"


def test_candidates_by_quote_and_by_reason(h):
    links = [d5.SymptomLink("a__fever", "HP:2", "", 1), d5.SymptomLink("a__fracture", "HP:5", "", 1)]
    base = {"pmid": "1", "found_in": "abstract", "says_link": "yes", "right_direction": "yes"}
    rows = [
        {**base, "link": "a__fever", "sound": "no", "quote": "It causes persistent fever.", "reason": "rejected in review (lead): D5: child"},
        {**base, "link": "a__fever", "sound": "yes", "quote": "It causes persistent fever.", "reason": "sound"},
        {**base, "link": "a__fever", "sound": "no", "quote": "It causes persistent fever.", "reason": "x", "found_in": "not found"},
        {**base, "link": "a__fracture", "sound": "no", "quote": "It causes vertebral collapse.", "reason": "rejected in review (lead): D5: a narrower term"},
        {**base, "link": "other", "sound": "no", "quote": "It causes persistent fever.", "reason": "x"},
    ]  # fmt: skip
    got = d5.candidates("slug", links, rows, h)
    assert [(c["link"], c["side"], c["relation"], c["tier"], c["found_by"]) for c in got] == [
        ("a__fever", "target", "child", "firm", "quote"), ("a__fracture", "target", "child", "firm", "reason")]  # fmt: skip


def test_joins_by_a_joined_child_and_by_turned_down_quotes():
    links = [d5.SymptomLink("s__child", "HP:3", "", 1), d5.SymptomLink("s__fracture", "HP:5", "", 1)]
    sound = {"s__child": {"1"}, "s__fracture": set()}
    cands = [{"link": "s__fracture", "side": "target", "relation": "child", "tier": "firm", "paper": "7"},
             {"link": "s__fracture", "side": "target", "relation": "parent", "tier": "firm", "paper": "8"},
             {"link": "s__fracture", "side": "target", "relation": "child", "tier": "named", "paper": "9"}]  # fmt: skip
    unjoined, children = {"HP:2", "HP:5", "HP:6"}, {"HP:2": {"HP:3"}}
    assert d5.joins(links, sound, cands, unjoined, children, 0) == {
        "HP:2": "a joined child sign", "HP:5": "turned-down quotes"}  # fmt: skip
    # one paper short: the child's link holds 1 paper against a bar of 1, and only one firm paper names the child
    assert d5.joins(links, sound, cands, unjoined, children, 1) == {}
    sound["s__child"] = {"1", "2"}
    assert d5.joins(links, sound, cands, unjoined, children, 1) == {"HP:2": "a joined child sign"}


def test_table_totals():
    c = {"now": 2, "total": 4, "target_child": 1, "cause_child": 0, "target_parent": 3, "cause_parent": 0,
         "child_joined": 1, "parent_only": 0, "b": 3, "c": 2}  # fmt: skip
    lines = d5.table([("x", c), ("y", c)]).splitlines()
    assert lines[2] == "| x | 2 of 4 | 1 | 0 | 3 | 0 | 1 | 0 | 3 | 2 |"
    assert lines[-1] == "| all 2 | 4 of 8 | 2 | 0 | 6 | 0 | 2 | 0 | 6 | 4 |"
