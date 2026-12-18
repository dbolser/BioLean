# GLP-1 / Semaglutide Demo Data

Evidence files behind BioLean's introductory derivation (`BioLean/Examples/Ozempic.lean`: *Does semaglutide reduce feeding?*), built sequentially by `scripts/demo/01_build_corpus.py` through `05_render_lean.py`.

| File | Built By | Contents |
|---|---|---|
| `glp1_corpus.parquet` | `01_build_corpus.py` | Local PubMed records matching GLP-1, DPP-4, semaglutide, and appetite terms (gitignored). |
| `grounding.json`, `ontology_uniprot.parquet`, `goa.json` | `02_grounding.py` | ChEBI, GO, HPO, MONDO, UniProt, and human GOA records for demo entities. |
| `pubtator3_relations.tsv` | `03_pubtator3.sh` | PubTator3 relations touching `GLP1R`, `DPP4`, `GCG`, and drug MeSH IDs. |
| `evidence_candidates.tsv`, `evidence.json` | `04_evidence.py` | Candidate abstracts prior to quote verification. |
| `curated.json` | Curation pass | 66 verbatim-verified PubMed quotes across 12 statements (`S1`..`S9d`), rendered into `BioLean/Lib/GLP1Statements.lean` by `05_render_lean.py`. |
