"""G3.44: the GO-overlap ranking of steps for a checklist gene (a study; it does not place genes)."""
from __future__ import annotations

import sys
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(REPO_ROOT / "scripts" / "diseases"))

import step_similarity as ss  # noqa: E402

# A toy GO: root > transport > endocytosis; root > death > necroptosis. Information content rises with depth.
ABOVE = {"root": {"root"}, "transport": {"transport", "root"}, "endocytosis": {"endocytosis", "transport", "root"},
         "death": {"death", "root"}, "necroptosis": {"necroptosis", "death", "root"},
         "reg_endocytosis": {"reg_endocytosis", "root"}}
REACH = ABOVE | {"reg_endocytosis": {"reg_endocytosis", "root", "endocytosis", "transport"}}
IC = {"root": 0.0, "transport": 2.0, "death": 2.0, "endocytosis": 5.0, "necroptosis": 5.0, "reg_endocytosis": 6.0}
STEP_GO = {"1": ["endocytosis"], "2": ["necroptosis"], "3": []}


def rank(terms: list[str]) -> ss.Scored:
    return ss.rank_steps(terms, STEP_GO, REACH.__getitem__, ABOVE.__getitem__, IC.__getitem__)


def test_a_term_below_the_steps_term_scores_one_and_a_cousin_scores_by_the_shared_ancestor() -> None:
    assert rank(["endocytosis"]) == [("1", 1.0, "endocytosis", "endocytosis", "endocytosis")]
    # transport and endocytosis share transport: 2 * 2 / (2 + 5); necroptosis shares only the root, so no score
    assert rank(["transport"]) == [("1", 4 / 7, "transport", "endocytosis", "transport")]
    assert rank([]) == []


def test_a_regulating_term_reaches_the_step_and_is_capped_at_one() -> None:
    # the regulates step lands on endocytosis itself: 2 * 5 / (6 + 5) = 0.91
    (idx, score, a, t, m), = rank(["reg_endocytosis"])
    assert (idx, a, t, m) == ("1", "reg_endocytosis", "endocytosis", "endocytosis")
    assert abs(score - 10 / 11) < 1e-9
    low = {**IC, "reg_endocytosis": 1.0}  # a broader regulating term would score 10 / 6: capped
    assert ss.rank_steps(["reg_endocytosis"], STEP_GO, REACH.__getitem__, ABOVE.__getitem__, low.__getitem__)[0][1] == 1.0


def test_clear_step_needs_the_score_and_the_lead() -> None:
    row = lambda idx, score: (idx, score, "", "", "")  # noqa: E731
    assert ss.clear_step([row("1", 0.9), row("2", 0.6)]) == "1"
    assert ss.clear_step([row("1", 0.9)]) == "1"
    assert ss.clear_step([row("1", 0.9), row("2", 0.88)]) == ""  # no lead
    assert ss.clear_step([row("1", 0.7), row("2", 0.1)]) == ""  # too far from any step
    assert ss.clear_step([]) == ""


def test_cell_steps_match_a_kind_of_the_steps_cell_not_a_broader_cell() -> None:
    above = {"microglia": {"microglia", "macrophage", "leukocyte"}, "leukocyte": {"leukocyte"}}.__getitem__
    step_cells = {"5": {"microglia"}, "14": {"T cell"}, "7": {"macrophage"}}
    assert ss.cell_steps({"microglia"}, step_cells, above) == {"5", "7"}
    assert ss.cell_steps({"leukocyte"}, step_cells, above) == set()
    assert ss.cell_steps(set(), step_cells, above) == set()


def test_hand_steps_reads_the_gene_links_on_a_checklist_step() -> None:
    hand = ss.hand_steps("alzheimers")
    assert hand["PSEN1"] == {"1"} and hand["TREM2"] == {"5"}
    assert ss.hand_steps("coronary_artery_disease")["PPARG"] == {"1", "5"}  # every step a gene is placed on
    assert "NCK2" not in hand  # one of the 12 genes with no step
    assert ss.hand_steps("no_such_disease") == {}
