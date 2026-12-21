"""G3.26-g: curated cancer- and disease-gene seed parsers, summaries, and join-links seeding."""
from __future__ import annotations

import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts" / "diseases"))
sys.path.insert(0, str(ROOT / "scripts" / "evidence"))
import cancer_gene_seeds as cgs  # noqa: E402
import link_evidence as le  # noqa: E402


def test_matches_disease_keeps_colorectal_and_excludes_off_site_tumours() -> None:
    assert cgs.matches_disease("Colorectal Adenocarcinoma", "colorectal_cancer")
    assert cgs.matches_disease("Lynch syndrome 8", "colorectal_cancer")
    assert cgs.matches_disease("familial adenomatous polyposis 2", "colorectal_cancer")
    assert not cgs.matches_disease("Gastrointestinal Stromal Tumor", "colorectal_cancer")
    assert not cgs.matches_disease("anal melanoma", "colorectal_cancer")
    assert not cgs.matches_disease("Appendix Goblet Cell Carcinoid", "colorectal_cancer")
    assert not cgs.matches_disease("colorectal diffuse large B-cell lymphoma", "colorectal_cancer")


def test_parse_cgc_hallmarks_deduplicates_pmids_and_formats_detail() -> None:
    payload = {
        "t_0": {
            "approvedSymbol": "AMER1",
            "hallmarks": {
                "cancerHallmarks": [
                    {"label": "suppression of growth", "impact": "promotes", "description": "d1", "pmid": 17510365},
                    {"label": "suppression of growth", "impact": "promotes", "description": "d2", "pmid": 20956941},
                ],
                "attributes": [
                    {"name": "role in cancer", "description": "TSG", "pmid": 21248786},
                    {"name": "function summary", "description": "inhibits Wnt", "pmid": 17510365},
                ],
            },
        },
        "t_1": {"approvedSymbol": "BMP4", "hallmarks": {"cancerHallmarks": [], "attributes": []}},
    }
    got = cgs.parse_cgc_hallmarks(payload)
    assert list(got) == ["AMER1"]
    pmids, detail = got["AMER1"]
    assert pmids == ["17510365", "20956941", "21248786"]
    assert "role=TSG" in detail and "suppression of growth" in detail


def test_parse_cgc_somatic_drops_muir_torre_and_anal_subtypes() -> None:
    rows = [
        {"target": {"approvedSymbol": "AMER1"}, "disease": {"id": "MONDO_0002271", "name": "colon adenocarcinoma"}, "literature": ["111", "222"]},
        {"target": {"approvedSymbol": "AMER1"}, "disease": {"id": "MONDO_0008018", "name": "Muir-Torre syndrome"}, "literature": ["999"]},
        {"target": {"approvedSymbol": "BRAF"}, "disease": {"id": "MONDO_0006081", "name": "anal melanoma"}, "literature": ["888"]},
    ]
    got = cgs.parse_cgc_somatic(rows, "colorectal_cancer", "MONDO:0005575")
    assert got == {"AMER1": (["111", "222"], "colon adenocarcinoma")}


def test_parse_civic_resolves_profiles_and_filters_accepted_pubmed_rows() -> None:
    variants = "variant_id\tgene\n10\tBRAF\n11\tEGFR\n"
    mps = "molecular_profile_id\tvariant_ids\n100\t10\n101\t10, 11\n"
    evidence = (
        "molecular_profile_id\tdisease\tevidence_type\tsource_type\tcitation_id\tevidence_status\n"
        "100\tColorectal Cancer\tPredictive\tPubMed\t20619739\taccepted\n"
        "101\tColon Adenocarcinoma\tPrognostic\tPubMed\t21502544\taccepted\n"
        "100\tColorectal Cancer\tPredictive\tPubMed\t99999999\tsubmitted\n"
        "100\tColorectal Cancer\tPredictive\tASCO\t12345\taccepted\n"
        "100\tGastrointestinal Stromal Tumor\tDiagnostic\tPubMed\t15146165\taccepted\n"
    )
    got = cgs.parse_civic(evidence, mps, variants, "colorectal_cancer")
    assert got["BRAF"] == (["20619739", "21502544"], "Predictive/Prognostic")
    assert got["EGFR"] == (["21502544"], "Prognostic")


