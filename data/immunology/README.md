# Human Immunology Benchmark & Importers (G2)

Pinned datasets and Lean 4 importers for Goal G2 (capturing human immunology with literature evidence). Live coverage across all five lists is tracked on the **[BioLean Dashboard](https://dbolser.github.io/BioLean/#progress)**.

All files in this directory are generated deterministically from SHA-256-pinned upstream releases; do not edit them by hand.

## 1. The Five Benchmark Lists

G2's headline score is the **minimum** share across five external reference lists (`manifest.json` records exact URLs, release versions, SHA-256 digests, and row counts; verified by `tests/test_immunology_lists.py`).

```bash
uv run python scripts/immunology/build_lists.py   # caches ~50 MB in ~/.cache/biolean/immunology
```

| List | File | Rows | Definition | Pinned Source |
|---|---|---:|---|---|
| **Cells** | `cells.tsv` | 576 | `leukocyte` (`CL:0000738`) and descendants via `is_a` / `part_of` | Cell Ontology `2026-11-13` |
| **Processes** | `processes.tsv` | 662 | `immune system process` (`GO:0002376`) and descendants via `is_a` / `part_of` (excludes `regulates`-only terms) | Gene Ontology `2026-08-05` (`2026-07-26` ontology) |
| **Genes** | `genes.tsv` | 1,364 | Human gene products (1,326 UniProt proteins, 38 miRNAs; 51 complexes excluded) with experimental GO immune annotations (including `regulates` closure) | GOA Human `2026-08-05` (`EXP/IDA/IPI/IMP/IGI/IEP` + `HTP`) |
| **Reactions** | `reactions.tsv` | 1,917 | Reaction-like events under *Immune System* (`R-HSA-168256`: 1,433 Reactions, 460 BlackBoxEvents, 24 Polymerisations/Depolymerisations) | Reactome release `98` |
| **Inborn Errors** | `iei.tsv` | 559 | Monogenic immune disorders merged by `(disease, genetic defect, IUIS table)` across 498 genes | IUIS 2024 classification (July 2024 workbook) |

> **Why no cell–cell signalling list?** Surveyed ligand–receptor databases either lack cell-pair specificity (Reactome Cytokine Signaling is already in `reactions.tsv`), omit a data licence (CellPhoneDB v5), lack versioned releases (OmniPath), or contain unreferenced text-mining only (ImmuneXpresso).

---

## 2. Lean Importers & Evidence Pipelines

Every importer supports `--check` to regenerate offline from pinned local files and fail on drift. Kernel-checked count theorems (`by decide +kernel`) live in `BioLean/Lib/Immune/`.

### Immune Cell Types (`BioLean/Lib/Immune/Cells.lean`)

A cell counts toward the G2 share (`Cell.withPaper`) only when **lineage**, at least one **marker**, and at least one **function** are stated in Lean, each backed by a PubMed ID. Under decision `D9`, markers and quotes from parent or child cell types never stand in for a cell; mouse evidence is wrapped in `inMouse` (`NCBITaxon:10090`) and counted alongside a separate human/non-mouse theorem (`Cell.withPaperNoMouse`).

Sources combined by `scripts/immunology/import_cl.py`:
- **CL axioms & definition citations:** `is_a`, `develops_from`, membrane marker axioms, `capable_of`, and `participates_in` from full `cl.obo`, paired with PMIDs/PMCIDs/DOIs from `def:` xrefs (`cells_def_refs.tsv`, `cells_pmid_years.tsv`).
- **GO & GO-CAM cell functions:** Human GAF (`CellGOFunctions.lean`), MGI mouse GAF in `inMouse` context, `go-plus` logical definitions (`logdef_functions`), Noctua GO-CAM models (`gocam_functions`), and verified definition-text functions (`def_functions.py` -> `cell_def_functions.tsv`).
- **HuBMAP ASCT+B markers:** Organ reference tables (`import_asctb.py` -> `asctb_markers.tsv`, `CellMarkers.lean`) cited to primary PMIDs.
- **Literature quote search (`cell_quotes.py`):** Candidate functions (`cell_function_candidates.tsv`), candidate markers (`cell_marker_candidates.tsv`, checked against parent/child gene collisions), and exact-phrase lineage seeds (`cell_lineage_seeds.tsv`), verified word-for-word via `scripts/evidence/link_evidence.py` (Haiku pass + strict Opus recheck -> `cell_quotes.tsv`, `CellQuotes.lean`).

See [`docs/g2-cells-route.md`](../../docs/g2-cells-route.md) for the ceiling analysis across all 576 CL terms.

```bash
uv run python scripts/immunology/import_cl.py --check
```

### Immune Processes & Genes (`BioLean/Lib/Immune/GOAnnotations*.lean`)

`scripts/immunology/import_go.py` compiles human GO annotations citing a PubMed ID (excluding PAINT `PMID:21873635`) into `gene_product <relation> process` statements, refining processes with `occurs_in` cell/anatomy extensions (`UBERON` / `CL`) and mapping GO evidence codes to ECO kinds via `biolean.evidence.lookup`.

- `go_stated.tsv` tracks per-process and per-gene statement/paper counts plus cross-library coverage (`cells_processes.tsv`, `reactome_processes.tsv`, `gocam_processes.tsv`).
- Non-experimental human lines citing primary PMIDs (`NAS`, `TAS`, `ISS`, `IC`) emit to `GOAnnotationsOthers.lean`.

```bash
uv run python scripts/immunology/import_go.py --check
```

### Reactome Immune Reactions (`BioLean/Lib/Immune/Reactome*.lean`)

`scripts/immunology/import_reactome.py` compiles all 1,917 reactions from Reactome release 98 BioPAX (`Homo_sapiens.owl`, supplemented by pinned content-service metadata in `reactome_service.json` and polymer definitions in `reactome_polymers.json`) across 5,000-statement Lean modules.

- Proteins are represented losslessly using `BioLean/ProteinForm.lean` (`D11`: UniProt accession, residue range normalized against pinned `UniProt` sequence lengths, and PSI-MOD modifications).
- Drugs and ungrounded participants map to Guide to Pharmacology ligands or ChEBI classes (`reactome_stated.tsv` records `full`, `loss`, or `none` per reaction).
- Design details and BioPAX probe comparison: [`docs/g2-reactome-probe.md`](../../docs/g2-reactome-probe.md) and [`docs/g2-reactome-import.md`](../../docs/g2-reactome-import.md).

```bash
uv run python scripts/immunology/import_reactome.py --check
```

### GO-CAM Causal Models (`BioLean/Lib/Immune/GOCAM*.lean`)

`scripts/immunology/import_gocam.py` lifts PMID-cited edges from production human Noctua GO-CAM models (`noctua-models-json.tgz`) touching G2 entities into 11,023 class-level Lean statements (`gocam_models.tsv`). Unreferenced Reactome-derived Noctua exports are excluded in favour of the BioPAX importer above.

```bash
uv run python scripts/immunology/import_gocam.py --check
```

### Inborn Errors of Immunity (`BioLean/Lib/Immune/IEI*.lean`)

`scripts/immunology/import_iei.py` links each of the 559 IUIS disorders (`iei_stated.tsv`) to its HGNC/NCBI gene, disease entity, lymphocyte/myeloid count phenotypes (`Row.cellCounts`), **broken molecular step**, and **immune symptom**, requiring a PMID on both step and symptom (`Row.withPaper`):

- **Disease matching:** Resolved in priority order across IUIS OMIM xrefs, HPO `genes_to_disease.txt`, IUIS subtable HPO phenotypes, Orphanet immune disorders (`Orphadata`), MONDO germline links, verified Opus/Haiku disambiguation (`iei_model_picks.tsv`, `iei_pick_reference.tsv`), UniProt disease notes (`iei_uniprot.tsv`), or the IUIS disorder itself when absent from external databases.
- **Broken step sources:** Reuses `BioLean.Immune.GO` experimental immune statements where available, falling back in order to non-immune experimental human GO processes (`IEISteps*.lean`), RNAcentral GOA (`goa_human_rna`), experimentally cited UniProt Function notes (`IEIUniProt.lean`), curated Reactome TAS reactions (`IEIReactome.lean`), and Opus-verified case-report quotes (`iei_paper_steps.tsv`, `IEIPaperSteps.lean`).
- **Immune symptom sources:** Manual PMID-cited HPO annotations under `HP:0002715` (*Abnormality of the immune system*) or `HP:0012145` (*Bone marrow failure*), falling back to Orphanet disorder citations, Opus-verified GeneReviews quotes (`genereviews.py` -> `iei_genereviews.tsv`; each read against its subtype's own reports in `iei_genereviews_subtype.tsv`, G2.9k), and primary case-report quote searches (`symptom_papers.py` -> `iei_symptom_papers.tsv`).

```bash
uv run python scripts/immunology/import_iei.py --check
```
