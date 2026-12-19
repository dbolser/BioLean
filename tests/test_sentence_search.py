"""G3.28: the PMC full-text sentence search, and `symptom_placement.py links --ids`."""

from __future__ import annotations

import json
import re
import sys
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts/evidence"))
sys.path.insert(0, str(ROOT / "scripts/diseases"))
import sentence_search as ss  # noqa: E402
import symptom_placement as sp  # noqa: E402

# PMC's efetch XML of PMC10587600 (PMID 37847966), recorded 2026-12-18, reference list cut: G3.15ah-e's seed
XML = (ROOT / "tests/fixtures/pmc10587600_efetch.xml").read_text(encoding="utf-8")
HIT = {"pmid": "37847966", "pmcid": "PMC10587600", "pubYear": "2023",
       "title": "Subtle changes in central dopaminergic tone underlie bradykinesia in essential tremor.",
       "abstractText": "Bradykinesia is common in essential tremor. We asked why."}
TERMS = ["dopamin|nigrostriatal", "bradykinesia", r"\b(caus|lead|contribut|underl)"]


def pats(terms: list[str]) -> list[re.Pattern[str]]:
    return [re.compile(t, re.IGNORECASE) for t in terms]


def test_sentences_split_at_full_stops_but_not_after_abbreviations():
    text = "Loss was seen (Smith et al. 2020). See Fig. 2 for e.g. MECP2 cells. Then J. Doe found 3.5 times more! Next"
    assert ss.sentences(text) == ["Loss was seen (Smith et al. 2020).", "See Fig. 2 for e.g. MECP2 cells.",
                                  "Then J. Doe found 3.5 times more!", "Next"]


def test_the_saved_full_text_gives_g3_15ah_e_s_quote():
    rows = list(ss.paper_sentences(HIT, XML, pats(TERMS)))
    assert {r["where"] for r in rows} >= {"title", "body"}
    assert any(r["where"] == "body" and r["sentence"].startswith(
        "It has been well-established that nigrostriatal degeneration is the key factor contributing to bradykinesia")
        for r in rows)
    assert all(r["pmid"] == "37847966" and r["pmcid"] == "PMC10587600" for r in rows)
    assert len({r["sentence"] for r in rows}) == len(rows)


def test_every_term_must_match():
    assert ss.matching("Dopamine loss causes rigidity. Dopamine loss causes bradykinesia.", pats(TERMS)) == [
        "Dopamine loss causes bradykinesia."]


class FakeEPMC:
    def __init__(self):
        self.asked: list[str] = []

    def search(self, query: str, n: int, sort: str = "") -> list[dict]:
        other = {"pmid": "1", "pmcid": "", "title": "Dopamine loss causes bradykinesia.", "abstractText": ""}
        return [HIT, other][:n] if query == "a" else [HIT]

    def full_text(self, pmcid: str) -> str | None:
        self.asked.append(pmcid)
        return XML


def test_search_reads_each_paper_once_and_full_text_only_with_a_pmcid():
    epmc = FakeEPMC()
    rows, n = ss.search(epmc, [("a", 5), ("b", 5)], "", TERMS)  # type: ignore[arg-type]
    assert epmc.asked == ["PMC10587600"]
    assert n == {"papers": 2, "full_texts": 1, "papers_kept": 2}
    assert [r["pmid"] for r in rows][-1] == "1"
    _, n = ss.search(FakeEPMC(), [("a", 1)], "", TERMS, full_text=False)  # type: ignore[arg-type]
    assert n == {"papers": 1, "full_texts": 0, "papers_kept": 1}


def test_seed_appends_new_pmids_to_one_link(tmp_path, capsys):
    path = tmp_path / "links.json"
    path.write_text(json.dumps({"links": [{"id": "a__b", "seed_pmids": ["1", "2"]}, {"id": "c__d", "seed_pmids": []}]}))
    ss.main(["seed", "--links", str(path), "--id", "a__b", "2", "3", "3", "4"])
    links = json.loads(path.read_text())["links"]
    assert links[0]["seed_pmids"] == ["1", "2", "3", "4"] and links[1]["seed_pmids"] == []
    assert "a__b gains 2 seed(s): 3, 4" in capsys.readouterr().out
    with pytest.raises(SystemExit):
        ss.main(["seed", "--links", str(path), "--id", "x__y", "5"])



