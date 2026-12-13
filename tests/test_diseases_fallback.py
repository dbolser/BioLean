"""G3.1b fallback imports: DisMech phenotypes as symptoms, Open Targets genes above the cut."""

from __future__ import annotations

from scripts.diseases.build_disease_data import (
    OT_GENETIC_CUT,
    dismech_symptom_rows,
    drop_dailymed_only_drugs,
    drop_diagnostic_agents,
    drop_own_syndrome_symptoms,
    opentargets_gene_rows,
    treatment_checklist,
)


def test_dismech_symptoms_merge_map_frequency_and_skip_uncoded() -> None:
    doc = {
        "disease_term": {"term": {"id": "MONDO:0004979", "label": "asthma"}},
        "phenotypes": [
            {
                "name": "Exercise Intolerance",
                "frequency": "OCCASIONAL",
                "phenotype_term": {"term": {"id": "HP:0003546", "label": "Exercise intolerance"}},
                "evidence": [
                    {"reference": "PMID:2", "supports": "SUPPORT"},
                    {"reference": "PMID:9", "supports": "REFUTE"},
                ],
            },
            {
                "name": "Reduced Exercise Tolerance",
                "frequency": "FREQUENT",
                "phenotype_term": {"term": {"id": "HP:0003546", "label": "Exercise intolerance"}},
                "evidence": [{"reference": "PMID:1", "supports": "SUPPORT"}],
            },
            {"name": "Breathlessness", "frequency": "FREQUENT", "evidence": []},
        ],
    }
    rows, unmapped = dismech_symptom_rows(doc, "Asthma.yaml", "MONDO:0004979", "MONDO:0004979")
    assert unmapped == ["Breathlessness"]
    assert len(rows) == 1
    row = rows[0]
    assert row["hpo_id"] == "HP:0003546"
    assert row["frequency"] == "HP:0040282"  # the more frequent of the two names
    assert row["reference"] == "PMID:1; PMID:2"  # refuting evidence left out
    assert row["database_id"] == "DisMech:Asthma.yaml"
    assert row["match_scope"] == "exact"


def test_opentargets_rows_keep_provenance_and_sort_by_score() -> None:
    ot = {
        "ot_id": "EFO_0803536",
        "name": "multiple sclerosis symptom measurement",
        "rows": [
            {
                "target": {"id": "ENSG2", "approvedSymbol": "B", "dbXrefs": [{"id": "2", "source": "HGNC"}]},
                "datatypeScores": [{"id": "genetic_association", "score": OT_GENETIC_CUT}],
            },
            {
                "target": {"id": "ENSG1", "approvedSymbol": "A", "dbXrefs": []},
                "datatypeScores": [{"id": "genetic_association", "score": 0.95}],
            },
        ],
    }
    rows = opentargets_gene_rows(ot, "MONDO:0005301", "26.09")
    assert [r["gene_symbol"] for r in rows] == ["A", "B"]
    assert rows[1]["hgnc_id"] == "HGNC:2"
    assert rows[0]["hgnc_id"] == ""
    assert rows[0]["match_scope"] == "xref"
    assert rows[0]["sources"] == "Open Targets 26.09"
    assert rows[0]["submitters"] == "EFO_0803536; ENSG1"
    assert rows[0]["score"] == "0.9500"


def test_treatment_checklist_pools_mesh_ids_and_drops_known_bad_rows() -> None:
    inds = [
        {"parent_molecule_chembl_id": "CHEMBL1", "mesh_id": "D2", "mesh_heading": "B", "max_phase_for_ind": 4.0,
         "efo_id": "EFO:1", "indication_refs": [{"ref_type": "FDA", "ref_id": "x.pdf"}]},
        {"parent_molecule_chembl_id": "CHEMBL1", "mesh_id": "D1", "mesh_heading": "A", "max_phase_for_ind": 4.0,
         "indication_refs": [{"ref_type": "ClinicalTrials", "ref_id": "NCT1"}]},
        {"parent_molecule_chembl_id": "CHEMBL1447", "mesh_id": "D009103", "max_phase_for_ind": 4.0},
    ]  # fmt: skip
    rows = treatment_checklist(inds, {"CHEMBL1": "DRUG"})
    assert rows == [{"parent_molecule_chembl_id": "CHEMBL1", "molecule_name": "DRUG", "max_phase_for_ind": "4.0",
                     "mesh_id": "MESH:D1; MESH:D2", "mesh_heading": "B", "efo_id": "EFO:1",
                     "ref_types": "ClinicalTrials; FDA", "refs": "FDA:x.pdf"}]  # fmt: skip


def test_own_syndrome_rule_drops_a_term_only_when_no_other_subtype_carries_it() -> None:
    def row(hpo: str, mondo: str, freq: str = "") -> dict[str, str]:
        return {"hpo_id": hpo, "hpo_label": hpo.lower(), "mondo_id": mondo, "frequency": freq}

    rows = [row("HP:1", "MONDO:typical"), row("HP:1", "MONDO:syndrome", "HP:0040281"), row("HP:2", "MONDO:syndrome"),
            row("HP:2", "MONDO:child_of_syndrome")]  # fmt: skip
    kept, entry = drop_own_syndrome_symptoms(rows, {"MONDO:syndrome": "a", "MONDO:child_of_syndrome": "a"})
    # HP:1 keeps both rows, so the syndrome's frequency still counts; HP:2 goes.
    assert kept == rows[:2]
    assert entry["rule"] == "own_syndrome_subtype" and entry["count"] == 1 and entry["rows"] == 2
    assert entry["items"] == ["HP:2 hp:2"]
    assert set(entry["because"]) == {"MONDO:syndrome", "MONDO:child_of_syndrome"}


def test_drug_rules_drop_diagnostic_agents_and_dailymed_only_drugs() -> None:
    def drug(cid: str, ref_types: str) -> dict[str, str]:
        return {"parent_molecule_chembl_id": cid, "molecule_name": cid.lower(), "ref_types": ref_types}

    rows = [drug("C1", "DailyMed"), drug("C2", "ClinicalTrials; DailyMed"), drug("C3", "FDA"), drug("C4", "EMA")]
    mechanisms = {
        "C3": [{"mechanism_of_action": "Diagnostic agent"}],
        "C4": [{"mechanism_of_action": "Diagnostic agent"}, {"mechanism_of_action": "Dopamine D2 receptor agonist"}],
    }
    kept, diag = drop_diagnostic_agents(rows, mechanisms)
    assert [r["parent_molecule_chembl_id"] for r in kept] == ["C1", "C2", "C4"]  # C4 has another mechanism
    assert diag["rule"] == "diagnostic_agent_only" and diag["items"] == ["C3 c3"]
    kept, label = drop_dailymed_only_drugs(kept)
    assert [r["parent_molecule_chembl_id"] for r in kept] == ["C2", "C4"]
    assert label["rule"] == "dailymed_label_only" and label["count"] == 1 and label["items"] == ["C1 c1"]
