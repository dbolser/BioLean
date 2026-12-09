# Program 12 data

See `docs/programs/12-disease-pathophysiology.md`. E1 (the quote check) was run on 2026-12-09; the rest are inputs.

| file | what | from |
|---|---|---|
| `dismech/Parkinsons_Disease.yaml` | DisMech's Parkinson's file, unchanged | https://github.com/monarch-initiative/dismech, `kb/disorders/Parkinsons_Disease.yaml`, commit `d71d777211333f61bb835d3662b65b0eaf5dba1c`, fetched 2026-11-19. Licence BSD-3-Clause. sha256 starts `ceaf322bccddf8a6` |
| `dismech_counts.tsv` | steps, links, evidence items, accounts, links to symptoms | `uv run --with pyyaml python scripts/stress/dismech_count.py` |
| `indra_agent_counts.tsv` | INDRA statements and evidence items for five agents | `discovery.indra.bio/api/get_statements`, 2026-11-19; command in the program doc, section 5. The raw responses were not kept |
| `e1/items.json` | the 62 evidence items on links, one row each, with `in_abstract` (quote found in the PubMed title or abstract by string match) | `uv run --with pyyaml python scripts/stress/dismech_quotes.py`, 2026-12-09 |
| `e1/papers.json` | title, abstract and PMC id for the 36 papers | same script, from PubMed |
| `e1/marks.tsv` | E1 marks for each item: quote found where, says the link, right direction, sound | two agent checkers per paper and a third where they disagreed (2 items), 2026-12-09. Not checked by a person |
| `chain/marks.tsv` | 121 candidate quotes for 12 chain links (L1 to L8d: the 8 with no sound quote; M1 to M4: the 4 with one DisMech quote each), each marked with the E1 test; 56 are sound | two agent searchers and one agent checker per link, 2026-12-09; every quote then matched against its PubMed abstract by `dismech_quotes.squash`: 120 of 121 match. The miss (L8b-11, not sound) starts with the section label "SIGNIFICANCE:", which PubMed stores apart from the text. Not checked by a person |
| `chain/links.json` | the 12 links as given to the searchers, and the checker's verdict on each | same run |

The Lean statements in `BioLean/Stress/Parkinsons/Statements.lean` are rendered from the two marks tables by `python scripts/stress/parkinsons_render.py`.
