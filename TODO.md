# TODO: the hand-off board

Every agent working on BioLean reads this file first and updates it last. It is the only memory
between agents. Keep each item to one or two lines with a pointer to where the detail lives.

## Rules for agents

1. **Start:** read this file, then `STATUS.md`. Pick a task from **Ready**. Claim it by moving it to
   **In progress** with your name (model and thread or branch) and the date. Commit that claim with
   your first push.
2. **Work small.** One task, one branch, one pull request. Prove it (`lake build`, `uv run pytest`),
   then open the pull request. Merge when checks and bot reviews are clean. Doc-only changes may go
   straight to main.
3. **Finish:** move your task to **Done (last 7 days)** with the pull request number and one line on
   what it found. Add the next steps you discovered to **Ready** (or **Blocked on Dan** if only Dan
   can decide). If you stop part-way, leave a **Next step:** line under your task saying exactly
   where you stopped.
4. **Step out before grinding.** Before any tedious task (annotating papers, mapping terms by hand),
   ask: can we import this (Monarch, DisMech, Reactome, GO-CAM, SIGNOR, IEDB, ImmPort, HPO,
   MONDO, CL)? Would one new ontology term or relation remove the need? Record the answer here.
5. **Model choice.** Deep design or research: Fable, Carbon or Astra. Code: Opus or Sol (Neon when
   Sol is out of usage). Tedious bulk work: Hydrogen, Terra, Sonnet or Haiku, after a small
   validation sample shows the cheap model is good enough. Record the sample result here.
6. **One Lean build at a time on this machine; run every lake command as `scripts/dev/lake.sh`**
   (e.g. `scripts/dev/lake.sh build`, `scripts/dev/lake.sh env lean F.lean`). A single `lean` process
   can take 7 to 21 GB (20.8 GB measured on `Attack2.Neurogenesis`, C8), and parallel builds have
   killed agents three times (out of memory), so the script waits for `/tmp/biolean-lake.lock`. It
   also links main's `.lake/packages` into a new worktree and turns on Lake's shared artifact cache,
   so a new worktree compiles only the modules its change touches (and what imports them); modules
   any checkout has built are hard-linked in. A change to a core file is still slow: editing
   `Evidence.lean` took 9 min 37 s to rebuild (C11b), so prove such changes once. For the program 11 and 11b
   studies, run `scripts/dev/lake.sh build Attack2` when you touch them, `Proto.AttackRules`, or what they import.
7. Findings go in `CHANGELOG.md`; direction in `ROADMAP.md`; code debt in `QUALITY.md`.

## Goals (Dan, 2026-12-11)

Each goal needs a measure that a script can compute. The measures below are proposed in
`docs/plan-2026-12-goals.md` section 2 (task S1); Dan confirms them under "Blocked on Dan".
`scripts/coverage/g1.py` and `g3.py` print G1 and G3; C5 joins them into one report.

