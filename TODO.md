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
   can take 7 to 21 GB (20.8 GB measured on `Attack2.Neurogenesis`, C8; 6.2 GB since C16), and parallel builds have
   killed agents three times (out of memory), so the script waits for `/tmp/biolean-lake.lock`. It
   also links main's `.lake/packages` into a new worktree and turns on Lake's shared artifact cache,
   so a new worktree compiles only the modules its change touches (and what imports them); modules
   any checkout has built are hard-linked in. A change to a core file is still slow: editing
   `Evidence.lean` took 9 min 37 s to rebuild (C11b), so prove such changes once. For the program 11 and 11b
   studies, run `scripts/dev/lake.sh attack2` (not `build Attack2`) when you touch them, `Proto.AttackRules`, or
   what they import: it builds their imports, then each Attack2 module in its own lake call, because Lake runs
   independent modules side by side and Neurogenesis (19 GB) beside two others nearly filled memory (01b-E17, C15).
7. Findings go in `CHANGELOG.md`; direction in `ROADMAP.md`; code debt in `QUALITY.md`.

## Goals (Dan, 2026-12-11)

Each goal needs a measure that a script can compute. The measures below are proposed in
`docs/plan-2026-12-goals.md` section 2 (task S1); Dan confirms them under "Blocked on Dan".
`scripts/coverage/g1.py` and `g3.py` print G1 and G3; C5 joins them into one report.

| id | goal | measure | now |
|---|---|---|---|
| G1 | Formalise 90 percent of A-level biology in Lean | share of AQA 7402 knowledge rows (`data/alevel/spec.tsv`) whose claims all compile and, read back in English, say the whole row. OCR A and 200 mark-scheme points are checks we do not tune to | 97.7 percent: 294 of 301 AQA knowledge rows said whole by their compiled claims read back in English; 5 in part, 1 not at all, 1 with no claim (`scripts/coverage/g1.py`, Haiku judge, each row the vote of 3 draws since G1.12f; the 18 rows whose draws split on whole take one Opus draw since G1.12h, `docs/g1-judge.md`). Every heading row is pinned since G1.13f, h (121 rows, 780 facts); the claims state 764 of them. 4,929 claims on 2,844 terms, 2,145 local, no claim has evidence yet (2 equations since G1.9i, PR 266: 3.5.3-5 and 3.5.3-7 whole on 3 of 3 draws, G1 unchanged). Of the 7 rows not whole: 3.2.1.1-1 (hedged claims for Haiku, G1.13v; Opus whole), 3.1.5.1-6 and 3.1.4.2-6 (history of ideas, G1.9l), 3.3.1-1 (quotient, G1.9i-a), 3.3.2-9 and -10 (method, G1.13l) and 3.8.2.3-1 ("in some cases" against "often", G1.13q-a); Opus calls 3.8.2.3-1 whole. 98.0 percent before G1.13v (PR 206), which re-grounded 3 retired terms and judged 3 rows again; 96.7 percent before G1.13t, u (PR 200), which stated the facts the closure rebuild lost; 98.0 percent before G1.13s; 97.7 percent before G1.13p; 97.0 percent before G1.13n, o; 95.7 percent before G1.4c (PR 133); 86.0 percent before G1.13f, h; 76.1 before G1.13k; 64.8 before G1.13j; 67.1 before G1.13d, e, g and 69.8 before G1.13b, c. Before G1.4: 0.3 percent |
| G2 | Capture 90 percent of human immunology, with evidence, in a formal model | the lowest of five shares, each stated in Lean with a paper: immune cells (CL, 576), processes (GO, 662), genes (GO annotation, 1,364), reactions (Reactome, 1,917), inborn errors (IUIS, 559); lists in `data/immunology/` | 45.8 percent, set by cells since G2.19a, b (PR 183; 45.3 before G2.16f round 2, PR 264; 44.6 before G2.18c lymphocyte and G2.18b round 3, PR 201; 44.4 before G2.18d batch 3 reviews, PR 196; 43.8 before G2.18b reviews round, PR 194; 42.7 before G2.18d batch 2 reviews and batch 3, PR 190; 42.2 before G2.18c phrase search, PR 189; 40.1 before G2.18d reviews round and batch 2, PR 187; 39.0 before G2.19a, b, set by processes since G2.18b batch 2, PR 180): cells 264 of 576 (45.8; 210 without mouse evidence, 209 before G2.19f batch 1, PR 231; 261 before G2.16f round 2, PR 264; 257 before G2.18c lymphocyte and G2.18b round 3, PR 201; 256 before G2.18d batch 3 reviews, PR 196; 252 before G2.18b reviews round, PR 194; unchanged by G2.18c marker round 2, PR 193; 246 before G2.18d batch 2 reviews and batch 3, PR 190; 243 before G2.18c phrase search, PR 189; 231 before G2.18d reviews round and batch 2, PR 187; 217 before G2.18b batch 2; 207 before G2.18d batch 1, PR 179; 191 before G2.18b batch 1, PR 175; unchanged by G2.18c reviews, PR 174; 189 before G2.18a, PR 169; 188 before G2.17e batch 7, PR 165; 185 before G2.17e batch 6, PR 160; 183 before G2.16f; 175 before G2.17e batch 5, PR 150; 162 before G2.17e batch 4, PR 144; 148 before PR 134; 131 before PR 123; 116 before PR 120), processes 336 of 662 (50.8; 314 before G2.19f batch 1, PR 231; 313 before G2.18d batch 3, PR 190; 311 before G2.18d's cell functions, PR 187; 290 after G2.19a, which counts the cells, Reactome and GO-CAM libraries' statements; 258 before, human experimental GO lines only), genes 1,364 of 1,364 (by construction), reactions 1,894 of 1,917 (98.8; 1,779 in full since G2.8h, PR 234, 246 of them through a class; 1,677 after G2.8b; 1,573 after G2.8c, 1,399 after G2.8f, 505 before), inborn errors 476 of 559 (85.2; 466 before G2.9h batch 1, PR 271). PRs 29 to 35, 39, 43, 48, 49, 51, 52, 54, 55, 57, 66, 71, 72, 78, 83, 84, 86, 95, 97, 105, 120, 123, 134, 144, 150, 157, 160, 165, 169, 174, 175, 179, 180, 183, 187, 189, 190, 193, 194, 196, 201, 264 and 271 |
| G3 | Model 10 diseases on the scale of Parkinson's to 90 percent coverage, and 100 smaller diseases | per disease, the lowest share of four outside checklists (symptoms, genes, treatments, steps) joined to the model by links with 2 sound quotes each (1 for small diseases); G3 counts diseases at 90 or more | 0 of 10 large, 2 of 100 small (atypical HUS, G3.12k; sickle cell, G3.12n). Checklists follow Dan's D3, D4, D6, D12 and D13 rules since PR 102. Parkinson's lowest share 56.9 percent, now symptoms 33 of 58 (56.9; G3.13i added spastic/hyperactive bladder, postural tremor and neuronal loss in the CNS; 30 after G3.13g, which added dystonia, monotonic speech and visual hallucination; 27 after G3.16d, which added hallucinations and dysphagia; 25 after G3.13f, 21 after G3.13e, PR 141; 124 before D4), steps 35 of 38 (92.1; G3.16d reread the 15 zero-paper links, all 15 reached the bar; 21 after G3.13e, 20 after G3.16e, PR 137; 13 before), treatments 18 of 27 (66.7), genes 27 of 39 (69.2; G3.17t joined VPS13C at 3 papers, GAK still short; 26 after G3.17s, which joined LRRK2, FBXO7, MAPT and 5 hand-placed genes and finds a ceiling near 28 of 39 under D12; 18 after G3.17q, GPNMB contested; 16 after G3.17p, 14 after G3.17f, 11 before; Open Targets at 0.7, D12). Rheumatoid arthritis (second model, DisMech skeleton): lowest 56.9 percent (genes, since G3.10i raised symptoms above them; 52.8 before, symptoms); symptoms 21 of 36 (58.3; G3.10i joined subcutaneous nodules and raised ESR, PR 197; 19 after G3.10h joined joint swelling and limited mobility, PR 188; 17 after G3.10e joined 4 Felty infections by symptom-to-symptom links off the low neutrophil count, PR 185; 13 before, G3.8r); genes 41 of 72 (56.9; G3.8s hand-placed the 10 moderate/one-lab genes and 5 joined: TAGAP, UBASH3A, PLCL2, TNFSF15, LBH, Opus recheck; 36 before, G3.8r, which hand-placed 9 genes on steps 1, 8, 9 and joined IL23R and PADI2; 25 before, G3.8f, PR 112; realised ceiling about 41 of 72 under D12), treatments 26 of 33 (78.8; D6 took 22 DailyMed-only drugs off), steps 13 of 16 (81.2). Small: 21 have checklists, all 21 complete since D3 swapped 8; 15 have a model (2 at 0: phenylketonuria and cerebrotendinous xanthomatosis since G3.12u, search in G3.12w; three links files carry D5 symptom meanings). Cystic fibrosis lowest 38.1 percent, set by symptoms (8 of 21; G3.15ad-b, PR 261, joins bronchiectasis, exocrine pancreatic insufficiency and malabsorption as skeleton steps reached by sound links; 23.8 percent, 5 of 21, before; G3.19-a), since G3.12r-a joined CFTR (1 of 1) and 10 of 11 treatments (PR 223; azithromycin only refuted); steps 15 of 29 (G3.19-a). Malaria lowest 13.3 percent, set by symptoms since G3.12r-a (0 before: ABO and the treatments unjoined); genes 1 of 1 (ABO on step 8, G3.12r-a, PR 225), treatments 13 of 18 (72.2; hydroxychloroquine, quinine, proguanil, pyrimethamine, artemotil not reached, search misses), symptoms 2 of 15 (anaemia, fever; G3.15ad-a searched thrombocytopenia, headache and myalgia off the paroxysm step, PR 260, no sound quote), steps 2 of 14 (G3.19-a). Cholera has a skeleton but D3 swapped it off the small list (an infection: no Mendelian gene, no Open Targets record), so it is not registered. Friedreich ataxia lowest 8.8 percent (symptoms 5 of 57, G3.15x maps peripheral neuropathy to the quote's sensory neuropathy, PR 215; 4 after G3.15o; 3 before; 0 before G3.15e, PR 143); gene 1 of 1, treatment 1 of 1 (G3.15e), steps 6 of 9 (G3.15o; 5 before, G3.15b, PR 122). Adrenoleukodystrophy lowest 5.4 percent (symptoms 5 of 92, G3.15ad joined atypical behavior and peripheral neuropathy by hand placements, PR 255; 3 after G3.15x, PR 215: the spastic paraplegia chain counts for progressive spastic paraparesis, its quote's word, not for spastic paraplegia; 2 before; 0 before G3.15e, PR 143); gene 1 of 1, treatment 1 of 1 (G3.15e), steps 9 of 10 (G3.15ad: the four cerebral steps now reach a symptom; 5 after G3.15x; 3 before, G3.15b, PR 132). Gaucher disease lowest 8.2 percent (symptoms 12 of 147, G3.15ad joins ichthyosis by a hand placement, PR 255; 11 after G3.15x adds spasticity, PR 215; 10 after G3.15o; 7 before; 0 before G3.15f, PR 146); gene 1 of 1, treatments 4 of 5 (G3.15g; 2 before, G3.15f; taliglucerase alfa unjoined, G3.15l), steps 16 of 21 (G3.15o; 13 before, G3.15b, PR 139). Fabry disease lowest 29.9 percent (symptoms 20 of 67, G3.15ad-a-fabry, PR 261, joins reduced alpha-galactosidase A activity as step 1 reached by GLA; 19 after G3.15q; 17 after G3.15o, 16 after G3.15c, 12 before; 0 before G3.15h); gene 1 of 1, treatments 4 of 4 (G3.15h), steps 15 of 18 (G3.15o chaining fix; 14 before, G3.15b, PR 151). Alpha-mannosidosis lowest 19.6 percent (symptoms 18 of 92, G3.15p; 16 before; 0 before G3.15i); gene 1 of 1, treatment 1 of 1 (G3.15i), steps 5 of 5 (G3.15b, PR 152). Achondroplasia lowest 30.2 percent (symptoms 19 of 63, G3.15x adds disproportionate short stature, PR 215; 18 after G3.15n; 14 after G3.15m, 8 before, 0 before G3.15b, PR 155); gene 1 of 1, treatment 1 of 1, steps 10 of 11 (G3.15x; 9 after G3.15m; 5 before; step 11 has no DisMech link, so 10 is the ceiling). Cystinosis lowest 32.6 percent, set by symptoms since G3.15z (0 before: CTNS and cysteamine unjoined); gene 1 of 1, treatment 1 of 1 (G3.15z, PubMed fallback); symptoms 30 of 92 (32.6; G3.15ad-a adds raised circulating alkaline phosphatase off the rickets step, PR 260; 29 before, 31.5, G3.15x adds diabetes mellitus, PR 215; 28 before, 30.4; 23 if hedged quotes never count; ceiling 44 in the model), steps 0 to 7 of 7 (G3.15b, PR 204; the storage-to-tubule step link is contested, 1 paper each way, PMID 41876818 against). Rett syndrome lowest 21.7 percent, set by symptoms (17.4 before G3.15ac; set by symptoms since G3.15aa, PR 222; 0 before: MECP2 and trofinetide unjoined); gene 1 of 1 (MECP2 by hand on step 2), treatment 1 of 1 (trofinetide, one review citing the sponsor, weak); symptoms 10 of 46 (21.7; G3.15ac joined autistic behaviour by PubMed hand seeds and undid absent speech's turn-down; 8 after G3.15b, PR 219; 13 in the model), steps 9 of 10 (reduced neuronal soma size: its incoming link is sound since G3.15ac, but its one symptom, secondary microcephaly, has no sound quote). Atypical HUS lowest 90.5 percent, counts (symptoms 19 of 21 after a D5 audit took 2 off and 4 joined, G3.12k; 17 before); genes 7 of 7, treatment 1 of 1, steps 8 of 8. Sickle cell lowest 96.4 percent, counts (symptoms 27 of 28, G3.12n joined chest pain, abdominal pain and target cells; 26 of 28, still counting, if target cells' one mouse-paper quote is turned down; iron deficiency anaemia unjoined, likely false for sickle cell; 24 before, G3.12m, PR 195; 11 before that, 10 before PR 130); genes 1 of 1, treatments 7 of 7 (G3.12h; 39.3 percent lowest before G3.12m, 0 before G3.12h), steps 7 of 7. Hemophilia A lowest 8.3 percent since G3.12h (0 before; genes 0 to 1 of 1, treatments 0 to 17 of 19, joined by G3.12h; octocog alfa and eptacog beta unjoined, G3.12h-b); symptoms 2 of 24, steps 3 of 6; lowest now set by symptoms (G3.12i tightened the 12 clot -> bleed meanings and searched clot-level: no sound quote for congenital HA on any clot -> bleed link or the tenase link; the better-shape question is Blocked on Dan). Type 2 diabetes (third large model, DisMech skeleton): lowest 7.0 percent (genes 17 of 243, G3.17n-b joined HNF1B by hand seeds as a contested link, 2 for / 2 against: 15142986 beta-cell knockout + 42934248 review for, 33527355 + 16837621 against; 16 after G3.17n SLC2A2 and GLP1R, PR 236; HNF1B was one paper short before, G3.17n-a; 14 after G3.17a; 1 before); symptoms 2 of 3 (66.7), treatments 22 of 41 (53.7), steps 8 of 13 (61.5) after G3.8i (PR 111). Asthma (fourth large model, DisMech skeleton): lowest 0 percent (symptoms 0 of 8, steps 0 of 10; 7 of 11 step links at the bar, no symptom link, G3.8n); treatments 17 of 35 (48.6), genes 10 of 124 (8.1) after G3.8c (PR 121). Coronary artery disease (registered since G3.21) lowest 2.6 percent, set by genes since G3.21a (PR 249) lifted the 0 floor: the 8 DisMech links signed and searched, the chain plaque rupture and thrombosis -> myocardial infarction joins 1 symptom and 1 step, and rivaroxaban joins on the thrombosis step (bempedoic acid turned down, circulating LDL-C only not wall retention, G3.21a-i); symptoms 1 of 13 (7.7), steps 1 of 7 (14.3), treatments 1 of 2 (50), genes 4 of 154 (2.6; SH2B3, LPL, CDH13, FTO, G3.17b/b-a, PR 224/244). Colorectal cancer (registered since G3.21) lowest 12.7 percent, set by genes (7 of 55) since G3.21a-l lifted symptoms above them: symptoms 8 of 54 (14.8; G3.21a-l added nausea and vomiting off the intestinal obstruction node and ascites off a new peritoneal metastasis intermediate off the EMT step, 5/5 sound papers; anorexia modelled off obstruction but 0 sound, presenting-symptom lists; 6 before, 11.1, set by symptoms, G3.21a-j re-anchored abdominal pain off the bowel obstruction the tumour causes and fatigue off the carcinoma's anaemia, and joined constipation off the obstruction, 2/3/3 sound papers each; 3 before, 5.6, G3.21a-h joined lymphadenopathy off the EMT step, 4 papers, and weight loss off step 1, 3 papers, on the Europe PMC rerun; 1.9 before, hematochezia only, G3.21a-e), steps 5 of 13 (38.5; the signed APC->WNT/RAS->EMT chain lights steps #2, #4, #6 now lymphadenopathy hangs off EMT; #1, #3 before via hematochezia; 2 before, G3.21a-e), treatments 6 of 16 (37.5; G3.21a-f joined bevacizumab, cetuximab, encorafenib and regorafenib on the Europe PMC rerun, all one-sound on PubMed; 2 of 16 before, aflibercept and fruquintinib, G3.21a, PR 239), genes 7 of 55 (12.7; G3.21a-f re-rendered JoinStatements.lean and corrected a stale artifact that had dropped AXIN2, BRCA1 and FGFR2 since PR 239's marks edit, so AXIN2 counts; 5 of 55 read before, G3.17e, PR 229; gene full-text rerun still open, G3.17e-a). The step rerun (G3.21a-f) deepened the chain (APC->WNT/RAS 7 papers, WNT/RAS->EMT 6, GUCY2C->adenoma 3) and confirmed the PDLIM4->PI3K/Akt branch has 0 sound quotes, but lit no new step. A disease-level "presents with" rule, which would let CRC's straight presenting-symptom lists count, is a pending Dan decision (Blocked on Dan, hemophilia item). Alzheimer's (registered since G3.21) lowest 13.7 percent, set by genes (7 of 51); symptoms 12 of 43 (27.9 percent) since G3.21a-d-g joined dementia, confusion and generalized-onset seizure from Europe PMC sentence-search seeds (PR 269); 9 of 43 (20.9) and steps 18 of 31 since G3.21a-d-e joined apraxia and sleep-wake cycle disturbance and lit cortical neuron loss (PR 262); 7 of 43 and steps 17 of 31 after G3.21a-d-d joined gait disturbance off vascular dysfunction and white matter degeneration (PR 256; the 8 other motor signs found no quote); 6 of 43 and steps 16 of 31 after G3.21a-d-c joined apathy (PR 250); 11.6 percent before, set by symptoms (5 of 43) since G3.21a-d placed and searched 15 of the 37 unmodelled symptoms (4 join: cerebral amyloid angiopathy, cognitive impairment, beta-amyloid deposits, senile plaques; PR 246, PubMed floor, Europe PMC down; the Europe PMC rerun, G3.21a-d-b, PR 251, deepened these links and joined no new symptom); treatments 7 of 7 (G3.21a-b, PR 241; 3 anti-amyloid antibodies on step 1, 3 cholinesterase inhibitors on step 16, memantine on step 3): symptoms 5 of 43 (memory loss G3.21a, PR 240; +4 G3.21a-d; 2.3 percent before, 1 of 43), steps 15 of 31 (48.4; G3.21a-c, PR 242, chains runs whose every link is at the bar; 1 before, G3.21a), genes 7 of 51 (13.7; g3.py's current count, not the 10 of 51 of G3.17d/PR 228; the 2-paper bar after G3.22 paper_versions) |

## In progress

- G2.9h-b symptoms from case reports, the remaining genes (Opus, coordinator 2026-12-18 00:3x UTC)

## Ready

- **C19 Split CHANGELOG into per-date files so concurrent PRs stop colliding** (code, small; Dan decided 2026-12-18). Every goal PR edits the single `CHANGELOG.md` and the `TODO.md` done-log, so they merge one at a time with hand rebases (this cost most of the 2026-12-17/18 runs). Move CHANGELOG to `changelog/YYYY-MM-DD.md` fragments (one file per date; an index or a build step can concatenate for reading). Consider the same for the TODO.md done-log (append-only per-PR lines are the conflict source). **Next step:** design the layout, update the "Rules for agents" changelog instruction, migrate existing CHANGELOG.md, prove nothing that reads it breaks (grep for CHANGELOG refs), PR.
- **C16-b Split `A_kinds` and `B_leave_one_out` below one kernel check per conjunct** (code, small; from C16-a, PR
  274). `Attack.Neurogenesis` now peaks 6.6 GiB on `A_kinds` (6.5 alone) and `B_leave_one_out` (6.2): each conjunct
  is a `List.filter` over 33 papers or 20 attacks, which `decide_each` cannot split, so one conjunct is still one
  kernel check. A `decide_each` step that turns `l.filter p = r` into one check per entry would cut it further.
  The other Attack and Attack2 modules were not measured (`Attack2.Amyloid` ran at 6.5 GB on 2026-12-17).
  **Next step:** measure each theorem alone with the C16-a script (CHANGELOG C16-a), then split the filters.

- **G3.15ad-c Phenylketonuria: a mapping row for hyperphenylalaninemia** (tiny; from G3.15ad-b, PR 261). The checklist
  symptom HP:0004923 is the DisMech step "Hyperphenylalaninemia" by name; add the row to a new
  `data/diseases/mappings/phenylketonuria.tsv` when its links get statements (none yet), so `step_symptom_reached` joins it.
- **G3.15ad-d Should a chain ending at a step-symptom count for the steps share?** (decide, tiny; from G3.15ad-b). PR 261
  keeps such a step a step: branches that end there do not light the steps on them. Today no chain ends at one of the 4
  (CF's 3 sit mid-chain; Fabry's is step 1), so it moves nothing now.
- **G3.21a-d-f Alzheimer's: dysarthria one paper short, the extrapyramidal and pyramidal signs at 0** (small; from
  G3.21a-d-d, PR 256). White matter (corticobulbar) degeneration -> dysarthria has 1 paper (42471326) after 24 read.
  Tangles -> parkinsonism, extrapyramidal function, dystonia, hypertonia, and plaques/white matter -> spastic
  tetraparesis, lower limb hyperreflexia, long-tract sign, and cortical neuron loss -> dysphagia proposed 0 quotes from
  12 to 18 papers each. Route if worth it: `HAND_SEEDS` of clinicopathological papers (nigral tangles and
  extrapyramidal signs; PSEN1 cotton-wool plaques, though those say spastic paraparesis, which D5 does not count for
  tetraparesis). Optic ataxia and impairment of activities of daily living are still unplaced.
