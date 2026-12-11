# A-level Biology baseline (task G1.1)

## 1. Answer first

BioLean compiles **12.2%** of all A-level Biology statements right now (`87 / 713`), and **17.6%** of the declarative biology statements (`87 / 494`).

- **Specs extracted:** AQA 7402 (v1.6, July 2026) and OCR A H420 (v4.1, April 2026) → **713 statements** in `data/alevel/spec.tsv`. The boards' wording is copyright and is not committed: each row holds the id, our own topic title and paraphrase, and a SHA-256 of the exact statement. Matching runs on the exact wording, kept in the git-ignored `data/alevel/source/spec_verbatim.tsv` (`data/alevel/README.md`).
- **Skills and maths share:** **30.7%** of all rows (`219 / 713`) are practical skills (`21.5%`) or maths (`9.3%`). Without a separate rule for them, `Claim` coverage of the full table caps at **69.3%**, below the 90% G1 target.
- **Corpus ceiling of the 7 OpenStax chapters:** Even if all 4,695 extracted OpenStax claims compiled, coverage would reach **20.9%** of all rows (**30.2%** of biology rows). Reaching 90% needs new sources, not just schema work.
- **Mapper accuracy (blind sample of 30):** **83.3%** exact 3-way agreement (`25 / 30`) and **90.0%** binary agreement (`27 / 30`), with zero 2-step errors (`covered` vs `not covered`).

| Scope | Board | Rows | Lean `covered` | Lean `partly` | Lean `not covered` | All OpenStax `covered` |
|---|---|---:|---:|---:|---:|---:|
| **All statements** | **Both** | **713** | **87 (12.2%)** | **104 (14.6%)** | **522 (73.2%)** | **149 (20.9%)** |
| All statements | AQA 7402 | 405 | 53 (13.1%) | 59 (14.6%) | 293 (72.3%) | 88 (21.7%) |
| All statements | OCR A H420 | 308 | 34 (11.0%) | 45 (14.6%) | 229 (74.4%) | 61 (19.8%) |
| **Biology only (`fact` + `process` + `quantity`)** | **Both** | **494** | **87 (17.6%)** | **104 (21.1%)** | **303 (61.3%)** | **149 (30.2%)** |
| Biology only | AQA 7402 | 301 | 53 (17.6%) | 59 (19.6%) | 189 (62.8%) | 88 (29.2%) |
| Biology only | OCR A H420 | 193 | 34 (17.6%) | 45 (23.3%) | 114 (59.1%) | 61 (31.6%) |

Notice that AQA and OCR give the **exact same 17.6%** Lean coverage on biology content. The baseline reflects the biology in the repo, not board formatting.

---

## 2. Proposed G1 measure

Run `uv run python scripts/alevel/map_claims.py` to recompute `data/alevel/mapping.tsv`.

- **Primary measure (biology content):** percent of `fact`, `process` and `quantity` rows (`494` rows) marked `covered` by compiled Lean `Statement`s. **Now: 17.6%** (`38.7%` including `partly`).
- **Whole-spec measure:** percent of all `713` rows marked `covered`. **Now: 12.2%** (`26.8%` including `partly`).
- **Decided (Dan, 2026-12-11, `TODO.md`):** the G1 list is AQA 7402's knowledge rows; OCR A is a check we do not tune to. On this baseline that is **53 / 301 AQA `fact` + `process` + `quantity` rows (17.6%)**. The **153 `skill/practical` rows (21.5%)** stay outside the 90% list; the **66 `maths` rows (9.3%)** are formulas that Lean can state directly (task G1.8).

---

## 3. Breakdown by statement kind

| Kind | Both (`n=713`) | AQA (`n=405`) | OCR (`n=308`) | Treatment in BioLean |
|---|---:|---:|---:|---|
| `fact` | 258 (36.2%) | 151 (37.3%) | 107 (34.7%) | `Claim.rel`, `Claim.notRel`, `Ctx` |
| `process` | 206 (28.9%) | 129 (31.9%) | 77 (25.0%) | `Claim.effect`, `Claim.rel` (`has_input`, `has_output`, `precedes`), `Claim.homeostasis` |
| `quantity` | 30 (4.2%) | 21 (5.2%) | 9 (2.9%) | `Claim.measure`, `Claim.count`, `Claim.less`, `Claim.yield` |
| `skill/practical` | 153 (21.5%) | 70 (17.3%) | 83 (26.9%) | Lab techniques, dissections, reagent tests, data/ethics evaluation — **not `Claim`** |
| `maths` | 66 (9.3%) | 34 (8.4%) | 32 (10.4%) | Equations, rates, logs, Hardy–Weinberg, Simpson's $D$, $\chi^2$, $t$-test — **Lean arithmetic, not `Claim`** |
| **Skills + maths** | **219 (30.7%)** | **104 (25.7%)** | **115 (37.3%)** | **Needs separate treatment or scope exclusion** |

