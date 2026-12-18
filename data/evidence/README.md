# Evidence Tables & Verbatim Quote Verification

Reference mappings for evidence weighting and checked literature outputs powering Goals G2 and G3 (live metrics on the **[BioLean Dashboard](https://dbolser.github.io/BioLean/)**).

## 1. Evidence Codes & Preprint Deduplication

| File | Purpose |
|---|---|
| `evidence_codes.tsv`, `eco_anchors.tsv`, `gaf-eco-mapping.txt` | Maps 26 GO evidence codes and 2,200 Evidence & Conclusion Ontology (ECO) classes onto BioLean's 13 weighted `EvidenceKind`s (`biolean/evidence.py`, rebuilt via `scripts/evidence/build_table.py`). |
| `paper_versions.tsv` | Maps preprint PMIDs (bioRxiv/medRxiv) and Cochrane review updates to their canonical published PMIDs (`biolean/paper_versions.py`, refreshed via `scripts/evidence/paper_versions.py`) so two versions of one study never count as two independent papers. |

## 2. Literature Quote Search & Audit Outputs

`scripts/evidence/link_evidence.py` searches Europe PMC (with PMC full-text and PubMed fallbacks), extracts candidate sentences, verifies word-for-word substring presence in the paper's title/abstract/body, scores direction and scope with Haiku, and rechecks quotes with Opus.

- **Link specifications (`*_links.json`, `*_join_links.json`, `*_symptom_links.json`):** Define each causal link (`agent -> target`, polarity, plain-English `meaning` criteria, seed PMIDs, and required quote bar `need`) or immune-cell statement (`kind: "cell"`).
- **Per-target mark folders (`<disease>/`, `immune_cells*/`):**
  - `marks.tsv` — every extracted candidate quote, PMID, source section, checker polarity (`supports` / `refutes` / `irrelevant`), `sound` flag, study type, species, and model reasoning.
  - `*-opus/marks.tsv` — strict Opus audit overriding Haiku verdicts (`--recheck`), applied via `link_evidence.py review`.
  - `rejected.tsv` — manual/reviewer quote-level exclusions (e.g. parent/child stand-in under `D9`, non-matching HPO symptom under `D5`, or wrong disease scope).
  - `summary.json` — link-level pass counts and per-quote cost summaries.

Rendered Lean `Statement` modules emit to `BioLean/Stress/Parkinsons/`, `BioLean/Lib/Diseases/<Disease>/`, and `BioLean/Lib/Immune/CellQuotes.lean`. Full methodology and per-disease audit notes live in [`docs/g3-joins.md`](../../docs/g3-joins.md).