- **G3.21a-d-g Alzheimer's: language impairment and confusion still one paper short; four more short links** (tiny;
  from G3.21a-d-e, PR 262). Tangles -> language impairment has 1 paper (43079857) after 5 hand seeds (Mesulam 2008
  and 2014, tau PET in PPA): the papers say tangles are "more intense in the language-dominant hemisphere" or track
  language scores, never that they cause it. Tangles -> confusion (30605407): title search finds only delirium
  papers. Still 1 paper short since G3.21a-d-b: synaptic dysfunction -> dementia, interneuron dysfunction ->
  generalized-onset seizure, autophagy-lysosomal dysfunction -> senile plaques (1 each way), brain N-glycan
  hyperglycosylation -> cognitive impairment (would cover step 29). Route: more `HAND_SEEDS`; full-text sentence
  search (Europe PMC down on 2026-12-17) would find causal sentences faster than title search.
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
- **G3.21a-n Colorectal: genes set the lowest share (5.5 percent); the gene floor is genuinely low** (small; from
  G3.21a-l, updated G3.17e-a). G3.21a-l lit nausea and vomiting and ascites (symptoms 14.8 percent, 8 of 54). The
  gene full-text rerun (G3.17e-a, PR 272) then dropped genes **7 -> 3 of 55 (12.7 -> 5.5 percent)**, so genes still
  set the lowest share, now lower. The 5 dropped genes could be chased with a wider Opus search (G3.17e-a-next, low
  priority) but full text sharpened the marks against them. The remaining frequent-or-more symptoms still unplaced
  (anorexia among them) mostly state only presenting-symptom lists, which D5 rejects; whether to count those is the
  G3.21a-m "presents with" decision (Blocked on Dan).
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
- **G3.12r-b Cystic fibrosis: azithromycin's step, and three weak passes** (tiny; from PR 223). Azithromycin has only
  a refuting quote on step 8 (Cochrane 37268599, no difference in clearing Pseudomonas); its accepted CF role is
  anti-inflammatory, so weigh moving it to step 10 (neutrophilic airway inflammation) and search again. A person should
  read acetylcysteine's quotes (none from CF; 1 against, from intubated adults, so the link is contested) and
  colistimethate's one quote (colistin with ciprofloxacin, a review). Rerun once Europe PMC is back.
  **Runs now on the G3.24 fallback** (searches on Europe PMC, full text from PMC when Europe PMC's full text times out): `D=data/evidence/cystic_fibrosis/joins; uv run python scripts/evidence/link_evidence.py run --refetch-pubmed --searcher-model opus --checker-model haiku --max-papers 12 --links data/evidence/cystic_fibrosis_join_links.json --out $D --rejected $D/rejected.tsv --ids T-azithromycin,T-acetylcysteine,T-colistimethate`, then the Opus check, review and render steps of its `docs/g3-joins.md` section. No cache records need deleting.
  **Twice stopped (2026-12-17 ~23:00 UTC): a safety classifier cut off the agent's response as it began the G3.24 search. The azithromycin step-8->10 move is easy; the `link_evidence.py run` search step is what trips it. Next time: run the search manually from the shell and feed results to the render steps, or have the agent not narrate drug text.**
- **G3.15ab Two judgement-call symptom terms from the G3.15x scan** (tiny; from PR 215). Alpha-mannosidosis open bite
  (HP:0010807; the malocclusion quote lists "anterior open bite" among findings caused by soft tissue and skeletal
  storage, as Fabry's turned-down cataract quote did) and achondroplasia recurrent otitis media (HP:0000403; the
  quote says "chronic middle ear effusion"). Read each against D5; map only if the quote names the term
  (`docs/g3-joins.md`, "G3.15x: a skeleton symptom whose sound quote names the checklist's term").
- **G3.17e-a-next Colorectal: the 5 genes full text dropped from the bar** (bulk, small; from G3.17e-a, PR 272).
  Full text + the Opus recheck dropped AXIN2, BMP2, ERBB2, PIK3CA and TGFBR2 below the 2-paper bar (each 1 sound
  support or fewer; genes 7 -> 3 of 55). If we want some back, a wider Opus search (as G3.17n-b did for HNF1B, 24
  papers a link) is the lever; expect few to recover, since full text generally sharpened the marks against them.
  Low priority — the floor is genuinely low, not merely unsearched. `docs/g3-joins.md` "G3.17e-a".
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
- **G3.15z-a Cystinosis: one sentence, two verdicts** (decide, tiny; from G3.15z). The 38393360 sentence ("GI sequelae,
  such as vomiting, ... dysphagia ... result from disease processes (e.g., kidney disease, cystine crystal
  accumulation in the GI tract) and side effects of treatments") is already on the vomiting link: Opus turned it down
  there (a list of causes for a list of symptoms) and passed it on dysphagia, and the lead kept the dysphagia pass.
  `link_evidence.py` can reject a quote but not pass one, so it was not added. Pick one verdict for both links: pass
  (needs an accept file beside `rejected.tsv`; vomiting leaves the hedge list) or turn down (add a `rejected.tsv` row;
  dysphagia joins the hedge list, 6 hedge-only joins).
- **G3.15z-b Cystinosis: direct CTNS-deficiency-to-proximal-tubule link** (weighed, not added; from G3.15z). It moves no
  share today: steps are 7 of 7 and the contested storage-to-tubule link counts (as GPNMB and TAGAP). It matters only if
  Dan rules that a contested link does not count; then it would carry all 19 renal chains, since it holds under both
  41596280 (storage) and 41876818 (cystinosin's own role in the tubule cells). Add it with the hedge ruling, not before.
- **G3.15ad Rett syndrome: make the trofinetide join sound** (small; from G3.15aa, PR 222). It rests on one review
  quoting the sponsor ("increased branching of dendrites", 37568516); the lead turned down 39020317 as vague. Read the
  primary preclinical papers (37568516's refs 35 to 38; NNZ-2566 in Mecp2 or Fmr1 mice) as hand seeds, or rerun with
  Europe PMC's most-cited order once it is back. Does not move a share today (symptoms set Rett's lowest).
- **G3.15ae Rett syndrome: the 3 symptoms and 1 step left** (small; from G3.15ac). Bruxism, global developmental
  delay and secondary microcephaly have no sound quote after PubMed abstract hand seeds and 24 more papers each; step 7
  (soma size) waits on microcephaly. Needs full text: rerun once Europe PMC is back (most-cited order). Microcephaly
  wants a sentence that the small soma (or reduced neuropil) causes the small Rett brain (Bauman's neuropathology,
  Armstrong 12112730 lists both without a cause). Weigh with Dan whether global developmental delay fits Rett at all
  (early development near normal). Ceiling 13 of 46 (28.3) in the model.
- **G3.15af Rett syndrome: a person rereads 6 weak joins** (tiny; from G3.15b, G3.15ac). Constipation (opiates'
  enteric excitability, 21181441), gait (a Parkinson's review, 42349894), hedged seizure and sleep quotes, and G3.15ac's
  two: absent speech (24605086, a turn-down undone: one cause for a list of symptoms) and autistic behaviour (toxicant
  mouse and rat models, 34781058 and the hedged 33550075). `docs/g3-joins.md`, "G3.15ac".
- **G3.15y Achondroplasia: the 10 modelled symptoms still short** (small; from G3.15n). Lowest share 28.6 percent
  (symptoms 18 of 63). Parietal bossing, lumbar hyperlordosis, cervical spinal canal stenosis, limited elbow
  extension, thoracic hypoplasia, short middle and proximal phalanges, floppy infant: Opus read 24 papers more on each
  and found no sound quote (`docs/g3-joins.md`, "G3.15n"). Knee and hip hypermobility have no link (no step explains
  joint laxity). **Next step:** decide whether a link may start at a symptom the model holds (foramen magnum stenosis
  to floppy infant: "Possible signs of FMS include severe hypotonia", PMID 39590755), and whether a joint-laxity step
  is worth adding; else place the 35 unlinked symptoms (G3.15p, achondroplasia) and seed them
  (`symptom_seed_papers.py seed achondroplasia`; 24 unlinked symptoms have a cited paper). Step 6 (reduced growth)
  still needs a link to a checklist symptom to join.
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
- **G3.15k Alpha-mannosidosis: the 74 unjoined symptoms** (small; from G3.15i). Gene 1 of 1, treatment 1 of 1 and
  steps 5 of 5 since G3.15i, so symptoms (18 of 92, 19.6 percent, G3.15p) set the lowest share. 38 of the 74 are
  mapped to a skeleton link with no sound quote (hearing loss, cataract, intellectual disability, hepatosplenomegaly,
  coarse facies among them); 14 are on a placed link (G3.15p, `alpha_mannosidosis_symptom_links.json`) read against
  seed papers only; 22 have no link. **Next step:** rerun the 38 mapped symptom links and the 14 placed ones at 48 papers
  with an Opus extractor (Opus recheck of every quote, as PR 152; `--keep-earlier` on the placed ones), then add DisMech-style links for the unlinked ones with a
  grouping step as agent.
  Next step (G3.15t, PR 164): use the seeds; 41 of the 52 linked symptoms now carry 4 to 6 HPO or Orphanet papers
  in their links files (read before the search, no flag). They are disorder-wide reviews read as abstracts, so expect
  few joins; rerun `symptom_seed_papers.py seed alpha_mannosidosis` after any `skeleton_links.py` or
  `symptom_placement.py links` rerun.
- **G3.15j Alpha-mannosidosis: storage to the three grouping steps** (small; from PR 152). Storage to the
  neurological, immune and skeletal groupings has no sound quote (5, 2, 0 quotes), so 20 of 21 chains start at a
  grouping, not at MAN2B1. The seed review's oligomannoside and IL-2 receptor sentence (PMID 18651971) was turned
  down for naming the oligomannosides, not their storage, and for "speculated". **Next step:** decide whether the
  stored oligomannosides name the storage step (widen the meaning), then rerun storage to each grouping at 48 papers.
- **G3.15l Gaucher disease: taliglucerase alfa** (tiny; from G3.15g). The last unjoined Gaucher treatment (4 of 5):
  no sound quote in 22 papers (17 found, 5 seeds) under G3.15g's widened meaning. Its papers name it in production
  (carrot cells), product comparisons with imiglucerase, or clinical outcomes; one lyso-Gb1 fall (38464899) never
  names the marker in the sentence, and the 2009 preclinical paper calls it prGCD. **Next step:** decide whether a
  quote may name the drug by its code (prGCD) when the paper says it is taliglucerase, or seed the phase 3 papers
  with lyso-Gb1 results (`docs/g3-joins.md`, "G3.15g").
- **G3.15p Place and seed-read the missing symptoms of the other 7 small diseases** (bulk; from G3.15c). One disease
  per PR, in this order: Gaucher disease (17 symptoms placed), Friedreich ataxia (14),
  adrenoleukodystrophy (11), achondroplasia (9); then cystinosis (24) and Rett syndrome (9) once their G3.15b search
  has merged (the seeds are the papers that search quoted; without it only HPO's cited papers seed). Steps, all in
  `docs/g3-joins.md`, "G3.15c" (commands at its end, with the slug and module changed):
  (1) `uv run python scripts/diseases/symptom_placement.py links <slug>` (fetches the earlier quoted papers once; Fabry's
  142 took 25 minutes of Europe PMC); (2) read every `meaning` in `data/evidence/<slug>_symptom_links.json` and fix
  any that names one thing twice or reads badly (a rerun keeps edits); (3) `link_evidence.py run ... --max-papers 0
  --pending FILE` and answer the calls with Opus subagents (extraction, batches of 3); (4) skip the Haiku checker's
  verdicts: run `check --checker-model opus` on every quote (rule 5 sample, Fabry: Haiku alone found 1 of the 5 kept
  quotes, so Haiku is not good enough here; it still has to answer its calls so the run finishes); (5) the lead reads
  every Opus-sound quote against D5 and writes `symptoms-rejected.tsv` (a quote naming the parent or a narrower term
  is out; count it "beside the share"); (6) `review`, then `skeleton_chains.py` with both links files, add the note
  to `lean_models.json`, `scripts/dev/lake.sh build BioLean.Lib.Diseases.<Module>.Chains`, `g3.py --disease <slug>`.
  A cheap model (Sonnet) can orchestrate; the reading stays with Opus. Expect 2 to 4 symptoms a disease (Fabry: 4 of
  20 placed, 68 model calls; alpha-mannosidosis: 2 of 16, 26 calls, PR 162; no search).
- **G3.15q-next Fabry disease: the 14 placed symptoms a search did not join** (small; from G3.15q). Lowest share 28.4
  percent (symptoms 19 of 67). The 24-paper search on all 25 short links found no quote at all on 12 links (renal
  tubule, hematuria, subcutaneous nodule, aortic valve, most mitral and septal links, arthralgia, mucosal
  telangiectasiae): papers list these signs without a cause, so more papers will not help. **Next step:** choose
  between (a) leaving them, (b) a step a sentence does name (valve thickening from valvular Gb3 storage, a
  "valvular storage" step, since the aortic and mitral links now start at the myocardium) and a rerun on those links
  only, or (c) the 28 unplaced symptoms (G3.15c, Blocked on Dan: a hand step or the
  root step). Ceiling with every placed symptom joined: 32 of 67 (47.8 percent). `docs/g3-joins.md`, "G3.15q".
- **Parkinson's `Chains.lean` is stale on main** (found in G3.16f, PR 220). Re-rendering from main's own
  inputs adds 8 cortical-atrophy chains the committed file lacks (RIT2/STK39/GPNMB/MAPK/ER-stress/autophagy ->
  cerebral cortical atrophy); a statement/link update landed without re-running `render_step_chains.py`. It still
  compiles (a subset) and does not change g3.py coverage (g3.py recomputes derivations). Next step: re-render and
  commit (data/doc-only). Minor; could go to `QUALITY.md` instead.
- **G3.17i Type 2 diabetes: the 8 genes one paper short** (bulk, small; from G3.17a, PR 125). AKT2, INHBB, IRS1, IRS2,
  KCNJ11, PIM3, PPARG, WIPI1 have 1 paper each at 12 papers (INHBB: 1 for, 1 against since the unswap, PR 130; the against is a null result). Rerun those 8 `G-` ids at `--max-papers 24` (Haiku
  pending route, then Opus recheck of new Haiku-sound rows), as G3.8c did for its short treatments. KCNJ11 and
  PPARG are skeleton genes; KCNJ11 lost its only seed quote to the recheck (no direction stated).
  **Next step:** `link_evidence.py run ... --max-papers 24 --ids G-AKT2,G-INHBB,G-IRS1,G-IRS2,G-KCNJ11,G-PIM3,G-PPARG,G-WIPI1`
  (commands in `docs/g3-joins.md`, "G3.17a").
- **G3.17-gaf Seed GO-placed genes' searches with the GO annotation's own PMIDs** (code, small; coordinator step-out
  2026-12-18). G3.17j, G3.17g, G3.17h and G3.17c each search PubMed for genes that GO already places on a step. The human
  GAF line that placed each gene usually carries a PMID (column 6) that is the experimental paper behind it. Feed those
  PMIDs to `link_evidence.py` as first candidates before the free search; it may remove most of the bulk search.
  **Next step:** for G3.17j's 14 genes, list the GAF PMIDs behind each placing term, run them through the existing
  Haiku route + Opus recheck, report how many genes reach the 2-paper bar from GAF papers alone.
- **G3.17j Type 2 diabetes: the 14 GO-placed genes with no sound quote** (bulk; from G3.17a, PR 125). ACSL1, FBXW7,
  FGFR4, HNF4A, IGF1R, IL12B, LPL, MTNR1B, NKX6-1, PDE3A, PGM1, PNPLA3, PTPN22, WFS1. Several sit on a weak step (LPL,
  PNPLA3, PTPN22, IL12B need adipose inflammation; FBXW7, WIPI1 on mitochondrial dysfunction); HNF4A, MTNR1B, WFS1
  and NKX6-1 are strong biology that 12 papers missed. Try 24 to 48 papers or a second step (HNF4A, NKX6-1, WFS1 on
  beta-cell insulin secretion, step 5) before dropping. The gene ceiling is 36 of 243 (14.8 percent) by curated GO.
- **G3.17o Coronary artery disease: read the 17 genes the other routes newly place** (tiny; from G3.17k). 14 come
  only through Reactome's top-level "Extracellular matrix organization" and "Hemostasis" (CTRB1, ATP1B1, PDE5A, ...);
  ANGPTL4 by IEA GO only; FBN2 and HTRA1 also by lower Reactome pathways. Expect few to be real. Keep the ones a paper could support, as hand links beside G3.17b's 36. Do not build a
  Reactome gene route: across 9 large diseases it adds 27 genes of 784 (`docs/g3-joins.md`, "G3.17k").
- **G3.17c Asthma: the 2 curated GO-placed genes not yet linked** (tiny; from G3.17, PR 114). G3.8c (PR 121) already
  linked 29 of the 31; left: TNFRSF11A (ready, but GO puts it on step 5 by bone resorption: check the fit) and RUNX1
  (needs a sign: bare "regulation of connective tissue replacement"). `uv run python scripts/diseases/gene_steps.py links asthma --dry-run`, add the decision and step rows it asks for
  (`data/diseases/joins/gene_link_decisions.tsv`, `gene_link_steps.tsv`), read every `basis`, then run it without
  `--dry-run` (`docs/g3-joins.md`, "G3.17l").
- **G3.17t-next GAK: decide step 28 or drop** (decision, tiny; from G3.17t). VPS13C joined (G3.17t, PR 184: genes 27
  of 39). GAK stays short after 45 papers: no quote says changing GAK itself changes the synaptic vesicle cycle; its
  knockout papers show general clathrin-mediated-endocytosis loss (and lethality), and the synapse-specific defect is
  auxilin's (DNAJC6, 20160091). Decide: accept a GAK-knockout → clathrin-uncoating quote as the vesicle-cycle
  mechanism (a decision row widening the meaning), or drop GAK (`other`). Either way the gene ceiling is ~28 of 39, so
  this does not change the lowest share (symptoms). See Blocked on Dan ("G3.17u").
- **G3.17u Parkinson's: 11 checklist genes with no Parkinson's mechanism** (decision, from G3.17s). HIP1R and BST1
  (dropped, G3.17f, q); PACRG, DDOST and SLC2A13 (next to PRKN, PINK1 and LRRK2 at their loci); FLG and HRNR (skin);
  TMEM163 (zinc export); SIPA1L2, IGSF9B and ENSG00000288636 (no known function). Searching them is unlikely to
  pay: genes stop near 28 of 39 (71.8 percent), so Parkinson's cannot reach 90 percent on genes under D12. See
  Blocked on Dan.
- **G3.17g Multiple sclerosis: search the 9 curated GO-placed genes** (bulk, small; from G3.17, PR 114). 9 of 15
  checklist genes reach a step by curated GO (4 with experimental PMID seeds, 2 of 10 specific-GO steps reached).
  `uv run python scripts/diseases/gene_steps.py links multiple_sclerosis --dry-run`, add the decision and step rows it asks for
  (`data/diseases/joins/gene_link_decisions.tsv`, `gene_link_steps.tsv`), read every `basis`, then run it without
  `--dry-run` (`docs/g3-joins.md`, "G3.17l").
- **G3.17h Type 1 diabetes: search the 5 curated GO-placed genes** (bulk, tiny; from G3.17, PR 114). 5 of 31 checklist
  genes reach a step by curated GO (4 with experimental PMID seeds, 3 of 5 specific-GO steps reached). `uv run python scripts/diseases/gene_steps.py links type_1_diabetes --dry-run`, add the decision and step rows it asks for
  (`data/diseases/joins/gene_link_decisions.tsv`, `gene_link_steps.tsv`), read every `basis`, then run it without
  `--dry-run` (`docs/g3-joins.md`, "G3.17l").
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
- **G1.9j 3.4's claims use the rank "species" as a taxon** (code, tiny; from G1.9f). TAXRANK:0000006 is the rank; claims
  3.4.5-1 to -4 ("a species is a taxon", "a species is inside a genus", "Homo sapiens is a species") read it as a class
  of organisms. Switch them to `BLN:species` (G1.9f) or state "has rank"; rerun selector and judges on 3.4.5.
- **G1.9l History of ideas has no read-back** (deep, tiny; from G1.4b). 3.1.4.2-6 (ideas about enzymes revised: lock
  and key to induced fit) is the last plain row of 3.1 with no claim, and 3.1.5.1-6 (DNA once doubted) needs the same:
  since G1.4c its F4 ("many scientists once thought DNA too simple") is its only missing fact for Haiku (Opus also wants F3's
  "either could have been the genetic material").
  The `Rivalry` layer holds this but is not a claim; weigh a read-back for a superseded hypothesis beside C12.
- **G1.9i-a Products and quotients in `Formula`** (deep, small; from G1.9i, PR 266). 3.3.1-1 is the last row that
  needs arithmetic: F1 (ratio = surface area / volume) and F3 (a cube of side L: 6L squared over L cubed, so 6 / L).
  **Next step:** add `.mul`, `.div` and a number (`.num : ℚ`) to `Formula` in `BioLean/Claim.lean` (not to `Claim`:
  no library rebuild of the study files' case lists), extend `Formula.toString`, `Formula.terms` (a divisor enters
  by `-`; a product keeps its factors' signs only for positive quantities, so say so or leave products out of
  `terms`), `render_formula` in `scripts/coverage/readback.py` ("divided by", "times") and `Tests/Equation.lean`;
  then write F1 and F3 as claims and rerun the selector and judges on 3.3.1-1 (`docs/g1-judge.md`, "G1.9i", has the
  route). Would also state cardiac output = stroke volume x heart rate and the like if a row asks.
- **G1.9i-b An equation derives its signed effects** (code, small; from G1.9i). `Claim.equationEffects` reads the
  effects out (`+GPP`, `-R` on NPP) but is no `Derivation` rule, so the library still states them by hand
  (`aqa-3.5.3-5.d` to `.g`, `aqa-3.5.3-7.b` to `.g`). **Next step:** add a rule `equationEffect` to
  `BioLean/Derivation.lean` (from `equation q f` and a term `(s, x)` of `f.terms`, with each quantity entering once,
  conclude `effect x s (.phenotype q)`; opinion carried unchanged), prove the 5 sign claims of 3.5.3 from the 2
  equations in `Tests/Equation.lean`, and add its name to the `ruleName` lists the build then flags. A core file:
  build once, and run `scripts/dev/lake.sh attack2` after.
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
- **G2.9h-b Case-report symptoms for the other 29 inborn errors with a step but no disease** (bulk; from G2.9h,
  PR 271). Same route as batch 1: add rows to `data/immunology/iei_case_picks.tsv` (the term and the case-report PMIDs,
  found in Europe PMC by title search; `TITLE:GENE AND TITLE:(deficiency OR patients)` works), then
  `symptom_papers.py links`, `link_evidence.py run --ids <new ids>` (Haiku), `sound`, `check --checker-model opus`,
  `pin`, `import_iei.py`. The `claude` CLI works here, so no pending files. Rows: ALPI, ATG4A, CRACR2A, DBF4, ERN1,
  FAAP24, GINS4, GTF3A, IKBKE, IL12RB2, IRAK1, ITPKB, LY96, MAPK8, NFAT5, NOS2, POLE2, POU2AF1, RHOG, RIPK3, SEMA3E,
  SRP19, SRPRA, TIRAP, TLR4, TNFSF13, TNFSF9, TRIM22 (28; none has a UniProt disease note that fits). TRAF3 waits on
  Dan's OMIM decision (Blocked on Dan). Up to 28 rows gain.
- **G2.9h-c OAS1, OAS2 and RNASEL deficiency: no HPO term for MIS-C** (small; from G2.9h). The shared case report
  (PMID 36538032) gives MIS-C, and both checkers turned down "systemic autoinflammation" (HP:0033428) as a stand-in.
  Look for a term the paper's patient tables state (fever, myocarditis, a raised cytokine or CRP: check which count as
  immune), or ask HPO for a MIS-C term. Up to 3 rows gain.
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
- **G2.17k Thymic medullary macrophage and immature NK T cell, reviews round** (small; from G2.17h). Their candidate
  functions (`cell_function_candidates.tsv`) found no confirmed quote: medullary macrophage none at all (papers say
  "thymic macrophages" or "cortical macrophages"), immature NK T cell one, failed because "this secretion was by
  immature NKT cells" (PMID 22941735) does not itself name IL-4. Rerun their 2 statements with `query_filter`
  PUB_TYPE:review and `--max-papers 48`, as G2.16d did. Up to 2 cells.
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
  - **G2.19f batch 2** (next): 20 more of the 96 processes left whose GO logical definition names a G2 cell, the
    capable_of readings first (occurs in, causal agent, movement of): T cell tolerance induction, T-helper 17 cell
    chemotaxis, plasmacytoid dendritic cell chemotaxis, mast cell migration, macrophage migration, eosinophil
    migration, T cell extravasation, helper T cell extravasation, serotonin secretion by basophil, basophil mediated
    immunity, B cell antigen processing following pinocytosis, myeloid leukocyte migration, microglial cell
    migration, T cell antigen processing and presentation, neutrophil mediated cytotoxicity, establishment of
    lymphocyte polarity. Row shape: the `# G2.19f batch 1` block of `cell_function_candidates.tsv`; the scan (go-plus
    logical definitions with a CL filler on the G2 list, less the processes `import_go.py` counts) is in PR 231's
    description. Leave out differentiation and lineage commitment (the cell is
    the product) and proliferation, homeostasis, activation, anergy (the cell is the input: participates_in, which
    the candidates file cannot state yet). T-helper 2 cell chemotaxis and T-helper 17 cell extravasation have mouse
    quotes only (count under G2.19c if Dan says yes).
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
    D9). Code gap: D9 missed type II NK T cell's CD161, because its parent's marker is PR "KLRB1-like protein", whose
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
  - **Not worth doing:** more search on group A's 66 pinned cells (G2.17e batch 8+: both rounds spent, expected 5 of
    100); group G's 81 name-only cells (expected 5 for 6 hours); Cell Taxonomy as a marker import (4 of 24 sampled
    cells had the marker in the cited abstract; licence is academic use only; a fifth of it is CellMarker's rows).
- **G2.17e The other 92 CL-marker cells with no function in their definition (batch 8+)** (bulk; from G2.17e batch 7).
  **G2.18 (2026-12-14): stop here; the G2.18 tasks above pay more.**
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
  29. One paper short: LRRK2, FBXO7, VPS13C, MAPT, ropinirole, biperiden. No sound quote: istradefylline,
  trihexyphenidyl, benztropine. Not searched: atropine, ethopropazine, methixene, orphenadrine, procyclidine.
  Next step: add the 5 unsearched drugs to `data/evidence/parkinsons_join_links.json` (resting tremor, as
  trihexyphenidyl), rerun with `--max-papers 48` for the 9 short links (cached papers cost nothing), at most 5
  searches side by side (Europe PMC answered 503 at 14). Commands: `docs/g3-joins.md`, "How to rerun", plus
  `--pending FILE` (no longer waits on the `claude` CLI login: pending route, top of Ready). The default searcher is
  Sonnet: answer its batches with Sonnet subagents, or pass `--searcher-model haiku` (G3.6 setup).
- **G3.13h Parkinson's: the 8 symptom links still short after G3.13g** (small; from G3.13g). Symptoms set
  Parkinson's lowest share (30 of 58, 51.7 percent). Hypomimic face and shuffling gait have 1 paper; mask-like facies,
  cogwheel rigidity, pill-rolling tremor, dopa-responsive parkinsonism, nigral gliosis and leg dystonia none, after
  Opus searched, read and checked every link (`docs/g3-joins.md`, "G3.13g"). More search will not pay: pill-rolling
  tremor has 27 found quotes, all saying rest tremor. Two routes left. (1) Dopa-responsive parkinsonism is
  parkinsonism plus a drug response, and both are already joined (parkinsonism, levodopa): counting it from the two
  is a rule change, so ask Dan. (2) The narrow signs sit under a joined parent in HPO (pill-rolling under tremor,
  cogwheel under rigidity, shuffling under gait disturbance): the is_a question already under Blocked on Dan. The
  bigger gain is the 20 of the 58 with no link yet (G3.13c's ceiling count says which can be reached).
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
- **G3.12w Evidence search for phenylketonuria and cerebrotendinous xanthomatosis** (bulk; from G3.12u). Both are
  registered skeleton models (all four shares 0); their links files carry D5 symptom meanings and checked signs. Not
  searched in G3.12u: Europe PMC returned 503 that night. Run the G3.12r pipeline (Opus extraction, Haiku check, Opus
  recheck, the lead's D5 audit) after G3.12r, not beside it. PKU: 53 links (42 with DisMech seeds), 15 of 36 checklist
  symptoms in the model. CTX: 65 links (26 with seeds), 44 of 67 symptoms in the model. Also join the genes (PAH,
  CYP27A1, by curated GO as G3.15e) and the treatments, none in the skeleton (PKU: sapropterin, pegvaliase; CTX:
  chenodiol), by `JoinEntities.lean` as G3.15z does cysteamine. One disease per PR.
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
- **G3.8p Asthma symptom links** (bulk, small; from G3.8n, PR 128). Asthma's steps and symptoms stay 0 because no
  step-to-symptom link holds 2 papers, while 7 of 11 step links do (`docs/g3-joins.md`, "G3.8n"). Papers state
  wheeze, cough and chest tightness as a list beside the mechanism, which the checker reads as disease-wide.
  **Next step:** hand-write symptom links the papers do state, as G3.10b did for RA: "airway obstruction (or
  narrowing) causes wheeze" (wheeze's acoustics), "mucus hypersecretion causes cough", "nocturnal bronchoconstriction
  disturbs sleep"; give them the bronchoconstriction or mucus step as agent so the chains reuse the 7 stated step
  links. Keep them in their own `asthma_symptom_links.json` (`skeleton_links.py` rewrites `asthma_links.json`);
  `render_step_chains.py` then needs to take both symptom sources (small code change). Then rerun the 2 one-paper
  links (chest tightness, reduced exercise tolerance) at 48 papers. One bronchoconstriction symptom link at the bar
  covers the bronchoconstriction, airway inflammation, type 2 response, CC16 and rhinovirus steps at once (5 of 10);
  a mucus one adds mucus overproduction.
- **G3.8q Asthma's last step links** (bulk, tiny; from G3.8n). One paper short: SIRT1 lowers the type 2 response,
  SIRT1 lowers bronchoconstriction. None: SIRT1 lowers mucus overproduction, house dust mite oxidant signalling raises
  airway inflammation. Rerun at 48 papers. Airway remodelling and beta2 agonist occupancy reach no symptom through
  DisMech (ceiling 8 of 10): hand links "beta2 agonist occupancy lowers bronchoconstriction" and "airway remodelling
  raises airway hyperresponsiveness / bronchoconstriction" would lift it to 10.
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
- **G3.8s-next RA: the 5 moderate genes that stayed short** (small; from G3.8s). BLK, CD226, CCL21, NCF2 and CLNK did
  not reach 2 distinct sound papers. NCF2 has 2 sound quotes but both from one paper (40696520); CD226 and CCL21 one
  paper each; CLNK none. BLK is the odd one: 1 paper says it drives B-cell activation, 2 say Blk-knockout mice get
  *more* B-1a cells and anti-dsDNA (opposite sign), so **BLK may belong on step 11 as a lowers link, not raises** — a
  person's call. **Next step:** reread NCF2 and CD226 at more papers for a second primary; decide BLK's sign/step;
  drop CLNK (no RA step fits). Realised gene ceiling ~41 of 72 (`docs/g3-joins.md`, "G3.8s").
- **G3.8t RA: CCR6, IL13 and MACIR, searched and short** (decision, tiny; from G3.8r). CCR6: Opus calls 14 papers sound
  on Th17 trafficking and disease severity, all out under PR 112's reading of the autoimmune response as T-cell
  activation; the link's own meaning counts autoimmune inflammation, so either rewrite the meaning to activation or
  allow it (then CCR6 joins, 2 against). MACIR's one sound quote says silencing lowers IL-6 (the opposite sign):
  flip the link to raises and rerun, or drop it. IL13: 0 and 0 after 48 papers; drop it (`other`) or move it to
  step 15.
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
  Ceiling with every Felty infection joined would be symptoms 25 of 36 (69.4 percent; 21 joined since G3.10i); the 3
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
- **Rheumatoid arthritis genes cannot reach 90 percent under D12 either (G3.8r, G3.8s).** 41 of 72 joined; G3.8s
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
  and so on) that any one narrow sign joins. A (b2) that skips such grouping terms would keep the other 16.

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
  Parkinson's and RA symptom quotes.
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
  Moderate class, or accept it.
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

- 2026-12-18 pull request 274 (C16-a, Opus 5.5): **`Attack.Neurogenesis` peak memory 9.5 GiB -> 6.6 GiB, every
  theorem kept.** Each of its 51 theorems checked alone (no proofs: 3.3 GiB, 10 s): `A_kinds` 9.5, `A_leave_one_out`
  8.4, `B_leave_one_out` 7.1, `B_human` 6.0, `B_bracket` 5.6, the rest under 4.4. `decide_each` moved to
  `BioLean/Tactic/DecideEach.lean` and used on the first four (`B_bracket` split cost 15 s for no gain in the peak).
  `lake.sh build`, `/usr/bin/time -v`: 9,971,856 kB and 417 s CPU before, 6,879,028 kB and 397 s after;
  `Attack2.Neurogenesis` with the shared tactic 6,249,068 kB (6,248,744 at C16). Next: C16-b.
- 2026-12-18 pull request 272 (G3.17e-a, Opus): **colorectal genes 7 -> 3 of 55 (12.7 -> 5.5 percent): full text
  lowered the floor.** Reran the 22 gene searches on Europe PMC full text (G3.24 `run --refetch-pubmed`: search up,
  full text from PMC when Europe PMC 500s), Haiku search + Opus recheck. Joined (3): FBXO11, FGFR3 (newly joined),
  SH2B3. Dropped from the G3.17e bar (5): AXIN2, BMP2, ERBB2, PIK3CA, TGFBR2 — same lesson as Alzheimer's (G3.17d-a),
  full text sharpened Opus against the abstract-era marks. **SMAD4 reread: "lowers" confirmed** (in-CRC paper 42014683
  calls it a tumour suppressor with anti-metastatic effect; the one sound refute is off-tissue ESCC; 1 in-CRC support,
  below bar). **BMP4 reread: GO "raises" kept, not flipped** (0 sound quotes; its one directional non-sound quote
  points the GO way). Only the gene links were rerun, so drug marks / drug Lean / treatments (7 of 16) are unchanged;
  colorectal lowest share stays genes, now 5.5 percent. No person has checked the marks. `lake.sh build Diseases`
  (3302 jobs) and `pytest -q` (535 passed, 4 skipped) green. `docs/g3-joins.md` "G3.17e-a". Next: the 5 dropped genes
  (G3.17e-a-next, low priority).
- 2026-12-18 pull request 271 (G2.9h batch 1, Opus 5.5): case-report symptoms for inborn errors with a step and no
  database disease. **Inborn-errors share 466 to 476 of 559 (83.4 to 85.2 percent); G2's lowest (cells, 45.8) is unchanged.**
  Such a row now takes the IUIS row's own disease (`BIOLEAN:iei.` id, match `case_report`) once a case report states an
  immune symptom. 13 rows picked by hand, Haiku search and check, Opus recheck: 10 gain (APOL1, IL23R, PAX5, PMVK,
  POLR3A, POLR3C, PSMD12, RHBDF2, SH2B3, UNC93B1 AD), 38 quotes accepted. OAS1, OAS2 and RNASEL: none (no MIS-C term,
  G2.9h-c). UniProt's disease notes for these genes name other diseases, so they were not used. 29 left (G2.9h-b).
- 2026-12-18 pull request 270 (G1.13q, Sonnet 5.5): **3.8.2.3-1: the "return after treatment" gap was real, now
  closed; Haiku still says partly (3 of 3 draws before and after); Opus whole before and after; G1 stays 97.7 percent.**
  Claim f31 ("a malignant tumour is quite likely to come back after treatment") existed, but its term
  `BLN:high_recurrence` read back as "greater chance of return than a benign tumour", so the judge saw only a
  comparison (its reason before: "does not say return after treatment"). Relabelled "high likelihood of return after
  treatment" (like `low_recurrence`); no draw now mentions the return. The new draws miss F5 and F7 on "in some cases"
  against the facts' "often" (F7 was already missed; F5 was stated before), so facts stated 764 -> 763 of 780 (pin in
  `tests/test_coverage_g1.py`). Follow-up G1.13q-a. $0 API: 3 Haiku draws and 1 Opus call by subagents; selector kept
  its choices (0 calls).
- 2026-12-17 pull request 266 (G1.9i, Fable 5.2): **the core states an equation between quantities; NPP = GPP - R
  and N = I - (F + R) are one claim each.** New claim form `Claim.equation q f` with a small `Formula` type (named
  quantity, sum, difference) in place of a `difference` constructor, so the quotient 3.3.1-1 needs is two more
  `Formula` constructors and no further change to `Claim`. Read back as "... equals ... minus (... plus ...)". Haiku
  calls both rows whole on 3 of 3 draws, naming the equation; Opus agrees. G1 unchanged at 294 of 301: both rows were
  whole already, so this buys steadiness. Beside C12: no shared form (a reason link relates claims, an equation
  relates quantities). Five study files that list the claim forms on purpose gained the case. Next: G1.9i-a, G1.9i-b.
- 2026-12-17 pull request 269 (G3.21a-d-g, Opus 5.5): **Alzheimer's symptoms 9 -> 12 of 43 (20.9 -> 27.9 percent);
  steps unchanged at 18 of 31; lowest unchanged (genes 13.7%).** Europe PMC search was back (full text still 500s,
  PMC fallback). Its proximity queries (`"tangles confusion"~10`) work as a sentence search: 19 hand seeds for 5 of
  the 6 one-paper-short links, read on seeds only, Opus recheck and lead read. Dementia (1 -> 5 papers), confusion
  (1 -> 2) and generalized-onset seizure (1 -> 2) join; autophagy -> senile plaques reaches the bar (4 for, 1 against;
  symptom already joined). Language impairment (associations only) and N-glycan -> cognitive impairment (no candidate)
  stay short. Lead read rejected 38542104 (synapse loss, consistent with earlier turn-downs). Caution: mostly
  hedged review background. Search $1.51, recheck $0.48. `docs/g3-joins.md` G3.21a-d-g. Next: G3.21a-d-i in Ready.
- 2026-12-17 pull request 268 (G3.21a-l, Opus 5.5): **colorectal nausea/vomiting and ascites joined off
  mechanistic intermediates: symptoms 6 -> 8 of 54, lowest share 11.1 -> 12.7% (now set by genes, not symptoms).**
  Followed G3.21a-j's route: nausea and vomiting off the intestinal obstruction node (obstruction -> nausea/vomiting,
  5 sound papers); ascites off a new peritoneal metastasis intermediate off the EMT step (EMT -> peritoneal
  metastasis 4, peritoneal metastasis -> ascites 5). Anorexia searched off the obstruction node found **0 sound
  quotes** (all presenting-symptom lists D5 rejects), so it is modelled but counts for nothing. Both lit symptoms'
  chains run through links already at the bar; steps (5 of 13), genes (7 of 55) and treatments (6 of 16) unchanged.
  Symptoms now 14.8%, so the lowest of the four is genes 12.7%. No core/script change (same `viaPhenotype` chaining
  as G3.21a-j). `lake.sh build` ok; `pytest -q` 535 passed, 4 skipped. `docs/g3-joins.md` G3.21a-l. Search ~$3.4,
  Opus recheck ~$0.9. Next in Ready: G3.21a-n (genes now set the colorectal floor — do G3.17e-a gene full-text rerun
  next), G3.21a-m (disease-level "presents with" rule, Blocked on Dan).
