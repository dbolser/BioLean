## 2026-12-24 (C-step-out-hpoa-a: Orphanet's NF1 GeneReviews seed gives no quote on 10 links; NF1 stays 29 of 76)

Rule-4 import test, the one source C-step-out-hpoa left untried on neurofibromatosis type 1 (NF1): Orphanet
product 4's per-disorder papers, seeded on the linked, unjoined signs. **Null result. No figure moves** (symptoms
29 of 76, 38.2 percent, still NF1's lowest share). Paid cost $0.74 (Opus extraction $0.71, Haiku check $0.02); no
Opus recheck ran, because no new quote reached the checker.

- **Measure.** `neurofibromatosis_type_1` added to `symptom_seed_papers.py`'s `SLUGS`; `measure` gives NF1 76
  counted signs, 47 unjoined, 43 with an HPO or Orphanet paper (24 distinct papers), 19 with a link (the task said 20)
  and 17 of those with a cited paper not yet read on that link. The rerun also refreshes the other 5 diseases' rows,
  which had moved since G3.15t.
- **Seed.** `seed` gained `--pmids` to seed only chosen papers. The NF1 GeneReviews chapter (20301288) went onto the
  10 links whose sign Orphanet cites it for: axillary, inguinal and plain freckling, generalized hyperpigmentation and
  Lisch nodules (off melanocyte pigmentation), mild intellectual disability and global developmental delay (off the
  GABAergic plasticity defect), genu valgum and slender long bone (off bone remodelling), large hands (off the 17q11.2
  deletion).
- **Run.** Seeds-only (`--max-papers 0 --keep-earlier`), Opus searcher and extractor, Haiku checker. The chapter gave
  **0 quotes on all 10 links**, so the stop rule ("no sound quote on the first 10 links") applies.
- **Why.** The pipeline reads 20301288 as its PubMed abstract: GeneReviews chapters sit on NCBI Bookshelf (NBK1109),
  not in PMC, so "open access" does not reach `link_evidence.py`'s full-text reader. The abstract is a list of
  features and management ("characterized by multiple café au lait macules, intertriginous freckling ..."), with no
  sentence giving a cause (D5).
- **Side effect, no verdict change.** The run rewrote the first checker's marks on rows an Opus recheck had judged;
  `review --recheck` restored them. The 2 large-hands rows were checked again under the link's new hash (its seed
  list changed) and stay unsound and rejected.
- **The other Orphanet papers are not worth seeding.** Of the 7 never quoted, 5 have no PMC full text (20513137,
  26338194, 25030515, 19291764, 26368817) and the 2 that do are a 112-patient clinic series (29618358) and a single
  microdeletion case (30564341): the cohort and case-report kind C-step-out-hpoa found carry no causal sentence.
- **Rule 4 answer, closed.** Neither HPO's nor Orphanet's cited papers can move NF1; its remaining 47 unjoined signs
  need causal sentences found by search (19 linked) or a cause in the model (28 with no link).

Rerun (cached):

    D=data/evidence/neurofibromatosis_type_1; M=BioLean/Lib/Diseases/NeurofibromatosisType1
    uv run python scripts/diseases/symptom_seed_papers.py measure
    uv run python scripts/diseases/symptom_seed_papers.py seed neurofibromatosis_type_1 --pmids 20301288
    IDS=melanocytePigmentationProgramActivation__axillaryAndInguinalFreckling,neurodevelopmentalGABAergicPlasticityDefect__mildIntellectualDisability,neurodevelopmentalGABAergicPlasticityDefect__globalDevelopmentalDelay,melanocytePigmentationProgramActivation__freckling,osteoblastOsteoclastRemodelingDefect__genuValgum,osteoblastOsteoclastRemodelingDefect__slenderLongBone,melanocytePigmentationProgramActivation__generalizedHyperpigmentation,melanocytePigmentationProgramActivation__inguinalFreckling,contiguousGeneDeletionAt17q112__largeHands
    uv run python scripts/evidence/link_evidence.py run --links ${D}_symptom_links.json --ids $IDS --out $D/symptoms \
        --lean $M/SymptomStatements.lean --searcher-model opus --extractor-model opus --checker-model haiku \
        --max-papers 0 --keep-earlier --paragraphs 20 --full-text pmc --rejected $D/symptoms-rejected.tsv --link-workers 4
    uv run python scripts/evidence/link_evidence.py run --links ${D}_links.json --ids melanocytePigmentationProgramActivation__lischNodules \
        --out $D/links --searcher-model opus --extractor-model opus --checker-model haiku --rejected $D/rejected.tsv \
        --max-papers 0 --keep-earlier --full-text pmc --workers 2 --link-workers 3
    uv run python scripts/evidence/link_evidence.py review --links ${D}_symptom_links.json --out $D/symptoms \
        --recheck $D/symptoms-opus --rejected $D/symptoms-rejected.tsv --lean $M/SymptomStatements.lean
    uv run python scripts/evidence/link_evidence.py review --links ${D}_links.json --out $D/links --recheck $D/opus \
        --rejected $D/rejected.tsv --lean $M/Statements.lean
