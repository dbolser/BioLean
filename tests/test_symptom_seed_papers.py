"""G3.15t: cited papers (HPO phenotype.hpoa, Orphanet product 4) for unjoined symptoms, and adding them as seeds."""
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts" / "diseases"))
import symptom_seed_papers as ssp  # noqa: E402

PRODUCT4 = """<JDBOR><HPODisorderSetStatusList>
<HPODisorderSetStatus><Disorder><OrphaCode>61</OrphaCode><HPODisorderAssociationList>
 <HPODisorderAssociation><HPO><HPOId>HP:1</HPOId></HPO><HPOFrequency><Name>Very frequent (99-80%)</Name></HPOFrequency></HPODisorderAssociation>
 <HPODisorderAssociation><HPO><HPOId>HP:9</HPOId></HPO><HPOFrequency><Name>Occasional (29-5%)</Name></HPOFrequency></HPODisorderAssociation>
 <HPODisorderAssociation><HPO><HPOId>HP:2</HPOId></HPO><HPOFrequency><Name>Excluded (0%)</Name></HPOFrequency></HPODisorderAssociation>
</HPODisorderAssociationList></Disorder><Source>111[PMID]_222[PMID]</Source></HPODisorderSetStatus>
<HPODisorderSetStatus><Disorder><OrphaCode>99</OrphaCode><HPODisorderAssociationList>
 <HPODisorderAssociation><HPO><HPOId>HP:1</HPOId></HPO><HPOFrequency><Name>Frequent (79-30%)</Name></HPOFrequency></HPODisorderAssociation>
</HPODisorderAssociationList></Disorder><Source>333[PMID]</Source></HPODisorderSetStatus>
</HPODisorderSetStatusList></JDBOR>"""


def test_orphanet_papers_keeps_asked_disorders_maps_alt_ids_and_drops_excluded(tmp_path):
    path = tmp_path / "en_product4.xml"
    path.write_text(PRODUCT4, encoding="utf-8")
    got = ssp.orphanet_papers(path, {"ORPHA:61"}, {"HP:9": "HP:3"})
    assert {h: dict(p) for h, p in got.items()} == {
        "HP:1": {"111": {"ORPHA:61"}, "222": {"ORPHA:61"}},
        "HP:3": {"111": {"ORPHA:61"}, "222": {"ORPHA:61"}},
    }


def test_disease_rows_marks_papers_a_link_has_not_read():
    terms = {"HP:1": ("Pain", ["10"]), "HP:2": ("Rash", []), "HP:3": ("Cough", [])}
    orpha = {"HP:1": {"20": {"ORPHA:61"}}, "HP:3": {"20": {"ORPHA:61"}}}
    links = {"HP:1": [(Path("a.json"), "s__pain")]}
    rows = ssp.disease_rows("d", terms, orpha, links, read={("s__pain", "10")})
    assert [(r["hpo_id"], r["source"], r["pmids"], r["links"], r["unread_pmids"]) for r in rows] == [
        ("HP:1", ssp.HPO, "10", "1", ""),
        ("HP:1", ssp.ORPHA, "20", "1", "20"),
        ("HP:3", ssp.ORPHA, "20", "0", ""),  # no link to read it with
    ]
    s = ssp.summary("d", 5, terms, rows, links)
    assert (s["unjoined"], s["with_hpo_paper"], s["with_orphanet_paper"], s["with_either"], s["linked"],
            s["linked_with_unread_paper"], s["unlinked_with_paper"]) == ("3", "1", "2", "2", "1", "1", "1")


def test_add_seeds_appends_new_papers_once():
    data = {"links": [{"id": "a", "seed_pmids": ["1"]}, {"id": "b"}]}
    assert ssp.add_seeds(data, {"a": ["1", "2"], "b": ["3"]}) == 2
    assert data["links"] == [{"id": "a", "seed_pmids": ["1", "2"]}, {"id": "b", "seed_pmids": ["3"]}]
    assert ssp.add_seeds(data, {"a": ["2"]}) == 0


def test_hand_symptom_links_finds_the_symptom_by_its_lean_target():
    written = [
        {"id": "a__p_x", "hand": True, "lean": {"claim": ".effect s_a .pos (.phenotype p_x)"}},
        {"id": "a__p_y", "lean": {"claim": ".effect s_a .pos (.phenotype p_y)"}},  # not a hand link
        {"id": "a__s_b", "hand": True, "lean": {"claim": ".effect s_a .pos (.phenotype s_b)"}},  # a step
    ]
    assert ssp.hand_symptom_links(written, {"p_x": "HP:1", "p_y": "HP:2"}) == [("HP:1", "a__p_x")]
