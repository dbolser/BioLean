# `biolean` Python Package

Shared Python utilities and CLI supporting BioLean's importers, evidence verifiers, and Lean code emitters. See the **[BioLean Dashboard](https://dbolser.github.io/BioLean/)** for the full pipeline architecture.

## Core Modules

| Module | Role |
|---|---|
| `evidence.py` | Maps GO evidence codes and 2,200 ECO terms (`data/evidence/evidence_codes.tsv`) to BioLean's 13 `EvidenceKind` constructors. |
| `protein_form.py` | Parses, normalizes, and formats canonical `ProteinForm` CURIEs (`D11`: UniProt accession, residue range, and PSI-MOD sites) matching `BioLean/ProteinForm.lean`. |
| `paper_versions.py` | Collapses preprint PMIDs into their canonical published article PMIDs (`data/evidence/paper_versions.tsv`) during evidence deduplication. |
| `model_calls.py` | Content-addressed model call cache plus `--pending` batch splitter/filler (`split` / `fill`) for zero-API-key subagent execution across `judge.py`, `select_claims.py`, and `link_evidence.py`. |
| `corpus.py`, `extract.py`, `ground.py`, `emit_lean.py` | Four-stage CLI (`biolean`) converting local PubMed abstract parquets into structured extractions, exact-match CURIE groundings, and `.lean` statement modules. |

## Running Tests & CLI

```bash
uv sync
uv run pytest

# Four-stage abstract-to-Lean CLI
uv run biolean fetch 28266779 33184979 34260945 -o abstracts.json
uv run biolean extract abstracts.json --dry-run
uv run biolean ground extractions.json --abstracts abstracts.json -o grounded.json
uv run biolean emit grounded.json -o Generated.lean

# Subagent pending-call batching (used by coverage & quote-search scripts)
uv run python -m biolean.model_calls split pending.json batches/
uv run python -m biolean.model_calls fill pending.json batches/haiku-01.answers.json --model haiku
```

## Grounding & Emission Rules (`ground.py` / `emit_lean.py`)

- **Exact matching only:** Case-insensitive exact match on `(label, kind)` with primary labels preferred over synonyms and ambiguous multi-CURIE hits dropped (`CHEBI` chemical, `GO` biological process, `HP`/`PATO` phenotype, `MONDO` disease, `UBERON` anatomy, `CL` cell type, `UniProt` human protein).
- **Evidence grouping:** Statements group by `(subject, relation, object)` and deduplicate on `(PMID, polarity)` so supporting and refuting quotes from the same paper both survive. Hedged extractions are dropped unless `--keep-hedged` is passed.
- **Offline fixtures (`data/fixtures/`):** `abstracts_sample.json`, `extraction_sample.json`, `grounded_sample.json`, and `GeneratedSample.lean` test grounding and Lean emission offline without corpus parquets or API keys.
