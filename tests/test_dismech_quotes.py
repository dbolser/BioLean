"""G3.11: DisMech's own quotes through the G3.5 checker, with Europe PMC and the model faked."""
from __future__ import annotations

import json
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts/evidence"))
sys.path.insert(0, str(ROOT / "tests"))
import dismech_quotes as dq  # noqa: E402
import link_evidence as le  # noqa: E402
from test_link_evidence import FakeModel, FakeWeb, checker_answer  # noqa: E402  (papers 111 and 222)

DOC = {
    "name": "Toy disease",
    "disease_term": {"term": {"id": "MONDO:1", "label": "toy disease"}},
    "pathophysiology": [
        {"name": "Lysosome failure", "downstream": [
            {"target": "Synuclein aggregation", "causal_link_type": "DIRECT", "evidence": [
                {"reference": "PMID:111", "supports": "SUPPORT",
                 "snippet": "Loss of glucocerebrosidase caused lysosome failure, which led to accumulation of "
                            "α‐synuclein aggregates in cultured neurons."},
                {"reference": "PMID:222", "supports": "REFUTE",
                 "snippet": "Lysosomal failure did not change synuclein aggregation in mice."},
                {"reference": "PMID:222", "supports": "SUPPORT", "snippet": "Not in the paper, made up by someone."},
            ]},
            {"target": "Tremor"},
        ]},
        {"name": "Synuclein aggregation", "downstream": [
            {"target": "Tremor", "evidence": [
                {"reference": "PMID:111", "supports": "SUPPORT",
                 "snippet": "Loss of glucocerebrosidase caused lysosome failure, which led to accumulation of "
                            "α‐synuclein aggregates in cultured neurons."},
                {"reference": "PMID:111", "supports": "SUPPORT", "snippet": "Other text."}]},
        ]},
    ],
    "phenotypes": [{"name": "Tremor", "phenotype_term": {"term": {"id": "HP:1", "label": "Tremor"}}}],
}  # fmt: skip


def test_dismech_quotes_end_to_end(tmp_path: pathlib.Path) -> None:
    sk = dq.ds.convert(DOC, "toy", "Toy.yaml")
    known = tmp_path / "known.json"
    known.write_text(json.dumps({"links": [{"id": "L9", "agent": "Lysosome failure", "target": "Synuclein aggregation"}]}))
    c = FakeModel("checker", checker_answer)
    rep = dq.main(["--out", str(tmp_path / "out"), "--known", str(known), "--cache", str(tmp_path / "cache")],
                  c, le.EuropePMC(le.Cache(None), FakeWeb()), (sk, "large", "Toy disease"))  # fmt: skip

    quotes = le.read_tsv(tmp_path / "out" / "quotes.tsv")
    assert [q["stance"] for q in quotes] == ["support", "oppose", "support", "support", "support"]
    links = json.loads((tmp_path / "out" / "links.json").read_text())["links"]
    assert {k["effect"] for k in links} == {"raises"} and len(links) == 3

    by = {x["link"]: x for x in rep["links"]}
    first = by["lysosomeFailure__synucleinAggregation"]
    assert first["known_as"] == "L9"
    assert (first["papers_offered_support"], first["papers_sound_support"], first["papers_sound_refute"]) == (2, 1, 1)
    assert first["quotes_found_in_paper"] == 2 and not first["meets_bar"] and first["papers_still_needed"] == 1
    assert by["lysosomeFailure__tremor"]["quotes"] == 0
    # Two quotes from one paper are one paper: the bar needs two different papers.
    assert by["synucleinAggregation__tremor"]["papers_sound_support"] == 1
    assert rep["all_links"]["links_meeting_bar"] == 0 and rep["all_links"]["links_one_paper_short"] == 2
    assert rep["all_links"]["papers_still_needed"] == 4 and rep["all_links"]["papers_needed_before"] == 6
    assert rep["known_links"]["links"] == 1 and rep["other_links"]["links"] == 2
    assert rep["quotes"] == 5 and rep["quotes_found_in_paper"] == 3  # the made-up quote and the one too short to match fail
    assert len(c.calls) == 3  # the checker is called only for quotes found in their paper
