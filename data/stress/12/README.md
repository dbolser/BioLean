# Program 12 data

See `docs/programs/12-disease-pathophysiology.md`. Nothing is run yet; these are the inputs.

| file | what | from |
|---|---|---|
| `dismech/Parkinsons_Disease.yaml` | DisMech's Parkinson's file, unchanged | https://github.com/monarch-initiative/dismech, `kb/disorders/Parkinsons_Disease.yaml`, commit `d71d777211333f61bb835d3662b65b0eaf5dba1c`, fetched 2026-11-19. Licence BSD-3-Clause. sha256 starts `ceaf322bccddf8a6` |
| `dismech_counts.tsv` | steps, links, evidence items, accounts, links to symptoms | `uv run --with pyyaml python scripts/stress/dismech_count.py` |
| `indra_agent_counts.tsv` | INDRA statements and evidence items for five agents | `discovery.indra.bio/api/get_statements`, 2026-11-19; command in the program doc, section 5. The raw responses were not kept |
