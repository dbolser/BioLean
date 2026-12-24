## 2026-12-24 (C-step-out-hpoa: no HPOA pilot; the whole file is already in, and it adds a paper for 0 of NF1's 31 signs)

Study (TODO rule 4): would importing more of HPO's `phenotype.hpoa` give the "unplaced checklist signs" a starter
paper? **No. Nothing is left to import, and the papers HPO does cite almost never carry a causal sentence.**

- **How HPOA comes in today.** `scripts/diseases/build_disease_data.py` downloads the full `phenotype.hpoa` (pinned
  release 2026-12-09). `parse_hpoa` keeps the phenotype rows that are not negated; `symptom_checklist` writes them to
  `data/diseases/checklists/<slug>/symptoms.tsv` for the disease's and its MONDO subtypes' OMIM, Orphanet and DECIPHER
  ids, with `frequency`, `onset`, `evidence` and `reference`. Three scripts then read the `PMID:` references as seed
  papers: `symptom_placement.py` (`kept_terms`, the `hpoa_pmids` column, each placed link's `seed_pmids`),
  `symptom_seeds.py` (G3.13) and `symptom_seed_papers.py` (G3.15t, which adds Orphanet's papers too).
- **What the build drops holds no paper.** For neurofibromatosis type 1 (NF1) the full file has 394 rows on the
  checklist's 8 database ids. 8 are inheritance or clinical-course rows, none is negated, and 73 phenotype rows go by
  the own-syndrome checklist rule (D4, D6); the other 313 are the checklist. The dropped columns are `sex` and
  `modifier` (empty on all 386 phenotype rows) and `biocuration` (curator and date). Every reference HPO gives is
  already in the checklist: 86 rows cite a PubMed id, the rest cite the Orphanet, OMIM or DECIPHER record itself.
- **NF1, counted.** Before G3.43-c-a-d, 45 counted signs had no link of any kind (TODO said 49; 51 are missing from
  the placed-links file, 6 of them reached by skeleton links) and 31 of the 45 had no PubMed id, as TODO said. Today
  76 signs count, 55 are not joined, 35 of those have no link and 25 of the 35 have no PubMed id. The full file gives a
  PubMed id to 0 of the 31 (0 of the 25): 27 cite an Orphanet record and 4 only the OMIM record. The same holds for
  Smith-Magenis syndrome (0 of 26) and chronic granulomatous disease (0 of 8).
- **Do HPO's papers help where they exist? Measured over all 31 diseases.** 463 of 1,468 counted symptoms have a
  PubMed id from HPO. Of 864 symptom links, 665 have been searched (a quote row in some `marks.tsv`), and 196 of those
  carried HPO's papers as seeds: 289 link-and-paper pairs. 16 pairs gave any quote and 3 gave a quote marked sound
  (cystic fibrosis 21594779, cystinosis 32727395, type 1 diabetes 9357814), against 1,379 sound pairs from all
  searches. NF1: none. Marks are the checker's, before hand rejections; a seed on a searched link is taken as read.
- **Why.** HPO says the disease has the sign, with a frequency; a G3 link needs a sentence saying which step causes
  the sign. HPO's papers are cohort tables, guidelines and case reports (the 8 behind NF1's unlinked signs: a
  guideline, a three-case report and 6 cohorts or clinic series). G3.13, G3.15c and G3.15t found the same, and
  G3.43-c-a and G3.43-d cleared HPO's papers from NF1's and Smith-Magenis's placed links for that reason (4 of NF1's 21
  such links still hold them all, and 0 of Smith-Magenis's 20). Which signs a disease has is not the open question
  either: the checklist is HPOA.
- **The one source not yet tried on NF1** is Orphanet's per-disorder paper list (product 4), which
  `symptom_seed_papers.py` already reads for 5 diseases. It names a paper for 27 of the 31 signs, but they are 10 papers
  cited for the disorder as a whole: 2 are sources the hand searches already found and quoted as sound (28213670,
  17632510), 8 were never quoted, the NF1 GeneReviews chapter (20301288) among them. Where such papers were seeded
  (Gaucher, sickle cell, Fabry, achondroplasia), 5 of 48 pairs on searched links were sound. A seed needs a link, so
  this reaches only the 20 unjoined NF1 signs that have one, not the 35 without. Task C-step-out-hpoa-a (tiny).
- **Not measured:** colorectal cancer has no symptom links yet (4 of its 54 counted signs have a PubMed id).
  No script, data, Lean file or figure changed; the counts came from throwaway scripts over `kept_terms`,
  `symptom_seed_papers.unjoined` and `symptom_links`, the links files and every `marks.tsv`.
