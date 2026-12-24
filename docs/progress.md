# BioLean Formalization Progress & Trajectory

**[Live Interactive Dashboard (Tech Tree, Charts & Open Decisions) →](https://dbolser.github.io/BioLean/)** · **[Live G3 Disease Figures →](g3-figures.md)** · **[Active Hand-Off Board →](../TODO.md)**

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/progress-dark.svg">
  <source media="(prefers-color-scheme: light)" srcset="assets/progress-light.svg">
  <img alt="BioLean Formalization Trajectory and Benchmark Standings" src="assets/progress-light.svg" width="100%">
</picture>

*Regenerated via `uv run python scripts/pages/build_site.py` from pinned benchmark tables and compiled Lean 4 libraries.*

---

## Headline Standings (2026-12-24 · PR #716)

| Benchmark | Target | Current Standing | Bottleneck / Detail |
|---|---|---|---|
| **G1 · A-Level Biology** | ≥ 90% of 301 AQA rows | **98.3% ✓** (`296 / 301` whole) | `4` in part, `1` none, `0` unmapped · `765 / 780` pinned heading facts · `4,945` compiled claims on `2,850` terms |
| **G2 · Human Immunology** | ≥ 90% across 5 lists | **47.6%** min (`3 / 5` lists ≥ 90%) | **Genes 100.0%** (`1,364/1,364`) · **Reactome 98.8%** (`1,894/1,917`, `92.8%` full) · **IUIS IEI 91.2%** (`510/559`) · **GO Processes 58.5%** (`387/662`) · **CL Cells 47.6%** (`274/576`, `219` non-mouse) |
| **G3 · Small Diseases** | ≥ 90% on 100 diseases (1-paper bar) | **5 / 100 ≥ 90% ✓** (`21 / 21` checklisted modeled) | **Sickle cell 96.4%** · **Malaria 93.3%** · **Atypical HUS 90.5%** · **Cystic fibrosis 90.5%** · **Cystinosis 90.2%** · **Duchenne MD 89.5%** (1 step from 90%) · **Achondroplasia 81.0%** · **PKU 77.8%** · **Fabry 74.6%** · **Huntington 74.5%** |
| **G3 · Large Diseases** | ≥ 90% on 10 diseases (2-paper bar) | **0 / 10 ≥ 90%** (`9 / 10` modeled) | **Rheumatoid arthritis 76.4%** · **Parkinson's 69.2%** (steps `92.1%`) · **Alzheimer's 68.6%** (drugs `100%`) · **Multiple sclerosis 53.3%** (symptoms `95.5%`) · **Colorectal cancer 43.6%** · **Type 1 diabetes 41.9%** · **Asthma 27.4%** · **CAD 14.9%** · **Type 2 diabetes 13.6%** |
| **Repository Scale** | Kernel-checked Lean 4 | **433 `.lean` modules** | `3,218+` commits · `850+` offline `pytest` checks · `13,758` ontology terms & `19,735` `is_a` edges |

---

## Recent Progress Summary (Dec 19 – Dec 24 · PRs #480–#716)

### 1. G3 Small Diseases: `2 → 5` Passing ≥ 90%, All 21 Checklisted Skeletons Modeled
- **Three new ≥ 90% completions:** **Malaria** (`28.6% → 93.3%`, `14/15` symptoms, `100%` genes/treatments/steps), **Cystic fibrosis** (`72.4% → 90.5%`, `19/21` symptoms, `27/29` steps), and **Cystinosis** (`76.1% → 90.2%`, `83/92` symptoms, `100%` genes/treatments/steps) crossed the 90% threshold, joining **Sickle cell disease** (`96.4%`) and **Atypical HUS** (`90.5%`).
- **Six remaining small disease skeletons brought from `0%` into Lean:**
  - **Duchenne muscular dystrophy:** `0.0% → 89.5%` (`37/39` symptoms = `94.9%`, `1/1` gene, `9/9` treatments, `17/19` steps — one treatment-rooted step away from 90%).
  - **Huntington disease:** `0.0% → 74.5%` (`35/47` symptoms, `1/1` gene, `1/1` treatment, `17/21` steps).
  - **Chronic granulomatous disease:** `0.0% → 50.0%` (`30/60` symptoms, `6/6` genes, `1/1` treatment, `8/8` steps).
  - **Cerebrotendinous xanthomatosis:** `0.0% → 49.3%` (`33/67` symptoms, `100%` genes/treatments/steps).
  - **Neurofibromatosis type 1:** `0.0% → 38.2%` (`29/76` symptoms, `91.7%` steps).
  - **COPD:** `0.0% → 34.5%` (`10/29` genes, `15/19` symptoms = `78.9%`, `18/19` treatments = `94.7%`).
  - **Smith-Magenis syndrome:** `0.0% → 22.0%` (`24/109` symptoms, `80.0%` steps).
- **Major climbs on existing small models:** **Achondroplasia** (`58.7% → 81.0%`), **Phenylketonuria** (`50.0% → 77.8%`), **Fabry disease** (`37.3% → 74.6%`), **Rett syndrome** (`47.8% → 54.3%`), **Gaucher disease** (`38.1% → 50.3%`), **Friedreich ataxia** (`33.3% → 42.1%`), **Hemophilia A** (`8.3% → 37.5%`), **Alpha-mannosidosis** (`25.0% → 32.6%`), and **Adrenoleukodystrophy** (`18.5% → 31.5%`).

### 2. G3 Large Diseases: Broad Gene & Symptom Breakthroughs Across All 9 Modeled Diseases
- **Rheumatoid arthritis (`56.9% → 76.4%`, now #1 large model):** PMC full-text sentence search and MGI knockout seeding lifted genes to `55/72` (`76.4%`), symptoms to `28/36` (`77.8%`), treatments to `26/33` (`78.8%`), and steps to `13/16` (`81.2%`).
- **Parkinson's disease (`67.2% → 69.2%`):** Symptoms climbed to `41/58` (`70.7%`), shifting the floor to D12 genes (`27/39 = 69.2%`, with `22/27 = 81.5%` treatments and `35/38 = 92.1%` steps).
- **Alzheimer's disease (`39.2% → 68.6%`):** Genes jumped from `13/51` to `35/51` (`68.6%`), symptoms to `35/43` (`81.4%`), treatments `7/7` (`100%`), steps `26/31` (`83.9%`).
- **Multiple sclerosis (`6.7% → 53.3%`):** Re-anchoring T-cell regulator genes on step 4 plus EAE and clinical searches lifted genes from `1/15` to `8/15` (`53.3%`), symptoms from `3/22` to `21/22` (`95.5%`), treatments to `22/27` (`81.5%`), and steps to `10/13` (`76.9%`).
- **Colorectal cancer (`14.8% → 43.6%`), Type 1 diabetes (`9.7% → 41.9%`), Asthma (`8.1% → 27.4%`, steps `100%`), Coronary artery disease (`3.2% → 14.9%`), and Type 2 diabetes (`9.1% → 13.6%`):** Every modeled large disease is now bounded by D12's Open Targets ≥ 0.7 GWAS locus gene denominator rather than DisMech steps or unsearched symptoms.

### 3. Core Formalism, Literature Pipeline & Operational Resilience
- **Scientific Revisions & Symmetric Comparisons (`G1.9l`, `G1.9i-j`):** Added `BioLean/Revision.lean` beside the core to state superseded views (`lock-and-key → induced fit`, `protein → DNA`) and `Rivalry` read-backs; audited 14 size/rate comparisons in A-level claims so both ends carry honest hedges (`G1 = 98.3%`).
- **Full-Text Sentence Search, SemMedDB & Retraction Gate:** Extended `scripts/evidence/link_evidence.py` with plain sentence-level Europe PMC search, open-mirror SemMedDB abstract sentence seeding (`G3.31`), MGI knockout phenotype step matching, and automated PubMed retraction checks (`G3.43-d-d`, automatically rejecting retracted papers).
- **Outage Recovery & Conflict-Free Scaling (`C26`, `C27`):** Following a T3 server crash (`Dec 19 14:52Z – Dec 21 09:00Z`) that truncated `data/alevel/cache/model_calls.jsonl` mid-write, `biolean/model_calls.py` was hardened to write cache updates via temp-file + `fsync` + atomic `os.replace`. Hot-spot files were split into fragment directories (`changelog.d/`, `done.d/`) and generated `docs/g3-figures.md`, eliminating rebase collisions across parallel subagents.
- **G2 Human Immunology (`46.2% → 47.6%`):** Rounds 4–5 of Cell Ontology quote verification (`G2.18b`) lifted immune cells to `274/576` (`47.6%`, `219` non-mouse), while Genes (`100.0%`), Reactome (`98.8%`), and IUIS Inborn Errors (`91.2%`) remain above 90%.

---

## Daily Trajectory (`2026-12-11` → `2026-12-24`)

| Date | G1 A-Level | G2 Min | G3 Small ≥90% | Sickle Cell | Malaria | aHUS | Cystic Fibrosis | Cystinosis | Duchenne MD | Rheumatoid Arth. | Parkinson's | Alzheimer's | Multiple Sclerosis |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| **Dec 11** | 0.0% | 0.0% | 0 | 0.0% | 0.0% | 0.0% | 0.0% | 0.0% | 0.0% | 0.0% | 0.0% | 0.0% | 0.0% |
| **Dec 12** | 69.8% | 19.4% | 0 | 0.0% | 0.0% | 0.0% | 0.0% | 0.0% | 0.0% | 22.2% | 15.3% | 0.0% | 0.0% |
| **Dec 13** | 97.7% | 31.8% | 1 | 0.0% | 0.0% | **90.5%** | 0.0% | 0.0% | 0.0% | 34.7% | 43.1% | 0.0% | 0.0% |
| **Dec 14** | 98.0% | 39.0% | 1 | 0.0% | 0.0% | 90.5% | 0.0% | 0.0% | 0.0% | 36.1% | 51.7% | 0.0% | 0.0% |
| **Dec 16** | 97.7% | 45.3% | 2 | **96.4%** | 0.0% | 90.5% | 0.0% | 31.5% | 0.0% | 56.9% | 56.9% | 0.0% | 0.0% |
| **Dec 17** | 97.7% | 45.8% | 2 | 96.4% | 13.3% | 90.5% | 38.1% | 32.6% | 0.0% | 56.9% | 56.9% | 13.7% | 0.0% |
| **Dec 18** | 98.0% | 46.0% | 2 | 96.4% | 13.3% | 90.5% | 62.1% | 32.6% | 0.0% | 56.9% | 67.2% | 35.3% | 0.0% |
| **Dec 19** | 98.7% | 46.2% | 2 | 96.4% | 28.6% | 90.5% | 72.4% | 76.1% | 0.0% | 56.9% | 67.2% | 39.2% | 6.7% |
| **Dec 21** | 98.7% | 46.2% | 4 | 96.4% | **93.3%** | 90.5% | **90.5%** | 85.9% | 0.0% | 56.9% | 67.2% | 54.9% | 6.7% |
| **Dec 22** | 98.7% | 46.2% | 4 | 96.4% | 93.3% | 90.5% | 90.5% | 85.9% | 89.5% | **76.4%** | **69.2%** | **68.6%** | 6.7% |
| **Dec 23** | 98.3% | **47.6%** | 4 | 96.4% | 93.3% | 90.5% | 90.5% | 85.9% | 89.5% | 76.4% | 69.2% | 68.6% | **53.3%** |
| **Dec 24** | 98.3% | 47.6% | **5** | 96.4% | 93.3% | 90.5% | 90.5% | **90.2%** | 89.5% | 76.4% | 69.2% | 68.6% | 53.3% |

---

## Highest-Leverage Open Decisions

Full options, quantitative impact tables, and Tech Tree node links are interactive at **[dbolser.github.io/BioLean/#decisions](https://dbolser.github.io/BioLean/#decisions)** and tracked in [`TODO.md`](../TODO.md) (`## Blocked on Dan`):

1. **`G3.40-d` · Scaling past 21 small diseases (no approved drug):** None of the remaining 79 small diseases has a ChEMBL approved drug, though 60 have symptoms, genes, and DisMech steps. *Recommended:* mark treatments `"none approved"` when ChEMBL has none (scoring over the other 3 checklists) and swap only the 19 lacking a gene or DisMech file.
2. **`G3.17k / G3.17s / G3.8s` · Large-disease GWAS locus genes:** All 9 modeled large diseases hit hard ceilings on GWAS locus guesses with no known biological step (`663 / 784` genes under D12), and Tuberculosis has 0 genes at Open Targets ≥ 0.7. *Recommended:* scope headline gene checklists to Mendelian/coding genes plus locus genes backed by an animal model or drug target, and use IUIS mycobacterial-susceptibility genes for TB.
3. **`G2.18` & `G2.19` · G2 Immune Cells & Processes denominators:** 359 of CL's 576 leukocyte terms never appear in human single-cell atlases (capping 576-list coverage near ~48%). *Recommended:* headline on the 217 human-observed immune cells (`G2.18`), accept CL anatomical/state axioms (`+29` cells), and allow `inMouse` process papers + child-process derivation + 18 non-human taxon drops (`G2.19`, lifting GO processes past `75.3%`).
4. **`G3.42-c-a` & `G3.21a-steps` · DisMech step chain rules:** Counting chains rooted at joined drugs (or excluding treatment-only steps) lifts **Duchenne MD** from `89.5%` to **`94.9%`** (6th small disease ≥ 90%), while requiring non-root steps to have a sound incoming causal link tightens mid-chain branches across 14 diseases.
5. **`G3.D5-count` (PR #648) · HPO child-sign entailment:** Allowing joined HPO child signs (excluding broad `"Abnormality of X"` groupings) adds `+23` specific checklist symptoms across 18 diseases (`+44` if groupings included; `scripts/diseases/d5_count.py`).
6. **Human Calibration & CI Gate (`D16`, `Quote Audit`, `C26-a`):** 20-row human spot-check of A-level required facts (~30 min), 50-quote calibration pass on Haiku+Opus marks (~1 hr), and enabling the 44-second offline `pytest` workflow as a required branch check on `main`.