- 2026-12-17 pull request 267 (G3.21a-g, Opus 4.8): **anti-EGFR drugs joined on colorectal PI3K/Akt step 11;
  treatments 6 -> 7 of 16, panitumumab newly covered; lowest share unchanged at 11.1% (symptoms).** Anti-EGFR
  antibodies block EGFR activation of both the RAS/MAPK step (4) and PI3K/Akt/mTOR step (11), so panitumumab's second
  quote (PMID 34916492), rejected on step 4 in G3.21a for naming only PI3K/Akt, belongs on step 11. Added step-11 join
  links for panitumumab and cetuximab and reran the drug search for those two ids (Europe PMC, Opus recheck).
  Panitumumab reaches the 2-paper bar (2 supports incl. 34916492, 0 refutes) -> newly covered; cetuximab gets a
  statement but stays below the bar (1 support, 1 refute) and was already covered via step 4. No core/script change.
  `lake.sh build` ok; `pytest -q` 535 passed, 4 skipped. `docs/g3-joins.md` G3.21a-g. Next in Ready: G3.21a-g-a
  (cetuximab's step-11 link is below the bar).
- 2026-12-17 pull request 265 (G3.21a-d-h, Opus 5.5): **Alzheimer's sleep-wake tangle quote rejected; no coverage
  change.** PMID 42565246's quote names only the groups "5-HT Tau and non5HT Tau", not tau pathology, so it went to
  `symptoms-rejected.tsv` (not lengthened: the neighbouring sentences use the same labels). Tangles ->
  sleep-wake cycle disturbance keeps 3 papers (31416793, 34500400, 42694129) and its join; symptoms 9 of 43, steps 18
  of 31; `g3.py` human evidence 29/210 -> 29/209. `lake.sh build` ok; `pytest` 535 passed, 4 skipped.
  `docs/g3-joins.md` G3.21a-d-h.
- 2026-12-17 pull request 263 (G3.21a-j, Opus 4.8): **colorectal abdominal pain and fatigue re-anchored
  mechanistically: symptoms 3 -> 6 of 54, lowest share 5.6 -> 11.1% (still symptoms).** The direct step-1 links for
  abdominal pain and fatigue found 0 sound quotes through two reruns because every quote only listed them among CRC's
  presenting symptoms. Added a mechanistic intermediate node (intestinal/bowel obstruction, HP:0005214) and re-anchored:
  abdominal pain off the obstruction the tumour causes (tumour -> obstruction -> abdominal pain), fatigue off the
  carcinoma's anaemia (anaemia -> fatigue), and change-of-bowel-habit constipation off the same obstruction. All four
  new links reach the 2-paper bar after the Opus recheck (obstruction 10, fatigue 3, abdominal pain 2, constipation 3;
  0 refuting) and the quotes are causal, not presenting-symptom lists. No core/script change (same `viaPhenotype`
  chaining as G3.10e / G3.12m). `lake.sh build` ok; `pytest -q` 533 passed, 4 skipped. `docs/g3-joins.md` G3.21a-j.
  Search ~$2.0, Opus recheck ~$0.7. Next in Ready: G3.21a-l (nausea/anorexia/ascites off the intermediates), G3.21a-m
  (disease-level "presents with" rule, Blocked on Dan).
- 2026-12-17 pull request 262 (G3.21a-d-e, Opus 5.5): **Alzheimer's symptoms 7 -> 9 of 43, steps 17 -> 18 of 31;
  lowest unchanged (genes 13.7%).** Hand seeds (`HAND_SEEDS["alzheimers"]`, title search) for 4 links one paper
  short, read on seeds only with an Opus recheck: apraxia (tau PET 39626130) and sleep-wake cycle disturbance (3 new
  papers, tau in the wake-promoting nuclei) join; cortical neuron loss -> apathy reaches the bar and lights its step.
  Two joins rest on hedged quotes ("may contribute"). Language impairment stays short; confusion not reseeded. Search
  $0.70, recheck $0.32. `docs/g3-joins.md` G3.21a-d-e.
- 2026-12-17 pull request 261 (G3.15ad-b + G3.15ad-a-fabry, Opus 5.5): **cystic fibrosis symptoms 5 -> 8 of 21 (lowest
  23.8 -> 38.1 percent, still symptoms); Fabry 19 -> 20 of 67 (28.4 -> 29.9 percent); nothing else moved.** New
  `g3.py` rule `step_symptom_reached`: a checklist symptom mapped to a skeleton step (same term or a mapping row) joins
  when a sound effect link reaches the step, not from a drug. Hand rows: bronchiectasis, exocrine pancreatic
  insufficiency, malabsorption (fat malabsorption step), reduced alpha-galactosidase A activity (GLA). No step carries
  the symptom's own term today, so every join rests on a mapping row.
- 2026-12-17 pull request 264 (G2.16f round 2, Fable 5.2): **cells share 261 to 264 of 576 (45.3 to 45.8 percent; 210
  without mouse, unchanged); G2 moves with it to 45.8.** Phrase search of Europe PMC full texts for the defining
  phenotype of the 11 cells G2.16f had not reached (45 seed papers; `cell_lineage_seeds.tsv` now names the statement,
  and `cell_quotes.py lineage` seeds marker and function statements too). Joined: CD69-positive double-positive
  thymocyte (lineage, CD69 and positive selection; PMIDs 21455314, 38302461), bone marrow macrophage (F4/80; 41364872,
  42676436), adipose macrophage (lineage and CD45; 36230963, 29941796, 38482013, 37838014). B cell, CD19-positive
  gained its function only. Haiku marked 16 of 35 quotes sound, Opus kept 10; a phenotype in brackets after the name
  counted, one prefixed to it did not. Mature NK T cell did not move: its sentences lack only "mature" (Blocked on
  Dan, not decided). Cost 1.14 USD. `lake.sh build` ok (3433 jobs). CHANGELOG 2026-12-17 (G2.16f round 2).
- 2026-12-17 pull request 257 (G3.21a-f, Opus 4.8): **colorectal drug/step searches rerun on Europe PMC:
  treatments 2 -> 6 of 16 (37.5%), genes 5 -> 7 of 55 (12.7%, a stale-render fix), lowest unchanged at 5.6%
  (symptoms).** PR 239's drug/step and PR 229's gene searches ran on the PubMed fallback (Europe PMC down); reran the
  drugs and the 10 step links with `run --refetch-pubmed` (G3.24). All four named drugs now cross the 2-paper bar
  (bevacizumab 8, regorafenib 6, cetuximab 4, encorafenib 2 sound papers; one-sound-or-refuting on PubMed). The signed
  chain deepened (APC->WNT/RAS 7, WNT/RAS->EMT 6, GUCY2C->adenoma 3, EMT->anoikis lifted 1->4) but lit no new step, and
  the PDLIM4->PI3K/Akt branch (unsearched before, queries had hung) found **0 sound quotes** -- genuinely weak, not
  merely unsearched. Genes: the gene marks were unchanged; re-rendering `JoinStatements.lean` corrected a stale
  artifact committed in PR 239 (2abded28) that had dropped AXIN2/BRCA1/FGFR2, so AXIN2 counts. Gene full-text rerun
  still open (G3.17e-a). `lake.sh build` ok (3152 jobs); `pytest -q` 529 passed, 4 skipped. `docs/g3-joins.md`
  "G3.21a-f".
- 2026-12-17 pull request 260 (G3.15ad-a, Opus 5.5): **Cystinosis symptoms 29 -> 30 of 92 (31.5 -> 32.6 percent,
  still the lowest). Malaria unchanged (2 of 15), Fabry skipped.** G3.15ad's last leftover: the skeleton symptoms with
  no link in, placed by hand under the step that reaches them and searched (hand ids only; searcher Opus, checker
  Haiku, Opus recheck). Cystinosis's raised circulating alkaline phosphatase joins off the electrolyte-wasting/rickets
  step (PMID 42647288, a 2026 case report, 2 sound quotes: phosphate wasting -> osteomalacia -> isolated ALP
  elevation). Malaria's thrombocytopenia, headache and myalgia (all under the paroxysm step) found no sound quote.
  Fabry's one symptom (reduced alpha-galactosidase A activity) is the first skeleton step itself, a GLA readout with no
  step that produces it, so skipped (leftover G3.15ad-a-fabry). Achondroplasia's knee/hip hypermobility stay unplaced.
  About $1.60. `docs/g3-joins.md`, "G3.15ad-a".
- 2026-12-17 pull request 259 (C17, Opus 5.5): **`link_evidence.py` checks are now cached by link, PMID and quote.**
  Cause: the checker's prompt includes the paper's abstract, and PR 251's `--refetch-pubmed` swapped PR 246's PubMed
  records for Europe PMC ones ("BACKGROUND:" -> "Background", "Ca2+" -> "Ca 2+"), so 29 of PR 246's 103 quotes missed
  the cache in PR 250's recheck (not the stance column; rebuilding the 29 prompts from PubMed hits PR 246's cache
  29 of 29). Fix: `CachedModel` also stores each check under (link text, PMID, quote), which is used when the prompt
  misses, so an unchanged quote is free and keeps its first mark. `pytest -q` 532 passed, 4 skipped.
- 2026-12-17 pull request 258 (C18, Opus 5.5): **`run` reads full text for any paper in PMC, as `check` does.**
  `load_full_text` and `symptom_placement.paper_texts` gated on Europe PMC's `isOpenAccess`, which is "N" for PMC
  author manuscripts, so `run` lost 15 full-text quotes; now gated on `pmcid`, `Paper.open_access` removed, one test.
- 2026-12-17 pull request 253 (C16, Opus 5.5): **`Attack2.Neurogenesis` peak memory 17.3 GiB -> 6.0 GiB, every
  theorem kept.** Each of its 67 theorems checked alone: the peak was one `decide +kernel` over a whole list (`one_out_S2`
  18.4 GiB alone, five more above 9), not the module's size, so splitting the module would not have helped. New tactic
  `decide_each` proves such a list one entry per kernel check; used on the 20 heaviest. `lake.sh build`, `/usr/bin/time
  -v`: 30:03 and 18,192,472 kB before, 35:10 and 6,248,744 kB after (CHANGELOG).
- 2026-12-17 pull request 256 (G3.21a-d-d, Opus 5.5): **Alzheimer's symptoms 6 -> 7 of 43, steps 16 -> 17 of 31;
  lowest unchanged (genes 13.7%).** Hand-placed the 10 motor signs (14 links; `HAND`, one entry a term, since HPO's
  motor branches miss hypertonia and catch optic ataxia) and searched on Europe PMC with an Opus recheck. Gait
  disturbance joins off vascular dysfunction (4 papers, small vessel disease in general) and white matter degeneration
  (2). Dysarthria 1 paper short; the extrapyramidal and pyramidal signs proposed no quote at all: papers report them
  as correlates. Search $5.2, recheck about $1. `docs/g3-joins.md` G3.21a-d-d.
- 2026-12-17 (G3.15ad, Opus 5.5, PR 255): **Skeleton symptoms with no link in, placed by hand. Adrenoleukodystrophy
  symptoms 3 -> 5 of 92 (3.3 -> 5.4 percent) and steps 5 -> 9 of 10; Gaucher symptoms 11 -> 12 of 147 (7.5 -> 8.2
  percent); achondroplasia 0 (its count of 9 was wrong).** `symptom_placement.placements` missed hand links in
  `<slug>_links.json`, so achondroplasia's 7 G3.15n hand links were counted again; fixed (9 -> 2, knee and hip
  hypermobility, which have no step). Step out: no HPO import places any of the 8 ALD and Gaucher symptoms, so they
  are placed by `HAND`. 11 hand links searched (Opus extraction, Haiku check, Opus recheck); joined atypical behavior
  (22889154) and peripheral neuropathy (31909500, mouse work) for ALD, ichthyosis for Gaucher (41399042, after hand
  seeds). Visual loss, cognitive impairment, myelopathy, hydrops and corneal opacity found no quote that says the step
  causes them. About $5.30. `docs/g3-joins.md`, "G3.15ad". Leftovers: G3.15ad-a, G3.15ad-b.
- 2026-12-17 pull request 254 (G3.21a-h, Opus 5.5): **colorectal lowest 1.9 -> 5.6%: symptoms 1 -> 3 of 54, steps 2 ->
  5 of 13.** Lit the signed APC->WNT/RAS->EMT chain (steps 2, 4, 6 counted nothing before: no checklist symptom hung
  off EMT). Added lymphadenopathy (HP:0002716, very frequent) off the EMT step -- lymph node metastasis is the read-out
  of invasive dissemination -- in a new `ColorectalCancer/SymptomEntities.lean` (the DisMech skeleton lacks it) and
  linked it in `colorectal_cancer_links.json`; 4 sound papers on a Europe PMC rerun, so the chain
  `APC loss -> WNT/RAS -> EMT -> lymphadenopathy` runs and g3.py counts steps #2, #4, #6 and the symptom. Weight loss
  reran on Europe PMC and joins off step 1 (3 papers, two CRC-cachexia). Abdominal pain and fatigue still find no sound
  quote (presenting-symptom lists, G3.21a-j). `lake.sh build` ok; `pytest -q` 529 passed, 4 skipped. `docs/g3-joins.md`
  "G3.21a-h". No person has checked the marks.
