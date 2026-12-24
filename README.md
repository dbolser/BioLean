# BioLean

Formal, evidence-weighted biology in Lean 4.

**[Live Interactive Dashboard →](https://dbolser.github.io/BioLean/)** · **[Progress Report & Trajectory (`docs/progress.md`) →](docs/progress.md)** · **[G3 Disease Figures →](docs/g3-figures.md)**

BioLean represents biological claims as ontology-grounded `Statement`s (GO, ChEBI, UniProt, Cell Ontology, HPO, MONDO, UBERON, NCBITaxon) backed by PubMed IDs, ECO evidence codes, and verified verbatim quotes. Lean's kernel checks the logical structure of multi-step `Derivation`s—enforcing domain/range types, Relation Ontology property chains, and species/tissue contexts so mouse and human evidence never silently merge—while exact subjective-logic opinions over `ℚ` compute belief, disbelief, and uncertainty.

## Coverage Benchmarks

Progress is measured automatically against pinned external specifications and databases (target: **≥ 90%** on each goal; tracked live on [GitHub Pages](https://dbolser.github.io/BioLean/#progress), [docs/progress.md](docs/progress.md), and [TODO.md](TODO.md)):

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/assets/progress-dark.svg">
  <source media="(prefers-color-scheme: light)" srcset="docs/assets/progress-light.svg">
  <img alt="BioLean Formalization Trajectory and Benchmark Standings" src="docs/assets/progress-light.svg" width="100%">
</picture>

| Goal | Scope & External Denominator | Measure Command |
|---|---|---|
| **G1 · A-Level Biology** | 301 AQA 7402 knowledge rows judged whole on English read-back of compiled Lean claims (780 pinned heading facts; OCR A held out as an untuned check) | `uv run python scripts/coverage/g1.py` |
| **G2 · Human Immunology** | Minimum share across 5 cited lists: CL immune cells (576), GO immune processes (662), experimental GO immune genes (1,364), Reactome immune reactions (1,917), and IUIS inborn errors of immunity (559) | Kernel-checked theorems in `BioLean/Lib/Immune/` |
| **G3 · Disease Models** | 10 complex diseases (≥ 2 supporting papers/link) and 100 focused/monogenic diseases (≥ 1 paper/link), scored by the lowest share across HPO symptoms, genes, ChEMBL treatments, and DisMech steps | `uv run python scripts/coverage/g3.py` |

## Repository Layout

| Path | Contents |
|---|---|
| `BioLean/` | Core Lean 4 calculus: `Belief`, `Ontology`, `RO`, `Claim`, `Context`, `ProteinForm`, `Evidence`, `Rivalry`, `Coverage`, `Derivation` |
| `BioLean/Lib/` | Compiled biology library (`ALevel/`, `Immune/`, `Diseases/`, `TextbookClaimsR2/`, `TextbookClaimsR3/`, `TextbookClaimsKimball/`) |
| `BioLean/Examples/` | Self-contained theorems: `Ozempic.lean`, `Chemiosmosis.lean`, `Context.lean`, `Quantity.lean`, `Homeostasis.lean`, `Transcription.lean` |
| `BioLean/Stress/`, `BioLean/Proto/` | 1,075-case stress suite across 16 design programs and non-core prototypes (`Attack`, `AttackRules`, `Multinomial`) |
| `biolean/` | Python package: ECO lookup, D11 protein-form CURIEs, preprint deduplication, cached/subagent model runner, and abstract-to-Lean CLI |
| `data/` | Pinned external benchmarks, ontology closures, verified literature quotes, and importer manifests (`alevel/`, `immunology/`, `diseases/`, `evidence/`, `textbook/`) |
| `scripts/` | Deterministic importers, Europe PMC quote search (`evidence/link_evidence.py`), read-back judges (`coverage/`), and Pages builder (`pages/build_site.py`) |
| `site/` | Static interactive dashboard deployed to [GitHub Pages](https://dbolser.github.io/BioLean/) |
| `docs/` | Formal specification (`formal-system.md`), goal plan (`plan-2026-12-goals.md`), route studies, and 16 decision programs (`docs/programs/`) |
| `STATUS.md`, `ROADMAP.md`, `CHANGELOG.md` (entries in `changelog.d/`), `TODO.md` (done-log in `done.d/`) | Milestone state, architectural roadmap, dated empirical findings, and active agent hand-off board |

## Build & Test

```bash
# Lean 4 (requires elan; fetches Mathlib cache first)
lake exe cache get
scripts/dev/lake.sh build          # default targets (single-slot lock + shared artifact cache)
scripts/dev/lake.sh build Diseases # optional: all DisMech unsigned disease skeletons
scripts/dev/lake.sh attack2        # optional: heavy argumentation stress modules, one at a time
lake env lean BioLean/Examples/Ozempic.lean

# Python pipelines, coverage reports & dashboard
uv sync
uv run pytest
uv run python scripts/coverage/g1.py
uv run python scripts/coverage/g3.py
uv run python scripts/pages/build_site.py
```
