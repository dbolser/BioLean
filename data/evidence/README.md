# Evidence data

`evidence_codes.tsv`, `eco_anchors.tsv` and `gaf-eco-mapping.txt` are the evidence-code table
(task C4; see `biolean/evidence.py`). The rest is the evidence search's output (task G3.5).

## Evidence search output (task G3.5)

Written by `scripts/evidence/link_evidence.py`. Each folder holds `marks.tsv` (one row per quote:
PMID, quote, where it was found, the checker's mark, sound or not, models, cost), `summary.json`
(counts and cost per sound quote) and `compare.json` (against program 12's known marks in
`data/stress/12/chain/marks.tsv`). No person has checked these marks.

`parkinsons_links.json` lists the 12 Parkinson's links that have known marks, with the Lean
statement each one's sound quotes go into.

| folder | what ran | checker prompt |
|---|---|---|
| `parkinsons/check-known` | the checker alone (Haiku) on program 12's 32 quotes for links L4, L8a, L8c | v2 |
| `parkinsons/check-known-v1` | same, first prompt | v1 |
| `parkinsons/check-known-sonnet` | same, Sonnet as checker | v2 |
| `parkinsons/search` | the whole search (Sonnet searcher, Haiku checker) on L4, L8a, L8c; Europe PMC relevance and most-cited orders | v2 |
| `parkinsons/search-relevance` | first whole search, relevance order only | v1 |
| `parkinsons/dismech` | the checker alone (Haiku) on DisMech's own 61 quotes for all 69 skeleton links (G3.11, `scripts/evidence/dismech_quotes.py`); `report.json` counts links at the bar | v2 |
| `parkinsons/joins` | the whole search (Sonnet searcher, Haiku checker) on the gene and treatment links of `parkinsons_join_links.json` (G3.8, `docs/g3-joins.md`) | v2 |

The sound quotes of `parkinsons/search` are rendered in `BioLean/Stress/Parkinsons/Searched.lean`, those of
`parkinsons/joins` in `BioLean/Stress/Parkinsons/JoinStatements.lean`.
Results: `docs/programs/12-disease-pathophysiology.md`, section 16.