OCR's skills share is higher (`37.3%` vs `25.7%`) because OCR places Module 1 (`39` practical outcomes) inside the main content tables and splits practicals into `(ii)` sub-outcomes across Modules 2–6.

---

## 4. Coverage by board section and module

### AQA 7402 broad sections

| Section | Rows | Lean `covered` | Lean `partly` | All OpenStax `covered` |
|---|---:|---:|---:|---:|
| 3.1 Biological molecules | 59 | 16 (27.1%) | 14 (23.7%) | 23 (39.0%) |
| 3.2 Cells | 52 | 12 (23.1%) | 11 (21.2%) | 19 (36.5%) |
| 3.3 Exchange with environment | 32 | 3 (9.4%) | 9 (28.1%) | 6 (18.8%) |
| 3.4 Genetic info, variation and relationships | 50 | 12 (24.0%) | 7 (14.0%) | 16 (32.0%) |
| 3.5 Energy transfers | 30 | 6 (20.0%) | 3 (10.0%) | 6 (20.0%) |
| 3.6 Response to environments | 46 | 3 (6.5%) | 10 (21.7%) | 11 (23.9%) |
| 3.7 Genetics, populations, evolution and ecosystems | 38 | 0 (0.0%) | 1 (2.6%) | 1 (2.6%) |
| 3.8 Control of gene expression | 50 | 1 (2.0%) | 4 (8.0%) | 6 (12.0%) |
| 6 Mathematical requirements | 26 | 0 (0.0%) | 0 (0.0%) | 0 (0.0%) |
| 8 Practical assessment | 22 | 0 (0.0%) | 0 (0.0%) | 0 (0.0%) |

### OCR A H420 modules

| Module | Rows | Lean `covered` | Lean `partly` | All OpenStax `covered` |
|---|---:|---:|---:|---:|
| Module 1 Practical skills | 39 | 0 (0.0%) | 0 (0.0%) | 0 (0.0%) |
| Module 2 Foundations in biology | 67 | 17 (25.4%) | 18 (26.9%) | 28 (41.8%) |
| Module 3 Exchange and transport | 28 | 1 (3.6%) | 6 (21.4%) | 4 (14.3%) |
| Module 4 Biodiversity, evolution and disease | 35 | 1 (2.9%) | 2 (5.7%) | 1 (2.9%) |
| Module 5 Communication, homeostasis and energy | 60 | 13 (21.7%) | 17 (28.3%) | 22 (36.7%) |
| Module 6 Genetics, evolution and ecosystems | 51 | 2 (3.9%) | 2 (3.9%) | 6 (11.8%) |
| 5d Mathematical requirements | 28 | 0 (0.0%) | 0 (0.0%) | 0 (0.0%) |

**Strongest topics right now:**
- OCR `5.2.1 Photosynthesis` (**66.7%** covered) and AQA `3.5.1 Photosynthesis` (**42.9%**).
- AQA `3.1.6 ATP` (**60.0%**), `3.4.1 DNA, genes and chromosomes` (**57.1%**), `3.4.2 DNA and protein synthesis` (**50.0%**), `3.4.3 Meiosis/mutation` (**50.0%**).
- OCR `2.1.6 Cell division and organisation` (**46.2%**), `2.1.3 Nucleotides and nucleic acids` (**37.5%**), `2.1.5 Biological membranes` (**37.5%**).

---

## 5. Untouched topics (0% `covered` and 0% `partly` in Lean)

These topics have **zero** matching claims in `TextbookClaimsR2` and `R3`, grouped by why they are empty:

| Gap | AQA untouched topics (rows) | OCR untouched topics (rows) | Why empty |
|---|---|---|---|
| **Ecology, populations & nutrient cycles** | `3.5.3 Energy and ecosystems` (9), `3.5.4 Nutrient cycles` (7), `3.7.2 Populations` (5), `3.7.4 Populations in ecosystems` (13) | `6.3.1 Ecosystems` (6), `6.3.2 Populations and sustainability` (5) | OpenStax Ch 19–21 not extracted |
| **Biodiversity, taxonomy & adaptation** | `3.4.4 Genetic diversity and adaptation` (13), `3.4.5 Species and taxonomy` (5), `3.4.6 Biodiversity within a community` (5) | `4.2.1 Biodiversity` (10), `4.2.2 Classification and evolution` (10) | OpenStax Ch 11–12 not extracted |
| **Mendelian inheritance** | `3.7.1 Inheritance` (8) | *(OCR `6.1.2` has 1 meiosis hit, 0 Mendelian cross hits)* | OpenStax Ch 8 not extracted |
| **Plant transport & stimuli** | `3.6.1 Stimuli and response` (12), `3.3.1 Surface area to volume ratio` (3) | `3.1.3 Transport in plants` (9) | OpenStax Ch 14 not extracted (xylem, phloem, tropisms, taxes) |
| **Biotechnology & genomics** | `3.8.3 Using genome projects` (4), `3.8.4 Gene technologies` (22) | *(OCR `6.2.1` has 0 covered, 1 partly)* | OpenStax Ch 10 not extracted (PCR, cloning, probes, fingerprinting) |
| **Water properties** | `3.1.7 Water` (1) | *(OCR `2.1.2(a)` partly)* | OpenStax Ch 2 not extracted |
| **Skills & maths appendices** | `6 Mathematical requirements` (26), `8 Practical assessment` (22) | `1.1.1`–`1.2.2` Module 1 (39), `5d Mathematical requirements` (28) | Procedural/mathematical, not `Claim` |