- 2026-12-17 pull request 251 (G3.21a-d-b, Opus 5.5): **Alzheimer's symptom rerun on Europe PMC joins no new
  symptom (stays 6 of 43 with PR 250's apathy; steps 16 of 31).** Reran PR 246's 29 symptom links with
  `--refetch-pubmed --keep-earlier --search-anyway`: Europe PMC returns mostly different papers, so replacing the
  PubMed reads would have dropped symptoms to 3. Joined links deepened (cerebral amyloid angiopathy 5 -> 7 papers,
  cognitive impairment links 4 -> 7 and 5 -> 7). The three watched links stay at 1 paper. Opus marked sound two quotes
  that would have joined dementia and step 29; review rejected both (a background hypothesis its paper tests,
  7566338; a citation of another paper, 42680959), plus an off-disease refute (42329679). Lesson: Opus passes
  background or cited sentences; a reviewer reading the abstract catches them.

- 2026-12-17 (G3.17n-b, Opus 5.5): **Type 2 diabetes genes 16 -> 17 of 243, lowest share 6.6 -> 7.0 percent: HNF1B
  joins as a contested link.** A wider Opus search (24 papers/link) left HNF1B at 1 supporting paper (G3.17n-a showed
  a rerun alone would not lift it), so seeded the Hnf1b beta-cell knockout literature and reran Opus as searcher,
  extractor and checker, then an Opus review. Two sound supporting papers clear the 2-paper bar (PMID 15142986, a
  beta-cell Hnf1b knockout with reduced glucose-stimulated insulin release; PMID 42934248, a review), two opposing
  papers keep it contested (33527355 a mild partial-loss mouse, 16837621 toxic overexpression). One background
  sentence (16837621) rejected in review. `lake build` of JoinStatements passed; `g3.py` reads 17/243.
  `docs/g3-joins.md` "G3.17n-b". Finished by the coordinator (the worker was blocked by a safety filter on the
  docs write). Next: G3.22-a (rerun paper_versions after this merges).
- 2026-12-17 pull request 250 (G3.21a-d-c, Fable 5.2): **Alzheimer's symptoms 5 -> 6 of 43, lowest share 11.6 -> 13.7
  percent, now set by genes (7 of 51); steps 15 -> 16 of 31.** Step out answered: HPO anatomy cannot place the
  behavioural signs (all defined on the whole nervous system; no step has a limbic or frontal location). Built
  `symptom_placement.HAND_BRANCH` instead: one HPO branch (HP:0011446) under 3 shared steps, 32 links for 11
  symptoms, Europe PMC up. Only apathy joins (2 links, weak quotes); 5 links are one paper short, 1 refuted, 24 have
  no sound quote. Also places skeleton symptoms no link reaches. Search and rechecks about $20. `docs/g3-joins.md`.
- 2026-12-17 pull request 249 (G3.21a CAD, Opus 4.8): **CAD lowest share 0 -> 2.6 percent, now set by genes.** Signed the 8 DisMech links and searched them (G3.5 route, Opus recheck; Europe PMC full text flaky, PMC/NCBI fallback). The chain plaque rupture and thrombosis -> myocardial infarction joins 1 symptom (MI) and 1 step; rivaroxaban joins on the thrombosis step. Bempedoic acid was placed on the LDL-retention step but turned down (CodeRabbit): its quotes report circulating LDL-C lowering, not wall retention (G3.21a-i, a decision). Shares: symptoms 1/13, steps 1/7, treatments 1/2, genes 4/154; lowest 2.6. All three G3.21 skeletons (CAD, Alzheimer's, colorectal) now signed and searched. `docs/g3-joins.md` "G3.21a: coronary artery disease". Next: G3.21a-i (LDL-C drug policy).
- 2026-12-17 pull request 248 (G3.17d-b, Opus 5.5): **TSPOAP1 still 0 sound quotes; Alzheimer's genes 7 -> 7 of 51.**
  Reran its search on the G3.24 fallback (`run --refetch-pubmed`): 13 papers (was 1), 10 in full text, 3 not open
  access. Haiku proposed 2 quotes and turned both down (seed: RIMBP1 loss cuts synapse numbers, not synaptic
  dysfunction; a zebrafish paper's background line), so no Opus check. Most hits are GWAS/risk-locus papers. Step-3
  sign (lowers synaptic dysfunction) stands: no quote points against. Full text neither raised nor lowered this floor.
  No new sound PMID, so G3.22-a has nothing to add for it. 528 pytest pass; g3.py Alzheimer's unchanged (lowest 11.6
  percent). Codex out of credits, CodeRabbit rate-limited, Gemini silent 30 min: no findings. `docs/g3-joins.md` "G3.17d-b".
- 2026-12-17 pull request 245 (G3.21a-e colorectal step->symptom links, Opus 4.8): **colorectal lowest 0 -> 1.9%: steps 0 -> 2 of 13, symptoms 0 -> 1 of 54.** The DisMech skeleton had no step-to-symptom link, so its signed step links counted nothing. Hand-wrote one step->symptom link per skeleton symptom in `colorectal_cancer_links.json` and searched (G3.5 route, PubMed fallback, Europe PMC down, floor). Hematochezia joined (4 papers) off the Adenoma-Carcinoma Sequence step, so `skeleton_chains.py` runs its chain and `g3.py` counts steps #1 and #3 (via GUCY2C->adenoma) and the symptom. Anaemia (2 papers) and jaundice (2 quotes, 1 paper) are the skeleton's but not frequent-or-more checklist symptoms (read-outs); weight loss (1 paper), abdominal pain and fatigue (0) fell short. The signed APC->WNT/RAS->EMT chain still counts nothing (no checklist symptom off EMT; G3.21a-h). `uv run pytest -q` 526 passed, 4 skipped. `docs/g3-joins.md` "G3.21a-e". Next: G3.21a-f (Europe PMC rerun), -g (PI3K step), -h (EMT chain).
- 2026-12-17 no pull request, doc-only (G3.17n-a, Opus 5.5): **T2D genes 16 of 243 -> 16; HNF1B did not join
  (still 1 supporting paper).** The "PubMed floor" premise was wrong: PR 236's HNF1B, SLC2A2 and GLP1R searches were
  already Europe PMC answers (no `source: pubmed` cache record) and their quotes come from full text. `run
  --refetch-pubmed --ids G-HNF1B,G-SLC2A2,G-GLP1R` therefore reproduced every mark from cache (HNF1B 1, SLC2A2 5 for /
  1 against, GLP1R 3); with the Opus recheck reapplied, marks and Lean are byte-identical. 528 pytest pass, g3.py reads
  16 of 243. A further HNF1B try would need more papers (`--max-papers` above 12) or hand seeds, not a rerun.
  `docs/g3-joins.md` "G3.17n-a".
- 2026-12-17 pull request 244 (G3.17b-a, Opus 4.8): **CAD genes 1 -> 4 of 154 (0.6% -> 2.6%).** Reran G3.17b's open
  gene search on Europe PMC full text (`run --refetch-pubmed`, G3.24 fallback). Full text alone lifted LPL to the bar
  (1 -> 2 supporting papers) and dropped SCARB1's one abstract-era refute to 0 sound quotes (its reasoned `lowers`
  decision stands, unrefuted; no flip). The reread flipped two signs where the disease-level direction is settled:
  CDH13 raises -> lowers plaque (three knockout papers: T-cadherin deficiency enhances atherogenesis) and FTO raises
  -> lowers foam cells (three papers: FTO m6A demethylation lowers lipid uptake; G3.17b's abstract reasoning was
  backwards). Flipping the sign makes each link's own fresh search return the papers the old framing counted as
  refutes, so both join (CDH13 3-for/1-against, FTO 3-for). Joined genes now SH2B3, LPL, CDH13, FTO. Lean builds, 526
  pytest pass, g3.py reads 4 of 154. Codex review failed (out of credits), Gemini did not review within 30 min, no
  findings to triage. `docs/g3-joins.md` "G3.17b-a".
- 2026-12-17 pull request 247 (G3.24-a, Opus 5.5): `ConnectionError` and `ssl.SSLError` join `NET_ERRORS`, so a TCP
  reset or TLS drop during `read()` now retries and then falls back to NCBI (new test; it failed before the fix). No other
  fetch helper in `scripts/evidence` shares the tuple.
- 2026-12-17 pull request 246 (G3.21a-d, Opus 5.5): **Alzheimer's symptoms 1 -> 5 of 43, lowest share 2.3 -> 11.6
  percent (still set by symptoms).** Placed 15 of the 37 unmodelled checklist symptoms on the step chains
  (`symptom_placement.py`: HPO is_a 4, anatomy 4, a hand batch of 7 pathology/synaptic signs) and searched the 29
  links (G3.5 route, PubMed fallback, Europe PMC down; Opus recheck of all 104 quotes). 4 join at the 2-paper bar:
  cerebral amyloid angiopathy (5 papers), cognitive impairment (synaptic 4, interneuron 5, mitophagy 2), beta-amyloid
  deposits (2), senile plaques (2, contested). 28 checklist symptoms still have no link.
- 2026-12-17 pull request 243 (C15, Opus): **`scripts/dev/lake.sh attack2`, one Attack2 module per lake call.** Builds the 4 imported modules first, then each of the 19 Attack2.* modules alone; never more than one lean process at once. Proven: Attack2.Neurogenesis alone 30 min, 17.3 GiB peak (see C16).

- 2026-12-17 pull request 239 (G3.21a colorectal, Opus 4.8): **colorectal treatments 0 -> 2 of 16 (12.5 percent);
  steps and symptoms stay 0, so the lowest share stays 0.** Signed the 10 DisMech step links and searched them (G3.5
  route, PubMed fallback): 3 reach the 2-paper bar (APC loss -> WNT/RAS, GUCY2C -> adenoma-carcinoma, WNT/RAS -> EMT),
  rendered to `Statements.lean`. But the skeleton has no step-to-symptom link, so `g3.py` counts 0 steps until a symptom
  is joined (G3.21a-e). Joined 2 drugs on the angiogenesis step (aflibercept, fruquintinib); panitumumab fell to the
  Codex/CodeRabbit review (its 2nd quote was PI3K-only -> step 11, not the WNT/RAS step; G3.21a-g), bevacizumab/
  cetuximab/encorafenib/regorafenib found one sound paper each (PubMed search misses, G3.21a-f). Genes unchanged at
  5/55. `docs/g3-joins.md` "G3.21a". Next: G3.21a-e (symptoms), -f (Europe PMC rerun), -g (PI3K step).
- 2026-12-17 pull request 237 (G3.24 Europe PMC timeout fallback, Opus 5.5): **the block was a timeout, not a
  missing source.** Europe PMC's search answered (about 17 s) while its full text timed out; the NCBI fallback fired
  only on 5xx, so each paper waited about 3 minutes and was read from its abstract. A timeout now counts as down, full
  texts fall back to PMC on their own (searches stay on Europe PMC), and `run --refetch-pubmed` reruns searches cached
  from the PubMed fallback. BioC not added: same open-access set as PMC efetch (0 of 8 bodiless PMC papers had a BioC
  copy). `uv run pytest -q` 523 passed; live PMC fetch of PMC3531190, 40 paragraphs. Sol unavailable (Codex out of
  credits); Carbon's 3 nits fixed. `docs/g3-joins.md`, "G3.24".
- 2026-12-17 pull request 242 (G3.21a-c skeleton_chains.py writes runs at the bar, Opus 5.5): **Alzheimer's steps 1 to
  15 of 31; no other disease moves.** The structurally longest run went through a link below the 2-paper bar and
  failed whole; the script now also chains over the links at the bar alone (sound papers counted by g3.py's parser)
  and writes such a run where it reaches a step no written run at the bar reaches (8 new derivations, all into memory
  loss). The other 13 skeleton diseases' Chains files are byte-identical. Asthma, type 2 diabetes, RA and Parkinson's
  use `render_step_chains.py`, which already writes every suffix, so the old note that this might lift them was wrong.

- 2026-12-17 pull request 241 (G3.21a-b Alzheimer's 7 checklist treatments joined, Opus 5.5): **Alzheimer's
  treatments 0 to 7 of 7 (100 percent); lowest share 0 to 2.3 percent, now set by symptoms (1 of 43).** Each drug
  joins on the step its ChEMBL mechanism acts on, as G3.12r-a did for malaria: 3 anti-amyloid antibodies (aducanumab,
  donanemab, lecanemab) lower amyloid plaque formation (step 1), 3 cholinesterase inhibitors (donepezil, galantamine,
  rivastigmine) raise cholinergic synaptic transmission (step 16), memantine lowers synaptic dysfunction (step 3); the
  statement is the join. Searched through the PubMed fallback (`BIOLEAN_EPMC_DOWN=1`, Europe PMC down from this
  machine), so the yield is a floor; Opus queries and extraction, Haiku checker, Opus recheck of every sound quote; 3
  to 9 distinct supporting papers a drug, no sound refute, all clear the 2-paper bar. Genes 7 of 51 and steps 1 of 31
  unchanged. Lean build clean, 517 pytest pass, g3.py counts the treatments. Write-up in `docs/g3-joins.md`.
- 2026-12-17 pull request 238 (01b-E17 program 01b's case taxa imported and rescored, Attack2 proven, Opus 5.5): **today's
  core on 01b's 85 rows: 16 PASS, 11 FAIL, 42 SILENT, 16 INEXPRESSIBLE (18, 8, 43, 16 before); program 01's 33 cases
  (c) 5 R, 5 W, 23 S (3 R, 25 S before).** The 39 missing case taxa are in the is_a closure: 13,758 terms, 19,735
  edges (13,591 and 19,568 on main; merged with G1.13v as the exact union, `IsA.lean` re-emitted, no refetch).
  Transcription clade fractions 50/1743 and 128/2739 (166 known cellular leaves); every verdict held. `Attack2` built
  alone (63 min; peak single lean 18.9 GB on Neurogenesis, 28.5 min; Lake ran 2 lean at once and filled the 8 GB swap,
  about 5 GB left free), so it also settles G1.13v-a. Default build, pytest (517) and `descent_sketch.py check` pass;
  `lean_output.txt` unchanged. `docs/programs/01b-descent-sketch.md` 5.9.

- 2026-12-17 pull request 240 (G3.21a, the Alzheimer's half, Opus): **Alzheimer's skeleton signed and searched (PubMed
  fallback): symptoms 0 -> 1 of 43 (memory loss), steps 0 -> 1 of 31.** Genes stay 7 of 51 (G3.17d) and the 7 drugs
  stay unjoined, so the lowest share stays 0, as cystic fibrosis and malaria sat after G3.19-a until G3.12r-a joined
  their drugs. 57 DisMech links signed (`skeleton_links.py`), G3.5 search (Opus queries+extraction, Haiku check, Opus
  recheck of all 370 quotes; 2 sound papers a link), chained (`skeleton_chains.py`): 93 sound quotes, 41 links stated,
  6 contested; Haiku met the bar on 14 links, the Opus recheck on 19. Europe PMC timed out (not 5xx) all run, so every
  paper came from PubMed and the yield is a floor; added `BIOLEAN_EPMC_DOWN=1` to force the fallback on a timeout-only
  outage. Note (board G3 row): g3.py already read Alzheimer's genes at 7 of 51 before this PR, not the 10 of 51 the row
  still says from G3.17d/PR 228 (a stale figure; the 2-distinct-paper bar after G3.22 paper_versions). `docs/g3-joins.md`,
  "G3.21a".
- 2026-12-17 pull request 236 (G3.17n + G3.22-a, Opus 5.5): **Type 2 diabetes genes 14 -> 16 of 243 (5.8% -> 6.6%,
  still its lowest share).** Linked the 3 genes curated GO misses but the other routes place (G3.17k): SLC2A2 and HNF1B
  by IEA GO, GLP1R by Reactome/GO-CAM, as hand links (one step, G3.8 sign convention): SLC2A2/HNF1B raise insulin
  secretion (step 5), GLP1R lowers incretin axis dysfunction (step 11). Searched at 12 papers; Europe PMC is down from
  this machine, so the PubMed fallback only, yield a floor. Haiku searched, Opus rechecked (all 11 kept): SLC2A2 joined
  (5 for, 1 against), GLP1R joined (3 for), HNF1B one short (1 for; floor, G3.17n-a). Model ceiling 36 -> 39 of 243.
  G3.22-a: reran `paper_versions.py` (3,991 PMIDs, 1 preprint pair as before, no new rows, no undecided twins). Lean
  build green in CI. `docs/g3-joins.md` unchanged (search method as G3.17a).
- 2026-12-17 pull request 235 (G3.17d-a, Opus 5.5): **Alzheimer's rerun on Europe PMC full text; genes 10 -> 7 at the
  2-paper bar.** Europe PMC was 200 again, so the `source: pubmed` cache records were deleted and the pipeline rerun
  from cache reading full-text paragraphs (27 of 28 links read 12-19 full-text papers). Full text did not lift the
  floor: it lowered it (full text gave Opus the variant-direction context abstracts hid; Europe PMC's ranking returned
  a different paper set from PubMed's). Joined (7): SORL1, ABCA7, ADAM10, PSEN1, BIN1, PICALM, PSEN2. PSEN2 newly
  joined (1 -> 2 papers); MME, PLCG2, ABI3, APH1B dropped below the bar; CD33 now a refute, GRN still 1 paper. ACE
  reread: its only full-text quote is about ACE inhibitors, not the gene, so the sign stays the reasoned decision.
  TSPOAP1's full-text refetch could not complete (Europe PMC 500/503 throughout), so it stayed on its one abstract;
  its reread is still open (G3.17d-b). `g3.py` (registered by PR 233) now counts Alzheimer's genes 7 of 51. `uv run pytest -q` 516 passed; Diseases builds.
  `docs/g3-joins.md` "G3.17d-a".

- 2026-12-17 pull request 231 (G2.19f batch 1, Opus 5.5): **processes 314 to 336 of 662 (47.4 to 50.8 percent); G2
  unchanged at 45.3, set by cells (261; the 18 cells already had functions; 210 without mouse, 209 before).** 24
  processes whose GO logical definition names a G2 cell pinned on 18 cells (cytokine production, chemotaxis and
  extravasation, antigen presentation, basophil degranulation); 18 of their 19 statements seeded with the GO
  definitions' papers (CD4 alpha-beta T cell cytokine production had none, so its search was open); Haiku search,
  Opus recheck confirmed 103 of 117 quotes. Missed: T-helper 2 cell chemotaxis and T-helper 17 cell extravasation
  (mouse quotes only). Thinnest: CD8 cytotoxic T cell extravasation (one quote, "CD8 effector T cells").
- 2026-12-17 pull request 233 (G3.21 and G3.22-a, Opus 5.5): **CAD, Alzheimer's and colorectal cancer registered in
  `lean_models.json` and BioLeanLib's roots; `g3.py` now counts their gene joins (CAD 1 of 154, Alzheimer's 10 of 51,
  colorectal 5 of 55), lowest share still 0 for all three** (no step, symptom or treatment join; G3.21a). Each
  registers the skeleton and its Joins module (Joins imports JoinEntities and JoinStatements). `paper_versions.py` on
  main after PR 229: 3,886 PMIDs, 2 preprints with an article, both already pinned; no new row.

- 2026-12-17 pull request 234 (G2.8h, Opus 5.5): **Reactome reactions in full with a paper 1,677 to 1,779 of 1,917
  (87.5 to 92.8 percent).** The 15 unclassed bare entities got hand-chosen classes with reasons
  (`data/immunology/reactome_bare_classes.tsv`): MV dsRNA is dsRNA, not DNA (29 reactions); cell surfaces are GO's
  cell surface (components); antigens are protein, polypeptide, glycan, antigen, phosphoantigen; none accepted as lost.
  110 reactions lose "entity with no id", 102 become lossless. `docs/g2-reactome-import.md`, "G2.8h".

- 2026-12-17 pull request 232 (G2.18g mouse sorting gates sample, Opus 5.5): **cells share unchanged at 261 of 576;
  0 of 10 group-F cells gained all three quotes, so the rest of group F (59 cells) is not worth doing.** New
  `cell_quotes.py gates` writes the sample's is_a and CL marker statements (`cell_gate_links.json`); candidate
  functions in the `# G2.18g sample` block. Haiku then Opus: 4 cells got two of three (Ly49H NK: marker and function;
  epidermal Langerhans cell: marker and function; CD103-positive DC: lineage and function; langerin-positive dermal
  DC: lineage and marker), 6 got one or none. Every miss is a lineage or marker that only the gate's name states.
  Processes unchanged at 314. Cost about $2.40.

- 2026-12-17 doc-only, straight to main (G3.23, Fable 5.2): **text-mined gene-disease sentences cannot seed the gene
  searches; not adopted (bar was half).** Europe PMC's Annotations API found 0 of 35 kept quotes for the 10 sampled
  genes and 1 of 337 for all Parkinson's and RA genes: its gene-disease sentences stop at 2024 (74 percent of kept
  quotes are from 2025 or later) and only 24 of 337 kept quotes name the disease at all (a join quote names gene and
  step). JensenLab DISEASES has no sentences; its paper lists hold 16 of 35 (132 of 337) kept papers among a median
  of about 850 unranked papers a gene. No next step: the per-gene search stays. `docs/g3-joins.md`, "G3.23".
- 2026-12-17 pull request 230 (G3.22, Opus 5.5): **the join bar counts each supporting paper once; no merged count
  moves.** A preprint and its article are one paper (`data/evidence/paper_versions.tsv`, from PubMed's `UpdateIn`
  links); tests pin PR 228's GRN and CD33 cases. Audit: Parkinson's 27, RA 41, T2D 14, asthma 10, CAD 1 genes hold;
  6 of 3,783 PMIDs are preprints, none beside its article; 7 gene links pass only if a refute counts, none claimed.
  `docs/g3-joins.md`, "G3.22".
- 2026-12-17 pull request 229 (G3.17e, Opus 4.8): **colorectal cancer's 22 curated-GO-placed genes searched as an open search;
  5 join (genes 0 -> 5 of 55).** BMP2 (raises EMT-linked invasion), ERBB2 and PIK3CA (raise PI3K/AKT), FBXO11 (lowers
  EMT invasion), SH2B3 (lowers PI3K/AKT) reach the 2-paper bar. Colorectal's model had no joins before, so the lowest
  share stays 0 (symptoms, steps, treatments all 0). Europe PMC was down, so PubMed abstracts only: yield is a floor,
  rerun on full text is G3.17e-a. 298 papers, 19 sound supporting + 5 refuting after the Opus recheck. Step rows for
  steps 4 and 6 (phenotype entities), 3 decision rows (AMER1, CTNNB1, SMAD4). PIK3CA joined on search papers not its
  Reactome seeds (G3.17v confirmed). SMAD4 and BMP4 contested (sign opposite to the disease-level evidence); APC,
  FGFR3, TGFBR2 one paper short. Like CAD, not yet wired into g3.py (G3.21). `scripts/dev/lake.sh build Diseases`
  and `uv run pytest -q` (500 passed) green. No person has checked the marks. `docs/g3-joins.md` "G3.17e".
- 2026-12-17 PR for G3.17d (Opus 5.5): **Alzheimer's 28 curated-GO-placed genes searched as an open search; 10 join
  at the 2-paper bar (genes 0 to 10 of 51).** ADAM10, ABCA7, BIN1, SORL1, PICALM, ABI3, APH1B, PLCG2, MME, PSEN1.
  PSEN2 and GRN one paper (GRN's second was its own preprint, turned down); CD33 contested (1 paper each way); 15 genes
  no sound quote. 300 papers, 44 sound quotes (40 supporting, 4 refuting), Opus recheck; no
  person has checked the marks. 9 step rows + 4 decision rows signed the links (read every basis, G3.17l): ABCA7
  flipped to lowers, PLCG2 moved to step 5, ACE/TSPOAP1 signed on the bare step-3 GO term. Europe PMC was down, so
  PubMed abstracts only (no full text): yield is a floor, rerun is G3.17d-a. g3.py still shows 0 (the Alzheimer's
  model is not registered in `lean_models.json`, as CAD's is not). `docs/g3-joins.md` "G3.17d".
- 2026-12-17 pull request 227 (G3.15ac, Opus 5.5): **Rett syndrome lowest share 17.4 to 21.7 percent (symptoms 8
  to 10 of 46).** PubMed abstract sentence search (Europe PMC 503) gave hand seeds; autistic behaviour joined (spine
  loss leads to autism-like behaviour, 34781058, 33550075), and the soma-size step's incoming link is sound (16446138,
  27781091) but step 7 waits on microcephaly. G3.15b's turn-down of absent speech's quote was wrong (its second
  sentence names impaired synaptic plasticity as the cause), so undone. Bruxism, developmental delay, microcephaly
  short (G3.15ae). Cost ~$1.30. `uv run pytest` 501 passed; `RettSyndrome.Chains` builds. `docs/g3-joins.md`, "G3.15ac".
- 2026-12-17 pull request 226 (G3.20, Fable 5.2): **the ChEMBL target route does not pick the hand step: 2 of 10 sampled treatments
  agree (bar 8), 36 of 175 over every hand-joined treatment that names a step. Not built.** Sample: ivacaftor and
  migalastat agree; cysteamine, dornase alfa (target not a protein), trofinetide (no mechanism), tobramycin, chloroquine,
  atovaquone (pathogen target), eculizumab (another step), levodopa (hand step reached, not first pick) do not. Main
  cause: GO annotates the target's own process, not the disease event (96 drugs); a target reaches a median of 4 steps
  (21); 28 targets are not human proteins; 13 have no mechanism. New `scripts/diseases/treatment_step_check.py` writes
  `data/diseases/joins/treatment_step_check.tsv` (a hint column, not a picker). `docs/g3-joins.md`, "G3.20".
- 2026-12-17 pull request 222 (G3.15aa, Opus 5.5): **Rett syndrome lowest share 0 to 17.4 percent, now set by
  symptoms (8 of 46).** MECP2 joins step 2 by hand (epigenetic regulation); trofinetide joins step 6 (dendritic
  branching; one review citing the sponsor, weak). Gene 1 of 1, treatment 1 of 1. `docs/g3-joins.md`, "G3.15aa".
- 2026-12-17 pull request 223 (G3.12r-a, the cystic fibrosis half, Opus 5.5): **cystic fibrosis lowest share 0 to 23.8
  percent, now set by symptoms (5 of 21).** CFTR joins step 16 (pancreatic ductal bicarbonate, curated GO; 4 papers),
  gene 1 of 1; treatments 0 to 10 of 11 (modulators on step 1, mucolytics on 6, mannitol on 3, antibiotics on 8).
  Azithromycin unjoined (only a refuting quote). PubMed fallback, Opus recheck of all 61 quotes, $5.2. `docs/g3-joins.md`,
  "G3.12r-a: cystic fibrosis".
- 2026-12-17 PR 224 (G3.17b, Opus 4.8): **CAD's 36 curated-GO-placed genes searched as an open search; SH2B3 joins
  (1 of 36 at the 2-paper bar: LNK deficiency accelerates arterial thrombosis, so SH2B3 lowers coagulation).** Single
  supporting quotes for APOE, FN1, HGFAC, LPL; sound refutations for CDH13 (loss is atherogenic), FTO and SCARB1 where
  the GO sign is opposite to the disease-level evidence. Europe PMC was down, so PubMed abstracts only (no full text):
  yield is a floor, rerun on full text is G3.17b-a. 425 papers, 13 sound quotes after the Opus recheck; no person has
  checked the marks. `docs/g3-joins.md` "G3.17b".
- 2026-12-16 pull request 221 (G3.19-a, the G3.12r part, Opus 5.5): **cystic fibrosis and malaria searched (PubMed fallback,
  Europe PMC was down the whole run).** Cystic fibrosis: symptoms 0 to 5 of 21 (failure to thrive, recurrent
  respiratory infections, focal biliary cirrhosis, male infertility, chronic sinusitis), steps 0 to 15 of 29; gene
  (CFTR) and 11 treatments stay 0, so lowest stays 0. 59 links, 153 Opus-kept quotes, 46 links at the bar. Malaria:
  symptoms 0 to 2 of 15 (anaemia, fever), steps 0 to 2 of 14; gene (ABO) and 18 treatments stay 0, so lowest stays 0.
  15 links, 81 Opus-kept quotes, 12 at the bar, 1 contested (ABO rosetting, kept and labelled). Opus extraction,
  Haiku check, Opus recheck of every quote, lead's D5 audit (2 CF quotes turned down, no join lost). Cost ~$54
  (CF search $25.51 + recheck $12.92; malaria search $9.35 + recheck $6.60). `uv run pytest` 496 passed; the two new
  `*.Chains` targets build. `docs/g3-joins.md`, "G3.19-a".
- 2026-12-16 pull request 219 (G3.15b Rett, Opus 5.5): **Rett syndrome symptoms 0 to 8 of 46 (17.4 percent), steps
  0 to 9 of 10; lowest share stays 0** (MECP2 and trofinetide unjoined, G3.15aa). The fetch stopped by Europe PMC's
  outage finished through the PubMed fallback. 148 quotes; Opus rechecked all (86 sound), the lead turned down 2 (a
  feature list for absent speech; one unchanged gene as a "refutation"). Joined: seizures, gait, constipation, sleep,
  regression, scoliosis (10 quotes, 8 genotype-phenotype papers), breathing, hand stereotypies; 16 chains. Last of the
  8 G3.15 skeletons searched. Cost $14.54 search, $4.62 recheck. `docs/g3-joins.md`, "G3.15b: Rett syndrome".
- 2026-12-16 PR 220 (G3.16f, Opus 5.5): **Step 36 (intermediolateral preganglionic neuron loss) recorded as the
  wrong level for PD and left, no hand link** - the PD cardiovascular autonomic lesion is postganglionic, and that
  chain (step 35 -> 37 -> 38) already carries the autonomic-dysfunction symptom; the intermediolateral column is the
  MSA lesion. **REM hand link gained an independent paper** (PMID 41548850, Yasugaki 2026, Tsukuba/Osaka: G51D
  fibrils into the pontine tegmentum -> RBD-like behaviour), so it no longer rests on one study; Taguchi 2020
  (31816026) named both ends but only as an association (not sound). Coverage unchanged: steps 35/38, symptoms
  33/58, Parkinson's lowest 56.9 percent. `docs/g3-joins.md`, "G3.16f".
- 2026-12-16 PR 218 (G3.17v, Opus 5.5): **Reactome seeds 19 of the 86 genes, all already curated-GO-placed, so no new
  gene; do not seed G3.17b/d/e from Reactome.** Reactions join a gene's own step for CAD 4, Alzheimer's 7, colorectal 8.
  A 12-abstract sample: a sound gene-to-step quote only where the gene's product is the step (ADAM10, APP, PIK3CA); for
  pathway-component genes (CR1, APC, COL4A1, PLG…) the cited papers are generic biochemistry or gene structure, no
  disease context. New `scripts/diseases/reactome_gene_seed.py`, `data/diseases/joins/reactome_gene_seeds.tsv`;
  `docs/g3-joins.md`, "G3.17v". The open searches move to Ready.
- 2026-12-16 pull request 217 (G3.15z, Opus 5.5): **cystinosis lowest share 0 to 31.5 percent, now set by symptoms
  (29 of 92).** CTNS joins step 1 (5 quotes, 4 papers, GO seeds) and cysteamine joins step 2 (12 quotes, 7
  papers); steps stay 7 of 7. Europe PMC was down all run, so every search and fetch used the PubMed fallback (G3.19).
  Opus rechecked all 21 quotes (19 sound); the lead turned down 2 (a formulation comparison; "crystals" without
  cystine). G3 count unchanged. `docs/g3-joins.md`, "G3.15z: cystinosis, gene and treatment".
- 2026-12-16 pull request PENDING (G3.4d and G3.4e, Opus 5.5): **6 marked step terms that do not name their step are
  now local; CLNK moves from RA's step 15 to step 1; no G3 share moves.** G3.12g's scan found 6 steps whose one
  INCREASED/DECREASED/GAIN_OF_FUNCTION term is a part, cause or consequence, not the step: alpha-mannosidosis's immune
  deficiency (innate immune response), Alzheimer's RORB+ vulnerability (amyloid fibril formation), type 2 diabetes's
  DAG accumulation (DAG-dependent kinase activity) and hIAPP oligomers (protein homooligomerization, the new-toxic-
  species exception), colorectal cancer's liver tropism (cell migration), Chediak-Higashi's accelerated phase
  (phagocytosis). Each gets a `local` row in `step_terms.tsv` (the converter needs no change; a `local` row works on
  a marked term). Alpha-mannosidosis's immune claims now read "immune deficiency raises X" (10 skeleton + 1 symptom
  link, 5 statements re-rendered from cache, same quotes). CLNK (G3.4e, folded in) moved off step 15 to step 1, the
  lymphocyte activation its adaptor role names; unsearched, no sound quote, so no join moves. All 82 marked grounded
  steps now read; scan done. `g3.py` identical, 499 tests pass, touched Lean builds.
- 2026-12-16 pull request 215 (G3.15x, Opus 5.5): **adrenoleukodystrophy lowest share 2.2 to 3.3 percent (symptoms 2
  to 3 of 92, steps 3 to 5 of 10).** A skeleton symptom now counts for the checklist term its sound quote names:
  the spastic paraplegia chain's quote says "spastic paraparesis", so it maps to HP:0007199, not HP:0001258 (HPO:
  paraplegia is complete loss). A scan of all skeletons maps 4 more: Gaucher 6.8 to 7.5 (spasticity), achondroplasia
  28.6 to 30.2 (disproportionate short stature; steps 9 to 10), Friedreich ataxia 7.0 to 8.8 (sensory neuropathy),
  cystinosis symptoms 28 to 29 (diabetes mellitus). G3 count unchanged. `docs/g3-joins.md`, "G3.15x: a skeleton
  symptom whose sound quote names the checklist's term".
- 2026-12-16 pull request 214 (G3.19, Opus 5.5): **Evidence search falls back to PubMed when Europe PMC is
  down.** After 5xx past the retries, `link_evidence.py` uses E-utilities (esearch, efetch, PMC full text) for the rest
  of the run, cached in Europe PMC's shape with the source noted; live smoke gave 5 cystic fibrosis reviews in 1.3 s.
- 2026-12-16 pull request 213 (G3.4c, Opus 5.5): **A biomarker on a step's own term now takes a local id; EOMES moves to
  RA's cytokine step; no share moves.** `convert` gives a link target outside the steps a local id when its term is a
  step's (DisMech's readouts: Smith-Lemli-Opitz's serum 7-dehydrocholesterol, phenylketonuria's phenylpyruvic acid,
  and, found by the scan, cerebrotendinous xanthomatosis's plasma cholestanol, which shared the ocular step's term).
  None was searched. EOMES's 3 sound quotes all say IFN-gamma production, so it moves by hand from step 15 to step 2;
  the one quote against names no cytokine and is turned down. EOMES's statement: unsupported to established.
- 2026-12-16 PR 212 (G2.20a cell and inborn-error marks, Opus 5.5): **no rerun needed, nothing moves; G2 stays 45.3
  percent.** These folders are the first of two votes; `cell_quotes.py` and `paper_steps.py` already take study type,
  species and object from Opus's row. A `review --recheck` merge would let Opus alone decide (+1 mouse MKI67 quote), so
  species and object stay out of `VERDICT` and `link_evidence.py` refuses `--recheck` there. No next step. CHANGELOG.
- 2026-12-16 pull request 211 (G3.12g, Opus 5.5): **No step shares an entity; a gain or loss stays a sign, not a
  new entity; no measure moves.** The shared ids the task named (aHUS's two thrombosis steps, multiple sclerosis,
  Netherton) were already settled by PR 142's `step_terms.tsv` rows: `shared_ids` is 0 in all 33 skeletons, and a
  rerun of `dismech_skeleton.py` changes no file. Decision, in `docs/disease-skeletons.md` rule 1: a step whose term
  DisMech marks INCREASED, DECREASED or GAIN_OF_FUNCTION (82 grounded steps) is the normal process, the direction is
  the link's sign (as for genes), and only a new-function gain needs its own (local) id. Scan found a step sharing its
  term with a biomarker in phenylketonuria as well as Smith-Lemli-Opitz (G3.4c), and 5 marked terms that may not
  name their step (G3.4d).
- 2026-12-16 PR 210 (G3.18a recheck's study type reaches the marks, Opus 5.5): `apply_recheck` now takes a recheck
  that differs only in study type (`VERDICT`). `review` rerun for all 33 disease statement files: 58 statements change
  belief (-0.20 to +0.10); 2 cross the 0.8 line, both asthma (formoterol to established, CC16 loss to unsupported). No
  coverage share moves. Also rendered Parkinson's cortical atrophy's quote G3.13i missed (1 paper). CHANGELOG.
- 2026-12-16 pull request 208 (G3.12u phenylketonuria and cerebrotendinous xanthomatosis skeletons, Opus 5.5): **15 of
  100 small diseases now have a model (was 13); both at 0 percent, search next (G3.12w).** Added both to `SMALL_ADDED`
  and registered them as G3.12j did. PKU: symptoms 0 of 36 (15 in the model), gene 0 of 1, treatments 0 of 2 (neither
  in the model), steps 0 of 17. CTX: symptoms 0 of 67 (44 in the model), gene 0 of 1, treatment 0 of 1 (not in the
  model), steps 0 of 11. **Bug fixed:** `skeleton_links.py` read DisMech's biomarker `presence` only as "DECREASED";
  these files write "Decreased", so 4 biomarker links had the wrong sign ("relative tyrosine deficiency raises blood
  tyrosine"). Case-insensitive now; no registered disease's links moved. PKU's protein-insufficiency step made local
  in `step_terms.tsv` (its GO term, negative regulation of growth, is its effect). 77 symptom meanings written by hand
  with D5. No paper search (Europe PMC 503). `uv run pytest` passes; both modules build.

- 2026-12-16 no pull request (G3.12s Reactome's cited reactions as seeds for mechanism links, Opus 5.5): **closed, no
  gain.** The G2 Reactome import holds only immune branches (no coagulation); live Reactome states hemophilia A's
  tenase-to-thrombin step as two reactions, and its disease module stops at FXa. 22 cited abstracts read by hand
  (Europe PMC down): no sound quote, only normal-function biochemistry or variant kinetics ending at FXa. Nearly all
  open step links in 13 models run tissue to symptom, outside Reactome; its molecular links already joined.
  `docs/g3-joins.md`, "G3.12s". G3.12i's fresh search of the same link (next line) also found none, so no follow-up search. Note: the Ready item "G3.12s Skeletons for phenylketonuria ..." shares this id.
- 2026-12-16 PR 207 (G3.12i hemophilia A's bleeding links, Opus 5.5): **no measure change — symptoms stay
  2 of 24 (8.3 percent), the honest result.** Tightened the 12 "unstable fibrin clot formation" -> bleed meanings so a
  disease-level or hallmark statement no longer counts (the meaning drives queries, extraction and the checker). A
  fresh clot-level search (Opus queries + extraction, Haiku checker, **Opus recheck of every found quote**; 13 links,
  ~16 papers each) found no sound quote for congenital hemophilia A on any of the 12 clot -> bleed links or on
  "intrinsic tenase dysfunction -> impaired thrombin generation": the only clot-level quotes found are from *acquired*
  hemophilia A (PMID 42291955, 42948504), a neighbouring autoimmune condition, rejected on G3.12f's standard. Reactome's
  intrinsic tenase reaction (R-HSA-158164) cites one 1990 normal-kinetics paper (PMID 2110473, now a seed); it does not
  ground the loss-of-function claim. The better-shape question (direct factor-VIII-deficiency -> bleed links) is written
  to **Blocked on Dan** with numbers. `Statements.lean`/`Chains.lean` unchanged; `lake build` clean; `uv run pytest`
  89 passed, 1 skipped. `docs/g3-joins.md`, "G3.12i".
- 2026-12-16 pull request 206 (G1.13v re-ground 3 retired A-level terms and Kimball's "bacterium", Opus 5.5): **G1
  98.0 to 97.7 percent (295 to 294 of 301); facts stated 768 to 764 of 780.** Animal cell is cell in Metazoa (CL's
  definition of the retired term), somatic cell and mitotic chromosome decondensation are local (CL:0000000 drops the
  meaning; GO retired the process as spontaneous), Kimball's "bacteria" is Bacteria, so "unclassified Bacteria" leaves
  the closure (Bacteria's children 6 to 5; Transcription's clade fractions over 136 leaves, not 137). Closure rerun on the pinned releases: 13,591 terms (59 from curies other
  PRs added since G1.13s). 3 rows re-judged; 3.2.1.1-1 in part on 3 of 3 Haiku draws for its hedged claims, and a
  control on the old wording does the same (G1.13w). `docs/g1-judge.md`, "G1.13v".
- 2026-12-16 pull request 205 (G3.17m join links registered from the skeleton, Opus 5.5): **`gene_steps.py links
  <slug>` now registers a disease with no join links file itself**, from its DisMech skeleton
  (`BioLean/Lib/Diseases/<Slug>.lean`): the links file and `JoinEntities.lean`, written on the first real run,
  nothing on `--dry-run`. Lean registration (`Joins` in `lakefile.toml`, `lean_models.json`) still comes with
  `render_joins.py`. Dry runs now reach the plan for all five: CAD 18 links ready, 20 rows to add; Alzheimer's 4 and
  24; colorectal 10 and 12; MS 0 and 9; T1D 0 and 6. G3 report identical before and after (`docs/g3-joins.md`, "G3.17m").
- 2026-12-16 pull request 204 (G3.15b cystinosis, Opus 5.5): **cystinosis symptoms 0 to 28 of 92 (30.4 percent),
  steps 0 to 7 of 7; lowest share stays 0** (CTNS and cysteamine unjoined, G3.15z). Ceiling on this skeleton 44 of 92
  symptoms. 64 links at 24 papers (Opus queries and extraction, Haiku check, Opus recheck of all 262 quotes): Haiku 117
  sound, Opus 176, the lead's D5 audit kept 146 on 39 links, turned down 30 (narrower terms, one-patient readings,
  sentences not naming the symptom). 5 joins rest only on hedges (23 of 92 without them, flagged on the hedge
  question); the storage-to-tubule step link is contested (PMID 41876818). 32 chains, all from the root. Landing audit:
  10 kept quotes resampled, all pass; the 5 hedges are general mechanisms, none a one-patient guess, so all stay (option b);
  the contested link counts, as GPNMB and TAGAP.
  `docs/g3-joins.md`, "G3.15b: cystinosis".
- 2026-12-16 pull request 203 (01b-r program 01b rescored after the closure rebuild, Opus 5.5): **today's core on
  01b's 85 rows: 18 PASS, 8 FAIL, 43 SILENT, 16 INEXPRESSIBLE (19 PASS, 7 FAIL before).** Only D08 (icefish
  haemoglobin) changed verdict: zebrafish and human establish it in Euteleostomi, free narrowing passes it to the
  icefish (D08-: SILENT to FAIL), and the family loss record is fused into contested (D08+: PASS to SILENT). L5, L6, D05
  moved belief only. (b) and (b)+(k) unchanged (26 R, 4 W, 1 C, 2 S on program 01's 33; the sketch uses NCBI lineages).
  Rule-4 question to Blocked on Dan with a pick; E17 remainder to Ready. `docs/programs/01b-descent-sketch.md` 5.8.

- 2026-12-16 pull request 202 (G3.12j register malaria and cystic fibrosis, Opus 5.5): **13 of 100 small diseases now
  have a model (was 11); both at 0 percent, search next.** Registered the two DisMech skeletons the baseline way (G3.12d,
  G3.15): `lean_models.json` + the default build target, with `data/evidence/{malaria,cystic_fibrosis}_links.json`
  written by `skeleton_links.py`. Hand pass: every symptom-target link's meaning rewritten to carry D5 (the quote must
  name the symptom itself) — 6 for malaria, 21 for cystic fibrosis; signs checked (loss-named steps grounded on a normal
  GO process correctly become `.neg`), step terms already decided in `step_terms.tsv`. g3.py lists both: all four shares
  0.0 percent (malaria symptoms 0/15, genes 0/1, treatments 0/18, steps 0/14; cystic fibrosis 0/21, 0/1, 0/11, 0/29)
  until the evidence search (G3.12r). **Cholera, the third skeleton named, was not registered**: D3 swapped it off the
  small list (an infection with no Mendelian gene and no Open Targets record), it is absent from `small.tsv` and has no
  checklists, so it can never have all four and cannot count. `lake build` (incl. Diseases) and `uv run pytest` pass.
- 2026-12-16 G3.15o closed (coordinator board tidy): Opus has rechecked the Haiku turn-downs in all four searched
  skeletons (achondroplasia, Gaucher, Friedreich ataxia, Fabry, adrenoleukodystrophy); the item said done but sat in Ready.
- 2026-12-16 pull request 201 (G2.18c lymphocyte lineage and G2.18b round 3, Opus 5.5): **cells share 257 to 261 of
  576 (44.6 to 45.3 percent; 207 to 209 without mouse), so G2 is 45.3.** Lymphocyte added to `cell_lineage_seeds.tsv`
  from exact-phrase search of Europe PMC full texts ("lymphocytes are mononuclear leukocytes" and 5 more phrases): 2 of 3
  seeds quoted, Haiku and Opus kept both, so lymphocyte counts. G2.18b round 3 (`g2.18b3`): 7 second candidates on the
  5 short cells from definition-style sentences (the CL definition papers have no open full text); D9 refused none.
  Haiku sound 4 of 9, Opus kept 4, the lead rejected 1 (PMID 18466030, basophils in general): mature basophil (CD25),
  splenic macrophage (CHRNA7), nasal/bronchial-associated lymphoid tissue macrophage (F4/80, mouse) gain; gut-associated
  lymphoid tissue macrophage and mesangial phagocyte found nothing naming the cell. `block-reviews --block "G2.18b batch
  2"` regenerated: the 3 confirmed cells drop out; GALT macrophage's and mesangial phagocyte's list the new objects.
- 2026-12-16 pull request 200 (G1.13t, u restore the 4 rows the closure rebuild lost, Opus 5.5): **G1 96.7 to 98.0
  percent (291 to 295 of 301); facts stated 762 to 768 of 780.** 12 claims and 4 local terms (`BLN:VNTR`: no pinned
  ontology has a VNTR class) state the missing facts; 3.3.4.1-7, 3.4.2-2, 3.4.2-7, 3.8.4.3-2 whole for both judges, and
  3.8.4.3-1, -4 (sharing the VNTR claims) stay whole. 3.4.2-2 F3 is still missed by 2 of 3 Haiku draws (Opus tie-break:
  whole). `claude` CLI works again (about $0.55); a new worktree needs `extract_spec.py` for the judges
  (`docs/g1-judge.md`, "G1.13t, u").
- 2026-12-16 pull request 199 (G3.12n sickle cell, the 4 symptoms left, Opus 5.5): **sickle cell symptoms 24 to 27 of 28
  (85.7 to 96.4 percent), so sickle cell now counts at 90; G3 small 1 to 2 of 100.** Hand search of Europe PMC
  abstracts, sentence by sentence, gave seeds (`HAND_SEEDS`, now in `symptom_placement.py` for every link and new in
  `skeleton_links.py`); Opus read, Haiku and Opus checked every quote, lead's D5 read. Chest pain: "severe chest pain
  secondary to acute infarction of the body of the sternum" (1869989, case report). Abdominal pain: "usually due to
  sickling" (20215064, review) and 4 more papers. Target cells: "target cells or Howell-Jolly bodies, which are
  erythrocyte sequelae of asplenia" (31696780, mouse methods sentence; Haiku and Opus split on the parse; the weakest
  join, and without it sickle cell is 26 of 28, 92.9, and still counts). Iron deficiency anaemia: 56 papers, only a
  runner's foot-strike haemolysis for it (turned down, meaning set in sickle cell) and a sickle cell review against it;
  likely false for sickle cell. About $6. Landing audit kept all three: the chest pain sentence states the cause
  plainly (not a guess like PR 195's "presumed"), so it passes D5 and hedge option (b); `HAND_SEEDS` moves no other
  disease. `docs/g3-joins.md`, "G3.12n".

- 2026-12-16 pull request 196 (G2.18d batch 3 reviews round, Opus 5.5): **cells share 256 to 257 of 576 (44.4 to
  44.6 percent; 206 to 207 without mouse, after PR 194), so G2 is 44.6; processes unchanged at 314 of 662.** Registered round
  `g2.18d3-reviews` and block "G2.18d batch 3". Reviews only, 48 papers, unseeded, on the 6 unconfirmed statements of the
  4 short cells: choroid epiplexus macrophage gained SALL1 (5 papers on epiplexus or Kolmer cells, mouse or unstated).
  Haiku sound 6, Opus kept 5, the lead kept all 5 (each names epiplexus cells, not the choroid plexus macrophage
  parent; no hedge). Peyer's patch lymphocyte, peripheral blood lymphocyte and stromal choroid plexus macrophage are
  still short (G2.18d Next step).

- 2026-12-16 pull request 198 (G3.15q Fabry symptom search, Opus 5.5): **Fabry disease's lowest share 25.4 to 28.4
  percent (symptoms 17 to 19 of 67).** Nephropathy and autonomic dysfunction join. 25 short links searched at 24 papers
  each (Opus queries and extraction, Haiku check, Opus recheck of all 30 quotes): Haiku 2 sound, Opus 7, the lead's D5
  read kept 2 and turned down 4 new (end-stage renal disease, kidney injury, sphingolipid metabolism, neuropathic pain:
  each a narrower, neighbouring or broader term). 12 links found no quote. Two meanings fixed first (angiokeratoma
  corporis diffusum is also the disease's old name). Landing audit kept the hedged nephropathy quote ("may play a
  pivotal role", 21160462) on Fabry's own G3.15c precedent (hedged general mechanisms kept), so it rests on Dan's
  hedge ruling. `docs/g3-joins.md`, "G3.15q".

- 2026-12-16 pull request 197 (G3.10i and G3.10e-next RA, the 4 symptoms one paper short, Opus 5.5): **symptoms 19
  to 21 of 36 (52.8 to 58.3 percent), so genes (56.9) are RA's lowest share again.** Subcutaneous nodules (autoimmune
  response: rheumatoid-factor immune complexes "might be involved in the development of rheumatoid nodules", 34248985)
  and raised ESR (immunoglobulins "promote rouleaux formation and accelerate sedimentation", an RA paper, 41798660)
  reach 2 papers. Standard route via the CLI, open-access full texts, up to 120 papers a link. The lead D5 audit turned
  down 2 checker-kept quotes (lung nodules; G3.10h's rejected ESR sentence cut shorter). Landing audit: the nodule
  quote is a hedged causal conclusion about a cohort and passes as hedged causal quotes did in G3.13f and G3.16e
  (option (b) of the hedge question in Blocked on Dan; under (a) nodules fall back and symptoms are 20 of 36, 55.6
  percent, RA's lowest); the ESR quote names
  the raised rate and its direction; chronic otitis media's one quote (acute otitis, the parent) is now rejected under
  D5, so otitis has 0 papers and pneumonia 1 (G3.10e-next); the count is unchanged. Main's stdin `claude_cli` (PR 195)
  kept. `docs/g3-joins.md`, "G3.10i".

- 2026-12-16 pull request 195 (G3.12m sickle cell symptoms, Opus 5.5): **sickle cell symptoms 11 to 24 of 28 (39.3 to
  85.7 percent), so sickle cell does not count yet; G3 small stays 1 of 100.** The search reached 26 of 28 (92.9);
  the landing audit turned down 2 single-paper joins. Chest pain: a case report only "presumed" the pain came from a
  vaso-occlusive crisis, naming no site. Iron deficiency anaemia: the one quote is about a PNH patient (iron lost in
  urine), the meaning is set in sickle cell disease, and a sickle cell review says haemolysis protects against it.
  Joined: jaundice, chronic hemolytic anemia, reticulocytosis (also priapism, off the checklist, and dehydration to
  haemolysis); jaundice's meaning no longer lets raised bilirubin count. The 13 unlinked checklist symptoms placed (5
  by HPO is_a, 8 by hand, new `symptom_placement.HAND`) and seed-read, then searched to 24 papers: 10 joined.
  `claude` CLI, Opus extraction, Haiku checker, Opus check of every quote, lead's D5 read and landing audit (4 turned
  down). Left: abdominal pain, target cells, chest pain, iron deficiency anaemia (G3.12n). `claude_cli` now sends the
  prompt on stdin (over 128 KiB failed). `docs/g3-joins.md`, "G3.12m".
- 2026-12-16 pull request 194 (G2.18b reviews round, Opus 5.5): **cells share 252 to 256 of 576 (43.8 to 44.4
  percent; 202 to 206 without mouse); G2 43.8 to 44.4 percent.** `block-reviews --block "G2.18b batch 2"` reread the 9
  short tissue and T cells' marker statements (unseeded, reviews only, 48 papers; `REVIEW_SKIP` leaves out the 4
  cycling cells). Haiku 9 sound of 47, Opus kept 7, the lead rejected 1 (FcepsilonRI-beta on basophils in general).
  Gained: suppressor macrophage, meningeal macrophage, innate effector T cell, helper T cell. CLI route, no `--pending`.
- 2026-12-16 pull request 193 (G2.18c marker round 2, Opus 5.5): **cells share unchanged at 252 of 576 (43.8
  percent; 202 without mouse; after PR 190).** Second candidates pinned (HLA-DM for professional antigen presenting cell, CD52 for
  lymphocyte, CD30 for lymphoblast; PBMC and splenocyte kept CD45) and all 5 searched at 48 papers
  (`immune_cells-markers-g2.18c2`). Haiku marked 15 of 37 quotes sound, Opus kept 7, the lead read 5: lymphocyte now
  has a quoted marker (CD52) but no lineage paper, so it does not count yet. Rejected: "LCA immunoreactive lymphocytes"
  (a staining label) and lymphoblast's "CD30 is most likely to be expressed" (hedged, a cycling subset). Found on the
  way: `cell_quotes.py candidate-reviews --check` is already stale on main.

- 2026-12-16 pull request 190 (G2.18d batch 2 reviews round and batch 3, Opus 5.5): **cells share 246 to 252 of 576
  (42.7 to 43.8 percent; 198 to 202 without mouse, after PR 189), so G2 is 43.8; processes 313 to 314 of 662.** `block-reviews` takes
  the block name (own links file and round per batch; test added). Reviews round on batch 2's 9 short cells: 3 gained
  (epithelioid macrophage, tissue-resident macrophage, dural macrophage). Batch 3 pinned 7 of the 19 unpinned group-C
  cells; 3 gained (CNS macrophage, Vgamma1.1+ Vdelta6.3+ thymocyte, uterine resident macrophage); 12 have no candidate
  D9 allows. Haiku sound, Opus kept: reviews 16 to 7, markers 10 to 4, functions 13 to 12; the lead rejected 3 more
  (CNS macrophage: a hedge, a quote about microglia, a transcript profile). `candidate-reviews --check` is stale since
  G2.18d batch 1 added candidate rows (frozen G2.17h input, untested; left alone).
- 2026-12-16 pull request 192 (G3.12h sickle cell disease and hemophilia A genes and treatments, Opus 5.5): **both
  lowest shares leave 0 percent. Sickle cell: genes 0 to 1 of 1, treatments 0 to 7 of 7; lowest 0 to 39.3 percent (now
  symptoms, 11 of 28). Hemophilia A: genes 0 to 1 of 1, treatments 0 to 17 of 19; lowest 0 to 8.3 percent (now
  symptoms, 2 of 24).** One G3.8/G3.12e join link per checklist gene and treatment, joining it to the step it acts on
  (HBB/F8 on step 1; drugs by mechanism). `claude` CLI direct, Opus searcher/extractor, Haiku checker, Opus recheck of
  every sound quote. Sickle cell: 8 of 8 links joined, Opus kept all 39 Haiku-sound quotes. Hemophilia A: 18 of 20
  links joined (Opus kept 69 of 71); octocog alfa (no Haiku-sound quote in 24 papers) and eptacog beta (Opus turned
  its one quote down) stay unjoined, both reachable with a wider search (G3.12h-b in Ready). `uv run pytest` 475
  passed; `lake build` clean. `docs/g3-joins.md`, "G3.12h".

- 2026-12-16 pull request 191 (G3.8s RA, the 10 moderate/one-lab genes, Opus 5.5): **genes 36 to 41 of 72
  (50.0 to 56.9 percent); RA's lowest share moves from 50.0 (genes) to 52.8 percent (symptoms, 19 of 36).** The 10
  genes G3.8r left on its ceiling list, hand-placed on a step by their reported mechanism, one decision row each,
  searched by the claude-CLI route (Opus queries + extraction to 48 papers, Haiku checker, Opus recheck of all 47
  matched quotes, lead D5 audit). 5 join: TAGAP, UBASH3A, PLCL2, TNFSF15, LBH. 5 short: BLK (1 for, 2 against of the
  opposite sign), CD226, CCL21 (1 paper each), NCF2 (2 quotes, one paper), CLNK (none). TAGAP joins but is contested
  (2 Th17/EAE+RA vs 2 gut papers where it restrains Th17); LBH and PLCL2 rest on one lab's primary plus a review.
  Realised gene ceiling ~41 of 72. Next step G3.8s-next in Ready (NCF2/CD226 more papers; BLK's sign). `docs/g3-joins.md`, "G3.8s".

- 2026-12-16 pull request 189 (G2.18c lineage phrase search, Opus 5.5): **cells share 243 to 246 of 576 (42.2 to 42.7
  percent; 196 to 198 without mouse); G2 moves with it.** Exact-phrase search of Europe PMC open-access full texts
  found definition sentences for 3 of the 7 broad groupings with a marker but no lineage paper: T cell ("T cells are a
  type of lymphocyte", 4 papers), mature B cell ("mature B cells act as ... professional antigen-presenting cells"),
  memory T cell ("mature T cells are divided into naive cells, effector cells, memory T cells ..."). The landing audit
  rejected mononuclear phagocyte's quote (the mononuclear phagocyte system "a family of phagocytic mononuclear
  leukocytes" names the system and restates the cell's name).
  `cell_quotes.py lineage` now seeds `candidate-lineage`'s cells too. Haiku marked 7 of 8 sound, Opus kept all 7, the audit 6.
  Mononuclear phagocyte, myeloid leukocyte, immature T cell and immature alpha-beta T cell are only name-entailed (Blocked on Dan).

- 2026-12-16 pull request 187 (G2.18d reviews round and batch 2, Opus 5.5): **cells share 231 to 243 of 576 (40.1 to
  42.2 percent; 188 to 196 without mouse).** Reviews round (`block-reviews`: batch 1's 12 unconfirmed statements on
  its 8 short cells, unseeded, reviews only, 48 papers): 4 gained (stem cell memory CD4 and CD8 T cells, lung resident
  memory CD8 T cell, border associated macrophage). Batch 2 pinned 21 markers and 18 functions on 17 more group-C
  cells; 8 gained (connective tissue type mast cell, mononuclear osteoclast, ILC1, germinal center T cell, lung
  parenchyma resident eosinophil, lung migratory dendritic cell, pancreatic islet macrophage, melanophage). Haiku
  sound, Opus kept: reviews 44 to 30, batch 2 markers 39 to 22, functions 40 to 36; the lead rejected 5 more (2 CD14
  quotes about Hofbauer cells, 1 hedged "may trigger", 1 Ki-67 "low expression", 1 on mature neutrophils in general).
  D9 refused no row in code. The `claude` CLI works again, so no call went through `--pending`.

- 2026-12-16 pull request 188 (G3.10h RA, the 4 symptoms one paper short, Opus 5.5): **symptoms 17 to 19 of 36
  (47.2 to 52.8 percent), so genes (50.0) are now RA's lowest share.** Joint swelling and limited mobility joined by seeding
  papers another link's search found. Second steps for nodules (immune complexes) and raised ESR (immunoglobulins) each
  found 2 papers, but the landing review (Opus) turned down 1 of each (nodules inside bone; "determined by" with no
  direction), so both stay 1 short (G3.10i). IL-6 again for ESR and cytokines to swelling found nothing. `docs/g3-joins.md`, "G3.10h".
- 2026-12-16 pull request 185 (G3.10e RA Felty infections, Opus 5.5): **symptoms 13 to 17 of 36 (36.1 to 47.2 percent);
  RA's lowest share 36.1 to 47.2, still symptoms.** The 8 Felty infections follow from the low neutrophil count (a joined
  symptom), not a step, so each is a symptom-to-symptom link *neutropenia raises <infection>* chained onto
  `join_bCells_neutropenia` by `viaPhenotype` (as G3.13 chains Parkinson's signs). All-Opus pending route (CLI login still
  expired). 4 join (recurrent infections 7 papers, immunodeficiency 4, recurrent respiratory infections 3, sinusitis 2);
  recurrent pneumonia and chronic otitis media 1 paper short; rhinitis and recurrent pharyngitis none. Lead D5 audit turned
  down 2 (pharyngitis gingival-ulceration quote; a sinusitis odds-ratio association). The 3 unjoined symptoms that are a
  step or the disease itself need a mapping-row rule: question under Blocked on Dan. Next step G3.10e-next in Ready.
  `docs/g3-joins.md`, "G3.10e".

- 2026-12-16 pull request 186 (G3.13j Parkinson's, the 5 symptom links G3.13i placed that found nothing, Opus 4.8): **no change:
  symptoms stay 33 of 58 (56.9 percent), Parkinson's lowest share.** Each link read to 48+ papers (gait imbalance 49,
  focal dystonia 49, global brain atrophy 50, cortical atrophy 48, chronic constipation 55), Opus searcher/extractor/
  checker, every found quote read by hand against D5; none reached the 2-paper bar. Cortical atrophy gained its first
  sound paper (the cross-link 41484352, CSF alpha-synuclein aggregation and cortical thinning) and now sits at 1 of 2.
  The chronic constipation meaning was tightened (cut "lasting months or years before the motor signs"; precedes motor
  signs = early onset, not chronic) in script and JSON. Model calls: the 19 checks answered by the orchestrator in the
  main thread ("opus (orchestrator, main thread)"), the 36 extractions by Opus subagents in batches of 3
  ("opus (agent)"). `docs/g3-joins.md`, "G3.13j".

- 2026-12-16 pull request 183 (G2.19a, b processes from other libraries and other GO codes, Opus 5.5): **processes
  258 to 311 of 662 (39.0 to 47.0 percent); G2 39.0 to 40.1, set by cells again.** G2.19a: the cells, Reactome and
  GO-CAM importers write the processes they state in one table shape (`*_processes.tsv`), and `import_go.py` counts a
  row with a paper and a human or unstated species: 290 (20 by their own papers, 12 by a CL axiom with its cell's
  definition paper; 12 mouse-context ones beside). G2.19b: human lines under NAS, TAS, ISS and IC citing a paper (1,434
  lines, PAINT left out) join the GO statements, kind and ECO kept; 377 gene products with no experiment get their own
  module, so the genes list stays experimental; 290 with experimental lines only, printed beside. No Decided rule
  bars non-experimental evidence. `import_go.py --gaps` reproduces the route study's nine groups exactly. IEI
  regenerated, unchanged at 466 of 559.
- 2026-12-16 pull request 184 (G3.17t Parkinson's VPS13C and GAK, Opus 5.5): **genes 26 to 27 of 39 (66.7 to 69.2 percent);
  lowest share unchanged at symptoms 56.9 percent.** G3.5 route (Opus extraction, Haiku checker, Opus recheck of all
  28 quotes). VPS13C joins at 3 papers (40211074 VPS13C-KO cells: defective, leaky lysosomes and lower acidification;
  37001140; 42393076 kept). GAK stays short after 45 papers: no quote says changing GAK changes the synaptic vesicle
  cycle (knockout papers show general clathrin-mediated endocytosis loss; the synaptic defect is auxilin's). Next:
  decide step 28 or drop GAK. `docs/g3-joins.md`, "G3.17t".

- 2026-12-16 (G2.19 processes share route, Fable 5.2; doc only): **imports and rules can take processes from 39 to
  about 75 percent; 90 is unlikely.** The share counts only human experimental GO lines on the exact term. Of the 404
  missing: 32 are already stated in Lean by the cells, Reactome or GO-CAM libraries, 21 have a human line with a paper
  under another code, 67 follow from a narrower stated process, 89 have only a mouse experiment, 10 another
  vertebrate's, 29 are not human (fly, plant, bird), 21 have only a regulator stated, and 135 have no annotation in
  any of 20 species. Reactome's pathways give 4, GO-CAM 1. Tasks G2.19a to f in Ready, three questions under Blocked
  on Dan. `docs/g2-processes-route.md`.
- 2026-12-14 pull request 177 (G1.13s is_a closure rebuilt on the pinned releases, Opus 5.5): **A-level curies in the
  closure 459 to 652 of 702** (3 more retired; 47 have no imported source). Used curies 1,534 (program 01) to 17,600;
  closure 3,588 to 13,532 terms, 4,897 to 19,477 edges, split into 16 subtree definitions so Lean compiles it. Same
  releases (GO 2026-07-26 from a cached copy; old inputs reproduce the old files exactly); 735 NCBITaxon terms come from
  OLS4's 2026-11-09, as the version line now says. **G1 98.0 to 96.7 percent (295 to 291 of 301)**: 15 rows re-judged
  one call per subagent; 3.4.2-7 and 3.8.4.3-2 lose a fact to ontology labels (G1.13t), 3.3.4.1-7 and 3.4.2-2 to fresh
  draws (G1.13u). A batched first pass gave different verdicts on 3 rows. Nine stress and example files pinned terms
  as absent that their own literals now bring in; pins updated, and program 01b's D08 (icefish haemoglobin) got worse
  as its E17 predicted (01b-r). `docs/g1-judge.md`, "G1.13s".
- 2026-12-14 pull request 181 (G3.8r RA unjoined genes, Opus 5.5): **genes 25 to 36 of 72 (34.7 to 50.0 percent); RA's lowest
  share 34.7 to 36.1, now symptoms.** Tabled why each of the 47 is short; SIGNOR has no RA pathway but its NF-kB and
  Crohn's pathways name TNFRSF1A, CD40 and IFNGR2. Hand-placed 9 genes (TNFRSF1A, CD40, NFKBIE, TNIP1 on NF-kB; IFNGR2,
  IFNAR2, SH2B3 on JAK/STAT; IL2RA, BCL2L11 on the autoimmune response), all Opus: all 9 join. G3.8m's Opus recheck of
  61 old quotes (Haiku 6 sound, Opus 40) joins IL23R and PADI2; the lead turned down 17 (CCR6 recruitment, PADI2
  outside a mucosa). Ceiling about 49 of 72 under D12. `docs/g3-joins.md`, "G3.8r".
- 2026-12-14 pull request 182 (G3.13i Parkinson's unlinked symptoms, Opus 5.5): **symptoms 30 to 33 of 58;
  Parkinson's lowest share 51.7 to 56.9 percent (symptoms still the lowest).** Of the 20 symptoms with no link, 9 are
  reachable by a step; 8 got links. Spastic/hyperactive bladder, postural tremor and neuronal loss in the CNS join
  (the first and last on papers earlier searches had quoted, read as seeds). Chronic constipation's 2 Opus-sound
  quotes say early onset, not chronic (rejected, D5). 5 still short (G3.13j); neuronal loss's narrower quotes (G3.13k).
- 2026-12-14 pull request 178 (G3.13g Parkinson's symptoms, Opus 5.5): **symptoms 27 to 30 of 58; Parkinson's lowest
  share 46.6 to 51.7 percent (symptoms are the lowest).** Dystonia, monotonic speech and visual hallucination join.
  Two quotes read for other links named these symptoms (41682687 monopitch; 42477717 visual hallucinations), then a
  fresh all-Opus search on the 10 others. Visual hallucination is contested (a review says Lewy density fails to
  correlate). Decided: "motor symptoms" levodopa improves is not dopa-responsive parkinsonism; nigral gliosis needs a
  named inflammatory signal, or it restates neuroinflammation. 8 still short (G3.13h).
- 2026-12-14 pull request 180 (G2.18b batch 2, Opus 5.5): **cells share 217 to 231 of 576 (37.7 to 40.1 percent;
  179 to 188 without mouse); G2 37.7 to 39.0 percent, now set by processes.** Pinned 35 candidate markers on 20 more
  group-B cells (own block, own round `immune_cells-markers-g2.18b2`) and reread the 7 searched-before cells to 48
  papers. Gained: multinucleated giant cell, mature NK cell, tonsillar and choroid plexus macrophages, thymocyte,
  effector T cell, dendritic epidermal T cell, type II NK T cell, Be1 and Be2 cells, large pre-B-II cell, mature
  microglial cell, intestinal intraepithelial lymphocyte, cycling CD4 T cell. Haiku called 45 new quotes sound, Opus
  kept 36, the lead rejected 3 (2 on basophils in general; 1 refused by D9 against G2.18d's new row). All model
  calls answered by subagents (`--pending`).
- 2026-12-14 pull request 179 (G2.18d batch 1, Opus 5.5): **cells share 207 to 217 of 576 (35.9 to 37.7 percent;
  172 to 179 without mouse).** Pinned a candidate marker and function on 18 group-C tissue cells from their
  open-access definition papers; 10 gained both (Hofbauer, lung interstitial and lipid-associated macrophages,
  decidual macrophage, monocyte-derived Kupffer cell, lung resident memory CD4 T cell, preplasmablast, age-associated
  B cell, liver-resident and uterine NK cells). Markers: Haiku 48 sound, Opus kept 32; functions: Haiku 31, Opus 23;
  the lead rejected 4 (2 child stand-ins, 1 parent stand-in under D9, 1 comparison). D9 refused no row in code.
  All model calls answered by subagents (`--pending`).
- 2026-12-14 pull request 175 (G2.18b batch 1, Opus 5.5): **cells share 191 to 207 of 576 (33.2 to 35.9 percent;
  159 to 172 without mouse).** Pinned 26 candidate markers on 22 more group-B cells from CL definitions and reviews;
  searched those and Tr1 (123 quotes, Haiku called 64 sound, Opus kept 51, the lead rejected 1). Gained: Tr1, M1
  macrophage, T-helper 22, the three ILC groups, type I NK T, intraepithelial lymphocyte, double negative Treg,
  migratory DC and 6 cycling cells. D9 refused 7 rows (helper T cell's CD4, mucosal mast cell's tryptase, ILC2's ST2,
  ILC3's KIT and AHR, mature NK's NKG2D and NKG2A).
- 2026-12-14 PR 176 (G3.17s Parkinson's unjoined genes, Opus 5.5): **genes 18 to 26 of 39 (46.2 to 66.7 percent);
  lowest share 46.2 to 46.6, now symptoms.** Tabled why each of the 21 is short; no import places the 15 unplaced
  genes. Searched 9 genes to 48 papers each (Haiku), Opus checked all 108 quotes: LRRK2, FBXO7, MAPT join, and 5 hand-placed
  genes (NR4A2, TMEM175, CTSB, ITPKB, CD38). VPS13C stays at 1 paper; GAK's neuron paper is synapse formation. Ceiling
  about 28 of 39 under D12. `docs/g3-joins.md`, "G3.17s".
- 2026-12-14 pull request 174 (G2.18c broad groupings, Opus 5.5): **cells share unchanged at 191 of 576; 7 of 12
  broad groupings gained a quoted marker (cells with all three, paper aside, 210 to 217), none a lineage quote.**
  New `cell_quotes.py candidate-lineage`, a reviews-only is_a round. Markers: Haiku called 18 sound, Opus kept 17.
  Lineage: Opus kept 1 of 4, and the lead rejected it as a name-entailed is_a (G2.16f). D9 refused CD3, IgD and
  CD45RO. Every model call was answered by subagents (`--pending`).
- 2026-12-14 main (G3.15w Gaucher disease, Opus 5.5): **no Gaucher join rests only on other-disease quotes; symptoms
  stay 10 of 147 (6.8 percent) under the strict rule.** Read the 7 unread quotes into `other_disease_reads.tsv`: 4
  general, 3 other (mucopolysaccharidoses, sarcoidosis, chronic liver disease); 0 unread left in any small disease.
  The strict rule now removes 10 small-disease joins (alpha-mannosidosis 9, Friedreich ataxia 1). Also surveyed
  G3.15x option (b): 24 checklist terms gained over 10 diseases, 8 of them broad groupings (see Blocked on Dan).
  `docs/g3-joins.md`, "G3.15w" and "G3.15x survey".

- 2026-12-14 pull request 173 (G3.15n achondroplasia, Opus 5.5): **achondroplasia lowest share 22.2 to 28.6 percent
  (symptoms 14 to 18 of 63).** 8 hand links where a step fits (9 modelled symptoms had none), then an Opus extractor
  and checker on 12 symptom links (`--keep-earlier`, 24 papers more, 62 pending calls). Macrocephaly, frontal bossing,
  thoracolumbar kyphosis and anteverted nares join from impaired endochondral ossification; the D5 read kept all 6 new
  sound quotes, none about another disease. `symptom_seed_papers.py` now seeds hand links (35 papers on 12 links, 0
  before). `docs/g3-joins.md`, "G3.15n". Next G3.15y.
- 2026-12-14 pull request 172 (G3.15o adrenoleukodystrophy, Opus 5.5): **adrenoleukodystrophy lowest share
  unchanged at 2.2 percent (symptoms 2 of 92, steps 3 of 10); links at the bar 17 to 19.** Opus on all 155 quotes
  calls 29 of Haiku's 111 turn-downs sound; the D5 audit kept all 10 new symptom quotes. A new chain reaches spastic
  paraplegia on a term the checklist lacks (G3.15x: mapping it gives 4 of 92). No joined symptom rests only on quotes
  about another disease (1 of 2 before). `docs/g3-joins.md`, "G3.15o: adrenoleukodystrophy".
- 2026-12-14 pull request 171 (G3.15o Fabry disease, with G3.15r, Opus 5.5): **Fabry disease lowest share 23.9 to 25.4
  percent (symptoms 16 to 17 of 67; steps 15 of 18 as before).** Opus on all 300 quotes calls 80 of Haiku's 187
  turn-downs sound; nausea and vomiting joins (G3.15r); the D5 read kept 20 of 26 new symptom and readout quotes
  (cataract's one quote rejected as a list). No Fabry join rests on another disease. `docs/g3-joins.md`, "G3.15o".
- 2026-12-14 pull request 169 (G2.18a candidate markers, Opus 5.5): **cells share 189 to 191 of 576 (32.8 to 33.2
  percent; 157 to 159 without mouse); marker-route ceiling 379 to 382, and now open to any cell pinned.**
  `cell_marker_candidates.tsv` + `cell_quotes.py marker-candidates`; `import_cl` states a quoted candidate as
  `expresses` and refuses a parent's or child's marker by gene (D9, tested) unless the cell's CL definition names it.
  Plasmacytoid dendritic cell (CD123) and M2 macrophage (arginase-1) gained a marker: 22 quotes, 12 Haiku-sound, 11
  kept by Opus. D9 refused group 3 ILC's RORC (a HuBMAP marker of its human child). Tr1 pinned, not searched (G2.18b).
- 2026-12-14 pull request 170 (G3.15o Friedreich ataxia, Opus 5.5): **Friedreich ataxia lowest share 5.3 to 7.0 percent
  (symptoms 3 to 4 of 57; steps 5 to 6 of 9).** Opus on all 108 quotes calls 11 of Haiku's 71 turn-downs sound;
  hypertrophic cardiomyopathy joins; the D5 audit kept 3 of 5 new symptom quotes (ataxia and scoliosis rejected).
  Optic atrophy still rests only on LHON and dominant optic atrophy sentences (G3.15s). `docs/g3-joins.md`, "G3.15o".
- 2026-12-14 pull request 167 (G3.15o Gaucher disease, Opus 5.5): **Gaucher disease lowest share 4.8 to 6.8 percent
  (symptoms 7 to 10 of 147; steps 13 to 16 of 21).** Opus on all 206 quotes calls 51 of Haiku's 151 turn-downs sound;
  seizure, global developmental delay and dysphagia join; the D5 audit kept 22 of 24 new symptom quotes. No joined
  symptom rests only on quotes about another disease (G3.15s). Fixed `skeleton_chains.py` dropping a step whose only
  run to a symptom is shorter than another from the same root; Fabry steps 14 to 15 of 18. `docs/g3-joins.md`, "G3.15o".
- 2026-12-14 pull request 168 (G3.15u, Opus 5.5): **0 of alpha-mannosidosis's 9 other-disease joins gained a
  sentence about the disease itself.** The 9 links rerun with every query limited to alpha-mannosidosis papers: 221
  papers, 11 new quotes, Opus 0 sound; 7 are feature lists that name the sign, not its cause. Symptoms share
  unchanged: 18 of 92 (19.6 percent) before and after under the current D5 rule, 9 of 92 (9.8 percent) before and
  after under the proposed one. New `link_evidence.py --search-anyway`. `docs/g3-joins.md` "G3.15u". Next G3.15v.
- 2026-12-14 (G2.18 cells share route, Fable 5.2; doc only): **90 percent of the 576 cells is out of reach under
  any rule change on the table; the 576 list is the binding rule.** The 387 missing cells split: 100 lack only a
  function, 48 only a marker, 54 marker and function, 9 only a lineage paper, 20 a marker and a paper, 75 are mouse
  sorting gates with no function or paper, 81 have a name only. Hard ceiling in code 379 (markers must be a CL axiom
  or HuBMAP row; 197 cells have neither); no papers needed gives 208; full inheritance plus name lineage gives 493.
  Sources tested: CL's unused relations (no markers; place or state on 97 cells), Cell Taxonomy (58 of 197 covered,
  but 4 of 24 sampled cells had the marker in the cited abstract; academic-use licence), CELLxGENE (191 of our cells
  are human-observed; 217 with HuBMAP). Realistic end near 255 cells (44 percent) for about 25 agent-hours. Two
  questions for Dan (list; place or state as marker) and tasks G2.18a to g. `docs/g2-cells-route.md`.
- 2026-12-14 pull request 166, open (G3.15s, Opus 5.5): **11 of the 92 small-disease symptom joins rest only on
  sentences about another disease; 9 are alpha-mannosidosis's.** 186 quotes on the last link into a joined symptom:
  116 about the disease itself, 41 general, 29 about other diseases (71 read by Opus, the rest by text). Strict D5
  would give alpha-mannosidosis 18 to 9 of 92 (19.6 to 9.8 percent), adrenoleukodystrophy 2 to 1, Friedreich ataxia
  3 to 2; atypical HUS unchanged. Proposed D5 line under Blocked on Dan; next G3.15u.
  `scripts/diseases/other_disease_quotes.py`, `docs/g3-joins.md` "G3.15s".
- 2026-12-14 pull request 165 (G2.17e batch 7, Opus 5.5 with Haiku subagents): **cells share 188 to 189 of 576 (32.6
  to 32.8 percent; 156 to 157 without mouse evidence); G2 moves with it.** 16 unpinned cells pinned (33 GO processes);
  Bm4 B cell gains isotype switching (2 human tonsil papers, both kept by Opus); the 15 others found no sound quote in
  either round (97 extraction calls, 3.6 MB). Called the 24 CD38/B220/CD24 B-cell splits not worth pinning (0 hits by
  name; their one paper is CL's own); the fraction E phrase search found nothing; no import removes the hand work.
- 2026-12-14 pull request 164 (G3.15t cited-annotation seeds, Opus 5.5): **HPO or Orphanet cite a paper for
  43 of 74 unjoined alpha-mannosidosis symptoms, 36 of 49 achondroplasia, 99 of 140 Gaucher, 43 of 51 Fabry**, from
  only 45 distinct papers (Orphanet product 4 cites per disorder, not per symptom; HPO's per-pair papers cover 4, 19,
  27 and 5). Seeded 46 alpha-mannosidosis links and 5 achondroplasia links; 9 of achondroplasia's 14 modelled
  unjoined symptoms have no link. `scripts/diseases/symptom_seed_papers.py`, `docs/g3-joins.md` "G3.15t".
- 2026-12-14 pull request 162 (G3.15p alpha-mannosidosis, Opus 5.5): **alpha-mannosidosis symptoms 16 to 18 of 92,
  lowest share 17.4 to 19.6 percent.** G3.15c's route, no search: 16 placed links, 10 read against 23 earlier quoted
  papers; 8 quotes, Haiku 2 sound, Opus 5, all 5 kept after the D5 audit. Frontal bossing and thoracolumbar kyphosis
  join from the skeletal step, on quotes from other skeletal diseases; neurological placements found no causal
  sentence. G3.4d unchanged; G3.15j unchanged (new chains also start at the skeletal grouping); G3.15k now 74.
  `docs/g3-joins.md`, "G3.15p".
- 2026-12-14 pull request 161 (G3.15m achondroplasia trunk and turn-downs, Opus 5.5): **achondroplasia lowest share
  12.7 to 22.2 percent** (symptoms 8 to 14 of 63; steps 5 to 9 of 11). Opus on all 146 quotes found 28 of Haiku's 96
  turn-downs sound; an Opus rerun joins chondrocyte dysregulation to impaired ossification (4 papers), so the FGFR3
  trunk reaches the symptoms; 4 hand links from impaired ossification join rhizomelia, limb undergrowth, trident hand
  and brachydactyly. Fixed `--keep-earlier` checking seed full-text quotes before the full text loaded.
- 2026-12-14 pull request 159 (G1.13r, p, Opus 5.5): **G1 97.7 to 98.0 percent (294 to 295 of 301); 3.6.2.1-1
  whole again.** F1 reworded to the somatic motor neurone and one true claim added for it (impulses start in the CNS);
  3 of 3 Haiku draws find all 8 facts, Opus agrees, controls clean. No imported ontology has a general actin class
  (PRO 73.1 puts each actin gene under protein), so the textbook's 3 `PR:P68133` claims now use the A-level's
  `BLN:actin` through `data/textbook/r2_regrounds.tsv`; read-backs unchanged, no row moved. Closure gap found (G1.13s).
  `docs/g1-judge.md`.
- 2026-12-14 pull request 158 (G3.15c, Fable 5.2 with Opus and Haiku subagents): **Fabry disease symptoms 12 to
  16 of 67 (17.9 to 23.9 percent), its lowest share, with no new search.** Step out: across the 8 small diseases
  DisMech leaves out 456 of 656 checklist symptoms; HPO's is_a hierarchy places 98 under an existing step, anatomy
  (HPO's UBERON definitions against DisMech step locations) 44, either 120; 336 have no import route (Blocked on
  Dan); HPO's cited papers are 38 in all, too few to seed a search; MONDO holds no symptom. A placement is a
  candidate link, never a join: each still needs its own quote naming the symptom (D5). New
  `scripts/diseases/symptom_placement.py` (`measure`, `links`), `link_evidence.py --max-papers 0` (seed papers only)
  and `skeleton_chains.py` with a second links file. Fabry: 30 placed links for 20 symptoms, 21 seeded from 39
  papers the earlier search had quoted; 22 quotes; Haiku 1 sound, Opus 7, 5 kept after a D5 audit (2 name a parent
  or a narrower term). Joined: renal insufficiency, nausea, vomiting, paresthesia. Next: G3.15p, q, r.
- 2026-12-14 pull request 155 (G3.15b achondroplasia with its joins, Opus 5.5): **achondroplasia lowest share 0 to
  12.7 percent** (symptoms 0 to 8 of 63 now set it; gene 0 to 1 of 1, treatment 0 to 1 of 1, steps 0 to 5 of 11). 38
  hand meanings (6 compound steps by either part, D5 on symptoms); signs all right. 749 papers, 146 quotes; Haiku 50
  sound, Opus kept 38 on 18 links (37 on 17 after a hand rejection in review). Skull-base and spinal branches join foramen magnum stenosis, sleep apnoea, middle ear
  dysfunction, otitis media, hydrocephalus, midface retrusion, bowed legs and spinal stenosis; the growth trunk reaches
  no symptom (G3.15m). FGFR3 on step 2 by curated GO (1 paper); vosoritide on step 11, CNP-NPR2 (4 papers). Step 11
  has no DisMech link. `docs/g3-joins.md`, "G3.15b: achondroplasia".
- 2026-12-14 pull request 160 (G2.17e batch 6 step 1, Opus 5.5 with Haiku subagents): **cells share 185 to 188 of 576
  (32.1 to 32.6 percent; 154 to 156 without mouse evidence); G2 moves with it.** Review search on the 17 statements
  batch 5 missed: 69 extraction calls (2.7 MB) in 14 size-packed Haiku batches, 8 new Haiku-sound quotes, Opus kept 4:
  Bm3-delta B cell (somatic hypermutation, human), fraction D precursor B cell (light-chain V(D)J recombination, mouse),
  DN2b thymocyte (TCR rearrangement, 2 reviews). Fraction E's 4 quotes rejected as its parent. 93 cells remain.
- 2026-12-14 pull request 163 (G3.16d Parkinson's, Opus reread, Opus 4.8; review fixes Opus 5.5): **steps 21 to 35 of 38 (92.1 percent),
  symptoms 25 to 27 of 58** (hallucinations, dysphagia). Parkinson's lowest share 43.1 to 46.2 percent, now genes
  (18 of 39), just below symptoms (27 of 58). All 15 zero-paper step links reached the 2-paper bar once their
  one-line meanings were rewritten to name the ends and measure and Opus reread 24 then 48 papers, rechecking every
  found quote (91 of 164 Opus-sound); step 36 (intermediolateral neuron loss, a separate link feeding an
  already-covered step) stays short. Also resolves G3.16g (every found quote rechecked, turn-downs included). Review:
  `link_evidence.py` now keeps a paper's sound dissent beside its support (one quote per paper and polarity), so
  LRRK2 autophagy, intestinal tight junction and entacapone go from established to unsupported (Parkinson's 62
  established, 47 unsupported); the Slc10a4 quote (a transporter deletion, not raphe neuron loss) is rejected, the
  raphe-to-anxiety link keeps 5 papers. Coverage unchanged. `docs/g3-joins.md`, "G3.16d".
- 2026-12-14 pull request 156 (G3.15g Gaucher enzyme replacement, Opus 5.5): **Gaucher treatments 2 to 4 of 5**
  (imiglucerase, velaglucerase alfa join; taliglucerase alfa still 0, G3.15l); lowest share stays 4.8 percent
  (symptoms). The meanings now accept the drug restoring glucocerebrosidase activity or lowering glucosylceramide,
  lyso-Gb1 or Gaucher cell storage (as G3.15h); Opus rechecked all 26 found quotes; 2 hand rejections keep one rule
  for and against.
- 2026-12-13 pull request 153 (G3.15h, Opus 5.5): **Fabry disease lowest share 0 to 17.9 percent, now set by
  symptoms (12 of 67).** GLA and all 4 drugs join on step 1 (alpha-galactosidase A deficiency): GLA 4 papers, migalastat
  8, agalsidase alfa 2, beta 2, pegunigalsidase alfa 1; none against. Enzyme replacement meanings accepted Gb3 or
  lyso-Gb3 falling on the drug, which carried all three (product statements still turned down, as Gaucher's G3.15g).
  Opus rechecked all 32 found quotes and kept 19 (Haiku 14). One hand rejection kept one rule for and against (a single
  patient's course); review fixed 3 study types and rejected a GLA quote that never names GLA. `docs/g3-joins.md`,
  "G3.15h".
- 2026-12-13 pull request 157 (G2.16f, Opus 5.5 with Haiku subagents): **cells share 183 to 185 of 576 (31.8 to 32.1
  percent; 152 to 154 without mouse evidence); G2 moves with it.** Leukocyte ("White blood cells, also called
  leukocytes, are hematopoietic cells", "leukocytes are nucleated cells", "specialized motile cells"; 3 papers) and
  regulatory T cell ("Tregs are a subset of mature T cells"; 3 counted, 2 chicken left out) join. Step-out: open review
  queries never found such sentences, so exact-phrase search of Europe PMC open-access full texts found them (20 seed
  papers for 7 cells, `cell_lineage_seeds.tsv`; new `cell_quotes.py lineage`, round `g2.16f`). Haiku marked 10 of 31
  sound; the Opus audit kept 9 (precursor B cell's pro-B and pre-B quote rejected, as in G2.16d). Haiku turned down B
  cell's and CD4-positive helper T cell's subset sentences because the parent's qualifier is only in the cell's name:
  a question for Dan (Blocked). No swapped answers held back. 19 of the 21 cells remain.
- 2026-12-13 pull request 154 (G3.15i alpha-mannosidosis joins, Opus 5.5): **alpha-mannosidosis lowest share 0 to
  17.4 percent** (gene 0 to 1 of 1, treatment 0 to 1 of 1; symptoms 16 of 92 now set it). MAN2B1 raises step 2
  (glycoprotein breakdown; curated GO) on 2 papers; velmanase alfa lowers step 1 (the enzyme deficiency) on 3 papers.
  The ERT meaning asked for uptake, lysosomal delivery or oligosaccharide clearance, not a product description, and 3 of
  12 papers gave one. Opus rechecked all 8 quotes: kept 5, flipped one Haiku pass and one Haiku turn-down. No refutation.
- 2026-12-13 pull request 152 (G3.15b alpha-mannosidosis, Opus 5.5): **alpha-mannosidosis steps 0 to 5 of 5,
  symptoms 0 to 16 of 92 (17.4 percent); lowest share stays 0** (gene 0 of 1, treatment 0 of 1: G3.15i). All 77
  meanings hand-written (3 grouping steps by either part, no feature lists, D5 on symptoms). 110 quotes from 60
  papers; Haiku 24 sound on 17 links, Opus rechecked all 110 and kept 43 on 23 links (21 of Haiku's turn-downs),
  lead turned down 1; no refutation. 12 of 16 joined symptoms rest only on other diseases (mostly MPS); 7 of 42
  quotes hedge, no link on hedged quotes alone. Storage to the 3 groupings unsupported (G3.15j).
- 2026-12-13 pull request 151 (G3.15b Fabry, Opus 5.5): **Fabry disease symptoms 0 to 12 of 67 (17.9 percent), steps
  0 to 14 of 18 (77.8 percent); lowest share stays 0** (gene 0 of 1, treatments 0 of 4: G3.15h). Before the search
  the peripheral storage step was made local (it was GO's sweat secretion, so symptom links read "sweat secretion
  lowers pain") and all 52 meanings hand-written (10 pair-named steps by either part, D5 on 26 symptom links).
  300 quotes from 127 papers; Haiku 108 sound, Opus kept 96 and 1 refutation (nephrotic syndrome, 1 for and 1 against);
  34 of 52 links stated. 5 links rest on hedged quotes alone (2 of them checklist symptoms: TIA, abdominal pain).
  `docs/g3-joins.md`, "G3.15b: Fabry disease".
- 2026-12-13 pull request 149 (G3.17q, Opus 5.5): **Parkinson's genes 16 to 18 of 39 (41.0 to 46.2 percent);
  lowest share 41.0 to 43.1 percent (symptoms lowest again).** No import settles a gene (Reactome: GAK unsigned in
  uncoating; GO-CAM: one RAB29 model, upstream of LRRK2). Decision rows: GPNMB signed lowers MAPK (GO's raises is
  IEA and TAS); RAB29 moved by hand to the autophagy-lysosome step (its GO step 5 paper is mitochondrial fission);
  HIP1R dropped (one 293T apoptosis paper); GAK seeded with 3 knockout papers. Haiku search to 48 papers, Opus
  checked all 29 quotes. RAB29 joins (2 papers, kidney and cells). GPNMB joins but is contested: 3 papers for
  lowers, 6 against (mostly cancer lines; the two brain studies disagree), and "raises" would also pass the bar.
  GAK 0. `docs/g3-joins.md`, "G3.17q".
- 2026-12-13 pull request (G2.17e batch 5, Opus 5.5 with Haiku subagents): **cells share 175 to 183 of 576 (30.4 to 31.8
  percent; 147 to 152 without mouse evidence); G2 moves with it.** Review search on the 51 queued statements: 8 new
  Haiku-sound quotes, all rejected by the Opus audit as parent or sibling stand-ins (0 cells). 25 new cells pinned
  (48 GO processes): Opus kept 25 of 30 Haiku-sound quotes, and 8 cells gain a function (immature B cell, T1 and T2 B
  cell, pre-BCR-positive large pre-B-II cell, pre-B-II cell, late pro-B cell, fraction B/C pro-B cell, DN2a thymocyte).
  6 answers held back by `model_calls fill` (5 swapped, 1 off-list object) were re-answered. `link_evidence.py` now retries a Europe PMC body
  cut off mid-read, which had crashed two runs. 96 cells remain (68 statements queued for reviews).
- 2026-12-13 pull request 147 (G3.13f, Opus 5.5): **Parkinson's symptoms 21 to 25 of 58 (36.2 to 43.1 percent):
  dementia (3; its 2 quotes against, Lewy pathology without dementia, rejected in review), micrographia (3), weak voice (3), urinary urgency (2) join;** Parkinson's
  lowest share 36.2 to 41.0 percent (genes lowest again). No search. Opus read all 104 found quotes on the 17 short
  links (Haiku 12 sound, Opus 38). By hand, one rule for and against: the quote must name the symptom. 10 papers
  rejected (12 after review), among them pill-rolling tremor's only quote against ("resting tremor"), so that link and its 16 chains are
  gone. 2 of the 4 joins rest on hedged quotes (micrographia, urinary urgency). `docs/g3-joins.md`, "G3.13f".
- 2026-12-13 pull request 148 (G1.13n, o, Opus 5.5): **facts and claims stronger than the biology; G1 97.0 to 97.7
  percent (292 to 294 of 301).** Nine pinned facts reworded to what is true; 3.1.4.2-4, 3.6.1.2-1, 3.6.4.3-3 and 3.8.4.3-2
  whole. G1.13o's three false claims (motor neurone cell body and terminals; Schwann-cell myelin) made true with a local
  somatic motor neurone and a PNS context. That cost 3.6.2.1-1 its whole verdict, which had rested on them (G1.13p);
  3.8.2.3-1 lost F7 on new draws (G1.13q). Opus: all of 3.6 and 3.8 whole. Two batched control answers were wrong (one
  copied its neighbour's reason), so pending calls now go one per subagent. Textbook actin left (G1.13r). `docs/g1-judge.md`.
- 2026-12-13 pull request 146 (G3.15f, Opus 5.5): **Gaucher disease lowest share 0 to 4.8 percent** (now set by
  symptoms, 7 of 147). Join links file registered as G3.15e's. GBA1 by `gene_steps.py links` on step 3 (raises
  sphingolipid catabolism; 1 paper, GBA1 silencing blocks glucosylceramide breakdown). Eliglustat and miglustat on step
  17 (lower glucosylceramide synthesis; 5 papers each). Imiglucerase, velaglucerase and taliglucerase on step 2 (raise
  glucosylceramidase activity): no sound quote in 24 papers each, so treatments are 2 of 5 (G3.15g). Haiku search and
  check, Opus kept all 11 Haiku-sound quotes; no refutation found.
- 2026-12-13 pull request 145 (G3.17p, Opus 5.5): **Parkinson's genes 14 to 16 of 39 (35.9 to 41.0 percent): RIT2
  (3 papers) and APOE (6 for, 2 against; contested to unsupported) join;** Parkinson's lowest share 35.9 to 36.2 percent (symptoms 21 of 58 lowest again, since PR 141).
  48-paper search (Europe PMC gave 27 to 47 a link), the 3 retargeted links still short (GAK, HIP1R, RAB29) with new queries. Haiku 6 sound of 25;
  Opus checked all 25 and kept 14 (11 for, 3 against), adding allele, citing and refuting quotes Haiku turned down.
  No link rests on a hedged quote. GPNMB 0 for and 2 against, HIP1R 1, GAK and RAB29 0; none dropped (G3.17q).
  `docs/g3-joins.md`, "G3.17p".
- 2026-12-13 pull request 144 (G2.17e batch 4, Gemini 4 Neon): **cells share 162 to 175 of 576 (28.1 to 30.4 percent;
  140 to 147 without mouse evidence); G2 moves with it.** Ran `candidate-reviews` (`PUB_TYPE:review --max-papers 48`) on
  the 31 queued unconfirmed statements (8 newly confirmed cells, 12 quotes kept of 15 checked; 3 rejected under strict
  D9/scope) and pinned + searched 25 new CL-marker cells (50 GO processes; 7 confirmed cells, 7 quotes; 0 swapped answers
  held back). 104 CL-marker cells remain (37 pinned + 67 unpinned; 51 statements in `cell_candidate_review_links.json`,
  of which 20 are newly missed batch-4 cells). **Review fix (Codex):** 2 of the 7 batch-4 quotes were about another
  population and are rejected in `cell_quotes_rejected.tsv`: CL:0002338 (the paper's CD56+ cells are mature NK cells,
  not the CD117+ immature subset) and CL:0001073 (stage 4a ILC3s, a narrower population, D9); both requeued (51).
- 2026-12-13 pull request 143 (G3.15e, Opus 5.5): **Friedreich ataxia lowest share 0 to 5.3 percent, adrenoleukodystrophy
  0 to 2.2 percent** (both now set by symptoms). Each disease's join links file registered as G3.8c's; FXN, ABCD1 by
  `gene_steps.py links` (each on its step 1 or 2 defect, lowers), omaveloxolone on step 3 (Nrf2 lowers oxidative stress),
  elivaldogene autotemcel on step 1 (supplies ABCD1). Haiku search and check at 12 papers, Opus kept all 11
  Haiku-sound quotes: FXN 4 papers, ABCD1 2, eli-cel 1, omaveloxolone 2 for and 2 against (contested). Bug fixed:
  `gene_links.py` wrote no `need`, so a small disease's gene links asked for 2 papers. Gaucher skipped (PR 139 landed
  after the start): G3.15f.
- 2026-12-13 pull request 142 (G3.4b and G3.15d, Opus 5.5): **29 skeleton steps no longer take a term that is not the
  step, and no two steps share a term; no G3 measure moves.** The 39 steps on one unmarked term are judged in
  `data/diseases/step_terms.tsv` (15 keep, 24 local, a reason each), plus 7 rows settling shared DECREASED or INCREASED
  terms; local ones get grounding `.relatedTerm` (local ids 280 to 309 of 402). Gaucher's self-claim (G3.15d) and its
  synuclein step on sphingolipid catabolism (PR 139 review) are gone; 4 loss-word sign errors fixed. 12 searched
  statements re-rendered from cache with the same quotes; `g3.py` identical. Next: G3.4c.
- 2026-12-13 pull request 141 (G3.13e, Opus 5.5; replaces PR 138, closed with its base): **Parkinson's symptoms 19
  to 21 of 58 (depression, hyposmia), steps 20 to 21 of 38 (raphe); lowest share 32.8 to 35.9 percent (now genes).**
  Hand link raphe neuron loss lowers serotonergic transmission (2 papers, both stated); depression by serotonin 6 papers
  (5 hedged, meaning allows); hyposmia 3 papers (2 hedged) after Opus checked Haiku's turn-downs and 5 "olfactory
  dysfunction" papers were rejected by hand. 2 of the 3 links rest on hedged quotes. Carried onto PR 137's review fixes
  from cache, no new search. **Review fix (Codex):** Opus read all 15 depression quotes with the meaning's
  correlation rule both ways: 7 papers for, 2 against (higher SERT binding with worse depression), so the link is
  unsupported, not established (verdicts 54 to 53 established); depression still counts (7 papers). Hyposmia's one
  quote against fails for naming expression levels, as 3 for do. `docs/g3-joins.md`, "G3.13e".
- 2026-12-13 pull request 140 (G3.12k, Opus 5.5): **aHUS lowest share 81.0 to 90.5 percent (symptoms 17 to 19 of 21);
  the first disease G3 counts (small 0 to 1 of 100).** A D5 audit took abnormality of blood and anaemia's old quotes
  off; anuria, metabolism/homeostasis, reduced complement (contested: 1 for, 1 against) and anaemia
  joined; haematuria joined, then came off in review (quotes named glomerular injury, not thrombosis). Systemic TMA
  to MAHA and thrombocytopenia keeps step 7. Strictest D5 reading: 17 of 21 (Blocked on Dan).
  `docs/g3-joins.md`, "G3.12k".
- 2026-12-13 pull request 139 (G3.15b, Opus 5.5): **Gaucher disease searched: steps 0 to 13 of 21, symptoms 0 to
  7 of 147**; GBA1 and the 5 treatments stay 0 (need join links), so the lowest share stays 0. 969 papers, 206
  quotes; Haiku 55 sound on 31 links, Opus kept 40 on 25 of 51. Symptoms joined: osteopenia, Erlenmeyer flask,
  myoclonus, hepatomegaly, splenomegaly, thrombocytopenia, anaemia. Signs all right (no biomarker ends); 32 meanings
  hand-written first ("Neuronal Dysfunction and Loss" by either part, D5 on symptoms). Two steps share GO:0030149
  (G3.15d). `docs/g3-joins.md`, "G3.15b: Gaucher disease".
- 2026-12-13 pull request 137 (G3.16e, Opus 5.5): **Parkinson's steps 13 to 20 of 38 (34.2 to 52.6 percent); symptoms
  17 to 19 of 58 (constipation, autonomic dysfunction); its lowest share 29.3 to 32.8 percent (symptoms; genes 35.9
  since PR 136).** REM: a hand link from pontine pathology straight to REM atonia loss (2 seed papers). Gut:
  meanings reworded to enteric alpha-synuclein pathology and constipation's measures, colitis and gut-fibril papers
  seeded. Baroreflex: Goldstein's seeds gave
  nothing (findings side by side, no causal sentence); Opus checking Haiku's 25 turn-downs on the short links found
  8 sound and finished the chain. Review fixes: the gut and REM meanings now require alpha-synuclein aggregation or
  pathology (the grounded step), not levels or a lesion; quotes checked again (Haiku, then Opus on all 47):
  constipation 3 papers (opioid quote out, hedged quotes kept), inflammation to seeding 6 for and 0 against, REM 2
  (the rat silencing paper out; the second is a review restating the one mouse fibril study). Left: intermediolateral
  link and an independent REM study (G3.16f). `docs/g3-joins.md`, "G3.16e".
- 2026-12-13 pull request 136 (G3.17f, Opus 5.5): **Parkinson's genes 11 to 14 of 39** (FYN, SH3GL2, STK39 at 2
  papers); its lowest share moves 28.2 to 29.3 percent (now symptoms, 17 of 58). 9 links by `gene_steps.py links`,
  after reading every basis: 4 step rows, 5 decisions (FYN to oxidative stress and HIP1R lowers, both against the
  GO rule; SH3GL2 to vesicle endocytosis; APOE kept; BST1 left out). Haiku search at 24 papers, Opus kept 10 of 11
  sound quotes. Review fixes: 4 gene links named the step's failure as target while claiming its normal process (the
  writer now always words the target from the phrase); rechecked, HIP1R gains 1 paper, SH3GL2 3; GPNMB keeps 1
  paper against (counterevidence, not unsound). Genes stay 14 of 39. `docs/g3-joins.md`, "G3.17f".
- 2026-12-13 pull request 135 (bug from PR 132 review, Opus 5.5): **a GO term DisMech marks only DYSREGULATED or ABNORMAL
  no longer names its step; no G3 measure moves.** 21 steps in 15 skeletons (11 DYSREGULATED, 10 ABNORMAL; ABNORMAL was
  read as "lowered", wrong for CF mucus plugging, airway remodelling and Alzheimer's mesenchymal drift) are now local
  phenotypes, grounding `.undirectedTerm`, the term kept as an annotation. Adrenoleukodystrophy's stated BBB link and type
  2 diabetes's 2 hyperglycaemia step statements and 16 join links flip with the entity, same quotes (`link_evidence.py
  review`, no model call). `gene_link_steps.tsv` gains the reading `disorder` (search on the term, claim flipped) so the
  writer still reproduces G3.17a's genes. `g3.py` report identical before and after.
- 2026-12-13 pull request 134 (G2.17e batch 3, Gemini 4 Neon): **cells share 148 to 162 of 576 (25.7 to 28.1 percent;
  128 to 140 without mouse evidence); G2 moves with it.** Added Cros et al. 2010 (`PMID:20832340`) as `seed_pmids` on
  `CL:0001054` and `CL:0002057` (both settled with human quotes) and pinned 26 new CL-marker cells (52 GO processes) in
  `cell_function_candidates.tsv`. Ran `cell_quotes.py candidates` + `link_evidence.py` (`--pending` route, 0 swapped
  answers held back) and strict D9/scope audit: 21 of 23 first-pass sound quotes kept across 14 cells (2 rejected on
  `CL:0001055` under D9 for naming the parent class `"Intermediate monocytes"`). 117 CL-marker cells remain (31 pinned
  statements queued in `cell_candidate_review_links.json` for `candidate-reviews` next).
- 2026-12-13 pull request 133 (G1.4c, Opus 5.5): **3.1's pinned rows: facts stated 66 to 71 of 73; G1 95.7 to 97.0 percent
  (288 to 292 of 301).** 3.1.2-4, 3.1.2-8, 3.1.3-6 and 3.1.4.1-6 are whole for Haiku (3 of 3 draws) and Opus. 3.1.3-6 F3
  needed no reason link (C12): "triglyceride has characteristic high number of C-H bonds per unit mass" plus "that number
  increases energy stored per unit mass" and "has role compact energy store"; "many" as a quality, not a count, as the board
  suggested. 26 claims, 14 local terms. The Opus reviewer dropped "isomer of glucose" (a different compound, so false for
  alpha-glucose) and an unhedged "every active site is specific to one reaction" (Rubisco). Left: 3.1.4.2-4 F4 (stated as
  "most"; joins G1.13n) and 3.1.5.1-6 F4 (history of ideas; G1.9l). `docs/g1-judge.md`, "3.1's pinned rows".
- 2026-12-13 pull request 131 (G3.17k, Fable 5.2): **no import places type 2 diabetes's unlinked genes: Reactome,
  GO-CAM and IEA GO together add 3 of 207** (SLC2A2, HNF1B, GLP1R; curated GO 43 of 243, all strict routes 46). Across
  the 9 large diseases with a gene list they add 27 of 784, 17 of them weak (CAD, Reactome top-level pathways). Broad
  step processes would add 16, all spurious. Cause: 216 of the 243 genes are on D12's list by a GWAS locus alone (27
  placed, 12.5 percent); the 27 with evidence about the gene itself are 59.3 percent placed. No G3 share moves.
  `scripts/diseases/gene_routes.py`, `gene_sources.py`; `docs/g3-joins.md`, "G3.17k". Next: G3.17n, G3.17o, and
  Dan's call on the checklist (Blocked on Dan).
- 2026-12-13 pull request 132 (G3.15b, Opus 5.5): **adrenoleukodystrophy searched: steps 0 to 3 of 10, symptoms 0
  to 2 of 92**; gene and treatment stay 0 (need join links), so the lowest share stays 0. 547 papers, 155 quotes; Opus
  kept 36 on 15 of 23 links. One chain reaches the checklist (ABCD1 defect, VLCFA, adrenocortical dysfunction, then
  adrenal insufficiency and hyperpigmentation); the cerebral and AMN branches break at links no paper states as a step.
  Sign fix first: DisMech's low `Cortisol` biomarker read "raises"; `skeleton_links.py` now flips DECREASED biomarkers.
  `docs/g3-joins.md`, "G3.15b: adrenoleukodystrophy".
- 2026-12-13 pull request 129 (G3.16c, Opus 5.5): **Parkinson's steps 8 to 13 of 38 (21.1 to 34.2 percent); steps are no
  longer its lowest share, genes are (11 of 39, 28.2 percent).** Opus reread 13 step links (cached papers, then 48):
  mitochondrial dysfunction, oxidative stress, ER stress, blood-brain barrier dysfunction and the REM chain's
  descending drive now reach 2 papers. REM and baroreflex meanings rewritten to name the nuclei first. 529 papers,
  quotes 62 to 207, Haiku-sound 39, Opus kept 30 on these links. Pontine pathology still 0: papers state the outcome
  (REM sleep without atonia), not the lost drive (G3.16e).
- 2026-12-13 pull request 128 (G3.8n, Opus 5.5): **asthma's 22 DisMech links signed and searched; symptoms 0 of 8,
  steps 0 of 10, unchanged.** SIRT1's protective deacetylation step now lowers its 4 targets (`NAMED_FOR_FUNCTION`);
  the other 18 raise. Haiku search and check at 24 papers, Opus recheck kept 33 of 37 sound quotes. 7 of 11 step links
  reach the bar, no symptom link does (chest tightness and exercise tolerance 1 paper each), so no derivation counts
  yet; 86 chains rendered wait on that. `render_step_chains.py` takes a skeleton file's own symptom links. Next:
  G3.8p (symptom links), G3.8q. `docs/g3-joins.md`, "G3.8n".
- 2026-12-13 pull request 127 (G3.17l, Opus 5.5): **one writer for gene join links,
  `scripts/diseases/gene_steps.py links <slug>`.** Rules in code (curated only; IEP-only and self-oligomerisation
  rows dropped; step and sign from GO), judgement calls as data with reasons (`gene_link_decisions.tsv`,
  `gene_link_steps.tsv`); writes nothing while data is missing. Reproduces G3.17a's 35 type 2 diabetes links
  exactly (ids, steps, signs, seeds, Lean claims) and its 7 exclusions from 13 decision rows. The GO sign rule
  alone was wrong for 4 of 31 genes (GCKR, GRB10, GRB14, VPS13C), so every `basis` needs a read. Asthma has only 2
  genes left (G3.8c linked 29); Parkinson's needs step rows for 9 of 10. `docs/g3-joins.md`, "G3.17l".
- 2026-12-13 pull request 126 (bug from the PR 125 review, Opus 5.5): **the Opus recheck's mark now reaches Lean; no
  Lean file or G3 measure changed.** `link_evidence.py run --recheck DIR` takes the recheck's mark, sound flag and
  reason before rejections; new `review` re-applies a recheck and rejections to written marks with no model call. Ran
  `review` on the 12 run folders with a recheck: 0 quotes sound in both passes differ in polarity (INHBB-03 was
  already fixed by hand); 1 sound quote Opus turned down was never rejected (RA `D-lactate-destruction-08`; its paper
  keeps another quote); RA joins' marks and summary lacked 4 PR 112 rejections (Lean had them). Cause of INHBB-03: a
  subagent filed -03's and -04's answers under each other's keys; `model_calls fill` now holds such answers back (it
  flags only calls from swapped pairs: 2 of 167 rebuilt sickle cell calls, 2 of 197 type 2 diabetes join calls). Next
  step in Ready (unswap, 2 Opus checks).
- 2026-12-13 pull request 125 (G3.17a, Opus 5.5): **type 2 diabetes genes 1 to 14 of 243 (0.4 to 5.8 percent),
  still its lowest share.** 35 gene links from curated GO placement (`gene_steps.tsv`), seeded with the GO PMIDs; 7 of
  the 42 left out because their placement says nothing about the step (BEND3, HCN1, SLC1A2 by self-oligomerisation;
  TTN, AKAP6 cardiac cAMP; ZNF236 IEP; TFAP2B association only). Haiku 5.5 subagents for queries, extraction and
  checks (pending route, 6 rounds, 260 calls); Opus 5.5 rechecked all 56 Haiku-sound quotes and kept 48. Joined:
  ABCC8, ADCY5, ENPP1, GCKR, GRB10, GRB14, HNF1A, INS, LEPR, RFX6, SLC30A8, TCF7L2, VPS13C (plus GCK). 8 one paper short
  (G3.17i), 14 with none (G3.17j); ceiling 36 of 243 by curated GO (G3.17k). `docs/g3-joins.md`, "G3.17a".
- 2026-12-13 pull request 124 (G3.16a, b, Opus 5.5): **Parkinson's steps 6 to 8 of 38 (15.8 to 21.1 percent), still
  its lowest share; symptoms 29.3, genes 28.2, treatments 66.7 unchanged.** 30 links (23 DisMech `fills_steps`, 5
  upstream, 2 hand symptom links) on program 12's entities, 27 new steps in `StepEntities.lean`. Haiku search and
  check, Opus recheck: 737 papers, 15 Haiku-sound, Opus kept 13. Iron and ferroptosis (2 papers) and REM atonia loss
  (6) now covered; 5 links have 1 paper, 23 none. A curie mapping would have given 3 steps for nothing (shared GO
  term); rows map by entity name. `render_step_chains.py` takes several links files, `--namespace`, `--through`.

- 2026-12-13 pull request 123 (G2.17e batch 2, Gemini 4 Neon): **cells share 131 to 148 of 576 (22.7 to 25.7 percent;
  111 to 128 without mouse evidence); G2 moves with it.** Pinned 50 GO processes across 25 CL-marker cells (13 of 25
  gained confirmed sound quotes, 23 quotes; 4 settled from seeds) and added `candidate-reviews` (`g2.17h-reviews`) to
  `cell_quotes.py` to rerun the 5 missed batch-1 sample cells with `PUB_TYPE:review --max-papers 48` (4 of 5 gained
  confirmed sound quotes, 5 kept of 6). All 17 new cells have non-mouse quotes; 131 CL-marker cells remain in Ready.
- 2026-12-13 pull request 122 (G3.15b, Opus 5.5): **Friedreich ataxia searched: steps 0 to 5 of 9, symptoms 0 to
  3 of 57**; gene and treatment stay 0 (need join links), so the lowest share stays 0. 588 papers, 108 quotes; Opus
  kept 34 on 10 of 25 links (one against). DisMech's compound step names made the checker ask for every part; meanings
  now accept either part (Haiku-sound 11 to 37). `docs/g3-joins.md`, "G3.15b".
  Review fix: `skeleton_links.py` read 14 of 15 local steps with a DECREASED process (GAA expansion, cardiomyocyte
  injury) as the lost function, so 4 of Friedreich's 6 chains said GAA expansion lowers symptoms; now only FATP1 uptake
  is, and a test checks every skeleton chain's sign. Rett's links file also fixed (unsearched); no merged chain was wrong.
- 2026-12-13 pull request 121 (G3.8c, Gemini 4 Neon): **asthma genes and treatments.** Treatments 0 to 17 of 35
  (48.6 percent), genes 0 to 10 of 124 (8.1 percent); symptoms 0 of 8, steps 0 of 10 (lowest 0.0 percent). 66 links
  (all 35 checklist drugs and 31 GO- or DisMech-placed genes), each on a skeleton step (D1, D14), searched by the
  pending route at 12 papers per link; strict recheck kept 128 of 172 sound quotes (44 rejected in `joins/rejected.tsv`;
  111 kept in Lean on 39 statements). Asthma registered in `lakefile.toml` and `lean_models.json`. Next: step-to-step
  and symptom links (G3.8n), 12 short links at 24 papers (G3.8o). `docs/g3-joins.md`, "G3.8c: asthma".
- 2026-12-13 pull request 120 (G2.17e step-out + validation sample, Gemini 4 Neon): **cells share 116 to 131 of 576
  (20.1 to 22.7 percent; 97 to 111 without mouse evidence); G2 moves with it.** Rule 4 step-out: 0 of 171 cells
  have `capable_of`/`capable_of_part_of`/`participates_in` in `cl-full.obo` or `cl-plus.obo`, and `go-plus`/`go-basic`
  hit only 3/4 `"X differentiation"` terms (G2.17f), so hand-pinning is needed. Rule 5 validation sample: 20 cells
  pinned (40 GO processes), `--pending` route ($0 API, ~47 min Europe PMC fetch); **15 of 20 (75%)** gained a sound
  quote (29 kept of 34 first-pass sound; 5 rejected on strict D9/scope audit); cheap/pending-route extraction + strict
  audit is good enough for bulk batches of 20–30 cells. Next batch (148 remaining CL-marker cells) in Ready.
- 2026-12-13 pull request 119 (G2.8b, Opus 5.5): **Reactome polymer units. Reactions stated in full with a paper went
  from 1,573 to 1,677 of 1,917 (82.1 to 87.5 percent).** Each of the 33 polymers `has_part` its repeated unit from the
  content service (34 units; 8 BioPAX lacks, grafted in with their parts, 26 entities pinned in
  `reactome_polymers.json`). 104 of the 105 reactions lost only to the unit are now in full (the 105th has no paper);
  "polymer unit" is no longer a loss. Reactome's least unit count is not stated (G2.8i). `docs/g2-reactome-import.md`, "G2.8b".
- 2026-12-13 pull request 118 (G2.8c, Opus 5.5): **Reactome entities without id. Reactions stated in full with a paper
  went from 1,399 to 1,573 of 1,917 (73.0 to 82.1 percent); 136 of them rest on a ChEBI class.** 71 drugs are now their
  Guide to Pharmacology ligand id. 87 bare entities ("Antigen", viral dsRNA) are stated `is_a` the ChEBI class Reactome
  links them to. "Entity without id" fell from 387 to 147 reactions; the rest is G2.8h. `docs/g2-reactome-import.md`, "G2.8c".
- 2026-12-13 pull request 117 (G3.16, Opus 5.5): **GO-CAM and Reactome state none of Parkinson's 69 DisMech step
  links; steps stay 6 of 38 (15.8 percent).** All 2,175 human GO-CAM models: 0 PMID-cited causal edges between two
  steps' processes (3 loose matches were shared-term artefacts or cited no paper); Reactome orders reactions and states
  no cause between processes. Both describe normal function, the links disease. Remainder: 23 links would cover 23
  steps (ceiling 29 of 38); 9 steps have no path to a checklist symptom, 7 of them fixable by 2 hand links (G3.16a, b).
  `scripts/diseases/stepout_imports.py`.
- 2026-12-13 pull request 115 (G3.15, Opus 5.5): **models for the 8 small diseases D3 brought in; 11 of 21 small
  diseases with checklists now have one (3 before).** Gaucher, Fabry, alpha-mannosidosis, achondroplasia, Rett,
  adrenoleukodystrophy, cystinosis, Friedreich ataxia are DisMech skeletons (`SMALL_ADDED`; 31 of 31 compile) with
  signed links files (359 links). All shares stay 0 until searched; every gene and step is in the model, symptoms 10 to
  54 per checklist. Alpha-mannosidosis reads 72 of 77 claims as "lowers" (sign rule on its storage step); Rett has no
  seeds. `docs/g3-joins.md`, "G3.15".
- 2026-12-13 pull request 116 (G2.8f, Opus 5.5): **the Reactome import as D11 protein forms. Reactions stated in full
  with a paper went from 505 to 1,399 of 1,917 (26.3 to 73.0 percent); in the probe's 100, 75 are in full (it predicted
  27 to 72).** UniProt lengths are pinned for 2,511 accessions, and 2,115 whole-chain ranges are dropped. "Range end
  unknown" (Reactome's -1, 77 reactions) is a new loss. There are 63,786 statements. `docs/g2-reactome-import.md`, "G2.8f".
- 2026-12-13 pull request 114 (G3.17, Gemini 4 Neon): **curated GO placement of D12's gene checklists across all 10
  large diseases (224 of 784 checklist genes placed, 162 with experimental PMID seeds; 71 percent cut before any paper
  search).** Per disease (curated GO / checklist genes, experimental-PMID seeds): type 2 diabetes 43/243 (28; 42
  unlinked), CAD 36/154 (27), asthma 31/124 (19), Alzheimer's 28/51 (26), RA 26/72 (18; already searched in G3.8d/f),
  Parkinson's 24/39 (18; 10 new unlinked), colorectal cancer 22/55 (18), MS 9/15 (4), type 1 diabetes 5/31 (4),
  tuberculosis 0/0 (`no_good_import`). Generalised `scripts/diseases/gene_steps.py` so one command per disease updates
  `data/diseases/joins/gene_steps.tsv` and `gene_steps_summary.tsv` in place (`merge_by_slug`, `--large`, `--out-dir`)
  and curated annotations take precedence over IEA-only before `part` over `regulates` (rescuing `APC` on Wnt
  signalling). 8 Ready tasks (`G3.17a` to `G3.17h`, largest first); `docs/g3-joins.md`, "G3.17".

- 2026-12-13 pull request 113 (G1.13f, h, Opus 5.5): **required facts for the heading rows of 3.6 and 3.8, and claims written to
  them; G1 86.0 to 95.7 percent (259 to 288 of 301).** Every heading row is now pinned (121 rows, 780 facts; 759 stated). Facts by the
  merge route (3.6 193, 3.8 90; reader flagged 6 of 286, 3 more reworded while writing claims, 2 of them false). 1,350 claims by 16
  Opus writers and 16 refuting reviewers (767 new terms, 661 local). 38 of 41 rows whole; Opus agrees on 77 of 80. Haiku's drop-one
  control is exact on 115 of 121 (6 named exceptions). Subagent route, $0 API, about 5 million subagent tokens. `docs/g1-judge.md`.
- 2026-12-13 pull request 112 (G3.8f, Opus 5.5 WIP + Gemini 4 Neon): **rheumatoid arthritis's other GO-placed genes.
  Genes 16 to 25 of 72 (22.2 to 34.7 percent), still RA's lowest share; Codex's review turned down CCR6's and PADI2's quotes (27 before review).** Joined
  9 new genes (AIRE, ETS1, FCGR2A, IL12B, IL6R, PTPN2, REL, RUNX1, TRAF3IP2); CCR6 (quotes about recruitment, not
  activation) and PADI2 (lung, not mucosa) fell below the bar in review. Opus 5.5 queries and
  extraction across 14 links, Haiku 5.5 + Gemini 4 Neon checks, 6 quote-level rejections in `joins/rejected.tsv`. Left
  short: IL23R (1 paper on step 1, 1 on step 2), IL13 (0 for, 1 against), MACIR (0 for). `docs/g3-joins.md`, "G3.8f".
- 2026-12-13 pull request 111 (G3.8i, Opus 5.5): **type 2 diabetes step-to-step links. Steps 0 to 8 of 13 (61.5
  percent), symptoms 0 to 2 of 3 (66.7); lowest share now genes, 0.4 percent.** The 14 signed DisMech links all reach
  the bar (2 to 10 papers); 3 of 4 hand-written symptom links do. Haiku search and check, Opus recheck; two
  off-disease quotes (PCOS, gestational diabetes) passed both checkers and were turned down by hand. 11 drugs reach a
  symptom through the chains (read-outs).
- 2026-12-13 pull request 110 (G1.13k and G1.13j remainder, Opus 5.5): **claims written to the pinned facts of 3.4, 3.5
  and 3.7; G1 76.1 to 86.0 percent (229 to 259 of 301).** 840 claims (825 by 12 Opus writers each checked by an Opus
  reviewer told to refute, then 15 in one fix round), 88 retags, 432 new terms (409 local). All 27 heading rows of 3.4,
  3.5 and 3.7 and the last 4 of 3.2 whole for Haiku; Opus second judge 30 of 31. Facts stated 332 to 480 of 497. The
  3.2.4 rows were a writing gap, not the selector (written claims always reach the judge). Left on pinned rows: 3.1's
  6 (G1.4c), 3.3.1-1 and 3.3.2-9, -10 (G1.13l). Subagent route, $0 API, about 3.9 million subagent tokens. `docs/g1-judge.md`.
- 2026-12-13 pull request 108 (G3.12h, Opus 5.5): **aHUS lowest share 57.1 to 81.0 percent: symptoms 12 to 17 of 21,
  genes 6 to 7 of 7 (DGKE, 2 papers).** Resumed a child's WIP (kept after review, 3 fixes). Joined proteinuria, raised
  urea, abnormal LDH, low C3, low factor B, each from the mechanism that makes it (glomerular injury, AKI, haemolysis,
  complement consumption) with a mechanism context. D5 written into every meaning; anuria only. Opus kept 8 of 9
  Haiku-sound symptom quotes and 2 of 2 DGKE. Platelet-to-TMA links closed. `docs/g3-joins.md`, "G3.12h".

- 2026-12-13 pull request 106 (G3.8c, Opus 5.5): **type 2 diabetes genes and treatments.** Treatments 0 to 22 of 41
  (53.7 percent; ceiling 34), genes 0 to 1 of 243 (GCK; 243 after D12). Lowest share stays 0 (symptoms, steps: the
  DisMech step links are unsigned, G3.8i). 35 links, every one on a step; the thiazolidinediones moved off the
  insulin-resistance symptom (D14), and D6 removed tolbutamide, chlorpropamide and tolazamide. Opus kept 83 of 90
  Haiku-sound quotes. Insulin products are the hard class (papers name the hormone, not the product).
- 2026-12-13 pull request 105 (G2.17h, Opus 5.5): papers for candidate functions of the cells HuBMAP gave their
  first marker. **Cells share 112 to 116 of 576 (19.4 to 20.1 percent; 93 to 97 without mouse evidence); G2 moves
  with it.** Centroblast (somatic hypermutation, B cell proliferation), centrocyte (B cell selection, MHC class II
  presentation), T follicular regulatory cell (suppresses humoral immunity and antibody production; its own quotes,
  no regulatory T cell stand-in, D9) and thymic cortical macrophage (apoptotic cell clearance). New hand-pinned
  `cell_function_candidates.tsv` (GO processes from review text) and `cell_quotes.py candidates`; `import_cl.py`
  accepts a quoted function that is a pinned candidate. 6 statements: Haiku 23 sound of 28, Opus kept 21, 1 rejected
  on reading (tonsil centroblasts, D9), 1 rat left out: 19 count. Medullary macrophage and immature NK T cell got none (G2.17k);
  monocytoid B cell has no candidate (G2.17l); 5 thymocyte stages wait on G2.17f.

- 2026-12-13 pull request 107 (G1.13d, e, g, Opus 5.5; D16): **required facts for 3.4, 3.5 and 3.7 by the merge
  route; G1 67.1 to 64.8 percent (202 to 195 of 301).** 27 heading rows, 166 facts (62, 29, 75; 6.1 a row, at most 8).
  The Opus reader flagged 3 of 167 (1 off the row, 1 misleading, 1 copy-redacted fragment), all fixed. Haiku controls
  27 of 27 both ways. Every plain row in 3.4, 3.5 and 3.7 stays whole; the 7 rows lost are headings the judge had passed on content it chose
  itself. Claims state 25 of 136 facts on the 22 new pinned rows with claims: next is G1.13k. All calls by the subagent
  route, about 1.1 million subagent tokens, $0 API. `docs/g1-judge.md`, "Sections 3.4, 3.5 and 3.7".
- 2026-12-13 pull request 109 (G1.13j, Opus 5.5): **claims written to the pinned facts of 3.2 and 3.3; G1 64.8 to 76.1
  percent (195 to 229 of 301), rebased on PR 107.** 924 claims (595 new terms, 449 local): 8 rows by hand, 33 by 13
  Opus writers each checked by an Opus reviewer told to refute (workflow). 34 of the 41 heading rows whole (0 before;
  37 before the rebase, when the selector's saved choices were PR 109's own); facts stated 15 to 241 of 258. Left:
  3.2.3-6, 3.2.4-2, -9, -13 (selector), 3.3.1-1 (quotient, G1.9i), 3.3.2-9 and -10 (method and policy). No row outside
  3.2 and 3.3 changed its verdict. Subagent route, $0 API, about 5.6 million subagent tokens, 1.1 million more to
  rejudge after the rebase. `docs/g1-judge.md`.
- 2026-12-13 pull request 102 (D-tasks i, Opus 5.5): **Dan's checklist rules D3, D4, D6, D12, D13 as named filters in
  `build_disease_data.py`; the manifest lists every drop.** Parkinson's symptoms 124 to 58 (by term: dropping rows would
  have pushed 6 joined typical features below the frequency filter); lowest share now steps, 15.8 percent. D12: large
  genes are Open Targets at 0.7 (T2D 1 to 243, PD 15 to 39), Mendelian marked. D13 drops 9 imaging agents. D6's
  DailyMed rule drops 68 drugs, not 5 (statins off CAD, NSAIDs off RA): back to Dan. D3 swapped 8 small diseases for 8
  with all four checklists (Gaucher, Fabry, ...). CHANGELOG 2026-12-13.
- 2026-12-13 pull request 103 (G1.13b and G1.13c, Opus 5.5; D16): **required facts for 3.2 and 3.3 by the merge
  route; G1 69.8 to 67.1 percent (210 to 202 of 301).** 41 heading rows, 258 facts (122 and 136; 6.3 a row, at most
  8). Sonnet and Opus wrote, Opus merged, an Opus reader flagged 9 of 266 (8 off the row, 1 misleading), all fixed;
  1 copied phrase reworded. Haiku controls 41 of 41 both ways. Every plain row stays whole; the 8 rows lost are
  headings the judge had passed on content it chose itself (6 immune rows of 3.2.4, 3.3.1-1 and -3). Claims state 15
  of 217 facts on 3.2 and 3.3's rows with claims: next is G1.13j. CLI login expired, so all calls ran through the
  subagent route (`write_facts.py --pending`, new): $0 API, about 2.5 million subagent tokens. `docs/g1-judge.md`.

- 2026-12-13 pull request 104 (D11, Opus 5.5): **protein form in the core.** `BioLean/ProteinForm.lean`: accession,
  optional range, PSI-MOD residues with positions, one canonical curie (`UniProtKB:P42226+MOD:00046@407`); no new
  relation, claim or rule. Found: BioPAX gives 17 of 30 thousand proteins the range (1, length), so the import needs
  UniProt lengths (G2.8f). Worked example restates the probe's STAT6 and caspase-1 reactions without loss.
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

- **`colorectal_cancer_join_links.json` lists the two pi3k drug links twice** (found in G3.17e-a, PR 272).
  `T-cetuximab-pi3k` and `T-panitumumab-pi3k` each appear twice in `links`, so a full `render_joins` emits
  `drug_*_pi3k...` statements twice (invalid Lean, duplicate `def`). Workarounds in place: `gene_steps.py links`
  regenerates the file, and G3.17e-a ran with gene-only `--ids`. Dedup the links writer (or the JSON) so a plain
  render is safe. See `docs/g3-joins.md` "G3.17e-a" note.
- **Parkinson's `Chains.lean` does not rebuild from its documented command** (from the PR 184 landing, 2026-12-16).
  Rerunning the documented generator on main gives a different file, so main's copy was kept. Find the command or
  inputs that reproduce it, and document them (or regenerate and check the diff is only order or format).
- **The recheck's study type is lost when it agrees on the verdict** (from the PR 153 review). `apply_recheck` takes
  the recheck's fields only when mark or sound differ, so a quote Opus keeps keeps Haiku's `study_type`, and the Lean
  evidence kind (and its weight in `EvidenceModel.standard`) follows Haiku. 64 sound quotes in 15 folders have a
  study type that differs from the recheck (most in type 2 diabetes joins 9, RA joins 8, asthma 7+5, Parkinson's steps
  7). PR 153 fixed one by hand (pegunigalsidase, PMID 42631801, observational to review). Fix: take the recheck's
  `study_type` (and `species`, `object`) even when the verdict agrees, with a test; run `review` on every folder from
  cache and report verdict changes (`g3.py`, G2 readouts).

- **Study type `other` renders as `.review`** (from the PR 153 review). `KIND` in
  `scripts/evidence/link_evidence.py` (copied from `scripts/stress/parkinsons_render.py`) maps `other` to `review`, so a
  cell-free assay, case report or guideline gets review weight in `EvidenceModel.standard`. 57 sound quotes in
  16 marks folders are `other` (most in RA joins 13, Parkinson's joins 11). PR 153 fixed one by hand (8804427, a liposome
  assay, now `cell`). Fix: give `other` its own kind (or ask the checker for `in_vitro`/`case_report`), then rerender
  every folder from cache and report belief changes.

The evidence de-duplication bug (a paper that both supports and refutes lost its second
item) was fixed 2026-12-09; see CHANGELOG.
