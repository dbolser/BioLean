# Program 12 Baseline Data (Parkinson's Pathophysiology)

Initial inputs and quote-verification datasets from Program 12 ([`docs/programs/12-disease-pathophysiology.md`](../../../docs/programs/12-disease-pathophysiology.md), executed `2026-12-09`), which seeded the multi-disease G3 pipeline ([`data/evidence/README.md`](../../evidence/README.md)).

| Path | Provenance & Contents |
|---|---|
| `dismech/Parkinsons_Disease.yaml` | Upstream [Monarch DisMech](https://github.com/monarch-initiative/dismech) Parkinson's model (`d71d777`, BSD-3-Clause). |
| `dismech_counts.tsv`, `indra_agent_counts.tsv` | Baseline step, causal-link, and INDRA statement counts (`scripts/stress/dismech_count.py`). |
| `e1/items.json`, `e1/papers.json`, `e1/marks.tsv` | Verification of DisMech's 62 attached quotes against PubMed abstracts (`scripts/stress/dismech_quotes.py`): 25 of 62 confirmed sound. |
| `chain/links.json`, `chain/marks.tsv` | 121 candidate quotes searched across 12 core Parkinson's chain links (56 verified sound), rendered into `BioLean/Stress/Parkinsons/Statements.lean` by `scripts/stress/parkinsons_render.py`. |