Topics with **0% `covered` (only `partly`)** in Lean include **adaptive immunity** (AQA `3.2.4`, `0/20` covered, `5` partly; OCR `4.1.1`, `1/15` covered) — which will be filled directly by **Goal G2** (human immunology) — plus **enzymes** (OCR `2.1.4`, `0` covered in Lean vs `5/7` covered in uncompiled OpenStax).

---

## 6. Method and 30-statement validation

### Method (`scripts/alevel/map_claims.py`)

We used deterministic ontology-term and IDF-weighted concept matching (no LLM cost, runs in <1 second):
1. Normalise UK/US biological spelling (`haemoglobin` → `hemoglobin`, `neurone` → `neuron`, `oestrogen` → `estrogen`) and exam synonyms (`Krebs cycle` → `citric acid cycle`, `reduced NAD` → `NADH`, `murein` → `peptidoglycan`, `cell-surface membrane` → `plasma membrane`, `triose phosphate` → `G3P`).
2. Ground phrases to OBO CURIEs using the 5,037 verified textbook mentions, `data/ontology/isa.json` (with 1-hop specific `is_a` parents), `oak_compare.tsv` and `ols_compare.tsv`.
3. Gate candidate claims by requiring $\ge 2$ shared biological concepts (at least one non-hub with $\text{IDF} \ge 4.2$) and $\ge 50\%$ precision of the atomic claim's biological weight inside the spec statement.
4. Select up to 8 complementary claims via greedy set cover and classify by weighted concept recall of the spec statement (`covered` $\ge 0.56$, `partly` $\ge 0.26$, else `not covered`).

### Validation (`data/alevel/validation_sample_30.tsv`)

After freezing `map_claims.py`, we drew a blind random sample of **30 statements** (`random.Random(20261211)`) and hand-checked each against `BioLean/Lib/TextbookClaimsR2` and `R3`:

- **Exact 3-way agreement (`covered` / `partly` / `not covered`):** **25 / 30 (83.3%)**
- **Binary presence agreement (`covered ∪ partly` vs `not covered`):** **27 / 30 (90.0%)**
- **Two-step errors (`covered` ↔ `not covered`):** **0 / 30 (0.0%)**

| Mapper \ Human | `covered` | `partly` | `not covered` | Total |
|---|---:|---:|---:|---:|
| **`covered`** | **2** | 2 | 0 | 4 |
| **`partly`** | 0 | **1** | 1 | 2 |
| **`not covered`** | 0 | 2 | **22** | 24 |
| **Total** | 2 | 5 | 23 | **30** |

The 5 disagreements are all 1-step boundary cases (3 slightly generous, 2 slightly strict, near-zero net bias):
1. `AQA 3.3.4.1-3` (cross-species haemoglobin oxygen affinities): Mapper `partly` (`m45432-191` hemoglobin transports oxygen), Human `not covered`.
2. `AQA 3.4.1-3` (organelle DNA is circular and histone-free): Mapper `covered`, Human `partly` (R2 states mitochondria/chloroplasts contain DNA and prokaryotes have circular DNA, not that organelle DNA is histone-free).
3. `AQA 3.4.1-4` (gene codes for polypeptide or rRNA/tRNA): Mapper `covered`, Human `partly` (R2 compiles mRNA/tRNA/rRNA roles, while the gene definition `m45455-67` is uncompiled).
4. `OCR 2.1.6(i)` (cells → tissues → organs → organ systems + 6 example tissues): Mapper `not covered`, Human `partly` (R2 compiles the hierarchy in `m45428-4..7`, but 5 of 6 named example tissues are absent so recall fell below `0.26`).
5. `AQA 3.2.2-8` (explain cell appearance in each stage of mitosis): Mapper `not covered`, Human `partly` (statement omits stage names listed in `3.2.2-7`, missing `m45461-62..84`).