def test_parse_clingen_and_gencc_keep_positive_matching_curations_only() -> None:
    hgnc = {"HGNC:7128": "MLH3", "HGNC:9121": "PMS1", "HGNC:26837": "AMER1", "HGNC:11529": "EPCAM"}
    clingen_csv = (
        '"CLINGEN GENE DISEASE VALIDITY CURATIONS","","","","","","","","",""\n'
        '"+++++++++++","+++","","","","","","","",""\n'
        '"GENE SYMBOL","GENE ID (HGNC)","DISEASE LABEL","DISEASE ID (MONDO)","MOI","SOP","CLASSIFICATION","ONLINE REPORT","CLASSIFICATION DATE","GCEP"\n'
        '"+++++++++++","+++","","","","","","","",""\n'
        '"MLH3","HGNC:7128","colorectal cancer, hereditary nonpolyposis, type 7","MONDO:0013725","AD","SOP9","Limited","https://example.org/r1","2024","GCEP"\n'
        '"PMS1","HGNC:9121","Lynch syndrome","MONDO:0005835","AD","SOP9","Refuted","https://example.org/r2","2024","GCEP"\n'
        '"AMER1","HGNC:26837","osteopathia striata","MONDO:0010310","XLD","SOP9","Definitive","https://example.org/r3","2024","GCEP"\n'
    )
    rows = cgs.parse_clingen_csv(clingen_csv, hgnc, "colorectal_cancer", "MONDO:0005575")
    assert rows == [("MLH3", "Limited", "colorectal cancer, hereditary nonpolyposis, type 7", "https://example.org/r1")]
    html = '<a href="https://pubmed.ncbi.nlm.nih.gov/11586295">p1</a> <a href="https://pubmed.ncbi.nlm.nih.gov/11586295">dup</a> <a href="https://pubmed.ncbi.nlm.nih.gov/16322221">p2</a>'
    assert cgs.report_pmids(html) == ["11586295", "16322221"]

    gencc_tsv = (
        "gene_curie\tgene_symbol\tdisease_curie\tdisease_title\tsubmitted_as_disease_name\tclassification_title\tsubmitter_title\tsubmitted_as_pmids\n"
        "HGNC:11529\tEPCAM\tMONDO:0013196\tLynch syndrome 8\tLynch syndrome 8\tDefinitive\tG2P\t19098912, 21309036\n"
        "HGNC:9121\tPMS1\tMONDO:0005835\tLynch syndrome\tLynch syndrome\tRefuted Evidence\tClinGen\t8072530\n"
    )
    assert cgs.parse_gencc(gencc_tsv, hgnc, "colorectal_cancer", "MONDO:0005575") == {
        "EPCAM": (["19098912", "21309036"], "G2P (Definitive)")
    }


def test_parse_uniprot_checks_disease_comment_id_not_other_cancers() -> None:
    results = [
        {
            "genes": [{"geneName": {"value": "TGFBR2"}}],
            "comments": [
                {
                    "commentType": "DISEASE",
                    "disease": {
                        "diseaseId": "Hereditary non-polyposis colorectal cancer 6",
                        "evidences": [{"source": "PubMed", "id": "9590282"}],
                    },
                },
                {
                    "commentType": "DISEASE",
                    "disease": {
                        "diseaseId": "Breast cancer",
                        "description": "Also increases colon cancer risk",
                        "evidences": [{"source": "PubMed", "id": "11111111"}],
                    },
                },
            ],
        }
    ]
    assert cgs.parse_uniprot(results, {"TGFBR2"}, "colorectal_cancer") == {
        "TGFBR2": (["9590282"], "Hereditary non-polyposis colorectal cancer 6")
    }


