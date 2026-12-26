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
3. **Finish:** take your task out of **In progress** and add `done.d/<today>-<task id>.md` holding one bullet,
   `- <today> pull request N (<task id>, <model>): <one line on what it found>` (the done-log, C19; read it with
   `uv run scripts/dev/changelog.py --done -d 7`). Add the next steps you discovered to **Ready** (or **Blocked on Dan** if only Dan
   can decide). If you stop part-way, leave a **Next step:** line under your task saying exactly
   where you stopped.
4. **Step out before grinding.** Before any tedious task (annotating papers, mapping terms by hand),
   ask: can we import this (Monarch, DisMech, Reactome, GO-CAM, SIGNOR, IEDB, ImmPort, HPO,
   MONDO, CL)? Would one new ontology term or relation remove the need? Record the answer here.
5. **Model choice.** Deep design or research: Fable, Carbon or Astra. Code: Opus or Sol (Neon when
   Sol is out of usage). Tedious bulk work: Hydrogen, Terra, Sonnet or Haiku, after a small
   validation sample shows the cheap model is good enough. Record the sample result here.
   **Codex account (Dan, 2026-12-24):** every Codex model here (Sol, Astra, Terra, Luna) runs on **Codex (Personal)**,
   `providerInstanceId: "codex_2"`. Never use `codex` (Codex (Work)), even when Personal has run out.
   **Reviews (Dan, 2026-12-24; replaces the sol-loop skill's three Sol rounds here):** round 1 **Sol**, round 2 **Neon**
   (`gemini-4-neon`, provider `antigravity`), round 3 **Sol**, then **Carbon** once at the end as in the skill. Give each
   round the findings so far (Carbon gets none). Stop early on nits only, as in the skill, and go straight to Carbon. At
   most 2 Sol calls: no Sol check after Carbon's fixes, re-run the tests instead. No extensions unless Dan asks.
   If a Sol child still says "starting" after 5 minutes, Codex is out of credits;
   cancel it and get the review from Carbon (gemini-4-carbon) or Opus. Don't wait on it (2026-12-23: three
   agents stalled 20-30 min this way).
6. **One Lean build at a time on this machine; run every lake command as `scripts/dev/lake.sh`**
   (e.g. `scripts/dev/lake.sh build`, `scripts/dev/lake.sh env lean F.lean`). A single `lean` process
   can take 7 to 21 GB (20.8 GB measured on `Attack2.Neurogenesis`, C8; 6.2 GB since C16), and parallel builds have
   killed agents three times (out of memory), so the script waits for `/tmp/biolean-lake.lock`. It
   also links main's `.lake/packages` into a new worktree and turns on Lake's shared artifact cache,
   so a new worktree compiles only the modules its change touches (and what imports them); modules
   any checkout has built are hard-linked in. A change to a core file is still slow: editing
   `Evidence.lean` took 9 min 37 s to rebuild (C11b), so prove such changes once. For the program 11 and 11b
   studies, run `scripts/dev/lake.sh attack2` (not `build Attack2`) when you touch them, `Proto.AttackRules`, or
   what they import: it builds their imports, then each Attack2 module in its own lake call, because Lake runs
   independent modules side by side and Neurogenesis (19 GB) beside two others nearly filled memory (01b-E17, C15).
7. Findings go in a new file `changelog.d/<today>-<task id>.md`, starting `## <today> (<task id>: <headline>)`; never
   edit `CHANGELOG.md` (a pointer) or another task's fragment. Direction in `ROADMAP.md`; code debt in `QUALITY.md`.
8. **G3 figures are generated.** After any change that moves a G3 figure, run
   `uv run python scripts/coverage/g3.py --write-figures` and commit `docs/g3-figures.md`; never hand-edit that file
   or the Goals G3 row (`tests/test_g3_figures.py` fails if the file is stale). On a merge conflict in it, take
   either side and regenerate (C27).

## Goals (Dan, 2026-12-11)

Each goal needs a measure that a script can compute. The measures below are proposed in
`docs/plan-2026-12-goals.md` section 2 (task S1); Dan confirms them under "Blocked on Dan".
`scripts/coverage/g1.py` and `g3.py` print G1 and G3; C5 joins them into one report.