def test_seed_from_a_search_tsv_records_the_found_sentences(tmp_path):
    """C21-a: `seed --from` seeds the TSV's PMIDs and keeps each chosen sentence in `seed_sentences`."""
    path, tsv = tmp_path / "links.json", tmp_path / "s.tsv"
    path.write_text(json.dumps({"links": [{"id": "a__b", "seed_pmids": ["1"], "lean": {}}]}, indent=1) + "\n")
    rows = [dict.fromkeys(ss.COLUMNS, "") | {"pmid": p, "sentence": t}
            for p, t in [("2", "A causes B."), ("3", "A leads to B."), ("2", "B follows A.")]]
    tsv.write_text("\t".join(ss.COLUMNS) + "\n" + "".join("\t".join(r.values()) + "\n" for r in rows))
    ss.main(["seed", "--links", str(path), "--id", "a__b", "--from", str(tsv), "2"])
    link = json.loads(path.read_text())["links"][0]
    assert list(link) == ["id", "seed_pmids", "seed_sentences", "lean"]
    assert link["seed_pmids"] == ["1", "2"] and link["seed_sentences"] == {"2": ["A causes B.", "B follows A."]}
    ss.main(["seed", "--links", str(path), "--id", "a__b", "--from", str(tsv)])  # every row; nothing twice
    link = json.loads(path.read_text())["links"][0]
    assert link["seed_pmids"] == ["1", "2", "3"]
    assert link["seed_sentences"] == {"2": ["A causes B.", "B follows A."], "3": ["A leads to B."]}
    for absent in (["9"], ["2", "9"]):  # a named PMID with no sentence row fails, even beside one that has
        with pytest.raises(SystemExit):
            ss.main(["seed", "--links", str(path), "--id", "a__b", "--from", str(tsv), *absent])
    assert json.loads(path.read_text())["links"][0]["seed_pmids"] == ["1", "2", "3"]

@pytest.mark.parametrize("indent", [1, 2])
def test_seed_keeps_the_file_s_indent(tmp_path, indent):
    """G3.12r-e: 15 links files are written with indent 2; a splice must change only the seeds."""
    path = tmp_path / "links.json"
    data = {"links": [{"id": "a__b", "seed_pmids": ["1"]}]}
    path.write_text(json.dumps(data, indent=indent) + "\n")
    ss.main(["seed", "--links", str(path), "--id", "a__b", "2"])
    data["links"][0]["seed_pmids"].append("2")
    assert path.read_text() == json.dumps(data, indent=indent) + "\n"


def link(i: str, seeds: list[str], cached: list[str] | None = None, text: str = "") -> dict:
    return {"id": i, "seed_pmids": seeds, "imported_pmids": {"k": cached or []}, "lean": {"text": text}}


def test_links_ids_rewrites_only_the_named_links_and_keeps_their_seeds():
    """QUALITY.md (G3.15p-gaucher-next-f, Carbon F1): a new hand seed must not move other links' cached seeds."""
    old = [link("a", ["1", "2"], ["2"]), link("b", ["5"], ["5"])]
    new = [link("a", ["1", "9", "7"], ["9"], "new text"), link("b", ["6"], ["6"]), link("c", ["8"])]
    out = sp.only(old, new, ["a", "c"], {"a": ["7"]})
    assert [x["id"] for x in out] == ["a", "b", "c"]
    assert out[0]["seed_pmids"] == ["1", "2", "7"]  # kept, plus the new hand seed; drifted "9" not added
    assert out[0]["imported_pmids"] == {"k": ["2"]} and out[0]["lean"]["text"] == "new text"
    assert out[1] == old[1] and out[2] == new[2]
    with pytest.raises(SystemExit):
        sp.only(old, new, ["z"], {})