| id | goal | measure | now |
|---|---|---|---|
| G1 | Formalise 90 percent of A-level biology in Lean | share of AQA 7402 knowledge rows (`data/alevel/spec.tsv`) whose claims all compile and, read back in English, say the whole row. OCR A and 200 mark-scheme points are checks we do not tune to | 69.8 percent: 210 of 301 AQA knowledge rows said whole by their compiled claims read back in English; 50 in part, 10 not at all, 31 with no claim (`scripts/coverage/g1.py`, Haiku judge, each row the vote of 3 draws since G1.12f; the 6 rows whose draws split on whole take one Opus draw since G1.12h, `docs/g1-judge.md`). Every plain row of 3.2 to 3.8 is whole, and 40 of 41 of 3.1 (3.1.4.2-6, history of ideas, has no claim); 1,775 claims on 1,032 terms, 605 local, no claim has evidence yet. Of the 91 rows not whole, 90 are topic headings: 84 in 3.2 to 3.8 wait for required facts (G1.13b to h, Dan's call), 6 are 3.1's pinned rows (66 of 73 facts stated). Before G1.4: 0.3 percent |
| G2 | Capture 90 percent of human immunology, with evidence, in a formal model | the lowest of five shares, each stated in Lean with a paper: immune cells (CL, 576), processes (GO, 662), genes (GO annotation, 1,364), reactions (Reactome, 1,917), inborn errors (IUIS, 559); lists in `data/immunology/` | 19.4 percent, set by cells: cells 112 of 576 (19.4; 93 without mouse evidence), processes 258 of 662 (39.0), genes 1,364 of 1,364 (by construction), reactions 1,894 of 1,917 (98.8; 505 in full), inborn errors 466 of 559 (83.4). PRs 29 to 35, 39, 43, 48, 49, 51, 52, 54, 55, 57, 66, 71, 72, 78, 83, 84, 86, 95 and 97 |
| G3 | Model 10 diseases on the scale of Parkinson's to 90 percent coverage, and 100 smaller diseases | per disease, the lowest share of four outside checklists (symptoms, genes, treatments, steps) joined to the model by links with 2 sound quotes each (1 for small diseases); G3 counts diseases at 90 or more | 0 of 10 large, 0 of 100 small. Parkinson's lowest share 15.3 percent (symptoms, 19 of 124; 15 before G3.13c, G3.13d joined none; ceiling 83 while the checklist keeps 41 non-Parkinson's signs of atypical subtypes); steps 15.8, treatments 62.1, genes 73.3 percent. Rheumatoid arthritis (second model, DisMech skeleton): lowest 22.2 percent (genes 16 of 72 after G3.8d); symptoms 13 of 45 (28.9) and steps 13 of 16 (81.2) after G3.10f; treatments 33 of 55 (60.0). Small: 21 have checklists (13 complete, G3.12b); 3 have a model (G3.12d). Atypical HUS lowest 57.1 percent (symptoms 12 of 21); genes 6 of 7, treatment 1 of 1, steps 8 of 8 (G3.12e). Sickle cell lowest 0 percent (genes 0 of 1, treatments 0 of 7); symptoms 10 of 28 (35.7), steps 7 of 7 (G3.12f). Hemophilia A lowest 0 percent (genes 0 of 1, treatments 0 of 19); symptoms 2 of 24 (8.3), steps 3 of 6 (G3.12f) |

## In progress

- G3.8c Type 2 diabetes genes and treatments: Opus, delegated thread, 2026-12-12 23:05 UTC.

## Ready

- **G1.12g Retire stale selector choices** (tiny; from G1.12d). A kept choice never leaves while the row's text is
  unchanged, so a weak early pick stays. Before a big rewrite of a section's claims, run
  `select_claims.py run --fresh --rows ...` on that section only and rejudge, rather than all 301 rows.
- **G1.9j 3.4's claims use the rank "species" as a taxon** (code, tiny; from G1.9f). TAXRANK:0000006 is the rank; claims
  3.4.5-1 to -4 ("a species is a taxon", "a species is inside a genus", "Homo sapiens is a species") read it as a class
  of organisms. Switch them to `BLN:species` (G1.9f) or state "has rank"; rerun selector and judges on 3.4.5.
- **G1.9k Tumour rows of 3.8 from the written claims** (small; from G1.9g). 3.8.2.3-2 (oncogenes, tumour suppressor genes,
  their abnormal methylation, oestrogen in some breast cancers) is in part for Haiku and not at all for Opus, and
  3.8.2.3-1 (benign against malignant) has no claim: both are headings, so they wait on G1.13h's facts, but the claims
  are plain biology (an oncogene raises cell division; a tumour suppressor gene lowers it; methylation of a tumour
  suppressor gene silences it). Write them with the 3.8 file if Dan's G1.13 call is slow.
- **G1.4c 3.1's pinned rows the G1.4b rerun lost** (small; from G1.4b). The selector rerun cost 3.1.3-6 its F3 (many
  energy-rich C-H bonds make a compact store; both judges) and 3.1.3-9 its F1 (Haiku only; Opus whole). F3 is a "so"
  (C12); F1 flips with the selector (back after G1.11e's rerun: 65 of 73). G1.9m's rerun cost 3.1.4.1-7 its F1 (proteins'
  roles) and 3.1.4.1-9 its F3 (one oxygen per iron) for Haiku: 62 of 73; G1.12d kept G1.11e's choices: 65 of 73. Facts stated 66 to 64 of 73. Try a claim that says many C-H bonds per mass
  without a "count" (counts are parts) before waiting on C12; rerun the selector and both judges on 3.1.3.
- **G1.9l History of ideas has no read-back** (deep, tiny; from G1.4b). 3.1.4.2-6 (ideas about enzymes revised: lock
  and key to induced fit) is the last plain row of 3.1 with no claim, and 3.1.5.1-6 (DNA once doubted) needs the same.
  The `Rivalry` layer holds this but is not a claim; weigh a read-back for a superseded hypothesis beside C12.
- **G1.9i A difference of quantities** (deep, small; from G1.9d and G1.9e). 3.5.3-5 (NPP = GPP - R) moves between
  whole and in part with the selector, because the core states equations only as signs (`determined by` plus signed
  effects). A `difference` claim form (Q = A - B, with read-back) would settle it and 3.5.3-7 (N = I - (F + R)); weigh
  it beside C12. Until then expect it to flip on reruns.
Seeded by S1 from `docs/plan-2026-12-goals.md` section 4, which has the order, what each task
needs first, and the model tier. "after X" means X must be merged first.

**Evidence search without the `claude` CLI (C13b, PR 62).** Every `link_evidence.py` task below runs through the
pending route; add `--pending FILE` to its `run` or `check` command, then:

    uv run python -m biolean.model_calls split FILE BATCHDIR          # prints each batch and its subagent brief
    # one Agent per batch, model = the batch's file prefix (haiku, sonnet, opus), brief as printed
    uv run python -m biolean.model_calls fill FILE BATCHDIR/haiku-01.answers.json --model haiku   # each answers file
    # rerun the same command until it prints "0 links wait on 0 model calls"

A link takes up to 3 rounds (queries, extraction, checker), 5 with seed papers; a waiting link writes no marks.

Days 1 to 3:
- **C10b Opt-in Attack2 CI on a larger runner** (code, small; after C11b). Try a manual `Attack2` job on a
  runner sized for the measured 20.8 GB Lean peak. The default CI runner measured in C10 has 15,700 MiB.
- **G2.9l A second term for the 15 OMIM-only rows G2.9f left without a symptom** (bulk, small; from G2.9f, PR 78).
  C9, CCR2, CD59, FANCL, FANCM, LSM11, NLRP1 (vitiligo row), PSMB4, RAD51C, RNASEH2B, THBD, XRCC2 found no sound quote;
  BRCA1, CSF2RA, RANBP2 lost theirs to Opus. Several picks were weak (`iei_symptom_picks.tsv` says why). Pick another
  term from the papers the run already read (`data/immunology/symptom_papers/haiku/marks.tsv`, quotes Haiku marked
  irrelevant often name another feature), then rerun `symptom_papers.py links` and the same route; the cache makes the
  15 done links free. THBD (thrombophilia) and FANCM (ovarian failure) may have no immune feature at all: say so.
  Up to 15 rows gain.
- **G2.7 note from G2.9f:** check DBR1's accepted quote (PMID 39636299): it describes a patient of the DBR1 brainstem
  encephalitis series (Zhang 2018), while the row's OMIM disease is the xerosis and growth failure syndrome (620510).
  31 of G2.9f's 85 accepted papers are author statements (`EPR`); sample them too.
- **G2.9h Symptoms from case reports for the 37 inborn errors with a step but no disease** (bulk; from G2.9g).
  No database has a disease for them (OMIM, MONDO, Orphanet June 2026; `iei_stated.tsv` `none`, `conflict`,
  `ambiguous` with `step_papers` > 0). Find the gene's first case report in Europe PMC and check one immune symptom
  with the G3.5 checker (`scripts/evidence/link_evidence.py`); no longer waits on the login: pending route (top of Ready). Up to 37 rows gain.
  Step out first (coordinator rule 4, 2026-12-12 09:5x UTC): UniProt's "Involvement in disease" notes name the
  disease and cite the case report (ECO:0000269) for most IEI genes; G2.13 fetches them. Use those PMIDs as the
  case reports before any Europe PMC search. G2.13 (PR 51) result: the set is now 42 rows (5 rows gained a UniProt
  step). 14 of their genes have a cited disease note in `data/immunology/iei_uniprot.tsv` (by gene, `note` disease,
  `mim`, `pmids`); the other 28 genes have none, so Europe PMC is still needed for them. Some notes name a non-immune
  disease (APOL1 glomerulosclerosis, PMVK porokeratosis, PSMD12 Stankiewicz-Isidor): check fit before use.
  G2.13b (PR 54): the set is now 45 rows (ALPI, RHBDF2 and SRP19 gained a Reactome step).
  G2.13c (PR 57): 42 remain. Start OAS1, OAS2 and RNASEL deficiency from their shared MIS-C report (PMID 36538032).
- **G2.9k Subtype-specific GeneReviews statements** (small; from G2.9j). All 12 GeneReviews symptoms rest on a
  chapter's statement about its whole disorder ("FA", "DC/TBD"). For rare subtypes (FANCE, CTC1 Coats plus) check the
  subtype's own case report before G2.7's paper audit trusts them; drop any the case report contradicts.
- **G2.13e Symptoms for the two reviewed inheritance conflicts** (small, from G2.13c). Check HPO or DisMech for
  phenotypes specific to IL1R1 CRMO3 (PMID 37315560) and recessive STING1 SAVI (PMID 36275728). Up to 2 rows gain.
- **G2.7 note from G2.13d:** sample the 9 paper steps (`data/immunology/iei_paper_steps.tsv`) first. FAT4 and PAX1
  each rest on one review sentence (FAT4's about mice); SAMD9L's and RNU7-1's include reviews too. Does the paper's own
  data show the step?
- **G2.9i Three remaining ambiguous rows** (from G2.9g and G2.13c). POLR3A and SH2B3 fit no available candidate
  by inheritance. TRAF3 awaits the OMIM override decision under Blocked on Dan.
- **G2.16f The 21 cells G2.16e left out** (deep, small; from G2.16e). 11 lack only a lineage quote: mature eosinophil, B
  cell, CD4-positive helper T cell, CD4-positive alpha-beta T cell, CD8-positive alpha-beta T cell, mature NK T cell,
  mature T cell, precursor B cell, activated CD4-positive alpha-beta T cell, leukocyte, regulatory T cell. Two review
  rounds (G2.16d, G2.16e) found none Opus calls sound: reviews state lineage as subset lists ("T cells are divided into
  CD4 and CD8"), which Opus reads as partial. Step out first: does a subset list state that each listed subset is a
  kind of the parent? If Dan says yes, recheck the cached Haiku-sound is_a quotes (`immune_cells-reviews/marks.tsv`)
  with that reading, for the listed child only (not the parent's is_a, Codex's PR 95 catch). Up to 11 cells. The other
  10 also lack a marker or function: DN4 thymocyte (pre-TCR, 3 reviews), the 3 CD69 double-positive subsets and
  Gr1-high myeloid suppressor cell wait on Dan's stand-in question (Blocked).
- **G2.7 note from G2.16b and G2.16d:** sample the 49 stated quotes in `data/immunology/cell_quotes.tsv` (51 less 2
  other species). 19 are about mouse cells, 20 name no species; several state the cell's lineage only through a list of
  subsets ("divided into DN1 to DN4", "T cells are divided into alpha-beta or gamma-delta"). G2.16d's
  cytotoxic T cell quote (PMID 42953139) says "CD8 T cells", not alpha-beta, and names no species though marked human.
- **G2.17h Papers for the functions of the 12 cells HuBMAP gave their first marker** (step out first; from G2.17g).
  Centroblast, centrocyte, T follicular regulatory cell, monocytoid B cell, thymic medullary and cortical macrophages,
  immature NK T cell, 5 thymocyte stages: none of their CL definitions states a function, and GO, GO-CAM and MGI give
  none (G2.17). Known candidates: somatic hypermutation (centroblast), germinal centre selection (centrocyte),
  suppression of the germinal centre response (T follicular regulatory cell), phagocytosis of apoptotic thymocytes
  (thymic macrophages). The 5 thymocyte stages have only development (beta selection), so they wait on G2.17f. Ask
  Dan first about the parent stand-in (G2.17e): T follicular regulatory cell would take regulatory T cell's function.
  Otherwise use `link_evidence.py`'s cell mode (G2.16b): one `function` statement per cell, built as
  `scripts/immunology/cell_quotes.py` does. Up to 7 cells.
- **G2.17j T1 B cell and tonsil centroblast** (decision; from G2.17d). T1 B cell's papers call the cells "recent bone
  marrow emigrants", which Haiku and Opus read as origin, not migration as a function: no sound quote in 24 papers.
  Tonsil centroblast's 3 Haiku-sound quotes are about centroblasts or dark-zone B cells in general; Opus rejected all
  as a broader population. Both fall to the parent stand-in question (G2.17e): centroblast's somatic hypermutation
  would cover tonsil centroblast at once.
- **G2.7 note from G2.17d:** CD8 CD25 Treg rests on one human paper about FOXP3-edited CD8 T cells (CD8 EngTreg,
  PMID 43105717): are engineered cells the CL cell? Mature cDC's human quote says "mature CD208+ DCs" (PMID 41410751),
  not conventional DCs by name. Splenic marginal zone macrophage's PMID 3888828 is mouse by its antibody (ER-TR9), not
  by its abstract's words (`cell_function_species.tsv`).
- **G2.17e The other 160 cells have no function in their definition** (step out first; from G2.17b). Rule 4 is spent
  for them (G2.17, G2.17b). Most are marker-defined subsets (CD38-positive naive B cell, DN2b thymocyte). Before any
  search, ask Dan whether a marker-defined subset may take its parent's function (the is_a question under Blocked): it
  would cover most of the 160 at once.
- **G2.17f Is "X cell differentiation" a function of X?** (tiny decision; from G2.17c). It would add immature B
  cell and mature conventional dendritic cell (share 83 to 85, human papers). go-plus says differentiation results in
  the features of X, so X is the product; G2.17c leaves these out. Only worth it with a precursor-to-cell link instead.
- **G2.7 note from G2.12:** CL definition papers are now attached to every statement of their cell
  (`BioLean.Lib.Immune.Cells`, ECO:0000304). Add them to G2.7's sample: does the paper support the
  definition, and the attached statement (an inferred is_a or a marker may not be in the paper)?
- **G2.11 One Lean constant per cell** (code, small). `BioLean.Immune.CL` (G2.2) and
  `BioLean.Immune.GO` (G2.3) each define their own constants for the same CL cells (CL_0000084 and
  others). Make the GO import reuse the CL entities so one cell is one constant. G2.14 added the GO terms of
  the cells' GO functions to `CellEntities.lean` (460 more), so GO terms are now duplicated across the two too.

- **C2 One database record must not establish a claim** (code). Lower the curated weight or need
  two papers; list every pinned result that moves.
- **G1.12b Deeper retrieval, if worth $0.30** (code, small; from G1.12). Of the 181 claims the selector added, 17
  came from candidates ranked 16 to 20; rerun `select_claims.py` with 40 candidates and see if any row moves. Not
  likely to add "yes" rows: for 175 rows the selector chose nothing from 20 (`docs/g1-judge.md`).
- **G1.13b to h Required facts for the other heading rows** (bulk; not ready: waits on Dan's call on the v1 merge route, under Blocked; **now the main block on G1**: with every plain row of 3.2 to 3.8 whole (G1.9g) and 40 of 41 of 3.1 (G1.4b), 95 of the 104 rows not whole are these headings, 8 are 3.1's pinned rows and 1 is 3.1's history row 3.1.4.2-6). One task per
  section, 109 rows: b 3.2 cells (20 heading rows), c 3.3 exchange (21), d 3.4 genetic information
  (10), e 3.5 energy transfers (5), f 3.6 response (28), g 3.7 genetics and populations (12), h 3.8
  gene expression (13). Write the whole section, run both Haiku controls and the copy test, rerun
  the judge. About 12 of these rows are skills filed as knowledge (see "G1 denominator").
- **G1.3 Blockers ranked** (bulk; after G1.2). Tag each uncovered AQA row with one of the 12
  fixed blockers.
- **G1.17 A source for each written claim** (bulk; ready: Kimball claims are in `data/textbook/kimball/claims/`, PR 37). The 399 statements of
  `BioLean/Lib/ALevel/AQA31.lean` carry no evidence. Match each to a Kimball sentence (or a ChEBI or GO axiom) and
  emit it as evidence; report how many find one.
- **C12 A reason link between two claims** (deep; prototype beside the core; from G1.4). "C1 because C2" over
  existing claims: `mediatedBy` covers only effects. It held back 4 of the 16 unfinished rows of section 3.1 and
  "how structure suits function" rows recur in 3.2, 3.3 and 3.6. Also weigh a reaction former (a process named by
  its inputs and outputs) and a condition on a quantity: together about 35 of G1.4's 181 local terms.
  `docs/g1-judge.md`, "What the core could not say".
- **G2.4 Evidence by species** (code; G2.1 merged). Human against other species in the immune
  annotations and Reactome reactions.

- **G3.4 Signs for Parkinson's 68 links** (bulk, deep; G3.3 merged, ready). Two models; report agreement.
  Evidence search: Haiku as searcher and checker, then `check --checker-model opus` on the quotes marked sound;
  count only Opus-confirmed quotes (G3.6). `--link-workers 5` runs links in parallel.
  G3.11 (PR 34) settled no link from DisMech's own quotes, so the full search stays.
- **C3 Null results** (deep). 30 sourced cases and a prototype beside the core: "raises", "lowers"
  and "no effect" as three rivals.
- **C5 One coverage report** (code; after G1.2, G2.1, G3.2). `scripts/coverage/report.py` fills
  the "now" column above.

Days 6 to 10:
- **G2.8b Polymer units from the content service** (code, small; G2.8 merged). BioPAX writes Reactome polymers
  (K63 polyubiquitin, "BCL10 oligomer") as bare entities; 136 reactions lose the repeated unit (33 have no other
  loss). Fetch each polymer's `repeatedUnit` from the content service and state `has_part` the unit.
- **G2.8c Ids for the 387 reactions with an entity without id** (code, small; G2.8 merged). Many are drugs with Guide
  to Pharmacology ids and RNAs with RNAcentral or EMBL ids that the probe's grounded list leaves out; decide which
  outside ids count, then recount the in-full share (26.3 percent now).
- **G2.7 Does the cited paper say it?** (bulk, deep; after G2.3, G2.6). 100 rows per source, two
  checkers; a source below 80 percent does not count as evidence.

- **G3.7 Parkinson's: the other 59 links** (bulk; after G3.4, G3.6). Three batches: a, b, c. Start each link's
  reading from the papers DisMech cites (`data/evidence/parkinsons/dismech/quotes.tsv`: 57 of 61 snippets are in
  their paper, but only 3 say the link): extract a stricter quote from those papers before searching Europe PMC.
  One link (reactive astrogliosis raises oxidative stress) already has 1 sound paper.
  A matching PMID-cited SIGNOR edge needs only the quote check. G3.14 found zero, so search all 59 pending links
  (the earlier estimate was 56; see `docs/g3-joins.md`).
  Models (G3.6): `run --searcher-model haiku --checker-model haiku --link-workers 5`, then Opus re-checks the
  quotes marked sound (`check --checker-model opus`); about $2 search and $4 re-check for the batch.
  No longer waits on the `claude` CLI login: add `--pending FILE` to both commands (pending route, top of Ready).
- **G3.8b Parkinson's: the last genes and treatments** (bulk; G3.8 merged, ready). Genes 11 of 15, treatments 18 of
  29. One paper short: LRRK2, FBXO7, VPS13C, MAPT, ropinirole, biperiden. No sound quote: istradefylline,
  trihexyphenidyl, benztropine. Not searched: atropine, ethopropazine, methixene, orphenadrine, procyclidine.
  Next step: add the 5 unsearched drugs to `data/evidence/parkinsons_join_links.json` (resting tremor, as
  trihexyphenidyl), rerun with `--max-papers 48` for the 9 short links (cached papers cost nothing), at most 5
  searches side by side (Europe PMC answered 503 at 14). Commands: `docs/g3-joins.md`, "How to rerun", plus
  `--pending FILE` (no longer waits on the `claude` CLI login: pending route, top of Ready). The default searcher is
  Sonnet: answer its batches with Sonnet subagents, or pass `--searcher-model haiku` (G3.6 setup).
- **G3.13e Parkinson's: what is left of the symptom search** (bulk, small; from G3.13d). G3.13d read 11 links (hyposmia,
  anosmia, constipation, falls, axial, limb and leg dystonia, hypometric saccades, urinary incontinence, nocturia,
  neurogenic bladder) with an Opus extractor and joined none. Left: (1) a link *raphe neuron loss lowers serotonergic
  transmission* (as nigral loss to striatal dopamine), which would join DisMech step 11; (2) depression by the same
  serotonergic route (DisMech's raphe table); (3) stooped posture, glabellar reflex. Do not search the narrow signs
  again until Dan rules on the is_a question (Blocked): papers name the syndrome or the mechanism, not HPO's term.
  Hyposmia, hypometric saccades and neurogenic bladder are one paper short (`docs/g3-joins.md`, "G3.13d").
- **G3.12h aHUS: the last 9 symptoms and DGKE** (bulk, small; from G3.12e, PR 99). Short at 48 papers: proteinuria,
  haematuria, low C3, reduced complement, low factor B, raised LDH, raised urea, anuria, abnormality of metabolism.
  Papers list them as features of aHUS; the checker wants the cause in the quote's words. Try seed papers that measure
  the effect (C3 consumption in CFB/C3 gain-of-function studies, PMID 21902819 is close), or narrower meanings
  (proteinuria from glomerular endothelial injury in TMA in general). 7 more reach 90 percent (19 of 21). DGKE needs a
  quote in endothelium, platelets or podocytes (seed: PMID 23542698). Anuria's meaning also accepts oliguria: make it
  anuria only before its rerun (PR 99 review). The platelet-to-renal link stays unsound (48 papers; quotes name
  thrombi, not platelets): drop it from the chain or ask whether DisMech's "platelet aggregation" step should be the
  TMA itself. `docs/g3-joins.md`, "G3.12e".
- **G3.12h Genes and treatments for sickle cell and hemophilia A** (bulk, small; from G3.12f). Both lowest shares are 0
  only because genes (HBB, F8) and treatments (7, 19) have no join link; their steps are 7 of 7 and 3 of 6. Use G3.12e's
  recipe (`<slug>_join_links.json`, gene to its first step: HBB raises haemoglobin polymerisation, F8 lowers factor VIII
  deficiency; drugs and candidate steps from `chembl_target_steps.tsv`: FVIII concentrates, eptacog alfa; voxelotor,
  crizanlizumab, lovotibeglogene autotemcel). Sickle cell then reaches 36 percent lowest.
- **G3.12i Hemophilia A's bleeding links** (bulk, small; from G3.12f). The 12 links from "unstable fibrin clot" to a
  bleed hold no sound quote: papers say "hemophilia causes bleeding", not the clot, and Codex's review of PR 101 turned
  down the 3 disease-level quotes the loose meanings had let in (hemarthrosis, oral bleeding, postpartum). First
  tighten those meanings (they still say a hallmark statement counts; a rerun of `hemarthrosis` asks for one more
  round). Then search for clot-level quotes (clot stability, fibrinolysis in joints), or ask Dan whether a link from
  factor VIII deficiency straight to each bleed is the better shape. The sickle cell jaundice meaning lets raised
  bilirubin count: tighten it too. Also "intrinsic tenase dysfunction lowers thrombin
  generation" (seed PMID 19563500 gave nothing sound): it alone keeps step 5 off and breaks the chain from factor VIII.
  Up to 10 of 24 symptoms. `docs/g3-joins.md`, "G3.12f".
- **G3.12j More small disease models** (bulk; from G3.12f). `scripts/diseases/skeleton_links.py SLUG` now writes any
  skeleton's links file (meanings need a hand pass). Phenylketonuria and cerebrotendinous xanthomatosis need skeletons
  first (`SMALL_ADDED`); cholera, malaria and cystic fibrosis have skeletons, not registered. Sickle cell's 6 links
  with no quote (chest pain, priapism, avascular necrosis, chronic haemolytic anaemia, reticulocytosis, dehydration to
  haemolysis) are a small follow-up.
- **G3.12g Steps that share an entity, and loss or gain steps** (code, small; from the G3.12d review). A skeleton
  step is its one GO term, so aHUS's renal and extrarenal thrombosis steps are the same Lean entity (GO:0007596,
  blood coagulation; also 2 in multiple sclerosis and 2 in Netherton syndrome, `shared_ids`). Claims then cannot tell
  them apart, and Lean could derive across them; `skeleton_chains.py` chains by statement name, so no current
  derivation does. Give a shared-id step a local id (or its own context) in `dismech_skeleton.py`. Weigh too whether
  a step whose term carries INCREASED or DECREASED (C3 gain of function, DGKE loss) needs its own entity, not the
  normal process (`docs/disease-skeletons.md`, "What the numbers mean").
- **G3.12c Joins G3.12 cannot make** (code, small; from G3.12). (1) Pathogen targets: 14 of 16 TB drugs, and the
  HIV, malaria and influenza drugs, act on non-human proteins, and no step is a pathogen process. Map the target's
  organism process (UniProt GO of the bacterial protein) to a pathogen step. (2) MAO-B inhibitors: MAOB works in dopamine
  catabolism, which is not below step 2. Add a "dopamine metabolic process" link to the step, or a rule for
  enzymes that remove the step's molecule. (3) Multiple sclerosis joins 4 of 31: check its step processes against
  S1P receptor, integrin and CD52 annotations.
- **G3.8c Genes and treatments for the other large diseases** (bulk; RA done first, PR 89). Next: type 2
  diabetes (48 drugs, 23 with a G3.12 step), asthma (43, 21), colorectal cancer (17, 9), Alzheimer's (12, 7). The G3.8
  design and scripts take any disease: `chembl_mechanisms.py <slug>`, a `<slug>_join_links.json`, `render_joins.py`;
  drug entities need only their `CHEMBL.COMPOUND` id (G3.8c). Pick the step from the ChEMBL target, using G3.12's
  narrowest step (`chembl_target_steps.tsv`) as a start: for RA it was "cytokine production" by `regulates` for 33 of
  34 drugs, and the target said more (`docs/g3-joins.md`, "G3.8c"). Haiku for every role, extraction in batches of 2
  calls; most of the wall clock is Europe PMC (fetching 62 links took about 20 minutes).
- **G3.8f Rheumatoid arthritis: the other GO-placed genes** (bulk, small; from G3.8d). `gene_steps.tsv` puts 29 of RA's
  72 genes on a step; 22 are in the model now. Left with a curated GO route: AIRE, CCR6, FCGR2A, IL13, MACIR, PTPN2,
  TRAF3IP2 (no experimental PMID, so no seed: search only), RUNX1 (IL-2 production, weak fit). Short at 48 papers:
  IL12B, IL23R (1 paper each: try step 1, Th17 response, where GO also places them), IL6R, PADI2, ETS1; REL none.
  The other 43 genes reach no step: wait on Dan's call on association joins (Blocked). Same recipe and commands:
  `docs/g3-joins.md`, "G3.8d". Up to 14 genes.
- **G3.8g Gene to step for the other large diseases** (bulk; from G3.8d). `gene_steps.py` already ran for all 22
  diseases with genes and steps: asthma 32 of 124 genes reach a step (19 with a seed paper), coronary artery disease 37
  of 154 (27), type 1 diabetes 5 of 31, multiple sclerosis 9 of 15, COPD 5 of 29 (`gene_steps_summary.tsv`). Write
  their gene links from it as G3.8d did for RA, seeds from the `pmids` column.
- **G3.8h RA treatments still short after trial seeds** (small; from G3.8d). One paper short: oxaprozin, ibuprofen,
  piroxicam, tolmetin, ketoprofen, diflunisal. Trial abstracts say "pain", the link's meaning asks for joint pain, and
  Opus turned down 4 such quotes. Either loosen the NSAID meaning to "pain in patients with RA" (a measure question for
  Dan, or decide under G3.8e) or seed with more trials (`trial_seeds.py --n 12`). Glucocorticoids by parent name and
  penicillamine found nothing even with seeds: G3.8e's class link is the better route.
- **G3.8e One link per drug class, not per drug** (deep, small; step out, coordinator 2026-12-12 23:0x UTC). G3.8d
  searches 9 NSAIDs and 5 glucocorticoids one by one, and most find no sound quote (after its trial seeds: 6 NSAIDs one paper short, 11 treatments with none). ChEBI gives each drug its class
  by role (CHEBI:35475 NSAID; glucocorticoid CHEBI:24261) and ChEMBL gives the class one mechanism (COX inhibition;
  glucocorticoid receptor agonist). Weigh: one quoted class link (class treats RA) plus the ChEBI is_a per drug.
  Does a class quote count toward each drug's checklist row? That is a measure question: if yes, file it under
  Blocked on Dan with the count it moves (up to 14 of 55 RA treatments; more for T2D and asthma).
- **G1.5 Hard-topic probe** (deep; after G1.2). 40 rows from genetics, populations, ecosystems.
- **G1.6 OCR A as the untuned check** (bulk; after G1.4).
- **C6 More ontologies on existing kinds; local-term table and lint** (code; G3.3 merged, ready). Start
  from the 184 local step ids in `data/diseases/skeletons.tsv`.

Days 10 to 14:
- **G1.7 Mark-scheme check** (bulk; after G1.4). 200 marking points, not committed.
- **G1.8 Equations and "about" numbers** (deep; after G1.3). List them; prototype beside the core.
  G1.1 found 66 `maths` rows (34 AQA): magnification, RQ, Q10, NPP = GPP - R, Hardy–Weinberg, Simpson's index.
- **G1.16 G1 script follows the 2026-12-12 headline** (code, small). Headline = AQA knowledge rows
  plus biology-formula maths rows; practical skills and the about 12 skill-like knowledge rows
  reported beside. Update the G1 coverage script from G1.2 and the Goals table's G1 cells.
- **G1.10c Kimball grounding and round-2 fields** (code, then bulk; G1.10b merged). Ground the 8,621 claims'
  entities (GILDA, OLS) and add the round-2 fields as for OpenStax (`scripts/textbook/`). Start with
  units 5, 8, 11, 16, 17 (the untouched AQA topics). Also add pages 7.6, 15.11 and 20.5 (needs a
  page-level option in `extract_kimball.py`, which now fetches whole units).
- **G1.11c Plant and environment kinds for the Kimball claims** (code, then core; from G1.11b). 1,509 of 1,944
  Kimball claims name something no term in our ten ontologies fits. Count by missing ontology (PO plant anatomy,
  ENVO habitats and soils, SO genes and loci) from `data/textbook/kimball/lean/unit-NN.json` (`blocker`
  `ungrounded_entity`) and the candidates file; if PO and ENVO dominate, add the kinds (core change, prove once,
  rule 6) and rerun `kimball_lean.py structure` on those claims only. The units 16 to 19 rows of AQA 3.5 to 3.7 need them.
- **G1.11d Kimball `missing_construct` claims through the same path** (code; after G1.11c). 6,677 claims; round 3 also
  states relations (has part, located in), counts and context, so many fit the core. Same three steps; about $25 with Sonnet.
- **G1.11 Compile the A-level rows OpenStax already states** (code; after G1.2). Rows with
  `all_textbook_status=covered` but Lean `status` not `covered` in `data/alevel/mapping.tsv`.
- **G1.9h Check paraphrases where the judges split** (small; from G1.9b). Haiku marked 3.3.3-2 in part because our
  paraphrase was wrong (it put "membrane-bound" on all three peptidases; AQA says dipeptidases only), not the claims.
  For each judgeable row where Haiku says part and Opus says whole (or the reverse), compare our paraphrase with
  `data/alevel/source/spec_verbatim.tsv` (ignored; copy it from a worktree that has it, or regenerate per
  `data/alevel/README.md`) and fix any paraphrase that misstates the row, in `spec.tsv` and `mapping.tsv`. Rejudge
  only those rows. Do not edit a correct paraphrase to please a judge.
- **C13c Check subagent answers beyond the schema** (code, tiny; from G1.9d). `model_calls fill` accepted a Haiku
  selector answer choosing claims 24 and 25 of 21; the selector then failed on that row at every run until the cache file
  was deleted. Let `select_claims.py` treat an out-of-range cached answer as pending (drop the cache file), or give `fill`
  a per-script check. Opus also answered 6 fact-listing calls with verdicts; `fill` refused those, correctly.
- **C14 A difference of quantities** (deep, small; from G1.9d). NPP = GPP - R and N = I - (F + R) (AQA 3.5.3-5, -7)
  are stated only as `determined by` plus signed effects; both judges accepted them, as for the index of diversity in
  3.4. A claim form "q is a - b" (or a sum) would state such equations exactly; check how many A-level rows need it
  before building it.
- **G1.12e `readback.py` cannot parse `(X.refine r Y).inCtx {...}`** (code, tiny; from G1.9d). The selector crashes on
  it; G1.9d moved the context onto the filler instead. Parse it, or make `emit_written.py` reject it with a clear error.
- **G2.10 Open immunology chapters as a check** (bulk; after G2.3, G2.8).
- **G3.9 Ten inborn errors of immunity end to end** (bulk; after G3.6; G2.9 merged). Cost per disease.
- **G3.10h Rheumatoid arthritis: the 4 symptoms still one paper short** (bulk, small; from G3.10f, PR 100). Joint
  swelling, raised ESR, limitation of joint mobility, subcutaneous nodule: each has 1 sound paper after 48 papers of
  any kind (G3.10d) and 50 reviews (G3.10f). Reviews gave little (28 quotes from about 380). Try a second step where
  the quotes point: ESR from JAK/STAT found nothing, so ESR's papers name IL-6 as a cytokine; limited mobility may fit
  synovial hyperplasia (pain and effusion) as well as destruction; nodules may fit the autoimmune response (immune
  complexes, T cells). Or read primary papers past 48. `docs/g3-joins.md`, "G3.10f". Up to 4 symptoms.
- **G3.10e Rheumatoid arthritis: the 11 symptoms that need no step link** (deep, small; from G3.10b). 8 Felty
  infections (recurrent infections, pneumonia, sinusitis, ...) follow from the low neutrophil count (joined since G3.10d): write
  symptom-to-symptom links *neutropenia raises infection* chained on the B cell link, as G3.13 chains motor signs.
  3 are a step or the disease itself (autoimmunity is step 1, abnormal TNF secretion is step 2, the term "Rheumatoid
  arthritis"): decide whether a mapping row may count them (`g3.py` counts a symptom only at the end of a derivation).
  Ceiling is 35 of 45 until the 8 psoriasis rows go (Blocked on Dan).
- **G3.10g RA's last two step links and PADI2** (bulk, small; from G3.10c). Epigenetic T cell dysregulation raises
  the autoimmune response (step 14 to 1) found 4 quotes, none sound; cytokines raise central sensitization (2 to 16)
  has no paper left (all 3 quotes rejected for naming glial, not joint, cytokines; aim queries at joint-derived TNF or
  IL-6 acting on the spinal cord). Read both to 48 papers (Opus
  extractor, batches of 2). PADI2 (G3.8c, one paper short) is the only gene whose chain runs through step links
  (mucosa, hypercitrullination, NETs or B cells): one more PADI2 paper gives the first gene chained through a step
  link (G3.10f made EOMES the first, through cellular heterogeneity and destruction). Steps 9, 14 and 16 still need a
  symptom link (NF-kB has none); steps 7, 8 and 15 joined in G3.10f. Rerun `render_step_chains.py` after any join.
- **C14 One chain renderer for skeleton diseases** (code, small; from G3.10c and G3.12d, merged the same hour).
  `skeleton_chains.py` (G3.12d) writes one chain per symptom link from one links file, along the longest stated run;
  `render_step_chains.py` (G3.10c) joins step, symptom and gene links files and writes every path and every suffix,
  so a short qualifying chain still counts when an upstream link is below the bar. G3.12d's note (a second root needs
  another derivation) is what the second does. Keep one; rerender aHUS and RA and check `g3.py` moves nothing down.
- **C7 Evidence across species and conditions** (deep; after G2.4). Prototype one rule.
- **S3 Re-rank and re-plan** (deep; after the probes). Update plan section 3, this board, and the
  time to 90 percent for each goal.

Pilots from S2 (the source survey). Each is the small first run of an importer below: I3 of
G2.2 and G2.3, I4 of G2.6 and G2.8, I5 of G2.5, I2 of G3.1's symptom checklists. Do the pilot
first; the larger task then scales it up.
- **I1. SIGNOR.** Compile and check 25 direct human immune-signalling effects with PMIDs.
  [Source survey](docs/research/sources-2026-12.md)
- **I2. HPO and Mondo.** Import PMID-backed phenotypes for 10 exact-matched diseases. Preserve
  frequency, onset and exclusions. [Source survey](docs/research/sources-2026-12.md)
  Step-out note (coordinator, 2026-12-12): run I2 on the 10 large diseases first (RA, Parkinson's,
  then G3.8c's list). G3.10d and G3.13e search papers symptom by symptom; HPO's phenotype.hpoa
  rows with a PMID would seed those searches and leave only the gaps for the model.
- **I3. Human GO annotations and CL.** Compile 25 experimental immune-process annotations with
  references and cell context where supplied. [Source survey](docs/research/sources-2026-12.md)
- **I4. Reactome.** Compile cited inputs and outputs of one human respiration pathway and map them
  to A-level outcomes. [Source survey](docs/research/sources-2026-12.md)

Any time:
- **G2.15 Signals between cells, if wanted** (code, small). G2.1 found no source that says which
  cell signals to which, only molecule pairs. Option: about 300 CellPhoneDB v5 cytokine and chemokine
  pairs with PMIDs, checked against `data/immunology/genes.tsv`. First confirm CellPhoneDB's data
  licence (its data repository states none). Not part of the G2 measure.
- **Q1. Quality debt** in `QUALITY.md`: small, independent fixes. Good filler for a spare agent.
- **P12.next. Program 12** (Parkinson's): next experiments are in
  `docs/programs/12-disease-pathophysiology.md` section 7.

## Blocked on Dan

- **May a gene join a disease by its association alone (from G3.8d)?** RA's gene checklist is Open Targets genetic
  association, and G3's design joins a gene only to a step it acts on (`docs/g3-joins.md`, "The design"). GO places 29
  of 72 RA genes on a step; the other 43 have no route, so genes stall near 40 percent. GWAS Catalog gives 56 of 72 RA
  genes 2 or more association papers. Options: (a) keep the step rule, honest and slow (my pick: the association is
  the checklist's own evidence, so counting it measures nothing); (b) let a statement *gene is associated with the
  disease* with 2 GWAS papers count, genes about 78 percent at once (and similar for asthma and CAD); (c) count it
  beside the share, not in it.

- **May heading rows without pinned facts take G1.12j's recipe (from G1.12k)?** G1.12j and k turned 13 heading rows of
  3.2 to 3.8 whole by writing the claims Opus's reason named; rows without pinned facts are judged as plain rows. Most
  of the other 87 heading rows of 3.2 to 3.8 could go the same way, a section at a time, without waiting for G1.13's
  required facts (also under Blocked). Catch: the judge then reads "a topic" against claims, looser than a fact list,
  so G1 would rise faster than the fact-based route allows. Options: go ahead (task G1.12m, bulk), or keep headings for
  pinned facts and stop the recipe after G1.12l.

- **8 of the 21 small diseases with a drug can never reach G3's bar (from G3.12b).** A disease counts only when all
  four checklists are imported. Cholera, HIV, influenza, measles and poliomyelitis have no gene import (no Mendelian
  gene, and Open Targets has none at 0.7 or no record); atherosclerosis, pulmonary emphysema and pulmonary fibrosis
  have no DisMech file (atherosclerosis has no symptoms either). Options: count an infection on three checklists, or
  host susceptibility genes below the 0.7 cut; take idiopathic pulmonary fibrosis's DisMech file for pulmonary
  fibrosis though MONDO files it elsewhere; or swap these 8 for small diseases with full imports. Until then, G3.12d
  works on the 13 complete ones.
- **Should Parkinson's symptom checklist keep the atypical subtypes' own signs (from G3.13c)?** All 124 terms come
  from HPO's annotations of 23 subtypes. 66 come only from atypical monogenic syndromes (Kufor-Rakeb, PLA2G6, FBXO7,
  CLN12, DNAJC6, SYNJ1, VPS13C, PARK25), and 41 of those are not Parkinson's features (spastic paraplegia, gaze
  palsy, intellectual disability, raised creatine kinase, talipes...): no step of the model reaches them, so the ceiling
  is 83 of 124 (67 percent) and 90 percent is out of reach. 18 more sit under a joined parent (the is_a question
  below; 19 to at most 37). No source joins many at once (DisMech, HPO's papers and Monarch checked). Options: keep it
  (Parkinson's G3 stays below 90 percent), drop terms annotated only to atypical syndromes (58 left), or model those
  syndromes' own steps. `docs/g3-joins.md`, "Step out". The measure is unchanged until you decide.
- **May a narrow sign inherit its parent syndrome's link (from G3.13b)?** 13 Parkinson's symptoms stay one paper
  short or below after 48 papers a link (micrographia, hypomimic face, shuffling gait, pill-rolling tremor and 9
  more): papers explain parkinsonism, rarely its signs. If a joined link ("circuit dysfunction raises parkinsonism")
  could stand for the signs below it in HPO's is_a tree, several would join at once (count them against HPO first).
  Rule now: the quote must name the symptom itself (PR 47 review). Keep it, or allow is_a inheritance?
  G3.13d adds the reverse case: quotes that name the parent (olfactory dysfunction, overactive bladder, detrusor
  overactivity) for a narrow checklist term (hyposmia, anosmia, neurogenic bladder, nocturia, urinary incontinence).
  Haiku found such quotes for hyposmia in 3 papers and Opus turned them down by the rule; allowing them would likely
  join hyposmia and anosmia.
- **Override IUIS's OMIM id for TRAF3 haploinsufficiency (from G2.9g, PR 49)?** IUIS gives OMIM 614849, which HPO
  annotates with herpes simplex encephalitis; 621096 carries the autoimmunity. Overriding it (a small hand-correction
  file) would also let TRAF3's encephalitis row take 614849 (+1 share). Recommendation: yes, with the correction cited.
- **The `claude` CLI login has expired (from G3.13, 2026-12-12); no longer blocking.** `claude -p` answers "this login
  reached its time limit and cannot be renewed". No task waits on it: the G1 judge, the selector, `def_functions.py`
  (C13) and `link_evidence.py` (C13b, PR 62) all take `--pending`, and subagents answer the calls. Renewing it
  (`claude auth login`, or `claude setup-token` and `CLAUDE_CODE_OAUTH_TOKEN`) would only make unattended runs simpler.
- **Do mouse papers count for the cells share (from G2.17)?** MGI's GO annotations give 8 more cells a function, each
  stated for the cell in mouse with mouse evidence (share 69 to 77); G2.17b adds 3 more on mouse evidence (83 with
  mouse, 72 without). The plan (2.3) proposed counting a human statement
  only with a human paper or a mouse paper plus a transfer step, pending G2.4; many CL definition papers already
  counted are mouse papers. Recommendation: yes for the cells layer, which is CL's species-neutral cell types, and print
  the no-mouse number beside (pinned: `with_all_paper_no_mouse`).

- **May a parent's or child's definition paper stand in for a cell's own (from G2.16)?** 18 immune cells with
  lineage, markers and a function have no paper on lineage or markers (neutrophil, granulocyte, dendritic cell,
  alpha-beta T cell, ...). Their own CL definitions cite only textbooks, GO curators or web pages. The paper of an is_a parent's definition
  would cover 5 of them, a child's 10, either 14 (share 69 to up to 83 of 576). Recommendation: no. A child's paper
  defines the child, and a parent's paper does not mention the cell, so neither says the statement. Try checked
  quotes first (G2.16b). G2.16b (PR 84) closed 6 of the 33 such cells with checked quotes, G2.16d 5 more with reviews, G2.16e 1 (granulocyte); 21 remain (G2.16f).

- **Do functions inherited down is_a count for the cells share (from G2.14)?** In CL's reading ("every cell of the
  type is capable of"), `capable_of` passes down is_a, and all 173 cells that have a definition paper and a marker
  but no function have an ancestor with one: the share would go from 64 to up to 237 of 576. Recommendation: no
  for the headline, report it beside. The cell's own paper does not back the inherited statement, and the
  function would come from the lineage already counted.

- **A protein form in the core (from G2.6)?** A function beside `Entity.refine` that builds a protein from a
  UniProt accession, an optional residue range and a list of modified residues (PSI-MOD id, optional position),
  with one canonical curie. No new relation, claim or rule. Recommendation: yes. It lifts Reactome reactions
  stated in full from 27 to 72 of 100 (phospho-sites and cleavage fragments are how immune signalling is
  written), and SIGNOR and UniProt features need the same thing. G2.8 does not wait: it imports with the
  loss recorded. `docs/g2-reactome-probe.md`, "Core changes".
- **What a disease's gene checklist means (G3.1b, PR 23).** Now Mendelian validity (GenCC/ClinGen) for
  Parkinson's, Alzheimer's, type 2 diabetes (1 gene) and colorectal cancer, but Open Targets genetic
  association at 0.7 or more for the other five (15 to 154 genes). Tuberculosis has none at 0.7 (5 at
  0.5). Options: keep it as is; use Open Targets for all 10 (one meaning); or change the cut (counts
  at 0.5, 0.7 and 0.8 are in `CHANGELOG.md`). Recommendation: Open Targets for all 10 at 0.7,
  keeping the Mendelian genes as a marked subset, so every disease's list means the same thing.

- **Rheumatoid arthritis checklist rows from other diseases (from G3.10, PR 75).** 9 of the 45 RA symptom terms come
  only from psoriasis-related juvenile idiopathic arthritis, which MONDO places under RA (nail pits, psoriasiform
  dermatitis, dactylitis, enthesitis, ...). 5 RA drugs rest on a DailyMed label alone and are not RA drugs:
  esomeprazole, famotidine (stomach protection in combined NSAID products), isopropyl alcohol, trientine, prasterone.
  Recommendation: keep them for now (one rule for all diseases), and decide with the ioflupane question below
  whether `build_disease_data.py` drops such rows everywhere.
- **Ioflupane on Parkinson's treatment checklist (from G3.8).** ChEMBL lists it as approved for Parkinson's, but
  it is a diagnostic imaging agent (ChEMBL mechanism: "Diagnostic agent"), so it can never be joined to a step
  and caps the treatments share at 28 of 29 (96.6 percent). Recommendation: drop drugs whose only ChEMBL
  mechanism is "Diagnostic agent" from every treatments checklist, in `build_disease_data.py`.
- **Do drugs joined only to a symptom count (from G3.8)?** Pimavanserin (hallucinations) and rivastigmine
  (dementia) relieve a symptom without acting on a modelled step; `g3.py` counts them (2 of the 18).
  Recommendation: yes, count them, reported apart, since the checklist is approved treatments, not
  disease-modifying ones.
- **A person checks the agents' marks:** 50 marks, about an hour, once per line before a bulk run.
  Dan or a specialist. No person has checked a mark yet.
- **Copied exam text on GitHub:** Dan is emailing GitHub Support (2026-12-12) to purge commits
  4951c06 and e97a9d0 (PR 12 history). Nothing for agents to do; do not rewrite history.
- **Required facts for 109 heading rows (G1.13b to h): accept the merge route at about 88 percent?**
  Atomic facts (G1.13a2) did not reach the 90 percent bar. Recommendation: yes. Use the G1.13a route
  with v1 prompts (Sonnet and Opus write, Opus merges, Haiku scores; `write_facts.py` defaults), plus the
  person check of 20 rows. In substance it misses 2 to 4 of 73 facts; the gap to 90 is grain and judge
  strictness, inside run-to-run noise. Cost about $10 for the 109 rows plus $0.20 of controls. Hand-writing
  (Fable plus review, as for 3.1) only matches one author's grain. If yes, G1.13b to h go to Ready.
- **The OpenStax-derived claims already in the repository (G1.15):** `data/textbook/` and
  `TextbookClaimsR2/R3` were made in October 2026 from a CC BY-NC-SA copy, with OpenStax's notice against
  language-model use in force since early 2024. 90 percent of the source sentences are word for word
  in the 14 November 2023 copy (CC BY 4.0, before the notice). Pick: ask OpenStax after the fact,
  re-base on the 2023 copy, or redo from Kimball. Same call decides whether OpenStax text remixed by
  others under CC BY before the notice (Open Oregon *Principles of Biology*, 2017) may fill Kimball's
  ecology gaps. Recommendation: go ahead with Kimball now, re-base the old claims on the 2023 copy.
  `docs/g1-cc-by-textbooks.md`, last section.
- Pull request 2 (IPF side quest, draft): keep as a record, merge, or close?
- Open decision in `STATUS.md`: base rate per claim (no goal needs it; left open).

- **IUIS's own HPO terms as symptoms (from G2.9d, PR 48)?** 95 of the 135 inborn-error rows with no symptom have a
  specific immune HPO term in the IUIS table, citable to the IUIS paper (PMID 41608114). Counting them would nearly
  lift symptoms off the cap (share now 381 of 559). But the terms are mostly per table, not per disease. Coordinator
  recommendation: no for the headline, since a per-table term does not say this disease has it.

## Decided (Dan, 2026-12-12)

- Textbooks: use a CC BY textbook with no clause against feeding it to language models, if one
  exists (task G1.15). Do not feed OpenStax books with that clause to models. G1.15 chose Kimball's
  *Biology*; G1.10 uses it.
- G1 headline counts AQA knowledge rows plus the maths rows that are biology formulas (Q10,
  Hardy-Weinberg, Simpson's index, magnification; task G1.8). Practical and data-handling skills are
  reported beside it, not in the headline. The about 12 knowledge rows that are really skills
  ("tell apart a correlation from a cause") move to the skills count. Reason: a practical skill is
  not a claim, so counting skills would cap G1 near 69 percent with nothing that could move it.
  (Dan asked the coordinator to pick.)

## Decided (Dan, 2026-12-11; recommendations from S1 accepted)

- G1 list: AQA 7402 is the 90 percent list; OCR A is a check we do not tune to.
- G1 meaning: "formalise" means state in Lean; derivations are counted beside.
- G1 text: do not commit the exam boards' text; ids and our own paraphrase only.
- G2 measure: five lists, headline the lowest; single epitopes and HLA alleles left out.
- G3 ten large diseases: Parkinson's, Alzheimer's, type 2 diabetes, type 1 diabetes, rheumatoid
  arthritis, multiple sclerosis, asthma, coronary artery disease, tuberculosis, colorectal cancer.
  Small ones: about 50 inborn errors of immunity, the A-level diseases, and single-gene diseases
  with a DisMech file.
- G3 bar: 2 sound quotes from different papers per link (large diseases), 1 (small).
- Null results against a claim: the three-rival rule, after task C3.
- Evidence kinds: keep the 13 kinds, store the ECO code, weights from a table (task C4).

## Done (last 7 days)

- 2026-12-13 pull request 101 (G3.12f, Opus 5.5): **hemophilia A and sickle cell signed and searched.** Hemophilia A:
  symptoms 0 to 2 of 24, genes 0 of 1, treatments 0 of 19, steps 0 to 3 of 6. Sickle cell: symptoms 0 to 10 of 28,
  genes 0 of 1, treatments 0 of 7, steps 0 to 7 of 7. Both lowest shares stay 0 (genes, treatments). New
  `skeleton_links.py` writes any skeleton's links file (DECREASED on a step's own term flips the sign; reproduces
  aHUS's). Opus kept 11 of 12 and 98 of 108 Haiku-sound quotes; Codex's review turned down 5 more (loose meanings:
  disease-level hallmark statements, bilirubin for jaundice). `docs/g3-joins.md`, "G3.12f".
- 2026-12-13 pull request 100 (G3.10f, Opus 5.5): rheumatoid arthritis's symptoms one paper short. **Symptoms 10 to
  13 of 45 (22.2 to 28.9 percent), steps 9 to 13 of 16 (56.2 to 81.2); genes 16 of 72 (22.2) and treatments 33 of 55
  (60.0) unchanged; lowest 22.2 percent, now genes alone.** Joined: abnormal joint morphology, raised CRP, synovitis.
  Rule 4: HPO's two RA references as seeds gave no quote; trial seeds give drug effects the links turn down.
  Review-only queries (new `query_filter` per link) gave Opus new queries; a second CRP link (cytokine production, 5
  papers) and JAK/STAT to CRP (2) both pass; JAK/STAT to ESR found none. Opus kept all 10 of Haiku's new sound quotes.
  EOMES is the first gene chained through a step link at the bar. `docs/g3-joins.md`, "G3.10f".
- 2026-12-13 pull request 99 (G3.12e, Opus 5.5): **aHUS genes, eculizumab and the other symptoms. Lowest share 0 to
  57.1 percent: symptoms 4 to 12 of 21 (57.1), genes 0 to 6 of 7 (85.7; DGKE's one quote was in macrophages),
  treatment 1 of 1 (100), steps 1 to 8 of 8 (100).** Gene and eculizumab join links as G3.8; 14 new symptom links;
  `skeleton_chains.py` writes one chain per root. Opus kept 86 of Haiku's 98 sound quotes. The platelet-to-renal link
  is still unsound, so steps 7 and 8 join via `lit` step-to-symptom links.
- 2026-12-13 pull request 98 (G3.8d, Opus 5.5): rheumatoid arthritis's genes and last treatments. **Genes 7 to 16 of 72
  (9.7 to 22.2 percent), treatments 30 to 33 of 55; RA's lowest share 9.7 to 22.2 percent (genes and symptoms tie).**
  Rule 4: the 60 unjoined genes were never searched (no entity in the model). GWAS Catalog, Open Targets, DisGeNET (now
  licence-only) and ClinVar give gene to disease, not gene to step; GO annotations do. New `gene_steps.py` places 29 of
  72 RA genes on a step, 18 with an experiment's PMID as seed (and runs for all 22 diseases). 8 of the 10 GO-placed
  genes joined (IRF5, ICOS, TNFSF4, NFKBIA, GATA3, CCN4, EOMES, IL12RB2), plus STAT4 at 48 papers. New
  `trial_seeds.py` (RA trials per drug) joined aceclofenac; methylprednisolone hemisuccinate and hydrocortisone joined
  at 48 papers. Opus kept 72 of Haiku's 83 new sound quotes. `docs/g3-joins.md`, "G3.8d".
- 2026-12-12 pull request 97 (G2.16e, Opus 5.5): the review round on the 13 marker and 4 function statements. **Cells
  share 111 to 112 of 576 (19.4 percent; 92 to 93 without mouse evidence)**: granulocyte (CD66b, PMID 40788542). Opus
  kept 13 of Haiku's 17 sound quotes on 4 statements, a refuter dropped 1; no function quote passed. 11 cells now lack
  only a lineage quote (G2.16f). CHANGELOG 2026-12-12 (G2.16e).
- 2026-12-12 pull request 96 (G3.10c, Opus 5.5): rheumatoid arthritis's 12 DisMech step links, signed and searched.
  **Steps 4 to 9 of 16 (25.0 to 56.2 percent); symptoms 10 of 45, genes 7 of 72, treatments 30 of 55 unchanged;
  lowest 9.7 percent (genes).** Rule 4: DisMech's own 5 quotes first, 1 sound. Pending route, subagents: Opus
  extraction (batches of 2), Haiku checker, Opus recheck: 116 quotes, 51 Haiku-sound, 39 Opus-kept, 3 more rejected on
  reading, 1 by Codex's review; 10 of 12 links at 2 papers. New `render_step_chains.py` chains them onto the symptom and gene joins:
  hypoxia, glycolysis, lactate, mucosal dysbiosis and hypercitrullination now reach a joined symptom. **0 gene links
  chain through a step link at the bar** (only PADI2's would; it is one paper short); PADI4 and IRF4 reach symptoms
  directly. Destruction and cellular heterogeneity wait on a joined destruction symptom (G3.10f). `docs/g3-joins.md`, "G3.10c".
- 2026-12-12 pull request 93 (G3.12d, Opus 5.5): **first small disease models.** Atypical HUS, sickle cell disease
  and hemophilia A are DisMech skeletons registered as RA's was (`SMALL_ADDED` in `dismech_skeleton.py`; 23 skeletons
  compile). In the model: aHUS symptoms 7 of 21, genes 7 of 7, treatment 0 of 1, steps 8 of 8; sickle cell 15 of 28,
  1 of 1, 0 of 7, 7 of 7; hemophilia A 11 of 24, 1 of 1, 0 of 19, 6 of 6. **aHUS evidence: symptoms 0 to 4 of 21,
  steps 0 to 1 of 8**; 10 of 19 links hold a sound quote (14 quotes; Opus extraction, Haiku check, Opus recheck turned
  down 1 of 15; seeds settled 2). New: `skeleton_chains.py`; each link has `"need": 1`. The Opus subagent refused
  (safety classifier) a 19-call batch once; batches of 4 went through.
- 2026-12-12 pull request 95 (G2.16d, Opus 5.5): reviews state the lineage primary papers assume. **Cells share 106
  to 111 of 576 (19.3 percent; 89 to 92 without mouse evidence); G2 moves with it.** `link_evidence.py` links files
  take a `query_filter` (here `PUB_TYPE:review`); 24 is_a statements, 1,058 reviews read, Haiku 38 sound of 240, Opus
  kept 17 on 8 statements, review rejected 3 (leukocyte, CD19-positive B cell, regulatory T cell: a CD25+CD4+ subset); 14 count (8 no species,
  5 human, 1 pig left out). The 5: follicular dendritic cell, monocyte, neutrophil, alpha-beta T cell, CD8-positive
  alpha-beta cytotoxic T cell.

- 2026-12-12 pull request 94 (G3.10d, Opus 5.5): rheumatoid arthritis symptom search finished. **Symptoms 3 to 10 of 45
  (6.7 to 22.2 percent), steps 3 to 4 of 16; RA's lowest share 6.7 to 9.7 percent (genes now).** Joined: arthritis,
  vasculitis, fever, weight loss, joint stiffness, low neutrophil count, osteolysis (synovial hyperplasia). Opus
  rereading G3.10b's 24 papers in batches of 2 added only 13 quotes to Sonnet's 18 (2 sound); reading to 48 papers found
  most of the rest. Haiku checked; Opus rechecked all 40
  Haiku-sound quotes and kept 35 (all 10 of G3.10b's). 7 links one paper short, 8 with none. `link_evidence.py` gains
  `--extractor-model`, `--keep-earlier` and quote-level rejections. `docs/g3-joins.md`, "G3.10d".
- 2026-12-12 pull request 92 (G1.12l, Opus 5.5): the T and B cell responses, written. **G1 207 to 210 of 301 (68.8 to
  69.8 percent).** 52 claims (9 local terms, 14 ontology terms) plus 7 earlier claims tagged; no new construct.
  3.2.4-4 T cells (Haiku not at all, Opus in part), 3.2.4-7 B cells (in part for both) and 3.2.4-5 antigen-presenting
  cells (no claim before; its 6 APC claims are shared with 3.2.4-4) now whole on all 3 Haiku draws and for Opus. Selector: 5 rows gained, none lost (3.2.3-1 and
  3.8.4.1-7 stay whole). No tie-break needed; tie-broken rows stay 6. 57 Haiku calls (42 selector, 15 judge) and 5
  Opus, subagent route. `docs/g1-judge.md`, "G1.12l".

- 2026-12-12 pull request 91 (G1.12k, Opus 5.5): what Opus found missing on 7 more heading rows, written. **G1 201 to
  207 of 301 (66.8 to 68.8 percent).** 88 claims (17 local terms, 24 ontology terms) plus 4 earlier claims tagged; no
  new construct. All 7 whole for the Haiku vote and for Opus: 3.2.4-11 memory cells (in part to whole, by the
  tie-break), 3.6.4.2-7 diabetes (in part to whole), 3.6.4.1-3 why glucose stays steady (in part to whole), 3.4.3-5
  meiosis diagrams (whole; Opus in part to whole), and the 3 tie-break rows 3.4.2-2 mRNA and tRNA, 3.4.3-8 random
  fertilisation, 3.6.2.1-1 motor neurone (in part to whole). Selector: 10 rows gained, none lost; 3.2.4-4 and 3.2.4-7
  keep their verdicts. Tie-broken rows 8 to 6. 123 Haiku calls (93 selector, 30 judge) and 10 Opus, subagent route.
  `docs/g1-judge.md`, "G1.12k".

- 2026-12-12 pull request 90 (G1.12j, Opus 5.5): what Opus found missing on the 9 margin rows, written. **G1 192 to 201
  of 301 (63.8 to 66.8 percent).** 60 claims (14 local terms, 10 ontology terms) plus 16 earlier claims tagged to the
  rows; no gap needed a new construct. All 9 rows whole: 8 on all 3 Haiku draws, 3.1.4.1-9 by the Opus tie-break, and
  Opus as second judge says whole on all 9. 3.1's facts 63 to 66 of 73. Selector: 11 rows gained claims, none lost;
  3.2.4-11 and 3.6.4.2-7 rose from not at all to in part. Tie-broken rows 16 to 8. 112 Haiku calls (70 selector, 42 judge) and 14 Opus, subagent route.

- 2026-12-12 pull request 89 (G3.8c, Opus 5.5): rheumatoid arthritis genes and treatments. **Treatments 0 to 30 of 55
  (54.5 percent), genes 0 to 7 of 72 (9.7 percent); RA's lowest share 0 to 6.7 percent (now symptoms, 3 of 45); steps
  stay 3 of 16.** Rule 4: ChEMBL gives drug to target for 50 of 55 (5 label rows have no RA mechanism), DisMech gene to
  step for 9 checklist genes; no source gives quotes. 62 links searched by Haiku subagents (extraction 2 calls a batch);
  302 quotes, 142 marked sound, 3 rejected in review, 139 kept. Joined: all 12 cytokine blockers, rituximab, abatacept,
  4 antimetabolites, 4 steroids, 5 of 18 NSAIDs; PTPN22, CTLA4, BACH2, TYK2, TNFAIP3, PADI4, IRF4. `g3.py` matches drugs
  by `CHEMBL.COMPOUND` id. `docs/g3-joins.md`, "G3.8c".

- 2026-12-12 pull request 84 (G2.16b, Opus 5.5): checked quotes for the cells with no definition paper. **Cells share
  100 to 106 of 576 (18.4 percent; 87 to 89 without mouse evidence); G2 moves with it.** `link_evidence.py` gained a
  cell mode (is_a, marker, function; the checker names the CL object and the species). 58 statements on 33 cells,
  seeded with 299 papers already here (7 of 37 confirmed quotes came from them), then Europe PMC: 277 quotes, Haiku
  91 sound, Opus kept 40, 3 more rejected in review; 37 count (19 mouse, 13 no species, 4 human). The 6: dendritic
  cell, gamma-delta T cell, alveolar macrophage, DN3 and double-positive thymocytes, CD11b-positive dendritic cell.

- 2026-12-12 pull request 88 (G1.12h and G1.12i, Opus 5.5): Opus settles the judge's margin rows. **G1 199 to 192 of 301
  (66.1 to 63.8 percent).** The 16 AQA rows whose 3 Haiku draws split on whole take one Opus draw (`judge.py
  --tiebreak`, default opus; `--rows` added). Picked over 5 draws on a 6-row trial: 5 Haiku draws stayed split on all 6
  and flipped 2 votes, while Opus agreed with itself on 5 of 6 and agrees with Haiku on 250 of 253 rows whose draws agree.
  All 16 Opus answers were already cached (cost 0). 10 rows move, all headings: 8 whole to in part, 3.1.4.2-5 to whole,
  3.3.1-3 to not at all; 3.1's facts 65 to 63 of 73. Haiku and Opus now agree on 256 of 269, 16 of them by construction.
  OCR A to 3 draws (158 calls, subagent route): none whole in any draw; in part 41 to 50, not at all 38 to 29.

- 2026-12-12 pull request 87 (G3.12b, Opus 5.5): four checklists for the 21 small diseases with an approved drug,
  from the same imports as the large ones (`build_disease_data.py` now builds both through one function; large
  checklists unchanged). **13 of 21 have all four; 8 cannot count** (5 infections have no gene import; atherosclerosis,
  emphysema and pulmonary fibrosis have no DisMech file). Steps for HIV and poliomyelitis come from the AIDS and
  paralytic poliomyelitis files. `target_steps.py` now joins every disease with steps: 152 new rows; 35 of the 163 drugs
  of the 18 small diseases with steps reach one (all 19 of hemophilia A's). Shares stay 0 (no small disease has a model; G3 0 of 100). Nearest:
  atypical HUS, sickle cell, hemophilia A (G3.12d). `docs/g3-joins.md`, "G3.12b".
- 2026-12-12 pull request 86 (G2.17i, Opus 5.5): the two uterine NK cells by their decidual names. **Cells share 99 to
  100 of 576 (17.2 to 17.4 percent; without mouse 86 to 87).** The links now name dNK1 and dNK2 (Vento-Tormo 2018); the
  other 9 links came from cache. uNK2 gained chemokine production: Haiku found 2 sound quotes (dNK2 makes XCL1, PMIDs
  42212143 and 42942017, both reviews citing earlier work), Opus kept both, both human. uNK1 found no quote in 24 papers.
  CL already has "decidual natural killer cell 1/2" as NARROW synonyms; only the abbreviations dNK1/dNK2 are missing
  (draft issue for CL in the PR). PR 84 regenerates the same CL outputs: the second to merge reruns `import_cl.py`.

- 2026-12-12 pull request 85 (G3.13d, Opus 5.5): Parkinson's symptoms, import first. **No share moves: symptoms 19 of
  124 (15.3 percent), genes 11 of 15, treatments 18 of 29, steps 6 of 38, before and after.** DisMech has no hyposmia
  edge and an UNKNOWN-type constipation edge; its quoted orthostatic hypotension chain (steps 35, 37, 38) ends at terms
  HPO marks occasional, which the checklist drops. Links now take `imported_pmids` (DisMech's papers, a sibling link's
  papers). 11 links, Opus extractor, Haiku checker, Opus recheck kept 5 of 7: hyposmia, hypometric saccades and
  neurogenic bladder 1 paper each; anosmia loses its one. Narrow HPO signs have no causal sentences (G3.13e, Blocked).
- 2026-12-12 pull request 83 (G2.17d, Opus 5.5): papers for the functions CL definitions state but their cited abstracts
  do not show. **Cells share 92 to 99 of 576 (16.0 to 17.2 percent; without mouse 81 to 86).** One Europe PMC search per
  cell (G3.5 searcher, no seeds); Haiku marked 40 quotes sound on 8 of 11 cells, Opus kept 31 on 7; species read by Opus
  from abstract or full text: 17 quotes name human or mouse cells (the rest, mostly reviews, name none). Gained: transitional B cell, mature cDC, CD8 CD25 Treg,
  plasmablast, MAIT (human); splenic marginal zone macrophage, natural Treg (mouse only). Not: uNK1 and uNK2 (decidual
  names missing, G2.17i), T1 B cell and tonsil centroblast (G2.17j).

- 2026-12-12 pull request 82 (G1.12f, Opus 5.5): judge votes. **G1 197 to 199 of 301 (65.4 to 66.1 percent).** Each
  AQA row is now the vote of 3 Haiku draws (median verdict; a required fact counts when 2 of 3 draws state it); the
  cache key gained a draw index (`biolean/model_calls.py`), draw 0 keeps every earlier answer. 538 calls through the
  subagent route. 5 rows move: 3.2.4-8, 3.2.4-9, 3.6.1.2-1 to whole; 3.4.2-2 whole to in part; 3.5.4-5 none to in part.
  3.1's 12 pinned rows: none move (65 of 73 facts). The draws disagree on 23 of 269 rows; G1 is 188 unanimous, 204 with
  any whole draw: the judge's luck is about 8 rows either way, not 1 to 3. Haiku against Opus: the same on 246 of 269
  (249 before). `docs/g1-judge.md`, "Judge votes".

- 2026-12-12 pull request 81 (G3.10b, Fable 5.2): rheumatoid arthritis step-to-symptom links. **Symptoms 0 to 3 of
  45 (6.7 percent), steps 0 to 3 of 16 (18.8 percent); lowest share stays 0 (genes, treatments).** Rule 4: nothing to
  import (DisMech's 32 RA phenotypes name no causing step, only free-text notes; HPO names no cause), so 24 links are
  hand-written from 8 steps; 21 symptoms have none (8 Felty infections, 3 that are a step or the disease, 8 psoriasis
  rows, 2 unclear). 12 links searched through the pending route (Sonnet, Haiku): 31 quotes, 10 sound, all kept on
  review. Joined: anemia (cytokines), ACPA positivity (NETs), rheumatoid factor (B cells). Arthritis and vasculitis
  are one paper short; 7 have no sound quote. `docs/g3-joins.md`, "G3.10b".
- 2026-12-12 pull request 80 (G1.12d, Opus 5.5): a steadier selector. A row keeps its choice while its text is
  unchanged; only a claim never offered to it triggers a call, and only such claims may join (also settles G1.12c).
  Replaying G1.9m from G1.11e's choices: 25 rows asked (G1.9m reselected 84, 59 of them only reordered), 2 changed
  (G1.9m: 45), both only by gaining claims. **G1 194 to 197 of 301**; 3.1 facts 62 to 65 of 73; Opus 3.6.4.1-2 whole
  again. Fresh draws showed the 3 lost rows were noise, and that the judge itself varies by 1 to 3 rows (G1.12f).

- 2026-12-12 pull request 78 (G2.9f, Opus 5.5): papers for the OMIM-only inborn-error symptoms. **Inborn-errors share
  438 to 466 of 559 (83.4 percent).** 29 of 44 rows gained a symptom quote that Haiku and then Opus marked sound (28 with a
  step). Rule 4 paid for a third: 11 links rest on a seed paper from HPO or UniProt. Opus kept 93 of 113 quotes.
  Europe PMC's long 503 outages now get about 4 minutes of backoff. 15 rows left: G2.9l.
- 2026-12-12 pull request 79 (G1.9m, Opus 5.5): principles of PCR as 37 claims for 3.8.4.1-4 (three steps in order,
  temperatures, heat-stable polymerase, 1 fragment in and 2 out per cycle). **Opus in part to whole; Haiku whole, now
  for the right reason.** Other 3.8.4.1 rows and 3.8.4.3-2 unchanged for both. **G1 194 of 301 (was 197)**: selector
  noise moved 3.1.4.1-7, 3.1.4.1-9 and 3.6.4.2-2 to in part (no PCR candidate); 3.1 facts 65 to 62 of 73. Subagent route.
- 2026-12-12 pull request 77 (G1.11e, Opus 5.5): Kimball claims selectable. **G1 unchanged, 197 of 301 whole** (58 in
  part, 14 not at all, 32 no claim; was 57, 13, 34). A Kimball claim was a candidate for 53 rows, chosen for 3: 3.2.4-12
  vaccination gained its first claim (in part, both judges), 3.2.4-15 HIV no to in part for Opus, 3.3.4.2-1 unchanged.
  None made a row worse. Selector noise on our own claims: 3.1.3-9 and 3.8.4.1-4 to whole, 3.3.2-4 and 3.8.2.2-2 lost
  it. Kimball can only add to heading rows, which wait on G1.13. Subagent route; 7 Opus answers re-asked (wrong shape).
- 2026-12-12 pull request 75 (G3.10, Opus 5.5): rheumatoid arthritis baseline, all from imports, nothing curated by
  hand. **Symptoms 0 of 45, genes 0 of 72, treatments 0 of 55, steps 0 of 16; lowest 0 percent.** The checklists were
  already imported (G3.1, G3.1b); the model is G3.3's DisMech skeleton, now RA's entry in `lean_models.json`. In the model:
  8 symptoms, 12 genes, 0 drugs, all 16 steps. No DisMech link reaches a symptom (G3.10b). `g3.py` maps skeleton
  steps by name (no mapping file), and no longer reads the skeleton library's `statement` function as a link.
  Rule 4: every item was importable; see `docs/g3-joins.md`, "G3.10".
- 2026-12-12 pull request 76 (G2.17g, Opus 5.5): definition-text functions for the 12 cells HuBMAP gave their
  first marker. **Cells share stays 92 of 576 (16.0 percent).** None of the 12 CL definitions states a function
  (location, markers, stage; "finish the process of beta selection" is development). `def_functions.py` now takes
  HuBMAP markers (189 cells to read, was 177). Haiku via a subagent, 12 calls; no quote, so no Opus recheck.
- 2026-12-12 pull request 74 (G3.13c, Opus 5.5): Parkinson's new symptom links. **Symptoms 15 to 19 of 124 (12.1 to
  15.3 percent), still Parkinson's lowest share; steps stay 6 of 38.** Sleep disturbance (aggregation; RBD quotes),
  anxiety and fatigue (lowered serotonergic transmission; Codex: the quotes measure SERT, not raphe neuron loss) and
  dyskinesia (levodopa, a treatment-to-symptom link) joined; Opus kept 22 of 25 sound quotes. Step out: 41 of the 124
  are atypical-subtype signs no step reaches, so the ceiling is 83 (67 percent): question under Blocked.
- 2026-12-12 pull request 73 (G1.4b, Opus 5.5): the last plain rows of AQA 3.1. **G1 64.8 to 65.4 percent (195 to 197
  of 301); 40 of 3.1's 41 plain rows whole** for Haiku and Opus. 8 claims: cellulose named via GO:0030244 (ChEBI's label
  is the glucan), DNA as every cellular genome, RNA 20 to 10,000 nucleotides, ATP synthase in both processes. Opus review:
  1 false (RNA virus genomes in cells), 1 softened. 3.1.4.2-6 (history of ideas) keeps no claim (G1.9l). The selector
  rerun cost 3.1.3-6 and 3.1.3-9 a fact each (G1.4c); 3.1.3-5 stayed whole.

- 2026-12-12 pull request 72 (G2.16c, Opus 5.5): HuBMAP ASCT+B tables as the paper for cell markers. **Cells share 83
  to 92 of 576 (16.0 percent; 73 to 81 without mouse evidence); G2 moves with it.** 916 `cell expresses gene`
  statements on 74 cells, each cited to its row's own reference (95 PubMed papers, species from MeSH); 7 tables
  pinned (blood, two bone marrow, lymph node, spleen, thymus, tonsil). The 9 gains had a definition paper, lineage
  and a function but no CL marker (macrophage, MAIT cell, cycling B cell, ...). DOI-only refs (preprints, an abstract,
  books) do not count. G2.16b's 18: none closed (3 gain a marker; lineage still has no paper), so G2.16b still needs
  its search, now for 33 cells. 29 marker mentions are left out because their HGNC id does not fit the label
  (GATA3 written with CD79B's id, and others).
- 2026-12-12 pull request 70 (G1.9g, Opus 5.5): AQA section 3.8 plain rows. **G1 54.8 to 64.8 percent (165 to 195
  of 301); all 25 plain rows of 3.8 said whole** by Haiku and by Opus at the first reading, so every plain row of 3.2
  to 3.8 is whole. 203 claims, all compiled at the first build; 115 new terms (76 local). Two Opus reviewers: 15
  universals points and 6 short rows, all fixed but one (iPS cells not only from adults; not every cloning uses
  restriction enzymes; GO:0043657 is an infection host). GO retired DNA methylation and histone acetylation (local
  terms). Now 101 of the 106 rows not whole are headings: G1.13 (Dan's call) is what blocks G1.

- 2026-12-12 pull request 71 (G2.13d, Opus 5.5): steps from papers for the last 9 step-less inborn errors. **Inborn-
  errors share 429 to 438 of 559 (76.7 to 78.4 percent)**; all 9 gain a GO process with checked quotes (28 quotes, 25
  papers; Opus kept 28 of Haiku's 34). UniProt's and HPO's case reports, read first, settled 4 of 9 (rule 4 in part).
  The step layer is now done: the 19 rows left without a step have no gene (15), an unresolved symbol (2), or no
  disease (GIMAP6, MAP1LC3B2). Symptoms cap the share (121 rows without).

- 2026-12-12 pull request 69 (G3.13b, Opus 5.5): Parkinson's next symptoms. **Symptoms 12 to 15 of 124 (9.7 to
  12.1 percent), still Parkinson's lowest share.** The 16 links one paper short or below read to 48 papers through the
  pending route (Sonnet searcher so the first 24 stayed cached, Haiku checker, Opus recheck kept 9 of 9); akinesia,
  hypokinesia and mental deterioration joined, pill-rolling tremor's 3 new quotes rejected (name a neighbouring tremor).
  `run --ids` now keeps other links' marks; Europe PMC 5xx retried 6 times. Step 2 (new links) not done: G3.13c.
- 2026-12-12 pull request 68 (G1.9f, Opus 5.5): AQA section 3.7 plain rows. **G1 48.5 to 54.8 percent (146 to 165
  of 301); all 19 plain rows of 3.7 said whole** by Haiku and by Opus. 116 claims, all compiled at the first build;
  66 new terms (55 local). Two Opus reviewers (universals; rows whole): 18 points, 17 fixed, 1 declined. TAXRANK:0000006
  is the rank "species", not a species (3.4 still uses it: G1.9j). One fix round (3.7.4-3: competition and predation
  change the carrying capacity). No plain row needed a formula; Hardy-Weinberg rows are maths rows.

- 2026-12-12 pull request 67 (G1.9e, Opus 5.5): AQA section 3.6 plain rows. **G1 44.2 to 48.5 percent (133 to 146
  of 301); all 14 plain rows of 3.6 said whole** by Haiku and by Opus. 120 claims, all compiled at the first build;
  96 new terms (59 local). An Opus review read them as universals: 23 points, 20 fixed (5 false, e.g. "a generator
  potential is a depolarisation", false for rods and cones; insulin moving glucose channels in liver), 3 declined. Gain
  of 13: 14 plain rows, 3.1.2-1, 3.1.4.2-5; less 3.1.6-5, 3.2.3-6 and 3.5.3-5 (NPP = GPP - R gained a claim and is now
  in part for both judges). Merged after G1.9d: rebased, selector (162 rows) and judges rerun through subagents. Haiku
  subagents drop about 1 call a run, so rerun the pending step until it says 0 wait.
- 2026-12-12 pull request 66 (G2.9j, Opus 5.5): GeneReviews as the paper for OMIM-only symptoms. **Share 420 to
  429 of 559 (76.7 percent).** NCBI maps 14 of G2.9f's 55 rows (13 diseases) to 6 chapters; 6 more only by gene,
  another disorder. Haiku checked 48 (disease, term) pairs against the chapters' clinical sections with word-for-word
  quotes; Opus kept 12 of 17 (8 diseases, 9 rows: FANCA, FANCE, DKC1, RTEL1 x2, CTC1, SBDS, PTEN, CFH). All rest on
  whole-disorder statements (G2.9k). Subagent route; about 0.36 M Haiku and 0.04 M Opus subagent tokens.
- 2026-12-12 pull request 41 (G1.11b, Opus 5.5, landed by Gemini Neon and the coordinator): Kimball `now` and
  `with_context` claims to Lean. **152 of 1,944 compile** (`BioLean.Lib.TextbookClaimsKimball.*`). Not yet selectable by
  the G1 selector (`NOT_YET_SELECTABLE` in `scripts/coverage/select_claims.py`); G1 unchanged until G1.11e.
- 2026-12-12 pull request 65 (G1.9d, Opus 5.5): AQA section 3.5 plain rows. **G1 37.2 to 44.2 percent (112 to 133
  of 301); all 21 plain rows of 3.5 said whole** by Haiku and by Opus. 252 claims, all compiled at the first build.
  An Opus review read the claims as universals: 15 fixed (glycolysis feeding a mitochondrion in bacteria, every
  fermentation regenerating NAD, 3 NADH per Krebs turn), 2 kept. One round of fixes closed the 2 rows Opus first found
  short. Gain of 21: 20 plain rows and 3.4.3-5; none lost. Rebased on G1.9b; selector (146 rows), Haiku and Opus reran
  through the subagent route; Opus re-judged the changed rows of 3.1 to 3.4 (3.1 now 42 whole for Opus).
- 2026-12-12 pull request 62 (C13b, Opus): `link_evidence.py run` and `check` take `--pending`, on the old cache
  keys. Proof on G3.13b's 2 unrun links with Haiku and Opus subagents: 4 rounds, 13 quotes, 0 sound; nothing for G3.
- 2026-12-12 pull request 63 (G1.9b, Opus 5.5): AQA section 3.3 plain rows. **G1 33.9 to 37.2 percent (102 to 112
  of 301); all 5 plain rows of 3.3 said whole** by Haiku and by Opus (only 5 of 3.3's 26 knowledge rows are plain). 91
  claims, all compiled. An Opus review read the 92 claims as universals: 25 fixed (bare claims false for some member,
  e.g. "every dipeptidase is in the gut membrane"), 3 declined. One paraphrase (3.3.3-2) misstated AQA and was fixed.
  Gain of 10: 5 plain, 2 heading rows of 3.3, 4 elsewhere from the selector rerun, less 3.1.5.1-1. Selector (170
  rows), Haiku judge (70) and Opus (3.3, and 21 changed rows of 3.2 and 3.4) all through the subagent route.
- 2026-12-12 pull request 61 (G1.9c, Opus 5.5): AQA section 3.4 plain rows written row by row. **G1 20.3 to 33.9
  percent (61 to 102 of 301); all 34 plain rows of 3.4 said whole** by Haiku and by Opus (second judge, same verdict on
  40 of 42). 208 claims, all compiled first time; 2.3 new local terms a row. An Opus review found 31 claims false as
  universals (fixed, no row lost). Gain of 41: 34 plain rows, 2 heading rows of 3.4, 7 rows elsewhere from the selector
  rerun, less 2. First G1 run wholly on C13's subagent route, nothing paid.
- 2026-12-12 pull request 60 (G3.12, Opus 5.5): ChEMBL drug-to-target for all 110 diseases, and target to
  step through GO and Reactome (`scripts/diseases/chembl_mechanisms.py --all`, `target_steps.py`; `docs/g3-joins.md`,
  "G3.12"). **121 of the 282 treatment rows of the 10 large diseases gain a candidate step** (106 with curated
  evidence and part_of alone). Rows covered: 0, because G3 needs quotes. Small diseases: 21 of 100 have an approved
  drug (183 rows), and 79 have none. They have no step checklist, so none is joined (G3.12b). A step process counts
  only if at most 1 percent of human proteins sit at or below it; without that cut, "metabolic process" joins
  everything. Against G3.8's hand picks: 8 of 13. No model calls.

- 2026-12-12 pull request 58 (G2.9e, Codex GPT-6.2 Sol): IUIS T, B, NK and neutrophil count fields as 1,110 cell
  links on 461 inborn errors (45 with NK), each naming its column and citing PMID 41608114. Shares unchanged (cells
  83 of 576, inborn errors 420 of 559): the links describe the diseases, they do not add a cell function.
- 2026-12-12 pull request 59 (C11b, Sol): nine round-1 studies and `Proto.AttackRules` moved to `Attack2`.
  An `Evidence.lean` edit rebuilt the default targets in 9 min 37 s, about 12 min 22 s below C11's run.

- 2026-12-12 pull request 57 (G2.13c and the ZAP70 part of G2.9i, Codex GPT-6.2 Sol): **share 419 to 420 of 559
  (75.1 percent)**. ZAP70 hypomorphic GOF gains OMIM:617006 and cited symptoms. IL1R1 and recessive STING1 gain
  disease links and need row-specific symptoms (G2.13e). Six inheritance conflicts remain.
- 2026-12-12 pull request 56 (C13, Opus 5.5): one shared helper for model calls, `biolean/model_calls.py`: cache,
  `--pending FILE` (uncached calls written to a file), `split` (per-model batches with a subagent brief), `fill`
  (answers checked against each call's schema and model, then cached). `def_functions.py` (same cache keys),
  `judge.py` and `select_claims.py` use it; `link_evidence.py` uses its `claude -p` runner (pending route: C13b).
  Proof on G1.9b's branch: the 3.3 judge run (18 rows) went through one Haiku and one Opus subagent, then reran from
  the cache with 0 calls pending; Haiku 4 yes, 13 partly, 1 no; Opus 5 yes, 9 partly, 4 no; agree on 14 of 18.
- 2026-12-12 pull request 53 (C10, Codex GPT-6.2 Sol): the [cold default Lean build](https://github.com/dbolser/BioLean/actions/runs/48967279795)
  passed on `ubuntu-latest` with one Lean runtime thread. Build 21 min 46 s, job 23 min 48 s, peak sampled RAM
  12,750 of 15,700 MiB, zero swap used. Mathlib cache only.
- 2026-12-12 pull request 55 (G2.17c, Opus 5.5): human cell functions through GO's logical definitions (go-plus).
  **Cells share unchanged at 83 of 576; 73 without mouse evidence (was 72): basophil gains a human function.** 90
  statements on 28 cells, 422 papers; differentiation terms left out (the cell is their product), which were the only
  route for immature B cell and mature conventional dendritic cell.
- 2026-12-12 pull request 54 (G2.13b, Opus 5.5): the last 25 step-less inborn errors, by import only. **Share 409 to
  419 of 559 (75.0 percent)**; rows with a step 517 to 531. 19 of the 25 had a symptom. GO's RNAcentral file
  (`goa_human_rna`, pinned) gives TERC and RMRP experimental processes; Reactome 98's own curated (TAS) reactions with a
  paper give 11 of the 19 proteins a step (40 reactions, 108 papers), as `protein participates in reaction`. 14 rows
  gain a step, 10 with a symptom; 9 step-less rows with a symptom remain (G2.13d).
- 2026-12-12 pull request 52 (G2.17b, Opus 5.5): functions from the CL definitions' own text. **Cells share 77 to 83
  of 576 (14.4 percent); 72 without mouse evidence.** Only 17 of the 177 definitions state a function at all (160 give
  markers, stage or place). For 6 of the 17, a cited abstract shows it of that very cell (3 human, 3 mouse, the mouse
  ones in a mouse context). **Rule 5 sample (40 cells, Opus 5.5 reading):** Haiku agreed on whether a function is
  stated 40 of 40 and on 18 of 19 abstract checks. But in the full run Haiku passed 3 of 7 new quotes about a broader
  population or a nearby process, so Opus rechecks every quote Haiku passes (G3.6's design). The pipeline agrees
  with the reading on 38 of 40; the 2 differences were the reader's misses. Ran through subagents (`claude -p` login
  expired): about 1.1 M Haiku and 0.3 M Opus subagent tokens; no dollar figure.
- 2026-12-12 pull request 51 (G2.13, Opus 5.5): UniProt Function notes as cited steps. **Share 381 to 409 of 559
  (73.2 percent)**; rows with a step 483 to 517. 34 of the 59 step-less rows have a Function note citing a paper with
  ECO:0000269 (33 proteins, 35 text blocks, 73 papers), stated as `protein enables function` (`IEIUniProt.lean`).
  UniProt disease notes for all 491 proteins pinned in `iei_uniprot.tsv` (release 2026_04): 470 of 479 rows with an
  OMIM disease have a cited note naming it. Symptoms (131 rows without) now cap the share.
- 2026-12-12 pull request 50 (G3.14, Sol): 35 PMID-cited SIGNOR-PD records matched **0 of 59** pending
  links (0 of 58 in the older skeleton). G3.7 remains Ready for the full search. See `docs/g3-joins.md`.
- 2026-12-12 pull request 49 (G2.9g, Opus 5.5): the 66 inborn errors with no disease, by rule only. **Share 379 to
  381 of 559 (68.2 percent).** 3 of the 66 gain a disease with an immune symptom (CLCN7, PSMB10 twice), 1 with a step.
  New rule: the IUIS subtable's own HPO term picks among a gene's diseases (agrees with 12 of 14 earlier picks; RAC2
  gains). MONDO adds only PSMB10; most new IUIS genes are in no database; no Orphanet release after June 2026. 63 rows
  still have no disease (G2.9h). IUIS's OMIM id on TRAF3 haploinsufficiency is the encephalitis disease (Blocked on Dan).
- 2026-12-12 pull request 48 (G2.9d, Opus 5.5): symptoms for the inborn errors without one, by rule only.
  **Share 344 to 379 of 559 (67.8 percent).** Orphanet product 4 cites papers per disorder (HPO's copy does not): +17
  rows as a fallback; bone marrow failure (HP:0012145) counted as immune: +9; OMIM susceptibilities and merged AD|AR rows
  in matching: +9. UniProt and ClinVar give diseases, not symptoms. 135 rows still lack a symptom (G2.9f, G2.9g).
- 2026-12-12 pull request 47 (G3.13, Opus 5.5): Parkinson's symptoms joined to the model (`docs/g3-joins.md`, "G3.13").
  One statement per symptom, "step raises symptom", chained from nigral neuron loss for motor signs; no core change.
  **Symptoms 4 to 12 of 124 (9.7 percent); Parkinson's lowest share 3.2 to 9.7 percent (still symptoms; steps 15.8).**
  31 of 33 links run, 8 at the 2-paper bar, 16 one paper short. $7.01 ($0.88 a joined symptom, $0.16 a sound
  quote). Rule 4: HPO cites PubMed ids for 87 of 124 terms; read first, they **settled 0 links** (16 case and family
  reports that list features, never a cause). Reviews (Opus, Codex) rejected 8 of 53 sound quotes for naming a neighbouring symptom ("tremor" for pill-rolling tremor, "cognitive decline" for dementia), taking 3 links below the bar. G3.6 had no
  result on the board at the start, so Sonnet searched and Haiku checked (G3.6 merged during the run). 2 links (nigral gliosis, depression) did not run: the
  `claude` CLI login expired mid-run.
- 2026-12-12 pull request 44 (G1.9a, Opus 5.5): AQA section 3.2 plain rows written row by row. **G1 12.6 to 20.3
  percent (61 of 301); all 21 plain rows of 3.2 said whole** (Haiku; Opus as second judge 20, same verdict on 36 of
  37). 148 claims, all compiled first time; 3 rows of the gain are selector noise elsewhere. **Rule 5 sample: Opus is
  good enough as the writer** (21 of 21, 1.1 new local terms a row, 11 minutes to the judged result; Fable on 3.1: 35
  of 41, 3.4, 25 minutes), though 3.2's plain rows are easier than 3.1's. About $2 of model calls. Review fixes (bare claims are universal): the
  mitosis, drug-antibody and daughter-chromosome claims scoped, osmosis made a local term under GO water transport;
  149 claims, G1 unchanged.
- 2026-12-12 pull request 46 (C11, Opus 5.5): the nine Attack2 studies left `defaultTargets` for a target `Attack2`
  built on request. **A core change: 63 to 22 minutes, peak `lean` 20.8 to 12.1 GB** (one definition added to
  `Evidence.lean`, reverted; 109 modules). Round-1 Attack studies are now the slow part (C11b). Shared cache
  3.8 GB, 25,912 files, 3,624 linked from no checkout; not pruned.
- 2026-12-12 pull request 43 (G2.17, Opus 5.5): functions for the other cells. **Cells share 69 to 77 of 576 (13.4
  percent); 69 without mouse evidence.** Rule 4 on the 185 cells with a paper and a marker but no function: CL axioms 0,
  human GAF 0, GO-CAM 0, GO logical definitions 1, IEDB 1, HPA 0, CellMarker 0; MGI's mouse GAF 8. Imported MGI (917
  statements on 69 cells, 466 papers), each stated for the cell in mouse with mouse evidence. 177 still have none.
- 2026-12-12 pull request 45 (G3.6, Opus 5.5): cheap-model check for the evidence search on 20 Parkinson's links
  (12 program 12, 8 DisMech). **Rule 5 sample: Haiku is good enough.** As checker on program 12's 89 held-out
  quotes, Haiku agrees on 74 (kappa 0.66; 5 false sound), Sonnet on 72 (0.62; 8 false sound) at 9 times the cost.
  Whole search, Opus re-checking every quote marked sound: Haiku searcher 42 of 48 confirmed, 9 links at the bar,
  **$0.018 per confirmed sound quote**; Sonnet searcher 34 of 40, 8 links, $0.155. Use Haiku plus an Opus re-check
  of sound quotes ($0.03 each). Spend $9.35. `docs/programs/12-disease-pathophysiology.md` section 17.
- 2026-12-12 pull request 42 (G3.8, Fable 5.2): Parkinson's genes and treatments joined to the model
  (`docs/g3-joins.md`). One statement each, in the existing core: gene or drug has a signed effect on a step;
  COMT and decarboxylase inhibitors go through the amount of levodopa (`viaAmount`). **Genes 0 to 11 of 15 (73.3
  percent), treatments 0 to 18 of 29 (62.1 percent); Parkinson's lowest share 0 to 3.2 percent (symptoms).** 38
  links searched, 29 at the 2-paper bar, 156 sound quotes (1 more rejected in review, `rejected.tsv`), $11.03 ($0.07 a sound quote). Rule 4: ChEMBL
  mechanism of action gives drug to target for 27 of 29 drugs and picks the step, but no quotes; GenCC, DisMech
  and Open Targets state no gene-to-step link. 90 of 143 kept quotes are from reviews. Works under either
  meaning of the gene checklist (match is by HGNC id; only the denominator changes).
- 2026-12-12 pull request 40 (G1.4, Fable 5.2): AQA section 3.1 written row by row. **G1 0.3 to 12.6 percent (38 of
  301); 37 of the 53 rows of 3.1 said whole**, 15 in part, 1 with no claim; 58 of 73 required facts. 391 claims in
  the existing core (`BioLean/Lib/ALevel/`, from `data/alevel/written/`), no core change. Opus as second judge: 39
  whole, same verdict on 44 of 52; a rerun moved 2 rows. **Soft spot:** 181 of 276 terms are local and 277 claims use one; no evidence
  attached. Cost: 25 minutes, $1.85 of model calls ($0.40 without the Opus check). Rule 4: a reason link between
  claims is the construct worth a prototype (C12); a reaction former and a quantity condition would remove local
  terms, not rows. Kimball (PR 37) merged after the claims were written, so no source sentences were used.

- 2026-12-12 pull request 39 (G2.16, Opus 5.5): CL definition papers cited as PMCID or DOI, turned into PMIDs
  (14 of 16; `cells_def_refs.tsv`). **Cells share 64 to 69 of 576 (12.0 percent)**; 17 cells gain a paper, 5 with all three.
  18 still have none: their definitions cite only textbooks. Rule 4: no source cites lineage; CellMarker 2.0 states
  no data licence and markers alone move no cell, so not imported. Stand-in question under Blocked; G2.16b in Ready.
- 2026-12-12 pull request 37 (G1.10b, Sonnet 5.5): Kimball bulk run. Haiku 5.5 made **8,621 claims** from 124 pages
  of the nine units for $1.39 (`data/textbook/kimball/claims/unit-NN.json`; 908 `now`, 1,036 `with_context`,
  6,677 `missing_construct`). Per-unit check on 30 Opus claims each: Haiku states 256 of 270, and 262 of its
  265 claims on those sentences are true to text; every unit at 27 or more of 30, none stopped. Checks $4.05,
  total $5.44. Left out: 8.3, 8.7, 8.8, 23 organism-profile pages of unit 19. Not done: 7.6, 15.11, 20.5.
  `docs/g1-cc-by-textbooks.md`, "G1.10b".
- 2026-12-12 pull request 38 (G1.12, Opus 5.5): claims chosen per row with the judge in the loop (BM25 top 20 plus
  the mapper's, Haiku picks, ordinary judge rules). **G1 0 to 0.3 percent (1 of 301 whole)**; in part 54 to 97, no
  claim 189 to 153. Cost $0.35. The library, not the mapper, limits G1: writing claims per row (G1.4) is the lever.
- 2026-12-12 pull request 36 (G2.5 with pilot I5, Opus 5.5): GO-CAM importer. **11,023 statements from 1,165 human
  models, each citing a paper** (3,178 papers, 3 modules, 38 s build). Pilot (T cell receptor signalling): 63 edges,
  52 compiled, 40 statements. 8,382 of 33,542 edges dropped for no paper; all 280 human Reactome-derived models cite
  none (10 of 1,708 curated ones too). G2.17: 132 cell functions on 22 cells, none new to the share (stays 64 of 576).

- 2026-12-12 pull request 35 (G2.8, Opus 5.5): all 1,917 Reactome immune reactions in Lean from BioPAX, 55,539
  statements in 12 modules. **Reactions share 1,894 of 1,917 (98.8 percent)**; 93.3 with own human papers only, 26.3
  stated in full. BioPAX drops polymer units (136 reactions). `docs/g2-reactome-import.md`.
- 2026-12-12 pull request 34 (G3.11, Opus 5.5): DisMech's own quotes through the G3.5 checker
  (`scripts/evidence/dismech_quotes.py`, Haiku 5.5, $0.06). Parkinson's: 61 quotes on 46 of 69 links, 2 or
  more supporting papers offered on 7. **57 of 61 in their paper word for word, 3 sound; 0 links reach the
  2-paper bar**, 3 one paper short (2 already at the bar from program 12). G3.4 and G3.7's search is not
  reduced (1 paper saved); steps share stays at 6 of 38. Rule 4 answer: DisMech gives candidate papers, not
  quotes that pass.
- 2026-12-12 pull request 33 (G2.14, Opus 5.5): functions for the cells. **Cells share 52 to 64 of 576 (11.1
  percent).** Every human GAF line whose extension says the term `occurs_in` a G2 cell, with a PMID, gives `cell
  capable_of term` (739 statements on 48 cells, 283 papers; +8 cells); CL's `participates_in` axioms (23; +4).
  Now limited by 185 cells with a paper and a marker but no function, and 23 with all three but no paper (G2.16).

- 2026-12-12 pull request 32 (G2.9c, Opus 5.5): the 65 unmatched inborn errors. **Share 314 to 344 of 559 (61.5
  percent).** 49 of the 65 now have a disease: 22 through Orphanet (rule 4: gene links, OMIM mappings, inheritance,
  immunology classification; no IUIS codes in Orphadata; MONDO not needed), 27 by Haiku picking from the gene's
  OMIM and Orphanet records. **Rule 5 sample:** Haiku agreed with Opus 5.5's blind reference on 18 of 20 ($0.02;
  wrong on CHUK); the reference stands where they differ. 16 stay unmatched, mostly with no record of their IUIS
  disease. 294 rows carry Orphanet ids for G2.9d; HPO's Orphanet annotations cite no paper.
- 2026-12-12 pull request 31 (C1, GPT-6.2 Sol): use 5,000-statement modules for G2.8. The 20,000-statement
  build took 61.35 s at 3.61 GiB, versus 57.53 s at 4.80 GiB for one module. `docs/c1-scale-test.md`.
- 2026-12-12 pull request 29 (G2.12, was the first G2.10; Opus 5.5): papers for the cells from CL's own
  definitions. 358 of 576 cells have a `def:` line citing a PMID (329 papers); each is now an evidence item on
  every statement of its cell. **Cells share 52 of 576 (9.0 percent)**, checked by the kernel
  (`with_all_paper`); functions are the limit (87 of the 358). `data/immunology/README.md`.

- 2026-12-12 pull request 28 (G1.10, Opus 5.5): Kimball extractor (`scripts/textbook/extract_kimball.py`,
  `kimball_claims.py`); `data/textbook/kimball/pages.tsv` has URL, licence and attribution for 158 pages of
  the nine target units (136,000 words, all CC BY 3.0). Unit numbers on the board were right; PCR and
  cloning are in 11, not 5. LibreTexts section pages link only their first subpage (the extractor reads the
  full list). **Rule 5 sample** (8.1 and 8.4, 30 Opus claims, Opus judge): Haiku states 23 of 30 and all 26
  of its claims are true to the text ($0.023); Sonnet 24 of 30, 14 of 15 ($0.14); Opus $0.41. Haiku chosen;
  bulk run is G1.10b. Judge noise about 3 in 30.
- 2026-12-12 pull request 25 (G2.6, Fable 5.2): Reactome probe, 100 of the 1,917 reactions (seed 20261212).
  **27 stated in full, 73 with loss, 0 not at all;** 95 cite a paper. Lost: residue position (56), fragment
  range (18), candidate set members (12), participants with no outside id (19). Stoichiometry, compartment,
  complexes, catalysis and regulation need no core change. Route for G2.8: BioPAX, not the GO-CAM export
  (0 paper ids, 1,874 of 1,917 reactions, 1 of 12 regulations kept). Rule 4: one entity former, a protein form,
  would lift "in full" to 72; Dan's call under Blocked. `docs/g2-reactome-probe.md`.
- 2026-12-12 pull request 26 (C8, Opus 5.5): shared Lake artifact cache and `scripts/dev/lake.sh` (rule 6).
  A fresh worktree's full build: 4.5 seconds, nothing compiled (before: every worktree compiled its own
  copy, 30 to 60 minutes under the lock); a one-line leaf change 3.8 seconds. A core-file change still
  costs: `Evidence.lean` recompiled 72 modules in 63 minutes. One `lean` peaked at 20.8 GB, so one lock slot.
- 2026-12-12 pull request 30 (G2.9b, Opus 5.5): steps for the inborn errors without one. **Share 314 of 559
  (56.2 percent)**, up from 176. A gene with no experimental immune GO annotation takes its other experimental GO
  process annotations (221 rows gain a step; 215 proteins, 1,140 statements). Weaker meaning for those rows ("a process
  the gene acts in"); `iei_stated.tsv` `step_source` marks them. 76 rows still have no step; symptoms now cap (G2.9d).
- 2026-12-12 pull request 27 (G2.9, Opus 5.5): inborn errors of immunity as Lean rows
  (`BioLean/Lib/Immune/IEI*.lean`, `scripts/immunology/import_iei.py`). **Share 176 of 559 (31.5 percent)**: a
  broken step (G2.3's GO statements, reused) and an immune symptom (HPO phenotype.hpoa, PMID), each with a paper.
  Rule 4: the IUIS table has no papers or per-disease symptoms; HPO annotations do (Monarch's are the same). The
  join is the hard part: 421 rows match an OMIM disease by rule, 65 do not (G2.9c). Steps cap it: 297 rows have
  none (G2.9b). 101 of the 176 rest their symptoms on one paper (C2).
- 2026-12-12 pull request 24 (C9, Opus 5.5): main builds after PRs 19 to 21. **Main was broken**: PR 21's
  review-fix commit left two doc comments in a row in `BioLean/Lib/Immune/Cells.lean` (generator and file
  fixed). After the fix, at ac5110e: `lake build` 3,237 jobs, `lake build Diseases` 3,171 jobs, `uv run pytest`
  195 passed, 2 skipped. Modules unchanged since the main checkout's last build were replayed (lake checks
  input hashes), so the default build took seconds once it got the lock. PR 19 and PR 20 built cleanly.
- 2026-12-12 G1.15 (Fable 5.2, docs only): **use Kimball's *Biology*** (CC BY 3.0, one author, not
  OpenStax, no AI clause on its own site or on LibreTexts); by page titles 31 of 39 AQA topics in full, 8
  in part. OpenStax's notice dates from between 9 December 2023 and 24 February 2024 and its licence
  became CC BY-NC-SA on 19 March 2026, so the October 2026 *Concepts of Biology* claims were not made
  under terms that allowed it (question under Blocked). G1.10 now points at Kimball.
  `docs/g1-cc-by-textbooks.md`.
- 2026-12-12 pull request 23 (G3.1b, Opus 5.5): empty checklists filled by import. Symptoms from DisMech
  HPO-coded phenotypes (asthma 10, MS 22, TB 10); genes from Open Targets 26.09 genetic_association
  of 0.7 or more (type 1 diabetes 31, RA 72, MS 15, asthma 124, CAD 154). **9 of 10 large diseases now
  have all four checklists**; TB genes stay empty (no target reaches 0.7). MS is `EFO_0803536` in Open Targets.
  All 42 new symptom terms already appear by HPO id in the G3.3 skeletons, so no mapping file is needed.
- 2026-12-12 pull request 22 (G3.3, Fable 5.2 then Opus 5.5): `scripts/diseases/dismech_skeleton.py`
  turns a DisMech file into an unsigned Lean skeleton (`BioLean/Lib/Diseases/`, non-default `Diseases`
  lib; `data/diseases/skeletons.tsv`). **20 of 20 modules compile** (`lake build Diseases`, 3.4 GB peak).
  **184 of 290 steps (63 percent) need a local id**: 82 have no term, 102 several. 187 of 536 links cite
  no paper. Default `lake build` not finished locally: the out-of-memory killer took a `Stress/Attack2`
  module (Amyloid, Junkdna or Neurogenesis, about 12 GB each, untouched here) four times; C9 covers it.
- 2026-12-12 pull request 21 (G2.2, Opus 5.5): Cell Ontology immune cells in Lean
  (`BioLean/Lib/Immune/Cells.lean`, `data/immunology/cells_stated.tsv`). From CL axioms: lineage for 576 of
  576 cells, a marker for 349, a function for 113, all three for 64. CL axioms cite no papers, so the cells
  share with a paper is not measured: at most 64 (11.1 percent). See G2.12 (PR 29).
- 2026-12-12 pull request 20 (G2.3, Opus 5.5): human experimental GO immune annotations in Lean. Processes
  258 of 662 (39.0 percent) stated; genes 1,364 of 1,364 (true by construction). 89.5 percent of the 2,856
  statements rest on one paper (C2 moves these).
- 2026-12-12 pull request 19 (G3.5, Opus 5.5): `scripts/evidence/link_evidence.py`, one link in, Europe PMC
  search, quotes checked word for word, model marks, Lean out. Haiku as checker agrees with program 12 on 26
  of 32 quotes (kappa 0.59, $0.004 per sound quote). The search is the weak step: 3 sound quotes at $0.22
  each, 2-paper bar met on 1 of 3 links. The stricter checker prompt was tuned on those 32 quotes, so G3.6
  must test it on other links.
- 2026-12-12 pull request 17 (C4, Opus): `data/evidence/evidence_codes.tsv` and `biolean.evidence.lookup`.
  26 GO codes and 2,200 of 2,217 ECO terms mapped to our 13 kinds, from ECO's own GO-to-ECO file; Lean
  `Evidence` keeps the ECO code. ECO cannot tell in vivo from in vitro direct assays. G2.3 and G2.5 unblocked.
- 2026-12-12 pull request 18 (G1.13a2, Opus 5.5): **no-go; atomic facts are worse.** Section 3.1, 12
  heading rows, merge route run twice with atomic-fact prompts (`write_facts.py --atomic`). Haiku judge:
  run 1 states 58 of 73 hand-written facts (79.5 percent), run 2 60 (82.2), against 64 with the v1 prompts.
  Lists grew to 123 and 128 facts. 8 of 12 rows are over 1.5 times their hand-written count in each run.
  - Reverse: the hand-written list states 72 of 123 and 72 of 128 merged facts (41 percent before).
  - Off-row facts 0 to 4 a run (two readers); misses are mostly close calls on detail (2 or 3 really missing).
  - Noise: 14 facts stated in one run only; rescoring moves the total by 1 or 2. Cost $2.26.
  - Rule 5 result: no route reaches 90 percent. The v1 merge route at 88 percent plus the person check
    beats hand-writing; Dan's call is under Blocked. `docs/g1-judge.md`, last section.

- 2026-12-12 pull request 16 (G1.13a, Opus 5.5): **no-go for bulk fact-writing.** Section 3.1, 12
  heading rows, models writing blind. Score against the 73 hand-written facts, Haiku judge:
  - Sonnet writes, Opus prunes: 63 (86.3 percent), 83 facts, at most 8 a row, $0.75.
  - Best route, Sonnet and Opus write, Opus merges: 64 (87.7 percent), $1.12. With half of 3.1 as
    examples: 65 (89.0 percent). Bar 90. Opus as judge is stricter: 59.
  - My own check of the merge's 9 misses: 4 real, 5 close calls on exact detail.
  - Model facts are about 23 words against 18, so 2 or 3 statements in one fact. 1 to 4 facts a
    list are off the row; none clearly past A-level.
  - The copy test caught 1 of 691 facts. Trial cost $4.40.
  - Rule 5 result: no route is good enough yet; next is G1.13a2. Lists, prompts and scores are in
    `data/alevel/trials/`.

- 2026-12-12 G1.14 (Opus 5.5, docs only): **not run; OpenStax may not be fed to models.** Biology 2e
  is CC BY-NC-SA 4.0, not CC BY, and its preface forbids ingestion by language models without written
  permission, so no row was matched or scored. G1.13a keeps the Sonnet-writes, Opus-prunes route with
  no textbook. Question for Dan under Blocked. `docs/g1-openstax-check.md`.

- 2026-12-12 pull request 15 (G1.13, Fable 5.2): **121 of the 301 AQA knowledge rows are headings**
  (rule in `scripts/coverage/facts.py`, checked by hand). `data/alevel/required_facts.tsv` pins the
  content for section 3.1: 12 rows, 73 facts, our own words; the copy test reads it. The judge marks
  each fact and a row is "yes" only when every fact is stated; plain rows keep their verdicts. G1
  stays 0; in part 56 to 54. Controls with a known answer: Haiku and Opus 12 of 12. Sections 3.2 to
  3.8 (109 rows) are G1.13a to h.

- 2026-12-11 pull request 14 (G1.2): `scripts/coverage/g1.py` prints **G1 = 0 percent** (0 of 301 AQA
  knowledge rows said whole; 56 in part); the read-back judge turns the keyword baseline's 53
  "covered" rows into 37 in part and 16 not at all. Rule 5 sample: Haiku agrees with Opus on 45 of 50
  rows ($0.04 against $0.97 for the 50), Sonnet on 39 ($0.46); Haiku kept; positive control 48 of 50.
  About a third of row paraphrases are topic headings (task G1.13). `docs/g1-judge.md`.

- 2026-12-12 pull request 13 (G3.2, Neon): `scripts/coverage/g3.py`. Parkinson's: symptoms 3.2 percent
  (4 of 124 common HPO terms), genes 0 of 15, treatments 0 of 29, steps 15.8 percent (6 of 38); lowest 0.
  G3: 0 of 10 large, 0 of 100 small at 90 percent. Only effect claims count; transported derivations do not.
- 2026-12-11 pull request 10 (G2.1, Opus 5.5): `data/immunology/`, five pinned lists and a manifest,
  `scripts/immunology/build_lists.py` regenerates them. Cells 576, processes 662, genes 1,364 (859
  inside the 662 processes; the rest via regulation terms, GO's regulates closure), reactions 1,917
  (119 cite no PMID), inborn errors 559 (IUIS 2024, 498 genes). Sixth list: not worth adding yet
  (README there). Rule 4: all five imported, none by hand.
- 2026-12-11 pull request 12 (G1.1): `data/alevel/spec.tsv`, 713 rows (405 AQA 7402, 308 OCR A),
  ids and our own paraphrases only; exact wording kept local with a SHA-256 per row and a test
  against copying. Baseline: AQA knowledge rows 17.6 percent covered by compiled claims (53 of 301);
  all OpenStax claims would reach 29.2 percent; 83.3 percent agreement on a 30-row hand check.

- 2026-12-11 pull request 11 (G3.1, Neon): `data/diseases/`, 10 large and 100 small diseases with MONDO ids;
  four imported checklists per large disease. Treatments and steps 10 of 10; symptoms 7 of 10 (HPO
  lacks asthma, MS, TB); genes 4 of 10 (Mendelian sources only). Gaps go to G3.1b. Two mis-cited
  ChEMBL rows excluded. G3.2 is now unblocked.
- 2026-12-11 **S2.** [Surveyed 18 sources](docs/research/sources-2026-12.md). SIGNOR and HPO offer the quickest PMID-backed imports.
- 2026-12-11 S1 (Fable, straight to main): `docs/plan-2026-12-goals.md`. One library counted three
  ways; import names and curated facts, spend agents on causal links and checked quotes; measures
  proposed for G1 to G3; nine core changes ranked; 34 new tasks seeded above. Rule 4 answer: the
  relations the goals need are already in our RO import, so no new relation is needed yet.
- 2026-12-09 pull request 9: evidence de-duplication keys on PMID and polarity.
- 2026-12-09 pull request 8: read-outs beside a derivation's opinion.
- 2026-12-09 pull requests 6 and 7: Parkinson's quote check and chain derived on the core.

## Bugs to fix

None open. The evidence de-duplication bug (a paper that both supports and refutes lost its second
item) was fixed 2026-12-09; see CHANGELOG.