def test_build_rows_and_seed_command_preserve_existing_seeds_sentences_and_parse_links(tmp_path: Path) -> None:
    unjoined = {"AMER1": "HGNC:26837", "NRAS": "HGNC:7989", "EPCAM": "HGNC:11529"}
    placed = {
        "AMER1": {"id": "G-AMER1", "dismech_step": "4", "seed_pmids": ["17510365"]},
        "NRAS": {"id": "G-NRAS", "dismech_step": "4"},
    }
    source_hits = {
        "cgc_hallmarks": {"AMER1": (["17510365", "20956941"], "role=TSG"), "NRAS": (["24820091"], "role=oncogene")},
        "civic": {"NRAS": (["20619739", "24820091"], "Predictive"), "EPCAM": (["21309036"], "Predisposing")},
        "cgc_somatic": {"AMER1": (["22810696"], "colon adenocarcinoma")},
    }
    rows, summaries = cgs.build_rows(
        "colorectal_cancer", unjoined, placed, source_hits, seen_marks={("G-AMER1", "17510365")}
    )
    by_src = {s["source"]: s for s in summaries}
    assert by_src["call_sources_union"]["with_seed"] == "3"
    assert by_src["call_sources_union"]["placed_with_seed"] == "2"
    assert by_src["call_sources_union"]["unplaced_with_seed"] == "1"

    tsv_path = tmp_path / "seeds.tsv"
    cgs.write_tsv(tsv_path, cgs.COLUMNS, rows)

    links_path = tmp_path / "colorectal_cancer_join_links.json"
    links_doc = {
        "context": "colorectal cancer",
        "lean": {"namespace": "N", "imports": ["BioLean"]},
        "links": [
            {
                "id": "G-AMER1",
                "checklist": "genes",
                "item_id": "HGNC:26837",
                "item_label": "AMER1",
                "dismech_step": "4",
                "agent": "AMER1",
                "effect": "lowers",
                "target": "WNT and RAS cooperation",
                "meaning": "m",
                "lean": {"name": "gene_AMER1", "text": "t", "claim": ".effect g_amer1 .neg (.phenotype s_4)"},
                "seed_pmids": ["17510365"],
                "seed_sentences": {"17510365": ["AMER1 antagonizes Wnt."]},
                "query_filter": "OPEN_ACCESS:y",
                "need": 2,
            },
            {
                "id": "G-NRAS",
                "checklist": "genes",
                "item_id": "HGNC:7989",
                "item_label": "NRAS",
                "dismech_step": "4",
                "agent": "NRAS",
                "effect": "raises",
                "target": "WNT and RAS cooperation",
                "meaning": "m2",
                "lean": {"name": "gene_NRAS", "text": "t2", "claim": ".effect g_nras .pos (.phenotype s_4)"},
                "need": 2,
            },
        ],
    }
    links_path.write_text(json.dumps(links_doc, indent=2) + "\n", encoding="utf-8")

    # Dry-run leaves the file untouched.
    assert cgs.main(["seed", "colorectal_cancer", "--tsv", str(tsv_path), "--links", str(links_path), "--dry-run"]) == 0
    assert "20956941" not in links_path.read_text(encoding="utf-8")

    # Real run adds unread call-source PMIDs, skips cgc_somatic by default, preserves seed_sentences and query_filter.
    assert cgs.main(["seed", "colorectal_cancer", "--tsv", str(tsv_path), "--links", str(links_path)]) == 0
    updated = json.loads(links_path.read_text(encoding="utf-8"))
    amer1, nras = updated["links"]
    assert amer1["seed_pmids"] == ["17510365", "20956941"]  # 17510365 kept from old seeds, 20956941 added, 22810696 skipped
    assert amer1["seed_sentences"] == {"17510365": ["AMER1 antagonizes Wnt."]}
    assert amer1["query_filter"] == "OPEN_ACCESS:y"
    assert amer1["imported_pmids"] == {"cgc_hallmarks": ["20956941"]}
    assert nras["seed_pmids"] == ["24820091", "20619739"]
    assert nras["imported_pmids"] == {"cgc_hallmarks": ["24820091"], "civic": ["20619739", "24820091"]}

    # Idempotent on rerun, and valid to link_evidence.parse_links.
    assert cgs.add_gene_seeds(updated, rows) == (0, 0)
    parsed = {lk.id: lk for lk in le.parse_links(updated)}
    assert parsed["G-AMER1"].seed_pmids == ("17510365", "20956941")
    assert parsed["G-NRAS"].seed_pmids == ("24820091", "20619739")


def test_committed_colorectal_seed_tables_are_consistent() -> None:
    _, unjoined, placed, _ = cgs.disease_state("colorectal_cancer")
    rows = [r for r in cgs.g3.read_tsv(cgs.OUT_TSV) if r["slug"] == "colorectal_cancer"]
    summaries = {r["source"]: r for r in cgs.g3.read_tsv(cgs.SUMMARY_TSV) if r["slug"] == "colorectal_cancer"}
    assert rows and set(summaries) == {*cgs.ALL_SOURCES, "call_sources_union", "all_sources_union"}
    for r in rows:
        assert r["gene"] in unjoined and r["hgnc_id"] == unjoined[r["gene"]]
        assert bool(r["link_id"]) == (r["gene"] in placed)
        assert all(p.isdigit() for p in r["pmids"].split("; "))
    call_genes = {r["gene"] for r in rows if r["source"] in cgs.CALL_SOURCES}
    all_genes = {r["gene"] for r in rows}
    assert summaries["call_sources_union"]["with_seed"] == str(len(call_genes))
    assert summaries["all_sources_union"]["with_seed"] == str(len(all_genes))



def test_add_gene_seeds_skips_papers_read_since_measure() -> None:
    data = {"links": [{"id": "G-BRAF", "checklist": "genes", "seed_pmids": []}]}
    rows = [{"link_id": "G-BRAF", "source": "civic", "unread_pmids": "111; 222"}]
    assert cgs.add_gene_seeds(data, rows, sources=("civic",), read={("G-BRAF", "111")}) == (1, 1)
    assert data["links"][0]["seed_pmids"] == ["222"]