| id | goal | measure | now |
|---|---|---|---|
| G1 | Formalise 90 percent of A-level biology in Lean | share of AQA 7402 knowledge rows (`data/alevel/spec.tsv`) whose claims all compile and, read back in English, say the whole row. OCR A and 200 mark-scheme points are checks we do not tune to | 98.3 percent: 296 of 301 AQA knowledge rows said whole by their compiled claims read back in English; 4 in part, 1 not at all, none without a claim since G1.9i-j (98.7 before: 14 comparisons hedged at both ends rejudged, and 3.6.2.2-3 split, Opus in part on a hedge already there, `docs/g1-judge.md`, "G1.9i-j"; 98.3 before G1.9l-a) (`scripts/coverage/g1.py`, Haiku judge, each row the vote of 3 draws since G1.12f; the rows whose draws split on whole, 25 now (27 before G1.9i-g, 18 at G1.12h), take one Opus draw since G1.12h, `docs/g1-judge.md`). Every heading row is pinned since G1.13f, h (121 rows, 780 facts); the claims state 765 of them. 4,945 claims on 2,850 terms, 2,159 local (3 claims since G1.9i-c: small cells have a large ratio, and in most cases small organisms do and large organisms have a small one, so 3.3.1-1 was whole on 3 of 3 Haiku draws; since G1.9i-f, which hedged 3.3.2-1's single-celled-organism claims (a giant single cell such as Valonia has a small ratio; giant cells may not have a short diffusion distance) and moved the cell comparison to small cells, 3.3.1-1 and 3.3.2-1 are each whole on 1 of 3, both whole by the Opus tie-break; since G1.9i-g, which hedged the second end of 3 size comparisons and put 3.3.1-3's on animals, 3.3.1-1, -2 and -3 are whole on 3 of 3; the rank chain of 3.4.5-3 on local taxa since G1.9j-a, TAXRANK dropped, whole on 3 of 3 draws; a rivalry since G1.9l-a: DNA and protein as rival carriers of genetic information, 3.1.5.1-6 whole on 3 of 3 draws; 5 revisions, a claim that states what scientists once held and what replaced it, since G1.9l: 3.1.4.2-6 whole on 3 of 3 draws, 98.0 percent before; 2 claims and a local genus taxon in G1.9j: 3.4 now says a species, not the rank, is a taxon), no claim has evidence yet (2 equations since G1.9i, PR 266: 3.5.3-5 and 3.5.3-7 whole on 3 of 3 draws, G1 unchanged; G1.9i-a adds products and quotients and 4 equations for 3.3.1-1, whole by the Opus tie-break, Haiku 1 of 3, 3 of 3 in G1.9i-c; 97.7 percent before). Of the 5 rows not whole: 3.2.1.1-1 (hedged claims for Haiku, G1.13v; Opus whole), 3.6.2.2-3 ("usually needs no summation" against "always", G1.9i-j), 3.3.2-9 and -10 (method, G1.13l) and 3.8.2.3-1 ("in some cases" against "often", G1.13q-a); Opus calls 3.8.2.3-1 whole. 98.0 percent before G1.13v (PR 206), which re-grounded 3 retired terms and judged 3 rows again; 96.7 percent before G1.13t, u (PR 200), which stated the facts the closure rebuild lost; 98.0 percent before G1.13s; 97.7 percent before G1.13p; 97.0 percent before G1.13n, o; 95.7 percent before G1.4c (PR 133); 86.0 percent before G1.13f, h; 76.1 before G1.13k; 64.8 before G1.13j; 67.1 before G1.13d, e, g and 69.8 before G1.13b, c. Before G1.4: 0.3 percent |
| G2 | Capture 90 percent of human immunology, with evidence, in a formal model | the lowest of five shares, each stated in Lean with a paper: immune cells (CL, 576), processes (GO, 662), genes (GO annotation, 1,364), reactions (Reactome, 1,917), inborn errors (IUIS, 559); lists in `data/immunology/` | 51.2 percent, set by cells since G2.19a, b (PR 183; 50.2 before G2.17e batch 10; 49.0 before G2.17e batch 9; 47.6 before G2.17e batch 8; 47.2 before G2.18b-next; 46.2 before G2.18b round 4; 46.0 before G2.17m, PR 407; 45.8 before G2.17k, PR 357; 45.3 before G2.16f round 2, PR 264; 44.6 before G2.18c lymphocyte and G2.18b round 3, PR 201; 44.4 before G2.18d batch 3 reviews, PR 196; 43.8 before G2.18b reviews round, PR 194; 42.7 before G2.18d batch 2 reviews and batch 3, PR 190; 42.2 before G2.18c phrase search, PR 189; 40.1 before G2.18d reviews round and batch 2, PR 187; 39.0 before G2.19a, b, set by processes since G2.18b batch 2, PR 180): cells 295 of 576 (51.2; 236 without mouse evidence; 232 before G2.17e batch 10; 227 before G2.17e batch 9; 221 before G2.17e batch 8; 219 before G2.19f batch 7; 217 before G2.18b-next; 213 before G2.18b round 4; 212 before G2.17m, PR 407, unchanged by G2.17k, PR 357; 211 before G2.19f batch 3, PR 283; 210 before G2.19f batch 2, PR 273; 209 before G2.19f batch 1, PR 231; 289 before G2.17e batch 10; 282 before G2.17e batch 9; 274 before G2.17e batch 8; 272 before G2.18b-next; 266 before G2.18b round 4; 265 before G2.17m, PR 407; 264 before G2.17k, PR 357; 261 before G2.16f round 2, PR 264; 257 before G2.18c lymphocyte and G2.18b round 3, PR 201; 256 before G2.18d batch 3 reviews, PR 196; 252 before G2.18b reviews round, PR 194; unchanged by G2.18c marker round 2, PR 193; 246 before G2.18d batch 2 reviews and batch 3, PR 190; 243 before G2.18c phrase search, PR 189; 231 before G2.18d reviews round and batch 2, PR 187; 217 before G2.18b batch 2; 207 before G2.18d batch 1, PR 179; 191 before G2.18b batch 1, PR 175; unchanged by G2.18c reviews, PR 174; 189 before G2.18a, PR 169; 188 before G2.17e batch 7, PR 165; 185 before G2.17e batch 6, PR 160; 183 before G2.16f; 175 before G2.17e batch 5, PR 150; 162 before G2.17e batch 4, PR 144; 148 before PR 134; 131 before PR 123; 116 before PR 120), processes 447 of 662 (67.5; 444 before G2.19f batch 9; 434 before G2.19f batch 8; 415 before G2.19f batch 7; 405 before G2.19f batch 6; 387 before G2.19f batch 5; 384 before G2.19g-a; 364 before G2.19g, PR 288; 360 before G2.19f-a, PR 284; 354 before G2.19f batch 3, PR 283; 336 before G2.19f batch 2, PR 273; 314 before G2.19f batch 1, PR 231; 313 before G2.18d batch 3, PR 190; 311 before G2.18d's cell functions, PR 187; 290 after G2.19a, which counts the cells, Reactome and GO-CAM libraries' statements; 258 before, human experimental GO lines only), genes 1,364 of 1,364 (by construction), reactions 1,894 of 1,917 (98.8; 1,779 in full since G2.8h, PR 234, 246 of them through a class; 1,677 after G2.8b; 1,573 after G2.8c, 1,399 after G2.8f, 505 before), inborn errors 510 of 559 (91.2; 509 before G2.13e, IL1R1 CRMO3 on its own subtype's papers; 510 before G2.9k, CTC1's DC/TBD-wide immunodeficiency dropped; 508 before G2.9l-a, hand seeds for C9 and RANBP2; 502 before G2.9l, second terms for G2.9f's empty rows; 501 before G2.9h-b last 4, RHOG; 489 before G2.9h-b batch 3, PR 286; 476 before G2.9h-b batch 2, PR 275; 466 before G2.9h batch 1, PR 271). PRs 29 to 35, 39, 43, 48, 49, 51, 52, 54, 55, 57, 66, 71, 72, 78, 83, 84, 86, 95, 97, 105, 120, 123, 134, 144, 150, 157, 160, 165, 169, 174, 175, 179, 180, 183, 187, 189, 190, 193, 194, 196, 201, 264, 271, 273, 275, 283, 284, 286 and 288 |
| G3 | Model 10 diseases on the scale of Parkinson's to 90 percent coverage, and 100 smaller diseases | per disease, the lowest share of four outside checklists (symptoms, genes, treatments, steps) joined to the model by links with 2 sound quotes each (1 for small diseases); G3 counts diseases at 90 or more | 0 of 10 large, 5 of 100 small (cystinosis, G3.15z-c; atypical HUS, G3.12k; sickle cell, G3.12n; cystic fibrosis, G3.12r-s; malaria, G3.32-n). Per-disease figures (lowest share, each checklist, which sets the floor) are generated into `docs/g3-figures.md` by `g3.py --write-figures` (C27); their history to C27 is in `docs/g3-history.md` |

## In progress
## Ready
- **G2.17e batch 11: the pinned cells phrase search has not reached** (bulk, about an hour; from G2.17e batch 10).
  Batches 8 to 10 phrase-searched 59 cells and gained 21. Left with a pin and a definition paper (so a function quote
  alone counts them), each searched once in batch 10 with nothing an act names: mature CD8α+ CD11b− DC (34882757
  "may play important roles in antigen presentation", hedged; Haiku), fraction C (sentences say "Fraction B/C" or use
  it as a time marker, "when Igh V(D)J recombination is completed"; Haiku), IgD− memory B, Bm2, CXCR3− CCR6− CD4 and
  CD8 T cells (gate labels "Th2 (CXCR3−CCR6−)" only), the CD11c-low pDC states, CD8α-low Langerhans cells, immature
  mouse DC subsets, CD25+ CD27+ immature γδ T, CD34+ CD56+ CD117+ ILC precursor, preBCR− large pre-B-II (papers'
  large pre-B cells are pre-BCR+). Try second phrases (e.g. "Fr. C" with "VH-DJH"; "IgD−CD27+" with "IgG secretion";
  "CD8α+ DCs" with "mature" and "cross-present") before dropping them. The eosinophilic and basophilic myelocytes need
  sentences naming their own lineage (43176625's "myelocytes proliferate" is about neutrophil precursors). Drop Gr1+ CD43+ monocyte (2 searches,
  no sentence names Gr-1 and CD43 on monocytes) and DX5− NK1.1+ NK (only liver CD49a+ DX5− trNK gates; 38026197 says
  NK1.1+ DX5− cells "do not exhibit cytolytic effector functions").
- **G2.17e batch 10 follow-up: fix the iNKT stage pins** (small; from G2.17e batch 10). CL numbers the thymic iNKT
  stages one behind the papers: CL's stage I (CD24-high) is the papers' stage 0, stage II their stage 1, stage III
  (CD44+ NK1.1−) their stage 2 (Opus, batch 10). Batch 4's rows pin IL-4 for stage I and IFN-γ for stage III from the
  papers' numbering; replace them (stage III: IL-4 and IL-17, the papers' stage 2; batch 10's stage III row is already on
  stage 2) and check that no counted quote
  names the wrong stage (stage II's 30013556 is right).
- **G3.17j-against Record the papers against the IGF1R join and decide whether IGF1R still counts** (small, paid
  check about $1; from G3.17j-whole-body). The 5 IGF1R chains are cut (`no_chains` on `G-IGF1R`), but the join
  `IGF1R lowers insulin receptor signalling` still shows 0 papers against and the gene still counts (34 of 243). Put
  the against quotes found in `docs/g3-joins.md` "G3.17j-whole-body" through `link_evidence.py check` (hepatic IGF1R
  deletion raises hepatic glucose output `40115165`; teprotumumab hyperglycemia `41767371`; Igf1r+/- rats and mice
  `41402425`), record the ones that pass as against, then decide: keep the join as a cell-level claim, or drop IGF1R
  (genes 34 -> 33) because its whole-body effect runs the other way.
- **G2.19f batch 10: g2.19f9-reviews for batch 9's 8 short processes** (small, ~30 min; from G2.19f batch 9).
  `block-reviews --block "G2.19f batch 9"` (add the block to `REVIEW_BLOCKS` and the round to `ROUNDS`, as batch 9 did
  for batch 8): 5 misses (`type IIb hypersensitivity`, MHC class Ib exogenous and endogenous TAP-independent, peptide
  assembly with MHC class Ib, MHC class I via endolysosomal pathway), 2 mouse-only (`tolerance induction in urogenital
  tract`, `somatic diversification of immune receptors by N region addition`) and 1 fish-only (`adaptive immune effector
  response involving T cells and B lineage cells`). Batch 9 was the last of the clean human group-9 processes with a G2
  cell; after this, the processes route f is the seeds task and G2.19g-b (cell-making processes).
  `changelog.d/2026-12-26-G2.19f-batch-9.md`.
- **G2.19f-seeds: phrase-search seeds for the 26 processes two rounds missed** (medium, later; from G2.19f batches 7,
  8, 9). `positive`/`negative extrathymic T cell selection`, `mucosal lymphocyte homeostasis`, `adaptive immune effector
  response`, `toll-like receptor 1 signaling pathway` have no sound quote after batch 6 and `g2.19f6-reviews`; batch 7's
  `central B cell anergy`, `central B cell positive selection` (needs a bone-marrow site), `peripheral B cell positive
  selection`, `somatic diversification of immunoglobulin genes by N region addition`, `type III hypersensitivity` none
  after batch 7 and `g2.19f7-reviews` (G2.19f batch 8); batch 8's `B-1b B cell differentiation` (mouse only),
  `tolerance induction in Peyer's patch` (a `g2.19f8-reviews` quote recovered it, then a batch-9 lead read rejected the
  quote: Tregs generated "during inflammation", not tolerance),
  `alpha-beta intraepithelial T cell differentiation`, NALT and MALT tolerance induction, `lipid antigen assembly with
  MHC class Ib protein complex`, `lipid antigen transport`, antigen processing following pinocytosis and following
  receptor mediated endocytosis, PRR-mediated uptake, proteasomal, ER, cytosolic and endosomal proteolysis associated
  with antigen processing, `somatic diversification of immune receptors via alternate splicing`, `central tolerance
  induction to nonself antigen` none after batch 8 and `g2.19f8-reviews` (G2.19f batch 9). Seed each with papers whose
  full text names the cell and the process (Europe PMC phrase search) and run seeds-only, as G2.17k. The proteolysis
  variants are narrow mechanism terms: a sentence naming the compartment (ER, endosome, proteasome) and the presenting
  cell is needed; consider whether a non-immune paper on the mechanism plus a cell may do.
- **G3.44-pd-a-note BST1's gut angle is searched out; CD157/BST1 intestinal inflammation needs non-open-access**
  (note, tiny, later; from G3.44-pd-a). BST1 (CD157) was placed by hand on step 17 (Intestinal Inflammation,
  effect raises) and searched (Opus searcher/extractor/checker, 4 queries, 24 PMC papers): **0 quotes, does not
  join.** No sentence names a BST1/CD157 change together with intestinal inflammation. Kept as a placed-but-unjoined
  link (`G-BST1`, like GAK). Do not repeat the four searches in `docs/g3-joins.md`, "G3.44-pd-a"; the one route left
  is a CD157/BST1 gut manipulation in a non-open-access full text (abstracts only in the search). Genes stay 28 of
  39; no figure moves. BST1 is back among G3.17u's genes with no modellable Parkinson's mechanism (Blocked on Dan).
- **G3.31-a-b-a-ctx-a-a-a-a CTX: pes cavus and distal amyotrophy need a CTX or general neuropathy sentence** (tiny,
  later; from G3.31-a-b-a-ctx-a-a-a). Both joined only on sentences about other diseases (CMT, diabetic neuropathy,
  Smith-Magenis, CoPAN), so they drop under the G3.15s line (Blocked on Dan): 34 of 67 now, 32 under that line. A general
  review sentence ("neuropathy causes pes cavus") would keep them. `docs/g3-joins.md`, "G3.31-a-b-a-ctx-a-a-a".
- **G3.31-a-b-a-ctx-a-a-a-b-a CTX: learning disability and developmental delay need a sentence that gives them a
  cause** (tiny, later; from G3.31-a-b-a-ctx-a-a-a-b). Two Europe PMC searches (366 open-access papers, 550 abstracts)
  found no CTX sentence giving learning disability a cause, and for developmental delay only 37239101's "cognitive and
  motor developmental disorders", turned down on D5. If one turns up, a hand link off "Cholestanol and bile alcohol
  accumulation" (as intellectual disability's) is the route. `docs/g3-joins.md`, "G3.31-a-b-a-ctx-a-a-a-b".
- **C-step-out-hpoa-a-a NF1: GeneReviews chapters are read as abstracts only** (note, tiny, optional; from
  C-step-out-hpoa-a). Orphanet's NF1 GeneReviews seed (20301288) gave 0 quotes on 10 links because the chapter is on
  NCBI Bookshelf (NBK1109), not PMC, so `link_evidence.py` reads its abstract (a feature list). A Bookshelf full-text
  reader would let every GeneReviews seed be read whole (they are most of Orphanet's sources); worth it only if a
  chapter's body is known to hold causal sentences. Do not seed NF1's other Orphanet papers: cohorts and case reports,
  5 of 7 abstract-only. `changelog.d/2026-12-24-C-step-out-hpoa-a.md`.
- **G3.17g-a-next-2-ms-genes-c-next-b-a-a Reground Gaucher's Spasticity and Rett's Loss of Spoken Language at their own
  HPO terms** (tiny, needs a person's call; from G3.17g-a-next-2-ms-genes-c-next-b-a). Narrowing the checker to the
  Lean terms cost Gaucher gait disturbance and flexion contracture (75 -> 73 of 147) and Rett absent speech and hand
  wringing (27 -> 25 of 46). DisMech names the steps Spasticity and Loss of Spoken Language, and the checklists hold
  spasticity (HP:0001257) and loss of acquired spoken language (HP:6001483), but the skeleton grounds them at
  progressive spasticity (HP:0002191) and absent speech (HP:0001344). Regrounding (as `data/diseases/step_terms.tsv`,
  G3.4b) would let the old quotes stand under the step's own name; then reset `target`/`meaning` and recheck. Same
  question for Huntington's Developmental Regression and Delay (grounded at regression; all 6 papers say delay).
- **G3.12w-g-b-a Cerebrotendinous xanthomatosis: a CTX spinal cord autopsy sentence for axonopathy -> spasticity** (tiny,
  later; from G3.12w-g-b). Two open-access full-text searches found no CTX sentence tying axon or corticospinal
  degeneration to spasticity; step 10's link out rests on hereditary spastic paraplegia sentences only. Untried: the
  non-open-access spinal xanthomatosis and CTX autopsy reports (abstracts only). No figure moves. `docs/g3-joins.md`,
  "G3.12w-g-a and G3.12w-g-b".
- **G3.43-c-a-d-c-a-a NF1: brain imaging abnormality has no causal sentence; one route left** (note, tiny, later; from
  G3.43-c-a-d-c-a). One NF1 T2-hyperintensity search (493 sentences in 97 papers) says what the lesions are
  (intramyelinic vacuolation or oedema) and that their cause is unclear, never that NF1 loss makes them, so no
  `HAND_NODE` was built. The one untried route is animal-model sentences (Nf1 mouse or NF1+/ex42del minipig, 32193437,
  "mimics ... unidentified bright objects") for step 1 -> T2 hyperintensities; the node -> sign link would still be a
  naming, not a cause. Drop unless a model paper says the mutation produces the lesions.
  `changelog.d/2026-12-24-G3.43-c-a-d-c-b.md`.
- **G3.21a-d-i-t-a-e-note CAD FOXC1 is a dead end; LIPA is already covered** (note; from G3.21a-d-i-t-a-e). FOXC1's only
  GO route to a CAD plaque step is collagen/ECM organization, and a 394-paper search found FOXC1 ECM results only in
  cornea, valve, cartilage, keloid and tumour, never the arterial wall; it does not join. LIPA was already covered by
  its hypercholesterolemia link, so its (correct) foam-cell join moved no figure. The mouse-ortholog candidate table in
  G3.21a-d-i-t-a listing LIPA/FOXC1 for CAD is now worked out. `docs/g3-joins.md`, "G3.21a-d-i-t-a-e".
- **G3.43-c-a-d-a-a NF1: lower limb muscle weakness and paresthesia, a second paper** (tiny, later; from
  G3.43-c-a-d-a). Both join on one paper (35140902, 28867317). Four searches found no other sentence naming a spinal
  neurofibroma with leg weakness or paresthesia; untried: non-open-access full texts, "radiculopathy" or "sensory
  deficit" wordings, and the selumetinib spinal neurofibroma trial reports (37328781 cites one). `docs/g3-joins.md`,
  "G3.43-c-a-d-a".
- **G2.18b-next-a The 8 cells that still lack only a marker: stop searching, wait on G2.18e** (note; from G2.18b-next).
  Round 5 gained cycling DC (TUBA1B, STMN1) and cycling gamma-delta T (TOP2A). Left: peripheral blood lymphocyte (its
  S1PR1 quote says "low levels", a comparison; needs a plain positive sentence, e.g. CD45 or S1PR1 without a contrast), short lived plasma cell (CD19 barred by D9, plasma cell's HuBMAP marker; HLA-DR rejected, plasma cell is MHC
  II-negative; the one lead is a CD45/PTPRC sentence, 41680132, whose open text gave no quote), cycling mononuclear
  phagocyte (only "proliferating myeloid cells" sentences; needs "cycling MNPs (MKI67+ ...)" in a human atlas), hepatic
  pit cell (rat only), mesangial phagocyte, GALT macrophage, DN4 thymocyte, CD103-positive DC. Searches and queries in
  `changelog.d/2026-12-23-G2.18b-next.md`; do not repeat them. Dan's place-or-state call (G2.18e) is the route.
- **G3.43-b-a-b-b-a CGD: the 15 unjoined placed signs and 3 unjoined abscess links, parked** (note; from
  G3.43-b-a-b-b). Pleural effusion, the node, ear, sinus, tonsil, aphthous, growth and rectal signs, and brain abscess,
  perianal abscess and septic arthritis were searched again: lists, frequencies, organisms (Aspergillus) or other
  diseases, never the killing defect as the cause. Do not repeat the searches listed in `docs/g3-joins.md`,
  "G3.43-b-a-b-b"; reopen only with a new route (a CGD review on why the sites get infected).
- **G3.43-b-a-b-b-b g3: a mapping row that holds for some gene forms only** (tiny, code, optional; from
  G3.43-b-a-b-b). Absent cytochrome b(-245) maps to CGD step 1 but is true only of the CYBB and CYBA forms, while
  `step_symptom_reached` counts the step reached by any joined gene. An optional `genes` column on mapping rows would
  make the row ask for one of those genes' joins. Moves no figure today (all 6 genes join).
- **G3.30a-friedreich-next-c Friedreich ataxia: pes cavus off muscle weakness** (tiny, low value; from
  G3.30a-friedreich-next-b). Muscle weakness now joins off corticospinal tract degeneration, so a link muscle weakness
  -> pes cavus would chain. It needs a sentence naming weakness as the cause of pes cavus itself, not "foot
  deformities" (D5); the one found is about familial hypobetalipoproteinemia (38710625). The timing objection
  stands: Friedreich weakness comes late (41447358, 35911978), pes cavus early (38751907). Likely leave it.
  `docs/g3-joins.md`, "G3.30a-friedreich-next-b".
- **G3.30a-alpha-mannosidosis-next-b-a-a Alpha-mannosidosis: a second general sentence for nystagmus off cerebellar
  atrophy** (tiny, optional, low yield; from G3.30a-alpha-mannosidosis-next-b-a). Under the G3.15s line nystagmus rests on
  one scoping-review sentence (42805613, causes of acquired nystagmus; Haiku said no). Three nystagmus searches (six queries) found no other; a
  textbook-style or vestibulocerebellum sentence ("loss of floccular Purkinje cells causes nystagmus") may exist outside
  open access. Do not repeat the searches in `docs/g3-joins.md`, "G3.30a-alpha-mannosidosis-next-b-a".
- **G3.21a-d-i-t-e-b-a-a-a-a-a Alzheimer's: CASS4 and TSPAN14, rerun the searches in March 2027** (tiny, later; from
  G3.21a-d-i-t-e-b-a-a-a-a). Both one paper short; the 2026-12-23 searches found no citer and no new primary. Rerun the
  4 searches in `docs/g3-joins.md`, "G3.21a-d-i-t-e-b-a-a-a-a" (two `CITES:` and two dated gene searches, from
  2026-12-23). Only a study that changes CASS4 and measures amyloid-beta, or changes TSPAN14 in microglia and measures
  cytokines, counts. Genes 35 -> 36 of 51 per join.
- **G3.42-b-a-a Duchenne: a Duchenne or general sentence for hypotonia** (tiny, optional; from G3.42-b-a). Hypotonia
  joins on one Pompe sentence (28624186, muscle wasting "resulting in hypotonia"), so the G3.15s line drops it (36 of
  39). Hyporeflexia and hamstring contractures: searched twice (G3.42-b, G3.42-b-a), only listed, never caused; stop.
  Steps (17 of 19) set the floor and wait on G3.42-c-a. `docs/g3-joins.md`, "G3.42-b-a".
- **G3.17h-a-next-2-genes-b-a-a T1D genes GATA3/FTO: rerun the two leads in 2027** (tiny, later; from
  G3.17h-a-next-2-genes-b-a, this PR). All three one-short genes stayed one paper short, so genes hold at 13 of 31
  (T1D's floor). The only live leads: FTO — a `CITES:39744389_MED` recheck once an on-target islet-enterovirus citer
  appears (the one 2026 citer, 41019992, is an off-islet m6A/virus review); GATA3 — a human read of `30780005` (its
  abstract names GATA3 only as an IL-33-induced Treg marker, so unlikely), or a true NOD GATA3-Treg perturbation
  primary (none in open PMC; general Gata3-Treg-deletion papers are off-model). SIRPG is spent (human-only, contested).
  `39925809` is now a tested-unsound seed on G-GATA3. `docs/g3-joins.md`, "G3.17h-a-next-2-genes-b". Separately
  (CodeRabbit): a hedged-hypothesis quote renders as `.review` (belief 3/5) with no way to mark it `.hypothesis` (0) —
  same shape as `bug-study-type-other-a` / `G3.21a-d-i-t-d-a-c-a`.
- **G3.30a-gaucher-next-g Gaucher: re-place fetal growth restriction** (small, optional; from G3.30a-gaucher-next-e).
  The hand placement off hydrops fetalis (G3.12m) has no causal sentence: 108 papers list the two together, never
  one causing the other. Look for a perinatal-lethal Gaucher paper that names a cause of the growth restriction,
  or a shared step to place it under; otherwise leave it.
- **G3.30a-hemophilia-next-e `other_disease_quotes.py` misses some factor VIII phrasings** (tiny, optional; from
  G3.30a-hemophilia-next-d, Gemini Carbon C3, C4). `_FVIII_DEFICIENCY` misses "factor VIII (FVIII) deficiency" and
  "deficiency of coagulation factor VIII", and blanking "hemophilia B" drops the shared noun in "hemophilia B and A".
  None occurs in the 13 hemophilia A joining quotes today, so no verdict moves; do it only when one does.
- **G3.21a-d-i-t-d-c-d-a-a-a-b Achondroplasia: the rest wait on rulings or are spent** (note, no task). Knee and hip
  hypermobility wait on the FGFR3 D5 question (Blocked on Dan); abnormal midface morphology on D5 (b); generalized
  hypermobility doubtful even on yes. Radial and ulnar bowing, narrow sciatic notch, lumbar kyphosis in infancy,
  parietal bossing (off hydrocephalus too, G3.15z-d), severe platyspondyly, megalencephaly: searched and empty,
  stop. Polyhydramnios and premature rupture of membranes joined in G3.15z-d (51 of 63), off the floppy infant. Malar flattening: placed, needs a
  sentence where the small midface causes flat cheekbones as a result. G3.D5-count should count these.
- **G3.30a-ald-next-d Adrenoleukodystrophy: an ALD sentence for hypogonadism off gonadal dysfunction** (tiny, optional;
  from G3.30a-ald-next-c). Hypogonadism joins on 3 papers, none about ALD (cisplatin, cancer therapy, one general
  review), so under the G3.15s line it hangs on one general sentence (40747477). The X-ALD sentence found, 41480351
  ("hypogonadism ... likely due to VLCFA toxicity on testicular Sertoli and Leydig cells"), names VLCFA, not gonadal
  dysfunction, as the cause. A sentence search of ALD or AMN papers naming testicular or Leydig failure (or "primary
  testicular" dysfunction) giving hypogonadism may give one. Bare "hypogonadism" only: primary or hypergonadotropic
  hypogonadism is a narrower term (D5). Male hypogonadism (HP:0000026) is occasional, outside the 92, so not worth it.
- **G3.17g-a-next-2-ms-genes-c-next-a-b MS: decide whether intention tremor's meaning may widen** (tiny, design; from
  G3.17g-a-next-2-ms-genes-c-next-a-a). `demyelination__intentionTremor` stays at 1 sound paper (35095448) after a sixth
  search (400 papers, no OA limit); Alusi 2001's abstract gives no cause. Candidates exist only if the meaning widens:
  "tremor" in an MS cerebellar-demyelination sentence as intention tremor (37492129, 40196423), or an MS lesion as
  demyelination (37445583, 34395055, 33053877). Fable or Carbon decides; then reread from the cache and seed. Moves MS
  symptoms 21 -> 22 of 22, not the floor. `docs/g3-joins.md`, "G3.17g-a-next-2-ms-genes-c-next-a-a".
- **G3.17g-a-next-2-ms-genes-a-a BACH2's join is the weakest of the three (two review/genetics sentences)** (tiny,
  optional; from G3.17g-a-next-2-ms-genes-a). BACH2 passes step 4 at the 2-paper bar on `40887501` (encephalitogenic
  Th17) and `41540890` (reduced BACH2 skews Th17 to pathogenic Th1-like, tied to MS); the Opus checker turned down the
  Th17-chromatin primary `39009838` (right direction, not placed in EAE/MS) and `42218600`. If a BACH2 EAE-knockout or
  BACH2-conditional primary with a CNS/encephalitogenic Th17 readout turns up (or `39009838` opens full text), seed it
  so the join does not rest on reviews. Moves no figure (BACH2 already joins). `docs/g3-joins.md`,
  "G3.17g-a-next-2-ms-genes-a".
- **G3.17g-a-next-2-ms-genes-b-note MGI seeds none of MS's unjoined genes** (note; from G3.17g-a-next-2-ms-genes-b).
  The MGI mouse-phenotype route is **spent** for MS: TNFSF14, GATA3, CD86, IL2RA and RGS1 have no clean single-gene
  EAE (MP:0004799/0004800), CNS-inflammation (MP:0006082) or Th17 (MP:0010217–22) knockout annotation; CD86 appears
  only in Cd80;Cd86 double KOs. So don't re-try MGI for these genes. The remaining levers are Dan's decisions
  (G3.17g-a-next-4 general-T-cell-evidence rule for GATA3/TNFSF14; a regulatory-T-cell step for IL2RA and CD86's sign,
  both proposed in G3.17g-a-next-2-ms-genes) and per-gene full-text searches (the parent already ran them). Genes are
  8 of 15; MS's floor is treatments (48.1), so none of this moves a figure. `docs/g3-joins.md`,
  "G3.17g-a-next-2-ms-genes-b".
- **G3.17g-a-next-2-ms-genes-c-steps-a-a MS step 6: split "remyelination failure" off demyelination?** (decision, Dan;
  from G3.17g-a-next-2-ms-genes-c-steps-a). Step 6 (`semaphorinImpairedOligodendrocytePrecursorRecruitment__demyelination`)
  stays dark: the literature frames it as remyelination *failure* (SEMA3A inhibits OPC recruitment into already-demyelinated
  lesions, which then fail to remyelinate), not demyelination causation. Options: leave dark, or split the downstream into
  a "remyelination failure / persistently demyelinated lesion" node whose meaning asks for impaired OPC recruitment
  sustaining the demyelinated state (then 39384784, 23595275, 24242317 seed it). Step 11 (microglial NLRP3) is declared
  dark — a 250-paper search found no sound MS causal sentence from microglial NLRP3 to axonal damage. `docs/g3-joins.md`,
  "G3.17g-a-next-2-ms-genes-c-steps-a".
- **G3.41-b-a-a Huntington: a second look at the contested link from the CAG expansion to cerebellar atrophy** (tiny,
  study; from G3.41-b-a). Ataxia, gait ataxia and broad-based gait all rest on it: 3 papers for (Purkinje cell loss in
  HdhQ200 and R6/2 mice, no human paper), 5 against (cerebellum spared or enlarged in YAC128, HdhQ150, zQ175 and
  HdhQ250 mice, one adult case, and a null MRI study of people at risk, 39457479). The human post-mortem counts (22925167, 30635944) say "HD patients", so they did not count.
  Decide (Dan, or a design read): may a quote naming genetically confirmed HD patients stand for the expansion, as a
  model carrying it does? If yes, re-read those two papers seeds-only. Also: gait ataxia has no HD sentence, only
  general and other-disease ones. `docs/g3-joins.md`, "G3.41-b-a".
- **G3.41-b-c Chains through a shared step can join a context the quotes split** (tiny, design; from G3.41-b's Sol
  review). Huntington's rigidity quotes put it on late direct-pathway (D1) MSN loss; `skeleton_chains.py` still writes
  a chain from D2-MSN selective vulnerability through medium spiny neuron degeneration to rigidity, as it does for every
  root that reaches a step. No figure rests on that chain (other roots reach the step). Decide whether a link's quotes
  may restrict which upstream links it chains with, or whether such a step should be split (early indirect-pathway,
  late direct-pathway loss). `docs/g3-joins.md`, "G3.41-b".
- **G3.21a-d-i-t-d-c-d-b-a-a Friedreich ataxia nerve conduction: the two closed Pvalb-cKO papers** (tiny, low value;
  from G3.21a-d-i-t-d-c-d-b-a). Free searches of both routes (frataxin loss; sensory neuropathy) found no sound
  sentence for HP:0003134. The only leads are closed to the pipeline: Piguet 2018 (29853274, Pvalb-cKO mice) and
  42572232 (miniFXN7 gene therapy, "normalization of H-reflex responses", abstract only). If either opens (check
  `open_access`), search its full text for a nerve-electrophysiology sentence that names frataxin; an H-reflex alone is a
  neighbouring sign. A join moves symptoms 21 -> 22 of 57. `docs/g3-joins.md`, "G3.21a-d-i-t-d-c-d-b-a".
- **G1.9i-k Textbook cell-size claims (cell-structure-and-function-m45429-44 to -46, -61)** (low value; from G1.9i-h).
  Fixed ranges (prokaryotic 0.1 to 5 micrometres, eukaryotic 10 to 100) and an unhedged `.less`, false for
  *Thiomargarita* and *Ostreococcus*. Chosen for no A-level row now; hedge only if one starts to rely on them.
- **bug-study-type-other-a Study type `other`: split it, or settle its weight** (small, later; from bug-study-type-other).
  `other` now renders as `EvidenceKind.other` at 1/2. Its 279 sound quotes are models, cell-free assays, case reports,
  guidelines and trial designs; asking the checker for `in_vitro`, `case_report`, `model`, `guideline` would place most
  of them, at the cost of a recheck of those rows. Separately, `biolean/emit_lean.py` maps the extractor's `other` to
  `.observational`; decide whether it should be `.other` too. One paper can carry two study types on two quotes (41 of
  152 papers with an `other` quote; PKU 42690937 is `review` and `other`): decide whether type is per paper. Program 10a's
  `Stress/Weights.lean` `kinds` list and its generated pins leave `.other` out (no case uses it; PR 583 review).
  `changelog.d/2026-12-22-bug-study-type-other.md`.
- **G3.21a-d-i-t-b-a-a-a-e-a-a Asthma: an independent primary for TRAF3 and RUNX1 (both joins are review-backed)** (tiny,
  optional, low value; from G3.21a-d-i-t-b-a-a-a-e-a, PR 586). Both genes now meet the 2-paper bar but each on **one
  primary plus a review restating that primary**: TRAF3 on the A549 primary `35573779` + review `36845015` (whose quote
  is `35573779`'s own abstract sentence); RUNX1-type2 on the primary `12835475` + review `34421907` (which cites it).
  Neither has two *independent* primaries. A second independent primary would harden each join. For TRAF3 try the
  airway/RSV/rhinovirus TRAF3 loss-of-function papers `36845015` cites (e.g. `28717359`); for RUNX1 the type-2 literature
  is Cbfβ/Runx3-wide, so a RUNX1-specific primary on Th2/IL-4 that names the step may genuinely not exist (the one found,
  `19800266`, names IgE not the step). One title/sentence search each, seeds-only, Opus recheck. **Low value:** both
  already count, and asthma's floor (genes 34 of 124) has ~92 unjoined genes GO places on no step that move it more.
  `docs/g3-joins.md`, "G3.21a-d-i-t-b-a-a-a-e-a".
- **G3.26-i-a-a Colorectal: the other Lynch-spectrum tumours off mismatch repair** (tiny; from G3.26-i-a; **waits on Dan's G3.26-i-a-b ruling: do not start until it is decided**). G3.26-i-a
  joined neoplasm of the stomach, ovarian neoplasm and glioblastoma off the mismatch-repair step. Same route for
  transitional cell carcinoma of the bladder (HP:0006740, OMIM:114500; Lynch urothelial tumours are mostly upper tract,
  so a bladder sentence may be thin), neoplasm of the skin and adenoma sebaceum (Muir-Torre sebaceous tumours; check
  first whether D6's own-syndrome rule already drops their Muir-Torre rows). One sentence search each, seeds-only run,
  Opus recheck. Each join is one symptom; genes are the floor, so the figure stays. `docs/g3-joins.md`, "G3.26-i-a".
- **G3.21a-d-i-t-d-a-c-a-a Restated or review quotes render as `.mechanistic`** (tiny, code or data; from
  G3.21a-d-i-t-d-a-c-a, PR 589). CAD's COL6A3 join rests on one primary (endotrophin transgene, 24647224) plus 38569471,
  a human study whose sentence restates that rodent work. The pipeline sets a statement's evidence `kind` from the
  checker's `study_type` alone, so 38569471 renders as `.mechanistic` and weighs like a second primary experiment.
  Decide whether a restated-in-another-paper quote (or a `review`) should carry less weight than a primary, here and
  across joins; relates to the Ready item `bug-study-type-other-a` (type per paper). `docs/g3-joins.md`,
  "G3.21a-d-i-t-d-a-c-a" ("Evidence kind").
- **G3.21a-d-i-t-d-a-c-a-b CAD COL6A3: a second independent primary for the glucose-intolerance join** (tiny, optional,
  low value; from G3.21a-d-i-t-d-a-c-a, PR 589). The join meets the 2-paper bar on one primary (24647224) plus a
  restatement (38569471). A second independent primary that names COL6A3 or endotrophin and a glucose tolerance test
  would harden it: try 33188786 (Col6a3-deficient adipocytes) or 42947541 (human COL6A3 lowers adipocyte glucose
  uptake). Most endotrophin papers report insulin resistance, not glucose tolerance, which the link's meaning excludes.
  One sentence search, seeds-only run, Opus recheck; genes are the floor and already count COL6A3, so no figure moves.
  `docs/g3-joins.md`, "G3.21a-d-i-t-d-a-c-a".
- **G3.43-d-b-a Smith-Magenis: hyperactivity, contested, and the signs the citers left unjoined** (tiny, later; from
  G3.43-d-b, PR 560). Hyperactivity's only sound quote is against (Rai1-deleted mice hypoactive, 25567849), while
  Edelman's human rate is higher in RAI1 carriers (prevalence only). Decide whether a hyperactivity link wants a
  primary Rai1 conditional-knockout activity paper. No causal sentence in the 77 citers of Girirajan 2006 and Edelman
  2007 for global developmental delay, onychotillomania, reflux, hypothyroidism, hyporeflexia, scoliosis, constipation
  or the eye signs; otitis media has comparison sentences only. Moves little: symptoms 18 of 109 set the floor and
  most of the 62 unplaced signs are facial (G3.43-d-c). `docs/g3-joins.md`, "G3.43-d-b".
- **G3.21a-d-i-t-d-a-a-b CAD: a link out of step 7 (P2Y12 antagonist occupancy)** (tiny; from G3.21a-d-i-t-d-a-a-a,
  PR 563). Steps are 6 of 7; step 7 has no DisMech link out, so it lies on no chain to a symptom. A hand link "P2Y12
  antagonist occupancy lowers plaque rupture and thrombosis" (platelet aggregation in the thrombus) would make 7 of 7.
  Moves no floor: genes (9.7) set it. Same recipe as `docs/g3-joins.md`, "G3.21a-d-i-t-d-a-a-a".
- **G3.44-a Read the cousin proposals on other diseases' unplaced genes** (tiny, later; from G3.44, PR 559). G3.44
  found GO overlap proposes no step for Alzheimer's 12 genes, and where it can be checked a clear call is right for 7
  of 29. Across the large diseases 33 of 69 clear calls on unplaced genes do not rest on one of the four commonest
  broad terms (CD226 on type 1
  diabetes step 6 through cytotoxicity; CSF3 on asthma step 2 through granulocyte differentiation). Worth a hand read
  only for a disease whose floor is genes and whose searches have run dry. `step_similarity.py SLUG -v`.
- **G3.21a-d-i-t-d-a-b CAD: 2 TCF7L2 rows against the link but marked for** (tiny; from G3.21a-d-i-t-d-a). 22719219's
  germline Tcf7l2+/- result and 25398947's overexpression result are turned down in `rejected.tsv`, since a rejection
  cannot flip a mark. TCF7L2 reads contested already (4 papers against); an Opus `check --quotes` of the 2 rows could
  mark them sound against. Moves no figure.
- **G3.43-d-c-a-a Smith-Magenis: spontaneous pneumothorax off FLCN, pain off Rai1, and the mouse face terms** (tiny,
  later; from G3.43-d-c-a). Pneumothorax: 36513625 reports Birt-Hogg-Dubé features in SMS adults through the
  deletion's FLCN, but its pneumothorax sentences are case counts and the first SMS case had an RAI1 point mutation;
  look for a sentence that FLCN loss in the deletion causes it (Finucane 2021's survey, BHD reviews naming SMS) and
  hang it off step 2 by hand. Pain: 41750646 says Rai1 dosage modulates pain sensitivity in mice, citing Girirajan
  2008 (overexpression) and Elsea 2008 (review); read both for a Rai1+/- pain result. Face: G3.21a-d-i-t-d-c-d's
  hand pairs of mouse terms with signs (short snout with short nose, broad snout with wide nasal bridge, flattened
  snout with depressed nasal bridge, decreased cranium height with brachycephaly) still rest on reading a mouse shape
  as a human sign, which no seeded sentence does; its EEG pair joined in G3.43-d-c-a. 58 signs unplaced.
  `docs/g3-joins.md`, "G3.43-d-c-a".
- **G3.21a-d-i-t-e-b-b Alzheimer's: second papers for the 5 one-paper steps** (tiny, later; from G3.21a-d-i-t-e-b).
  Steps #24 mesenchymal drift (no link out; 42680479), #28 scaRNA13 (42432296), #29 N-glycan hyperglycosylation
  (42265388, sound already), #30 and #31 micro-MKKS63 and microglial OXPHOS (42736449) each rest on one 2026 paper, so
  26 of 31 is the steps ceiling. A `CITES:<pmid>_MED` search on each in a few months; nothing to do until citers exist.
  `docs/g3-joins.md`, "G3.21a-d-i-t-e-b".
- **G3.43-c-a-a-a NF1 freckling: a second-hit study of freckle melanocytes** (tiny, later; from G3.43-c-a-a, PR 575).
  The 5 pigment signs under step 5 have no sound quote: the meaning needs NF1-deficient melanocytes (or their raised
  melanin) to make the sign, and only cafe-au-lait spots have that (De Schepper 2008). 30187267's "because of deposits
  of melanin" is turned down. Nothing to do until a paper analyses NF1 in freckle melanocytes; a `CITES:17914445_MED`
  search with `--term freckl` in a year would find one. `docs/g3-joins.md`, "G3.43-c-a-a".
- **G3.43-c-a-b-a NF1 pectus excavatum: a step for NF1-null chest-wall cartilage** (small, code; from G3.43-c-a-b, PR
  577). 40225171 finds somatic double NF1 inactivation in a pectus excavatum's costal cartilage and says it "was driven
  by" it, but step 12 is the osteoblast-osteoclast remodelling defect, so the quote fails. A hand step for NF1-null
  chondrocytes or osteochondroprogenitors (the Nf1Col2 mouse, 21757497, has chest-wall defects) would take it; NF1 needs
  1 paper a link. `docs/g3-joins.md`, "G3.43-c-a-b".
- **G3.43-c-a-b-b NF1 subcutaneous neurofibroma: a Dhh-cre sentence that names Schwann cell precursors** (tiny; from
  G3.43-c-a-b). 27482814 says Nf1 loss in DhhCre mice "elicits the formation of plexiform and subcutaneous
  neurofibromas" but never names Schwann cells. Look for an open paper citing Wu 2008 (18242511) that names both in one
  sentence. Slender long bone, bone cyst and genu valgum found no candidate and are parked. `docs/g3-joins.md`, "G3.43-c-a-b".
- **G3.43-c-a-c NF1: firm the one-paper and general joins** (tiny, optional; from G3.43-c-a). Intellectual disability
  and one glioma quote are general sentences; recurrent fractures rests on "fracture reoccurrence" in tibial
  pseudarthrosis; spinal neurofibroma on "para-spinal neurofibroma". A second, NF1-specific paper each would firm them.
- **G3.21a-d-i-t-e-a Alzheimer's SHARPIN: a second brain paper** (tiny; from G3.21a-d-i-t-e, PR 543). One sound CNS
  paper (38805141, sevoflurane hippocampus, abstract only). Look for a SHARPIN knockdown or cpdm result with a microglial
  or brain cytokine readout (ischemia, spinal cord, depression models); bone-marrow macrophages do not count (rejected.tsv).
  Moves genes only; Alzheimer's floor is now steps (19 of 31). `docs/g3-joins.md`, "G3.21a-d-i-t-e".
- **G3.43-b-a-d-a symptom_placement: the 3 symptom files outside SLUGS a rerun still changes** (small, code and data;
  from G3.43-b-a-d, PR 647). A plain `links` rerun of Alzheimer's would drop 9 links under the old mental function
  `HAND_BRANCH` (agitation and aggression, hallucinations, language impairment off 3 steps) and the hand notes in
  `placed_by`; coronary artery disease gains one placement the file lacks
  (`advancedAtheroma...__prematureCoronaryArteryAtherosclerosis`); cystic fibrosis moves 2 bronchiectasis claims from
  the step `s_` to the sign `p_` and loses a hand note in `placed_by`. Decide each (turned down -> `DROPPED`, notes ->
  `_notes`), then widen the byte-for-byte test past `SLUGS` to every file `symptom_placement.py` writes.
- **G3.21a-d-i-t-b-a-a-c-a T2D PGM1 and ACSL1: targets narrower than the evidence** (small, design; from
  G3.21a-d-i-t-b-a-a-c, PR 539). Both cleared the Opus recheck but were turned down (Codex): PGM1's quotes
  (`28794993`, `24997537`: PGM1 deficiency causes hypoglycaemia because glucose-6-phosphate cannot be made from
  glycogen) are glycogenolysis, but `s_hepaticGlucoseOverproduction` is gluconeogenesis (GO:0006094); ACSL1's
  (`23024797`, `20620995`: overexpression raises basal fatty acid uptake in 3T3-L1 adipocytes) are generic uptake, but
  step 3 is insulin-stimulated uptake via FATP1, and a knockdown leaves uptake unchanged. Decide whether to add a
  hepatic glucose output (glycogenolysis) node or widen the targets; if yes, re-point the links and rerun `review` (lift
  the `rejected.tsv` lines). Would take T2D genes 31 to 33 of 243.
- **G3.21a-d-i-t-b-a-a-c-b T2D IGF1R: which sign?** RESOLVED (G3.17j, PR PENDING): flipped raises -> lowers. IGF1R
  restrains insulin receptor signalling (insulin-resistant IGF1R/IR hybrids); two clean loss-of-function papers are
  Opus-sound (`11872675`, `21677284`), the MKR dominant-negative evidence for raises is confounded. Sign is a
  `gene_link_decisions.tsv` row so the GO-reproduction test reproduces it; IGF1R joins, T2D genes 33 -> 34 of 243.
- **G3.21a-d-i-t-b-a-a-c-c-note T2D: the second-step route is spent for IL12B, PNPLA3, PTPN22, PDE3A** (note; from
  G3.21a-d-i-t-b-a-a-c-c, this PR). The other four of the five have no sound sentence on any step we model: PDE3A is
  the wrong paralog (islet work is all PDE3B; PDE3A only detected), PTPN22 is type 1 / autoimmune diabetes only, PNPLA3
  is genetic association or explicitly *normal* insulin sensitivity (`23334462`, `30227635`), IL12B is one-for-one-against
  (`36065460` db/db for, `28837799` HFD against). Reopen only with a new route. LPL is the exception, now a Dan decision
  (below). `docs/g3-joins.md`, "G3.21a-d-i-t-b-a-a-c-c". (ACVR1C and MC4R joined in G3.21a-d-i-t-a-b, PR 570.)
- **G3.43-a-a-a-a CHRNA4: a second, lung-specific paper** (tiny; from G3.43-a-a-a, PR 540). `G-CHRNA4` joins on one
  paper (`39457087`, LPS lung) with one sound sentence for and one against (immune-cell influx unchanged). When PMC serves
  `42444538` (2026, alpha4 nAChR exacerbates type 2 airway inflammation), read its knockout sign and seed it with
  `--keep-earlier`; a smoke-model alpha4 study would be better still. `docs/g3-joins.md`, "G3.43-a-a-a".
- **G3.43-a-b-a-a COPD prednisolone: a COPD airway or cigarette-smoke sentence** (tiny, later, low yield; from
  G3.43-a-b-a). Prednisolone did not join: the only positive found (39524042 woodsmoke sputum %PMN) is in healthy
  volunteers, not COPD/airway-cells/cigarette-smoke-or-LPS (Opus and lead turned it down); the mangiferin paper names
  prednisone only as a comparator. It is corticosteroid-resistant in COPD by nature (37919729: no effect on COPD TNF-alpha),
  so expect little. Untried: Brightling 2000 (paywalled, try `CITES:<pmid>_MED`), ex-vivo COPD lung macrophage/sputum
  prednisolone studies (as the budesonide link used), smoke-model mouse prednisolone-arm papers. Seed 39524042 kept in
  `copd_join_links.json`. `changelog.d/2026-12-24-G3.43-a-b-a.md`.
- **G3.43-a-b-b COPD: the 4 checklist signs outside the model** (tiny; from G3.43-a-b). Abnormal respiratory system
  physiology (a broad parent of step 1: decide whether a mapping row to airflow limitation is honest, no precedent),
  foam cells (smoke-induced foamy macrophages), recurrent Haemophilus influenzae infection, chest pain. Would take
  symptoms toward 17 of 19; genes (9 of 29) still set COPD's floor.
- **G3.21a-d-i-t-b-a-a-a-a Asthma SHARPIN: an airway-named paper** (tiny; from G3.21a-d-i-t-b-a-a-a). `G-SHARPIN`
  (lowers airway inflammation) has 1 sound paper (`42664346`). The search found only "lung inflammation" in cpdm mice
  (`25443631`, `24821972`), which Opus turned down for not naming the airway. One sentence search for cpdm or SHARPIN
  with bronchial, peribronchial or airway eosinophilia (or BAL), then seeds-only. Would take asthma genes to 20 of 124.
  `docs/g3-joins.md`, "G3.21a-d-i-t-b-a-a-a".
- **G3.21a-d-i-t-b-a-a-a-b Asthma IL6: which sign?** (tiny, read; from G3.21a-d-i-t-b-a-a-a). `G-IL6` (raises the
  type 2 response) joins contested: 3 papers for (in vitro Th2 polarisation, 1997 and 2002, and a review), 2 against,
  including the one airway study (`11034416`: IL-6-deficient mice get more airway Th2 inflammation, airway IL-6
  transgenics less). Decide whether the link should stay, flip, or say in vitro CD4 T-cell polarisation (meaning edit).
- **G3.43-b-c CGD: lost mitochondrial ROS -> impaired efferocytosis has no quote** (tiny; from G3.43-b). The lead
  turned down 42758005 (its cause is the oxidase, step 2, not mitochondrial ROS). Step 4 still counts (it starts a
  chain). One sentence search for mitochondrial ROS and efferocytosis, or ask whether the link should run from step 2.
- **G3.21a-d-i-t-b-a-a-b T2D INHBB: which sign?** (tiny, read; from G3.21a-d-i-t-b-a-a). INHBB joins *lowers* insulin
  secretion, contested: older knockout islets secrete more (Bertolino 2008, Wu 2014), but a 2025 endothelial knockout
  (`40246973`) secretes less in the whole mouse, through glucagon, with no direct islet effect. Decide whether the link
  should say islet-intrinsic secretion (meaning edit) or stay contested. `docs/g3-joins.md`, "G3.21a-d-i-t-b-a-a".
- **G3.21a-d-i-t-b-a-b-a-b Coronary artery disease FN1: human evidence for the thrombosis join** (tiny, optional;
  from G3.21a-d-i-t-b-a-b-a-a). FN1 now joins on 3 sound papers, but all three are mouse (Fn-EDA knockout:
  `25700433`, `26508731`, review `33680285`). CAD human evidence sits at 20 of 179 (11.2%). A human sentence tying a
  fibronectin variant or plasma fibronectin to coagulation/thrombosis (an EDA-FN plasma-level study, a clinical clot
  assay) would firm the link and nudge the human-evidence share. `docs/g3-joins.md`, "G3.21a-d-i-t-b-a-b-a".
- **G3.43-c-b-a-a NF1 ADHD: a human sentence for the dopaminergic node** (tiny, optional; from G3.43-c-b-a). ADHD
  joins off the new Dopaminergic deficit node on 8 papers, nearly all on Nf1 mouse attention deficits (Brown 2010 line,
  Gutmann lab), with the meaning counting "attention deficit(s)" as ADHD (HPO exact, layperson-marked). A human study
  tying dopamine (PET, DAT, methylphenidate response) to clinical ADHD in NF1 would firm it; and the node could hang
  off step 4 (cAMP-PKA) instead of step 1 if a sentence says lowered cAMP makes the deficit (38667335). Moves no
  figure. `changelog.d/2026-12-24-G3.43-c-b-a.md`.
- **G3.43-c-c NF1: Lisch nodules and the optic glioma branch** (tiny; from G3.43-c). Lisch nodules found no causal
  sentence (only "melanocytic hamartomas"); glial progenitors -> optic glioma none sound (origin sentences about neural
  progenitors). Optic glioma, MPNST and tibial pseudarthrosis are off the filtered checklist, so steps 3, 8, 9, 10
  count only if a chain through them reaches a checklist sign (astrocytoma off step 10 would). Mast cells -> MPNST
  found no causal sentence.
- **G3.43-c-d NF1: the neuronal cAMP fall** (tiny, study; from G3.43-c). PR 534's review split the cAMP branch: the
  skeleton's step 4 now means raised cAMP-PKA in melanocytes. NF1 loss lowers cAMP in neurons (35311647, 31600280),
  which may underlie learning deficits; decide whether that wants its own step off step 1. Moves no figure.
- **G3.43-a-a-b COPD: firm the weakest new gene joins** (tiny, optional; from G3.43-a-a). NPNT rests on one paper
  (40444575, bleomycin fibrosis); APOE's two papers restate one primary (Goldklang 2012, paywalled: try
  `CITES:<pmid>_MED`); CHRNA5's sign reads rs16969968 as a loss of function. A COPD or smoke-model sentence for each
  would harden them. Moves no figure.
- **G3.41-c Huntington: read the 9 joining quotes for the other-disease line** (tiny; from G3.41). Seizure rests on
  stroke and organophosphate sentences, smell on an Alzheimer's review; add rows to `other_disease_reads.tsv` (C28).
  By the lead's read, 5 of 47 under the line.
- **G3.41-d Huntington: the juvenile branch and steps 11, 13, 16** (small; from G3.41). Steps 4 to 7 (paternal
  instability, juvenile range, brain morphometry, hypometabolism) found no sound quote; 11 and 13 none in or out; 16 has
  one in, none out. One sentence search each for the links out; steps would go 14 to at most 21 of 21.
- **G3.21a-d-i-t-a-c-a RA: a second arthritis paper for FLT3 lowering synovial cytokines** (tiny, optional; from
  G3.21a-d-i-t-a-c). `G-FLT3` (FLT3 lowers inflammatory cytokine production, step 2) joins on 2 papers but is contested:
  the only RA study is 36198439 (FLT3 knockdown raises RA-FLS cytokines); the other is heart macrophages (43206410),
  and dendritic cells (20457904) and microglia (39732800) say the opposite. Moves no figure.
  **Next step:** one sentence search for FLT3 (or an FLT3 inhibitor such as quizartinib or sorafenib) changing
  cytokines in arthritis models (CIA, CAIA) or RA synovial cells, seeds-only run. `docs/g3-joins.md`, "G3.21a-d-i-t-a-c".
- **G3.10j-a-a RA: a second paper for large granular lymphocytes to splenomegaly** (tiny, optional; from G3.10j-a).
  `S-splenomegalyLGL` (LGL expansion raises splenomegaly, chained onto the autoimmune response) has 1 sound paper
  (31947841, background in a rat LGL leukaemia paper); splenomegaly already joins off B cells, so no figure moves, but
  it is the Felty-specific route. One sentence search for splenic red pulp infiltration by LGL in Felty syndrome or T-LGL
  leukaemia with a causal word, then seeds-only. `docs/g3-joins.md`, "G3.10j-a".
- **G3.26-j-b Colorectal: a colorectal-specific FLCN paper for the PI3K/Akt join** (tiny; from G3.26-j). FLCN joins
  step 11 on 4 sound papers, all off-disease (renal, hESC, HeLa/EGFR). One sentence search for FLCN raising PI3K/Akt
  in a colorectal model would harden it; it stays contested either way (2 renal nulls against). Moves no figure.
  `docs/g3-joins.md`, "G3.26-j".
- **G3.21a-d-i-t-a-f Colorectal cancer: KLF5 and DMD on their mouse-ortholog steps** (small; from G3.21a-d-i-t-a). KLF5
  on #8 angiogenic remodeling (`12101409`); DMD on #4 (ERK1/2, `14718391`, muscle: likely weak). Skip POU5F1B (Pou5f1 is
  POU5F1's ortholog). Symptoms set the floor (31.5), so after G3.26-i. From G3.21a-d-i-t-a: the mouse ortholog's GO row
  is a seed, not a join; name the ortholog in the agent (as SIGLEC9's Siglec-E).
  `data/diseases/joins/gene_steps_mouse.tsv`; `docs/g3-joins.md`, "G3.21a-d-i-t-a".
- **G3.10j-b-a RA polyarticular arthritis: two sound papers** (small, optional; from G3.10j-b). It has **zero** sound
  papers now: the one that passed the models (42806674) was rejected on the D5 read — it is a differential-diagnosis
  heuristic in a clinical problem-solving case of a non-RA (ICI-sarcoidosis) patient (`rejected.tsv`). Every other
  causal hit across ~900 papers is a definition of RA ("RA is an autoimmune disease characterized by symmetric
  polyarthritis"), which the meaning bars. To join (symptoms 29 of 36) needs two non-definitional sentences where
  autoimmunity (or autoreactive T/B cells, loss of tolerance) causes/accounts for polyarthritis or symmetric
  many-joint inflammation — an arthritis-model (CIA, SKG, antigen-induced) etiology sentence is the likeliest source,
  or widen the meaning to "autoimmunity of any origin" (a design call, like `S-lymphadenopathyBCells`). Seeds set; a
  rerun is cached. `docs/g3-joins.md`, "G3.10j-b".
- **G3.10j-b-b RA IP erosions and flexor tenosynovitis: likely stop, or need a non-PMC source or a ruling** (note;
  from G3.10j-b). IP erosions: the pannus-invades-bone literature names wrist/MCP/MTP, not the interphalangeal joints
  HP:0006252 is of; the one IP-specific hit is "associated with" (no causal word). Flexor tenosynovitis: papers name
  synovial hyperplasia as a *component* of RA tenosynovitis, not its cause, because the sign itself is tendon-sheath
  synovitis. Both are searched out in open-access PMC (G3.10j, G3.10j-b). They need a textbook-style source outside
  open access, or a Dan ruling that "the sign is this mechanism" counts (as the child-to-grouping-term reading does
  for abnormal lymphocytes, Blocked on Dan). Do not re-search PMC. `docs/g3-joins.md`, "G3.10j-b".
- **G3.13o-c Parkinson's: a third paper for personality changes** (tiny, optional; from G3.13o-b). The link joins
  on two hedged reviews (33654110, "thought to be partially mediated by dopaminergic striatal deficits"; 36314596,
  "traits", not "changes"). A study pairing striatal dopamine imaging (DAT or 18F-dopa) with a change in personality
  (novelty seeking falling in de novo or drug-naive Parkinson's) would firm it. One sentence search, seeds-only run
  (`docs/g3-joins.md`, "G3.13o-b"). The remaining Parkinson's symptoms not joined all wait on Dan (G3.13h, G3.15s) or
  found no causal sentence (G3.13o, o-a, o-b).
- **G3.30a-ald-next-b Adrenoleukodystrophy: the five white-matter terms** (small, study; from G3.30a-ald-next). CNS
  demyelination, abnormal cerebral white matter morphology and their children (periventricular white matter,
  diffuse cerebral demyelination, cerebral dysmyelination) sit off inflammatory cerebral demyelination with 0 seeds:
  never searched. The step and the signs nearly coincide, so first decide whether "demyelination raises CNS
  demyelination" is a link or a restatement (if a restatement, place them as the step's own imaging sign, a rule for
  Dan); then one sentence search for ALD or leukodystrophy MRI sentences giving periventricular or diffuse white matter
  change from the inflammatory demyelination. `docs/g3-joins.md`, "G3.30a-ald-next".
- **G3.40-a After G3.40-d: checklists for the small diseases with no approved drug** (small, code; from G3.40).
  If Dan picks (b) or (c): in `build_disease_data.py` step 3d, write checklists for every small disease, not only those
  with an approved drug, with treatments status `none_approved` (naming ChEMBL_37) for an empty ChEMBL list; teach
  `g3.py` to take the lowest share over the other three for that status, and add the two hand treatment rows
  (leniolisib for activated PI3K-delta syndrome, emapalumab for hereditary HLH). Do not rerun `build_all` whole: GenCC
  and ClinGen are not pinned and a fresh export can reshuffle the small list; write the new checklists alone, or
  rebuild and check `small.tsv` is unchanged. `docs/g3-small-sources.md`.
- **G3.40-b After G3.40-a: register the 17 skeletons that have no checklist** (small; from G3.40). Netherton,
  cartilage-hair hypoplasia, Schimke, Chediak-Higashi, Sotos, Smith-Lemli-Opitz and Mowat-Wilson, and G3.40-c's 10
  (hyper-IgM 1 to hyper-IgE 4A, the last 10 of `SMALL_ADDED`) already compile (`skeletons.tsv`); once they have checklists, add them to
  `lean_models.json` and regenerate `docs/g3-figures.md` for their first figures.
- **G3.12r-s-a Cystic fibrosis: harden the two step readings G3.12r-s made** (tiny, study; from G3.12r-s). Respiratory
  failure -> clubbing joins on 4 papers about shunt or cardiac hypoxaemia (none about lung disease or CF), and
  hyponatremic dehydration -> failure to thrive on sodium depletion and "impaired growth" (hedged). One sentence
  search for chronic hypoxaemia from lung disease (CF, COPD, interstitial lung disease) named as the cause of clubbing
  would harden the first; decide both readings alongside G3.12r-m (glosses). CF is at 90.5 with 1 step to spare.
  `docs/g3-joins.md`, "G3.12r-s".
- **G3.26-e-b-a Colorectal CTNNB1: are the WNT/MAPK antagonism papers against the step-4 link?** (tiny; from G3.26-e-b).
  CTNNB1 joins step 4 on 2 reviews and no sound quote against. `42709684`, `43206965` and `42204589` report that
  inhibiting MEK or Ras-MAPK raises WNT in CRC. They are about MAPK inhibition, not β-catenin, so they may not oppose
  this link at all. Seed them as oppose and run one seeds-only pass. A sound against quote makes the link contested.
  Moves no figure. `docs/g3-joins.md`, "G3.26-e-b".
- **G3.32-m-a Malaria: a stronger paper for artemotil and hydroxychloroquine** (tiny; from G3.32-m). Artemotil joins on one
  1991 monkey paper (2063959, *P. cynomolgi*); hydroxychloroquine on a background sentence in a 2026 nanocluster paper
  (42942752). Both meet the 1-paper bar; a second, stronger paper each would harden them. Moves no figure.
  `docs/g3-joins.md`, "G3.32-m".
- **G3.26-e-a-a Colorectal BRCA1: flip `G-BRCA1`'s angiogenesis sign to `lowers`?** (tiny, Blocked-on-Dan
  candidate; from G3.26-e-a and G3.26-g, merging G3.26-g-a). BRCA1 is placed on step 8 with a `raises` sign from one
  GO IMP (GO:0045766, positive regulation of angiogenesis), but two primaries say the opposite: "Loss of BRCA1
  relieves its transcriptional repression of VEGFA, resulting in enhanced angiogenesis" (`42776262`, G3.26-e-a's one
  sound quote), and *Brca1*-deficient mouse mammary tumours show pronounced vascularization because BRCA1 represses
  *ANG1* via a CtIP/ZBRK1 corepressor (`16843262`, Furuta et al. 2006, G3.26-g's CGC hallmark seed). So BRCA1 does not
  join as written. Dan's call (GO vs two primaries): if flipped to `lowers`, seed `16843262`
  (`cancer_gene_seeds.py seed colorectal_cancer --ids G-BRCA1`) and rerun G3.26-e-a's seeds-only + Opus recheck for
  `G-BRCA1`; two sound papers make genes 17 -> 18 of 55. `docs/g3-joins.md`, "G3.26-e-a" and "G3.26-g".
- **G3.26-h-a Colorectal: abnormal peritoneum morphology by a narrower sign?** (tiny, D5 call; from G3.26-h).
  Abnormal peritoneum morphology (HP:0002585, very frequent) is what the peritoneal metastasis intermediate already
  is, but no sentence names the checklist term; it joins only if G3.15x lets a narrower sign count for a broader
  checklist term. If it does, give it a hand link and one sentence search. (Neoplasm of the liver joined in G3.26-i
  on sentences that name the liver tumour.) `docs/g3-joins.md`, "G3.26-h".
- **G3.21a-d-i-s Alzheimer's: does the "correlation does not count" rule also turn down refuting quotes?** (tiny;
  from CodeRabbit on PR 464). PMID 42256560 (null link between medial temporal atrophy and personality scores) is
  `refutes`, `sound=yes` in `data/evidence/alzheimers/symptoms/marks.tsv`, but the personality-changes meaning says a
  correlation between atrophy and a symptom score does not count. Either mark it `sound=no`, or scope the rule to
  supporting quotes in the link meaning; then re-render `SymptomStatements.lean` with its script. Moves no figure.
- **G3.21a-d-i-q-b Alzheimer's: does the 2026 IL-34 deficiency preprint settle IL34's sign?** (tiny; from
  G3.21a-d-i-q). IL34's two primaries disagree (21872563 lowers amyloid-beta; 37666180 raises it). A preprint, "Human
  IL-34 Deficiency Primes Microglia Toward Alzheimer's Disease-Associated States" (2026, no PMID yet), turned up. Read
  it; if it tests amyloid-beta load or another step, say which sign it backs in `docs/g3-joins.md`. A preprint does
  not count as a paper until published, so this moves no figure yet. `docs/g3-joins.md`, "G3.21a-d-i-q".
- **G3.32-e Malaria: retinopathy off sequestration, a second sign for step 4** (small; from G3.32-c). **G3.32-a
  found that retinopathy is "occasional" (HP:0040283), so `g3.py` drops it from the checklist and step 4 is lit
  already: this join moves no figure; only its Next step (firming step 6) is still worth doing.** Malarial
  retinopathy (a checklist sign with no link) is sequestration of infected red cells in retinal vessels (whitening,
  vessel changes). Place it under step 4 by hand as G3.32-c did for acute kidney injury, seed from a `sentence_search.py`
  run and search. Symptoms 10 to 11 of 15 (66.7 to 73.3; G3.32-d joined nausea and vomiting, CRP and hyperbilirubinemia);
  steps stay 7 of 14, so the floor stays steps 50.0. `docs/g3-joins.md`, "G3.32-c", "G3.32-f". Next step: G3.32-f's
  step-6 join leans on one weak quote (41626574) that overlaps step 4's sequestration; a cleaner EPCR-cytoprotection-loss
  quote, or a second sign under step 6, would firm it up (the malaria kidney EPCR evidence found is thin; the clean
  loss-of-EPCR-causes-renal-injury papers are sickle cell, off-disease).
- **G3.23-b-a-a Gaucher disease: a second paper into decreased fetal movement, and micrognathia off it** (tiny; from
  G3.23-b-a). The hub rests on one general sentence in a cattle paper (27364156). "the loss of ventral horn motor
  neurons, resulting in fetal akinesia" (40674274) failed only because the link's meaning lists no akinesia synonym on
  the target side; fetal akinesia sequence (HP:0001989) is an HPO child of decreased fetal movement, so counting it
  on a target side is a D5 call (G3.15x; the cause side of the akinesia links already takes it). If allowed, rerun `check`. Micrognathia and retrognathia still have no sound quote (the
  Moessinger curarized-rat paper, 1983, is the original source; is it open?). `docs/g3-joins.md`, "G3.23-b-a".
- **G3.23-b-c Gaucher disease: the last type 3c and perinatal terms** (tiny; from G3.23-b). Vascular calcification
  (HP:0004934) has 3 Gaucher quotes that name calcification of the aorta, its HPO descendant, turned down under D5:
  it joins only by a sentence that says "vascular calcification", or if G3.15x lets a narrower term count. Aortic and
  mitral valve calcification rest on one paper (30410382). Fetal growth restriction found 0 quotes off hydrops; the
  type 3c corneal opacity (HP:0007957) is still unjoined off step 2 and could be tried off step 1 as the
  calcification terms were. `docs/g3-joins.md`, "G3.23-b".
- **G3.30a-remaining-next-a Cystic fibrosis clubbing: a sentence that names cystic fibrosis** (small; from
  G3.30a-remaining-next). Clubbing off bronchiectasis still rests on one Williams-Campbell syndrome paper (40234067),
  so G3.15s's line would take it off (16 to 15 of 21). Two general sentence searches (bronchiectasis with clubbing and a
  causal word) found none sound: lists of signs, one association with extent (32546272), and 40225068 turned down
  (D5). One sentence search on "cystic fibrosis" with "clubbing" and "bronchiectasis", "lung disease" or "infection"
  and a causal word, then a seeds-only run. `docs/g3-joins.md`, "G3.30a-remaining-next".
- **G3.15p-friedreich-next-g Friedreich ataxia: nystagmus and square-wave jerks have no step to stand on** (small,
  design; from G3.15p-friedreich-next-d). Searches of 103 to 400 Friedreich ataxia full texts found no sentence giving
  nystagmus a cause the model holds: causal ones name the cerebellum or "cerebellar dysfunction" as a whole (30732429,
  34324564). Square-wave jerks (HP:0025402, unplaced) have causes off the model: "reflect the disruption of the
  brainstem-cerebellar circuit" (32013267), "the brainstem, cortical, and vestibular pathways" (36553143), "a possible
  explanation could be ... loss of inhibition in the paramedian pontine reticular formation" (34442352, hedged). Decide
  whether a `HAND_NODE` (brainstem or vestibular pathway degeneration, off the mitochondrial step) is worth two quoted
  links for these two signs, or leave them. `docs/g3-joins.md`, "G3.15p-friedreich-next-d".
- **G3.30a Sign-to-sign hand links from the G3.30 candidate list, one disease at a time** (bulk, small each; from G3.30).
  `data/diseases/joins/sign_sign_candidates.tsv` lists 80 unjoined checklist symptoms whose candidate cause sign is
  already joined on the same checklist (`cause_joined = yes`). Start where symptoms set the lowest share: Friedreich
  ataxia, cystinosis, alpha-mannosidosis and Fabry disease are done (see below), then the rest of the list. Per disease: drop pairs the link
  file already searched or whose disease has a better-known route, write each as a symptom-to-symptom link chained by
  `viaPhenotype` (G3.10e pattern, meaning names both signs and the cause "of any origin"), search with Opus, lead reads
  against D5. The pairs are proposals, not read against papers; expect about half to hold. No shared library file
  (no-go: sharing saves 6 searches of 86). `docs/g3-joins.md`, "G3.30". Gaucher disease is done (5 of 9 searched
  joined, 3 dropped before search; "G3.30a (Gaucher)"), and so is adrenoleukodystrophy (4 of 8 joined;
  "G3.30a (adrenoleukodystrophy)"), and so is Friedreich ataxia (3 of 7 searched joined, 6 dropped before search;
  "G3.30a (Friedreich ataxia)"), and so is alpha-mannosidosis (2 of 2 searched joined, 4 dropped before search;
  "G3.30a (alpha-mannosidosis)"), and so is Fabry disease (5 of 5 symptoms joined off 6 pairs; "G3.30a (Fabry)"), and so
  is cystinosis (8 of 15 searched joined, 3 dropped before search; "G3.30a (cystinosis)"), and so are the ten small
  groups (10 of 13 searched joined, 11 of 22 dropped before search; "G3.30a (remaining diseases)"). The list is done;
  what is left is in the `-next` items.
- **C21-e-fa-g The 97 stale immune-cell votes that count for nothing** (tiny, paid, low value; from C21-e-fa-d). `cell_quotes.py
  pin` names 88, `function_papers.py pin` 9; none sits in a counted quote. C22's rewording only drops synonyms, so it
  is stricter and an unsound row is unlikely to turn sound. Recheck them (`recheck --round R --ids LINK`; it takes
  only counted rows now, so add an `--all` switch) only if a cell short of one piece has a stale row on that piece.
- **C21-e-fa-h Lead check: RA recurrent pneumonia's second paper** (tiny; from C21-e-fa-d). 39768896 (clozapine review:
  neutropenia "may contribute to pneumonia risk [14]", one of three factors, background with a citation) is now sound to
  Haiku and Opus and joins recurrent pneumonia (RA symptoms 21 -> 22 of 36). Keep it, or turn it down in
  `rheumatoid_arthritis/symptoms/rejected.tsv` (back to 21). Decide alongside G3.12r-m, which asks about the other quote.
  `docs/g3-joins.md`, "C21-e-fa-d (disease half)".
- **C24-c Rows a reviewer turned down keep a stale link hash** (tiny; from C24-b). `apply_recheck` skips a row whose
  reason starts "rejected in review", so a recheck under today's wording never dates it: Gaucher akinesia 30155513 and
  cystinosis vitamin D 41827616 and 39414885 still read as stale, though Opus now agrees each is not sound. Decide
  whether such a row takes the recheck's `link_hash` (and statement) while keeping its rejection, then rerun `review`.
  `docs/g3-joins.md`, "C21-e-fa-e (Gaucher, cystinosis) and C24-b".
- **C21-e-fa-f Marks the stamp could not reach** (small; from C21-e-fa-c). In `alzheimers/joins-opus-combined/marks.tsv`,
  10 G-MPO rows carry a statement field that has no header column. 19 folders (1,308 rows, e.g. `parkinsons/check-known`
  and the immune-cell review folders) have no single links file covering their links. 2,550 rows have a blank hash
  because neither the cache nor git dates them, so only a recheck can say what they answer. Fix the header, and decide
  whether the rest are worth it.
- **G3.15p-gaucher-next-m Retire Gaucher's anatomy-only step-14 placements?** (tiny; from G3.15p-gaucher-next-l).
  Microcephaly and cerebral atrophy off GBA1-Associated Alpha-Synuclein Proteostasis were placed by anatomy alone (head,
  telencephalon); searched twice (wrong then right direction, 13 papers each) they gave 0 sound quotes, and a small head
  is developmental while alpha-synuclein pathology is late. Decide whether `symptom_placement.py` should skip anatomy
  placements off step 14 so reruns stop paying for them; they stay reachable off Neuronal Dysfunction and Loss.
  `docs/g3-joins.md`, "G3.15p-gaucher-next-l and C21-e".
- **C22-a Narrower or odd CL synonyms in immune-cell meanings** (tiny, study; from C22). C22 drops synonyms that
  name a broader cell; ones that name a narrower or different cell stay: "DC1" on conventional dendritic cell (kept as
  a one-word code, while "type 1 DC" goes), "foreign body giant cell" on multinucleated giant cell, "plasmacytoid T
  cell" and "lymphoid dendritic cell" on plasmacytoid dendritic cell, "he-NK" (hepatic NK) on liver-resident NK cell.
  Decide whether a narrower name may stand for the cell; if not, extend `synonyms.cell_widens` and audit as C22 did.
  `changelog.d/2026-12-19-C22.md`.
- **G3.15p-friedreich-next-f Skeleton step entities grounded on a narrower GO term than the step** (tiny, study; from
  CodeRabbit on PR 374). Friedreich ataxia's "Dorsal Root Ganglion Sensory Neuronopathy" is
  `s_dorsalRootGanglionSensoryNeuronopathy`, GO:0097707 ferroptosis in the DRG (`FriedreichAtaxia.lean`:18), so its 11
  statements (8 skeleton, 3 symptom) claim ferroptosis while their quotes say DRG degeneration or neuron loss. Count
  how many DisMech skeleton steps across diseases are grounded on a term narrower than their name, and decide whether
  the step entity should be the broader process (e.g. neuron death, GO:0070997, in the DRG) or the claim text should
  say so. Changes no share.
- **G3.15p-friedreich-next-e Friedreich ataxia: diminished deep tendon reflex** (tiny, study; from
  G3.15p-friedreich-next-b). Every causal sentence found says "areflexia", "loss of tendon reflexes" (HP:0001284) or
  "hyporeflexia" (HP:0001265), both HPO children of diminished deep tendon reflex (HP:0001315), so D5 keeps it out
  while its grandchild areflexia of lower limbs is joined. Search once for HPO's own wordings ("absent or decreased",
  "decreased to absent", "diminished or absent" tendon reflexes) with DRG or neuronopathy as cause; if none, leave it.
- **G2.9l-e A patient-level quote the first checker turns down** (decision, tiny; from G2.9l-c, d). Haiku, the only
  first checker, turned down two quotes about the row's own patients: 41850754 ("Patients with C1QA mutations
  demonstrated ... higher rates of recurrent infections", called a side-by-side list) and Verhoeven 2022 (34416217,
  PSMB4; "relapse of autoinflammation" is only implied). `pin` needs Haiku and Opus to both pass a quote, and a lead can only
  reject. Options: Opus as the first checker for hand-seeded subtype rows, or a lead's accept file beside `rejected.tsv`.
  G2.9l-f adds a second case: a cell of a supplement table no checker can read. Brehm 2015's Supplemental Table 1
  (JCI, page 16; changelog G2.9l-f) gives its one compound-heterozygous PSMB4 patient (Patient 1) "Lymphadenopathy +"
  and recurrent infections "Otitis and recurrent sinusitis", both immune terms HPO lists for OMIM:617591. An accept
  file that takes a hand-read quote with its page would let PSMB4 join on HP:0002716; the first-checker option would not.
- **G3.12r-m Hand-written symptom meanings that gloss a sign with a broader one** (tiny, study; from G3.12r-l). The
  synonym fix covers generated meanings only. RA's G3.10b meaning glossed recurrent pneumonia as "pneumonia (lung
  infection)" (fixed in G3.12r-l; its one quote names pneumonia and Opus kept it; Carbon would not, as it does not
  say "recurrent": decide whether a raised risk of the sign counts for a "Recurrent X" term). Grep the hand-written links files
  (`*_links.json` meanings, RA, Parkinson's, asthma symptom links) for a parenthetical gloss that is broader than the
  sign, and recheck any compiled statement whose quote names only the gloss. `changelog.d/2026-12-19-G3.12r-l.md`.
- **C22 Immunology meanings copy every CL EXACT synonym** (tiny, study; from G3.12r-l). `function_papers.py links` and
  `cell_quotes.py` put all of a cell type's EXACT synonyms into the meaning, as `symptom_placement.py` did. Check
  whether any CL synonym lacks a qualifier of its label (`symptom_placement.widens` is the rule; move it to a shared
  module if used); leave it if none does. Coordinate with the running immunology task.
- **G3.15p-ald-next-d ALD: take cerebral dysmyelination off the demyelination step; copy hand seeds** (tiny, code;
  from G3.15p-ald-next-b; after the seed-bookkeeping change to `symptom_placement.py` lands). HPO's is_a puts
  cerebral dysmyelination (failed myelin formation) on inflammatory cerebral demyelination (myelin loss); add a way to
  drop one is_a placement (or hand-place it, e.g. on VLCFA accumulation if a paper says VLCFA makes myelin form
  badly). No need to copy G3.15p-ald-next-b's spliced seeds into `HAND_SEEDS`: since G3.28-b (PR 369) a full `links`
  rerun keeps them. Changes no share now (0 quotes).
- **C21-b Picker: a citation number stuck to a word hides the word** (tiny, code; from G3.15p-ald-next-b).
  `words` in `link_evidence.py` reads "atrophy21." as one token, so 38114733's "... leading to cord atrophy21." never
  matched "atrophy" and its paragraph was dropped even at 20 paragraphs. Strip trailing digits from a letter word (or
  split letters from digits) before the stop-word test, with a test. After the seed-bookkeeping change lands.
- **G3.15p-friedreich-next-c Opus checker inconsistent on pooled causes** (tiny, study; from G3.15p-friedreich-next).
  Opus called the same pooled sentences (26338206, 42878077: DRG, cord and dentate degeneration "give rise to" or
  "resulting in" gait and limb ataxia) sound for the dentate links and not for the DRG links. Decide one rule for a
  cause listed among several (accept as naming each, or reject for all) and write it into the meaning template, so
  the verdict does not depend on which end is named first. Changes no share now.
- **G3.12r-k Cystic fibrosis: what a quote for #4 and #15 must say** (small; from G3.12r-i). The searches found
  (#15 is reached since G3.12r-j, through CF-related diabetes -> reduced FEV1; #4 is still open.)
  general pancreatic-agenesis sentences (no pancreas, so no exocrine function) and acidic-ASL sentences naming acute
  or unqualified "lung infections"; both were turned down (`symptoms-rejected.tsv`). A sound quote must say a partial
  developmental defect (or CF's in-utero pancreatic damage, if the step is read that way) leads to exocrine pancreatic
  insufficiency, and that acidic ASL leads to recurrent pneumonia or recurrent pulmonary infections. Recurrent
  bronchopulmonary infections (HP:0006538) is also still unjoined. Search only if such sentences seem likely (the CF
  ones found say "pancreatic insults begin in utero"); otherwise leave both steps unreached.
  Since G3.12r-s CF is at 90 (steps 27 of 29) without #4; a sound quote here only adds a margin.
- **G3.15p-ald-next-a Opus checker turns down general sentences the meaning allows** (tiny, study; from
  G3.15p-ald-next). ALD meanings say "in this disease or in general", yet Opus refused "Wallerian degeneration of motor
  axons in the lateral corticospinal tract can lead to a spastic gait" (38213348) for not naming AMN, and a
  demyelinating lesion "due to" which hemiparesis came (36193269) for not saying inflammatory. Decide whether a general
  sentence from another disease counts (with G3.15p-friedreich-next-c, one rule) and put it in the meaning template;
  a recheck under that rule could join spastic gait and hemiparesis. G3.15p-ald-next-b found the Opus *extractor* skips such papers too (no quote proposed for an MS or CSF1R paper), so the rule must reach the extract prompt as well as the checker. Since C21-d the recorded sentences reach the checker anyway: Opus turned down all 10 other-disease sentences on ALD's cord atrophy and neurogenic bladder links ("a different agent"), yet took CF's bronchopulmonary dysplasia sentence for FEF25-75% ("may hold in general"), so the rule must also make the checker consistent. `docs/g3-joins.md`, "G3.15p-ald-next", "C21-d and G3.12r-f". G3.15p-gaucher-next-i: Opus split six alike general Parkinson's sentences 2 sound / 4 refused for not naming GBA1; the rule would add Gaucher hypokinesia (41820376, 41 to 42 of 147).
- **G3.17g-a-next-4 MS gene meanings: admit general T-cell-activation evidence? (decide, not search)** (small; from
  G3.17g-a-next-3). MS CBLB, GATA3 and TNFSF14 each have one MS/EAE-specific sound support and many first-rate *general*
  T-cell / autoimmunity mechanism papers that Opus rejects because their step `meaning` ("autoreactive T cell activation
  that drives demyelination") has no "in general" admission. These genes are placed on step 1 *because* GO says they
  regulate T-cell activation generally, so the general papers arguably are the link. Decide whether to add an
  "(in general)" clause to the three MS gene meanings (as Alzheimer's MPO and Rett bradykinesia have), which would let
  the seeded papers (CBLB: 10646608, 20668237, 15308098; TNFSF14: 10754304, 12070288, 11748260) count and likely join
  all three. Blocked-on-Dan-shaped (a rule change). T1D CTSH is the same shape (cultured-cell apoptosis vs the
  autoimmune-destruction step). `docs/g3-joins.md`, "G3.17g-a-next-3", "G3.27".
  G3.27 (PubTator3 relation seeds, 31 new papers, Opus) moved none of these four (nor asthma TNFRSF11A): 10 quotes,
  none sound. CBLB, TNFSF14 and CTSH quotes were general T-cell or cultured-cell statements again; GATA3's three
  disease-specific quotes point against the link (GATA3 lowers EAE CNS inflammation, MS severity) and were turned down
  for not naming the step. So this decision is the main lever left; GATA3's sign may also need a second look. G3.21a-d-i-t-b-a-a added EAE- and T1D-specific citer
  sentences (CBLB `39726027`, a new primary: Cbl-b overexpression cut spinal-cord Th17 cells and raised myelinated
  fibres; `41126242`; CTSH 3 reviews): Opus turned all down for naming Th17, EAE or beta-cell apoptosis, though it took
  near-identical wording for CBLB's one sound paper, so the checker is not consistent here either.
- **G3.28-a Hand seeds get their own key in `symptom_placement.py`** (tiny, code; from G3.28). `cached = cached or
  HAND_SEEDS...` still files hand-found papers under `imported_pmids` "earlier quoted papers that name the symptom"
  when a link has none (QUALITY.md, Carbon F3). Now that `sentence_search.py` makes hand seeds routine, give them their
  own `imported_pmids` key; check `links --ids` still round-trips a committed file. Not folded into G3.28-b: it
  rewrites `imported_pmids` in committed symptom files, so run it when no search is editing them.
- **G3.28-e The other two links-file writers: same guard and `_notes`** (tiny, code; from G3.28-d). G3.28-d made
  `skeleton_links.py` refuse a file whose `_about` does not name it and keep a file's `_notes` and hand Lean imports.
  `symptom_placement.py links` and `parkinsons_step_links.py` still regenerate `_about` whole and rewrite any file at
  their path. Check whether any committed file of theirs carries hand prose in `_about`; if so, move it to `_notes` and
  give both writers the same rule (best in `scripts/evidence/links_file.py`). `changelog.d/2026-12-19-G3.28-d.md`.
- **C21-f A short chosen sentence can never be a quote** (tiny, code; from PR 369, Sol's late review). `find_quote`
  in `scripts/evidence/link_evidence.py` rejects any quote under 20 normalised characters, so a sentence a person stored
  with `sentence_search.py seed --from` ("IL-6 causes fever.", 18) reaches the extractor (PR 369 keeps its paragraph)
  but cannot pass the checker's text match. Let a quote that equals a link's `seed_sentences` entry skip the length
  floor, with a test.
- **G3.28-c Retire the `HAND_SEEDS` tables** (tiny, code; from G3.28-b). Since G3.28-b every links-file writer keeps a
  link's seeds on a rerun, so `skeleton_links.HAND_SEEDS`, `symptom_placement.HAND_SEEDS` and
  `parkinsons_step_links.SEEDS` only repeat what the files hold. When no running search edits them, check each entry
  is in its file's `seed_pmids`, move each table's provenance comments to `docs/g3-joins.md`, and delete the tables.
- **G3.15ah-f-b Rett syndrome: a second paper for reflux** (tiny, optional; from G3.15ah-f). Both reflux links rest
  on one guideline sentence (41964096). A primary Mecp2 enteric nervous system or gastric motility study (nitrergic
  signalling, oesophageal transit) that names reflux would firm it. `docs/g3-joins.md`, "G3.15ah-f".
- **G3.15ah-f-c Rett syndrome: a second paper for kyphosis and short stature** (tiny, optional; from G3.15ah-f-a,
  PR 569). Both joined on one 2009 Mecp2-null mouse paper (19414073), with no measured spinal angle and no human
  cause. A Mecp2 study with a measured curve or body length, or a Rett growth study that names MeCP2 loss as the cause,
  would firm them. `docs/g3-joins.md`, "G3.15ah-f-a".
- **G3.15ah-c Rett syndrome: autonomic signs (note, not a task yet)** (from G3.15ah-a). Abnormal T-wave and coldness
  need an autonomic dysfunction step the skeleton lacks (prolonged QTc and reflux joined without one in G3.15ah-f, so
  it is now worth 2 of 46, not 4). Not added, by instruction: decide whether one
  hand step (autonomic dysfunction, off Brainstem Respiratory Circuit Dysregulation or Altered Neuronal Calcium
  Signaling) is worth 2 of 46 symptoms. `docs/g3-joins.md`, "G3.15ah-a".
- **G3.21a-d-i-f Alzheimer's: PLCG2 is joined but contested** (small; from G3.21a-d-i-d). 3 supporting papers
  (32514138, 32917267, 41066163) and 2 refuting (41066163: the knockout's cytokine response was like wild type;
  review 41507916: loss-of-function M28L raises TNF-α). 32917267's quote cites 32514138, so independent support is
  exactly 2 papers. A person's read, or a primary paper on PLCG2 knockout cytokine secretion (Andreone 2020's own
  full text is not open), would settle it. `docs/g3-joins.md`, "G3.21a-d-i-d".
- **G1.9i-d Size lowers the ratio, by proof** (code, small; from G1.9i-b). `equationEffect` now proves the 7 effects
  that sit on an equation; `aqa-3.3.1-1.f` (size lowers the ratio) and `aqa-3.3.1-2.a` (body size lowers it) are
  still axioms. The cube gives it: `aqa-3.3.1-1.u` (ratio = 6 / L) yields L lowers the cube's ratio, but nothing yet
  ties the cube's ratio and side length to `sa_v_ratio` and size. **Next step:** decide whether a cube-model link
  (is_a, or a "modelled by" relation) is worth a claim; low value, G1 counts the row whole already. Also:
  `scripts/search/closure.py` does not know `equationEffect`.
- **C16-e Measure the 15 unmeasured Attack/Attack2 modules, then split the next peak** (code, small; from C16-d).
  Measured so far (peak resident, `/usr/bin/time -v`): `Attack2.Neurogenesis` 5.9 GiB (set by `one_out_S2`, 5.5
  alone), `Attack2.Amyloid` 5.4 GiB (theorem unknown; `am18_cascade` was 9.8 alone before C16-c split it),
  `Attack.Neurogenesis` 4.4 GiB. Unmeasured: `Attack.{Amyloid, Chemiosmosis09, Hpylori, Junkdna, Rediscovery,
  Rivals03, Sirtuins, Weights10a}`, `Attack2.{Chemiosmosis09, Hpylori, Junkdna, Rediscovery, Rivals03, Sirtuins,
  Weights10a}`, `Proto.AttackRules`. They are cached, so use `scripts/dev/lake.sh env lean <file>`, not `build`; each
  takes 7 to 37 min, so plan two or three sessions. Any module over 6 GiB: `theorem_peaks.py` its theorems in groups of
  6, then `decide_each` (now splits `filter` and `filterMap`) on the heavy ones (`changelog.d/2026-12-18-C16-d.md`).

- **C19-a Retire "In progress" edits as a conflict source too** (tiny; from C19, PR 276). Claims and releases still edit
  the same few lines of `TODO.md`; if they keep colliding, move them to `claims.d/<task>.md` the same way. Watch first.
- **C19-b Point old "see CHANGELOG <date>" references at fragments** (tiny, optional; from C19). Docs and Lean comments
  say "CHANGELOG 2026-10-27 (M1)"; `ls changelog.d/2026-10-27-*` finds them, so only fix if someone gets lost. Lean
  comments left alone on purpose (editing `Derivation.lean` rebuilds most of the library).

- **G3.15ad-d Should a chain ending at a step-symptom count for the steps share?** (decide, tiny; from G3.15ad-b). PR 261
  keeps such a step a step: branches that end there do not light the steps on them. Today no chain ends at one of the 4
  (CF's 3 sit mid-chain; Fabry's is step 1), so it moves nothing now.
- **G3.21a-d-f-c Alzheimer's: tangles -> nigral neuron loss rests on 2 general tauopathy papers** (small, maybe a
  decision; from G3.21a-d-f-a). 3 for (17031655 Alzheimer's; 31689387, 38006313 general) / 2 against (40042515,
  8766873, both Alzheimer's autopsy series; 40042515 ties the loss to TDP-43). If only Alzheimer's evidence should
  carry this link, parkinsonism and extrapyramidal signs drop (15 -> 13 of 43). No DisMech TDP-43 or synuclein step
  exists to hang the node on instead.
- **C18-a Next evidence run: watch the extra full-text fetches** (tiny; from C18, PR 258). `run` now asks for the full
  text of every paper with a PMCID, not only open access ones, so expect more fetches (some refused, then the
  abstract) and one cache miss per link whose papers gained full text. On the next `--keep-earlier` rerun, check that
  kept full-text quotes stay found.
- **G3.22-a Rerun `paper_versions.py` after each gene search merges** (tiny; from G3.22, PR 230). It pins preprints to
  their articles from PubMed for every PMID in our evidence. Done for PRs 228, 229 and 236 (no new pair; 3,991 PMIDs
  after G3.17n, G3.22-a). Next run: after G3.17b-a or e-a merges (G3.17d-b added no sound PMID) (`uv run python scripts/evidence/paper_versions.py`,
  commit new rows, rerun `g3.py`).
- **G3.22-b Do later versions of one review count once?** (decision, tiny; from G3.22). PubMed links Cochrane updates
  by `UpdateIn` as it does preprints. G3.22 pinned one pair by hand (CD008482, cystic fibrosis) and collapses only
  preprints automatically. Should every `UpdateIn` pair count as one paper? Check how many links it would touch first.
- **G3.21a-i CAD: should an LDL-C-lowering drug count on the subendothelial-LDL-retention step?** (decision, small;
  from G3.21a, PR 249). Bempedoic acid (ACLY inhibitor) was placed on CAD step 2 but turned down: its quotes report a
  fall in *circulating* LDL-C, not reduced LDL retention/lesion lipid in the artery wall (the step's endpoint). Lowering
  circulating LDL does lower retention by the response-to-retention mechanism, so either (a) credit LDL-C lowering on
  this step directly, or (b) add a separate LDL-C -> retention link and state bempedoic acid against LDL-C. Decide,
  then regenerate. Would also let statins/PCSK9 inhibitors join if CAD's drug list grows.
- **G3.21a-o Colorectal: the floor is now symptoms (14.8, 8 of 54); the next lever is the "presents with" decision**
  (decision; from G3.21a-n-a). G3.21a-n-a joined APC (genes 9 of 55, 16.4), lifting genes above symptoms, so symptoms
  (8 of 54) set the floor. CRC's remaining frequent-or-more checklist symptoms are straight presenting-symptom lists D5
  rejects (no stated mechanism), so raising symptoms needs the disease-level "presents with" rule — the same pending
  Dan decision as G3.21a-m (Blocked on Dan). The gene ceiling under D12 stays ~9 of 55 (SMAD4 dual-role, TGFBR2 one
  short). Until "presents with" is decided, colorectal has no cheap lever. `docs/g3-joins.md` "G3.21a-n-a".
- **G3.21a-m Colorectal: does a disease-level "presents with" rule belong here?** (decision; from G3.21a-j, Blocked on
  Dan). The straight presenting-symptom lists that D5 rejects for CRC (and the ones Alzheimer's hits) would count if a
  disease could "present with" a symptom without a stated mechanism. Same question as the hemophilia item under Blocked
  on Dan; leave for Dan.
- **G3.21a-k Colorectal: encorafenib shows no opposition after the rerun** (tiny; from G3.21a-f, PR 257, Opus review).
  On the Europe PMC rerun the single-agent-BRAF-resistance paper (43091971) that refuted encorafenib on PubMed is now
  read as irrelevant to the encorafenib->WNT/RAS link and supports cetuximab instead, so encorafenib joins with 2
  supports and 0 refutes. That understates the well-documented monotherapy failure in mCRC (the BEACON rationale for
  encorafenib + cetuximab). A person checking the marks should weigh restoring a refuting entry.
- **G3.21a-g-a Colorectal: cetuximab's PI3K/Akt join is below the bar** (tiny; from G3.21a-g, PR 267). On step 11
  cetuximab has 1 sound support (PMID 43091971, a class-level review it shares with panitumumab) and 1 sound refute
  (PMID 16106023: gefitinib lowered Akt but cetuximab "had relatively little effect" in EGFR-mutant NSCLC lines), so it
  stays unsupported there; it is still covered via its step-4 join. Both kept supports are class-level review sentences
  ("EGFR antibodies such as ..."), not cetuximab-specific experiments. **Next step:** a person weighs the marks, or a
  rerun looks for a cetuximab-specific mechanistic PI3K/Akt paper in colorectal models; only then would cetuximab reach
  the bar on step 11 (worth little — cetuximab is already a covered treatment).
- **G3.20a Replacement products take the deficient gene's step** (small, low priority; from G3.20). The one class where
  a rule matched every hand pick: a drug that supplies the disease gene's own product (enzyme replacement, clotting
  factor, gene therapy; ChEMBL action EXOGENOUS PROTEIN, HYDROLYTIC ENZYME or EXOGENOUS GENE) sits on the gene's
  deficiency step (Fabry 3, Gaucher 3, alpha-mannosidosis 1, adrenoleukodystrophy 1, hemophilia A factor VIII 12). ChEMBL
  lists the substrate as the target, so the drug-to-gene link must come from ChEMBL's biotherapeutic component
  (UniProt). Worth doing only when the next batch of small diseases has such drugs; check
  `data/diseases/small_treatments.tsv` first. Bypassing agents (eptacog, emicizumab) are not this class.
- **G3.15ab Two judgement-call symptom terms from the G3.15x scan** (tiny; from PR 215). Alpha-mannosidosis open bite
  (HP:0010807; the malocclusion quote lists "anterior open bite" among findings caused by soft tissue and skeletal
  storage, as Fabry's turned-down cataract quote did) and achondroplasia recurrent otitis media (HP:0000403; the
  quote says "chronic middle ear effusion"). Read each against D5; map only if the quote names the term
  (`docs/g3-joins.md`, "G3.15x: a skeleton symptom whose sound quote names the checklist's term").
- **G1.13w 3.2.1.1-1's hedges for Haiku** (tiny; from G1.13v). 3 of 3 Haiku draws (and 3 of 3 on the old wording)
  miss F4, F6, F7, F8 because the claims hedge them: "in most cases: chloroplast has part granum", "in some cases" for
  the lysosome's three inputs and free ribosomes, "in most cases" for algal and fungal walls. Opus calls the row whole.
  Decide per hedge whether the biology needs it (a chloroplast without grana exists: bundle-sheath cells of C4 plants)
  or a plainer claim can state the fact; else leave it as the judge's reading, as G1.13q.
- **G1.13y Retired CL terms in the textbook rounds** (tiny; from G1.13v). R2 and R3 (and round 1) still ground
  animal cell on CL:0000548 and somatic cell on CL:0002371, so the closure keeps them as retired, and the stress pins
  in `Stress/GradeTerms.lean`, `AnnotationErrors.lean` and `SchemaGaps.lean` count on that. Decide whether the
  textbook claims follow G1.13v's grounding (cell in Metazoa; local somatic cell) and which stress pins then move.

- **G1.13x Releases and the ontologies we do not import** (decide; from G1.13s). The closure stays on the pinned
  releases. Open: move every ontology to new releases in one step (rerun the judges on rows whose read-back changes);
  46 A-level curies come from ontologies we do not import (ENVO 13, PO 8, TAXRANK 8, OBI 4, GENO 3, OBA 2, PCO 2, 6
  singletons) and 3 used CL terms are newer than the pinned CL (CL:0020080, CL:0020084, CL:4082001); importing ENVO
  and PO (21) is two `FILES` lines. Also whether actin should be `NCIT:C16258` (NCIT has a general actin class; PRO,
  GO and ChEBI do not) or stay local (`BLN:actin`). Every rerun of `collect_entities.py` can move stress pins that
  assume a term is absent: build `Attack2` and `Diseases` too.
- **G1.13q-a "often" between some and most** (decide; from G1.13q). `Quantifier` has `some` and `most`, read back as "in
  some cases" and "in most cases". Pinned facts say "often" (3.8.2.3-1 F5, F7; also 3.6.2.2-1 F2, 3.3.2-2 F6, F7), and
  Haiku now reads "in some cases" as short of "often" on 3.8.2.3-1 (3 of 3 draws; F5 was stated on the old draws, F7 has
  been missed since G1.13n). Opus calls the row whole. Options: an `often` quantifier (core change, slow rebuild);
  reword those facts to "can"/"some"; or leave as the judge's reading. Not worth `.most` on F5, F7: it overstates.
- **D-tasks: carry out Dan's 2026-12-13 decisions** (see "Decided (Dan, 2026-12-13)"). Suggested grouping, one PR
  each: (i) done, PR 102; (ii) D1 + D5 + D14
  "beside the share" columns in g3.py; (iii) D7 + D15 + D8 + D10 in the G2 scripts; (iv) D11 protein form in the core
  (done, PR 104); (v) D16 = G1.13b to h (bulk, merge route); (vi) D17 Kimball import and re-basing.

- **G3.14 Check the own-syndrome list beyond Parkinson's and RA** (tiny; from PR 102). D6's rule needs a hand list
  (`OWN_SYNDROME_SUBTYPES`); PR 102 added Muir-Torre (colorectal cancer), coronary arterial fistula (CAD), CF-gastritis-
  megaloblastic anaemia (CF), 17q11 microdeletion (NF1), congenital lobar emphysema and SCNN1 bronchiectasis (COPD).
  Left in, to weigh: anal canal tumours and pseudomyxoma under colorectal cancer, idiopathic bronchiectasis and diffuse
  panbronchiolitis under COPD, Felty syndrome under RA. MONDO alone cannot pick them: a second MONDO parent outside the
  disease finds 4 of Parkinson's 8 and flags Felty and rheumatoid vasculitis.
- **G3.15z-e Cystinosis: a second paper for the four one-paper joins** (tiny, later; from G3.15z-c). Neurologic
  deterioration (11121245) and tubulointerstitial morphology (21525165) rest on one paper each, and the second is a
  general sentence about glomerular proteinuria, while cystinosis proteinuria is first tubular. Not needed for the
  small-disease bar; it would harden the 90.2 percent. The other 9 unjoined terms have all been searched (G3.30a-
  cystinosis-next-g, G3.15z-c); only a ruling moves them.
- **G3.15ad Rett syndrome: make the trofinetide join sound** (small; from G3.15aa, PR 222). It rests on one review
  quoting the sponsor ("increased branching of dendrites", 37568516); the lead turned down 39020317 as vague. Read the
  primary preclinical papers (37568516's refs 35 to 38; NNZ-2566 in Mecp2 or Fmr1 mice) as hand seeds, or rerun with
  Europe PMC's most-cited order once it is back. Does not move a share today (symptoms set Rett's lowest). G3.15ae
  looked: the one primary NNZ-2566 spine paper (25613838, Fmr1 mice) lowers excess spines, the wrong direction, and
  Europe PMC finds no primary Mecp2 paper; the Mecp2 data seem the sponsor's. Likely needs Dan to accept a review.
- **G3.15af Rett syndrome: a person rereads 6 weak joins** (tiny; from G3.15b, G3.15ac). Constipation (opiates'
  enteric excitability, 21181441), gait (a Parkinson's review, 42349894), hedged seizure and sleep quotes, and G3.15ac's
  two: absent speech (24605086, a turn-down undone: one cause for a list of symptoms) and autistic behaviour (toxicant
  mouse and rat models, 34781058 and the hedged 33550075). `docs/g3-joins.md`, "G3.15ac".
- **G3.15s Do quotes about another disease join a symptom?** (tiny check; from the PR 162 landing). Alpha-mannosidosis's
  frontal bossing and thoracolumbar kyphosis joined on quotes about pycnodysostosis, achondroplasia and the
  mucopolysaccharidoses. The meaning allows "in this disease or in general", but a sentence about one other disease
  is neither. Count how many joins across the small diseases rest only on such quotes, and say whether D5 needs a line.
  Gaucher disease: none of its 10 (G3.15o); seizure rests on one general epilepsy sentence that names Lafora disease.
  Adrenoleukodystrophy: none of its 2 since G3.15o (1 before); hyperpigmentation gained a general and an X-ALD quote.
- **G3.15v Alpha-mannosidosis: general storage sentences for the 9 other-disease joins** (small; from G3.15u). Its own
  papers list its signs but never say what causes them (G3.15u: 221 papers, 11 new quotes, 0 sound), so if Dan takes
  the proposed D5 line the 9 joins (macroglossia, atypical behaviour, dysostosis multiplex, hypotonia, frontal
  bossing, pneumonia, scoliosis, skeletal dysplasia, craniofacial hyperostosis) can come back only on general
  sentences. **Next step:** only after Dan rules on D5: rerun the 9 links with a `query_filter` for lysosomal or
  glycoprotein storage in general (not a named other disease), Opus extractor and recheck as G3.15u.
- **G3.15j Alpha-mannosidosis: storage to the three grouping steps** (small; from PR 152). Storage to the
  neurological, immune and skeletal groupings has no sound quote (5, 2, 0 quotes), so 20 of 21 chains start at a
  grouping, not at MAN2B1. The seed review's oligomannoside and IL-2 receptor sentence (PMID 18651971) was turned
  down for naming the oligomannosides, not their storage, and for "speculated". **Next step:** decide whether the
  stored oligomannosides name the storage step (widen the meaning), then rerun storage to each grouping at 48 papers.
- **G3.17-go-refresh Refresh the pinned GO/GAF release so GO-placed genes get experimental seeds** (decide + bulk;
  from G3.17-gaf, PR 277). The pinned human GAF (UniProt 2026-07-28) places 6 of G3.17j's 14 genes by homology/IEA
  only, so no experimental paper is cited; live GO (2026-12) has `IMP`/`IDA` PMIDs on the same terms (FGFR4 17664243,
  HNF4A 15761495, IGF1R 19406747, NKX6-1 21108535, ACSL1 23024797), and FGFR4's is Haiku-sound. A GO/GAF bump would
  seed those searches, but it also shifts G2's gene counts, breadth and the is_a closure, so it is cross-cutting.
  **Next step (Dan's call):** decide whether to bump the pinned GO/GAF release; if yes, re-import, re-measure G1/G2/G3,
  then rerun G3.17j/g/h/c. Not worth a `--seed-pmids-from-gaf` option: it would read the same stale snapshot.
- **G3.17j Type 2 diabetes: the 14 GO-placed genes with no sound quote** (bulk; from G3.17a, PR 125). ACSL1, FBXW7,
  FGFR4, HNF4A, IGF1R, IL12B, LPL, MTNR1B, NKX6-1, PDE3A, PGM1, PNPLA3, PTPN22, WFS1. Several sit on a weak step (LPL,
  PNPLA3, PTPN22, IL12B need adipose inflammation; FBXW7, WIPI1 on mitochondrial dysfunction); HNF4A, MTNR1B, WFS1
  and NKX6-1 are strong biology that 12 papers missed. Try 24 to 48 papers or a second step (HNF4A, NKX6-1, WFS1 on
  beta-cell insulin secretion, step 5) before dropping. The gene ceiling is 36 of 243 (14.8 percent) by curated GO.
  G3.17-gaf (PR 277): the GAF PMIDs behind the placements reach the bar for 0 of 14 on their own (same 0 as search,
  $0.002), so paper discovery is not the bottleneck; 6 have no experimental seed in the pinned GAF at all. Lever is a
  GO refresh (G3.17-go-refresh), not more papers or a new seeding route. **G3.21a-d-i-t-b-a-a-c (PR 539) joined 6 of
  the 14** (HNF4A, NKX6-1, WFS1, MTNR1B, FGFR4, FBXW7) by citation-sorted title search, so the search was the
  bottleneck after all; the rest are in G3.21a-d-i-t-b-a-a-c-a, -b, -c. **G3.17j (PR PENDING) joined IGF1R** (14th
  gene) after flipping its sign raises -> lowers (resolves -b), genes 33 -> 34 of 243 (13.6 -> 14.0 percent). **Next
  step:** no pure-evidence genes remain; the last two routes are parked design decisions for Dan (ACSL1/PGM1 targets,
  G3.21a-d-i-t-b-a-a-c-a; LPL off-GO hand link, G3.21a-d-i-t-b-a-a-c-c-lpl). Reopen only if a target node is added.
- **G3.17c-next TNFRSF11A asthma: one strong paper short** (tiny; from G3.17c, PR PENDING). TNFRSF11A is linked on
  airway remodeling with 1 sound paper (PMID 39155739, Tnfrsf11a +/- mice attenuate HDM remodeling); a 2nd
  independent asthma airway-remodeling paper (RANKL/RANK -> remodeling) would join it. RUNX1 stays unsupported (its
  only quote names EMT, not remodeling). **Next step:** rerun `link_evidence.py` for G-TNFRSF11A at more papers / hand
  seeds from the RANKL-asthma literature (`docs/g3-joins.md`, "G3.17c"). PubTator3 relations gave one new paper
  (16819280), no quote (G3.27).
- **G3.17o-next GUCY1A1/PDE5A coronary artery disease: searched, no quote** (tiny; from G3.17o, PR PENDING). Both are
  real CAD genes placed only by Reactome Hemostasis; a 12-paper Haiku+Opus search found no sentence saying the gene
  changes coagulation (their evidence is vascular tone, platelet function, GWAS), so no hand link was kept. **Next
  step:** optional — retry GUCY1A1 on an endothelial/platelet step with queries about NO-sGC-cGMP and platelet
  aggregation, or drop for good.
- **G3.17t-next GAK: decide step 28 or drop** (decision, tiny; from G3.17t). VPS13C joined (G3.17t, PR 184: genes 27
  of 39). GAK stays short after 45 papers: no quote says changing GAK itself changes the synaptic vesicle cycle; its
  knockout papers show general clathrin-mediated-endocytosis loss (and lethality), and the synapse-specific defect is
  auxilin's (DNAJC6, 20160091). Decide: accept a GAK-knockout → clathrin-uncoating quote as the vesicle-cycle
  mechanism (a decision row widening the meaning), or drop GAK (`other`). Either way the gene ceiling is ~28 of 39, so
  since G3.13o-b (PR 505) genes (27 of 39, 69.2 percent) set Parkinson's lowest share, just under symptoms (41 of
  58, 70.7), so a GAK join would move the floor back to symptoms. G3.17t-next-a (PR 509) ran two PMC sentence
  searches (686 papers): no sentence changes GAK itself and reads out the synaptic vesicle cycle (the synaptic work
  is auxilin's, DNAJC6), so searching more will not join it; only widening the meaning to clathrin uncoating or
  endocytosis in general would (18434600, 25107275, 22563501 then candidates). See Blocked on Dan ("G3.17u").
- **G3.17u Parkinson's: 11 checklist genes with no Parkinson's mechanism** (decision, from G3.17s). HIP1R and BST1
  (dropped, G3.17f, q); PACRG, DDOST and SLC2A13 (next to PRKN, PINK1 and LRRK2 at their loci); FLG and HRNR (skin);
  TMEM163 (zinc export); SIPA1L2, IGSF9B and ENSG00000288636 (no known function). Searching them is unlikely to
  pay: genes stop near 28 of 39 (71.8 percent), so Parkinson's cannot reach 90 percent on genes under D12. See
  Blocked on Dan.
- **G2.8g Reactome range ends it does not know** (decision, tiny; from G2.8f, PR 116). Reactome writes -1 for an
  unknown range end on 66 proteins (77 reactions; the only loss in 19). They keep their Reactome id and `is_a` their
  accession. Options: accept as lost, or give `ProteinForm` an open end (`Option Nat` per end; a core change, Dan's call).
  Also check the 22 ranges past today's UniProt length (`reactome_import_summary.json`, `protein_forms`): pin the
  sequence version BioPAX used, or note them as Reactome's.
- **Next Reactome levers after G2.8h: G2.8g** (range end unknown, 77 reactions; only loss in 75), then G2.8h-b
  (entity without id, 37; only loss in 34). They stand between 1,779 and 1,894 reactions in full.
- **G2.8i Reactome's least unit count of a polymer** (decision, tiny; from G2.8b). Reactome says "at least 3" for
  21 of 34 polymer units (K63polyUb, BCL10 oligomer), never "at most"; the core's `.count` is exact, so G2.8b states
  `has_part` only. Options: accept, or a lower bound on `count` (core change, Dan's call). Counts are in
  `data/immunology/reactome_polymers.json`.
- **G2.8h-a Send the Reactome slip report** (Dan, tiny; from G2.8h, PR 234). The draft is in
  `docs/g2-reactome-import.md`, "G2.8h": "MV dsRNA intermediate form" (R-MVI-9013943) links to DNA, not dsRNA; the cell
  surfaces link only to "molecular entity".
- **G2.8h-b Nucleic-acid forms for viral RNAs** (design then code, small; from G2.8h). 37 reactions keep "entity with
  no id" (only loss in 34): RNAs that share a sequence record (SARS-CoV-2 cap-0 and cap-1 subgenomic mRNAs on
  NC_004718.3; hRSV genome and antigenome on KT992094). Proposal in the doc: record + strand + 5' end + segment, like
  D11; nc886 and 18S rRNA via RNAcentral; Ig loci by NCBI Gene (moves nothing alone); 7 have no usable id.
- **G1.12g Retire stale selector choices** (tiny; from G1.12d). A kept choice never leaves while the row's text is
  unchanged, so a weak early pick stays. Before a big rewrite of a section's claims, run
  `select_claims.py run --fresh --rows ...` on that section only and rejudge, rather than all 301 rows.
- **G1.9l-c "Far more possible sequences" (3.1.5.1-6 F2, Opus)** (small; from G1.9l-a). The row is whole on 3 of 3
  Haiku draws; the Opus second judge, which counted F2 on the same claims before, now says `.less` (a DNA strand has
  fewer possible sequences than a polypeptide) is short of "far fewer". A ratio (20^n against 4^n) as an equation, or
  a quantity "much less", would say it; weigh against judge noise (one Opus draw). `docs/g1-judge.md`, "G1.9l-a".
- **G1.9l-b Evidence on the 5 revisions and the rivalry** (small; from G1.9l). `Revision.settledBy year` reads the record, but the
  A-level revisions carry none. Enter Avery 1944 and Hershey and Chase 1952 (DNA), Koshland 1958 (induced fit), each
  once, on the side it bears on, with quotes checked; then `settledBy` gives the year each revision was borne out, and
  the G1.9l-a rivalry (DNA against protein) its verdicts by year.
- **G1.9i-i 3.3.2-1 whole only on the Opus tie-break** (low value; from G1.9i-f). Haiku 1 of 3 since the true hedges
  went in (3.3.1-1 is 3 of 3 again since G1.9i-g, PR 615; G1.9i-e, 3.3.1-3, settled there too); the in-part draws read "in most cases" as weaker than the row. Only worth a try if the
  judge prompt is changed for hedges in general (3.2.1.1-1 and 3.8.2.3-1 have the same objection, G1.13v, G1.13q-a; so has 3.6.2.2-3 since G1.9i-j, in part for Opus too: F6 says one impulse "always" fires a muscle fibre, the true claim "usually").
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
- **G2.9l-b Six G2.9f rows with no immune feature to cite; recheck once a year** (small; from G2.9l). BRCA1, RAD51C
  and XRCC2 (Fanconi-like subtypes whose few reported patients lack marrow failure), FANCL (its case report gives
  normal blood counts, PMID 19405097; Vetro 2015's died at birth), THBD (a thrombophilia) and the NLRP1 vitiligo
  susceptibility row (only risk statements; the one systemic-symptom quote is about NADED, another NLRP1 disease).
- **G2.7 note from G2.9f:** check DBR1's accepted quote (PMID 39636299): it describes a patient of the DBR1 brainstem
  encephalitis series (Zhang 2018), while the row's OMIM disease is the xerosis and growth failure syndrome (620510).
  31 of G2.9f's 85 accepted papers are author statements (`EPR`); sample them too.
- **G2.9h-d IRAK1 and SEMA3E: no immune feature in any paper; recheck once a year** (small; from G2.9h-b). IRAK1's only
  case report (PMID 28069966) says the boy "did not suffer from invasive bacterial diseases" and his blood cells
  responded normally to TLR agonists (HPO's only TLR term is neutrophil-specific). SEMA3E: the 2004 letter (PMID
  15235037) is PDF-only in PMC behind a bot wall, but a 2021 review (PMID 33257998) says of the 2 SEMA3E patients "neither
  were reported to have a thymic defect", and IUIS 2024 gives their T cells as "Unknown". Rerun a Europe PMC search
  for a new case report; until then neither row can gain. TRAF3 (deficiency row) waits on D7 (Blocked on Dan).
- **G2.7 note from G2.9h-b batch 3:** ERN1's symptom rests on one review sentence (IUIS 2024, PMID 41608114); Opus
  turned down the case report's own sentence (PMID 38071801) because it does not say the affected members carry the
  variant. Read the paper's pedigree (J Autoimmun, closed access, no PMC copy: needs a library copy). POLE2 and
  POU2AF1 rest on reviews of letters with no abstract.
- **G2.9h-c OAS1, OAS2 and RNASEL deficiency: no HPO term for MIS-C** (small; from G2.9h). The shared case report
  (PMID 36538032) gives MIS-C, and both checkers turned down "systemic autoinflammation" (HP:0033428) as a stand-in.
  Look for a term the paper's patient tables state (fever, myocarditis, a raised cytokine or CRP: check which count as
  immune), or ask HPO for a MIS-C term. Up to 3 rows gain.
- **G2.13e-a Recessive STING1 SAVI: a sentence that ties an immune feature to the homozygous patients** (small; from
  G2.13e). HPO's and DisMech's SAVI phenotypes all come from dominant cases, so only the recessive series (PMID
  36275728, PMC9583393) is seeded. Haiku turned down both terms, rightly: recurrent airway infections (HP:0002205) are
  given for "this family", and "IFN scores" are a gene-expression score, not a circulating interferon (HP:0011116).
  Try antinuclear antibody positivity (HP:0003493; patients 1 to 3 had ANA up to 1:5120, but the sentences name no
  gene) through a hand-chosen seed sentence, or the plasma IFN-beta1 sentence on the Alghamdi family ("in homozygous
  carriers"); the case paper itself (Alghamdi 2020, ref 14) may name the gene in the same sentence. One row gains.
- **G2.7 note from G2.13d:** sample the 9 paper steps (`data/immunology/iei_paper_steps.tsv`) first. FAT4 and PAX1
  each rest on one review sentence (FAT4's about mice); SAMD9L's and RNU7-1's include reviews too. Does the paper's own
  data show the step?
- **G2.9i Three remaining ambiguous rows** (from G2.9g and G2.13c). POLR3A and SH2B3 fit no available candidate
  by inheritance. TRAF3 awaits the OMIM override decision under Blocked on Dan.
- **G2.16f The 16 cells G2.16e left out, after two phrase searches** (deep, small; from G2.16f, PR 157 and PR 264).
  10 lack only a lineage quote, and all 10 wait on Dan's name-entailed question (Blocked on Dan): mature eosinophil, B
  cell, CD4-positive helper T cell, CD4-positive alpha-beta T cell, CD8-positive alpha-beta T cell, mature NK T cell,
  mature T cell, precursor B cell, activated CD4-positive alpha-beta T cell, and now B cell, CD19-positive (its
  function joined in PR 264).
  **Next step:** if Dan says yes, rerun the Opus recheck with that reading on the Haiku-unsound seed quotes of
  `data/evidence/immune_cells-lineage/marks.tsv` (CD4-positive helper T cell: 4; B cell: 3; mature NK T cell: 2), which
  needs `confirmed()` to accept a quote Haiku marked unsound when Opus marks it sound under a recorded rule.
  The other 6, each with what PR 264 found (seeds in `cell_lineage_seeds.tsv`, which now names the statement):
  - **G2.16f-a DN4 thymocyte, one more phrase round** (tiny). Its one quote names pre-Tα (Ptcra, PMID 36202870), a
    subunit, not the pre-TCR complex, so Haiku turned it down. Try "pre-TCR" beside "DN4" in older reviews
    ("DN4 cells ... surface pre-TCR", "pre-TCR-expressing DN4"), 2 seeds so far. +1 cell if one sentence is found.
  - **G2.16f-b Is NKT2 CL's "CD4-positive type I NK T cell secreting interleukin-4"?** (decide, tiny). Papers call the
    IL-4 and IL-13 secreting iNKT subset NKT2 and say "NKT2 cells are mainly CD4+" (38040679), "all NKT2 cells
    express CD4" (37258582). CL lists no such synonym, so the checker will not match the name. If yes, add NKT2 to the
    statement's meaning and rerun its 2 links (seeds are in). It still needs a lineage quote (CD4-positive type I NK T
    cell), likely name-entailed.
  - **G2.16f-c Report Gr1-high myeloid suppressor cell's marker to CL** (step out, tiny). CL gives it high Ly6C2;
    papers say Gr-1-high MDSCs are granulocytic, Ly6G-positive and Ly6C-low (37058540, 33430105, 33643317). No paper
    can support the axiom, so the cell cannot count until CL changes it (or a Ly6G candidate marker is pinned, which
    needs Dan: it would replace a CL axiom). Its lineage quote ("Gr-1hi ... MDSCs express CD11b ... but not CD11c",
    32932705) is name-entailed: Haiku sound, Opus not.
  - **Leave:** the 2 CD4/CD8-intermediate double-positive thymocytes (papers call them transitional stages that DP
    thymocytes pass into, never a kind of DP thymocyte; 0 of 8 quotes sound from 10 seeds) and mature CD14-positive
    dermal dendritic cell (papers describe CD14+ dermal DCs as the less mature subset; 1 seed, no quote).
- **G2.7 note from G2.16f round 2 (PR 264):** CD69-positive double-positive thymocyte's lineage and marker both rest
  on one sentence, "The percentage of DP thymocytes expressing CD69, a marker upregulated in positively-selected
  thymocytes" (PMID 21455314, mouse); its subject is the parent, so it is close to the name-entailed line though it
  does not use the cell's name. Bone marrow macrophage's F4/80 quotes are flow gates in brackets after the name
  (41364872 from leukemic mice; that paper also uses cultured bone marrow-derived macrophages elsewhere). Adipose
  macrophage's lineage quotes list it among tissue-resident macrophages (reviews, no species). All mouse or unstated.
- **G2.7 note from G2.16f:** regulatory T cell counts on 3 quotes (2 more are about chickens and are left out), all
  "Tregs are a subset of mature T cells" in so many words; none names CD4, CD25 or Foxp3, so they are about Tregs as a
  whole (unlike PMID 15032588, rejected in PR 95). PMID 34440235 is a general sentence in a mouse study's introduction,
  marked species not stated; PMID 38129374 is marked human from its myeloma review's context. Leukocyte's PMID 34099704
  is an appositive in a mouse paper's introduction ("In leukocytes, specialized motile cells that perform immune
  surveillance"). All 8 Opus answers were written by the orchestrator (Opus 5.5) as the audit, cached as "opus
  (orchestrator audit)".
- **G2.7 note from G2.16b and G2.16d:** sample the 49 stated quotes in `data/immunology/cell_quotes.tsv` (51 less 2
  other species). 19 are about mouse cells, 20 name no species; several state the cell's lineage only through a list of
  subsets ("divided into DN1 to DN4", "T cells are divided into alpha-beta or gamma-delta"). G2.16d's
  cytotoxic T cell quote (PMID 42953139) says "CD8 T cells", not alpha-beta, and names no species though marked human.
- **G2.17l Monocytoid B cell has no candidate function** (step out; from G2.17h). Reviews call it a likely (atypical)
  memory B cell (PMID 37080839) and state no function; D9 rules out marginal zone B cell's. Leave it unless a review
  names one.
- **G2.7 note from G2.17h:** 19 candidate-function quotes count (a rat one is left out); 14 name no species, mostly review sentences (many 2026 PMIDs
  42xxxxxx). Centrocyte's PMID 42669881 says "LZ B cells", not centrocytes by name; thymic cortical macrophage's PMID
  40666538 says "macrophages ... in the cortex" with the thymus only from context. Centroblast quotes are about
  centroblasts in general, while CL defines centroblast in the lymph node (tonsil centroblast is its own term; PMID
  8006591, on tonsil Bm3 cells, was rejected under D9).
- **G2.17j T1 B cell and tonsil centroblast** (decision; from G2.17d). T1 B cell's papers call the cells "recent bone
  marrow emigrants", which Haiku and Opus read as origin, not migration as a function: no sound quote in 24 papers.
  Tonsil centroblast's 3 Haiku-sound quotes are about centroblasts or dark-zone B cells in general; Opus rejected all
  as a broader population. Both fall to the parent stand-in question (G2.17e): centroblast's somatic hypermutation
  would cover tonsil centroblast at once. **D9 (Dan, 2026-12-13): no stand-in; tonsil centroblast needs its own quote.**
  T1 B cell now has its own function quotes (B cell selection, 2 reviews, G2.17e batch 5); tonsil centroblast remains.
- **G2.7 note from G2.17d:** CD8 CD25 Treg rests on one human paper about FOXP3-edited CD8 T cells (CD8 EngTreg,
  PMID 43105717): are engineered cells the CL cell? Mature cDC's human quote says "mature CD208+ DCs" (PMID 41410751),
  not conventional DCs by name. Splenic marginal zone macrophage's PMID 3888828 is mouse by its antibody (ER-TR9), not
  by its abstract's words (`cell_function_species.tsv`).
- **G2.19 tasks: the processes share after the route study** (`docs/g2-processes-route.md`; ranked, each about an
  hour). G2.19a, b landed (PR 183): processes 311 of 662 (47.0 percent; 313 since PR 187's cell functions), so cells (40.1; 42.2 since PR 187) set G2 again, and the G2.18
  cell tasks move G2 now. `import_go.py --gaps` prints the groups; after G2.19b the narrower-process and regulation
  rules also see the new statements, so groups 4, 5, 8 and 9 are 70, 86, 24 and 132 (the doc's 67, 89, 21, 135).
  Code tasks: Opus or Sol.
  - **G2.19c Mouse experiments for processes** (code, about 2 hours; expected gain 89: to 400, 60.4 percent;
    **after Dan's yes**, Blocked on Dan). MGI's experimental lines with a paper on the 662 terms (2,923 lines, 1,185
    genes, 1,479 papers), each stated for the mouse gene product in a mouse context as G2.17 did for cells, with the
    no-mouse share beside. Counts the 12 mouse-context cell statements too. Watch build memory: split modules as
    `import_go.py` does.
  - **G2.19d A broader process counts from a narrower one** (code; expected gain 85 after G2.19c, 75 without;
    **after Dan's yes**, Blocked on Dan). Emit the derived statement in Lean (is_a inheritance and RO's
    involved_in over part_of chain), carrying the narrower statement's evidence, and count it on its own line.
    `import_go.py` already prints the figure for today's statements (346).
  - **G2.19e Drop the 18 non-human terms from the processes list** (code, small; list 662 to 644, about 2 points;
    **after Dan's yes**, Blocked on Dan). In `build_lists.py`, from go-plus `in taxon` axioms (15 arthropod terms on
    hemocytes and the lymph gland, 2 plant resistance pathways and the plant hypersensitive response, bursa of
    Fabricius development). Print the 662 figure beside.
  - **G2.19f Checked quotes for processes nothing annotates** (bulk, batches of about 20; expected gain 6 to 8 per
    hour, 55 to 75 in all; after G2.19a). 135 missing processes have no annotation line in any of 20 species
    (central B cell anergy, tolerance induction in Peyer's patch, monocyte antigen processing and presentation).
    Start with those whose GO logical definition names one of the 576 cells (118 of the 351 missing after G2.19b):
    pin the pair in `cell_function_candidates.tsv`, run `cell_quotes.py candidates`; a sound quote counts the
    process and gives the cell a function. Seed the search with the GO definition's own paper where it cites one
    (164 do). Rule 5: Haiku with Opus recheck, as G2.17e; sample 10 first, since these terms are rarer in papers than
    cell names. Then the 21 processes only a regulator is stated for (group 8: NK cell cytokine production).
    **Batch 1 done (PR 231):** 22 of 24 counted (processes 314 to 336). Rule 5 sample (10 cells, 80 Haiku-sound
    quotes): Opus agreed on 73; all 7 misses were Haiku taking a narrower population (cultured DCs, liver
    macrophages) for the cell. Haiku is good enough with the Opus recheck; these terms were not rare in papers.
    **Batch 2 done (PR 273):** 18 of 22 counted (processes 336 to 354); Opus agreed on 84 of 94 Haiku-sound quotes.
    **Batch 3 done (PR 283):** 6 processes counted (354 to 360): 5 of its 11 processes, plus 1 of batch 2's 4 misses
    from a reviews round (T cell tolerance induction). Opus agreed on 20 of 23 Haiku-sound quotes, and on 2 of 2 in the
    reviews round; CodeRabbit then turned down helper T cell diapedesis's one quote (41342690: the transcellular route,
    whereas GO:0035685 is passage between tight junctions), so it is a miss again. After batch 3 the processes whose GO definition names a G2 cell are
    participates_in readings (G2.19g) or differentiation.
  - **G2.19f-a done (PR 284):** processes 360 to 364 (B cell and macrophage tolerance induction, lymphocyte mediated
    immunity, serotonin secretion by basophil). Still no sound quote: T and B cell tolerance induction in MALT, T cell
    tolerance induction to tumor cell, T cell antigen processing and presentation, helper T cell diapedesis (its one
    paracellular quote names only Th17 cells). Review statements now carry the GO definition.
  - **G2.19f-b decided (G2.19g-a):** the 5 G2.19f processes two reviews rounds could not find are no longer reread;
    they stay misses unless a primary paper turns up (seed it by hand, as G2.16f's phrase search did for cells).
  - **G2.7 note from G2.19f-a:** serotonin secretion by basophil counts on one review sentence (PMID 41248845);
    human basophils are generally reported to hold little serotonin (rodent ones hold it). Check it first in G2.7.
  - **G2.7 note from G2.19f batch 3:** the two leukocyte mediated immunity quotes only use the term ("shape
    leukocyte-mediated immunity", PMID 43090398, a review). The myeloid quote is "innate immune responses are
    primarily mediated by myeloid cells, including monocytes" (42967233). The mast cell apoptosis quotes are about
    cultured mast cells (bone-marrow-derived, or in a drug assay).
  - **G2.19g done (PR 288):** `cell_function_candidates.tsv` has a `rel` column (capable_of or participates_in);
    `# G2.19f batch 4` pinned the 25 participates_in readings and 20 count (processes 364 to 384). A participates_in
    target tells the checker the cell undergoes the process (CodeRabbit on PR 288). Of the 68
    processes still missing whose go-plus definition names a G2 cell, 35 make the cell (differentiation, commitment).
  - **G2.19g-a done:** round `g2.19f4-reviews` counted NK T cell proliferation (human), B cell homeostatic
    proliferation and macrophage homeostasis (species not stated); processes 384 to 387. B-1 B cell proliferation and
    B-1 B cell homeostasis stay mouse only; they count only under G2.19c (Dan's yes). A siglec-G quote (21070233) was
    turned down as a mouse finding that states no species.
  - **G2.7 note from G2.19g-a:** macrophage homeostasis counts on one review sentence (30579704, "tissue macrophage
    abundance"); NK T cell proliferation on one clinical paper (19273100, NKT expansion after DC injections).
  - **G2.19g-b Can the 35 cell-making processes count?** (decide then code; step-out from G2.19g). Differentiation and
    lineage commitment of a G2 cell (memory B cell differentiation, T cell lineage commitment) are defined by
    results_in_development_of (RO:0002296) or results_in_commitment_to (RO:0002348); the cell is the product, so
    neither capable_of nor participates_in fits. A quote such as "naive B cells differentiate into memory B cells"
    could state `process results_in_development_of cell`, which has the process, not the cell, as its subject. That
    needs a statement shape for the cells library. It is worth up to 35 processes (5 points).
  - **G2.7 note from G2.19g:** memory T cell activation (23470321), activated CD8 (38441967) and alpha-beta T cell
    proliferation (9531300) each rest on one paper; the activated CD8 quote is about cells treated ex vivo.
  - **G2.19f batch 5 done:** 22 processes on 12 cells from groups 8, 6 and 9 (18 count; processes 387 to 405 of 662,
    58.5 to 61.2 percent). Opus confirmed 65 of Haiku's 81 sound quotes; 2 `GO:0070238` (`activated T cell autonomous
    cell death`) quotes were rejected at lead read because both describe CD3/Fas-triggered AICD (`GO:0006924`).
    Mouse-only (1): `tolerance induction to nonself antigen`. No sound quote (3): `immunological memory formation process`,
    `granzyme A production`, `activated T cell autonomous cell death`.
  - **G2.7 note from G2.19f batch 5:** `myeloid leukocyte cytokine production` (41054306), `toll-like receptor 6
    signaling pathway` (11095740, Ozinsky 2000 abstract states no species) and `tolerance induction to tumor cell`
    (24217608) each rest on one quote whose species is `not stated`.
  - **G2.19f batch 6 done:** 22 clean human group-9 processes across 11 cells plus `g2.19f5-reviews` for batch 5's 4 misses
    (**+10 processes**, **405 to 415 of 662**, **61.2 to 62.7 percent**). `g2.19f5-reviews` confirmed 2 of Haiku's 6
    sound quotes; `39950084` (`CL_0000815-function`) was rejected at lead read (D9: `regulatory immune cells` /
    `CD4+CD25+Foxp3+ Treg cells` `CL:0000792`), recovering `granzyme A production` (`43214260`); `immunological memory
    formation process`, `activated T cell autonomous cell death` and mouse-only `tolerance induction to nonself antigen`
    remain misses. Batch 6: Opus confirmed 30 of Haiku's 37 sound quotes; 6 were rejected at lead read (`8270860`,
    `10688206`, `16448537`, `7673696`, `42184694`, `42840929`); 24 new quotes joined `cell_quotes.tsv` (including 1 from
    `g2.19f5-reviews`), plus 1 confirmed (`15681746` on `GO:0002404`) already pinned on child `GO:0002405`. Batch 6
    counted 9 processes, 3 mouse-only (`peripheral B cell deletion`, `mucosal tolerance induction`, `neutrophil dispersal`
    with zebrafish), and 9 misses; fixed `cell_quotes.stale_rows` and `cmd_recheck` to validate review rounds against
    their own cut links files.
  - **G2.7 note from G2.19f batch 6:** 6 newly counted processes rest on one unstated/human review quote (`granzyme A
    production` `43214260`, `B cell antigen processing and presentation mediated by B cell receptor uptake of antigen`
    `36159874`, `MyD88-dependent toll-like receptor 2 signaling pathway` `43151621`, `antigen processing and presentation
    following macropinocytosis` `16556257`, `monocyte migration into blood stream` `42189398`, `alpha-beta T cell
    activation by superantigen` `40983319`), and `fibronectin-dependent thymocyte migration` counts on `12072370` (plus
    2 mouse quotes).
- **G2.18 tasks: the cells share after the route study** (`docs/g2-cells-route.md`; ranked, each about an hour).
  Cells are at 264 of 576 (45.8 percent) since G2.16f round 2 (PR 264; 261 since PR 201); with PR 183 landed (processes 47.0) cells
  set G2, so each cell gained raises G2. Groups A to G are the doc's.
  - **G2.18b Markers for the 48 cells that lack only a marker** (bulk, 2 batches; expected gain 20 to 25; after
    G2.18a). Group B: plasmacytoid dendritic cell, M1 and M2 macrophage, Tr1, T-helper 22, helper T cell, the innate
    lymphoid groups, mast cells, 11 cycling cells. Pin one or two markers per cell from the CL definition text (about
    40 percent name one) or a review, seed with the definition's papers, then the G2.16b search and Opus recheck.
    If Dan says yes to "place or state where a marker would stand" (Blocked on Dan), do G2.18e first: 29 of the 48
    then count with no search and this task shrinks to 17 cells.
    **Round 3 done (PR 201):** a second candidate per short cell from phrase search of full texts (their definition
    papers have no open full text): mature basophil gained CD25 (PMID 36537621), splenic macrophage CHRNA7 (40613006),
    nasal/bronchial-associated lymphoid tissue macrophage F4/80 (35196817, mouse). **Next step (G2.18b):** 2 left.
    Gut-associated lymphoid tissue macrophage (CD163, dectin-1: papers name "intestinal" or lamina propria macrophages,
    its children, never GALT macrophages with a marker) and mesangial phagocyte (CD68, HLA-DR, Mac-3/LAMP2: papers say
    "glomerular" or infiltrating macrophages; the 1992 definition paper's "they ... display membrane Ia antigens" does
    not name the cell). Leave both unless Dan's place-or-state call (G2.18e) lands. The 4 cycling cells (mononuclear
    phagocyte, alveolar macrophage, dendritic cell, gamma-delta T cell) need new queries, not more papers (`REVIEW_SKIP` keeps
    them out of `block-reviews --block "G2.18b batch 2"`). Mucosal type mast cell is not pinned (tryptase refused by
    D9). **Round 4 done (G2.18b round 4, 2026-12-23): 6 of 7 gained by phrase search (cells 266 to 272); 10 cells now
    lack only a marker.** Ready as G2.18b-next below. Code gap: D9 missed type II NK T cell's CD161, because its parent's marker is PR "KLRB1-like protein", whose
    definition names no human gene (`import_cl.marker_gene`); the row was left out by hand.
  - **G2.18c Broad groupings: what is left after the phrase search** (small; from PR 174 and PR 189). The phrase
    search joined 3 of the 7 cells with a marker but no lineage paper. Mononuclear phagocyte's one quote ("the MPS ...
    a family of phagocytic mononuclear leukocytes") was rejected at landing: it names the system and restates the
    cell's name (CL_0000113-isa). The other 3 (myeloid leukocyte, immature T cell, immature alpha-beta T cell) have no definition sentence that is not entailed by the name: papers write "immature
    T cells (thymocytes)" or "immature αβ T cells developing in the thymus", never that they are T cells (12 phrases,
    up to 30 papers each). **Next step:** they and mononuclear phagocyte wait on Dan's name-entailed is_a question (G2.16f, Blocked on Dan;
    rejected quote CL_0002420-isa). Lymphocyte is done: CD52 (PR 193) and, by the G2.16f phrase search, "Lymphocytes
    are mononuclear leukocytes" (PMIDs 36679773, 36343283; PR 201). Still no sound marker at 48 papers: professional antigen presenting cell (CIITA,
    HLA-DM; the search runs dry at 20 papers), PBMC and splenocyte (CD45: quotes only use "CD45+ splenocytes" as a gating
    label; a prefix like that picks a subset, whereas a phenotype in brackets after the name, "NALT macrophages
    (CD11b+F4/80+)" or "memory (CD95+) ... T cells", describes the whole cell type and counts: PR 201 landing), lymphoblast (CD71, CD30: one hedged CD30 quote rejected). All 4 also lack a lineage paper, so a marker alone
    would not count them; PBMC and splenocyte are defined by how they are prepared, so leave them. Not pinned: 6 cells whose function is only CL's own, with no paper (odontoclast, the 3
    intraepithelial T cells, CD8 Treg, double-positive blast); mononuclear leukocyte (lymphocyte holds CD45, and D9
    blocks a child's marker), bone marrow mononuclear cell, fetal thymocyte, resting double-positive thymocyte.
  - **G2.18d Tissue cells with a paper but no marker or function** (bulk, 3 batches of 18; expected gain 15; after
    G2.18a). Group C, 54 cells: lung, uterine, placental and brain-border macrophages, osteoclasts, resident memory T
    cells. Pin a candidate marker and a candidate function from the definition's own papers (full text), then search.
    **Batch 1 done (PR 179): 10 of 18 gained. Reviews round and batch 2 done (PR 187): 4 of batch 1's 8 short cells
    and 8 of batch 2's 17 gained. Batch 2 reviews round and batch 3 done (PR 190): 3 of batch 2's 9 short cells and 3
    of batch 3's 7 gained.** `block-reviews --block "G2.18d batch N"` now writes each batch its own links file and
    round (`cell_g2.18dN_review_links.json`, `g2.18dN-reviews`; add the round to `ROUNDS` and the block to `REVIEW_BLOCKS` first).
    **Batch 3 reviews round done (G2.18d3-reviews): 1 of the 4 gained (choroid epiplexus macrophage, SALL1).**
    **Next step:** batch 3's 3 short cells need new queries, not more papers. Peripheral blood lymphocyte (function
    kept; CD45 marker: the reviews-only queries found 0 papers). Peyer's patch lymphocyte (ITGB7, SELL: 19 papers, no sound
    quote; GALT immune response: 48 papers, 9 quotes, 0 sound). Stromal choroid plexus macrophage (CCR2 and antigen
    presentation: 48 papers each, no quote; its one kept antigen-presentation quote, PMID 35543803, is about rat cells,
    so it does not count). Still short from batch 2: memory Treg (function kept, no marker), kidney
    resident dendritic cell, hepatic pit cell, short lived plasma cell, segmented neutrophil of bone marrow, small
    intestine lamina propria lymphocyte; from batch 1: V1delta gamma-delta T cell, placental resident macrophage,
    metallothionein-positive alveolar macrophage, multinuclear osteoclast. Not pinned, as nothing D9 allows was found
    (reasons in the batch 3 header of both candidate files): band form basophil and eosinophil, the 2 odontoclasts,
    immature NK cell, MALT macrophage, immature microglial cell, Peyer's patch follicular dendritic cell, lymph node
    mantle zone B cell, exhausted T cell, M0 macrophage, Vgamma1.1+ Vdelta6.3- thymocyte. They need a new idea (for
    example GO's lack of a tooth resorption term, or Dan's place-or-state call, G2.18e), not another search.
  - **G2.18e Place or state axioms where a marker would stand** (code, small; gain 29 at once; only if Dan says
    yes). Import `part_of` and `located_in` to UBERON and the PATO state axioms on the 97 no-marker cells CL defines
    that way, as a fourth group printed on its own line.
  - **G2.18f `import_cl.py --gaps`** (code, tiny; gain 0). Print the doc's group table (what each missing cell lacks,
    and whether CL defines it by marker, place, state or part) so each batch can report by group.
  - **G2.18g Mouse sorting gates: sample done, stop (PR 232).** 0 of 10 gained all three quotes, so by rule 5 the
    other 59 group-F cells are not worth searching under today's rules. Opus turned down the lineage and marker quotes
    because gate names hold both ("Ly49H(+)NK1.1(+) NK cells", "Ly6C+MHCII+ monocytes"): papers use the gate as a
    label and never state it. Revisit only if Dan's name-entailed lineage call (G2.16f, Blocked on Dan) lands and is
    widened to markers in the name.
  - **Not worth doing:** more open search on group A's pinned cells (both rounds spent; phrase search does pay:
    G2.17e batch 8 gained 8 of 12, batch 9 7 of 18, batch 10 6 of 29); group G's 81 name-only cells (expected 5 for 6 hours); Cell Taxonomy as a marker import (4 of 24 sampled
    cells had the marker in the cited abstract; licence is academic use only; a fifth of it is CellMarker's rows).
- **G2.17e The other 84 CL-marker cells with no function in their definition (batch 10+)** (bulk, about an hour a batch;
  from G2.17e batch 9). **G2.18 (2026-12-14): stop here; the G2.18 tasks above pay more** (stood until batch 8 showed
  the phrase route pays; see its Next step below).
  **Rule 4 step-out (2026-12-13, Neon):** across all 171 cells with lineage, marker and paper but no function (163
  CL-marker + 8 HuBMAP-only), `cl-full.obo` and `cl-plus.obo` (v2026-11-13) have **0** `capable_of` (`RO:0002215`),
  `capable_of_part_of` (`RO:0002216`) or `participates_in` (`RO:0000056`) axioms; `go-plus.json.gz` references 3 and
  `go-basic.obo` labels match 4, all `"X differentiation"` terms excluded under G2.17f. Hand-pinning in
  `cell_function_candidates.tsv` + cell-mode search (G2.17h route) is required.
  **Batch 1–5 totals:** 121 cells pinned (240 GO processes); 67 of 121 now have a confirmed sound quote (batch 5: 0 of
  51 queued review statements, 8 of 25 new cells). 96 cells remain: 54 pinned without a quote (68 statements queued in
  `cell_candidate_review_links.json`), 42 unpinned. Most of the 42 are marker splits of memory and naive B cells
  (CD38, B220, CD24, IgD; from PMID 20123131) and DC or Langerhans maturation states: reviews name the parent, so D9
  leaves little to find; the myelocyte stages found no Haiku-sound quote at all in batch 5.
  **Batch 5 lessons:** full-text extraction calls run to 170 KB each; pack them by size (about 200 KB a subagent) as
  text files with the prompt broken into lines, not `model_calls split --size 10`. Europe PMC's cut-off bodies crashed
  two runs until `link_evidence.py` retried them (`NET_ERRORS`).
  **Batch 6 (step 1 only):** the 17 newly missed batch-5 statements ran the review round (`PUB_TYPE:review
  --max-papers 48 --per-query 12`); 3 cells gained a function (Bm3-delta B cell, fraction D precursor B cell, DN2b
  thymocyte). 93 cells remain: 51 pinned without a quote (65 of the 68 review-round statements still unconfirmed), 42
  unpinned. Basophilic myelocyte's review queries returned no paper at all.
  **Batch 7 (PR 165):** 16 of the 42 unpinned cells pinned (33 GO processes: the 3 metamyelocytes, preBCR-negative
  large pre-B-II, Bm1, Bm4, Bm5, the 3 immature mouse DC subsets, the 3 CD8-alpha-low Langerhans cells, fraction F,
  the human CD34+ CD56+ CD117+ ILC precursor and CD56- CD161+ immature NK cell). First round (seeds and open search,
  31 extraction calls, 1.1 MB): 2 Haiku-sound quotes, both Bm4 (isotype switching, PMIDs 8624814 and 8738916, human
  tonsil), Opus kept both: **Bm4 B cell gains a function**. Review round on the other 15: 66 extraction calls (2.5 MB),
  2 quotes, 0 Haiku-sound. Most of these cells are named only in staging or gating sentences, not with an act.
  **Rule 4 step-out (batch 7):** no import removes the hand work. CL has 0 function axioms on these cells (Neon,
  above); GO-CAM gives them none (import_cl already reads it); ImmPort's cell populations are gating definitions with
  no function; IEDB records the effector cell of each assay, but not on its query API's search tables, and its effector
  cells are broad (PBMC, T cell), not marker splits or myelocyte stages (judgement, not counted).
  **B-cell split call (step 1, Opus, batch 7): not worth pinning.** 24 cells: the 21 CD38/B220/CD24/IgD splits of
  naive, IgG, unswitched and class-switched memory B cells (CL:0002101 to CL:0002123) and 3 CD38-defined pre-B and
  immature B cells (CL:0002051, CL:0002053, CL:0002055). PMID 20123131 is CL's own hematopoietic redesign paper, not a
  study of the cells; exact names get 0 Europe PMC hits ("CD38-negative IgG memory B cell", "CD38-negative unswitched
  memory", "CD24-negative CD38-negative"), so under D9 no quote can name them. They cap the cells share at 552 of 576
  unless CL merges them or Dan allows the parent's quote (see Blocked on Dan).
  **Fraction E phrase search (step 2): nothing.** 137 open-access full texts matching "fraction E" or "Hardy fraction
  E" with editing or deletion words held 1 sentence naming fraction E with such a word, about surface IgM levels
  (PMID 38446855), not receptor editing. Fraction E stays without a quote.
  92 cells remain: 66 pinned without a quote, 26 unpinned (the 24 splits, `immature NK T cell stage IV, mouse`, tonsil
  centroblast).
  **Batch 8 (G2.17e batch 8, 2026-12-24, Opus 5.5): phrase search, 8 of 12 cells gained (cells 274 to 282).** Route
  (b) above, widened: Europe PMC exact-phrase search of open-access full texts (`sentence_search.py`) for the cell's
  own name as papers write it ("CD4+TEM cells", "Langerin+ dDCs", "CD8α−Sirpα+ cDCs", "multinucleated osteoclasts")
  with an act; new candidate rows from those sentences in a `# G2.17e batch 8` block (`-function2` links), run
  seeds-only (`--max-papers 0 --paragraphs 16`, round `g2.17e8`). Haiku marked 24 sound, Opus kept 18. Gained:
  effector memory CD4 T cell, CD4 exhausted T cell, IgD-negative class switched memory B cell, splenic white pulp
  macrophage, langerin-positive dermal DC (migration only: its cross-presentation row was dropped, as its parent
  CD103-positive DC holds that candidate, D9 test), CD8-alpha-negative thymic cDC, multinuclear osteoclast, CD8αα αβ IEL.
  Opus turned down the other 4 as a broader or narrower population: CD45RO+ CD8 memory ("CD8+ memory T cells"), lung
  CD103+ CD8 TRM (tumour clones), small intestine lamina propria lymphocyte (IL-22 from "intestinal" LPLs, no small
  intestine), KLRG1+ ILC (IL-5 from its ILC2 progeny). Searched, nothing to pin: Bm1, Bm5, fraction F, pre-NK, bone
  marrow segmented neutrophil, human mature NKT, tonsil centroblast, CD86+ plasmablast.
  **Batch 9 (G2.17e batch 9, 2026-12-26, Opus 5.5): phrase search, 7 of 18 cells gained (cells 282 to 289).** Same
  route as batch 8: 18 exact-phrase searches (`sentence_search.py`) over the 18 cells batch 8's Next step named; 16
  candidate rows on 11 cells in a `# G2.17e batch 9` block, run seeds-only (round `g2.17e9`). Haiku marked 11 sound,
  Opus kept 9. Gained: CD4+ CD25+ CCR4+ Treg (chemotaxis to CCL22/CCL17, 35222362 human), immature CD1a+ Langerhans
  cell ("Immature LCs are phagocytic cells", 25889448), CD56- CD161+ immature NK (TRAIL killing, 23162553),
  CD27-low CD11b-low mouse NK (Th2 cytokines, 30816463; 38375483), and 3 of batch 8's 4 second phrases: lung CD103+
  CD8 TRM (IFN-γ in RSV reinfection, 35108347 mouse), CD45RO+ CD8 memory (IFN-γ, 35741048 and 38971819 human),
  KLRG1+ ILC (IFN-γ in culture, 31201208). Turned down: CCR4+ Treg IL-10 (intratumoral Tregs, narrower), CD56+ CD117+
  ILC (its own definition paper says CD56+ ILCPs make no IL-22: a refute), DX5- NK1.1+ NK (liver DX5- NK cells, Haiku:
  NK1.1 unstated), Gr1+ CD43+ monocyte (Ly6C, not Gr1), CD56+ CD161+ immature NK (a CD117+ CD94- subset). No sentence
  with an act for: naive and activated CCR4+ Treg, CD34- CD117+ ILC (differentiation only, G2.17f), immature and mature
  interstitial DC, CCL3+ and metallothionein+ alveolar macrophage, BAG3+ monocyte (0 hits), small intestine lamina
  propria lymphocyte (composition only), granzyme H CD8 T cell (cluster gene signatures only, no assay).
  **Batch 10 (G2.17e batch 10, 2026-12-26, Opus 5.5): phrase search, 6 of 29 cells gained (cells 289 to 295).** Same
  route: 21 exact-phrase searches over the 29 pinned cells batches 8 and 9 had not searched (and the 2 near misses);
  15 candidate rows on 12 cells in a `# G2.17e batch 10` block, run seeds-only (round `g2.17e10`). Haiku marked 16
  of 30 quotes sound, Opus kept 11. Gained: fraction B (V(D)J recombination, 28922373; proliferation, 42577866, 30060475), fraction
  C' (proliferation, 3 papers), CD27-high CD11b-low NK (cytokines, 38375483; proliferation, 38730291), neutrophilic
  myelocyte ("myelocytes proliferate", 43176625), iNKT stage I and stage III (see the stage-offset follow-up in Ready).
  Searched, nothing: Gr1+ CD43+ monocyte (twice), DX5− NK1.1+ NK (gates only), and the cells the batch 11 Ready item
  lists.
  **Next step:** the pinned 66 have had both rounds; more search on the same pins is unlikely to pay (batch 7: 1 cell
  from 16). Either (a) re-pin with other GO processes where review text gives one (e.g. Bm1, whose review sentence
  says "Bm1 and Bm2 can become activated", PMID 33467204, Haiku: side-by-side list), or (b) phrase-search full texts
  (G2.16f route) per cell for its own name plus a verb, as for fraction E; (b) is cheap and fits Bm1, Bm5, fraction F.
  Leave the 24 splits to Dan's call. The batch-6 packers are still worth adding to `biolean/model_calls.py` as
  `split --bytes`.
- **G2.7 note from G2.17e batch 7:** the orchestrator (Opus 5.5) answered both recheck calls itself, cached as "opus
  (orchestrator audit)", and kept both. Worth a second look: Bm4's PMID 8624814 quote infers switching from sterile
  I-gamma, I-alpha and I-epsilon transcripts ("suggesting that isotype switch is triggered"); PMID 8738916 states it
  ("in which the isotype switching machinery is activated"). Haiku rejected Bm1's only review quote (PMID 33467204,
  "Bm1 and Bm2 ... can become activated") as a side-by-side list; a reviewer could accept it, as Bm1 is named.
- **G2.7 note from G2.17e batch 6:** the orchestrator (Opus 5.5) answered all 8 recheck calls itself, cached as "opus
  (orchestrator audit)": 4 kept, 4 rejected. Rejected: fraction E immature B cell's 4 quotes (PMIDs 42794504, 42991441,
  42488680, 42702918) say "immature B cells", the parent. Worth a second look: Bm3-delta B cell rests on "have
  accumulated the highest number of somatic mutations" (PMID 8738916, human tonsil), a result of hypermutation rather
  than the act; fraction D's quote (PMID 30060475) is light-chain VJ rearrangement in "small pre-B cells (Hardy fraction
  D)", marked mouse from the Hardy staging; DN2b's two quotes name it beside DN3 (PMID 39167073, mouse) or DN2a (PMID
  36268032, species not stated, in an ILC review).
- **G2.7 note from G2.17e batch 5:** Opus (this batch's auditor) answered the recheck calls itself: 25 of 30 new
  Haiku-sound quotes kept, 5 rejected in the Opus marks with reasons (immature/T1 B cells side by side; "proliferation is
  limited" for T2; "large pre-BII cells" without pre-BCR; "pre-B lymphocytes"; "immature NK cells" with DX5 unstated),
  and all 8 new review-round quotes rejected as parent or sibling stand-ins (pDCs, cDC2s, CD8α+ DCs, NK precursors,
  intermediate monocytes; mature pDCs with CD11c unstated, PMID 34964283). Worth a second look: `preBCR-positive large
  pre-B-II cell` rests on quotes that tie proliferation or allelic exclusion to pre-BCR signalling in "large pre-BII
  cells" (PMIDs 11181696, 24939936, 39018756), not the cell's name; `pre-B-II cell`'s PMID 40861439 says "pre-B cells"
  after the IgH and pre-BCR step; `DN2a thymocyte` rests on one miRNA review (PMID 38264670) saying DN2a cells rearrange
  TCR γ, δ and β genes, while most primary work puts that at DN2b and DN3; `late pro-B cell` (CL defines it by human
  markers) rests on a marsupial review (species other, left out) and a review with no species (PMID 40861439).
- **G2.7 note from PR 144:** Codex and the fix agent rejected 2 of batch 4's 15 new quotes (CL:0002338 quote was about
  mature NK cells; CL:0001073 quote about stage 4a ILC3s), so Neon's audit passes parent or sibling subsets. The pin for
  `immature NK T cell stage I, mouse` (CL:0002039) uses the paper's stage numbering, which is off by one from CL's (CL's
  stage I is the paper's stage 0); it has no quote yet.
- **G2.7 note from G2.17e:** 29 candidate-function quotes added across 15 cells in batch 1 (PR 120), 28 across 17
  cells in batch 2 (PR 123), 21 across 14 cells in batch 3 (PR 134), and 17 across 13 cells in batch 4 (PR 144, after 2 rejected in review; checked
  by Gemini 4 Neon; Opus batch recheck optional from cache). Worth a second look in batch 1:
  `group 2 innate lymphoid cell, human` (PMID 24778151, review titled "Human innate lymphoid cells", quote has
  `species: not stated`) and `effector CD8-positive, alpha-beta T cell` (PMID 42625688, writes
  `"Effector memory/effector CD8+ T cells (TEM/TE)"`). Worth a second look in batch 2: `NKp44-positive` and
  `NKp44-negative group 3 innate lymphoid cell, human` (PMID 32276410, human psoriasis review; quote omits the word
  "human" though NKp44 is a human-specific receptor; `CL:0001079` also has explicitly human quotes in PMID 42769935 and
  24352038); `CD14-positive, CD16-positive monocyte` (PMID 21937707, quote writes `CD16(+)` while the abstract defines it
  as `CD14(+)CD16(+) Mo`, exact CL synonym `CD16+ monocyte`); `central memory CD4-positive, alpha-beta T cell` (PMID
  43059381, review sentence on PF4/mitochondrial biogenesis increasing proliferation, `species: not stated`);
  `IgM memory B cell` (PMID 42630934 lists both `IgM+ memory B cells and Marginal Zone (MZ) B cells`; PMID 43104526
  names `IgM+ memory B cells` alone). Worth a second look in batch 3: `Axl+ dendritic cell, human` (PMID 31156637, review
  equates `CD33+ CD45RA+ CD123+ cells (corresponding to Axl+ DCs)` with preDCs in sentence 1 and attributes IL-12/TNF-α
  production to `All of the preDC populations` in sentence 2); `mature CD1a-positive Langerhans cell` (PMID 12925210,
  sentence 1 states Langerhans cells express CD1a prominently and sentence 2 states `mature Langerhans cells` present
  microbial lipid antigens, `species: not stated`); `CD4-positive, alpha-beta memory T cell, CD45RO-positive` (PMID
  42827710, nasal mucosa of allergic patients); `Gr1-low non-classical monocyte` (PMID 35365657, mouse tumor
  extravasation context); `activated CD4-positive, alpha-beta T cell, human` (PMID 42258745 is in vitro activated human
  CD4+ T cells; PMID 42504457 explicitly names `CD38+HLADR+ activated CD4+ T cells`). Worth a second look in batch 4:
  `CD8-positive exhausted alpha-beta T cell` (PMID 41800029, states exhausted CD8+ T cells express high granzyme B and
  contribute critically to tumor elimination); `interstitial dendritic cell` (PMID 37868478, groups alveolar macrophages
  and interstitial dendritic cells as APCs that `"then trigger the recruitment and activation of T and B lymphocytes"`);
  `immature NK T cell stage II, mouse` (PMID 30013556, uses 0-indexed `stage 1
  (CD24loCD44lo)` matching CL's `stage II` definition); `band form neutrophil` (PMID 40893771, HL-60 culture hypothesis
  citing ref 43); `CD115-positive monocyte` (PMID 38111515, presupposes TNF-α production from the preceding result).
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
- **G1.13d to h Required facts for the other heading rows** (bulk; ready: Dan decided D16 on 2026-12-13, the v1 merge
  route; no longer waits on Dan). One task per section: ~~b 3.2 cells (20 rows)~~ and ~~c 3.3 exchange (21)~~ done
  (PR 103); ~~d 3.4 genetic information (10)~~, ~~e 3.5 energy transfers (5)~~ and ~~g 3.7 genetics and populations
  (12)~~ done (PR 107); ~~f 3.6 response (28)~~ and ~~h 3.8 gene expression (13)~~ done (PR 113): every heading row is pinned. Recipe in `docs/g1-judge.md`, "Sections 3.2 and 3.3 by the merge
  route": Sonnet and Opus write with `--examples`, Opus merges, an Opus reader per section, copy test, both Haiku
  controls, then the selector and both judges. All of it runs through `--pending` while the CLI cannot log in. Two
  sections fit an hour. About 12 of these rows are skills filed as knowledge (see "G1 denominator").
- **G1.13l 3.3.2-9 and -10, and 3.3.1-1** (small, decision first; from G1.13j, k). The last pinned rows outside 3.1. 3.3.1-1
  F1 and F3 need a quotient (ratio = area / volume; 6/L for a cube): fold into G1.9i. 3.3.2-9 (evidence for smoking and
  lung disease, and the laws it led to) and 3.3.2-10 F2, F3 (correlation against cause) are about method and policy,
  which no claim form states: weigh them under "G1 denominator" (skills filed as knowledge) before a methods layer.
- **G1.13m Opus calls 8 rows in part that Haiku calls whole** (small; from G1.13j, k). 3.1.4.2-2, 3.2.1.3-1, 3.2.3-2,
  3.2.4-11, 3.3.4.1-11, 3.3.4.2-3, -4 and 3.4.3-6 (`data/alevel/judge/written-3.*-opus.tsv` reasons). G1.13k's fix round
  closed 7 such rows with 13 claims in one pass: the same recipe should close these. Also 3.2.3-6, whole only by the
  Opus tie-break (Haiku draws in part, in part, whole): read its draws' reasons and add what they name.
- **G1.3 Blockers ranked** (bulk; after G1.2). Tag each uncovered AQA row with one of the 12
  fixed blockers.
- **G1.17 A source for each written claim** (bulk; ready: Kimball claims are in `data/textbook/kimball/claims/`, PR 37). The 399 statements of
  `BioLean/Lib/ALevel/AQA31.lean` carry no evidence. Match each to a Kimball sentence (or a ChEBI or GO axiom) and
  emit it as evidence; report how many find one.
- **C12 A reason link between two claims** (deep; prototype beside the core; from G1.4). "C1 because C2" over
  existing claims: `mediatedBy` covers only effects. It held back 4 of the 16 unfinished rows of section 3.1 and
  "how structure suits function" rows recur in 3.2, 3.3 and 3.6. Also weigh a reaction former (a process named by
  its inputs and outputs) and a condition on a quantity: together about 35 of G1.4's 181 local terms.
  G1.9l needed no reason link for "DNA was thought too simple": the old view is itself a claim (no polymer of four
  kinds of monomer carries genetic information), held in a `Revision`.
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
  29. One paper short: LRRK2, FBXO7, VPS13C, MAPT (ropinirole, biperiden joined in G3.13n-c). No sound quote: istradefylline
  (trihexyphenidyl, benztropine joined in G3.13n-d). Not searched: atropine, ethopropazine, methixene, orphenadrine, procyclidine.
  Next step: add the 5 unsearched drugs to `data/evidence/parkinsons_join_links.json` (resting tremor, as
  trihexyphenidyl), rerun with `--max-papers 48` for the 9 short links (cached papers cost nothing), at most 5
  searches side by side (Europe PMC answered 503 at 14). Commands: `docs/g3-joins.md`, "How to rerun", plus
  `--pending FILE` (no longer waits on the `claude` CLI login: pending route, top of Ready). The default searcher is
  Sonnet: answer its batches with Sonnet subagents, or pass `--searcher-model haiku` (G3.6 setup).
- **G3.13h Parkinson's: the narrow symptom links that wait on Dan** (small; from G3.13g). Symptoms set Parkinson's
  lowest share (39 of 58, 67.2 percent, `docs/g3-figures.md`, 2026-12-22; 30 of 58 when this item was written).
  Mask-like facies, hypomimic face and cogwheel rigidity have since joined. Still short: shuffling gait (1 paper),
  pill-rolling tremor, dopa-responsive parkinsonism, nigral gliosis and leg dystonia, after Opus searched, read and
  checked every link (`docs/g3-joins.md`, "G3.13g"). More search will not pay for pill-rolling tremor: 27 found
  quotes, all saying rest tremor. Two routes left. (1) Dopa-responsive parkinsonism is parkinsonism plus a drug
  response, and both are already joined (parkinsonism, levodopa): counting it from the two is a rule change, so ask
  Dan. (2) The narrow signs sit under a joined parent in HPO (pill-rolling under tremor, shuffling under gait
  disturbance): the is_a question already under Blocked on Dan. Nigral gliosis, leg dystonia and the other short or
  unplaced symptoms are G3.13o's.
- **G3.13m Parkinson's cerebral cortical atrophy needs its 2nd paper** (tiny; from G3.13j). Done in G3.13j: all five
  symptom links read to 48+ papers, 0 reached the 2-paper bar; cortical atrophy gained 1 sound paper (41484352, CSF
  alpha-synuclein aggregation and cortical thinning, the cross-link `S-corticalAtrophy-x01` in `symptoms/marks.tsv`).
  It sits at 1 of 2. The 48 papers read say Alzheimer co-pathology, not Lewy pathology, drives cortical atrophy, so a
  2nd sound quote (Lewy or alpha-synuclein aggregation causing cortical thinning in PD) is unlikely without new
  literature; leave it unless a later run surfaces one. Gait imbalance, focal dystonia, global brain atrophy and
  chronic constipation are exhausted (0 sound at 49 to 55 papers). Ceiling near 52 of 58 stands. The two routes for
  the narrow signs (is_a under a joined parent; dopa-responsive parkinsonism from parkinsonism + levodopa) are rule
  changes under Blocked on Dan (`docs/g3-joins.md`, "G3.13j").
- **G3.13k Parkinson's neuronal loss rests on narrower quotes** (tiny; from G3.13i). 3 of its 4 papers say nigral
  dopaminergic neuron loss, which the meaning counts as neuronal loss in the CNS; G3.15p's note says a narrower term
  is out. Judged for PR 182 (CodeRabbit): **kept.** HP:0034694 (substantia nigra dopaminergic neuron loss) is not an
  is_a descendant of the checklist's HP:0002529 and is not a checklist term of its own, so D5's inheritance bar does
  not bite; a quote naming neuron loss in the substantia nigra (part of the CNS) names the symptom itself. 4 sound
  quotes stand; symptoms 33 of 58. Open only for Dan to fold the reading into D5's text if he wishes (`docs/g3-joins.md`, "G3.13i").
- **G3.12l aHUS: abnormality of blood and haematuria** (bulk, small; from G3.12k and the PR 140 review). Haematuria's
  two quotes named glomerular injury, not thrombosis, and were rejected; it needs a quote naming TMA or thrombosis as
  its cause, or a glomerular-injury step with its own supported link. aHUS is at 90.5 percent (19 of 21); the D5 audit took
  abnormality of blood (HP:0001871) off, and 64 papers gave no quote saying TMA causes "haematological abnormalities" in
  general words. Optional: it does not move G3. **Next step:** seed reviews of TMA or TTP pathophysiology that use the
  phrase "haematological" with a cause (Europe PMC `ABSTRACT:"hematological abnormalities" AND microangiopathy`), rerun
  `systemicTMA_bloodAbnormality` with `--keep-earlier`, Opus recheck. `docs/g3-joins.md`, "G3.12k".
- **G3.12h-b Hemophilia A's two unjoined treatments** (tiny; from G3.12h, PR below). Octocog alfa (full-length
  recombinant factor VIII) found no Haiku-sound quote in 24 papers (papers name Advate/Kogenate and bleed rates, not
  "octocog alfa is a factor VIII"); eptacog beta's one Haiku-sound quote named rFVIIa in general and Opus turned it
  down. Rerun both with `--max-papers 48` and queries using the brand names (Advate/Kogenate/Kovaltry; Sevenfact/
  Cevenfacta) plus "recombinant factor VIII"/"recombinant activated factor VII"; Opus recheck. Would make treatments
  18 or 19 of 19, but does not move the lowest (symptoms, 8.3 percent). `docs/g3-joins.md`, "G3.12h".
- **G3.12r Evidence search for malaria and cystic fibrosis** (bulk; from G3.12j). Both are registered skeleton models
  now (PR 202), all four shares 0: their links files carry D5 symptom meanings but no sound quotes. Per disease, run the
  symptom/step/gene/treatment evidence search (the G3.5/G3.12f pipeline: Opus extraction, Haiku check, Opus recheck, the
  lead's D5 audit) and sign the links. Malaria: 15 skeleton links (4 with DisMech seed PMIDs), ABO gene (Open Targets),
  18 ChEMBL treatments; it is an infection, so most steps act on the parasite (G3.12c pathogen-target gap applies).
  Cystic fibrosis: 59 skeleton links (38 with seeds), CFTR gene, 11 treatments (the CFTR modulators act on CFTR itself).
  Do not overlap with any running search.
  **Next step (2026-12-16, cystic fibrosis started):** Europe PMC's search answered 503 to every query from about 20:55
  to at least 22:20 UTC. Cystic fibrosis signs, step terms and all 21 symptom meanings' D5 lines are checked, no change.
  Round 1's 59 Opus query calls are answered and cached in `~/.cache/biolean/evidence` ($1.12). Check Europe PMC answers
  200, then resume with the G3.15b cystinosis commands (`--out data/evidence/cystic_fibrosis/links`, `--pending FILE`),
  answering each pending round through the `claude` CLI. Rett (G3.15b) and G3.12w wait on the same outage.
- **G3.12c Joins G3.12 cannot make** (code, small; from G3.12). (1) Pathogen targets: 14 of 16 TB drugs, and the
  HIV, malaria and influenza drugs, act on non-human proteins, and no step is a pathogen process. Map the target's
  organism process (UniProt GO of the bacterial protein) to a pathogen step. (2) MAO-B inhibitors: MAOB works in dopamine
  catabolism, which is not below step 2. Add a "dopamine metabolic process" link to the step, or a rule for
  enzymes that remove the step's molecule. (3) Multiple sclerosis joins 4 of 31: check its step processes against
  S1P receptor, integrin and CD52 annotations.
- **G3.8c Genes and treatments for the other large diseases** (bulk; RA done first, PR 89; type 2
  diabetes PR 106; asthma PR 121). Next: colorectal cancer, Alzheimer's (drug counts changed under PR 102's checklist
  rules: recount with `g3.py`). One disease per PR. Put every link on a step (D1, D14). The G3.8
  design and scripts take any disease: `chembl_mechanisms.py <slug>`, a `<slug>_join_links.json`, `render_joins.py`;
  drug entities need only their `CHEMBL.COMPOUND` id (G3.8c). Pick the step from the ChEMBL target, using G3.12's
  narrowest step (`chembl_target_steps.tsv`) as a start: for RA it was "cytokine production" by `regulates` for 33 of
  34 drugs, and the target said more (`docs/g3-joins.md`, "G3.8c"). Haiku for every role, extraction in batches of 2
  calls; most of the wall clock is Europe PMC (fetching 62 links took about 20 minutes).
- **G3.8p-a Asthma's last 2 symptom links one paper short** (bulk, tiny; from G3.8p). Hyperventilation (41953411) and respiratory distress (an anaphylaxis case, 41220452) hold 1 sound paper each (sleep disturbance and fatigue joined in G3.31-a, off wheezing and cough) at 48 papers (`data/evidence/asthma_symptom_links.json`). Run the G3.21a-d-g proximity search again for 2 more seeds each (`"nocturnal asthma" awakening bronchoconstriction`, hypocapnia in acute asthma), then `run --keep-earlier --max-papers 0`. Would lift symptoms to 7 or 8 of 8 (6 since G3.31-a); genes (8.1 percent, G3.8o) set the lowest share either way.
- **G3.8o Asthma treatments and genes still short** (bulk, small; from G3.8c, PR 121). One supporting paper short at
  12 papers: dexamethasone (1 for, 1 against), vilanterol, methylprednisolone; APOE (1 for, 1 against), SHARPIN (2
  quotes in 1 paper), IL13, IL4R, PRKCQ, NOD2, IL6, SMAD3, PPARG. Rerun those 12 at `--max-papers 24` (or trial
  seeds). The 12 unjoined glucocorticoid esters/salts fit G3.8e's class-link route.
- **G3.8l Type 2 diabetes, the last 5 steps** (bulk, small; from G3.8i, PR 111). Steps 8 of 13. Search "hepatic glucose
  overproduction raises type 2 diabetes" at 48 papers (none at 24; `S-t2dm-hepatic` in
  `type_2_diabetes_symptom_links.json`). Hand-write links for mitochondrial dysfunction and GLP-1 receptor engagement
  (no DisMech link touches them) and from FATP1 uptake onward; chronic hyperglycaemia needs a checklist symptom it
  leads to (retinopathy and neuropathy are not on it). Commands in `docs/g3-joins.md`, "G3.8i".
- **G3.8j Type 2 diabetes treatments still short** (bulk, small; from G3.8c). One paper short at 24 papers: glipizide,
  liraglutide, exenatide, linagliptin, ertugliflozin, dapagliflozin, sotagliflozin. None: glimepiride, saxagliptin,
  insulin glargine, insulin human, insulin detemir (papers describe insulin the hormone, not the product; Opus
  turned down 2 such quotes). Try trial seeds (`trial_seeds.py`) or 48 papers. Up to 12 of 41.
- **G3.8k Type 2 diabetes genes after D12** (bulk; from G3.8c). The gene checklist went from 1 to 243 (PR 102).
  KCNJ11, PPARG, SLC30A8 and TCF7L2 are already skeleton entities with no link: write their step links first. The
  rest go by `gene_steps.py` placement (G3.8g, G3.17).
- **G3.8t RA: IL13 and MACIR, searched and short** (decision, tiny; from G3.8r). CCR6 settled and joined in
  G3.8s-next-c (its meaning now counts autoimmune disease, as the other step-1 links do). MACIR joins on its new step-7
  link (G3.8s-next-c); for the step-2 link: MACIR's one sound quote says silencing lowers IL-6 (the opposite sign):
  flip the link to raises and rerun, or drop it. IL13: 0 and 0 after 48 papers; drop it (`other`) or move it to
  step 15.
- **G3.8g Gene to step for the other large diseases** (bulk; from G3.8d). `gene_steps.py` already ran for all 22
  diseases with genes and steps: asthma 32 of 124 genes reach a step (19 with a seed paper), coronary artery disease 37
  of 154 (27), type 1 diabetes 5 of 31, multiple sclerosis 9 of 15, COPD 5 of 29 (`gene_steps_summary.tsv`). Write
  their gene links from it as G3.8d did for RA, seeds from the `pmids` column.
  - **MS done (G3.8g-ms, PR 611): no lift, genes stay 1 of 15 (6.7 percent).** MS's 9 placed links were already
    written and searched by G3.17g-a (IL7R joined). The untried plain sentence-search route (G3.21a-d-i-t-b-a-a-a)
    was run for CBLB, TNFSF14, CD5, IL2RA with an Opus recheck: 0 new sound supports. The strict step meaning rejects
    the primary EAE knockout papers (they name "EAE" or a neighbouring Th17 count, not "autoreactive T cell activation
    that drives demyelination"). The lever for MS genes is now a rule decision (see Blocked on Dan), not more search.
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
- **G3.10e-next Rheumatoid arthritis: the 4 Felty infections still short or unjoined** (bulk, small; from G3.10e, PR 185,
  and G3.10i). 4 of the 8 joined (recurrent infections, immunodeficiency, respiratory infections, sinusitis). Recurrent
  pneumonia has 1 sound paper after 120 papers in G3.10i (open-access full texts, Opus queries and reading, Haiku
  check, Opus recheck); chronic otitis media has none since PR 197's landing audit (below); rhinitis and recurrent
  pharyngitis have none (48 papers, G3.10e). Papers list otitis media and pneumonia among neutropenia's infections;
  they rarely say neutropenia causes one by name. **D5:** PR 197's landing audit took chronic otitis media's one quote
  (41674730) off: it names an acute middle-ear infection, the parent, and HPO's synonyms for the term are all
  "chronic". The link's meaning still says "otitis media (middle-ear infection)"; narrow it to the chronic form before
  any new search (it changes the prompt, so the cache misses).
  **Next step:** try a link from a different agent, e.g. the Felty or congenital neutropenia literature's "recurrent
  pneumonia" in case series (primary papers, no filter), or stop here: these ENT terms have thin causal literature.
  Ceiling with every Felty infection joined would be symptoms 31 of 36 (28 joined since G3.10j-a); the 3
  step/disease symptoms (below, Blocked on Dan) would add up to 2 more of the counted 36. `docs/g3-joins.md`, "G3.10e", "G3.10i".
- **G3.10g RA's last two step links** (bulk, small; from G3.10c). Epigenetic T cell dysregulation raises
  the autoimmune response (step 14 to 1) found 4 quotes, none sound; cytokines raise central sensitization (2 to 16)
  has no paper left (all 3 quotes rejected for naming glial, not joint, cytokines; aim queries at joint-derived TNF or
  IL-6 acting on the spinal cord). Read both to 48 papers (Opus
  extractor, batches of 2). PADI2 joined in G3.8r (2 papers), so its chain through mucosa, hypercitrullination, NETs
  or B cells now runs from a gene at the bar. Steps 9, 14 and 16 still need a
  symptom link (NF-kB has none, so G3.8r's 4 step-9 genes join but chain to no symptom); steps 7, 8 and 15 joined in G3.10f. Rerun `render_step_chains.py` after any join.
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
  Measured since (C-step-out-hpoa, 2026-12-24): the checklists already carry those rows and their PMIDs are seeds;
  over 31 diseases 3 of 289 seeded link-and-paper pairs gave a sound quote, so they do not shorten the searches.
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
- **G3.17g-a-next-2-ms-genes-c-next-b-b-a Sickle cell's Acute Chest Syndrome is grounded at respiratory distress: reground?**
  (tiny, needs a person's call; from G3.17g-a-next-2-ms-genes-c-next-b-b). The syndrome is a new lung infiltrate with
  chest pain, fever or breathing signs; respiratory distress (HP:0002098) is one possible sign, so its 2 sound papers (on the syndrome) back
  a Lean claim on a sign they need not name. HPO has no term; MONDO:0005632 and NCIT:C138179 do, or a local id. No sickle
  cell checklist holds either, so no figure moves. Symptom grounding comes straight from DisMech (`dismech_skeleton.py`;
  `step_terms.tsv` covers steps only), so this needs the same symptom override as the Gaucher and Rett reground
  (G3.17g-a-next-2-ms-genes-c-next-b-a-a); decide both together. Fabry's renal Gb3 inclusions could move from NCIT:C209593
  to HP:0033064 the same way (no checklist holds it). `docs/g3-joins.md`, "G3.17g-a-next-2-ms-genes-c-next-b-b".
- **G3.43-c-a-d-b-b NF1: count the 9 microdeletion-only signs as out of reach?** (tiny, checklist call; from
  G3.43-c-a-d-b-a). Coarse facial features, hypertelorism, long philtrum, broad neck, downslanted palpebral fissures,
  long foot, proportionate tall stature, large hands and joint hypermobility stay in NF1's symptom checklist because NF1
  records annotate them too, but they are signs of the 17q11.2 microdeletion (5 to 10 percent of patients). Two tasks
  (about 190 sentences, 7 searches, both cohort papers' abstracts) found them only in feature lists or frequency
  comparisons, never with a single-sign cause. **Decide:** keep them in the denominator (NF1's symptoms ceiling then
  stays below 90 percent by these 9, about 12 percent), or drop rows whose NF1 annotation is only a microdeletion
  feature (a D4/D6-style rule; moves NF1 from 24 of 76 to 24 of 67). Lead leans keep: the rows are real NF1 records,
  and a rule tuned to lift one disease is the wrong shape. `docs/g3-joins.md`, "G3.43-c-a-d-b-a".
- **G3.31-a-a: is Fabry's hyperkeratosis a sign of its own, or the angiokeratoma's keratotic cap?** (decision, tiny;
  from G3.31-a-a). Hyperkeratosis (HP:0000962) joined off angiokeratoma on three general sentences saying the
  epidermal change is secondary to the papillary vessel dilatation ("resultant secondary epidermal changes of
  hyperkeratosis", 25165655). If the checklist term means the angiokeratoma itself, the link is circular: drop the
  `HAND` entry and Fabry symptoms go back to 48 of 67. `docs/g3-joins.md`, "G3.31-a-a".
- **G3.21a-d-i-t-b-a-a-c-c-lpl May T2D place LPL on insulin resistance by hand, off curated GO?** (small, design; from
  G3.21a-d-i-t-b-a-a-c-c). LPL has strong evidence for step 4 (insulin resistance): tissue-specific overexpression
  drives ectopic muscle/liver lipid that impairs insulin signalling (3 sound papers on Opus recheck, 2 independent
  transgenics `11390966`, `11334409`; one sound against, `18952837`). But LPL's only curated-GO T2D step is step 1
  (adipose inflammation), with no GO or MGI route to step 4, so a `gene_link_decisions.tsv` step override cannot reach
  it. Placing it there is a hand link (as Alzheimer's does), which would be the **first** T2D gene link not reproducible
  from curated GO and so needs a skip in `test_reproduces_the_g3_17a_type_2_diabetes_gene_links` plus a hand `basis`.
  The guardrail was built to keep T2D gene placement GO-reproducible. **Decide:** allow the hand re-anchor (then a
  follow-up adds the link, basis and test skip, reruns the documented pipeline; genes 33 -> 34, floor 13.6 -> 14.0), or
  keep T2D pure and leave LPL unjoined. Same class as G3.21a-d-i-t-b-a-a-c-a (PGM1/ACSL1). Lead leans allow (evidence
  sound, AD precedent). `docs/g3-joins.md`, "G3.21a-d-i-t-b-a-a-c-c".
- **D5: does a sentence on intrauterine (fetal) hypotonia name achondroplasia's floppy infant?** (tiny; from G3.15z-d).
  The floppy infant (HP:0008947) is hypotonia in infancy; polyhydramnios comes before birth, so G3.15z-d's meaning
  counts the same hypotonia before birth ("Intrauterine hypotonia causes polyhydramnios", 29553044) as the agent, and
  both checkers read it so. If no, polyhydramnios and premature rupture of membranes go (51 to 49 of 63).
  `docs/g3-joins.md`, "G3.15z-d".
- **G3.32-n-b Malaria: does "brain injury" count as a morphological CNS abnormality?** (tiny, D5 call; from
  G3.32-n-a). Malaria is at 90 or more (symptoms 14 of 15, 93.3) only because G3.32-n read "brain injury" as the
  sign HP:0002011 (HPO: a structural abnormality of the CNS). Recommendation: keep it; it is the reading G3.32-l used
  for abnormality of blood, and two unhedged sentences carry it (37593329, 43066088). Under a strict reading (the
  quote must say structural or morphological) malaria falls to 13 of 15 (86.7) and G3 small goes 4 to 3. Gait
  imbalance, the 15th sign, stays dark (G3.32-n-a: no sentence gives it, or ataxia, to a step; a post-malaria immune
  step was turned down). The one lead left is the paywalled full text of 8480858 (sequestration in cerebellar
  vessels); if Dan can supply it, a sentence naming ataxia would join gait imbalance through the existing ataxia ->
  gait imbalance link and take malaria to 100. `docs/g3-joins.md`, "G3.32-n-a".
- **G3.12w-a-d Phenylketonuria: the ceiling under 90 percent** (tiny, design; from G3.12w-a-a). Symptoms 28 of 36
  (77.8, since G3.12w-h joined compulsive behaviour off low serotonin synthesis) set the floor; 90 percent needs 33.
  No live route is left: self-mutilation off low serotonin synthesis found no sound sentence in a second search
  (G3.12w-h-a; quotes name depletion, self-harm or suicide, or neurotransmission). The rest leave no route either:
  ADHD found no sound sentence in four searches, so it is unreachable under D5 for now (G3.12w-c-a; it would join
  only if "ADHD symptoms" may stand for ADHD, quote 39339712, 29 of 36, 80.6); cerebral
  calcification found only BH4 and DHPR deficiency sentences (G3.12w-e-a), self-mutilation only tryptophan-deficiency
  sentences (G3.12w-h; compulsive behaviour now joins), hippuric acid, gamma-glutamylphenylalanine and scleroderma were written off, cataract and dry skin are
  unplaced. **For Dan:** whether phenylketonuria is worth more (a D5 change, or new placements for
  cataract and dry skin) against diseases nearer 90; if not, spend no more searches here. `docs/g3-joins.md`,
  "G3.12w-e-a" and "G3.12w-a-c and G3.12w-c-a".
- **G3.21a-d-i-t-d-b-b-b-a-a T1D: count diabetes mellitus and autoimmunity on the symptoms checklist?** (tiny, decision;
  from G3.21a-d-i-t-d-b-b-b-a). HPO lists both for type 1 diabetes; each names the disease or a step, not a sign beside
  it. (1) Autoimmunity (HP:0002960) is the parent of step #6, autoimmune destruction of beta cells. A mapping row, as
  ketoacidosis -> DKA, would join it once a sound link reaches the step. Recommendation: yes, the step is an autoimmune
  reaction, so the row is honest. (2) Diabetes mellitus (HP:0000819) is the disease itself; HPO defines it by
  hyperglycemia, so a row to the hyperglycemia step would join it at once, but it counts hyperglycemia's evidence a
  second time and says nothing new. Recommendation: no row; leave it unjoined (T1D symptoms then top out at 7 of 8).
  Now 6 of 8; genes (19.4 percent) set the floor either way.
- **G3.43-d-a-c Smith-Magenis: a light-input step between RAI1 loss and the melatonin rhythm?** (tiny, decision; from
  G3.43-d-a). Recommendation: no, not now. Four papers raise impaired light input (melanopsin ganglion cells) as the
  route, all hedged and all inferred from the melatonin rhythm itself (31330985 "could be partly involved", 28548639
  "strongly suggest", 39765625 "likely", 19530184 "suggests"); none measures light response in a patient with the
  inverted rhythm. G3.43-d-a instead linked RAI1 loss straight to the inverted rhythm (3 papers), naming no route. Revisit if
  a study measures light response in patients or in the Rai1+/- grass rat. `docs/g3-joins.md`, "G3.43-d-a".
- **G3.17g-a-next-2-ms-genes-d MS: a regulatory T cell step and a vitamin D step?** (decision; from
  G3.17g-a-next-2-ms-genes). Three checklist genes have no step they could join. CD58 (no mouse ortholog; its one
  mechanism is that the protective allele raises CD58 and so regulatory T cell FoxP3) and IL2RA (regulatory T cell
  side) need a regulatory T cell step; CYP24A1 (breaks down active vitamin D) needs a vitamin D step. Neither is in
  DisMech's 13 steps. Recommendation: add the regulatory T cell step as a hand step (it would host 2 or 3 genes); leave
  vitamin D (1 gene, no causal sentence found). RGS1 has no causal sentence at all; leave it.
- **G3.8g-ms-a, partly overtaken (2026-12-23):** G3.17g-a-next-2-ms-genes joined CBLB, CD5, CD40 and TAGAP by moving
  them to step 4 instead of loosening step 1's meaning (genes 5 of 15). Still Dan's: the GATA3 and CD86 signs below.
- **G3.8g-ms-a MS gene links: a rule decision is the only lever left** (decision; from G3.8g-ms, PR 611). MS genes are
  stuck at 1 of 15 (6.7 percent, IL7R) across three search passes (G3.17g-a, -next-3, and now the plain sentence
  search). The field's primary EAE knockout/overexpression papers for CBLB, CD5, TNFSF14, IL2RA are all turned down
  because the step meaning asks the quote to name "autoreactive T cell activation that drives demyelination", and they
  name only "EAE" (the disease) or a neighbouring target (Th17 cell count, neuronal damage). Two choices for Dan:
  (a) loosen the demyelination step meaning to accept disease-level EAE loss/gain-of-function evidence, or treat
  "generation of pathogenic Th17 cells" as naming the step (it is already accepted for CBLB 36185364, so the bar is
  inconsistent) — this would join several genes at once; or (b) keep the strict meaning and accept MS genes top out
  near 1-2 of 15. Separately, two links look **mis-signed**: GATA3 is placed *raises* but EAE overexpression studies
  say it *lowers* demyelination (`24463292`, `37794975`), and CD86 is placed *raises* but anti-CD86 *worsens* EAE
  (`7593605`, `32140047`); flipping either to *lowers* (a G3.8t-style ruling) would let its EAE evidence count. Detail
  in `docs/g3-joins.md`, "G3.8g-ms".
- **G3.21a-d-i-t-d-c-d-b-b The rescue-ECG reading PR 606 used for Friedreich ataxia's abnormal EKG** (tiny, decision;
  from G3.21a-d-i-t-d-c-d-b). Abnormal EKG joins off frataxin deficiency on one quote (29257745): FRDAkd mice's ECG
  "showed a normal ECG" once frataxin was restored, so the meaning takes the sentence to name the abnormal ECG itself,
  though the only feature it names is a long QT interval (a narrower sign, turned down alone). Keep it (recommended:
  the reading is stated in the link's meaning and in `docs/g3-joins.md`; symptoms 21 of 57) or drop it (20 of 57).
- **G3.21a-d-i-t-d-c-d-a-a-c Two readings PR 601 used: a mouse nasal bone as the nasal bridge, and a gene -> sign
  link with no step** (tiny, decision; from G3.21a-d-i-t-d-c-d-a-a). (1) Achondroplasia's short nasal bridge joins on
  a meaning that lets a shortened nasal bone in a mouse name the sign, since uPheno files MP:0004471 and HP:0003194 in
  one class (symptoms 48 of 63; 47 without it). (2) CAD's elevated LDL-C joins on `LDLR lowers elevated LDL-C`, a
  gene -> sign link with no onward step, because the skeleton has no step for it (symptoms 9 of 13; 8 without it).
  Keep both (recommended: each is stated in its meaning and in `docs/g3-joins.md`), or drop either.
- **G3.21a-d-i-t-d-a-a-c-a-a-a-a Steps measure: count a covered step with no sound link in?** (tiny, decision; from
  G3.21a-d-i-t-d-a-a-c-a-a-a). A step counts once it lies on a compiled derivation to a symptom, so a step that only
  starts one counts with nothing sound joining it to its cause: Huntington's #7 counts on two sound links out
  (GLUT1 deficiency papers) while its one DisMech link in has 0 of 9 sound quotes. `g3.py --unlinked-steps` finds 35
  covered steps in 14 of 31 diseases (rerun 2026-12-23; 41 in 17 before the later link-in tasks, 47 at first) that DisMech links from another step but that no sound link reaches. Options:
  (a) count them, as now; (b) require a sound link in for any step that is not a DisMech root. (b) now moves two lowest
  shares: Alzheimer's 68.6 -> 61.3 and Duchenne 89.5 -> 84.2; G3 small stays 4 of 100 (atypical HUS and cystic
  fibrosis no longer move: their unlinked steps have sound links in; Parkinson's no longer moves, PR 605). Recommendation: (b), because the measure says "a derivation from
  a cause to a symptom" and a branch starting mid-chain does not start at a cause. On (b), make it the default in
  `g3.py` and regenerate the figures. `changelog.d/2026-12-23-G3.21a-d-i-t-d-a-a-c-a-a-a.md`.
- **G3.21a-d-i-t-d-a-a-c-a-a-b Huntington's #6 and #7: may a correlation with repeat length stand as the link in?**
  (tiny, decision; from G3.21a-d-i-t-d-a-a-c-a-a, PR 596; goes with the steps item above). Two juvenile-only steps,
  #6 brain volume pattern (small striatum, large cerebellum) and #7 low brain glucose use, have no sound link in from
  the long CAG repeat. The juvenile imaging papers never say the repeat causes either; they say the change tracks
  repeat length among patients ("CAG repeat length was predictive only of white matter volume and thalamic volume",
  30971481; hypometabolism "correlates with CAG repeat expansion", 40908995). 1,153 papers read; searching is spent.
  Options: (a) keep the bar: a correlation is not a link, both stay unlinked; (b) new rule for every disease: when
  the cause is an inherited variant, a dose-response among carriers counts as the link (the direction is not in
  doubt). Figures: no lowest share moves either way (symptoms set Huntington's at 48.9). Steps stay 17 of 21 under
  both, since #7 already counts on its links out and #6 has no sound way on to a symptom. Under the strict rule of
  the item above, steps are 12 of 21 on (a) and 13 on (b) (#7 kept). Recommendation: (a). (b) buys one step in one
  disease and loosens the bar everywhere; a correlation fixes direction but not the route (a longer repeat also means
  earlier onset and faster disease, which could explain the imaging); and #7 itself is shaky (uptake in the one PET
  cohort was "highly variable", 39367695). Second part, #6 -> medium spiny neuron degeneration: the papers run the
  other way (atrophy is the result of neuron loss), so DisMech's edge cannot be evidenced. Options: leave #6 dark
  (recommended; steps top out at 20 of 21), or turn the edge round by hand so neuron loss links into #6, which still
  leaves #6 an end step that counts for nothing. `docs/g3-joins.md`, "G3.21a-d-i-t-d-a-a-c-a-a".
- **G3.21a-d-i-t-d-b-b-b-b Steps share: count steps on a chain that ends at a step standing for a symptom?** (tiny,
  rules decision; from PR 600; goes with the steps item above). Some checklist symptoms are DisMech steps themselves
  (T1D ketoacidosis is step #13; cystic fibrosis bronchiectasis; 11 diseases have such mapping rows). The symptom
  counts once a sound link reaches the step, but `g3.py` does not treat that chain as ending at a symptom, so the
  steps on it do not count as steps ("its step stays a step", G3.15ad-b). Options: (a) as now; (b) a chain that
  reaches a step standing for a covered symptom counts as a chain to a symptom (drug-started chains excluded, as for
  the symptom). (Since PR 644 T1D steps are 7 of 13, so (b) would give 9 of 13; #11 and #13 are 2 of its 6 dark
  steps; floor still genes, 38.7.) Figures, (b) tried on a scratch copy across all diseases: only T1D moves, steps 5 -> 7 of 13 (38.5
  -> 53.8; #11 increased lipolysis and #13 DKA); no lowest share and no G3 count moves (T1D is set by genes, 19.4);
  the strict-rule figures of the item above do not change either. Recommendation: (b). The measure asks for a
  derivation from a cause to a symptom, and insulin deficiency -> lipolysis -> DKA is one, on 6 and 3 sound papers;
  as now the same chain covers the symptom yet leaves its own steps uncovered, which contradicts itself. On (b), a
  small change in `g3.py` (add those branches to the symptom branches) and regenerate the figures.
- **G3.21a-d-i-t-d-a-a-c-a-a-a-c-b Parkinson's: two covered steps no search will link, and one reading** (tiny, decision; from G3.21a-d-i-t-d-a-a-c-a-a-a-c, PR 605).
  Only matters if the strict steps rule above is taken. (1) #34 pharyngeal nerve alpha-synuclein pathology: its DisMech
  link in is from alpha-synuclein aggregation, so the step is its parent in a place and papers say where the
  aggregates are, not that one causes the other. Options: exempt such a step from the strict rule (recommended), or
  count "aggregates are found in the pharyngeal nerves" as the link. (2) #21 loss of descending drive: 0 sound papers
  (G3.16c); papers state the outcome of a sublaterodorsal lesion, not the lost projection, and G3.16e's hand link
  already steps over it. Options: leave it unlinked (recommended; strict steps then top out at 34 of 38), or
  merge DisMech steps 20 and 21. (3) Reading to confirm: #10 is named "Complement C3-C3aR Activation in Depression";
  its link in now rests on 3 papers saying brain inflammation raises C3, none about depression. Keep (recommended:
  the step's link out to depression carries the depression evidence), or hold the link in to depression papers.
- **G3.26-i-a-b Colorectal: do Lynch-syndrome tumours outside the bowel count as colorectal symptoms?** (tiny,
  decision; from G3.26-i-a). The HPO checklist for colorectal cancer (MONDO:0005575) takes the Lynch and HNPCC
  entries' signs, so stomach, ovarian and glioblastoma tumours are on it, and G3.26-i-a joined them off the
  mismatch-repair step (symptoms 20 -> 24 of 54 with the bone tumour). A reader may hold they are signs of Lynch
  syndrome, not of colorectal cancer. Keep (the checklist is the bar), or drop the three links (symptoms back to 21)
  and filter extracolonic Lynch tumours from the checklist as D6 does for own-syndrome subtypes.
- **G3.41-a-a-a-a Huntington: may dysarthria sentences count for "speech articulation difficulties"?** (tiny, decision;
  from G3.41-a-a-a). HD's checklist sign is HPO HP:0009088 ("impairment in the physical production of speech sounds",
  from Orphanet 399); dysarthria (HP:0001260) is its sibling, not its child, so D5 does not settle it. The link's
  meaning already says "causes dysarthria", but G3.41-a did not seed dysarthria for it. Options: (a) no, as now; (b) yes,
  dysarthria counts (Orphanet surely means it); (c) yes, and any speech production deficit counts too. On (b), seed
  42484500 ("hyperkinetic dysarthria, as seen in ... Huntington's disease", indirect pathway loss) and 26500513 (putamen
  lesions cause persistent dysarthria) and run seeds-only; one sound paper joins it (23 of 47). On (c) G3.41-a-a's
  28590448 and 41094130 come in too. `docs/g3-joins.md`, "G3.41-a-a-a".
- **D5, one rule for all: may a sound quote naming an HPO child sign count for its parent checklist sign?** (tiny,
  decision; coordinator, 2026-12-22). The same call is open in several places: colitis for inflammation of the large
  intestine (CGD, G3.43-b-a-a-a; 25296353 would join), recurrent pulmonary infections for recurrent respiratory
  infections (CGD, HP:0002783 under HP:0002205; 42534626 would join, PR 565), skin abscess for abscess (PR 538), pathologic fracture, vascular
  calcification, abnormal peritoneum (G3.26-h-a), and the G3.15x scan. Options: (a) no, as now (a narrower sign is a
  different finding); (b) yes for a child sign on the target side only; (c) yes, but count it as one paper short. One
  answer settles all of these; then rerun `check` on the turned-down rows.
  **The numbers (G3.D5-count, 2026-12-23, PR 648; `uv run python scripts/diseases/d5_count.py`).** Across the 30
  diseases with a model, 776 of 1,463 checklist symptoms are joined now. Under (b) 820 would be (44 more); under (c)
  807 (31 more). **No disease crosses 90 percent either way**; cystinosis comes nearest (81 of 92, 88.0; 83 is 90).
  Almost none of the gain is in the turned-down quotes. 43 of the 44 are signs that are not joined while an HPO
  child of theirs on the same checklist already is (achondroplasia's abnormal midface morphology under the joined
  midface retrusion; Gaucher's vascular calcification under calcification of the aorta), so under (b) they join with
  no new search. 21 of those 43 are HPO grouping terms ("Abnormality of the skeletal system", "Abnormal respiratory
  system physiology"); the script lists all 43. The quotes: 592 turned-down rows name a child or a parent of their
  sign, 565 on the target side (287 a child, 278 a parent) and 27 on the cause side (14 and 13), but only 38 of the 287
  sit on a sign not yet joined (17 signs), and read by hand they add 1 sign beyond the 43: adrenoleukodystrophy's
  abnormality of peripheral nervous system electrophysiology (26686055, "sciatic nerve conduction abnormalities").
  The script's two other quote-only joins do not hold (hemophilia's prolonged bleeding following procedure, turned
  down for its cause as well; NF1's freckling, whose sentence was turned down on causal grounds on the sibling link),
  so it prints 821 for (b). The reverse direction, which no option allows, is larger: 93 unjoined signs have only a
  joined parent (hemophilia 10 under abnormal bleeding, adrenoleukodystrophy 12, Parkinson's 11).

  | disease | symptoms now | (b) child sign counts | (c) one paper short |
  |---|---|---|---|
  | Alzheimer's | 33 of 43 | 35 | 35 |
  | rheumatoid arthritis | 28 of 36 | 29 | 29 |
  | colorectal cancer | 24 of 54 | 26 | 26 |
  | chronic granulomatous disease | 22 of 60 | 23 | 23 |
  | atypical HUS | 19 of 21 | 20 | 20 |
  | hemophilia A | 9 of 24 | 10 | 9 |
  | Huntington | 34 of 47 | 35 | 35 |
  | COPD | 13 of 19 | 15 | 14 |
  | Smith-Magenis | 19 of 109 | 22 | 19 |
  | neurofibromatosis type 1 | 13 of 76 | 17 | 17 |
  | cerebrotendinous xanthomatosis | 15 of 67 | 18 | 17 |
  | Gaucher | 70 of 147 | 77 | 75 |
  | Fabry | 48 of 67 | 49 | 49 |
  | alpha-mannosidosis | 23 of 92 | 25 | 24 |
  | achondroplasia | 49 of 63 | 50 | 49 |
  | adrenoleukodystrophy | 24 of 92 | 31 | 29 |
  | cystinosis | 79 of 92 | 81 | 81 |
  | Friedreich ataxia | 21 of 57 | 24 | 23 |
  | the other 12 (Parkinson's, type 1 and type 2 diabetes, multiple sclerosis, asthma, coronary artery disease, malaria, cystic fibrosis, sickle cell, phenylketonuria, Duchenne, Rett) | unchanged | unchanged | unchanged |
  | all 30 | 776 of 1,463 | 820 | 807 |

  Of the cases named above: colitis (CGD) and vascular calcification (Gaucher) are in the table; skin abscess and
  pathologic fracture add nothing (abscess and increased susceptibility to fractures are joined already); recurrent
  pulmonary infections (CGD, 42534626) is not counted, as the quote was only ever checked on the recurrent pneumonia
  link, so (b) gives CGD 24 after a seeds-only run; abnormal peritoneum (colorectal) has no link and no quotes to
  count. Limits: a child is found by HPO label or exact synonym in the quote, or by the reviewer's own words, so a
  child in other wording that only the checker turned down is missed; under (c) a sign whose joined child has no
  marks the script can read (3 signs) is counted as not joining.
- **G3.42-c-a Duchenne: may a drug-rooted chain count the exon-skipping steps?** (tiny, decision; from G3.42-c). Steps
  17 of 19 (89.5) set Duchenne's floor; one more step reaches 90. Steps 3 (ASO exon skipping) and 4 (restored dystrophin)
  reach a symptom truly only from the drug: eteplirsen raises skipping, which raises dystrophin, which lowers
  deficiency, ..., lowers weakness. From the DMD variants (the root `skeleton_chains.py` uses) the same route derives
  "variants lower weakness", false, so G3.42's proposed hand link was not added. (a) Count a step on a chain rooted at a
  joined drug when every link holds the bar (recommended: the steps are DisMech's treatment branch, and the 4 ASO drugs
  are joined on step 3 already; needs `skeleton_chains.py` to root at joined drugs too, and the drug-to-symptom
  conclusion is contested for eteplirsen). (b) Leave treatment-branch steps out of the steps checklist (19 -> 17;
  Duchenne 17 of 17). (c) Leave as is: 89.5. `docs/g3-joins.md`, "G3.42-c".
- **G3.43-a-a-a-b COPD genes: is 90 percent reachable?** (tiny, decision; from G3.43-a-a-a, PR 540). Genes 10 of 29 set
  COPD's floor (34.5). The other 19 are GWAS loci; 19 searched in G3.43-a-a and -a-a-a found no lung knockout or block
  experiment, and MGI lists no lung phenotype for 12 of them. (a) Leave genes as the floor (recommended for now; honest).
  (b) Narrow the COPD gene checklist to genes with an experimental or mendelian basis. (c) Allow a new evidence kind
  (eQTL colocalisation in lung tissue) for GWAS genes. `docs/g3-joins.md`, "G3.43-a-a-a".
- **G3.21a-d-i-t-c Can a mouse paralog's knockout stand for a human gene?** (tiny; from G3.21a-d-i-t). SIGLEC9 joins
  Alzheimer's step 5 on Siglec-E knockout microglia and mice (3 primaries, 3 reviews). Siglec-E is the usual mouse
  counterpart of human Siglec-9 (and Siglec-7), but the CD33-related Siglecs are not 1:1 orthologs. MS4A6A joined partly
  the same way, on Ms4a6d, though it also has human iPSC-microglia papers (G3.21a-d-i-b). (a) Yes, when the mouse gene is the named functional counterpart and MGI or
  HCOP lists it as the ortholog (recommended: SIGLEC9 stays joined, and its meaning names the mouse protein). (b) Only
  for 1:1 orthologs: SIGLEC9 leaves and genes fall 29 -> 28 of 51; MS4A6A keeps its 2 human papers. `docs/g3-joins.md`, "G3.21a-d-i-t".
- **G3.41-e Huntington: may a drug join on the symptom it treats?** (decision; from G3.41). Tetrabenazine joins on
  chorea itself, the first treatment on a symptom, because the skeleton has no dopamine step; `g3.py` already allowed
  it, and the small-disease joins test now does. The alternative is a hand step (striatal dopamine release) with
  tetrabenazine on it and a link on to chorea. Keep as is, or move it to a hand step? `docs/g3-joins.md`, "G3.41".
- **G3.40-d Small diseases with no approved drug: swap them, or change the bar?** (from G3.40). None of the 79 small
  diseases without a checklist has a ChEMBL approved drug, so none can have all four checklists; 60 have the other
  three. D3's swap pool has only 21 single-gene diseases with all four (about 36 with rare multi-gene ones); 3 of
  the 21 are inborn errors of immunity, 4 with the wider scan. (a) Swap under D3 (the list's 50 IEIs fall to about 6). (b) Mark treatments "none
  approved" for such a disease and take the lowest share over the other three (60 could count). (c) Both: (b), and
  swap only the 19 that lack a gene or a DisMech file (17 are IEIs, so about 37 IEIs stay). Recommendation: (c). `docs/g3-small-sources.md`.
- **G3.26-e-c Colorectal step 4: should a one-arm gene count, or should the step split?** (from G3.26-e). Step 4
  ("Cooperative WNT and RAS/MAPK pathway activation") needs a quote naming both arms; BRAF/NRAS (RAS/MAPK only) and
  CTNNB1/AMER1/DUSP10/EP300/PTGER4 (WNT only) almost never have one, so 7 of the 13 unjoined colorectal genes are
  stuck. (a) Leave as is (most of these genes never join). (b) Credit a gene that raises either arm of the
  cooperation. (c) Split step 4 into a WNT step and a RAS/MAPK step so each gene joins its own arm. `docs/g3-joins.md`,
  "G3.26-e".
- **G3.26-d-a Colorectal: may "neoplasm of the rectum" off the adenoma-carcinoma sequence take a rectal-cancer
  quote?** (tiny; from G3.26-d). The link stays at 1 sound paper (40629614). Papers say "rectal cancer develops
  through the adenoma-carcinoma sequence" (29630254), which D5 turns down as narrower; no sentence in about 1,000
  papers names a rectal neoplasm short of cancer arising from an adenoma, since a rectal adenoma is itself a rectal
  neoplasm. (a) Leave it unjoined (one symptom, 1.9 points). (b) For a "gives rise to" target, let a quote naming a
  narrower tumour (rectal cancer) count: 29630254 joins, 15 -> 16 of 54 since G3.26-f, no floor move while genes are lower (recommended: the cancer is a rectal
  neoplasm, so the quote proves the link; D5 guards symptoms, where a narrower sign is a different finding).
  (c) Drop the link as restating the tumour, as colon cancer's does. `docs/g3-joins.md`, "G3.26-d".
- **C26-b Should a disease link backed only by animal quotes count toward G3?** (tiny; from C26). 119 of 2,539
  disease links with a sound supporting quote rest on animal quotes alone (4.7 percent; Alzheimer's 19, multiple
  sclerosis 16, Rett 14, Parkinson's 12, cystinosis 2). (a) Yes, as now (recommended: the accepted measure prints human
  share beside the test, not in it, and the animal result is usually the only experiment). (b) No: g3.py drops
  `mechanistic` quotes from the bar, some figures fall, and those links need a human paper. (c) Model the species:
  `in_taxon` human claims plus a `transport` step per animal result, so `Statement.taxonConsistent` applies (large).
  `changelog.d/2026-12-21-C26.md`.
- **G2.9k-b-a May a CTC1 (Coats plus) quote say "bone marrow failure" for bone marrow hypocellularity?** (tiny; from
  G2.9k-b). No paper the search can read names CTC1 or Coats plus with hypocellular marrow in one sentence (Anderson
  and Polvi 2012 are abstract-only to it; changelog.d/2026-12-21-G2.9k-b.md). HPO lists "Bone marrow failure" as an
  EXACT layperson synonym of HP:0005528, and reviews say Coats plus is characterized by it (37627314, 39837650).
  (a) No, leave CTC1 without a symptom (recommended: G3 leaves layperson synonyms out, G2.9k read "bone marrow failure"
  as not hypocellularity, and inborn errors at 91.2 percent are not G2's floor, so one row moves no figure).
  (b) Yes, for this link only: add the synonym to its meaning and run the Haiku search and Opus recheck on those
  papers (510 to 511 of 559). (c) Let a case report's patient sentence count when its title names the gene (G2.7's
  quote test): Keller 2012's "Bone marrow examination revealed marked hypocellularity (<5%)" would pass, and so might
  other rows' case reports.
- **G3.32-g-a Does a dose-response between parasite density and a marker count as the blood stage raising it?** (tiny;
  from G3.32-g). Malaria's raised-CRP join is contested (1 sound paper for, 1 quote against); open-access malaria papers
  only say CRP "is significantly correlated with" or "positively associated with" parasite density (39997008, 40696137,
  39598252), which the meaning turns down. (a) No: leave it contested (recommended: it already meets the small-disease
  bar, so nothing in G3 moves either way). (b) Yes: widen the meaning to accept a dose-response and recheck those 3
  papers; with the quote against kept the verdict would still be unsupported (belief 9/13, disbelief 2/13), not
  established. `docs/g3-joins.md`, "G3.32-g".
- **G3.21a-d-i-q-a Does a human allele that lowers a gene's expression count as loss of function?** (tiny; from
  G3.21a-d-i-q). The protective CTSH allele rs2289702 T lowers CTSH mRNA and protein in the brain and "associates with
  better cognition and lower amyloid burden" (42741981, 2026). The gene meanings count a "loss-of-function variant" and
  exclude "genetic association with Alzheimer's disease alone"; this is an association with the step, through an
  expression change. (a) No: keep it out (recommended for now: no join yet rests on this, and CTSH would still have
  only one paper, as the knockout primary 36739351 reports uptake, not load). (b) Yes: add it to the sign convention;
  CTSH moves to step 1 (raises) at one paper. Alzheimer's gene floor: see also G3.17k, as all 23 unjoined Alzheimer's
  genes are GWAS-locus genes and none has a second functional paper in reach. `docs/g3-joins.md`, "G3.21a-d-i-q".
- **Cystinosis: is cystine nephrolithiasis (HP:6001031) a mis-annotation?** (from G3.30a-cystinosis-next-d). A search
  of 198 cystinosis papers finds no sentence tying cystine stones to cystinosis, and one saying they are cystinuria's
  (35326395: in cystinosis cystine stays in cells; in cystinuria it forms stones in the urine). Drop it from the
  checklist (92 to 91 terms), or keep it unjoined? `docs/g3-joins.md`, "G3.30a-cystinosis-next-d".
  G3.30a-cystinosis-next-g: no ruling alone takes cystinosis to 90 percent. Every unjoined term is now searched;
  dropping this term gives 79 of 91 (86.8); G3.15x option (b) adds growth abnormality and abnormal cornea morphology
  (joined children), 81 of 92 (88.0); both, 81 of 91 (89.0), one short. Until then cystinosis has no Ready task.
  `docs/g3-joins.md`, "G3.30a-cystinosis-next-g". **G3.15z-c: cystinosis is now 83 of 92 (90.2) without either
  ruling**; dropping this term gives 83 of 91 (91.2), option (b) 84 of 92 (91.3). It counts the contested
  storage-to-tubule link (as GPNMB and TAGAP): if a ruling ever says a contested link does not count, add the direct
  CTNS-deficiency-to-proximal-tubule link first (41596280, 41876818 hold it; G3.15z-b, weighed, not added), or
  cystinosis falls back under 90.

- **G3.31 licence: is it fine to read SemMedDB through the open mirror and keep its abstract sentences?** (small; from
  G3.31). SemMedDB is under the UMLS Metathesaurus License; we read it from the Translator project's open mirror with
  no key and keep 255 abstract sentences with PMIDs (no concept table). Options: (a) fine as is (recommended: the
  sentences are PubMed abstract text, as our quotes already are); (b) apply for a UMLS licence (free) before using it
  further; (c) drop the kept sentences and keep PMIDs only. `docs/g3-joins.md`, "G3.31".
- **C26-a: make the `pytest` check required on main? Recommend yes.** (tiny; from C26, PR 411). The job
  (`.github/workflows/pytest.yml`, check name `pytest`) ran 44 s end to end on a cold cache (611 passed, 21 skipped; the
  tests themselves took 16 s), far under the 5-minute bar, and runs offline with no API key. Required checks today:
  "Default Lean build" only. Add `pytest` in Settings > Branches > main. The 21 skips are tests that need a downloaded
  source and skip themselves in CI, so CI does not check those regenerations (they run on the machines that hold the
  cache).

- **D5: does "a mutation in FGFR3" in an achondroplasia sentence name step 1 (the gain-of-function G380R)?**
  (tiny; from G3.15p-achondroplasia-next-c). "Due to an autosomal dominant mutation in fibroblast growth factor
  receptor 3 (FGFR3), people with achondroplasia have ... hypermobile joints (hips, knees, shoulders)" (35525989). Opus
  turned it down: the step's meaning asks for an activating or gain-of-function mutation, G380R or impaired
  down-regulation. Nearly every achondroplasia case is G380R, but no sound step-1 quote yet rests on a bare "mutation".
  If yes, knee, hip and generalized joint hypermobility join (45 to 48 of 63 since G3.15p-achondroplasia-next-h, -i): widen step 1's meaning and rerun the 3
  links. `docs/g3-joins.md`, "G3.15p-achondroplasia-next-c".
- **G3.15ae-a Does global developmental delay belong on Rett's symptom list?** (decide, tiny; from G3.15ae). It is
  on the checklist (46 symptoms) but Rett's early development is near normal, and 48 papers (Europe PMC order, PMC
  full text) gave no quote tying fewer synapses or spines to it. Options: keep it (likely unjoinable; model ceiling 13 of
  46) or take it off under D3's swap rule (ceiling and now 12 of 45, 26.7 percent; G3.15ag joined microcephaly). `docs/g3-joins.md`, "G3.15ae".

- **G3.13n: does a drug side effect count for a symptom the checklist holds for a monogenic subtype?** Parkinson's
  myoclonus (HP:0001336) joins as *levodopa raises myoclonus* (3 papers), on the precedent of *levodopa raises
  dyskinesia* (G3.13c). But HPO puts dyskinesia on typical Parkinson's (frequent), while myoclonus comes only from PARK1
  and atypical syndromes, where it is intrinsic (cortical), and levodopa-induced myoclonus is uncommon. Keep it (as now),
  or count treatment-to-symptom links only where the symptom is common in treated typical disease? Since G3.13n-a myoclonus
  also joins by *alpha-synuclein aggregation raises myoclonus* (2 weak papers), but both are about dementia with Lewy
  bodies, so that route holds only if G3.15s lets a sentence on another Lewy body disease join; if both rules go strict,
  myoclonus is off (34 of 58). `docs/g3-joins.md`, "G3.13n", "G3.13n-a".
- **D5: does bone "weakening" leading to "pathological fractures" name increased susceptibility to fractures?**
  (tiny; from G3.15p-gaucher-next). PMID 42990837 (a type 1 Gaucher case report): "mineralization defects caused by
  abnormal bone remodeling ... osteopenia, leading to bone pain and weakening. This can result in ... pathological
  fractures". Opus calls it sound; the lead turned it down under D5 (pathologic fracture is the HPO child; "weakening"
  is not an HPO synonym). If yes, Gaucher gains increased susceptibility to fractures (12 to 13 of 147): delete its row
  in `data/evidence/gaucher_disease/symptoms-rejected.tsv`, then as the hepatosplenomegaly item below.

- **D5: does "splenomegaly, hepatomegaly" in one causal sentence name hepatosplenomegaly?** (tiny; from G3.15p
  Gaucher). A Gaucher review (PMID 28218669) gives infiltration by Gaucher cells as "the main cause of the cytopenia,
  splenomegaly, hepatomegaly". The lead turned it down under D5 (it names the term's two HPO parents, not the term).
  If both named together count as the term, Gaucher gains hepatosplenomegaly (symptoms 12 to 13 of 147, 8.2 to 8.8
  percent): delete its row in `data/evidence/gaucher_disease/symptoms-rejected.tsv`, reset its mark in
  `symptoms/marks.tsv` (now `sound=no`, "rejected in review"; `apply_recheck` skips such rows), reapply the Opus
  recheck, then rerun `review` and `skeleton_chains.py`.

- **Hemophilia A: keep the mechanistic clot -> bleed shape, or add direct factor-VIII-deficiency -> bleed links?**
  (G3.12i, PR below). The DisMech skeleton routes all 12 bleeds through "unstable fibrin clot formation" (step 6). A
  fresh, tightened, clot-level search (Opus queries, Haiku checker, Opus recheck) found **no sound quote for congenital
  hemophilia A** on any of the 12 clot -> bleed links or on "intrinsic tenase dysfunction -> impaired thrombin
  generation": papers state each bleed as a manifestation of the disease, not of the clot. (The only two clot-level /
  mechanism quotes found are from *acquired* hemophilia A, a neighbouring autoimmune condition, rejected on G3.12f's
  standard.) So symptoms stay **2 of 24 (8.3 percent)**, though 11 of 24 are reachable in the model. Options:
  **(a)** keep the mechanistic shape, accept 2/24 as honest and sparse; **(b)** add a direct factor-VIII-deficiency ->
  bleed link for each bleed and search at the disease level — the abundant "hemophilia A presents with [bleed]"
  statements would then count, plausibly lifting symptoms from 2 to ~11 of 24 (8.3 -> ~45.8 percent) and the lowest
  share to ~50 percent, at the cost of claiming "the disease causes the symptom" and bypassing the mechanism every
  other disease here keeps; **(c)** admit acquired-HA quotes for the *mechanistic* links only (grounds the tenase link,
  lifts steps 3/6 -> 5/6, leaves symptoms 2/24); **(d)** as (c), plus acquired-HA quotes on clot -> bleed links
  (PMID 42948504 grounds unstable clot -> prolonged bleeding, a checklist symptom, so symptoms rise above 2/24). `docs/g3-joins.md`, "G3.12i".
  **G3.30a-hemophilia-next, 2026-12-19:** 6 more clot -> bleed links (gingival bleeding, subcutaneous hemorrhage,
  spontaneous hematomas and 3 trauma/procedure bleeds) found 0 sound at 24 to 27 papers each, so 18 such links now
  stand at 0; under (b) these 7 would be searched again at disease level.
  **G3.30a-hemophilia-next-a, 2026-12-23:** a clot-level sentence search joined the general link (unstable clot ->
  prolonged bleeding, i.e. abnormal bleeding; symptoms 5 -> 6 of 24, 25.0 percent, steps 3 -> 4 of 6): "impairs the
  formation of a stable fibrin clot, leading to prolonged bleeding" (41080604). The other 17 bleeds still have none;
  for them papers write "the inability of blood to clot properly, which leads to [bleed]", which the checker turns down.
  **G3.30a-hemophilia-next-b, 2026-12-23:** a sentence search for clot words beside named bleeds joined bruising,
  bleeding with minor or no trauma and muscle hemorrhage (symptoms 6 -> 9 of 24, 37.5 percent); 12 bleeds still have
  no clot-level quote.
  **G3.30a-hemophilia-next-c, 2026-12-23:** hematoma and mucosal/obstetric searches (309, 398 and 749 papers; 132
  sentences) found no clot-level quote for intramuscular hematoma, menorrhagia, post-partum hemorrhage, epistaxis,
  gingival or oral bleeding, so symptoms stay 9 of 24. Under (a) the clot-level route is spent for the 12 dark bleeds:
  each named bleed has now had a clot-word sentence search. Further gains need (b).
  **Coordinator, 2026-12-17:** the same wall now holds colorectal at its lowest share (symptoms 5.6 percent; abdominal
  pain and fatigue are only ever stated as presenting symptoms, G3.21a-j) and slows Alzheimer's symptoms. Option (b),
  as one general rule (a disease-level "presents with" link counts a checklist symptom when no mechanistic link joins
  it), would lift several diseases at once and end most of the per-symptom hand-seed searching.

- **Should a narrower loss record beat a generalisation from a wider clade? (01b-r, program 01b rule 4)** In program
  01b, today's core fuses the icefish family's haemoglobin loss record with "Euteleostomi has haemoglobin" (from
  zebrafish and human) and reads contested, where the truth is refuted. Options: (a) keep fusion (today); (b)
  specificity: a record on a clade strictly inside the generalisation's clade replaces it. By inspection, not run, (b)
  turns 12 SILENT rows into PASS (L1, L2, L4, D01+ to D09+; 16 to 28 PASS of 85, after 01b-E17; 7 rows before it). It needs no retention
  default, so it is smaller than (k), but it would be the core's first rule that withdraws a conclusion. (c) wait for
  (k) with defeat (E12, gated on E14). **Recommended: (b), as a prototype outside the core first** (`BioLean/Proto/`,
  run on the 85 rows), adopting it only if no row turns wrong. `docs/programs/01b-descent-sketch.md` sections 5.8, 5.9.

- **Do hedged quotes count? ("may", "might", "likely", "presumed")** (coordinator, 2026-12-16). No rule
  settles it, so landing agents decide case by case and disagree: G2.18d rejected "may trigger"; G3.13f and G3.16e
  kept hedged general mechanisms; on 2026-12-16 "presumed" (sickle cell chest pain, PR 195) and "likely" (iron
  deficiency, PR 195) were turned down; "might be involved" (RA nodule, PR 197) and "may play a pivotal role" (Fabry
  nephropathy, PR 198, on G3.15c's precedent) were kept as hedged general mechanisms. Options: (a) a hedge never
  counts (RA symptoms 20 of 36, Fabry 18 of 67, cystinosis 23 of 92 instead of 28); (b) a hedged general mechanism counts but a hedged guess about one
  patient does not (today's practice); (c) a hedge counts as half a paper. One ruling makes every landing
  consistent and may move the RA, Fabry and sickle cell numbers.
- **Rheumatoid arthritis genes cannot reach 90 percent under D12 either (G3.8r, G3.8s, G3.8s-next, G3.8s-next-a, G3.8s-next-b, G3.8s-next-c).** 55 of 72 joined since G3.8s-next-c (ANKRD55, SPRED2, ARID5B, MACIR on step 7, CCR6; 17 left, 13 with no known immune mechanism); 49 since G3.8s-next-a (BLK lowers the autoimmune response; 48 since G3.8s-next, 41 before: RASGRP1, CD83, FCRL3, CD226, CCL21, NCF2 and IL13 joined on PMC sentence-search seeds); G3.8s
  searched the 10 moderate/one-lab genes and 5 joined (TAGAP, UBASH3A, PLCL2, TNFSF15, LBH), 5 stayed short, so the
  realised ceiling is about 41 of 72 (56.9 percent), plus CCR6 and MACIR if G3.8t's ruling allows them. The other 23 have no known mechanism on an RA
  step (no known function, DNA repair, cilia, or a neighbour's locus, as ANKRD55 at IL6ST and C1orf141 at IL23R). The
  options are the Parkinson's item's below. Also one ruling: may the PADI2 link's mucosa include lung parenchyma
  (its meaning says lung; PR 112 said no)? PADI2 joined in G3.8r on a colon cell line and a review sentence.
- **Parkinson's genes cannot reach 90 percent under D12 (G3.17s).** 27 of 39 joined (VPS13C in G3.17t); GAK is placed but short (G3.17t);
  the other 11 have no Parkinson's mechanism (G3.17u), several riding on a neighbouring joined gene. Options: a higher
  Open Targets cut, Open Targets' locus-to-gene score in place of the overall score, or one gene per locus. Each needs
  only a checklist rebuild (`docs/g3-joins.md`, "G3.17s").
- **May a join to a narrower HPO term count for its broader checklist term? (G3.15x)** Adrenoleukodystrophy's new
  chain ends at HP:0007020 (progressive spastic paraplegia); the checklist has its parent HP:0001258 (spastic
  paraplegia) and HP:0007199 (progressive spastic paraparesis, not an ancestor). No symptom mapping does this today
  (Parkinson's mapping file maps steps only). Options: (a) no; (b) yes for ancestors only (HPO's true-path rule: a
  patient with the child term has the parent); (c) as (b) plus near-synonyms such as paraparesis. Coordinator
  recommends (b): symptoms 2 to 3 of 92; (c) gives 4 of 92. Would apply to every skeleton.
  PR 215 (G3.15x) took the part that needs no ruling: a quote that names the checklist term counts (5 terms over 5
  diseases); adrenoleukodystrophy's HP:0001258 stays here, and its quote says paraparesis (partial), not paraplegia.
  Survey (G3.15w, `docs/g3-joins.md` "G3.15x survey", hp.obo v2026-12-09, nothing changed): (b) gains 24 checklist
  terms over 10 diseases; G3's count stays 1. Symptoms: adrenoleukodystrophy 2 to 6 of 92 (2.2 to 6.5; steps 3 to 5,
  not 2 to 3: spasticity, adrenal physiology and skin pigmentation come in too), Gaucher 10 to 16 of 147 (6.8 to
  10.9; steps 16 to 17), achondroplasia 18 to 22 of 63 (28.6 to 34.9; steps 9 to 10), Friedreich ataxia 4 to 6 of 57
  (7.0 to 10.5), rheumatoid arthritis 13 to 15 of 36, sickle cell 11 to 13 of 28, hemophilia A 2 to 3 of 24, atypical
  HUS 19 to 20 of 21, Fabry 17 to 18 of 67, alpha-mannosidosis 18 to 19 of 92; Parkinson's, Rett, cystinosis none.
  Catch: 8 of the 24 are broad "abnormality of" groupings (skeletal system, blood, cardiovascular system, movement,
  and so on) that any one narrow sign joins. A (b2) that skips such grouping terms would keep the other 16. G3.15p-gaucher-next-i, -g: (b) newly adds Gaucher abnormality of the eye (from slowed horizontal saccades; hypertonia and abnormality of movement were already reachable through spasticity and myoclonus), and a narrower-term quote such as akinesia's "forelimb akinesia" (30155513) would count; (b2) adds none of the groupings.
  G3.30a-fabry-next-c: (b) would also join Fabry abnormal renal tubule morphology (six papers say Gb3 storage causes
  tubular atrophy, the child term; 49 to 50 of 67).

- **The `claude` CLI login on this machine has expired** (found 2026-12-14 by G2.18a). Scripts that call models
  through the CLI fail ("this login reached its time limit"); agents fall back to answering the calls with subagents
  (`--pending`), which works but is slower. Fix: `claude auth login`, or `claude setup-token` and set
  `CLAUDE_CODE_OAUTH_TOKEN` for unattended jobs. **Works again on 2026-12-16:** G2.18d's reviews round and batch 2
  (PR 187) ran every model call through the CLI; check with `claude -p --model haiku "say ok"` before using `--pending`.

- **Processes share: three questions (G2.19, `docs/g2-processes-route.md`).** The two tasks that need no decision
  landed (G2.19a, b, PR 183): 311 of 662 (47.0); cells (42.2, PR 187) set G2 now. The rest hangs on these.
  (1) **May mouse evidence count for a process, as D8 allows for cells?** 149 missing processes have a mouse
  experiment with a paper and no human one. Options: (a) no; (b) only where GO's curators already carried it to the
  human gene: 363 (54.8); (c) any mouse experiment with a paper, stated in a mouse context, no-mouse number beside:
  400 (60.4); (d) as (c) plus rat, zebrafish and others: 410 (61.9). Recommendation: (c).
  (2) **May a process count when a narrower process is stated** (lymphocyte homeostasis from B cell homeostasis)?
  The same question as G3.15x for symptoms; sound in this direction by GO's own rule, unlike D10's. Options: (a)
  no; (b) yes, as a statement Lean derives, on its own line: 85 more after (1c), to 485 (73.3); 75 without mouse.
  Recommendation: (b). Not recommended: counting a process because a gene regulates it (17 more).
  (3) **Drop the 18 terms GO itself limits to arthropods, plants or birds** (hemocyte differentiation, plant-type
  hypersensitive response, bursa of Fabricius development)? List 662 to 644. Recommendation: yes.
  With all three yes: 485 of 644 (75.3 percent) from imports; the rest needs quotes, and my estimate of the end
  point is 84 to 87 percent, short of 90. 135 of the missing processes have no gene annotated in any species.
- **Cells share: 90 percent of the 576 is out of reach; which list? (G2.18, `docs/g2-cells-route.md`)** Today's
  rules end near 255 cells (44 percent, estimate). Dropping the paper rule gives 208; taking markers and functions
  from any ancestor and lineage from the name gives 493 (85.6 percent), still under 519. The list is what binds: 359
  of the 576 are never seen in human single-cell data (mouse sorting gates, CL's own marker splits, "cell X of tissue
  Y" terms). Options: (a) keep 576 and accept the ceiling, so G2 never reaches 90; (b) measure on the 217 cells seen
  in human data (CELLxGENE human cell types or HuBMAP tables; 112 count now, 51.6 percent; estimate 74 to 81 percent
  reachable), with the 576 figure beside; (c) HuBMAP's 84 only (63 now, 75.0 percent). Recommendation: (b).
- **Cells share: may CL's place or state axiom stand where a marker would? (G2.18)** 97 of the 197 cells with no
  marker are defined by where they are or what state they are in (meningeal macrophage, cycling T cell), which is
  what tells them apart. Options: (a) no; (b) yes, same paper rule, printed on its own line: 29 cells count at once
  (189 to 218) with no search. Recommendation: (b). This also makes the "by name" lineage question below matter
  more: 102 cells with no lineage paper have a parent their own name states.
- **For Dan: does a sentence about another disease join a symptom? (G3.15s, D5)** Proposed D5 line: "The quote's
  sentence must be about this disease, a class of diseases that holds it, or the symptom in general; a sentence about
  one or more other named diseases does not join (judged by the sentence, not the paper). Such quotes are reported
  beside the share." It would now remove 10 small-disease symptom joins (11 when first counted): alpha-mannosidosis
  18 to 9 of 92 (19.6 to 9.8 percent; macroglossia, atypical behaviour, dysostosis multiplex, hypotonia, frontal
  bossing, pneumonia, scoliosis, skeletal dysplasia, craniofacial hyperostosis; G3.15u found no own-disease sentence
  for any of them) and Friedreich ataxia 4 to 3 of 57 (7.0 to 5.3; optic atrophy). Adrenoleukodystrophy no longer
  loses hyperpigmentation (PR 172 found general quotes); atypical HUS, Fabry, Gaucher (G3.15w), achondroplasia,
  sickle cell and hemophilia A are unchanged. Judging by the paper instead would also cost
  atypical HUS 3 joins (to 76.2 percent) on sound general sentences, so not that. Recommendation: take the line; the
  alpha-mannosidosis quotes are about glycosaminoglycan storage, not its own (`docs/g3-joins.md`, "G3.15s").
- **24 B-cell marker splits no paper names (G2.17e batch 7).** CL splits naive, IgG, unswitched and class-switched
  memory B cells by CD38, B220 and CD24 (CL:0002101 to CL:0002123, CL:0002051, -53, -55), citing only CL's own redesign
  paper (PMID 20123131). No paper names them (0 Europe PMC hits for the exact names), so under D9 they can never gain a
  function: the cells share tops out at 552 of 576 (95.8 percent), still above 90. Options: (a) leave them, the
  ceiling does not block G2 (recommended); (b) take them out of the 576 as curation artefacts; (c) let a quote on the
  named parent with the same CD38 state count (an exception to D9). Batch 7 left them unpinned under (a).
- **May a disease's root step carry the symptoms no step explains? (G3.15c)** Across the 8 small diseases, 336 of
  the 456 checklist symptoms DisMech leaves out have no import route to a step (HPO is_a and anatomy place 120;
  `docs/g3-joins.md`, "G3.15c"): diarrhoea, fatigue, anaemia and short stature in Fabry disease, for example. 21 of
  Fabry's 28 such symptoms are named in papers already read, so a step is what is missing, not a paper. Options:
  (a) no: each needs a hand-written step link, as RA's G3.10b (slow, and often there is no fitting step); (b) yes:
  a link from the root step (the enzyme deficiency) straight to the symptom, when a quote says the deficiency causes
  that symptom by name; (c) as (b), but counted and reported apart from the share, as D14 does for drugs joined only
  to a symptom. Recommendation: (c). The claim is true and sourced, but a one-link chain explains nothing between
  cause and symptom, so it should not look the same as a symptom the model reaches through its steps. Without (b)
  or (c) no small disease but atypical HUS can reach 90 percent on symptoms.
  Instance (G3.23-b, 2026-12-19): Gaucher's type 3c calcification terms now hang off step 1, GBA1 Mutation, on
  Gaucher sentences naming the D409H genotype; 4 joined symptoms depend on it (56 of 147 with them, 52 without).
- **Does HPO's definition wording name "the symptom itself"? (G3.15c, D5)** Fabry's renal insufficiency has two
  quotes: "kidney failure" (HPO lists "Renal failure" as an exact synonym) and "progressive renal dysfunction" (not a
  synonym, but HPO defines the term as reduced performance of the kidneys). G3.13b kept "cognitive decline" for
  mental deterioration on the same ground. Both checkers kept it and it is in. Strict reading: drop the autophagy
  to renal insufficiency link (the symptom stays joined by the other). Recommendation: keep the definition reading.
- **Should a contested link count toward a G3 share? (G3.17q)** GPNMB has 3 sound papers that it lowers MAPK
  activation and 6 that it raises it; signed either way it passes the 2-paper bar, so the genes share counts it
  whatever the sign. Options: (a) keep the bar as is (papers for only); (b) count a link only when its verdict is
  not contested or refuted (Parkinson's would lose GPNMB and any other contested join). Recommendation: (b) for
  joins, since the share is meant to say the model explains the item.

- **Cell lineage: may the parent's qualifier come from the cell's own name? (G2.16f)** CL's parents carry a qualifier:
  B cell is_a "lymphocyte of B lineage"; CD4-positive helper T cell is_a "CD4-positive, alpha-beta T cell". Reviews say
  "B cells are a type of lymphocyte" (PMIDs 34408415, 40083548, 40779187) and "αβ T cells are divided into CD4+ helper
  T cells ... and CD8+ cytotoxic T cells" (29895956, 41836149, 40642056). The checker turns these down: the quote gives
  only "lymphocyte" or "αβ T cells", and "B lineage" or "CD4-positive" comes from the cell's name. Options: (a) keep
  the rule; (b) accept a quote that states the parent's kind when the rest of the parent is in the cell's own name: B
  cell and CD4-positive helper T cell join (185 to 187). A sharper case of the same question: mature T cell is_a T cell,
  mature eosinophil is_a eosinophil and activated CD4-positive alpha-beta T cell is_a CD4-positive alpha-beta T cell are
  true by the name alone; no paper says them, so under (a) these 3 can never count. Recommendation: (b), and count a
  name-entailed is_a without a quote, reported beside the share as "by name" (3 more, to 190). The same question now
  holds 4 broad groupings (G2.18c, PR 189): immature T cell, immature alpha-beta T cell, myeloid leukocyte and
  mononuclear phagocyte (its one quote, "a family of phagocytic mononuclear leukocytes", was rejected at landing).
  PR 264 adds two more of the first kind: mature NK T cell is_a "mature alpha-beta T cell" ("NKT cells are αβ T
  cells", PMIDs 39613733, 34572874, 34579186; "mature" is only in the name) and B cell, CD19-positive is_a B cell.
- **Is the gene checklist too wide for a mechanism model? (G3.17k)** No import fixes type 2 diabetes genes:
  Reactome, GO-CAM and IEA GO together place 3 more of the 207 unlinked genes. The cause is D12's list: 216 of 243
  genes are there by a GWAS locus alone (Open Targets guesses the gene; curated GO places 27, 12.5 percent), 27 by
  evidence about the gene itself (rare coding variants or Mendelian disease; 16 placed, 9 joined now). Across the 9
  large diseases: 663 of 784 genes are locus-only. Options: (a) keep D12; type 2 diabetes genes stop near 16 percent
  and the disease can never count. (b) Checklist = genes with gene-level evidence, locus-only genes shown beside the
  share: type 2 diabetes 27, Parkinson's 20, colorectal 38, Alzheimer's 12, CAD 9, RA 6, type 1 diabetes 5, asthma 2,
  MS 2 (thin for the immune diseases). (c) As (b), plus a locus gene backed by a mouse model or a drug target with
  clinical precedence (approved or in trial; Open Targets does not say which): 225 genes, type 2 diabetes 53, RA 33, asthma 15. Recommendation: (b), or (c) if 2 genes is too few for
  asthma and MS. Tables in `docs/g3-joins.md`, "G3.17k"; per-gene data in `data/diseases/joins/gene_sources.tsv`.
- **May a disease's symptom list join a mechanism to a symptom? (G3.8n)** Asthma papers say "asthma is characterised
  by episodes of airway narrowing leading to ... wheeze, shortness of breath, chest tightness and cough" (PMID
  32317829). The checker turns such sentences down as about the disease as a whole, which keeps every asthma symptom
  unjoined (31 symptom quotes, 2 sound). Options: keep the rule (hand links, G3.8p); or accept a quote that names the
  mechanism, a causal word ("leading to", "causes") and the symptom, even inside a list. The second would also reopen
  Parkinson's and RA symptom quotes. **Update (G3.8p):** in practice the Opus recheck already keeps the second shape
  (it kept this very sentence, 32317829, and 3 more like it); asthma's chest tightness counts only through them, and
  wheezing (after the PR 285 review tied it to bronchoconstriction) has one such quote of its two (21659974), so
  choosing the first option takes asthma symptoms from 4 to 2 of 8. Cough and exercise intolerance hold on plain
  causal quotes.
- **May a mapping row count a symptom that is a model step or the disease itself? (G3.10e)** Three of RA's counted
  checklist symptoms are not downstream of any step: autoimmunity (HP:0002960) is step 1 (Autoimmune Response), the term
  "Rheumatoid arthritis" (HP:0001370) is the disease, and abnormality of tumour necrosis factor secretion is step 2 (not
  in the counted 36). `g3.py` counts a symptom only at the end of a derivation (a cause reaches it), so a model node or
  the disease label can never count, however well the model holds it. Options: (a) no, leave them uncounted; (b) a
  mapping row may count a symptom whose HPO term is exactly a model step (or the disease), reported beside the share, since
  the model does contain it. (b) would raise RA symptoms 17 to 19 of 36 (47.2 to 52.8 percent; autoimmunity and the RA
  term; TNF secretion is not counted). Would apply to every skeleton disease whose checklist repeats a step name.
  Recommendation: (b), reported beside, as D14 does for drugs joined only to a symptom.
- **D6's DailyMed rule drops 68 drugs, not 5 (PR 102).** The question named 5 junk RA drugs; in fact 22 RA drugs rest
  on a DailyMed label alone (auranofin, penicillamine, 10 NSAIDs, 5 corticosteroids, and the 5), 7 of them joined, and
  21 CAD drugs (every statin, aspirin, ticagrelor, evolocumab: CAD treatments 25 to 2). Carried out as decided. Options:
  keep it; or drop only the named junk drugs as known-bad rows (as `CHEMBL_KNOWN_BAD_INDICATIONS` does) and undo the
  rule (one line in `write_disease_checklists`). Recommendation: undo the rule, list the junk ones.
- **Tuberculosis has no gene checklist under D12** (PR 102): Open Targets has no gene at 0.7 (5 at 0.5) and no
  Mendelian gene, so TB can never count. Options: a lower cut for TB alone, or host susceptibility genes from GenCC's
  Moderate class, or accept it. Step-out (coordinator, 2026-12-23): a fourth option is the IUIS Mendelian
  susceptibility to mycobacterial disease genes (IL12RB1, IFNGR1, IFNGR2, STAT1, IRF8, ...), already in
  G2's inborn-error list (`data/immunology/`), as TB's gene checklist.
- **Person check of 20 rows of required facts (D16).** Read each row's paraphrase (`data/alevel/spec.tsv`) and its
  facts (`data/alevel/required_facts.tsv`); mark any fact wrong, off the row or missing. About 30 minutes. Chosen to
  span 3.2 and 3.3, the merge route's first output; 3.1 was hand-written and reviewed. 3.2: 3.2.1.1-1 (organelles),
  3.2.1.3-1 (microscopes), 3.2.2-8 (mitotic stages), 3.2.3-2 (fluid mosaic), 3.2.3-6 (transfer rate), 3.2.4-2
  (antigens), 3.2.4-5 (antigen-presenting cells), 3.2.4-9 (antibody structure), 3.2.4-14 (HIV), 3.2.4-15 (AIDS,
  antibiotics). 3.3: 3.3.1-3 (size and metabolic rate), 3.3.2-2 (limiting water loss), 3.3.2-5 (ventilation),
  3.3.2-9 (evidence and law on lung disease), 3.3.3-3 (absorption in the ileum), 3.3.4.1-5 (heart and cardiac cycle),
  3.3.4.1-7 (capillaries, tissue fluid), 3.3.4.2-1 (cohesion-tension), 3.3.4.2-2 (mass flow), 3.3.4.2-4 (ringing and
  tracer evidence). Six of these had a fact dropped or reworded by the checks (Opus reader, copy test).
- **aHUS: two small calls from G3.12h (PR 108).** (1) D5 and HPO's grouping terms: may a quote saying "raised LDH" join
  "abnormal circulating LDH concentration" (raised is HPO's child term), and may "metabolic derangements" join
  "abnormality of metabolism/homeostasis" (Abnormal metabolism is its child)? G3.12h and G3.12k assumed yes; no to
  both means aHUS 17 of 21 (81.0 percent), below the bar.
  (2) DisMech's step 6 "platelet aggregation and microthrombus formation" links to renal and extrarenal thrombosis,
  but papers treat microthrombi as part of the TMA, not its cause (91 papers, no sound quote); G3.12h closed both
  links. Keep them closed, or make step 6 the TMA itself? No share moves either way.

- **A person checks the agents' marks:** 50 marks, about an hour, once per line before a bulk run.
  Dan or a specialist. No person has checked a mark yet.
- **Copied exam text on GitHub:** Dan is emailing GitHub Support (2026-12-12) to purge commits
  4951c06 and e97a9d0 (PR 12 history). Nothing for agents to do; do not rewrite history.
- **`claude` CLI login expired** (optional, not blocking): `claude setup-token` would make unattended runs simpler.
- Pull request 2 (IPF side quest, draft): keep as a record, merge, or close?
- Open decision in `STATUS.md`: base rate per claim (no goal needs it; left open).

## Decided (Dan, 2026-12-13; coordinator's picks accepted, all 17)

Each needs a task to carry it out (D1 to D17 in Ready). The detail of each question is in git history of this
file (commit before this one) and the docs named there.

- D1 G3 genes: a gene joins a disease only through a step it acts on. GWAS association alone is reported beside
  the share, not in it (the association is the checklist's own evidence).
- D2 G1 heading rows: no "topic" recipe (G1.12j/k stop after G1.12l). Headings go by required facts (D16).
- D3 (carried out, PR 102) G3 small diseases: swap the 8 that cannot reach the bar (cholera, HIV, influenza, measles, poliomyelitis,
  atherosclerosis, pulmonary emphysema, pulmonary fibrosis) for small diseases with all four checklists imported.
- D4 (carried out, PR 102) Parkinson's symptoms: drop checklist terms annotated only to atypical monogenic syndromes (124 to 58 terms).
  Those syndromes may become small diseases of their own.
- D5 No is_a inheritance of a symptom link, either direction (parent link for a narrow sign, or a quote naming the
  parent for a narrow term). The quote must name the symptom itself. Inherited joins reported beside the share.
- D6 (carried out, PR 102) Checklist rows from other diseases: same rule as D4 everywhere (symptoms annotated only to a subtype that is its
  own syndrome are dropped), and drugs whose only source is a DailyMed label are dropped. In `build_disease_data.py`.
- D7 TRAF3 haploinsufficiency: override IUIS's OMIM 614849 with 621096, in a cited hand-correction file.
- D8 Cells share: mouse papers count (CL types are species-neutral); print the no-mouse number beside.
- D9 No stand-in definition papers from a parent or child cell; checked quotes first (G2.16f).
- D10 Functions inherited down is_a: not in the cells headline; reported beside.
- D11 Protein form in the core: yes (UniProt accession, optional residue range, PSI-MOD modified residues; one
  canonical curie; no new relation, claim or rule). `docs/g2-reactome-probe.md`, "Core changes". Carried out: PR 104.
- D12 (carried out, PR 102) Gene checklists: Open Targets genetic association at 0.7 or more for all 10 large diseases;
  Mendelian genes kept as a marked subset.
- D13 (carried out, PR 102) Drop drugs whose only ChEMBL mechanism is "Diagnostic agent" from every treatments checklist.
- D14 Drugs joined only to a symptom count, reported apart.
- D15 IUIS per-table HPO terms do not count for the inborn-errors symptoms headline.
- D16 Required facts for the 109 heading rows by the merge route (G1.13a, v1 prompts; about $10), plus the person
  check of 20 rows. G1.13b to h go to Ready.
- D17 Textbooks: go ahead with Kimball (CC BY) now; re-base the old OpenStax-derived claims on the 14 November 2023
  CC BY 4.0 copy (`docs/g1-cc-by-textbooks.md`).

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

Each finished task is its own file in `done.d/` (C19), so pull requests stop colliding here. Read the last 7 days with
`uv run scripts/dev/changelog.py --done -d 7`; add yours as `done.d/<today>-<task id>.md` (rule 3).

## Bugs to fix
- **Parkinson's `Chains.lean` does not rebuild from its documented command** (from the PR 184 landing, 2026-12-16).
  Rerunning the documented generator on main gives a different file, so main's copy was kept. Find the command or
  inputs that reproduce it, and document them (or regenerate and check the diff is only order or format).

The evidence de-duplication bug (a paper that both supports and refutes lost its second
item) was fixed 2026-12-09; see `changelog.d/`.
