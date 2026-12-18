# CHANGELOG

Findings and decisions, dated. Code history is in `git log`; this records what we learned.

## 2026-12-18 (G2.9h batch 1: case-report symptoms for inborn errors with no database disease)

- **Inborn-errors share 466 to 476 of 559 (83.4 to 85.2 percent).** For an IUIS row that has a step but no disease in
  any database, the disease is now the IUIS row's own (a local `BIOLEAN:iei.` id from its name and inheritance). It is
  stated only once a case report of the disease says that patients have an immune symptom, and Haiku and then Opus
  both pass the quote. 10 of 13 rows gained: APOL1 (unusual protozoan infection, T. evansi; 17192540), IL23R
  (mycobacterial disease), PAX5 (low immunoglobulins), PMVK (systemic autoinflammation), POLR3A and POLR3C (severe VZV
  infection), PSMD12 (uveitis), RHBDF2 (recurrent respiratory infections), SH2B3 (autoimmunity) and UNC93B1 AD (SLE).
  OAS1, OAS2 and RNASEL deficiency gained nothing: their feature, MIS-C, has no HPO term, and the checkers rejected
  systemic autoinflammation as a stand-in. UniProt's disease notes for these genes cite other diseases, so the case
  reports came from Europe PMC title searches.

## 2026-12-18 (G1.13q: 3.8.2.3-1 and the return-after-treatment term)

- **The F7 gap on 3.8.2.3-1 was a mislabelled term, not luck.** The claim said a malignant tumour is quite likely to
  come back after treatment, but its term read back as "greater chance of return than a benign tumour"; Haiku's reason
  was "does not say return after treatment". Relabelled "high likelihood of return after treatment"; the return is no
  longer cited as missing in 3 of 3 new draws. The row stays "partly" for Haiku: "in some cases" against "often" (F5
  and F7), which `Quantifier` (some, most) cannot say. Opus: whole. Facts stated 764 to 763. G1 97.7 percent unchanged.
  Follow-up G1.13q-a.

## 2026-12-17 (G1.9i: an equation between quantities, `Claim.equation`)

- **The core can now state Q = A - B whole.** New claim form `Claim.equation q f`: quantity `q` equals a `Formula`
  (a named quantity, a sum or a difference). NPP = GPP - R and N = I - (F + R) are one claim each
  (`aqa-3.5.3-5.j`, `aqa-3.5.3-7.m`), read back as "... equals ... minus (... plus ...)". This is the core's 18th
  claim constructor and the first added since the decision programs.
- **Why a formula type and not a `difference` constructor.** N = I - (F + R) would need a made-up term for F + R or
  a second form, and the quotient that 3.3.1-1 needs would be a third. With `Formula`, products and quotients are two
  more constructors of the small type and `Claim` stays as it is. A change to `Claim` rebuilds the whole library and
  breaks five study files that list the forms on purpose (`Stress/Opposition`, `Feedback`, `Descent`, `SchemaGaps`,
  `Induction`); each gained the one case, and none of their pinned gaps was about a sum or difference.
- **The sign claims follow from the equation.** `Formula.terms` gives each quantity's sign and
  `Claim.equationEffects` the signed effects (`+GPP`, `-R` on NPP), the same effects the library states one by one. A
  read-out, not yet a derivation rule.
- **G1 unchanged at 294 of 301 (97.7 percent).** Both rows were already whole on the last run; now Haiku calls each
  whole on 3 of 3 draws and names the equation claim as the reason, and Opus agrees. The earlier flips came from
  judges deciding whether four sign claims amount to an equation. Selector asked on 5 rows, changed 2.
  `docs/g1-judge.md`, "G1.9i".
- **Beside C12.** A reason link relates two claims; an equation relates quantities. No shared form, and neither
  needs the other first.
## 2026-12-17 (G3.21a-g: anti-EGFR drugs joined on colorectal PI3K/Akt step 11)

- **Colorectal treatments 6 -> 7 of 16 (37.5 -> 43.8 percent); panitumumab newly covered; lowest share unchanged at
  11.1 percent (symptoms).** Anti-EGFR antibodies block EGFR activation of both downstream cascades, so a PI3K/Akt-only
  quote is evidence for the drug on step 11, not the RAS/MAPK step 4. Added step-11 join links for panitumumab and
  cetuximab and reran the drug search for those two ids (Europe PMC, Opus recheck). Panitumumab reaches the 2-paper bar
  (2 supports, 0 refutes) — including PMID 34916492, the very quote G3.21a rejected on step 4 — so it is now covered.
  Cetuximab gets a statement but stays below the bar (1 support PMID 43091971, 1 refute PMID 16106023); it was already
  covered via its step-4 join, so the count moves only for panitumumab. Combination-only quotes (imatinib+panitumumab,
  gefitinib+cetuximab, KRAS-G12C-inhibitor+cetuximab) were rejected on the agent test. No core/script change (same
  render path as G3.21a-f). `lake.sh build` ok; `pytest -q` 535 passed, 4 skipped. `docs/g3-joins.md` G3.21a-g. No
  person has checked the marks; both supports are class-level review statements.
## 2026-12-18 (C16-a, PR 274: Attack.Neurogenesis at two thirds of the memory)

- **Peak memory 9.5 GiB -> 6.6 GiB; CPU time 417 s -> 397 s; every theorem and statement unchanged.** Measured on
  `scripts/dev/lake.sh build BioLean.Stress.Attack.Neurogenesis` under `/usr/bin/time -v`, real rebuilds:
  9,971,856 kB before, 6,879,028 kB after. Wall times are not comparable: the build lock was shared with other agents.
- **Same cause as C16.** Each of the 51 theorems checked alone (every other `decide +kernel` replaced by `sorry`; the
  file without proofs takes 10 s and 3.3 GiB). Above 5 GiB: `A_kinds` 9.5, `A_leave_one_out` 8.4, `B_leave_one_out`
  7.1, `B_human` 6.0, `B_bracket` 5.6. Split with `decide_each`, alone: 6.5, 4.9, 6.2, 3.7 and 4.1 GiB, at about the
  same time except `B_bracket` (+15 s), which stays unsplit since its 5.6 GiB is below the new peak.
- **`decide_each` is now shared,** in `BioLean/Tactic/DecideEach.lean`; `Attack2.Neurogenesis` imports it and builds
  at 6,249,068 kB, as at C16. What is left: `A_kinds` and `B_leave_one_out` are conjunctions of `List.filter`
  equations, which `decide_each` splits by conjunct but not by entry (C16-b).

## 2026-12-17 (G3.21a-d-h: Alzheimer's sleep-wake tangle quote rejected)

- **One quote rejected, no coverage change.** PMID 42565246's quote names only the mouse groups "5-HT Tau and non5HT
  Tau", not tau pathology, so it fails the rule that a quote names the agent itself. Tangles -> sleep-wake cycle
  disturbance keeps 3 papers and its join; Alzheimer's symptoms stay 9 of 43, steps 18 of 31.

## 2026-12-17 (G2.16f round 2: phrase search for the 11 cells short of a lineage, marker or function quote)

- **Cells share 261 to 264 of 576 (45.3 to 45.8 percent; 210 without mouse evidence, unchanged); G2 moves with it.**
  CD69-positive double-positive thymocyte gained all three pieces (lineage and CD69 from "DP thymocytes expressing
  CD69, a marker upregulated in positively-selected thymocytes", PMID 21455314; function from "CD69+DP cells
  undergoing positive selection", 38302461; mouse). Bone marrow macrophage gained F4/80 ("BM macrophages (Ly-6C-,
  Ly-6G-, CD45+, and F4/80+)", 41364872; 42676436; mouse). Adipose macrophage gained its lineage ("tissue-resident
  macrophages, including ... adipose tissue macrophages", 36230963, 29941796) and CD45 ("ATMs (CD45+F4/80+)",
  38482013, 37838014; mouse).
- **Method: the defining phenotype as an exact phrase, for markers and functions as well as lineage.** 45 seed papers
  for 11 cells from Europe PMC full texts (`cell_lineage_seeds.tsv`, now with a `statement` column; `cell_quotes.py
  lineage` seeds marker and function statements too). Seeds only, no open search (two earlier rounds ran it). Haiku
  proposed 35 quotes on 20 statements and marked 16 sound; Opus kept 10. Cost 1.14 USD (Haiku 0.17, Opus 0.97).
- **A phenotype in brackets after the name counts; a phenotype prefixed to it does not.** Opus turned down "CD11c+
  ATMs", "CD45+CD11b+F4/80+CD11c+ ATMs" (a subset's label), "CD69+ DP cells" for CD69 and "Gr-1hi ... MDSCs" for the
  lineage (the name alone), and kept "ATMs (CD45+F4/80+)" and "BM macrophages (...F4/80+)". Same line as PR 201.
- **What did not move, and why.** Mature NK T cell: "NKT cells are αβ T cells" (39613733, 34579186) lacks only
  "mature", which is in the cell's name: Dan's name-entailed question. B cell, CD19-positive gained its function
  ("CD19+ B-cells produce antibodies", 40371959) and now lacks only a name-entailed lineage. DN4 thymocyte: the one
  quote names pre-Tα (Ptcra), a subunit, not the pre-TCR complex. The two CD4/CD8-intermediate thymocytes: papers call
  them "transitional" or "intermediate" stages that DP thymocytes pass into, never a kind of DP thymocyte (0 of 8
  quotes sound). CD4-positive type I NK T cell secreting IL-4: papers call it NKT2 ("NKT2 cells are mainly CD4+",
  38040679), a name CL does not list. Mature CD14-positive dermal dendritic cell: papers describe CD14+ dermal DCs as
  the less mature subset; 1 seed, no quote.
- **Gr1-high myeloid suppressor cell's CL marker looks wrong.** CL gives it high Ly6C2; papers say Gr-1-high MDSCs are
  the granulocytic ones, Ly6G-positive and Ly6C-low ("G-MDSCs, which can be identified as CD11b+Gr-1hi or
  CD11b+Ly6G+Ly6Clow", 37058540; also 33430105, 33643317). No sentence supports the axiom, so no marker seed was
  pinned.
## 2026-12-17 (G3.21a-d-g: Alzheimer's links one paper short, read on Europe PMC sentence-search seeds)

- **Alzheimer's symptoms 9 -> 12 of 43 (dementia, confusion, generalized-onset seizure); steps unchanged (18 of 31);
  lowest share unchanged (genes, 13.7 percent).** Europe PMC's full-text index takes proximity queries
  (`"tangles confusion"~10`), which act as a sentence search: kept sentences naming both ends and a causal word, a
  person picked 19 seed papers for 5 links, and reading only those seeds brought 4 of 6 links to the 2-paper bar for
  about $2. Title search (G3.21a-d-e) found papers that report association; proximity search finds the causal
  sentence directly, though mostly in review background, often hedged or citing another paper. Language impairment
  (every hit is an association) and N-glycan hyperglycosylation (one paper in the field) stay short.
  `docs/g3-joins.md`, "G3.21a-d-g".
## 2026-12-17 (G3.21a-d-e: Alzheimer's links one paper short, read on hand seeds)

- **Alzheimer's symptoms 7 -> 9 of 43 (apraxia, sleep-wake cycle disturbance); steps 17 -> 18 of 31; lowest share
  unchanged (genes, 13.7 percent).** Seeding four short links with clinicopathological and tau PET papers found by
  title search, then reading only those seeds, joined 3 of 4 for about $1. Most hand-picked papers still report
  association ("associated with", "correlation"), which the Opus check turns down; the joins rest on the few that
  say tau or atrophy explains or contributes to the sign, two of them hedged. Language impairment and confusion stay
  short. `docs/g3-joins.md`, "G3.21a-d-e".
## 2026-12-17 (G3.15ad-b, G3.15ad-a-fabry: a checklist symptom that is a skeleton step)

- **Cystic fibrosis symptoms 5 -> 8 of 21 (lowest share 23.8 -> 38.1 percent, still set by symptoms); Fabry 19 -> 20
  of 67 (28.4 -> 29.9 percent). No other disease moved; G3 stays 0 of 10 large, 2 of 100 small.**
- **The rule (`scripts/coverage/g3.py`, `step_symptom_reached`):** a checklist symptom that resolves to a skeleton
  step entity (by the same ontology term, or a row in `data/diseases/mappings/<slug>.tsv`; never by name alone)
  joins when a qualifying branch (every link at the quote bar) holds an effect link whose target is that step. A
  first step counts through its joined gene's link. A branch that starts at a drug, being a branch's start, and an
  `isA` link into the step do not count. The step stays a step: branches ending at it do not count as symptom
  branches for the steps share, so steps are unchanged (CF 15 of 29).
- **Joined:** bronchiectasis (reached by chronic bacterial infection and airway remodeling, 1 sound paper each),
  exocrine pancreatic insufficiency (pancreatic duct obstruction, 4 papers; tissue destruction, 1), malabsorption
  (the step "Fat Malabsorption", a kind of malabsorption in HPO: HP:0002630 is_a HP:0002024; 5 papers from exocrine
  pancreatic insufficiency), and Fabry's reduced alpha-galactosidase A activity (step 1, by the GLA link, 4 papers).
- **No step carries the symptom's own ontology term today**: DisMech grounds these steps with `BIOLEAN:` ids or GO
  terms, so every join here rests on a hand mapping row. Name matches across the registered models: also
  phenylketonuria's hyperphenylalaninemia (no statements yet) and type 2 diabetes's insulin resistance (already
  joined as a skeleton symptom).

## 2026-12-17 (C16: Attack2.Neurogenesis at a third of the memory)

- **Peak memory 17.3 GiB -> 6.0 GiB; build time 30 min -> 35 min; every theorem and statement unchanged.** Measured on
  `scripts/dev/lake.sh build BioLean.Stress.Attack2.Neurogenesis` under `/usr/bin/time -v`, real rebuilds: before
  30:03 wall, 18,192,472 kB peak resident; after 35:10 wall, 6,248,744 kB. CPU time rose from 1,681 s to 2,034 s.
- **What drove it: one `decide +kernel` over a whole list.** Each of the 67 theorems was checked alone (every other
  proof `sorry`): the file without proofs takes 12 s and 3.3 GiB, and peak grows with the size of one kernel
  computation, roughly 70 MB for each second it runs. Six theorems alone passed 9 GiB: `one_out_S2` 18.4,
  `one_out_all` 17.6, `cycle_flips_S1_S4` 15.9, `cycle_flips_S2_all` 13.0, `one_out_S1S2S3` 10.6, `hard_calls_human`
  9.9. Memory falls back between theorems, so splitting the module would not have helped: one theorem was the peak.
- **The fix: `decide_each`,** a tactic in the module that splits a list equation (or a conjunction of them) into one
  equation per entry and runs `decide +kernel` on each. `decide +kernel` adds each proof as its own auxiliary lemma,
  so each entry is its own kernel check, and the kernel's caches are freed between them. Each entry also gets a fresh
  heartbeat budget: split inside one theorem without it, a later entry ran out of the theorem's 200,000 heartbeats
  (the kernel's work on the earlier entries appears to count against them). Applied to the 20 heaviest theorems;
  `one_out_S2` alone: 18.4 -> 5.5 GiB. The cost is the shared work each entry now repeats (the 5 extra minutes).

## 2026-12-17 (G3.21a-d-b: Alzheimer's symptoms rerun on Europe PMC)

- **Alzheimer's symptoms stay where they were (5 of 43, 6 after G3.21a-d-c); the rerun on Europe PMC deepened the joined links but joined nothing new.**
  Europe PMC's search returns mostly different papers from PubMed's, so a rerun that replaces the PubMed reads loses
  sound evidence it never re-read (here symptoms would fall to 3 of 43). Use `--keep-earlier --search-anyway` so the
  new reads add to the old. Two Opus-sound quotes that would have joined dementia and covered step 29 were rejected
  on review: one is a background hypothesis its paper tests and finds stronger correlates than (7566338), one only
  cites another paper (42680959). A refuting quote from temporal lobe epilepsy (42329679) was rejected too.
  `docs/g3-joins.md`, "G3.21a-d-b".

## 2026-12-17 (C15: Attack2 one module at a time)

- **`scripts/dev/lake.sh attack2` builds the opt-in `Attack2` target one module per lake call.** It builds the four
  outside imports in one call, then the 19 modules alone, in import order (`tsort` over their `import` lines). Lake
  runs independent modules side by side, which is how 01b-E17 saw Neurogenesis beside Rediscovery and Weights10a.
- Measured with a 5-second sampler of every `lean` process: never more than one at a time. Forced real rebuilds by a
  temporary comment (reverted): `Attack.Neurogenesis` 402 s, peak 10.0 GB resident; `Attack2.Neurogenesis` 1,786 s
  (30 min), peak 17.3 GiB resident (`/usr/bin/time`), the other 18 restored from the cache. Even alone it left
  2.1 GiB available, because the rest of the machine held about 11 GB; a cached run of all 20 steps takes 54 s.
- A trailing comment in `Attack.Neurogenesis` rebuilt it but not `Attack2.Neurogenesis`: Lake keys a dependant on
  the import's compiled output, not its source, so a comment-only change does not cascade.

## 2026-12-17 (G3.21a-c: chains choose runs at the bar)

- **Alzheimer's steps 1 to 15 of 31; no other disease moves.** `skeleton_chains.py` chose each chain's run by
  structure alone, so on Alzheimer's dense, cyclic skeleton the longest run passed a link below the 2-paper bar and
  failed whole. It now also chains over the links at the bar alone (sound papers counted as `g3.py` counts them) and
  writes such a run where it reaches a step no written run at the bar reaches: 8 new derivations, all into memory loss
  (for example amyloid plaque -> neuroinflammation -> vascular dysfunction -> synaptic dysfunction -> memory loss).
  The other 13 skeleton diseases' Chains files are unchanged byte for byte. Symptoms stay 1 of 43: memory loss is
  still the only symptom link at the bar.

## 2026-12-17 (G3.24: full text from PMC when Europe PMC's full text is silent)

- **The block was a timeout, not a missing source.** On 2026-12-17 Europe PMC's search answered (slowly, about 17 s) but
  its full-text service timed out or answered busy. The evidence search already fell back to NCBI (PubMed esearch, PMC
  efetch for full text), but only on a 5xx answer: a timeout made each paper wait about 3 minutes and then read its
  abstract. Now a timeout counts as down too, and full texts fall back on their own, so the search stays on Europe
  PMC while PMC serves the full text. NCBI's BioC API was not added: it serves the same open-access set as PMC efetch
  (0 of 8 sampled papers whose PMC copy has no body had a BioC copy). `--refetch-pubmed` reruns searches cached from
  the PubMed fallback on Europe PMC, in place of deleting cache records by hand. `docs/g3-joins.md`, "G3.24".

## 2026-12-17 (G2.8h: classes for Reactome's last bare entities)

- **Reactome reactions stated in full with a paper: 1,677 to 1,779 of 1,917 (87.5 to 92.8 percent).** The 15 bare
  entities G2.8c could not class now have a class chosen by hand, with a reason each: "MV dsRNA intermediate form",
  which Reactome links to DNA, is double-stranded RNA (29 reactions; a report to Reactome is drafted); five cell
  surfaces are GO's cell surface and so components, not molecules; the antigens are protein, polypeptide, unfolded
  protein, glycan, antigen or phosphoantigen; the unknown TLR10 ligand stays "molecular entity", which is all that is
  known. 110 reactions lose "entity with no id", 102 become lossless. 37 such reactions remain (viral RNAs with a
  shared sequence record; a proposal is written). `docs/g2-reactome-import.md`, "G2.8h".

## 2026-12-17 (G2.18g: mouse sorting gates, sample of 10)

- **0 of 10 group-F cells gained all three quotes; the cells share stays 261 of 576.** These are ImmGen's mouse
  sorting gates (Ly49 and CD94 NK subsets, MHC-II monocyte splits, langerin and CD103 dendritic cells). Papers write
  about them, but only under the gate's name: "Ly49H(+)NK1.1(+) NK cells" or "Ly6C+MHCII+ monocytes" says nothing
  the name does not already say, so Opus turns down the lineage and marker quotes. Functions were easier (5 of 10 cells
  got one). Four cells got two of three. By rule 5 the other 59 group-F cells are left alone. They could only count
  if a name-entailed lineage and marker were allowed (G2.16f, Blocked on Dan).

## 2026-12-17 (G3.22: the join bar counts each supporting paper once)

- **No merged gene count moves.** The counters already took supports only; a preprint and its article now count as
  one paper (`data/evidence/paper_versions.tsv`, filled from PubMed's preprint `UpdateIn` links). Of 3,783 PMIDs in
  the evidence, 6 are preprints and none sits beside its own article on a link. Seven gene links in RA, type 2
  diabetes, asthma and CAD reach 2 papers only if a refute is counted; none is claimed joined. Detail:
  `docs/g3-joins.md`, "G3.22".

## 2026-12-17 (G3.17d: Alzheimer's 28 GO-placed genes, open search)

- **Alzheimer's genes 0 to 10 of 51 at the 2-paper bar.** ADAM10, ABCA7, BIN1, SORL1, PICALM, ABI3, APH1B, PLCG2, MME
  and PSEN1 join (300 papers, PubMed abstracts only since Europe PMC was down, Opus recheck; 44 sound quotes, 40
  supporting and 4 refuting). PSEN2 and GRN have one paper each, CD33 one paper each way, 15 genes none. The first
  write-up said 12: it counted CD33 (one supporting, one refuting) and GRN, whose two papers are one article and its
  own bioRxiv preprint (36865171 turned down as a duplicate of 37974165). No person has checked the marks.
  `docs/g3-joins.md`, "G3.17d".

## 2026-12-17 (G3.15ac: Rett syndrome, autistic behaviour and absent speech)

- **Rett syndrome's lowest share 17.4 to 21.7 percent (symptoms 8 to 10 of 46).** Hand seeds from a PubMed sentence
  search (Europe PMC down) joined autistic behaviour (spine loss leads to autism-like behaviour, 34781058, 33550075)
  and gave the soma-size step's incoming link 2 sound papers (16446138, 27781091). A G3.15b turn-down of absent
  speech's one quote (24605086) was wrong: its second sentence names impaired synaptic plasticity and network
  dysfunction as the cause, so it is undone. Bruxism, global developmental delay and secondary microcephaly stay
  short, and step 7 with microcephaly. Detail: `docs/g3-joins.md`, "G3.15ac".

## 2026-12-17 (G3.20: ChEMBL targets do not pick a treatment's step)

- **The automatic route agrees with the hand pick for 2 of 10 sampled treatments (bar: 8), and for 36 of 175 over every
  hand-joined treatment that names a step.** The route is ChEMBL's target and action, joined to steps through GO
  (`chembl_target_steps.tsv`, `gene_steps.tsv`). It fails because GO annotates the target's own process, not the disease
  event the drug changes (96 drugs: no step reached, or another step), because a target reaches a median of 4 steps with
  nothing to rank them (21), because the target is in a pathogen or is not a protein (28), and because ChEMBL has no
  mechanism (13). Not built; `data/diseases/joins/treatment_step_check.tsv` stays as a hint. `docs/g3-joins.md`,
  "G3.20".

## 2026-12-16 (G3.4d: six marked step terms that do not name their step)

- **6 more steps are local; no G3 share moves.** G3.12g read the 82 steps whose one term DisMech marks INCREASED,
  DECREASED or GAIN_OF_FUNCTION and listed 6 where the term may not be the step. All 6 are a part, cause or consequence
  of the step, so each has a `local` row in `data/diseases/step_terms.tsv` (6 rows, a reason each; local
  `.relatedTerm` steps 33 to 39 of 430): alpha-mannosidosis's "Immune deficiency and recurrent infections" (innate
  immune response; its quotes also cover T-cell and humoral immunity), Alzheimer's "Selective Vulnerability of RORB+
  Entorhinal Excitatory Neurons" (amyloid fibril formation, which is neither the vulnerability nor tau tangles), type 2
  diabetes's "Diacylglycerol Accumulation" (DAG-dependent kinase activity, its effect) and "Islet Amyloid Polypeptide
  Oligomer Proteotoxicity" (protein homooligomerization: a new toxic species, G3.12g's exception), colorectal
  cancer's "Liver Tropism and Hepatic Colonization" (cell migration) and Chediak-Higashi's "Accelerated Phase"
  (phagocytosis). The converter needed no change: a `local` row works on a marked term.
- **Alpha-mannosidosis's immune claims now read the right way round.** "innate immune response lowers recurrent
  respiratory infections" is now "immune deficiency and recurrent infections raises recurrent respiratory infections":
  the same sign in effect, stated on the step. 10 skeleton links and 1 symptom-placement link change claim; 5
  searched statements re-rendered from cache (`link_evidence.py review`, no search, no model call) with the same
  quotes, marks and beliefs. Type 2 diabetes's two links keep their claims (both read "lowers" either way); the other
  three diseases have no links file. Gene placements (`gene_steps.tsv`) read every DisMech annotation, not the
  grounding, so they do not move. `g3.py` prints the same report, text and JSON, before and after.
- **CLNK moves from RA's step 15 to step 1 (G3.4e).** Its meaning still read step 15 as leukocyte activation, the
  reading G3.4b retired. CLNK is an immunoreceptor adaptor for B-cell, T-cell and mast-cell receptor signalling, so it
  now claims "raises the autoimmune response" (step 1, lymphocyte activation). Unsearched and with no sound quote
  before, so no share moves.

## 2026-12-16 (G3.4c: a biomarker on a step's term; EOMES moved to cytokine production)

- **A link from a step to a biomarker on the same term no longer reads as the step raising itself.** Three skeletons
  had one: Smith-Lemli-Opitz (7-dehydrocholesterol accumulation to serum 7-dehydrocholesterol), phenylketonuria
  (phenylketone accumulation to phenylpyruvic acid, both phenylpyruvate) and, found by the scan, cerebrotendinous
  xanthomatosis (plasma and tissue cholestanol, on the term its ocular deposition step also takes). `convert` now
  gives such a biomarker a local id (DisMech calls each a readout of the step: the pool measured in serum, urine or
  plasma). No link was searched, so no measure moves. Rule 4 in `docs/disease-skeletons.md`.
- **EOMES's 3 sound quotes say IFN-gamma production, not synovial cellular heterogeneity.** Reread on disk (no
  search): siRNA knockdown in human CD8 T cells lowers IFN-gamma (17566017), EOMES knockout NK cells make less
  IFN-gamma and TNF (37279078), and a review says EOMES directly regulates perforin and IFN-gamma (42553973). Since
  G3.4b step 15 is the synovium's cell make-up, which none of them names, so EOMES moves by hand to step 2,
  inflammatory cytokine production, which all three state. The one quote against (EOMES lowers CD226 and so CD8
  T-cell activation, 42757465) names no cytokine and is turned down for the new link. RA's shares do not move (EOMES
  stays joined at 3 papers; step 15 still joins through cartilage and bone destruction); EOMES's statement goes from
  unsupported to established, and its 2 chains through step 15 become 7 through cytokine production.

## 2026-12-16 (G2.20a: the cell and inborn-error marks need no review rerun)

- **Nothing moves, and the rerun G3.18a asked for would have been wrong.** The 22 `immune_cells*` and `iei-steps`
  folders are the first of two votes: `cell_quotes.py pin` and `paper_steps.py` count a quote only when Haiku's row
  and Opus's row (the `-opus` folder) both mark it sound and supporting, and take study type, species and object from
  Opus's own row. So Opus already sets everything G3.18a found "left behind" (study type 44 rows, species 71, object
  7). A `review --recheck` merge would make Opus alone decide: it would add one quote (short-lived plasma cell
  carries MKI67, a mouse paper Haiku read as refuting). Species and object stay out of `VERDICT`; `link_evidence.py`
  now refuses `--recheck` on these folders. Rerun offline: `pin` and `paper_steps.py` leave their files unchanged
  (507 confirmed cell quotes; 28 inborn-error quotes), `import_cl.py --check` and `import_iei.py --check` pass. G2
  stays 45.3 percent (cells 261 of 576, 209 without mouse evidence; inborn errors 466 of 559).

## 2026-12-16 (G3.18a: the recheck's study type reaches the marks)

- **A recheck that keeps the mark but reads the study type otherwise now wins** (`apply_recheck`, `VERDICT`). Before,
  the first checker's study type stood, and with it the evidence weight (review 0.6, animal 0.7, human or cell 0.5).
  Opus is the better reader, so its study type counts. `review` rerun for all 33 disease statement files (no search,
  no model call): 58 statements change belief, by -0.200 to +0.100; 2 cross the 0.8 "established" line, both asthma:
  formoterol lowers bronchoconstriction rises to established (0.778 to 0.829) and CC16 loss raises Th2 signalling
  falls to unsupported (0.824 to 0.769). No coverage share moves: sound flags and marks are unchanged. Parkinson's
  human evidence 79 to 84. The run also rendered one quote G3.13i left out (Parkinson's cortical atrophy, 1 paper).
  Immune-cell and inborn-error step marks have the same gap (study type 44 rows; for cells also species 71 and object 7,
  which the fix leaves out) and were not rerun: G2.20a.

## 2026-12-16 (G3.15b: Rett syndrome, signed; search stopped by a Europe PMC outage)

- **Two Rett steps were on a GO term that is not the step**, as Fabry's sweat secretion was: glial injury of
  neurons on dendrite morphogenesis, and reduced neuronal soma size on neuron projection morphogenesis. Both are
  local now (`step_terms.tsv`); the three links they flipped read "raises" again, as DisMech states them. All 29
  meanings are written by hand (compound steps by part, D5 on every symptom).
- **MECP2 goes on step 2 (loss of MeCP2 epigenetic regulation) by hand**, as FXN in Friedreich ataxia: curated GO
  reaches no Rett step, since every step its terms touch is local.
- The paper fetch stopped at 17 of 29 links: Europe PMC answered 503 to every request from about 21:30 UTC. No
  share moved. `docs/g3-joins.md`, "G3.15b: Rett syndrome".

## 2026-12-16 (G1.13v: three retired A-level terms and Kimball's "bacterium" re-grounded)

- **Retired terms re-grounded by meaning, not by the ontology's replacement.** CL's replacement for animal cell and
  somatic cell is CL:0000000 "cell", which drops the word that matters. Animal cell is now cell in Metazoa (CL's own
  definition of the retired term); somatic cell and mitotic chromosome decondensation (GO retired it as spontaneous,
  no replacement) are local. Kimball's "bacteria" is Bacteria (NCBITaxon:2), not the unclassified taxon "bacterium",
  so "unclassified Bacteria" leaves the closure. The A-level read-back no longer says "adult somatic cells" for
  somatic cells (round 3's label, carried over by curie).
- **G1 98.0 to 97.7 percent (295 to 294 of 301).** 3 rows judged again; 3.2.1.1-1 goes to in part on 3 of 3 Haiku
  draws for its hedged claims (granum "in most cases", lysosome inputs "in some cases"), and a control on the old
  wording does the same: its earlier whole was the draws' luck. Opus calls all 3 whole. Facts stated 768 to 764.
  `docs/g1-judge.md`, "G1.13v".

## 2026-12-16 (G3.15b: cystinosis, signed and searched)

- **Cystinosis: symptoms 0 to 28 of 92 (30.4 percent), steps 0 to 7 of 7; the lowest share stays 0** until CTNS and
  cysteamine get join links. Ceiling on this skeleton: 44 of 92 symptoms. 64 links, 24 papers each (Opus queries and
  extraction, Haiku check, Opus recheck of all 262 quotes): Haiku 117 sound, Opus 176, the lead's D5 audit kept 146 on
  39 links and turned down 30, mostly narrower terms (hypophosphatemic rickets, primary hypothyroidism, end-stage renal
  disease, low-molecular-weight proteinuria). All 32 chains run from the root.
- **One step link is contested:** a 2026 mouse study finds the Fanconi syndrome comes from cystinosin's own role in
  proximal tubule cells, not from cystine storage (PMID 41876818), against a review that says storage harms the cells.
  All 19 renal chains pass through that link.
- **5 joins rest only on hedged quotes** (band keratopathy, visual impairment, hepatomegaly, hypogonadism, vomiting);
  symptoms would be 23 of 92 if a hedge never counts. Running the Europe PMC fetch alone first (`--pending`) took about
  10 minutes; the cut-off run of 2026-12-14 had raced other searches. `docs/g3-joins.md`, "G3.15b: cystinosis".
- **Landing audit:** 10 kept quotes reread, all pass. The 5 hedges are general statements, none a guess about one
  patient, so all stay under option (b). The contested link counts, as GPNMB and TAGAP did (one paper each way).

## 2026-12-16 (01b-E17: program 01b's case taxa imported and rescored)

- **Today's core on program 01b's 85 rows: 16 PASS, 11 FAIL, 42 SILENT, 16 INEXPRESSIBLE (18 PASS, 8 FAIL, 43
  SILENT before).** The 39 case taxa still outside the is_a closure are imported (13,591 to 13,758 terms, all new ones
  NCBITaxon). E17's prediction held: free narrowing gives three more species what they lost (yeast complex I,
  chimpanzee vitamin C synthesis, chicken teeth: SILENT to FAIL), and five loss records that used to refute are now
  fused with a narrowed generalisation below θ (L4, D02+, D04+, D07+, D09+: PASS to SILENT). Three true rows gain
  (LT1 lactation with the platypus, LT3 mouse vitamin C, D14- frog teeth: SILENT to PASS).
- **Program 01's 33 cases get better, not worse: (c) measured 5 R, 5 W, 23 S (3 R, 25 S before).** The new
  failures are all in the 01b rows built from known losses.
- **The specificity question grows.** "The more specific source wins" would now turn 12 rows to PASS (16 to 28), by
  inspection, not run. `docs/programs/01b-descent-sketch.md` section 5.9.
- Every case taxon is imported, so `Descent.lean` narrows from the target itself; the anchor stand-ins are gone and
  no number moved by dropping them. `collect_entities.py` now reads the case taxa from
  `data/stress/01b/lineages.tsv`. The clade fractions in `Examples/Transcription.lean` moved again (known cellular
  leaves 136 to 166); every verdict held.

## 2026-12-16 (01b-r: program 01b rescored after the closure rebuild)

- **Today's core on program 01b's 85 rows: 18 PASS, 8 FAIL, 43 SILENT, 16 INEXPRESSIBLE (19 PASS, 7 FAIL before).**
  Only D08 (icefish haemoglobin) changed verdict: with zebrafish in the is_a closure, zebrafish and human establish
  haemoglobin in Euteleostomi and free narrowing gives it to the icefish (withheld row: SILENT to FAIL); the
  family's loss record is then fused into contested (given row: PASS to SILENT). (b) and (b)+(k) do not move (the
  sketch uses NCBI lineages, not `IsA.lean`); program 01's scorecard does not move.
- **The rule-4 question is defeat by specificity.** A record on a clade strictly inside the generalisation's clade
  winning would turn 7 rows (L1, L2, D01+, D03+, D05+, D06+, D08+) from SILENT to PASS, by inspection, not run. It needs
  no retention default, so it is smaller than (k), but still non-monotone. For Dan. `docs/programs/01b-descent-sketch.md`
  section 5.8.

## 2026-12-16 (G2.18c lymphocyte lineage and G2.18b round 3: 4 cells gain)

- **Cells share 257 to 261 of 576 (44.6 to 45.3 percent; 207 to 209 without mouse); G2 is 45.3.** Lymphocyte joins on
  its lineage: exact-phrase search of Europe PMC full texts found "Lymphocytes are mononuclear leukocytes" (PMID
  36679773, human blood) and "Lymphocytes and monocytes are mononuclear leucocytes" (36343283); Haiku and Opus kept
  both. Mature basophil (CD25, "Normal mature basophils express CD25 ...", 36537621), splenic macrophage (CHRNA7,
  "Splenic macrophages express α-7 nicotinic acetylcholine receptors", 40613006) and nasal/bronchial-associated
  lymphoid tissue macrophage (F4/80, "NALT macrophages (CD11b+F4/80+)", 35196817, mouse) gain a marker.
- **The 5 cells' CL definition papers have no open full text**, so the second candidates came from phrase search for
  definition-style sentences ("mature basophils express", "splenic macrophages express", "NALT macrophages") instead.
  It finds a marker sentence where the cell's own name is common enough in full texts; for gut-associated lymphoid
  tissue macrophage and mesangial phagocyte it found none that names the cell (papers say "intestinal" or
  "glomerular" macrophages, the cell's kin or a wider group).
- The lead rejected the definition paper's own basophil phenotype (PMID 18466030, "basophils in control cases ... CD25
  (dim)") as about basophils as a whole, as for the 3 earlier basophil quotes.

## 2026-12-16 (G1.13t, u: the facts the closure rebuild lost, stated as claims)

- **G1 96.7 to 98.0 percent (291 to 295 of 301).** 3.3.4.1-7, 3.4.2-2, 3.4.2-7 and 3.8.4.3-2 are whole again for
  both judges after 12 claims state the facts G1.13s's ontology labels and fresh draws lost (minisatellite is a VNTR,
  the coding strand matches the mRNA, capillary beds lie close to every cell, the lymph drains the fluid that did not
  return, mRNA carries a sequence of codons, hydrogen bonds hold tRNA's clover leaf). Facts stated 762 to 768 of 780.
- **When an ontology label drops our word, state the link as a claim, not a label.** VNTR has no term in any pinned
  ontology (SO keeps it as a synonym of minisatellite), so it is local, `BLN:VNTR`, and the claims say minisatellite
  is one. 3.4.2-2 F3 stays Haiku's luck: two of three draws still miss it; Opus's tie-break calls it whole.
  `docs/g1-judge.md`, "G1.13t, u".

## 2026-12-16 (G3.12n: sickle cell disease, 27 of 28 symptoms, counts for G3)

- **Sickle cell symptoms 24 to 27 of 28 (85.7 to 96.4 percent); sickle cell is the 2nd small disease at 90 or more
  (G3 small 1 to 2 of 100).** Chest pain (sternal infarction named as the cause, 1869989), abdominal pain (sickling
  named as the usual cause, 20215064 and 4 more) and target cells (sequelae of asplenia, 31696780) joined. Target
  cells rests on one side sentence of a mouse paper that the two checkers parsed differently; without it, 26 of 28
  (92.9), still counting.
- **Iron deficiency anaemia stays unjoined and may be false for sickle cell disease:** the only quotes for it are about
  other haemolysis (PNH, a runner's foot strikes), and a sickle cell systematic review says haemolysis protects
  against it.
- **A person's sentence search of Europe PMC abstracts found in minutes what 29 to 51 searcher-read papers had not**:
  grep each hit's abstract for sentences holding both the symptom and its cause, then seed those papers. Worth trying
  first on other one-quote-short links. `docs/g3-joins.md`, "G3.12n".

## 2026-12-16 (G3.15q: Fabry disease, the 25 placed symptom links searched)

- **Fabry disease's lowest share 25.4 to 28.4 percent (symptoms 17 to 19 of 67).** Nephropathy (from podocyte injury)
  and autonomic dysfunction (from lipid storage in autonomic ganglia) join. A 24-paper search on each of the 25 short
  links found 18 new quotes; Opus called 6 sound and the lead's D5 read kept 2 (the other 4 named end-stage renal
  disease, kidney injury, sphingolipid metabolism or neuropathic pain, not the symptom itself). 12 links found no
  quote: papers list valve, tubule, telangiectasia and joint signs without a cause. `docs/g3-joins.md`, "G3.15q".

## 2026-12-16 (G3.10i: rheumatoid arthritis, nodules and raised ESR join; pneumonia and otitis media still short)

- **RA symptoms 19 to 21 of 36 (52.8 to 58.3 percent); genes (56.9) are RA's lowest share again.** Subcutaneous nodules
  (the autoimmune response, through rheumatoid-factor immune complexes) and raised ESR (plasma cells' immunoglobulins)
  reach 2 sound papers each. Recurrent pneumonia and chronic otitis media stay 1 short after 120 papers each.
- **Open-access full texts find general-mechanism sentences that abstracts leave out**, but only for terms the
  literature explains: the ESR quote sits in an RA paper's discussion. Neutropenia's link to one named ENT or lung
  infection is stated as a list of infections, not a cause of each.
- **The landing audit turned down 2 more quotes the checkers kept:** a lung-nodule quote (a neighbouring site, D5) and
  G3.10h's rejected ESR sentence cut one clause shorter, which both checkers passed again. Rejections key on the quote's
  text, so a shorter extract of a rejected sentence needs its own row.
- **The landing audit took chronic otitis media's one quote off (D5):** it names an acute middle-ear infection, the
  parent term, not the chronic form. Otitis now has no paper; the count does not change. The hedged nodule quote
  ("might be involved in the development of rheumatoid nodules") passes as hedged causal quotes did in G3.13f and
  G3.16e; its evidence is a borderline association (p = 0.044). `docs/g3-joins.md`, "G3.10i".
- `claude -p` takes its prompt on stdin (also fixed by PR 195; main's version kept).

## 2026-12-16 (G3.12m: sickle cell disease, 24 of 28 symptoms)

- **Sickle cell symptoms 11 to 24 of 28 (39.3 to 85.7 percent); still below the G3 bar (G3 small stays 1 of 100).**
  The search reached 26 of 28 (92.9), but the landing audit turned down the only quote on 2 links: chest pain (a case
  report "presumed" a vaso-occlusive crisis, no site named) and iron deficiency anaemia (a PNH case of iron lost in
  urine; a sickle cell review says haemolysis protects against it).
- **An Opus check of every quote, not only Haiku's sound ones, joined leukocytosis, which Haiku missed.** The lead's
  D5 read turned down 2 more Opus-sound quotes (a site neighbouring the chest; end-stage renal disease for renal
  insufficiency).
- **Jaundice no longer counts on raised bilirubin**: its meaning now asks for jaundice, icterus or yellowing itself.
- **`claude -p` with the prompt as an argument fails over 128 KiB** (six full-text papers); `model_calls.claude_cli`
  sends it on stdin. `docs/g3-joins.md`, "G3.12m".

## 2026-12-16 (G2.18d: batch 2 reviews round and batch 3 of the tissue cells)

- **Cells share 246 to 252 of 576 (42.7 to 43.8 percent; 198 to 202 without mouse evidence, after G2.18c's PR 189);
  G2 is 43.8.** A
  reviews-only reread completed 3 of batch 2's 9 short cells; 3 of 7 newly pinned group-C cells gained.
- **Group C is close to spent under D9.** 12 of the last 19 cells have no candidate their parent or child does not
  already hold (odontoclasts: TRAP and cathepsin K are the osteoclasts'; GO has no tooth resorption term; Peyer's
  patch follicular dendritic cell: HuBMAP gives its parent every FDC marker; exhausted T cell: PD-1 is its children's).
- **Rule 5 sample (Haiku then Opus):** Opus kept 7 of 16, 4 of 10 and 12 of 13 Haiku-sound quotes; the lead rejected 3
  more (a hedge, a child stand-in, a transcript profile).

## 2026-12-16 (G2.18c: lineage of the broad groupings by phrase search)

- **Cells share 243 to 246 of 576 (42.2 to 42.7 percent; 196 to 198 without mouse evidence); cells still set G2.**
  T cell, mature B cell and memory T cell gain a checked is_a quote and count. Their definition
  sentences sit in the introductions of open-access papers that reviews searches never ranked; exact-phrase search of
  Europe PMC full texts finds them (9 seed papers in `cell_lineage_seeds.tsv`). Haiku 7 of 8 sound, Opus kept 7; the landing audit rejected
  mononuclear phagocyte's ("the MPS ... a family of phagocytic mononuclear leukocytes" names the system and restates
  the cell's name, the G2.16f question). Mature B cell's "act as ... professional antigen-presenting cells" was kept:
  CL's parent is a class defined by that role.
- **Europe PMC's phrase search drops stop words** ("are", "as", "of"), so "myeloid leukocytes are" matches every
  "myeloid leukocytes". Only phrases with 3 or more content words ("T cells are a type of lymphocyte") filter.
- **Mononuclear phagocyte, myeloid leukocyte, immature T cell and immature alpha-beta T cell have no sentence that is not entailed by the
  name.** Papers gloss them ("immature T cells (thymocytes)"), they never place them. They wait on Dan's G2.16f
  question.

## 2026-12-16 (G2.18d: reviews round and batch 2 of the tissue cells)

- **Cells share 231 to 243 of 576 (40.1 to 42.2 percent; 188 to 196 without mouse evidence).** 4 of the 8 batch-1
  cells left short gained from a reviews-only reread (48 papers per statement), and 8 of 17 newly pinned group-C cells
  gained a marker and a function. With PR 183 landed, cells set G2 at 42.2. The new cell functions also state 2
  processes nothing else did (natural killer cell mediated cytotoxicity directed against tumor cell target, peripheral
  tolerance induction): processes 311 to 313 of 662 (47.0 to 47.3).
- **Reviews find what primary papers miss for marker and function, but not D9's problem cases.** The reviews round
  confirmed FAS on stem cell memory CD8 T cells, CD69 on lung resident memory CD8 T cells, LYVE1 and blood-brain
  barrier regulation on border associated macrophages, and self-renewal on stem cell memory CD4 T cells. Placental
  resident macrophage still has no marker: every CD14 quote, primary or review, names Hofbauer cells, its child.
- **Under D9, the hard cells are the ones whose kin hold the obvious candidates.** Of the 36 unpinned cells, 19 were
  left for later: CNS macrophage's phagocytosis belongs to its child microglia, tissue-resident macrophage's to its
  parent macrophage, exhausted T cell's cytokine and cytotoxicity candidates to its CD4 and CD8 children.
- **Rule 5 sample (Haiku then Opus):** Opus kept 30 of 44, 22 of 39 and 36 of 40 Haiku-sound quotes; the lead
  rejected 5 more (child or parent stand-ins, a hedge, a "low expression" comparison). The `claude` CLI worked again,
  so every call ran through it, 5.71 USD in all as the CLI reports it.

## 2026-12-16 (G3.10h: rheumatoid arthritis, the last 4 symptoms one paper short)

- **RA symptoms 17 to 19 of 36 (47.2 to 52.8 percent); genes (50.0) are now RA's lowest share.** Joint swelling and
  limitation of joint mobility reach 2 sound papers, each by seeding a paper that one link's search found into the link
  its quote states. Second steps for subcutaneous nodules (the autoimmune response, immune complexes) and raised ESR
  (plasma cells' immunoglobulins) found 2 papers each, but the landing review turned one down on each: a nodule quote
  about nodules inside bone (a neighbouring site, D5; the same quote was turned down on another link in G3.10d), and an
  ESR quote that says the rate is "determined by" immunoglobulins without naming a raised rate or a direction. Both stay
  1 paper short. Cytokines to joint swelling found nothing in 48 papers. `docs/g3-joins.md`, "G3.10h".


## 2026-12-16 (G3.10e: rheumatoid arthritis's Felty infections as symptom-to-symptom links)

RA's lowest share (symptoms) rose from 36.1 to 47.2 percent (13 to 17 of 36). The 8 Felty-syndrome infections follow
from the low neutrophil count (a joined symptom), not from a DisMech step, so each is a symptom-to-symptom link
*neutropenia raises <infection>* chained onto the neutropenia derivation by `viaPhenotype` (as G3.13 chains Parkinson's
signs onto a step). All-Opus search through the pending route (CLI login still expired): 4 joined (recurrent infections,
immunodeficiency, recurrent respiratory infections, sinusitis), 2 one paper short (recurrent pneumonia, chronic otitis
media), 2 with none (rhinitis, recurrent pharyngitis). The causal literature naming neutropenia and one specific ENT
infection is thin; the general "neutropenia predisposes to infection" statements are abundant. The 3 unjoined symptoms
that are a step or the disease itself (autoimmunity = step 1, the term "Rheumatoid arthritis", TNF secretion = step 2)
need a mapping-row rule to count: question for Dan. `docs/g3-joins.md`, "G3.10e".

## 2026-12-16 (G2.19a, b: processes from other libraries and other GO evidence codes)

- **Processes share 258 to 311 of 662 (39.0 to 47.0 percent); G2 39.0 to 40.1 percent, set by cells again.** As the
  route study predicted, to the process. 32 processes came from statements already in Lean in other libraries (20 with
  their own papers, 12 by a CL axiom with its cell's definition paper) and 21 from human GO lines filed as author
  statements or by similarity (NAS, TAS, ISS, IC) with a paper.
- **The author-statement lines are a third of what GO says with a paper about the immune branch** (1,434 of 5,032
  lines) and carry 377 gene products with no experiment at all. They are kept apart from the genes list and keep their
  own GO code and evidence kind, so a reader can drop them.
- **The route study's split is now code** (`import_go.py --gaps`) and reproduces its nine groups exactly from pinned
  files. Cells and processes now sit 7 points apart, so cells set G2 until G2.18's cell tasks land.

## 2026-12-14 (G1.13s: the is_a closure rebuilt on the pinned releases)

- **652 of the 702 non-local A-level curies are now in the is_a closure (459 before), and 3 more are recorded as
  retired.** `used_curies.json` dated from program 01 (1,534 used); collected again it holds 17,600, 7,233 of them in
  the ten imported ontologies, so the closure grew from 3,588 terms and 4,897 edges to 13,532 and 19,477. Same pinned
  releases (GO 2026-07-26 from an old scratchpad copy, the rest from their dated release URLs; every `data-version`
  matches); the old inputs reproduce the old files byte for byte. NCBITaxon is the exception: OLS4 keeps no old release,
  so 735 new taxa come from 2026-11-09 and the version line now says so. The 47 still missing have no imported source
  (ENVO 13, PO 8, TAXRANK 8 and 9 other ontologies) or no numeric id (PR:P01275).
- **One tree literal of 13,532 nodes overflows Lean's compiler; 16 subtree definitions do not.** `IsA.lean` builds in
  53 s (2 GB); the tests' counts are pinned at the new size.
- **G1 98.0 to 96.7 percent (295 to 291 of 301).** 15 rows' read-backs changed (14 by a label, 1 by a selector
  addition) and were judged again, one call per subagent. Two losses come from the labels: "minisatellite (variable
  number tandem repeat, VNTR)" now reads "minisatellite", so 3.8.4.3-2 no longer states the general VNTR fact for
  Haiku, and "pre-mRNA" now reads "protein_coding_primary_transcript", so 3.4.2-7 loses F3 for both judges. 3.3.4.1-7
  (Haiku only) and 3.4.2-2 are fresh draws on facts the swaps do not touch. Batched calls first gave different
  verdicts on 3 of the rows, which is why the house rule says one call per subagent. `docs/g1-judge.md`, "G1.13s".
- **Pinned "not in the closure" findings in 9 files were staleness, not vocabulary gaps.** The stress and prototype
  files declare the terms they pinned as unknown, so a fresh used-curie list brings them in: all 27 GradeTerms taxa (18
  were "a vocabulary gap"), Ectocarpus, the macaque genus, 7 of program 01b's 46 case taxa, the area postrema slip (now reads as inferior cerebellar peduncle), CL:0000595,
  alpha-D-glucose and glucose phosphate is_a glucose, and GO:0043085, so SchemaGaps D11's union now has its least upper
  bound. Pins updated with dated notes. The M4 clade fractions moved (cellular organisms' known leaves 71 to 137;
  Metazoa bracketing 1/512 to 1/768) and every verdict held: clade fraction measures biolib's vocabulary as much as
  the sample.
- **One descent case got worse, as program 01b's E17 predicted.** 7 of its 46 missing taxa are now in the closure.
  With zebrafish known, notothenia, zebrafish and human establish haemoglobin in Actinopterygii, so the false
  "the icefish has haemoglobin" is established with its loss record withheld (D08-; was unsupported) and contested with
  it given (D08+; was refuted). No other row of the 30 moved. `docs/programs/01b-descent-sketch.md`, section 6.
- **Kimball grounds "bacterium" as NCBITaxon:1869227**, an unclassified taxon literally named "bacterium", not Bacteria;
  it pulls "unclassified Bacteria" into the closure.
## 2026-12-14 (G3.13i: Parkinson's, links for the symptoms that had none)

- **Parkinson's symptoms 30 to 33 of 58; lowest share 51.7 to 56.9 percent (symptoms still set it).** Of the 20
  checklist symptoms with no link, 6 are not features of Parkinson's (pyramidal signs, ataxia, myoclonus), 5 have no
  step with a literature that names them, and 9 are reachable. 8 got a link; 3 joined: spastic/hyperactive bladder
  (striatal dopamine loss causes detrusor overactivity, 2 hedged papers), postural tremor (basal ganglia output, 2
  reviews of the dimmer-switch model) and neuronal loss in the CNS (alpha-synuclein aggregation, 4 animal or cell
  papers).
- **Quotes already found settle links before any search.** The bladder and neuronal-loss links joined on papers an
  earlier search had quoted for another link, read as seeds.
- **Chronic constipation fails D5.** "Constipation precedes motor symptoms by years" is early onset, not chronic
  constipation; Opus accepted 2 such quotes and both were rejected by hand.
## 2026-12-14 (G2.18b batch 2: markers for the rest of the marker-only cells)

- **Cells share 217 to 231 of 576 (37.7 to 40.1 percent; 179 to 188 without mouse). Cells now pass processes (258 of
  662, 39.0 percent), so G2 rises from 37.7 to 39.0 percent and processes set it.** 14 cells gained a quoted
  candidate marker: multinucleated giant cell (CD68), mature NK cell (CD57), tonsillar macrophage (CD68), choroid
  plexus macrophage (CD163, CD206), thymocyte (RAG2), effector T cell (KLRG1, CX3CR1), dendritic epidermal T cell
  (Thy-1), type II NK T cell (PLZF), Be1 (IFN-gamma) and Be2 cells (IL-4), large pre-B-II cell (cytoplasmic mu chain),
  mature microglial cell (TSPO, HLA-DR), intestinal intraepithelial lymphocyte (CD8) and cycling CD4 T cell (TOP2A).
- **Haiku called 45 new quotes sound, Opus kept 36, the lead rejected 3.** Two said "basophils" for the mature
  basophil (its parent, a broader population); one, meningeal macrophage's LYVE1, lost its row on rebase because
  G2.18d had pinned LYVE1 on its parent border associated macrophage (D9 across two batches run in parallel).
- **Rereading to 48 papers helped 3 of 7 cells** (mature NK, intestinal IEL, cycling CD4); 4 cycling cells' searches
  ran dry at 9 to 32 papers, so more papers cannot help them.
- **D9 has a gap**: a parent marker given as a PR family term whose definition names no human gene (mature NK T
  cell's "KLRB1-like protein") is not matched by gene, so type II NK T cell's CD161 passed the code; it was left
  out by hand.

## 2026-12-14 (G3.13g: Parkinson's, the symptom links still short)

- **Parkinson's symptoms 27 to 30 of 58; lowest share 46.6 to 51.7 percent (symptoms set it).** Dystonia, monotonic
  speech and visual hallucination join. Two of the three came from quotes already found for another link (a monopitch
  sentence read for weak voice, a visual hallucination sentence read for hallucinations): check every found quote
  against every link's symptom before searching.
- **Visual hallucination is contested.** 3 papers report a correlation with Lewy pathology; a 2010 review says most
  studies failed to correlate Lewy body density with visual hallucinations.
- **Two meanings decided.** Levodopa improving "motor symptoms" is not dopa-responsive parkinsonism (a drug mechanism,
  and a broader target). Nigral gliosis restates neuroinflammation unless a quote names the signal (cytokine,
  microglial mediator) that produces it. Under both, an all-Opus search found nothing sound.
- **The 8 left are narrow signs** (pill-rolling tremor, cogwheel rigidity, shuffling gait, mask-like facies, leg
  dystonia, hypomimic face) or a syndrome plus a drug response. Pill-rolling tremor has 27 found quotes, all saying
  rest tremor. More search will not close them; the is_a rule under Blocked on Dan would.

## 2026-12-14 (G2.18d batch 1: tissue cells with a paper but no marker or function)

- **Cells share 207 to 217 of 576 (35.9 to 37.7 percent; 172 to 179 without mouse).** 18 of the 54 group-C cells
  (the ones whose CL definition papers are open access) got a candidate marker and a candidate function, pinned from
  the definition and its papers read in full text. 10 gained both with a checked quote: Hofbauer cell (CD163;
  angiogenesis), lung resident memory CD4 T cell (CD103; defence against influenza), lung interstitial macrophage
  (CD11b; antigen presentation, tissue remodelling), preplasmablast (IL-6R; proliferation), lipid-associated
  macrophage (LPL, CD9; lipid storage), decidual macrophage (DC-SIGN; implantation), age-associated B cell (CD11c,
  T-bet; antigen presentation, TLR7), liver-resident NK cell (CXCR6, CD49a; cytotoxicity), uterine NK cell (CD9;
  pregnancy) and monocyte-derived Kupffer cell (CLEC4F; repair).
- Markers: 90 quotes, Haiku called 48 sound, Opus kept 32. Functions: 68 quotes, Haiku 31, Opus 23. The lead read
  rejected 4 more: two placental-macrophage CD14 quotes that are about Hofbauer cells, its child (D9); a "lower CLEC4F"
  comparison; and multinuclear osteoclast's only function quote, which is about osteoclasts as a whole (D9), so that
  cell does not count.
- **D9 shapes the pick, not the result here:** the code refused no row, because each was chosen around the kin's
  markers and functions (CD69 for the CD4 lung resident memory cell is its parent's HuBMAP marker, CD103 is the CD8
  one's child's, bone resorption is osteoclast's). It leaves the CD8 lung resident memory cell with few markers to try.

## 2026-12-14 (G2.18b batch 1: markers for the marker-only cells)

- **Cells share 191 to 207 of 576 (33.2 to 35.9 percent; 159 to 172 without mouse).** 16 of 23 group-B cells
  searched gained a quoted candidate marker: Tr1 (CD49b), M1 macrophage (iNOS, CD80), T-helper 22 (CCR10), group 1, 2
  and 3 innate lymphoid cells (T-bet, GATA-3, IL-23R), type I NK T cell (V-alpha 24, PLZF), intraepithelial lymphocyte
  (CD103), double negative T regulatory cell (CD3), migratory dendritic cell (CCR7), and cycling T, NK, plasma,
  monocyte, macrophage and CD8 T cells (Ki-67 or TOP2A). 123 quotes, Haiku called 64 sound, Opus kept 51; the lead
  rejected one more (a Ki-67 share among all alveolar macrophages, not cycling ones).
- **D9 bites hard on well-known cells**: it refused 7 of 33 rows tried. A cell's textbook marker is often already a
  HuBMAP or CL marker of its parent or child: helper T cell's CD4 (T follicular helper cell's HuBMAP row), mucosal
  mast cell's tryptase (mast cell), ILC3's KIT and AHR (its human child), ILC2's ST2 (its mouse child), mature NK
  cell's NKG2D and NKG2A (natural killer cell). The cycling cells form chains (cycling T cell above cycling CD4, CD8
  and gamma-delta T cells), so Ki-67 can sit on only one level of a chain; TOP2A took the next.
- **Single-cell atlas cells are easy to quote, tissue-placed ones are not.** 6 of 10 cycling cells gained a marker
  from cluster-annotation sentences ("cycling T cells (CD3+MKI67+)"); intestinal intraepithelial lymphocyte, mature NK
  cell and 4 cycling cells did not.

## 2026-12-14 (G2.18c: broad groupings, candidate markers and a review lineage round)

- **Cells share unchanged at 191 of 576 (33.2 percent; 159 without mouse).** Seven of the 12 broad groupings pinned
  gained a quoted marker (Haiku called 18 quotes sound, Opus kept 17): T cell (CD5), mononuclear phagocyte (CSF1R, a
  mouse sentence), myeloid leukocyte (CD33), mature B cell (BAFF receptor), immature alpha-beta T cell (pre-TCR
  alpha), memory T cell (CD95) and immature T cell (RAG1). Cells with lineage, marker and function (paper aside)
  210 to 217. None gained a lineage quote, so none counts.
- **Reviews do not state these cells' lineage.** The new `cell_quotes.py candidate-lineage` round (12 is_a
  statements, reviews only, 24 papers each, no seeds) gave 4 Haiku-sound quotes; Opus kept 1, and the lead rejected
  it: "immature T cells ... namely CD4+CD8+ double-positive T cells" gives T cell only through the cell's own name,
  which is the name-entailed is_a question waiting on Dan (G2.16f). "T lymphocytes (T cells) are the major cell
  components of the adaptive immune system" is the same case. A yes there (count name-entailed is_a beside the share)
  would decide T cell, immature T cell and immature alpha-beta T cell at once.
- **D9 refused the textbook markers of three groupings**: CD3 for T cell (CL gives CD3E to its children), IgM and IgD
  for mature B cell (its children carry IGHM and IGHD; the definition's "IgD" is not the gene symbol), CD45RO for
  memory T cell (PTPRC is on its children). The candidates pinned instead are true but less defining.
- **No sound marker quote in 24 papers** for professional antigen presenting cell (CIITA), lymphocyte, PBMC and
  splenocyte (CD45) and lymphoblast (CD71). Not pinned: 6 cells whose only function is CL's own (no paper), and
  mononuclear leukocyte, bone marrow mononuclear cell, fetal thymocyte and resting double-positive thymocyte (no
  marker of their own that D9 allows, or a mouse sorting gate).

## 2026-12-14 (G2.18a: candidate markers)

- **A cell with no CL marker axiom and no HuBMAP row can now take a marker from a checked quote**, as G2.17h let
  cells take a function: `data/immunology/cell_marker_candidates.tsv` pins a PR protein or HGNC gene per cell by
  hand, stated as `cell expresses marker` only once Haiku and Opus pass a quote. The code ceiling (cells with any
  marker route) is no longer fixed at 379: it is 379 plus the cells pinned (382 with the 3 seeded).
- **Cells share 189 to 191 of 576 (32.8 to 33.2 percent; 157 to 159 without mouse)**: plasmacytoid dendritic cell
  (CD123, 4 quotes, 3 human) and M2 macrophage (arginase-1, 7 quotes, 1 human). One search round on two cells: 22
  quotes, 12 Haiku-sound, 11 kept by Opus (it turned down "Arginase 1-positive M2-like macrophages were detected" as
  naming a marker-defined subset, not stating the type's marker).
- **D9 in code: no candidate may be a marker of the cell's CL parent or child**, compared by human gene (so an HGNC
  id, or a species form of a kin's PR term, counts), from CL, HuBMAP or another candidate row. One exception: the
  cell's own CL definition names it. Plasmacytoid dendritic cell needs it (its three CL children carry CD123 and its
  definition says "CD123-positive"). Group 3 innate lymphoid cell's RORC was refused: its human child has a HuBMAP
  RORC row, and CL's definition says "RORgt", which is not a name PR gives RORC.

## 2026-12-14 (G3.15o: Fabry disease, the Haiku turn-downs read by Opus)

- **Fabry disease's lowest share 23.9 to 25.4 percent (symptoms 16 to 17 of 67); steps 15 of 18 as before.** Opus
  rechecked all 300 quotes with no new search and calls 80 of Haiku's 187 turn-downs sound. Nausea and vomiting joins
  (G3.15r). A D5 read kept 20 of the 26 new symptom and readout quotes; one rejected list sentence would have joined
  cataract. No Fabry join rests on a sentence about another disease. `docs/g3-joins.md`, "G3.15o: Fabry".

## 2026-12-14 (G3.15o: Friedreich ataxia, the Haiku turn-downs read by Opus)

- **Friedreich ataxia's lowest share 5.3 to 7.0 percent (symptoms 3 to 4 of 57); steps 5 to 6 of 9.** Opus rechecked
  all 108 quotes with no new search and calls 11 of Haiku's 71 turn-downs sound. Hypertrophic cardiomyopathy joins
  on a Friedreich ataxia review, with step 7 (cardiomyocyte mitochondrial injury); a D5 audit kept 3 of the 5 new
  symptom quotes (rejected: ataxia from pooled peripheral structures in SCA3; scoliosis from a debated hypothesis).
- **Optic atrophy still rests only on sentences about LHON and dominant optic atrophy** (G3.15s), now 2 of them. A
  strict D5 line would take the symptoms share from 7.0 to 5.3 percent. `docs/g3-joins.md`, "G3.15o: Friedreich".

## 2026-12-14 (G3.15o: adrenoleukodystrophy, the Haiku turn-downs read by Opus)

- **Adrenoleukodystrophy's lowest share unchanged at 2.2 percent (symptoms 2 of 92; steps 3 of 10).** Opus
  rechecked all 155 quotes with no new search and calls 29 of Haiku's 111 turn-downs sound; 19 links meet the bar
  (17 before). A D5 audit kept all 10 new symptom quotes.
- **A new chain reaches spastic paraplegia but does not count.** It ends at the skeleton's HP:0007020 (progressive
  spastic paraplegia); the checklist has HP:0001258 and HP:0007199, and `g3.py` needs an exact term or a mapping row.
  Mapping both would give symptoms 4 of 92 and steps 5 of 10 (not done; G3.15x).
- **0 of the 2 joined symptoms rest only on quotes about another disease** (1 before, G3.15s): hyperpigmentation
  gains a general sentence and one from an X-ALD paper. `docs/g3-joins.md`, "G3.15o: adrenoleukodystrophy".

## 2026-12-14 (G3.15o: Gaucher disease, the Haiku turn-downs read by Opus)

- **Gaucher disease's lowest share 4.8 to 6.8 percent (symptoms 7 to 10 of 147); steps 13 to 16 of 21.** Opus
  rechecked all 206 quotes with no new search and calls 51 of Haiku's 151 turn-downs sound. Seizure, global
  developmental delay and dysphagia join; a D5 audit kept 22 of the 24 new symptom quotes.
- **No joined Gaucher symptom rests only on quotes about another disease** (G3.15s). Splenic sequestration to
  thrombocytopenia now has a Gaucher quote beside its 6 from other diseases.
- **Chaining kept only the longest run per root**, so a newly sound link could drop a step from the measure (Gaucher's
  stromal secretome). Shorter runs through an otherwise uncovered step are now written too; Fabry disease gains step
  14 (14 to 15 of 18). `docs/g3-joins.md`, "G3.15o".

## 2026-12-14 (G3.15u: alpha-mannosidosis's own sentences)

- **Alpha-mannosidosis papers name its signs but not their causes.** Rerunning the 9 symptom links that rest on
  other diseases, with every query limited to alpha-mannosidosis papers (221 papers read), found 11 new quotes and
  Opus called none sound: 7 are feature lists ("abnormalities in alpha-mannosidosis include ... scoliosis"). 0 of the 9
  now rest on a sentence about the disease itself; the share stays 19.6 percent, or 9.8 under the proposed D5 line.
  `docs/g3-joins.md`, "G3.15u".

## 2026-12-14 (G3.15s: symptom joins on quotes about another disease)

- **11 of the 92 small-disease symptom joins rest only on sentences about a different disease; 9 are
  alpha-mannosidosis's** (macroglossia, dysostosis multiplex, frontal bossing and others, on the mucopolysaccharidoses,
  pycnodysostosis, Paget disease and CVID). Adrenoleukodystrophy and Friedreich ataxia lose 1 each; atypical HUS,
  Fabry, Gaucher, achondroplasia, sickle cell and hemophilia A none. 29 of the 186 quotes on the last link into a
  joined symptom are about another disease, 41 general, 116 about the disease itself.
- **Read the sentence, not the paper.** A paper-level rule would also take 3 of atypical HUS's joins (to 76.2
  percent) on general mechanism sentences. Proposed D5 line for Dan; no join changed. `docs/g3-joins.md`, "G3.15s".

## 2026-12-14 (G3.15t: cited papers for unjoined symptoms)

- **HPO and Orphanet cite a paper for 43 of 74 unjoined alpha-mannosidosis symptoms, 36 of 49 achondroplasia, 99 of
  140 Gaucher and 43 of 51 Fabry**, but from only 45 distinct papers, mostly whole-disease reviews and GeneReviews.
  Orphanet product 4 cites papers per disorder, not per symptom (it gives 41, 21, 89 and 39); HPO's per-pair
  citations cover 4, 19, 27 and 5. Added as seeds to the alpha-mannosidosis (46 links) and achondroplasia (5 links)
  links files; most are read as abstracts only.
- **Achondroplasia: 9 of the 14 modelled but unjoined symptoms have no link at all** (macrocephaly, bossing,
  kyphosis, hyperlordosis, hypermobility, floppy infant, anteverted nares), so G3.15n's rerun cannot reach them.
  `docs/g3-joins.md`, "G3.15t".

## 2026-12-14 (G3.15p: alpha-mannosidosis, placed symptoms)

- **Alpha-mannosidosis symptoms 16 to 18 of 92 (lowest share 17.4 to 19.6 percent)** by the G3.15c route, no search:
  16 placed links, 10 read against 23 papers the earlier search had quoted. Frontal bossing and thoracolumbar kyphosis
  join from the skeletal step; all 5 kept quotes come from other skeletal diseases (pycnodysostosis, achondroplasia,
  the mucopolysaccharidoses), which the meaning allows.
- **Haiku again too strict as checker:** 2 of 8 quotes sound against Opus's 5; it would have joined 1 of the 2
  symptoms. The neurological placements found papers naming the sign but no sentence saying what causes it.
  `docs/g3-joins.md`, "G3.15p".

## 2026-12-14 (PR 161, G3.15m: achondroplasia's growth trunk and the Haiku turn-downs)

- **Achondroplasia's lowest share 12.7 to 22.2 percent (symptoms 8 to 14 of 63); steps 5 to 9 of 11.**
- **Haiku's "no" is not a verdict.** Opus rechecked all 146 quotes: it calls 28 of Haiku's 96 turn-downs sound (and 37
  of its 50 yeses). The turn-downs alone join conductive hearing loss and depressed nasal bridge.
- **The FGFR3 trunk reaches the symptoms.** An Opus rerun of chondrocyte dysregulation to impaired ossification found
  4 sound papers, so G380R now chains to every symptom below; steps 1 to 4 join.
- **Four hand links from impaired ossification** (to rhizomelia, limb undergrowth, trident hand, brachydactyly), as
  G3.16e's pontine link: papers name impaired ossification as the cause, one step above DisMech's reduced growth. All
  rest on reviews. `docs/g3-joins.md`, "G3.15m".

## 2026-12-14 (G1.13r, p: textbook actin, the somatic motor neurone)

- **G1 97.7 to 98.0 percent (294 to 295 of 301): 3.6.2.1-1 is whole again.** Its F1 now gives the somatic case
  (impulses from the central nervous system), and one true claim states it; Haiku finds all 8 facts on 3 of 3 draws,
  and Opus agrees. Haiku and Opus now agree on every judged row of 3.6.
- **No ontology we import has a class for actin in general.** PRO 73.1 puts each actin gene class straight under
  "protein"; GO and ChEBI have none; NCIT does (`NCIT:C16258`) but is not imported. The textbook's 3 actin claims
  move from human skeletal actin (`PR:P68133`) to the local `BLN:actin` that the A-level claims already use, through a
  new reground table (`data/textbook/r2_regrounds.tsv`). Their read-back still says "actin", so G1 does not move on it.
  The is_a closure has not been regenerated since program 01: 244 of the 702 ontology terms the A-level claims use are
  missing from it. `docs/g1-judge.md`, "Textbook actin and the somatic motor neurone".

## 2026-12-14 (G3.15c: can an import place the symptoms DisMech leaves out?)

- **An import can say where a symptom hangs, not that the link is true.** Across the 8 small diseases DisMech leaves
  out 456 of 656 checklist symptoms. HPO's is_a hierarchy places 98 under a step that already links to their parent
  or child; anatomy (HPO's UBERON definitions inside a DisMech step location) places 44; together 120. Each
  placement is a candidate link that still needs its own quote naming the symptom (D5), so no share moves by import.
- **336 of the 456 (74 percent) have no import route**, and HPO's cited papers are too few to help (38 papers behind
  85 terms). MONDO holds each disease's gene and disrupted function, no symptom. Whether the root step may carry
  these symptoms is a question for Dan.
- **Papers already read settle some placed links without a search.** Fabry disease: 21 placed links were read
  against 39 papers the earlier search had quoted that name the symptom; 4 symptoms join (renal insufficiency,
  nausea, vomiting, paresthesia): symptoms 12 to 16 of 67, lowest share 17.9 to 23.9 percent.
- **Haiku is not enough as the checker for symptom links.** It marked 1 of 22 quotes sound; Opus 7; 5 stand after
  a D5 audit. It turns down hedged causes and synonyms HPO itself lists. Details in `docs/g3-joins.md`, "G3.15c".
## 2026-12-14 (PR 155, G3.15b: achondroplasia searched, FGFR3 and vosoritide joined)

- **Achondroplasia's lowest share 0 to 12.7 percent, now set by symptoms (8 of 63).** FGFR3 (gene 1 of 1) joins
  prolonged FGFR3 signalling (1 paper); vosoritide (treatment 1 of 1) joins CNP-NPR2 counter-regulation (4 papers);
  steps 0 to 5 of 11. 749 papers, 146 quotes; Haiku 50 sound, Opus kept 38 on 18 of 38 links;
  a hand rejection in review (spinal cord compression is not cervical myelopathy) leaves 37 on 17.
- **The skull-base and spinal branches reach the checklist; the growth trunk does not.** Foramen magnum stenosis,
  sleep apnoea, middle ear dysfunction, hydrocephalus and spinal stenosis join. No paper states short stature,
  rhizomelia or the hand signs as results of reduced bone elongation: they name impaired endochondral ossification,
  one step upstream. Step 11 has no DisMech link, so 10 of 11 steps is the ceiling. `docs/g3-joins.md`, "G3.15b:
  achondroplasia".
## 2026-12-14 (PR 165, G2.17e batch 7: 16 more cells pinned, B-cell splits called, fraction E phrase search)

- **Cells share 188 to 189 of 576 (32.6 to 32.8 percent; 156 to 157 without mouse evidence); G2 moves with it.**
  Bm4 B cell (germinal-centre centrocyte) gains isotype switching from 2 human tonsil papers (PMIDs 8624814,
  8738916), Haiku-sound and kept by the Opus recheck.
- **16 of the 42 unpinned cells pinned (33 GO processes); 15 found nothing.** First round 31 extraction calls
  (1.1 MB), review round 66 (2.5 MB), all through Haiku subagents on size-packed batches. Metamyelocytes, Bm1, Bm5,
  fraction F, the mouse DC and Langerhans maturation states and the human NK and ILC precursors appear in papers
  as gating or staging populations, not as the subject of a sentence about what they do.
- **The 24 CD38/B220/CD24 B-cell splits are not worth pinning.** Their only paper is CL's own redesign
  (PMID 20123131) and their exact names have 0 Europe PMC hits, so D9 leaves them unreachable; they cap the cells
  share at 552 of 576. Put to Dan under "Blocked on Dan".
- **Fraction E phrase search found no receptor-editing sentence** in 137 open-access full texts.
- **Rule 4: no import removes the hand work** (CL 0 function axioms, GO-CAM none, ImmPort gating only, IEDB
  effector cells too broad).
## 2026-12-14 (G2.17e batch 6: review round on the 17 statements batch 5 missed)

- **Cells share 185 to 188 of 576 (32.1 to 32.6 percent; 154 to 156 without mouse evidence); G2 moves with it.**
- **Review search (`PUB_TYPE:review --max-papers 48 --per-query 12`, `--pending` route, $0 API) on 17 statements:
  3 cells gain a function.** Haiku subagents wrote the queries and read 6 to 48 reviews per statement (basophilic
  myelocyte: none found); 8 new quotes were Haiku-sound. Opus kept 4: Bm3-delta B cell ("have accumulated the highest
  number of somatic mutations", human tonsil), fraction D precursor B cell (light-chain V and J rearrangement in "small
  pre-B cells (Hardy fraction D)") and DN2b thymocyte (TCR gene rearrangement in "DN2b and DN3 stages"; "during DN2a
  and DN2b developmental phases"). Opus rejected fraction E immature B cell's 4 quotes, which all say "immature B cells",
  its parent (D9).
- **Size-packing works without a key in sight.** The 69 extraction calls held 2.7 MB; packed first-fit to about 200 KB
  as 14 text files with one shared system prompt, lines wrapped at 400 characters, and calls numbered so subagents
  answer by number rather than copying 64-character keys. `model_calls fill` held back 1 of 132 Haiku answers (a quote
  not in its own call), which the next round re-asked.

## 2026-12-14 (G3.15g: Gaucher disease, the enzyme replacement drugs)

- **Gaucher treatments 2 to 4 of 5 (40 to 80 percent): imiglucerase and velaglucerase alfa join; taliglucerase alfa
  does not.** Lowest share stays 4.8 percent, set by symptoms (7 of 147). The meanings were widened as Fabry's (G3.15h):
  a quote may show the drug raising glucocerebrosidase activity or lowering its substrate (glucosylceramide,
  glucosylsphingosine) or Gaucher cell storage; a description of the product still does not count.
- **Substrate read-outs carried velaglucerase; an activity measure carried imiglucerase.** Velaglucerase: lyso-Gb1
  falls on treatment (2 papers). Imiglucerase: monocyte glucocerebrosidase activity up 1.4-fold (p = 0.04), and an
  introduction saying the therapy breaks down stored glucosylceramide.
- **One rule for and against.** Opus kept two quotes whose kind it turned down elsewhere (a fall that never names what
  fell; an in-vitro comparison of products); both were rejected by hand. No quote refutes any of the three drugs.
- **Taliglucerase's papers describe the product, not its effect.** 22 papers (5 seeded by hand) give carrot-cell
  production, comparisons with imiglucerase and clinical outcomes; the preclinical paper names it only as prGCD.
  Details in `docs/g3-joins.md`, "G3.15g".

## 2026-12-13 (G3.15h: Fabry disease, genes and treatments)

- **Fabry disease lowest share 0 to 17.9 percent, now set by symptoms (12 of 67).** GLA (gene 1 of 1) and all 4 drugs
  (treatments 4 of 4) join on step 1, alpha-galactosidase A deficiency, each with at least 1 sound paper. No sound
  quote against any link.
- **Gb3 clearance is how enzyme replacement shows its activity in the literature.** Gaucher's enzyme replacements found
  no sound quote because their meaning asked for the enzyme's activity (G3.15g). Fabry's meanings also accept Gb3 or
  lyso-Gb3 falling on the drug, and all 3 enzyme replacements join on such quotes (2, 2 and 1 papers). Product
  statements ("intended to replace deficient endogenous alpha-galactosidase A") were still turned down. The same
  widening should work for Gaucher (G3.15g).
- **Opus rechecked every found quote, not only Haiku's sound ones**, and kept 19 of 32 (Haiku: 14). GLA went from 1 to
  5 papers on Opus's read (4 after review: one quote never names GLA). One hand rejection kept the rule the same for and against: a single patient's course on
  agalsidase alfa (lyso-Gb3 "remained elevated") was kept by Opus as a refutation, while the same patient's fall after
  switching to agalsidase beta was turned down as a time order; both are now out. Details in `docs/g3-joins.md`,
  "G3.15h".

## 2026-12-13 (G2.16f: lineage quotes by phrase search of full texts)

- **Cells share 183 to 185 of 576 (31.8 to 32.1 percent; 152 to 154 without mouse evidence); G2 moves with it.** The 2
  cells: leukocyte ("White blood cells, also called leukocytes, are hematopoietic cells of the immune system", PMID
  41867475; "leukocytes are nucleated cells", 29040228; "specialized motile cells", 34099704) and regulatory T cell
  ("Tregs are a subset of mature T cells", 34440235, 38129374, 39050796; 2 more about chickens left out). Each lacked
  only a lineage quote.
- **Why two review rounds missed them.** The searcher's queries find papers that use a cell's name, and those assume its
  lineage. Exact-phrase search of Europe PMC open-access full texts ("subset of mature T cells", "leukocytes are
  nucleated") with a sentence filter finds the definition sentences directly: 12 phrase sets, about 670 full texts read,
  20 seed papers kept by hand for 7 cells (`cell_lineage_seeds.tsv`). `cell_quotes.py lineage` writes those cells'
  is_a statements seeded with only these papers; they run through the usual route (Haiku extraction and check, Opus
  recheck), round `g2.16f`.
- **Haiku against Opus.** Haiku marked 10 of 31 quotes sound; Opus (the orchestrator, as auditor) kept 9 and rejected
  precursor B cell's "CD19 is expressed on ... pro-B cells and pre-B cells" (children, as G2.16d found). Haiku
  rejected the subset sentences for B cell ("B cells are a type of lymphocyte") and CD4-positive helper T cell ("αβ T
  cells are divided into CD4+ helper T cells and CD8+ cytotoxic T cells") because CL's parent carries a qualifier ("of
  B lineage", "CD4-positive") that only the cell's own name supplies; "mature αβ T cells are classified into two
  categories based on CD8 and CD4" never names the CD4 or CD8 cell. Whether that qualifier may come from the name is now
  a question for Dan, with its sharp case: mature T cell, mature eosinophil and activated CD4-positive αβ T cell are
  their parent by name alone, and no paper states it.
- Europe PMC hung for 20 to 60 s on about one request in three during the run (full-text fetches); the phrase search
  took about 40 minutes for 12 phrase sets.

## 2026-12-13 (G3.15i: alpha-mannosidosis, gene and treatment)

- **Alpha-mannosidosis lowest share 0 to 17.4 percent; symptoms (16 of 92) now set it.** MAN2B1 raises glycoprotein
  breakdown (step 2, placed by curated GO) on 2 papers; velmanase alfa lowers the enzyme deficiency (step 1) on 3
  papers. No quote refutes either link.
- **An enzyme replacement meaning that asks for what the drug does finds quotes.** After Gaucher's 3 enzyme
  replacements found none in 24 papers (PR 146), velmanase alfa's meaning named uptake, lysosomal delivery and
  oligosaccharide clearance and turned down product descriptions; 3 of 12 papers gave a sound quote.
- **Opus rechecked all 8 quotes, not only Haiku's sound ones:** it kept 5, turned down 1 Haiku pass (the quote named
  neither the recombinant drug nor mannose-rich oligosaccharides) and passed 1 Haiku turn-down (lysosomal
  alpha-mannosidase cleaving high-mannose oligosaccharides). Two of the three velmanase papers are dated 2026 and one
  is a single case report. Details: `docs/g3-joins.md`, "G3.15i".

## 2026-12-13 (G3.15b: alpha-mannosidosis, signed and searched)

- **Alpha-mannosidosis steps 0 to 5 of 5, symptoms 0 to 16 of 92 (17.4 percent); lowest share stays 0** until MAN2B1
  and velmanase alfa are joined. 23 of 77 DisMech links have a sound quote (42 supporting quotes from 110 in 60
  papers); no quote refutes a link.
- **Opus rechecked every found quote, not only Haiku's sound ones, and it mattered.** Haiku passed 24 quotes on 17
  links; Opus passed 43 on 23, turning 21 Haiku turn-downs into sound quotes and 2 Haiku passes into turn-downs. The
  lead turned down 1 more (a quote equating proneness to infections with immunodeficiency).
- **Three of the five steps are groupings of features** (neurological, immune, skeletal and craniofacial). Their
  meanings take either part of the name, refuse a bare list of features, and forbid the same words naming both ends.
  Storage to each grouping has no sound quote, so 20 of the 21 chains start at a grouping step, not at MAN2B1.
- **Most symptom joins rest on other diseases.** 12 of the 16 joined symptoms have no alpha-mannosidosis quote (mostly
  mucopolysaccharidosis papers for the skeletal signs). 7 of the 42 quotes hedge; no link rests on them alone.
  Details in `docs/g3-joins.md`, "G3.15b: alpha-mannosidosis".

## 2026-12-13 (G3.15b: Fabry disease, signed and searched)

- **Fabry disease symptoms 0 to 12 of 67 (17.9 percent), steps 0 to 14 of 18 (77.8 percent); lowest share stays 0**
  until GLA and the 4 treatments are joined (G3.15h). 34 of 52 DisMech links have a sound quote (96 supporting quotes
  kept by Opus of 108 Haiku-sound, from 300 quotes in 127 papers).
- **A step's one term can be wrong even when DisMech marks it.** "Peripheral small-fiber and autonomic glycosphingolipid
  storage" was grounded on GO's sweat secretion (DECREASED), so its links read "sweat secretion lowers pain" and
  "... lowers nausea". `step_terms.tsv` judged only unmarked or shared terms (PR 142), so it missed this one; the step
  is now local. Later G3.15b runs should read each step's term, not only the unmarked ones.
- **Counterevidence kept.** Opus also read the 5 quotes Haiku marked "refutes" but unsound and kept 1: in a Fabry case
  report podocyte effacement "could not explain the nephrotic syndrome phenotype". Nephrotic syndrome has 1 paper for
  and 1 against and counts at the small-disease bar, as GPNMB does for Parkinson's.
- **Hedged quotes.** 18 of 96 kept quotes hedge; 5 links rest on them alone, 2 of them checklist symptoms (transient
  ischemic attack, abdominal pain). 62 of the 96 are from reviews. Details in `docs/g3-joins.md`, "G3.15b: Fabry disease".

## 2026-12-13 (G3.17q: Parkinson's, the 4 GO-placed genes still short)

- **Parkinson's genes 16 to 18 of 39 (41.0 to 46.2 percent): GPNMB and RAB29 join; lowest share 41.0 to 43.1
  percent, set by symptoms again.** HIP1R dropped (its one paper is apoptosis in 293T cells); GAK still has no sound
  paper (its knockout papers speak of clathrin endocytosis in general, not the synaptic vesicle cycle).
- **GO's sign and step can both be wrong for a weakly placed gene.** GPNMB's GO "positive regulation of ERK" (IEA,
  TAS) was against both papers G3.17p found; signed "lowers", it has 3 papers for and 6 against, mostly cancer lines,
  and the two brain studies disagree. It passes the 2-paper bar either way, so the share cannot tell a contested link
  from a supported one (Blocked on Dan). RAB29's GO step (mitochondrion organization) rested on a fission paper; moved
  by hand to the autophagy-lysosome step, it has 2 papers. No import (Reactome, GO-CAM, Monarch) settled any of the 4.
  Details in `docs/g3-joins.md`, "G3.17q".

## 2026-12-13 (G2.17e batch 5: candidate-reviews on 51 queued statements + 25 CL-marker cells)

- **Cells share 175 to 183 of 576 (30.4 to 31.8 percent; 147 to 152 without mouse evidence); G2 moves with it.**
- **Review round (51 queued statements, `PUB_TYPE:review --max-papers 48 --per-query 12`) gave 0 cells.** 31 hit the
  cache; 20 were searched (Haiku subagents, `--pending` route, $0 API). 8 new quotes were Haiku-sound; the Opus audit
  rejected all 8 as parent or sibling stand-ins: pDCs in general for CD11c-low pDC subsets, cDC2s for mature CD8α−
  CD11b+ DCs, CD8α+ DCs in general for the mature subset, NK precursors for the pre-NK cell, intermediate monocytes for
  the Gr1+ CD43+ monocyte, and "mature pDCs" with CD11c unstated for the mature CD11c-negative pDC.
- **Batch 5 (25 new cells, 48 GO processes pinned in `cell_function_candidates.tsv`): 8 cells gain a function.**
  Haiku marked 30 new quotes sound; Opus kept 25. Cells: immature B cell (receptor editing, deletion; 10 quotes),
  T1 B cell (B cell selection; 2), T2 B cell (proliferation; 2), pre-BCR-positive large pre-B-II cell (allelic
  exclusion, proliferation; 3), pre-B-II cell (V(D)J recombination, proliferation; 2), late pro-B cell (V(D)J
  recombination; 1 counted), fraction B/C pro-B cell (heavy-chain recombination; 3) and DN2a thymocyte (TCR
  recombination; 1). No quote for the myelocytes, Bm2, Bm3-delta, the CXCR3− CCR6− T cells, fractions B, C, C', D
  and E, DN2b, the two mouse NK subsets, the CD25+ CD27+ γδ thymocyte or IgG-negative switched memory B cells; their
  17 statements join the review queue (68).
- **The audit rule, applied by Opus to every quote:** the quote names the cell or its exact defining phenotype. Kept:
  "pre-BCR in the surface membrane of large pre-BII cells" for the pre-BCR-positive cell. Rejected: "large pre-BII
  cells" on their own, which is the parent of the pre-BCR-positive and pre-BCR-negative cells; "immature/T1 B cells"
  side by side; "proliferation is limited" for T2; "pre-B lymphocytes" for pre-B-II; "immature NK cells" with DX5
  unstated. Rejections are in the Opus marks with reasons, not `cell_quotes_rejected.tsv`, which removes a whole
  paper per statement and is for quotes Opus passed.
- **`link_evidence.py` retries a Europe PMC body cut off mid-read** (`http.client.IncompleteRead`): it was not caught
  and killed two full runs. `NET_ERRORS` now covers it, with a test.
- **Large extraction rounds need size-packed batches.** The review round's 158 extraction calls held 7.4 MB of full
  text (up to 173 KB each); `model_calls split --size 10` would give a subagent about 1 MB. They were packed by size
  (about 200 KB each, 38 Haiku subagents) as text files with line breaks, which quote matching ignores.
  `model_calls fill` held back 6 answers (5 swapped between calls, 1 naming an object outside its call's list); Opus
  re-answered 4 and Haiku the other 2 in the next round.

## 2026-12-13 (PR 147, G3.13f: Parkinson's symptoms, Opus reads every found quote)

- **Parkinson's symptoms 21 to 25 of 58 (36.2 to 43.1 percent): dementia (3 papers), micrographia (3),
  weak voice (3) and urinary urgency (2) join.** Parkinson's lowest share 36.2 to 41.0 percent, now set by genes (16
  of 39). No new search: Opus read all 104 found quotes on the 17 symptom links in the model and still short. Haiku had
  called 12 of them sound and Opus called 38 sound.
- **One rule for and against (the quote names the symptom itself) took 10 papers out by hand.** Pill-rolling tremor's
  quotes say "rest" or "Parkinsonian" tremor, and that includes its only quote against, so the link has no statement
  and its 16 chains are gone. Quotes that say "cognitive decline" no longer count for or against dementia.
- **Dementia's 2 quotes against were rejected in PR 147's review (Codex):** they report Lewy pathology without
  dementia, which the link's meaning says is not the link either way. Dementia is unsupported (belief 0.75), not
  contested.
- **2 of the 4 joins rest on hedged quotes** (micrographia, urinary urgency). Their meanings accept a hedged causal
  sentence, and urinary urgency's also accepts correlation. Details in `docs/g3-joins.md`, "G3.13f".

## 2026-12-13 (PR 148, G1.13n, o: facts and claims stronger than the biology)

- **G1 97.0 to 97.7 percent (292 to 294 of 301).** Nine pinned facts were stronger than the biology and now say what
  is true ("most enzymes", "most types of receptor", the collecting duct outside the nephron, "nearly every band",
  "often many mitochondria", no causal capsule, the somatic motor neurone). 3.1.4.2-4, 3.6.1.2-1, 3.6.4.3-3 and
  3.8.4.3-2 are now whole. Opus calls every judged row of 3.6 and 3.8 whole.
- **True claims cost a row.** 3.6.2.1-1 was whole only because three false claims (every motor neurone's cell body in the
  CNS, every terminal on skeletal muscle, every myelin sheath part of a Schwann cell) let the judge read its facts as
  stated. With those claims made true, its facts showed the same overstatement; after rewording, Haiku still wants
  "from the CNS" unhedged. 3.8.2.3-1 lost F7 on new draws though F7 did not change. `docs/g1-judge.md`, "Facts
  stronger than the biology".
- **Batches of several calls leak between calls.** A positive control copied its neighbour's reason word for word.
  Pending calls now go one per subagent.

## 2026-12-13 (PR 146, G3.15f: Gaucher disease genes and treatments)

- **Gaucher disease's lowest share 0 to 4.8 percent**, now set by symptoms (7 of 147). GBA1 joins step 3 (1 paper);
  eliglustat and miglustat join step 17, increased glucosylceramide synthesis (5 papers each). Opus kept all 11
  Haiku-sound quotes; none refutes.
- **The three enzyme replacement drugs found no sound quote in 24 papers each.** Their papers say what the drug is
  (a recombinant glucocerebrosidase made in carrot or human cells) or what it does to patients, not that it raises
  GCase activity. Treatments are 2 of 5. `docs/g3-joins.md`, "G3.15f".

## 2026-12-13 (G3.17p: Parkinson's GO-placed genes searched to 48 papers)

- **Parkinson's genes 14 to 16 of 39 (35.9 to 41.0 percent): RIT2 (3 papers) and APOE (6 for, 2 against) join.**
  Parkinson's lowest share 35.9 to 36.2 percent: symptoms (21 of 58 since G3.13e, PR 141) are lowest again. GPNMB has 2 papers against and none for (it lowers p38,
  JNK and ERK activation); HIP1R 1; GAK and RAB29 none.
- **Opus checked all 25 quotes, not only Haiku's 6 sound ones, and found 8 more sound** (14: 11 for, 3 against).
  Haiku marked allele comparisons, citing sentences and refutations unsound; Opus accepted them under the link's
  meaning. No link rests on a hedged quote (APOE keeps 4 papers without its 2 hedged reviews).
- **APOE goes from contested to unsupported**, not established: 6 supports from reviews and in-vitro or allele work
  against 2 sound refutations (apoE inhibits fibril formation; recombinant ApoE leaves aggregation unchanged).
- **The 3 retargeted links still short (GAK, HIP1R, RAB29) searched again with their corrected target** found nothing new for GAK and RAB29: GAK's
  papers state a role in synaptic endocytosis, not that changing GAK changes it; RAB29's one quote is mitochondrial
  position and fission. Details in `docs/g3-joins.md`, "G3.17p".

## 2026-12-13 (PR 144, G2.17e batch 4: candidate-reviews on 31 queued statements + 25 CL-marker cells)

- **Cells share 162 to 175 of 576 (28.1 to 30.4 percent; 140 to 147 without mouse evidence); G2 moves with it.**
- **`candidate-reviews` round (31 queued unconfirmed statements, `PUB_TYPE:review --max-papers 48 --per-query 12`).**
  5 earlier batch-1 review statements hit cache; 26 newly searched (`--pending` route, Gemini 4 Neon, $0 API, 0 swapped
  answers held back). **8 newly confirmed cells** (12 quotes kept of 15 checked; 3 rejected under strict D9/scope on
  `CL:0000876`, `CL:0001014`, `CL:0001055`): `class switched memory B cell`, `CD8-positive exhausted alpha-beta T cell`,
  `interstitial dendritic cell`, `CD1a-positive Langerhans cell`, `TCR-positive macrophage`, `CD14-positive, CD16-low
  monocyte`, `CD8-alpha-positive thymic conventional dendritic cell` [mouse], and `CD27-low, CD11b-high natural killer
  cell, mouse` [mouse].
- **Batch 4 (25 new CL-marker cells, 50 GO processes pinned in `cell_function_candidates.tsv`).** Ran `cell_quotes.py
  candidates` + `link_evidence.py` (`--pending` route, 0 swapped answers held back) + strict D9/scope audit. **7 of 25
  cells (28%)** gained a confirmed sound quote (7 quotes): `band form neutrophil`, `CD34-negative, CD56-positive,
  CD117-positive innate lymphoid cell, human`, `CD56-positive, CD161-positive immature natural killer cell, human`,
  `CD11c-low plasmacytoid dendritic cell` [mouse], `CD115-positive monocyte` [mouse], `immature NK T cell stage II,
  mouse` [mouse], and `gamma-delta thymocyte` [mouse]. 18 missed batch-4 cells are queued in
  `cell_candidate_review_links.json` (49 total unconfirmed).
- **Total gain:** +13 cells (+7 without mouse evidence, +6 mouse); 104 CL-marker cells with no function remain (37
  pinned, 67 unpinned).
- **Review fix (Codex on PR 144): 2 of the 7 batch-4 quotes were about another population; rejected in
  `cell_quotes_rejected.tsv`, regenerated from cache with no model calls.** `CD56-positive, CD161-positive immature
  natural killer cell, human` (CL:0002338, PMID 9858524): the paper calls its cytotoxic CD3-/CD161+/CD56+ cells mature
  NK cells and sets them against CD161+/CD56- immature cells; nothing shows the CD117+ immature subset CL defines, and
  shared markers do not make it the same population (D9). A scan of the other 14 cells found one more:
  `CD34-negative, CD56-positive, CD117-positive innate lymphoid cell, human` (CL:0001073, PMID 33467134) quotes stage 4a
  RORgt+ IL-22-producing ILC3s, a narrower population, with CD34 unstated (a child stand-in, D9). The other 13 name
  their own cell; `immature NK T cell stage II, mouse` holds because its quote covers the CD24-low CD44-low iNKT stage
  CL defines (the paper calls it stage 1). Both statements are requeued (51 in `cell_candidate_review_links.json`).
## 2026-12-13 (PR 143, G3.15e: Friedreich ataxia and adrenoleukodystrophy genes and treatments)

- **Friedreich ataxia's lowest share 0 to 5.3 percent, adrenoleukodystrophy's 0 to 2.2 percent.** FXN, omaveloxolone,
  ABCD1 and elivaldogene autotemcel each join a skeleton step with at least one sound paper (Opus kept all 11
  Haiku-sound quotes). Symptoms now set both lowest shares (3 of 57, 2 of 92).
- **Omaveloxolone is contested**: 2 papers say it lowers oxidative stress through Nrf2 (one in Friedreich ataxia), 2
  cell studies say it did not lower, or raised, reactive oxygen species. Both are kept.
- **Small diseases' gene links asked for 2 papers.** `gene_links.py` wrote no `need`, which `link_evidence.py` reads as
  2. Links now carry the disease's bar (1 for a small disease).
- Omaveloxolone sits on oxidative stress (its Nrf2 mechanism), not on G3.12's ferroptosis step, which rests on one GO
  annotation outside the disease. `docs/g3-joins.md`, "G3.15e".

## 2026-12-13 (PR 142, G3.4b and G3.15d: a step's one term names it only when a person says so)

- **29 skeleton steps no longer take a term that is not the step; no G3 measure moves.** Each of the 39 steps whose one
  GO or ChEBI term DisMech leaves unmarked was read, with its description, and judged in `data/diseases/step_terms.tsv`
  (one reason per row): 15 keep the term (insulin resistance is lowered insulin receptor signalling, bronchoconstriction
  is smooth muscle contraction), 24 are related processes, a cause, a consequence or a far broader class (dopaminergic
  neuron loss is not dopamine biosynthesis; NET formation is not all immune response). Those become local phenotypes,
  new grounding `.relatedTerm`, the term kept as an annotation. Steps with a local id: 280 to 309 of 402.
- **Two steps can no longer share a term (G3.15d).** `convert` stops until `step_terms.tsv` says which one, if either,
  the term names. 8 steps shared an entity (multiple sclerosis, Netherton, aHUS, Gaucher), and 14 more shared a term in
  another place (Parkinson's 4 synuclein steps on inclusion body assembly, malaria 5, cystic fibrosis 2, cystinosis 2,
  Gaucher 1); 7 rows for terms DisMech marks DECREASED or INCREASED settle the ones outside the 39. Gaucher's "Impaired Sphingolipid Catabolism
  raises Glucosylsphingosine Accumulation", a claim of sphingolipid catabolism on itself, now reads "sphingolipid
  catabolic process lowers glucosylsphingosine accumulation", same quote. Its alpha-synuclein step is local too, so
  the PR 139 quotes on synuclein accumulation no longer support claims about sphingolipid catabolism.
- **Several signs were wrong and are now right.** A loss word in the name flipped a term the step does not lose:
  Parkinson's "Intestinal Inflammation and Barrier Dysfunction" and malaria's blood-brain barrier step read as lowered
  inflammatory response, Fabry's vascular storage step as lowered leukocyte adhesion. Netherton's barrier breakdown read
  as raised keratinization.
- **Searched statements keep their quotes** (`link_evidence.py review`, no model call; marks and summaries unchanged):
  Gaucher 6, rheumatoid arthritis 3 (PADI4 and periodontal NETs, EOMES), sickle cell 1, Parkinson's G3.16 gut links 2.
  Gaucher's 5, rheumatoid arthritis's 7 and Parkinson's 2 gut chains now pass through phenotypes. Fabry, cystinosis and aHUS links files
  get the new targets; meanings and effects are unchanged, and `skeleton_links.py` now keeps a link's `effect` with its
  `meaning` on a rerun. `g3.py` prints the same report, text and JSON, before and after.
- **One join now rests on a reading.** EOMES's quotes say it raises leukocyte activation; with step 15 local, its claim
  is "raises synovial cellular heterogeneity" (DisMech's activated synovial subsets). Left: Smith-Lemli-Opitz's 7-DHC
  accumulation step links to serum 7-DHC, one ChEBI term at both ends (a step to a biomarker, not two steps).

## 2026-12-13 (PR 141, G3.13e: Parkinson's raphe link, depression by serotonin, hyposmia)

- **Parkinson's symptoms 19 to 21 of 58 (depression, hyposmia); steps 20 to 21 of 38 (serotonergic raphe neuron
  loss); lowest share 32.8 to 35.9 percent, now genes (14 of 39).** Replaces PR 138, which GitHub closed when PR 137's
  branch was deleted; regenerated on PR 137's review fixes from cache, no new search, same results.
- **A hand link joins DisMech's raphe step to the model**: raphe neuron loss lowers serotonergic transmission (2
  papers, both stated: median raphe loss denervates the neuraxis; raphe lesions deplete 5-HT in rats), so the anxiety,
  fatigue and new depression links chain back to step 11.
- **Depression by the serotonergic route settles at 6 papers**, 5 of them hedged ("may contribute"), which the
  meaning ("underlies or correlates with") allows. **2 of the 3 new links rest on hedged quotes** (depression; hyposmia,
  1 stated of 3); without the hedges neither reaches 2 papers.
- **Opus on Haiku's turn-downs again found papers** (hyposmia: 9 papers called sound of 22 turned-down quotes), but Opus
  also accepted "olfactory dysfunction" for hyposmia, a broader target it had turned down as "olfactory deficits" in
  G3.13d; 5 papers were rejected by hand for that. 3 kept, 2 hedged (correlation, "biological rationale").
- **Stooped posture, glabellar reflex, hypometric saccades and neurogenic bladder are off the 58** (D4, D6: atypical
  syndromes only), so they were not searched. `docs/g3-joins.md`, "G3.13e".
- **Review fix (Codex): the correlation rule now applies to evidence against as well as for.** Depression's meaning
  accepts correlation and SERT imaging, but Haiku had turned down correlations both ways (the checker's general rule
  says an association is not the link), and Opus had read only Haiku's sound quotes. Opus read the other 8: 4 more
  quotes for (raphe loss worse in depressed than non-depressed patients, twice; one hedged review) and both quotes
  against are sound: in PRKN carriers "greater severity of depressive symptoms ... were paradoxically associated with
  higher [11C]DASB binding" (PMID 41606302), and a review: "increased SERT binding is linked with severe depressive
  symptomatology" (PMID 42244206). That paper's conclusion ("serotonergic dysfunction ... linked to ... particularly
  depression") was rejected as support by hand: the link it names is that same reversed correlation. **Depression: 7
  papers for, 2 against; the link goes from established to unsupported** (belief 0.77, disbelief 0.17; not
  contested). Caveat: the review explains the finding by SERT upregulation in depression on top of serotonergic
  denervation, so higher SERT binding need not mean more serotonin. Hyposmia's one quote against fails on its
  target (alpha-synuclein expression, not aggregation), as 3 quotes for do: no stricter rule there.

## 2026-12-13 (G3.12k: atypical HUS reaches the G3 bar)

- **aHUS lowest share 81.0 to 90.5 percent (symptoms 17 to 19 of 21); the first disease G3 counts (small diseases 0
  to 1 of 100).** Genes 7 of 7, treatment 1 of 1, steps 8 of 8.
- **A D5 audit took 2 earlier joins off** (abnormality of blood: quotes named platelet consumption and red cell
  shearing; anaemia: the quote named microangiopathic haemolytic anaemia, an HPO child term), and step 7 lost its
  only join with them. Proteinuria, HUS and abnormality of complement were kept.
- **Joined:** anuria (renal cortical necrosis, 2), abnormality of
  metabolism/homeostasis (AKI "complicated by severe metabolic derangements", 1), reduced complement (factor I
  deficiency consumes several components, 1; 1 sound quote against is kept), anaemia again (renal-limited TMA, 1).
  Step 7 joins through two new links from systemic TMA to MAHA and thrombocytopenia. Abnormality of blood stays off.
- **Review fix (Codex):** haematuria's 2 papers named glomerular injury, not thrombosis, as the cause; rejected, so
  aHUS is 19 of 21 (90.5 percent) and still counts.
- **The result rests on Dan's open D5 question.** Under the strictest reading (no raised LDH for abnormal LDH, no
  "metabolic derangements" for HPO's metabolism/homeostasis branch) aHUS is 17 of 21, 81.0 percent.
  Details in `docs/g3-joins.md`, "G3.12k".
## 2026-12-13 (G3.15b: Gaucher disease's DisMech links searched)

- **Gaucher disease: steps 0 to 13 of 21 (61.9 percent), symptoms 0 to 7 of 147 (4.8 percent).** GBA1 and the 5
  treatments have no join links, so the lowest share stays 0. 969 papers read, 206 quotes; Haiku marked 55 sound on
  31 of 51 links, Opus kept 40 on 25. Covered symptoms: osteopenia, Erlenmeyer flask deformity, myoclonus,
  hepatomegaly, splenomegaly, thrombocytopenia, anaemia. Details in `docs/g3-joins.md`, "G3.15b: Gaucher".
- **Signs checked before the search: all 51 right.** No link ends at a biomarker, so PR 132's low-biomarker fix does
  not apply; the 5 steps DisMech grounds on a DECREASED term give 12 "lowers" claims that read correctly.
- **The skeleton puts two steps on one GO term.** Impaired sphingolipid catabolism and glucosylsphingosine
  accumulation are both GO:0030149, so their joined link is a claim of a process on itself; the chains through it still
  derive. A local entity for glucosylsphingosine would fix it.
- **Most of Opus's 15 turn-downs name an end too broadly:** glycosphingolipid storage not said to be neuronal,
  cytokines not said to come from macrophages, or GCase deficiency where the link starts one step later.
## 2026-12-13 (PR 137, G3.16e: Parkinson's REM, baroreflex and gut chains finished)

- **Parkinson's steps 13 to 20 of 38 (34.2 to 52.6 percent); symptoms 17 to 19 of 58 (constipation, abnormal
  autonomic physiology); Parkinson's lowest share 29.3 to 32.8 percent (symptoms; genes 14 of 39 since PR 136). Three chains now reach a checklist
  symptom: pontine alpha-synuclein pathology to REM atonia loss to sleep disturbance; gut dysbiosis to intestinal
  inflammation to enteric alpha-synuclein to constipation; cardiac and vascular denervation to deficient norepinephrine
  release to baroreflex failure to autonomic dysfunction.
- **REM: a hand link, not more search.** Papers state a sublaterodorsal lesion's outcome (REM sleep without atonia),
  not the lost projection; the hand link from pontine pathology to REM atonia loss settled from 2 seed papers (fibrils
  injected into the SLD in mice; SLD glutamate neurons silenced in rats). Review rejected the rat paper (no
  alpha-synuclein); the second paper is now a 2022 review restating the same mouse fibril study (one study under it).
- **Goldstein's seeds gave nothing.** Their abstracts give low norepinephrine and low fluorodopamine uptake side by side,
  with no causal sentence; the second papers came from the 48-paper search and the next point.
- **Opus checking Haiku's turn-downs found the missing papers.** On the 4 links still short, Opus checked the 25
  quotes Haiku had turned down and found 8 sound ("Neurogenic orthostatic hypotension is due to a deficiency of
  norepinephrine release due to damage to sympathetic nerves"; Haiku wanted a standing measurement the meaning did not
  require). Haiku is the bottleneck on narrow mechanistic links as well as generic ones (G3.16c).
- **Gut: meanings reworded, not a hand link.** Constipation accepts its measures.
- **Review: meanings must match the grounded step (inclusion body assembly).** The gut and REM meanings now require
  alpha-synuclein aggregation, inclusions, Lewy or phosphorylated (serine 129) pathology or fibrils (in the SLD for
  REM); levels, accumulation and lesions without alpha-synuclein no longer count. Cached quotes checked again (Haiku,
  then Opus on all 47): constipation 4 to 3 papers (the rat opioid quote out; the two hedged quotes kept, as hedges
  are elsewhere); intestinal inflammation to enteric seeding 2 to 6 for, 1 to 0 against (the colitis "accumulation"
  paper out; the null result on colonic alpha-synuclein levels no longer counts against); REM 1 to 2.
- Left: intermediolateral neuron loss to deficient norepinephrine release, 0 in 47 papers (step 36).
  `docs/g3-joins.md`, "G3.16e".

## 2026-12-13 (G3.17f: Parkinson's curated GO-placed genes searched)

- **Parkinson's genes 11 to 14 of 39 (28.2 to 35.9 percent).** FYN, SH3GL2 and STK39 reach 2 papers; RIT2 and APOE
  have 1 (APOE also 1 against); GAK, GPNMB, HIP1R and RAB29 none. Parkinson's
  lowest share moves 28.2 to 29.3 percent (now symptoms, 17 of 58).
- **Reading each basis changed 5 of 10 genes.** FYN's GO sign (lowers H2O2 biosynthesis) is from cardiomyocytes and
  HIP1R's (raises apoptotic outer-membrane permeabilization) means mitochondrial damage, so both are signed against
  the GO rule; FYN and SH3GL2 move to a better-fitting step; BST1 is left out (a review TAS with no direction).
- **Review fixes (PR 136): the target text now matches the signed claim; genes stay 14 of 39.** The writer copied
  another link's target on the same step ("Mitochondrial Dysfunction", worded for loss of PINK1), so RAB29, HIP1R, GAK
  and SH3GL2 asked the search and the checker about the step's failure while claiming its normal process. Their 13
  cached quotes, checked again (Haiku, then Opus on 7 Haiku-sound): HIP1R gains 1 paper (overexpression dissipates
  mitochondrial membrane potential), SH3GL2 has 3. GPNMB's quote that it lowers p38, JNK and ERK activation is now kept
  as a sound refutation (Opus), as `check_quote` allows; it was marked unsound only for opposing the link.
- **The kept quotes are rarely from neurons.** FYN's and STK39's papers are kidney, macrophage and heart work.
  Details in `docs/g3-joins.md`, "G3.17f".
## 2026-12-13 (PR 135, bug: a disordered GO term no longer names its step)

- **21 skeleton steps across 15 diseases are now local phenotypes; no G3 measure moves.** DisMech grounded each with one
  GO term marked only `DYSREGULATED` (11) or `ABNORMAL` (10). Neither says which way the process moves, so the step is
  a disorder of the process, not the process. `dismech_skeleton.py` used to make the step that term: adrenoleukodystrophy's
  "Blood-brain barrier dysfunction" was extracellular matrix organization, and a sound quote about astrocytes opening the
  barrier became "astrocyte dysfunction lowers extracellular matrix organization". Such a step now gets
  `BIOLEAN:<disease>.<step>` and the new grounding `.undirectedTerm`; the GO term stays as an annotation. Steps with a
  local id: 259 to 280 of 402. `g3.py` prints the same report, word for word, before and after.
- **ABNORMAL had the same problem.** It was read as "lowered", which suited type 2 diabetes's "Chronic Hyperglycemia"
  (glucose homeostasis) but made cystic fibrosis's "Mucus Plugging" lowered mucus secretion, its "Airway Remodeling"
  lowered matrix organization and Alzheimer's "Glial and Pericyte Mesenchymal Drift" lowered EMT.
- **Searched statements keep their quotes.** Adrenoleukodystrophy's one stated link now reads "astrocyte metabolic and
  inflammatory dysfunction raises blood-brain barrier dysfunction". Type 2 diabetes's 2 step statements and 16 join
  links on hyperglycaemia flip sign with the entity ("ertugliflozin lowers chronic hyperglycaemia", "chronic
  hyperglycemia raises retinopathy"). All were rendered again from cached marks (`link_evidence.py review`): marks,
  summaries and chains unchanged, no model call. Unsearched links files (Gaucher, Fabry, alpha-mannosidosis, Rett) got
  the new targets; meanings are unchanged. The gene-link writer gets a third reading, `disorder` (search text on the
  GO term, Lean claim flipped onto the step), set for step 12, so it still reproduces G3.17a's genes exactly.
- **Left as is:** 39 steps whose one term has no modifier still take that term ("Dopaminergic Neuron Loss" is dopamine
  biosynthesis); the step name's loss words set their sign. That is G3.4's choice of the normal term, not this bug.
## 2026-12-13 (PR 134, G2.17e batch 3: 26 CL-marker cells + 2 seeded batch-2 cells)

- **Cells share 148 to 162 of 576 (25.7 to 28.1 percent; 128 to 140 without mouse evidence); G2 moves with it.**
- **Seeded batch-2 cells (2 of 2 settled).** Added Cros et al. 2010 (`PMID:20832340`) as `seed_pmids` on `CL:0001054`
  (CD14-positive monocyte) and `CL:0002057` (CD14-positive, CD16-negative classical monocyte) in
  `cell_function_candidates.tsv`; both gained confirmed human quotes (4 quotes total).
- **Batch 3 (26 new cells, 52 GO processes pinned in `cell_function_candidates.tsv`).** Ran `cell_quotes.py candidates`
  + `link_evidence.py` (`--pending` route, Gemini 4 Neon, $0 API, 0 swapped answers held back by `model_calls fill`).
  **12 of 26 cells (46%)** gained a confirmed sound quote (17 quotes kept of 19 first-pass sound; 2 rejected on
  `CL:0001055` under strict D9 because the quotes named the parent class `"Intermediate monocytes"` without specifying
  `CD14+ CD16low` or human; 3 settled directly from seed papers: `Axl+ dendritic cell, human`, `thymic plasmacytoid
  dendritic cell`, `NKp46-positive innate lymphoid cell, human`; 9 from open search: `activated CD4-positive, alpha-beta
  T cell, human`, `thymic conventional dendritic cell`, `mature CD1a-positive Langerhans cell`, `CD4-positive, alpha-beta
  memory T cell, CD45RO-positive`, `Gr1-high classical monocyte` [mouse], `Gr1-low non-classical monocyte` [mouse],
  `memory CCR4-positive regulatory T cell`, `CD1a-positive dermal dendritic cell`, `CD4-negative, CD8-negative type I NK T
  cell`). **14 got none** under strict D9/scope audit (queued alongside the 10 remaining missed batch-2 cells in
  `cell_candidate_review_links.json` for `candidate-reviews` next).
- **Total gain:** +14 cells (+12 without mouse evidence, as `Gr1-high` and `Gr1-low` monocytes are mouse); 117 CL-marker
  cells with no function remain.

## 2026-12-13 (PR 133, G1.4c: 3.1's pinned rows)

- **G1 95.7 to 97.0 percent (288 to 292 of 301); facts stated in 3.1 66 to 71 of 73.** 3.1.2-4 (alpha and beta
  glucose), 3.1.2-8 (starch, glycogen, cellulose), 3.1.3-6 (triglycerides and phospholipids) and 3.1.4.1-6 (bonds in
  tertiary structure) are now whole for both judges.
- **"Many per mass" needs no reason link.** 3.1.3-6 F3 (many energy-rich C-H bonds make a compact store) was parked on
  C12. A quality ("high number of carbon-hydrogen bonds per unit mass") that increases energy stored per unit mass, plus
  the role "compact energy store", states it. The same move works for "many hydrogen bonds" (3.1.4.1-6 F2). A count would
  have been wrong: counts are parts.
- **A quality as the agent of an effect states a "so".** "Large molecular size decreases diffusion out of the cell" and
  "dissolved solutes lower water potential" gave 3.1.2-8 F7 its reason. Both judges had called F7 missing once the
  row's claims grew.
- **Two facts stay, for known reasons.** 3.1.4.2-4 F4 ("each enzyme catalyses only one reaction") is true only of most
  enzymes; Rubisco's one active site both carboxylates and oxygenates. Haiku reads "most" as short, as on G1.13n's rows.
  3.1.5.1-6 F4 is history of ideas (G1.9l).

## 2026-12-13 (G3.15b: adrenoleukodystrophy searched)

- **Adrenoleukodystrophy: steps 0 to 3 of 10, symptoms 0 to 2 of 92**; gene and treatment stay 0 (need join links), so
  its lowest share stays 0. Opus kept 36 quotes on 15 of 23 links, all supporting. One chain reaches the checklist
  (ABCD1 defect, VLCFA, adrenocortical dysfunction, then adrenal insufficiency and hyperpigmentation). The cerebral and
  AMN branches are stated in part but break at links no paper states as a step (blood-brain barrier to microglia,
  demyelination to its imaging and CSF signs, axonopathy to paraplegia).
- **Skeleton links missed DisMech's low biomarkers.** `Cortisol` (presence DECREASED) read "adrenocortical dysfunction
  raises cortisol"; `skeleton_links.py` now flips a biomarker target DisMech marks DECREASED unless its name says the
  fall. Only this link changed across the 12 skeleton links files. Details in `docs/g3-joins.md`, "G3.15b:
  adrenoleukodystrophy".

## 2026-12-13 (PR 130: 3 swapped Haiku answers put back)

- **Sickle cell symptoms 10 to 11 of 28 (35.7 to 39.3 percent): avascular necrosis is now covered.** Its Haiku check
  had been filed under a neighbouring quote's key (PR 126); with the answers swapped back, "AVN ... resulting from
  recurrent vaso-occlusive episodes and chronic microvascular ischemia" (PMID 42044072) is Haiku-sound and Opus keeps
  it. The lowest share stays 0 (HBB and the 7 treatments have no join links).
- **Type 2 diabetes unchanged.** INHBB now has 1 paper for (a hedged review: activin B via ALK7 "may be important for
  inhibiting ... insulin secretion", PMID 40208114) and 1 against (islets given activin B did not change secretion);
  2 are needed. The gallstones pair changed nothing (same paper, both sound either way).

## 2026-12-13 (G3.16c: Parkinson's step links reread by Opus)

- **Parkinson's steps 8 to 13 of 38 (21.1 to 34.2 percent); genes (28.2 percent) are its lowest share again.**
  Mitochondrial dysfunction, oxidative stress, ER stress, blood-brain barrier dysfunction and loss of descending drive
  to the REM-atonia premotor neurons now have 2 to 5 papers each. Details in `docs/g3-joins.md`, "G3.16c".
- **A stronger extractor and more papers, not new queries, close one-paper links.** Opus rereading the same 24 papers
  found the second paper for 1 of 4 one-paper links; reading to 48 found it for the other 3 (as RA's G3.10d).
- **Papers state lesion outcomes, not intermediate steps.** Sublaterodorsal nucleus papers say its loss causes REM sleep
  without atonia; none says it removes the drive to medullary premotor neurons, so DisMech's two-step REM chain stays
  one link short.

## 2026-12-13 (G3.8n: asthma's DisMech links signed and searched)

- **Asthma: steps 0 of 10, symptoms 0 of 8, unchanged.** 7 of the 11 step-to-step links reach 2 papers (33 quotes kept
  by Opus of 37 Haiku-sound), but none of the 11 step-to-symptom links does, so no derivation ends at a symptom.
- **Papers list asthma's symptoms; they rarely tie one to a mechanism.** 31 quotes on symptom links, 2 sound: the
  rest are "asthma is characterised by airway narrowing leading to wheeze, ... cough" sentences, which the checker
  reads as about the disease as a whole. Two quotes go against mucus causing cough (mucus plugs often without cough).
- **A protective DisMech step.** SIRT1 deacetylation "exerts protective effects", so its 4 links lower their
  targets; `skeleton_links.py` had them as raises. Details in `docs/g3-joins.md`, "G3.8n".
## 2026-12-13 (G3.17l: one writer for gene join links)

- **`scripts/diseases/gene_steps.py links <slug>` writes a disease's gene join links from curated GO placement.**
  It reproduces G3.17a's 35 type 2 diabetes links (same ids, steps, signs, seed PMIDs and Lean claims) and its 7
  exclusions, from explicit rules plus 13 decision rows with reasons. Details in `docs/g3-joins.md`, "G3.17l".
- **The GO term that places a gene does not give its sign reliably.** "Negative regulation of" lowers and "positive
  regulation of" or taking part raises: right for 27 of the 31 type 2 diabetes genes GO alone would sign, wrong for
  4 (GCKR, GRB10 and GRB14 are parts of a process they inhibit; VPS13C negatively regulates mitophagy yet protects
  mitochondria). 4 more get no sign from GO. So the writer prints each sign's basis, and a reader checks it.
- **A step's GO term is not always its Lean entity.** In Parkinson's, step 5's entity is oxidative phosphorylation,
  but genes reach the step by reactive oxygen species metabolism or mitochondrion organization; a GO sign on those
  says nothing about oxidative phosphorylation. The writer uses the GO sign as is only when the two terms match, and
  asks for a step row otherwise.
## 2026-12-13 (PR 126: the Opus recheck's mark did not reach Lean)

- **No Lean file and no G3 measure changed.** Across the 12 evidence folders that feed Lean and have an Opus recheck,
  no quote sound in both passes has a different polarity once G-INHBB-03 (fixed by hand in PR 125) is counted. The
  recheck now wins by code (`link_evidence.py run --recheck`, `review`), so the next run cannot bring Haiku's mark back.
- **Written marks had drifted from Lean.** RA joins' `marks.tsv` and `summary.json` lacked 4 rejections from the PR
  112 review that Lean already reflected (PADI2 and CCR6 below the bar in the summary, as in Lean). One quote Opus
  turned down (RA lactate to joint destruction, PMID 42246181) was still sound in the marks; its paper keeps a second,
  Opus-kept quote, so the statement is unchanged.
- **Cause of the INHBB row: answers filed under the wrong key.** On the pending route a subagent swapped the answers
  for two calls. Rebuilding each call's prompt from cache finds 3 swapped pairs (type 2 diabetes INHBB; sickle cell
  avascular necrosis and gallstones). `model_calls fill` now refuses an answer that quotes words its own prompt lacks
  (and the answer of the call whose prompt holds them); on those two folders it flags only the swapped pairs.

## 2026-12-13 (G3.16a, b: Parkinson's step links searched)

- **Parkinson's steps 6 to 8 of 38 (15.8 to 21.1 percent).** Of 30 DisMech and hand step links, 2 reach 2 papers
  (iron and ferroptosis to neuron loss; REM atonia loss to sleep disturbance), 5 have 1, 23 none. Haiku found 15
  sound quotes in 737 papers, Opus kept 13: far below type 2 diabetes's yield. The disease-level steps (pontine
  pathology, descending drive) are not stated as causes in abstracts Haiku reads. Details in `docs/g3-joins.md`,
  "G3.16a, b".
- **Mapping steps by curie is unsafe when steps share a term.** Three new steps are inclusion body assembly in a
  context; a curie mapping matched them to alpha-synuclein aggregation and gave 3 steps for nothing. New rows map by
  Lean entity name.
## 2026-12-13 (G2.17e batch 2: 25 CL-marker cells + review rerun of 5 missed sample cells)

- **Cells share 131 to 148 of 576 (22.7 to 25.7 percent; 111 to 128 without mouse evidence); G2 moves with it.**
- **Batch 2 (25 new cells, 50 GO processes pinned in `cell_function_candidates.tsv`).** Ran `cell_quotes.py candidates`
  + `link_evidence.py` (`--pending` route, Gemini 4 Neon, $0 API). **13 of 25 cells (52%)** gained a confirmed sound
  quote (23 sound quotes; 4 settled directly from seed papers: naive T cell, uNK1 human, CD4+ TEMRA, CD14+ CD16+
  monocyte; 9 from open search: naive B cell, naive CD8+ T cell, unswitched memory B cell, lymph node macrophage,
  immature dermal DC, mature dermal DC, NKp44+ ILC3 human, NKp44- ILC3 human, CD14-low CD16+ monocyte). **12 got none**
  under strict D9/scope audit (class-switched memory B cell, CD14+ monocyte, CD14+ CD16- classical monocyte, splenic
  white pulp macrophage, exhausted CD4/CD8 T cells, lung CD8+ CD103+ TRM, interstitial DC, immature/mature interstitial
  DC, mature NKT human, CD8aa IEL — papers either named parent/other subsets, described impairment/loss of function, or
  matched only titles).
- **Review rerun of the 5 missed batch-1 sample cells (`PUB_TYPE:review`, `--max-papers 48`).** Added `candidate-reviews`
  and round `g2.17h-reviews` (`immune_cells-functions-reviews`) to `scripts/immunology/cell_quotes.py`. **4 of 5 cells
  (80%)** gained a confirmed sound quote (5 kept of 6 first-pass sound; 1 MASH expression-only quote rejected on strict
  audit): central memory CD4+ T cell, effector memory CD8+ T cell, IgM memory B cell, effector CD4+ T cell. Only
  effector memory CD4+ T cell (`CL:0000905`) stayed without a quote.
- **Total gain:** +17 cells (all 17 have non-mouse quotes, so `without mouse` also rose +17 from 111 to 128); 131
  CL-marker cells with no function remain.

## 2026-12-13 (G3.15b: Friedreich ataxia searched)

- **Friedreich ataxia: steps 0 to 5 of 9, symptoms 0 to 3 of 57**; gene and treatment stay 0 (need join links), so its
  lowest share stays 0. 34 quotes kept by Opus on 10 of 25 links, one of them against (myopathy does not cause the weakness).
- **DisMech's compound step names block the checker.** "Frataxin Deficiency and Iron-Sulfur Cluster Assembly Defect"
  read as "name both parts" left the root link at 0 sound of 18; letting either part name the step took Haiku-sound
  quotes from 11 to 37. The other 7 G3.15 skeletons may have the same names: check their meanings before searching.
  Details in `docs/g3-joins.md`, "G3.15b".

## 2026-12-13 (G2.17e: step-out and 20-cell validation sample for cells with no function)

- **Cells share 116 to 131 of 576 (20.1 to 22.7 percent; 97 to 111 without mouse evidence); G2 moves with it.**
- **Step out (rule 4).** Across all 171 cells with lineage, marker and paper but no function (163 CL-marker, 8
  HuBMAP-only): `cl-full.obo` and `cl-plus.obo` (v2026-11-13) hold **0** `capable_of` (`RO:0002215`),
  `capable_of_part_of` (`RO:0002216`) or `participates_in` (`RO:0000056`) axioms (only structural/developmental GO
  relations: `has_plasma_membrane_part`, `output_of`, `has_not_completed`). `go-plus.json.gz` (GO 2026-08-05)
  references 3 of the 171 (`memory B cell`, `immature B cell`, `B-1b B cell`), and `go-basic.obo` labels match 4
  (those 3 plus `conventional dendritic cell`), all `"X differentiation"` terms excluded under G2.17f. Ontologies
  give no free candidate functions; G2.17h's hand-pinned candidate route is required.
- **20-cell validation sample (rule 5).** Pinned 40 GO processes across 20 cells in `cell_function_candidates.tsv`
  and ran `cell_quotes.py candidates` + `link_evidence.py` (`--pending` route, Gemini 4 Neon, $0 API; Europe PMC
  fetching took ~47 min at 5 workers due to transient 500s/timeouts). **15 of 20 cells (75%)** gained a confirmed
  sound quote (29 quotes kept of 34 first-pass sound; 5 rejected on strict D9/scope audit: 3 species-neutral review
  quotes on human-specific CL terms `ILC1, human` and `ILC3, human`, 1 lung-only cDC quote, 1 indirect in-vitro
  co-culture quote): memory B cell, B-1b B cell, splenic metallophillic macrophage (mouse), perivascular macrophage,
  central memory CD8+ T cell, CD8+ CD28- Treg, conventional dendritic cell, dermal dendritic cell, effector CD8+ T
  cell, plasmacytoid dendritic cell (human), CD8+ TEMRA, ILC1 (human), group 3 ILC (human), group 2 ILC (human),
  intermediate monocyte. **5 got none** (central/effector memory CD4+ T cell, effector memory CD8+ T cell, effector
  CD4+ T cell, IgM memory B cell): papers named broader ("effector memory T cells") or narrower ("Th2") populations.
- **Model verdict (rule 5).** Cheap/pending-route extraction + strict D9/scope audit is good enough for bulk batches
  of 20–30 cells (75% yield on named subsets); an Opus batch recheck of the 29 Neon-checked quotes can run from cache.

## 2026-12-13 (G2.8b: Reactome polymer units)

- **Reactions stated in full with a paper: 1,573 to 1,677 of 1,917 (82.1 to 87.5 percent).** Each of Reactome's 33
  polymers now `has_part` its repeated unit from the content service; BioPAX drops the unit. 8 units are missing from
  BioPAX altogether and are taken from the content service with their parts. "Polymer unit" is no longer a loss.
- **Reactome gives a least unit count ("at least 3") for 21 of 34 units and never a most.** The core's count is exact,
  so the count is not stated (G2.8i). Details in `docs/g2-reactome-import.md`, "G2.8b".
## 2026-12-13 (G3.16: Parkinson's steps, step out to GO-CAM and Reactome)

- **GO-CAM and Reactome fill none of Parkinson's 69 DisMech step links; steps stay 6 of 38 (15.8 percent).** Both
  state normal molecular function (PINK1 in mitophagy, LRRK2 regulated by TRIM1, dopamine biosynthesis); the step
  links are disease-level. Matching steps by GO term needs care: two steps sharing a broad term (autophagy) match on
  every edge under it. Details in `docs/g3-joins.md`, "G3.16".
- **90 percent of Parkinson's steps is out of reach on DisMech links alone.** 23 links cover at most 29 of 38 (76.3
  percent); 9 steps lead only to symptoms off the frequency-filtered checklist. Two hand symptom links raise the
  ceiling to 36 of 38.
## 2026-12-13 (G3.15: skeletons for the 8 small diseases D3 brought in)

- **11 of the 21 small diseases with checklists now have a model** (3 before). Gaucher, Fabry, alpha-mannosidosis,
  achondroplasia, Rett, adrenoleukodystrophy, cystinosis and Friedreich ataxia are DisMech skeletons, each with a
  signed links file for the search. Every share stays 0 until the search runs. Every gene and step is in the model;
  symptoms only 10 to 54 of each checklist (Gaucher 20 of 147). Details in `docs/g3-joins.md`, "G3.15".
## 2026-12-13 (G2.8f: the Reactome import as protein forms)

- **Reactions stated in full with a paper: 505 to 1,399 of 1,917 (26.3 to 73.0 percent).** Every protein with an
  accession is now a D11 protein form; residue positions and fragment ranges are no longer lost. The probe's 100: 75
  in full (predicted 27 to 72). The G2 reactions share is unchanged (1,894). `docs/g2-reactome-import.md`, "G2.8f".
- **UniProt lengths were needed, as PR 104 found:** BioPAX gives 4,447 of 4,634 imported proteins a range, and 2,115
  of them are the whole chain. Lengths for 2,511 accessions are pinned in `data/immunology/uniprot_lengths.tsv`. The
  isoform UniProt displays (`P0DTD1-1`) is not returned by isoform search; it takes its entry's length.
- **Reactome writes -1 for a range end it does not know** (66 proteins, 77 reactions, the only loss in 19). A form
  cannot say that, so they keep their Reactome id; recorded as a new loss, "range end unknown".
- What still keeps a reaction from full: an entity with no id outside Reactome (387), a polymer unit (136, G2.8b),
  an unknown range end (77), "required" regulation (4).

## 2026-12-13 (G3.8i: type 2 diabetes step links)

- **Type 2 diabetes steps 0 to 8 of 13 (61.5 percent), symptoms 0 to 2 of 3 (66.7); lowest share now genes, 0.4
  percent (1 of 243).** The 14 DisMech step links are signed and each has 2 to 10 sound papers; four hand-written
  links join the steps to the checklist symptoms. Details in `docs/g3-joins.md`, "G3.8i".
- **DisMech names steps for the loss ("Insulin Resistance") but maps them to GO's normal function** (insulin receptor
  signaling pathway). `skeleton_links.py` now flips the sign for such a step, and for a term DisMech marks `ABNORMAL`.
- **Off-disease quotes slip past both checkers.** One quote on PCOS and one on gestational diabetes were marked sound
  by Haiku and Opus; turned down by hand. The meanings name the disease context, but the checkers accept a quote that
  names a neighbouring disease.
- **Five steps do not count yet:** hepatic glucose overproduction (no quote for its link to the disease in 24
  papers), FATP1 fatty acid uptake (leads to no symptom), chronic hyperglycaemia (its links end at retinopathy and
  neuropathy, not on the checklist), mitochondrial dysfunction and GLP-1 receptor engagement (no DisMech link).

## 2026-12-13 (G1.13k: claims written to the pinned facts of 3.4, 3.5 and 3.7)

- **G1 76.1 to 86.0 percent (229 to 259 of 301 AQA knowledge rows).** 840 claims written to the 166 required facts of
  3.4, 3.5 and 3.7's 27 heading rows and the last 4 rows of 3.2: all 31 whole for Haiku (1 before), 30 for the Opus
  second judge. Facts stated on pinned rows 332 to 480 of 497. Every pinned row of 3.2, 3.4, 3.5 and 3.7 is whole.
- **The 3.2.4 rows were a writing gap, not a selector one.** A row's written claims always reach the judge; the
  claims were about an "antibody monomer" while the facts are about an antibody. Claims on the fact's own subject
  closed them.
- **A read-back preview before any build helps writers.** Writers saw the judge's exact input for their draft; 823 of
  825 claims compiled on the first build (2 RO typing errors).
- **Reviewers still catch universals false at the edges:** autopolyploid meiosis, decomposition in water, the
  Bombay phenotype, pseudoautosomal genes, mycoheterotrophic plants, drift in one generation.
- **What is left on pinned rows is 3.1's own rows (G1.4c), a quotient (G1.9i) and method (3.3.2-9, -10).** The other
  32 rows not whole are 3.6 and 3.8's headings, which wait for pinned facts (G1.13f, h).

## 2026-12-13 (G1.13j: claims written to the pinned facts of 3.2 and 3.3)

- **G1 64.8 to 76.1 percent (195 to 229 of 301 AQA knowledge rows), after PR 107.** 924 claims written to the 258
  required facts of 3.2 and 3.3's 41 heading rows: 34 rows whole (0 before), facts stated 15 to 241. No row outside
  3.2 and 3.3 changed its verdict. Before the rebase on PR 107 it was 67.1 to 79.4 (37 rows whole).
- **The selector is path-dependent.** Rerun fresh after the rebase, it picked differently on 27 of the 41 rows; 3
  immune rows (3.2.4-2, -9, -13) that were whole lost the claims that state 2 facts each. The claims exist, so the
  fix is a selector rerun on those rows, not more writing.
- **A writer with an adversarial reviewer per batch held up.** 13 Opus writers and 13 Opus reviewers (told to refute
  each claim) drafted 815 of the claims; all compiled on the first build after merge. Reviewers caught universals
  false at the edges (lumen glucose after a meal, fetal oxygen loading) and one wrong ontology sense (GO antigenic
  variation is programmed switching, not mutation).
- **"Most" fails where a narrower subject works.** "Most antibodies have 4 chains" was not accepted as the fact; "an
  antibody monomer has exactly 4 chains; an antibody has at least 1 monomer" was, and is true of IgM too.
- **What is left is not biology the core can say.** 3.3.1-1 needs a quotient (ratio = area / volume, 6/L), the G1.9i
  gap; 3.3.2-9 and -10 are about evidence, method and law. 3.2.3-6 is an ordinary missing claim.

## 2026-12-13 (D-tasks i: Dan's checklist rules D3, D4, D6, D12, D13)

- **Parkinson's symptoms 124 to 58 (D4), as Dan's count said; its lowest share is now steps, 15.8 percent (6 of
  38).** Symptoms 17 of 58 (29.3; fatigue and freezing of gait stay joined in the model but are off the checklist),
  genes 11 of 39 (28.2; D12), treatments 18 of 27 (66.7; ioflupane and atropine off). Each rule is a named filter in
  `build_disease_data.py`, and the manifest lists what each dropped (`dropped`, per checklist).
- **The symptom rule must work by term, not by row.** Dropping only the syndromes' rows took 6 joined, typical
  Parkinson's features (Lewy bodies, cognitive impairment, sleep disturbance...) below g3.py's frequency filter,
  because their only "frequent" annotation came from an atypical syndrome and young-onset PD says "occasional". A
  symptom any other subtype carries keeps all its rows.
- **D6's DailyMed rule drops 68 drugs, not the 5 the question named.** It takes 22 off RA (auranofin, penicillamine,
  10 NSAIDs, 5 corticosteroids, and the 5 junk ones; 7 of the 22 were joined) and 21 off CAD, including every statin,
  aspirin, ticagrelor and evolocumab (CAD treatments 25 to 2). Carried out as decided; put back to Dan.
- **D12 makes every large disease's genes Open Targets at 0.7:** type 2 diabetes 1 to 243 genes, Alzheimer's 5 to
  51, Parkinson's 15 to 39, colorectal cancer 7 to 55. Mendelian genes are marked (column `mendelian`); 2 sit below
  the cut and stay (SYNJ1, POLD1). Tuberculosis still has none, so it cannot reach the bar.
- **D3 swapped 8 small diseases** (cholera, HIV, influenza, measles, poliomyelitis, atherosclerosis, pulmonary
  emphysema and fibrosis) for the next single-gene DisMech diseases whose four checklists are all imported: Gaucher,
  Fabry, alpha-mannosidosis, achondroplasia, Rett, adrenoleukodystrophy, cystinosis, Friedreich ataxia. Still 21 small
  diseases have checklists; now all 21 are complete. Cholera's G3.3 skeleton stays built.

## 2026-12-13 (G1.13d, G1.13e, G1.13g: required facts for sections 3.4, 3.5 and 3.7)

- **G1 67.1 to 64.8 percent (202 to 195 of 301): 27 more heading rows judged against fixed facts.** The merge route
  (D16) wrote 166 facts for 3.4, 3.5 and 3.7 (6.1 a row). An independent Opus reader flagged 3 of 167: why farmers
  fertilise is off a row about fertiliser's harm, "mRNA has no hydrogen bonds between its bases" is too absolute, and
  one fact was a fragment left by the copy test; all fixed. Haiku's controls pass on all 27 rows. Every plain row
  in 3.4, 3.5 and 3.7 stays whole; 7 heading rows (mRNA and tRNA structure, meiosis, natural selection, gene pool, variation) the judge had
  passed on content it chose itself now fall short. Claims state 25 of 136 facts on the 22 new pinned rows with claims; 3.5's state none.
  Next: claims written to the facts (G1.13k). `docs/g1-judge.md`, "Sections 3.4, 3.5 and 3.7".

## 2026-12-13 (G1.13b and G1.13c: required facts for sections 3.2 and 3.3)

- **G1 69.8 to 67.1 percent (210 to 202 of 301): pinning the content of 41 heading rows makes the measure honest.**
  The merge route Dan chose (D16) wrote 258 facts for 3.2 and 3.3 (6.3 a row; the hand-written 3.1 has 6.1). An
  independent Opus reader found 9 of 266 facts to fix, 8 of them off the row (cytokinesis under "mitotic stages",
  antibody function under "antibody structure", phloem evidence that is not from ringing or tracers); none past
  A-level. Haiku's controls pass on all 41 rows. Every plain row stays whole; 8 heading rows the judge had passed on
  content it chose itself now fall short. The claims on these rows state 15 of 217 facts: they were picked for the
  old judging, so the next step is claims written to the facts (G1.13j). `docs/g1-judge.md`, "Sections 3.2 and 3.3".

## 2026-12-13 (D11: protein form in the core)

- **A protein entity can now name a form: UniProt accession, optional residue range, PSI-MOD residues with
  positions, one canonical curie** (`BioLean/ProteinForm.lean`). `UniProtKB:P29466[120-297]` is a caspase-1 chain;
  `UniProtKB:P42226+MOD:00046@407` is STAT6 phosphorylated at Ser407. Residue order does not change the curie;
  a form with no range and no residue is the bare protein. No new relation, claim or rule. Lean tests pin the curies,
  `decide` checks them; the curie parser runs only as `#guard` (`String.splitOn` does not reduce in the kernel), and
  two computed curies compare slowly in the kernel, so tests pin each side to a literal. Found on the way: BioPAX gives
  17 of 30 thousand proteins the range (1, length), so the import needs UniProt's lengths to tell the full chain from
  a fragment. Worked example: the probe's STAT6 and caspase-1 reactions stated without loss
  (`BioLean/Examples/ReactomeForms.lean`), from terms `import_reactome.py` emits.
## 2026-12-13 (G2.17h: candidate functions for the cells HuBMAP gave their first marker)

- **Cells share 112 to 116 of 576 (19.4 to 20.1 percent; 93 to 97 without mouse evidence).** CL, GO, GO-CAM and MGI
  state no function for these cells, so the candidates are GO processes pinned by hand from review text
  (`data/immunology/cell_function_candidates.tsv`), never a parent's or child's (D9), searched as G2.16b's cell-mode
  `function` statements (`cell_quotes.py candidates`). Joined: centroblast (somatic hypermutation), centrocyte (B cell
  selection, MHC class II presentation), T follicular regulatory cell (suppresses humoral immunity, from its own
  definition papers) and thymic cortical macrophage (clears apoptotic thymocytes). Haiku 23 sound of 28; Opus kept 21;
  the orchestrator rejected a tonsil centroblast quote (CL has tonsil centroblast as its own cell, D9). Thymic
  medullary macrophage found no quote (papers say "thymic" or "cortical" macrophages); immature NK T cell's one quote
  says "this secretion" without naming IL-4. Lesson: a function the ontologies lack is cheap to state when reviews
  name it; the strict checker keeps the cell name exact.

## 2026-12-13 (G3.12h: atypical HUS, the last 9 symptoms and DGKE)

- **aHUS lowest share 57.1 to 81.0 percent: symptoms 12 to 17 of 21, genes 6 to 7 of 7 (DGKE).** Joined: proteinuria
  (glomerular endothelial injury), raised urea (acute kidney injury), abnormal LDH (red cell destruction), low C3 and
  low factor B (factor H loss consumes them). Lesson: a symptom joins when its link names the mechanism that makes it
  (lost filtration, haemolysis, complement consumption) with a mechanism context, not aHUS as a whole; papers state
  mechanisms causally and diseases only as feature lists. Dan's D5 now in the meanings: reduced complement and the
  metabolic abnormality stay unjoined because quotes name only C3 or one disturbance. One sound quote against reduced
  complement: many aHUS patients show no systemic complement consumption. The platelet-to-TMA links are closed
  (microthrombi are part of the TMA, not its cause). Two G3.12e joins (abnormality of blood, anaemia) break a strict D5
  reading. `docs/g3-joins.md`, "G3.12h".
## 2026-12-13 (G3.12f: hemophilia A and sickle cell disease, signed and searched)

- **Hemophilia A symptoms 0 to 2 of 24, steps 0 to 3 of 6; sickle cell symptoms 0 to 10 of 28, steps 0 to 7 of 7.
  Genes and treatments stay 0, so both lowest shares stay 0.** New `scripts/diseases/skeleton_links.py` writes a
  skeleton disease's links file (DisMech's `DECREASED` on a step's own term flips the sign; it reproduces G3.12d's
  aHUS file exactly). Opus extracts, Haiku checks, Opus rechecks: hemophilia A 137 quotes, 12 Haiku-sound, 11 kept;
  sickle cell 261, 108, 98 kept. Codex's review turned down 5 more whose meanings were too loose: 3 hemophilia quotes
  name the disease, not the clot; 2 "jaundice" quotes name only bilirubin and gallstones. Lesson: a `meaning` must not
  accept a hallmark statement or a neighbouring end. Hemophilia A's chain
  from factor VIII breaks at intrinsic tenase to thrombin generation, and 10 bleeding links find no quote that names
  the clot. Sickle cell's skeleton loops (sickling, dehydration, polymerisation). `docs/g3-joins.md`, "G3.12f".
## 2026-12-13 (G3.10f: rheumatoid arthritis, the symptoms one paper short)

- **RA symptoms 10 to 13 of 45 (22.2 to 28.9 percent), steps 9 to 13 of 16 (56.2 to 81.2); lowest share stays 22.2
  percent, now genes alone.** Joined: abnormal joint morphology (destruction), raised CRP and synovitis; on them
  destruction, cellular heterogeneity, JAK/STAT and the autoimmune response reach a symptom. Rule 4: HPO's two RA
  references (a seminar, StatPearls) gave no quote as seeds; trial seeds give drug effects, which the links turn down.
  What worked: review-only queries (`query_filter`), new Opus queries, and a second step on CRP (cytokine production,
  5 papers, mostly not about RA). JAK/STAT to ESR found no quote: reviews give the mechanism for CRP, not ESR. Opus
  kept all 10 of Haiku's new sound quotes. `docs/g3-joins.md`, "G3.10f".

## 2026-12-13 (G3.8d: rheumatoid arthritis, the last genes and treatments)

- **Genes 7 to 16 of 72 (9.7 to 22.2 percent), treatments 30 to 33 of 55; RA's lowest share 9.7 to 22.2 percent
  (genes and symptoms tie).** Rule 4 first: the 60 unjoined genes were never searched (no entity in the model), and
  GWAS Catalog, Open Targets, DisGeNET and ClinVar give gene to disease, not gene to step. GO annotations do: the new
  `gene_steps.py` places 29 of RA's 72 genes on a step, 18 with the paper of an experiment as seed. 8 of 10 GO-placed
  genes joined; STAT4 joined at 48 papers. Randomised-trial seeds (`trial_seeds.py`) joined aceclofenac; six NSAIDs
  stay one paper short because trials say "pain", not "joint pain". Opus kept 72 of Haiku's 83 sound quotes.
  `docs/g3-joins.md`, "G3.8d".

## 2026-12-12 (G3.10c: rheumatoid arthritis's DisMech step links, signed and searched)

- **RA steps 4 to 9 of 16 (25.0 to 56.2 percent); symptoms (10 of 45), genes (7 of 72) and treatments (30 of 55) do
  not move; lowest share stays 9.7 percent (genes).** All 12 DisMech step-to-step links read "agent raises target". DisMech's
  own 5 quotes, checked first (rule 4): 1 sound (leukotoxin A, NET-like release). Search: Opus extracts in batches of
  2, Haiku checks, Opus rechecks: 116 quotes, Haiku 51 sound, Opus kept 39, this agent's reading rejected 3 more and
  Codex's review 1 (central nervous system cytokines named as the joint's; a hedged quote). 10 of 12 links reach 2 papers. Chained
  onto the joined symptoms (new `render_step_chains.py`), they put hypoxia, glycolysis, lactate, mucosal dysbiosis
  and neutrophil hypercitrullination on a derivation to a joined symptom (anemia, osteolysis, ACPA, rheumatoid factor). No gene link chains through a
  step link to a symptom at the bar: only PADI2's would, and PADI2 is one paper short. 24 of the 28 kept quotes are
  from reviews; one is about osteoarthritis. `docs/g3-joins.md`, "G3.10c".

## 2026-12-12 (G3.12e: atypical HUS, genes, eculizumab and the other symptoms)

- **aHUS lowest share 0 to 57.1 percent: symptoms 4 to 12 of 21, genes 0 to 6 of 7 (DGKE's one quote was in macrophages), eculizumab joined, steps 1 to 8
  of 8.** 7 gene links and eculizumab (on step 5, the membrane attack complex) as G3.8; 14 new symptom links for the
  checklist symptoms DisMech lacks. Opus kept 86 of Haiku's 98 sound quotes. The platelet-to-renal-thrombosis link
  stays unsound at 48 papers with renal TMA as the target (its 4 quotes name thrombi, not platelets), so steps 7 and 8
  join only through `lit` links. 9 symptoms are short: papers list low C3, LDH, urea and proteinuria as features,
  not effects. `skeleton_chains.py` writes one chain per root. `docs/g3-joins.md`, "G3.12e".

## 2026-12-12 (G3.10d: rheumatoid arthritis, the symptom search finished)

- **Symptoms 3 to 10 of 45 (6.7 to 22.2 percent), steps 3 to 4 of 16; RA's lowest share 6.7 to 9.7 percent (genes
  now).** Joined: arthritis, vasculitis, fever, weight loss, joint stiffness, low neutrophil count, osteolysis (synovial
  hyperplasia, a new step). Opus rereading G3.10b's 24 papers in batches of 2 added only 13
  quotes to Sonnet's 18 (2 sound): the skimming G3.10b feared was small. The gain came from reading to 48 papers. Opus kept 35 of Haiku's 40 sound quotes (all 10 of
  G3.10b's). 7 links are one paper short at 48 papers; 8 have no sound quote. `link_evidence.py` gains
  `--extractor-model`, `--keep-earlier` and quote-level rejections. `docs/g3-joins.md`, "G3.10d".

## 2026-12-12 (G1.12l: the T and B cell responses, written)

- **G1 207 to 210 of 301 (68.8 to 69.8 percent).** 52 claims state what Opus found missing on the two immune heading
  rows: T cell activation by antigen-presenting cells, clonal selection and division into a clone, what helper T
  cells (cytokines) and cytotoxic T cells (perforin) do; and B cell receptors, clonal selection, plasma and memory
  cells from the clone, and monoclonal antibodies released by a plasma cell clone. 3.2.4-4 (not at all), 3.2.4-7
  (in part) and 3.2.4-5 (antigen-presenting cells, no claim before) are whole on all 3 Haiku draws and for Opus. No
  new construct. Every judgeable row of 3.2 now gets the same verdict from both judges.

## 2026-12-12 (G1.12k: what Opus found missing on 7 more heading rows, written)

- **G1 201 to 207 of 301 (66.8 to 68.8 percent).** 88 claims state the gaps named in the saved reasons of 4 heading
  rows (memory cells and the primary against secondary response, the causes and management of type I and II diabetes,
  the cells and chromatids after each meiotic division, why blood glucose must stay steady) and of the 3 tie-break rows
  that were not whole (mRNA and tRNA structure, random fusion of haploid gametes, the parts of a motor neurone). All 7
  are now whole for the Haiku vote (6 unanimous, 3.2.4-11 by the Opus tie-break) and for Opus as second judge. No gap
  needed a new construct. Rows that take the tie-break 8 to 6. Writing what the stricter judge names keeps working.

## 2026-12-12 (G1.12j: what Opus found missing on the margin rows, written)

- **G1 192 to 201 of 301 (63.8 to 66.8 percent).** 60 claims state the gaps Opus named on the 9 margin rows it held
  short (antibody specificity and its 4 chains, metabolic rate, 2 against 4 cells and ploidy, Pacinian specificity,
  the sources and sinks of blood glucose, binding sites in general, haem per chain, channels). All 9 are now whole for
  the Haiku vote (8 unanimous, 3.1.4.1-9 by the tie-break) and for Opus as an independent second judge. No gap needed a
  new construct. 3.1's facts 63 to 66 of 73. The selector added claims to 5 other rows, none lost; 2 rose from not at
  all to in part. Writing what the stricter judge names works; the tie-break did its job.

## 2026-12-12 (G3.8c: rheumatoid arthritis genes and treatments)

- **Rheumatoid arthritis treatments 0 to 30 of 55 (54.5 percent), genes 0 to 7 of 72 (9.7 percent); its lowest share
  0 to 6.7 percent (now symptoms, 3 of 45).** 62 links (50 drugs, 12 genes), searched entirely by Haiku subagents
  through the pending route; 139 sound quotes kept of 142 (3 rejected in review), 126 in Lean on 46 statements.
- **ChEMBL's target beats G3.12's narrowest step for RA.** 33 of the 34 G3.12-joined drugs have "inflammatory cytokine
  production" as their narrowest step, mostly by `regulates`, while TNF, IL-6 receptor, IL-1 receptor and JAK blockers
  act on cytokine signalling (step 8, cut from G3.12 as broad), and abatacept, rituximab and the antimetabolites act on
  T cells, B cells and lymphocyte proliferation. The links follow the target; the G3.12 step was a starting point.
- **NSAIDs are the hard class** (5 of 18): top-ranked papers are pharmacology, formulation and safety studies, and an
  RA pain meta-analysis gives sound quotes against ibuprofen and ketoprofen. 5 checklist rows (esomeprazole,
  famotidine, isopropyl alcohol, trientine, prasterone) have no RA mechanism: treatments ceiling 50 of 55.
- `g3.py` now matches a drug entity by `CHEMBL.COMPOUND:<id>`, so a disease needs no mapping row per drug.

## 2026-12-12 (G2.16e: the review round on the marker statements)

- **Cells share: 111 to 112 of 576 (19.4 percent); without mouse evidence 92 to 93.** G2's headline moves with it. The
  one cell is granulocyte, which lacked only a marker: "CD66b is a granulocyte-specific surface marker predominantly
  expressed on neutrophils" (PMID 40788542, human). 21 of the 33 cells with no definition paper stay out.
- **Method.** `cell_quotes.py reviews` now writes every statement round one left without a confirmed quote (is_a,
  marker, function), not only is_a: 41 statements, the 24 is_a of G2.16d (rerun free from the cache, same 38 Haiku
  sound quotes) and 13 marker and 4 function statements, reviews only, 48 papers each.
- **What the 17 new statements found.** Haiku marked 17 quotes sound on 7 statements; Opus kept 13 on 4 (granulocyte,
  CD4-positive alpha-beta T cell, mature T cell, CD19-positive B cell); an Opus refuter then rejected 1 (CD19 on
  malignant B cells only, PMID 30031396, `cell_quotes_rejected.tsv`). No function statement found a sound quote
  ("B cell mediated immunity" and "positive T cell selection" quotes were about the CD19 molecule or a stage label).
  DN4 thymocyte's pre-TCR found 3 reviews, the CD69 double-positive subsets 0 to 1.
- **What it means.** Markers were not the block: of the 21 cells still out, 19 lack a lineage quote, and 11 (CD4-positive
  alpha-beta T cell and mature T cell joined the 9) lack nothing else. Reviews found no sound is_a quote for them in
  G2.16d because Opus calls subset lists ("T cells are divided into CD4 and CD8") partial.
- About 0.8 M Haiku and 0.08 M Opus subagent tokens through the pending route; Europe PMC took about 6 minutes.

## 2026-12-12 (G2.16d: reviews state the lineage primary papers assume)

- **Cells share: 106 to 111 of 576 (19.3 percent); without mouse evidence 89 to 92.** G2's headline moves with it. The 5:
  follicular dendritic cell, monocyte, neutrophil, alpha-beta T cell and CD8-positive alpha-beta cytotoxic T cell
  (alpha-beta and cytotoxic T cell rest on mouse evidence in another piece, so 3 without mouse). Each lacked only a
  lineage quote. 22 of the 33 cells with no definition paper stay out: 19 lack a lineage quote (9 nothing else), 13 a
  marker quote, 4 a function quote.
- **Method (rule 4 step-out from G2.16b).** Primary papers write "neutrophils and eosinophils" and assume the lineage;
  reviews say "human granulocytes are classified into neutrophils, eosinophils and basophils". `link_evidence.py` links
  files take a `query_filter`, ANDed to every Europe PMC query (here `PUB_TYPE:review`); `cell_quotes.py reviews` writes
  the 24 is_a statements the first round left without a stated quote (one had only a pig quote), unseeded, and `pin`
  reads both rounds. 48 papers a statement, 1,058 reviews read; the narrow thymocyte subsets found few (2 and 25).
- **Haiku against Opus, again.** Haiku proposed 240 quotes (239 word for word in their paper) and marked 38 sound on 15
  statements; Opus kept 17 on 8 statements: 19 say it only in part (a subset list, a broader population, the marker as
  a gate), 2 not at all. A review subagent (Opus, told to refute) then rejected 2 of the 17, the two I had marked
  weakest (`cell_quotes_rejected.tsv`): leukocyte (PMID 42642614, "mobile leukocytes of shared hematopoietic lineages",
  a qualifier, not a statement) and CD19-positive B cell (PMID 42653236, CD19 as the gate that identifies B cells, the
  reverse direction). That cost leukocyte its place. Codex on PR 95 rejected a third: regulatory T cell (PMID 15032588) is about CD25+CD4+
  regulatory T cells (CL:0000792), a subset; no other cached review quote on regulatory T cells passed Opus (PMID
  40215774 says "a subset of suppressive T cells", not mature T cells). 14 count: 8 no species, 5 human, 1 pig (left out). Borderline,
  kept: the cytotoxic T cell quote says "CD8 T cells", not alpha-beta, and names no species though marked human.
- About 3.7 M Haiku and 0.16 M Opus subagent tokens through the pending route; one run stopped on the 5-hour usage
  limit and resumed from the cache. Europe PMC full texts took most of the wall clock (the first search round ran
  over 30 minutes for 24 statements).

## 2026-12-12 (G2.16b: checked quotes for the cells whose definition cites no paper)

- **Cells share: 100 to 106 of 576 (18.4 percent); without mouse evidence 87 to 89** (on top of G2.17d and G2.17i). G2's headline moves with it. The 6 cells: dendritic cell, gamma-delta T cell (both on quotes about
  no species or human cells), alveolar macrophage, DN3 thymocyte, double-positive alpha-beta thymocyte and
  CD11b-positive dendritic cell (each with at least one piece only in mouse cells). Of the 33 cells with lineage, a
  marker and a function in CL but no definition paper, 27 stay out: 14 lack only a lineage quote, 3 only a marker
  quote, 6 both, and 4 also a function with a paper.
- **Method.** `link_evidence.py` gained a cell mode (`"kind": "cell"`): one statement per cell and missing piece (33
  is_a, 20 marker, 5 function, for the 5 cells whose functions carry no paper), any one of the cell's CL objects
  allowed; the checker must name that object and the species the quote is about, and a quote about a broader or narrower
  population does not count. `need` 1: one sound paper settles a statement. Step out first: each statement was seeded
  with up to 12 papers already in the repository (kin's definition papers, CL comment PMIDs, HuBMAP row papers, GO
  function papers), 299 read; seeds settled 5 statements and gave 7 of the 37 confirmed quotes. The rest came from
  Europe PMC (4 queries, relevance and most cited, 24 papers a statement): 1,559 papers read in all. CodeRabbit found
  that the HuBMAP seeds were unpacked wrongly (a gene symbol and a tuple, not PMIDs); after the fix the 12 statements
  whose seeds changed were rerun, which added 2 quotes and moved no cell.
- **Haiku against Opus (rule 5, as G3.6 and G2.17b).** Haiku proposed 277 quotes, all word for word in their papers,
  and marked 91 sound. Opus rechecked the 91 and kept 40: 40 say the statement only in part (a narrower or broader
  population, the marker as a sorting gate, a list of subsets), 11 not at all. Haiku is too lenient alone, again.
  Review rejected 3 more (`cell_quotes_rejected.tsv`): my spot check (Gr1-high myeloid suppressor cell, PMID 22039302,
  names CD11b+ Gr1-high cells but never calls them suppressor cells), Codex (PMID 43086401 is about fetal-derived
  alveolar macrophages) and CodeRabbit (PMID 40387952 says CD4+ NKT cells, not type I NKT cells). None moved a cell.
  37 quotes on 18 statements, 15 cells.
- **Species:** 19 quotes are about mouse cells, 13 name no species (reviews, general statements), 4 human, 1 other (left
  out). Mouse quotes state the CL statement for the cell in a mouse context, with `taxon := mouse`, as MGI's functions;
  the share without mouse now drops mouse evidence in all three groups, not only functions (no earlier cell changes).
- About 4.5 M Haiku and 0.4 M Opus subagent tokens through the pending route (C13b); the `claude` CLI login is still
  expired. Europe PMC took 7 to 9 s a query; a full text it fails to serve is now asked for once per run, not once per
  statement (each failure cost 31 s of retries).

## 2026-12-12 (G1.12h and G1.12i: Opus settles the judge's margin rows; OCR A to 3 draws)

- **G1 199 to 192 of 301 (66.1 to 63.8 percent).** The 16 AQA rows whose 3 Haiku draws split on whole now take one Opus
  draw's verdict. 10 move, all heading rows: 8 whole to in part (3.1.4.1-7, 3.1.4.1-9, 3.2.4-8, 3.2.4-9, 3.4.3-6,
  3.6.1.2-1, 3.6.4.2-1, 3.6.4.2-2), 3.1.4.2-5 in part to whole, 3.3.1-3 in part to not at all. 3.1's facts 65 to 63 of 73.
- **More Haiku draws do not settle a margin row.** On 6 trial rows, 5 Haiku draws stayed split on every row and the
  vote flipped on 2: Haiku says yes to them about half the time. Opus agreed with itself on whole in 5 of 6, and agrees
  with Haiku on 250 of the 253 rows where Haiku's draws agree on whole; on the 16 split rows it says whole on 4. Opus
  disagrees exactly where Haiku is unsure, and its reasons name what the claims miss (`docs/g1-judge.md`).
- **The Opus second-judge counts lose 16 independent rows.** Those rows hold Opus's own cached answer, so Haiku and
  Opus agree there by construction (256 of 269 now, 246 before).
- **OCR A rows now have 3 draws too (G1.12i).** None is whole in any draw; in part 41 to 50, not at all 38 to 29.
## 2026-12-12 (G3.12d: first small disease models, aHUS evidence)

- **Atypical HUS, sickle cell disease and hemophilia A have models: their DisMech skeletons**, registered as RA's was.
  In the model: aHUS symptoms 7 of 21, genes 7 of 7, steps 8 of 8; sickle cell 15 of 28, 1 of 1, 7 of 7; hemophilia A
  11 of 24, 1 of 1, 6 of 6. No drug is in any skeleton. Sickle cell's 33 DisMech links cite no paper.
- **aHUS, the nearest: symptoms 4 of 21 (19.0 percent), steps 1 of 8 (12.5), genes 0 of 7, treatment 0 of 1.** 10 of its
  19 links hold a sound quote after the search (Opus extraction, Haiku check, Opus recheck turned down 1 of 15). The
  chain from the complement steps breaks at "platelet aggregation raises renal microvascular thrombosis" (no quote
  in 24 papers); with it, 5 of 8 steps would join.
- Each aHUS link has `"need": 1`, so seeds settle it at 1 sound paper. `skeleton_chains.py` chains a
  skeleton's stated links into derivations to its symptoms. `docs/g3-joins.md`, "G3.12d".

## 2026-12-12 (G3.12b: checklists for the 21 small diseases with an approved drug)

- **21 small diseases now have the four checklists, all imported as the large ones are; 13 are complete.** The 5
  infections have no gene import, and atherosclerosis, pulmonary emphysema and pulmonary fibrosis have no DisMech
  file, so 8 cannot count toward G3 as the measure stands (question under Blocked on Dan). G3 stays 0 of 100 small:
  no small disease has a model.
- **Drug to step for small diseases: 35 of 163 drugs join a step** (diseases with steps). Pathogen drugs join almost
  none (malaria 0 of 20, influenza 0 of 20, HIV 2 of 41), as G3.12c expects; all 19 hemophilia A drugs join.
- **A subtype's DisMech file cannot be picked by rule.** Nearest MONDO subtype by name chose HIV wasting syndrome for
  HIV and graphite pneumoconiosis for pulmonary fibrosis, so the two subtype files used (AIDS, paralytic
  poliomyelitis) are named in the script and checked against MONDO at build time.
- **Nearest to the bar: atypical HUS, sickle cell disease, hemophilia A** (`docs/g3-joins.md`, "G3.12b").

## 2026-12-12 (G3.13d: Parkinson's symptoms, import first)

- **Parkinson's symptoms stay 19 of 124 (15.3 percent); no share moves.** 11 links with an Opus extractor (hyposmia,
  anosmia and constipation reread from imported papers; falls, axial, limb and leg dystonia, hypometric saccades,
  urinary incontinence, nocturia and neurogenic bladder new): hyposmia, hypometric saccades and neurogenic bladder end
  one paper short. Opus turned down 2 of Haiku's 7 sound quotes.
- **DisMech's best Parkinson's import does not count.** Its quoted chain to neurogenic orthostatic hypotension (steps
  35, 37, 38) ends at terms HPO marks occasional, so the checklist drops them. Its hyposmia and constipation "edges"
  are a hypothesis and an UNKNOWN-type edge with no causal quote.
- **Narrow HPO signs are rarely the subject of a causal sentence.** Papers name the mechanism and the syndrome
  (overactive bladder, olfactory dysfunction), not the checklist's term. More search will not lift this share much.
- `imported_pmids` on a link: papers from DisMech or a sibling link's search, read before any new search.
## 2026-12-12 (G2.17i: the two uterine NK cells by their decidual names)

- **Cells share 99 to 100 of 576 (17.2 to 17.4 percent); without mouse evidence 86 to 87.** Uterine NK 2, human, gained
  chemokine production: once its link named dNK2 (Vento-Tormo 2018, which its definition cites), Haiku marked 2 quotes
  sound ("dNK2 and dNK3 subsets produce significantly higher levels of XCL1", PMID 42212143; the same in PMID 42942017),
  Opus kept both, and both papers are about human decidua. Uterine NK 1 found no quote in 24 papers for regulation of
  trophoblast migration.
- **CL's gap is the abbreviation, not the name.** CL 2026-11-13 has "decidual natural killer cell 1" (and 2, 3) as NARROW
  synonyms citing PMID 30429548, and "uNK1" as a RELATED abbreviation, but no "dNK1", the name papers use. The link
  script reads only EXACT synonyms, so it named neither. Only the two links changed, so the other 9 stayed cached.

## 2026-12-12 (G2.17d: papers for the functions CL definitions state but their cited abstracts do not show)

- **Cells share 92 to 99 of 576 (16.0 to 17.2 percent); without mouse evidence 81 to 86.** G2 is still set by cells.
  7 of the 11 cells gained `cell capable_of process` with a searched paper: transitional stage B cell (leukocyte
  migration), mature conventional dendritic cell (antigen processing and presentation), CD8-positive CD25-positive
  regulatory T cell (negative regulation of immune system process), plasmablast (immunoglobulin production), human MAIT
  cell (cytokine production), all with a human paper; splenic marginal zone macrophage (phagocytosis) and natural
  regulatory T cell (regulation of immune system process) on mouse papers only.
- **Method.** One link per cell, the G3.5 search with no seeds (the definition's papers were read in G2.17b), Haiku
  as searcher and checker, Opus rechecking every quote Haiku passed, all through the pending route (4 Haiku rounds, 2
  Opus). Haiku passed 40 quotes on 8 cells; Opus kept 31 on 7. The checker names no species, so Opus 5.5 read it from
  each kept quote's abstract or full text and pinned it (`cell_function_species.tsv`); 17 quotes name human or mouse
  cells and count, the rest (mostly reviews) name none. Lean: `fnpaper_` lists in `CellGOFunctions.lean`.
- **Why 4 cells did not gain.** Uterine NK 1 and 2: the literature calls them dNK1 and dNK2 (Vento-Tormo 2018, which the
  definition cites) and CL lists no such synonym, so Opus rejected the one uNK2 quote (dNK2 makes XCL1) on its name and
  uNK1 found none. T1 B cell: papers call them "recent bone marrow emigrants", an origin, not migration as a function.
  Tonsil centroblast: every quote is about centroblasts in general, a broader population (the parent stand-in question).


## 2026-12-12 (G1.12f: judge votes)

- **G1 197 to 199 of 301 (65.4 to 66.1 percent), each row now the vote of 3 Haiku judge draws.** A plain row takes
  the median verdict; a required fact counts when 2 of 3 draws state it. 5 rows move: 3.2.4-8, 3.2.4-9 and 3.6.1.2-1
  to whole, 3.4.2-2 from whole to in part, 3.5.4-5 from not at all to in part. 3.1's pinned rows do not move (65 of
  73 facts).
- **The judge's luck is about plus or minus 8 rows, not 1 to 3.** The draws disagree on 23 of 269 rows: 188 rows are
  whole in all three draws, 11 by 2 to 1, and 5 more in 1 of 3. G1 lies between 188 and 204 with this judge.
- **Voting moved Haiku slightly away from Opus** (the same verdict on 246 of 269 rows, 249 before). Majority voting
  steadies a judge; it does not make it agree with a stronger one.
- The cache key gained a draw index (`biolean/model_calls.py`); draw 0 keeps every earlier answer.


## 2026-12-12 (G1.12d: a steadier selector)

- **A selector rerun now changes only rows that gain a new candidate, and only by adding it.** A row keeps its chosen
  claims while its text is unchanged; the selector is asked only when a claim never offered to the row becomes a
  candidate, and only such claims may join. Replaying G1.9m's change from G1.11e's choices: 25 rows had a new
  candidate (G1.9m's own rerun reselected 84 rows, 59 of them only because the retriever reordered the same
  candidates) and 2 changed their chosen claims (G1.9m: 45): 3.8.4.1-4 gained 6 PCR claims, 3.5.2-6 gained one.
  A second run asks nothing.
- **G1 197 of 301 (65.4 percent; was 194).** 3.1.4.1-7, 3.1.4.1-9 and 3.6.4.2-2 are whole again, 3.5.4-5 is back to
  not at all (all four back to their G1.11e claims and cached verdicts); 3.1's required facts stated 62 to 65 of 73;
  Opus 3.6.4.1-2 back to whole.
- **The lost rows were noise, and partly judge noise.** Two fresh Haiku selector draws per row disagreed with each
  other and with both earlier runs. Two fresh Haiku judge draws on four claim sets per row gave the same verdict for
  every set of a row: the claim set did not matter. But 3.1.4.1-7 was whole in one draw and in part in the other, and
  3.1.4.1-9 and 3.6.4.2-2 were in part in all 8 of their draws, so their cached "whole" may be a lucky draw.
  The judge's own noise (about 1 to 3 rows) is now the larger term: G1.12f.

## 2026-12-12 (G2.9f: papers for the inborn errors whose OMIM disease had no cited symptom)

- **Inborn-errors share 438 to 466 of 559 (78.4 to 83.4 percent).** 29 of 44 rows gain one immune symptom with a
  paper whose quote Haiku and then Opus marked sound; 28 had a step (11q23 deletion has none). Rows with a symptom: 438
  to 467. G2.13e's two inheritance conflicts were left out. (429 to 457 before rebasing on G2.13d's steps.)
- **Rule 4 paid for a third.** Seed papers first: the PMIDs HPO cites for any annotation of the disease and those its
  UniProt disease note cites (119; 112 in Europe PMC). 13 links found a sound quote in a seed and 3 needed no search;
  20 of the 85 accepted (link, paper) pairs are seeds (11 links); 84 distinct papers. The rest came from Europe PMC (1,060 papers read in all).
- **Opus kept 93 of Haiku's 113 sound quotes.** Rejected: C8 deficiency without the subunit (C8A, C8B), Fanconi
  anaemia or epidermodysplasia verruciformis in general for one subtype (BRCA1, CIB1), FCAS without NLRC4, raised
  interferon-alpha or GM-CSF without saying it is in the blood (ATAD3A, CSF2RA), "highly susceptible" as a risk.
- **15 rows found nothing:** C9, CCR2, CD59, FANCL, FANCM, LSM11, the NLRP1 vitiligo row, PSMB4, RAD51C, RNASEH2B, THBD,
  XRCC2 (no sound quote), BRCA1, CSF2RA, RANBP2 (Opus rejected all). Several picks were weak from the start (the
  pickers said so): THBD's OMIM disease is a thrombophilia with no immune feature, FANCM's is ovarian failure, and the
  Fanconi subtypes have few reported patients.
- **Two doubts for G2.7.** DBR1's quote describes a patient from the DBR1 brainstem encephalitis series (Zhang 2018),
  while the row's OMIM disease is the xerosis and growth failure syndrome (Shamseldin 2023). 31 of 85 papers are
  author statements (reviews, or cell and animal papers stating the patients' feature as background), not studies of
  patients: evidence `EPR` (ECO:0000304), against `EP` (ECO:0000180) for the 54 that are.
- **Europe PMC answered 503 for minutes at a time**: the old 1-2-4 s retries crashed the first seed download, and
  G3.13b's retry (merged meanwhile, about 31 s) is also shorter than the outages seen. `urllib_fetch` now waits up to
  about four minutes on 429, 502, 503 and 504 (Retry-After honoured); a 500, which Europe PMC gives for some full texts
  every time, gets 3 tries. Six rounds of Haiku answers for the search, one of Opus for the recheck.

## 2026-12-12 (G1.9m: the principles of PCR as claims)

- **3.8.4.1-4 (principles of PCR) is whole for both judges on its own claims.** 37 claims state the three steps of a
  cycle in order, their temperatures, a heat-stable DNA polymerase extending primers, and the doubling (one cycle uses
  1 fragment and makes 2). Opus moved from in part to whole; Haiku stays whole, now with a reason that names the steps.
  The other rows of 3.8.4.1 kept both verdicts.
- **G1 194 of 301 (64.5 percent; was 197).** The loss is selector noise: the new claims reshuffled the retriever, 46
  rows changed their chosen claims, and Haiku moved 3.1.4.1-7, 3.1.4.1-9 and 3.6.4.2-2 from whole to in part (none had
  a PCR claim as a candidate). G1.12d (a steadier selector) is now worth more than further single-row claims.


## 2026-12-12 (G1.11e: the Kimball claims are selectable)

- **G1 unchanged: 197 of 301 AQA knowledge rows whole (65.4 percent).** The selector now offers G1.11b's 152 Kimball
  claims; one was a candidate for 53 rows and chosen for 3. Vaccination (3.2.4-12) gained its first claim (tetanus
  toxoid lowers tetanus risk) and is in part for both judges; HIV (3.2.4-15) went from not at all to in part for Opus
  (HIV-1 causes AIDS). No Kimball claim made a row worse.
- **Selector noise is larger than Kimball's effect.** 90 rows' chosen claims changed; 2 rows became whole and 2 lost
  it, all on our own written claims (`docs/g1-judge.md`, "Kimball claims selectable"). Kimball can only add to heading
  rows, which wait on required facts (G1.13b to h).

## 2026-12-12 (G2.17g: definition-text functions for the 12 HuBMAP-marker cells)

- **Cells share unchanged: 92 of 576 (16.0 percent).** The 12 cells that gained their first marker from HuBMAP
  (G2.16c) have a definition paper and a marker but no function. None of their CL definitions states one: they give
  place (germinal centre light or dark zone, thymic cortex or medulla, B cell follicles), markers (Egr2, CXCR5) or a
  development stage ("finish the process of beta selection", a development step the extract prompt leaves out).
  Haiku (via a subagent, G2.17b's route) said no function for all 12; my reading agrees. With no quote to check, no
  Opus recheck ran. `def_functions.py`'s `todo()` now counts a HuBMAP marker as a marker (189 cells, was 177).
- **Next:** these cells need a paper search for a function (G2.17h), or Dan's parent stand-in ruling (G2.17e).

## 2026-12-12 (G3.13c: Parkinson's new symptom links, and the checklist's ceiling)

- **Parkinson's symptoms 15 to 19 of 124 (12.1 to 15.3 percent), still Parkinson's lowest share.** Sleep
  disturbance (alpha-synuclein aggregation, 4 papers), anxiety (lowered serotonergic transmission, 3), fatigue
  (serotonergic transmission, 2) and dyskinesia (levodopa, 9) joined. DisMech's step for anxiety is raphe neuron loss
  (step 11), but the quotes measure serotonergic function (transporter binding), so Lean states that, as it does
  striatal dopamine; step 11 does not count (Codex review). Steps stay 6 of 38.
- **Dyskinesia is a treatment-to-symptom link.** In Parkinson's it is levodopa-induced, so the model now explains it by
  its cause; a drug that treats a symptom (pimavanserin, hallucinations) still explains nothing.
- **Sleep disturbance rests on REM sleep behaviour disorder**, which HPO files under it: a cause of the narrower
  disorder is a cause of the parent, so the PR 47 rule holds. Two of its four papers are mouse, two idiopathic RBD.
- **Opus kept 22 of Haiku's 25 sound quotes.** Beside the bar, sleep and dyskinesia read established, anxiety
  unsupported, fatigue contested (raphe SERT binding not correlated with fatigue in de novo patients). A quote that
  RBD can arise without alpha-synuclein was turned down as a refutation (Codex): another cause refutes nothing.
- **The symptoms checklist cannot reach 90 percent as built.** All 124 terms come from HPO's annotations of subtypes;
  66 only from atypical monogenic syndromes (Kufor-Rakeb, PLA2G6, FBXO7 and others), and 41 of those are not
  Parkinson's features (spasticity, supranuclear gaze palsy, intellectual disability, raised creatine kinase), so no
  step of the model reaches them: ceiling 83 of 124 (67 percent). 18 unjoined terms sit under a joined parent in HPO.
  No source (DisMech, HPO's papers, Monarch) joins many at once. Question for Dan under Blocked. `docs/g3-joins.md`,
  "G3.13c" and "Step out".

## 2026-12-12 (G1.4b, the last plain rows of AQA section 3.1)

- **G1 64.8 to 65.4 percent (195 to 197 of 301 AQA knowledge rows).** 40 of 3.1's 41 plain rows are now said whole by
  Haiku and by Opus. Four rows needed only better claims (8 claims, one new term): cellulose named through its GO
  biosynthetic process (ChEBI's label for cellulose is "(1->4)-beta-D-glucan"), DNA as the genome of every cellular
  organism, RNA length as a number (most RNA molecules are 20 to 10,000 nucleotides), ATP synthase tied to
  respiration in mitochondria and to photosynthesis in chloroplasts.
- **The last plain row, 3.1.4.2-6 (ideas about enzymes revised over time), is history of ideas, not a "because".**
  The core has no read-back for `Rivalry`; it keeps no claim. 3.1's other rows not whole are all pinned heading rows.
- **The selector rerun cost two heading rows.** 3.1.3-6 lost the "compact energy store" fact for both judges (the "so"
  between C-H bonds and energy per mass is C12's reason link); 3.1.3-9, the judge-noise row, went to in part for Haiku
  only. 3.1.3-5 stayed whole. Facts stated in 3.1: 66 to 64 of 73.
- **Bare claims are universal, a seventh time.** An Opus reviewer found "a genome inside a cell is DNA" false (RNA virus
  and viroid genomes inside cells; now scoped to cellular organisms) and softened mitochondrial ATP synthase in
  respiration to "most" (bloodstream trypanosomes run it in reverse). `docs/g1-judge.md`, "Section 3.1, the last plain rows".

## 2026-12-12 (G3.10b: rheumatoid arthritis step-to-symptom links)

- **RA symptoms 0 to 3 of 45 (6.7 percent), steps 0 to 3 of 16 (18.8 percent); lowest share stays 0** (genes and
  treatments not started). Joined at 2 papers: anemia (inflammatory cytokine production), anti-citrullinated protein
  antibody positivity (neutrophil extracellular trap formation), rheumatoid factor (B cell and plasma cell responses).
- **No source names the step that causes an RA symptom.** DisMech's 32 RA phenotype entries carry free-text notes only;
  HPO gives no cause. 24 links from 8 steps are written by hand (`data/evidence/rheumatoid_arthritis_symptom_links.json`).
- **The symptom ceiling is 35 of 45 with this checklist.** 8 rows are psoriasis signs and 2 have no clear step; 8 more
  (Felty infections) follow from another symptom and 3 are a step or the disease itself.
- **12 links searched, 31 quotes, 10 sound.** Extraction through 4-call Sonnet subagent batches found half as many
  quotes a link as Parkinson's run; smaller batches are the next thing to try. `docs/g3-joins.md`, "G3.10b".

## 2026-12-12 (G3.10: rheumatoid arthritis baseline)

- **RA's baseline: symptoms 0 of 45, genes 0 of 72, treatments 0 of 55, steps 0 of 16; lowest share 0 percent.** All
  four checklists and the model are imports (HPO 2026-12-09, Open Targets 26.09, ChEMBL 37, DisMech 6785e66); nothing
  is hand-curated. Details and pins: `docs/g3-joins.md`, "G3.10".
- **The model is G3.3's DisMech skeleton**, now a default build root and RA's entry in `lean_models.json`. It holds 8 of
  the 45 symptoms, 12 of the 72 genes, all 16 steps and no drug. `g3.py` now maps a skeleton step to the checklist step
  of the same DisMech name, so the other skeleton diseases need no mapping file either.
- **Quotes alone cannot lift RA's steps or symptoms.** All 12 DisMech links run step to step; none reaches a symptom.
- **Checklist quirks kept as imported:** 9 symptom terms come only from psoriasis-related juvenile idiopathic arthritis,
  which MONDO places under RA; 5 ChEMBL rows (esomeprazole, famotidine, isopropyl alcohol, trientine, prasterone) rest
  on a DailyMed label alone.
- Fix: `g3.py` read the skeleton library's `UnsignedLink.statement` function as a statement; a statement is now a
  constant `def name : Statement` only. Parkinson's numbers are unchanged.

## 2026-12-12 (G2.16c: HuBMAP ASCT+B tables as the paper for cell markers)

- **Cells share: 83 to 92 of 576 (16.0 percent); without mouse evidence 73 to 81.** G2's headline moves with it. The
  9 cells had a definition paper, lineage and a function but no CL marker axiom: macrophage, thymic macrophage, lymph
  node tingible body macrophage, CD8-positive alpha-beta memory T cell (its function is mouse only, so not in the 81),
  cytotoxic T cell, CD4-positive alpha-beta cytotoxic T cell, MAIT cell, monocyte-derived dendritic cell, cycling B cell.
  Each has at least one marker paper whose MeSH says Humans.
- **Source:** HuBMAP's ASCT+B tables, CC BY 4.0, latest on lod.humanatlas.io on 2026-12-12, pinned by sha256: blood
  (`blood-pelvis` v1.4, the only blood table), bone marrow v1.6 and `bonemarrow-pelvis` v1.3, lymph node v1.4, spleen
  v1.6, thymus v1.5, and palatine tonsil v1.2 as a sixth lymphoid organ. 301 rows name one of the 576 cells (84 cells);
  75 of those cells have a row with a reference.
- **Each statement cites the row's own reference, never the table's general publications:** `cell expresses gene`
  (RO:0002292, HGNC gene), ECO:0000304, one evidence item per paper and table, noting whether the table lists it as a
  protein or RNA marker (as the rows citing that paper give it) and the paper's species. 916 statements on 74 cells,
  95 papers; 30 of the 74 had no CL marker. Species by PubMed MeSH, per evidence item: human 1,633, human with mouse or
  rat 302, mouse or rat only 78, not given 129 (no MeSH yet). The papers are cited for the row; that each shows the
  marker is G2.7's check.
- **The tables' gene ids need checking (CodeRabbit on PR 72).** A marker is kept only when its label is a name HGNC
  gives its id (symbols, names, previous and alias ones; pinned in `asctb_hgnc.tsv`). 29 of the marker mentions on G2
  cells fail. 17 carry another gene's id: GATA3 is written with CD79B's id, and CD40LG's is used for B3GAT1, VCL's for
  VPREB1, IGHG1's for IGHE, and 7 more. One, CLEC4E, has an id HGNC never issued. 12 have the right id but a label
  that is no HGNC name: HLA-DRA written as its UniProt protein name (10), and "HAL-DQB1" (2). These 12 are left out
  too, by the same rule. None of the 29 changes a cell's place in the share.
- **DOI-only references do not count.** 140 of 149 references have a PubMed record (131 of 138 DOIs, all PMIDs and
  PMCIDs). The 7 other DOIs are two bioRxiv preprints, an ASH meeting abstract, two books, a JCI DOI PubMed does not
  index, and a Biologia paper; with 2 ISBNs and 6 web pages they are kept in `asctb_refs.tsv` but not cited. Evidence
  keys a paper by PMID, as G2.16 did for definition refs, and most of these are not peer-reviewed papers.
  Hand-typed links are read by rule: stray spaces, journal and PMC URLs, `%2f`, Elsevier PIIs without their parentheses.
- **G2.16b's 18 cells: none closed.** Dendritic cell, neutrophil and precursor B cell gain a cited marker, but their
  lineage still has no paper, which the bar needs. HuBMAP's CT columns nest cell types, but the row's reference is cited
  for the markers, so they were not used as lineage. Cells with all three and no lineage paper are now 33 (7 more, which
  HuBMAP gave their first marker: B cell, monocyte, regulatory T cell, leukocyte and 3 others); 13 of the 33 have a
  cited marker, so G2.16b's search needs only the is_a statement for them.
- PubMed, not Europe PMC, resolves the refs (`import_asctb.py`): Europe PMC took 20 to 30 s a query today.

## 2026-12-12 (G1.9g, AQA section 3.8 plain rows)

- **G1 54.8 to 64.8 percent (165 to 195 of 301 AQA knowledge rows).** All 25 plain rows of section 3.8 (the control
  of gene expression: mutations, stem cells, transcription factors, epigenetics, RNAi, genome projects, recombinant
  DNA, VNTRs) are said whole by Haiku and by Opus at the first reading; 203 claims, all compiled at the first build.
  The other 13 of 3.8's 38 knowledge rows are headings (G1.13h). Every plain row of sections 3.2 to 3.8 is now whole.
- **The gain of 30:** 24 plain rows (3.8.1-3 was already whole from 3.4's claims), the heading rows 3.8.2.1-6
  (unipotent cells and cardiomyocytes) and 3.8.2.2-2 (epigenetic control), and 3.1.3-6, 3.4.2-2, 3.4.3-5 and 3.6.4.2-2
  moved by the selector rerun; none lost. Facts stated in 3.1: 65 to 66 of 73.
- **What now holds G1 back is the heading rows.** Of the 106 rows not whole, 101 are headings (95 in 3.2 to 3.8 with
  no required facts, waiting on Dan's call on G1.13; 6 pinned rows of 3.1) and 5 are plain rows of 3.1 (G1.4b, C12).
- **Bare claims are universal, a fifth time.** Two Opus reviewers found 15 points as universals and 6 rows short;
  all but one fixed before judging. False as written: iPS cells only from adult cells (also fetal and embryonic),
  every recombinant DNA job adds a promoter, every vector insertion uses restriction enzymes and ligase (Gibson, TOPO),
  every minisatellite varies between people, every transcription factor binds DNA (TFIIB). GO:0043657 "host cell"
  is a host in the infection sense, not a cloning host. Gaps closed: the "because" links (a silent mutation depends
  on a degenerate code; translating transferred DNA depends on a universal code, transcription and translation) and
  environment acting on transcription through methylation and deacetylation.
- **GO has retired DNA methylation and histone acetylation** (GO:0006306, GO:0016573 obsolete); both are local terms
  under GO's methylation and protein acetylation. RNAi is GO:0035194 (regulatory ncRNA-mediated post-transcriptional
  gene silencing, which took over GO:0016246). `docs/g1-judge.md`, "Section 3.8, plain rows".
## 2026-12-12 (G2.13d: steps from papers for the last 9 step-less inborn errors)

- **Inborn-errors share 429 to 438 of 559 (76.7 to 78.4 percent).** All 9 rows that had a symptom but no step gain one:
  FAT4 (lymph vessel development), PAX1 (thymus development), SAMD9L (negative regulation of cell proliferation),
  SASH3 (positive regulation of T cell activation), SP110 and ZBTB24 (positive regulation of transcription), RNU4ATAC
  (mRNA splicing), RNU7-1 (histone mRNA 3' end processing), SNORA31 (rRNA pseudouridine synthesis). Rows with a step:
  531 to 540. Each step is `product involved in GO process`, with 1 to 7 papers (25 in all) whose quotes Haiku marked
  sound and Opus confirmed.
- **Rule 4 paid in part.** The case reports UniProt's disease note (or HPO, for the RNA genes) cites, read first,
  gave a confirmed quote for 4 of 9 (RNU4ATAC, SAMD9L, SASH3, SNORA31); the other 5 needed the Europe PMC search.
  SP110's search found only a quote about regulation *of* SP110; its step comes from the 2000 report that SP110
  activates a reporter gene (PMID 10913195), added as a seed paper on a second run.
- **Opus rejected 6 of Haiku's 34 sound quotes:** the SP110 quote above, 4 RNU7-1 quotes that name the U7 snRNP but
  not the U7 RNA, and a SASH3 quote that lists patients' findings (mitogen, not T cell receptor, stimulation) without saying the deficiency causes them. As in G2.17b, Haiku alone is too
  lenient.
- **Weakest steps:** FAT4's and PAX1's single papers are reviews (or a review's sentence) citing other work, FAT4's
  about mice. They pass the checker's test; G2.7's paper audit should sample them first.
- About 0.85 M Haiku and 0.14 M Opus subagent tokens (pending route, C13b; the `claude` CLI login is still expired);
  60 quotes from 49 papers checked.

## 2026-12-12 (G3.13b, Parkinson's next symptoms)

- **Parkinson's symptoms 12 to 15 of 124 (9.7 to 12.1 percent); still the lowest share, so G3's measure for
  Parkinson's.** Akinesia, hypokinesia and mental deterioration joined after reading 48 papers a link in place of 24.
  The other 13 links one paper short or below gained nothing from papers 25 to 48.
- **Opus agreed with Haiku on all 9 new sound quotes**, but 3 (pill-rolling tremor) fail the rule that a quote must
  name the symptom itself, not a neighbour (here resting or Parkinsonian tremor); rejected as in PR 47.
- **Reading deeper is near its end for narrow HPO signs.** Papers explain the cardinal syndrome, rarely micrographia
  or hypomimia; more of those needs a rule on when a sign may inherit its parent syndrome's link (Blocked on Dan).
- `link_evidence.py run --ids` no longer drops the other links' marks; Europe PMC 5xx is retried 6 times.
  `docs/g3-joins.md`, "G3.13".

## 2026-12-12 (G1.9f, AQA section 3.7 plain rows)

- **G1 48.5 to 54.8 percent (146 to 165 of 301 AQA knowledge rows).** All 19 plain rows of section 3.7 (genetics,
  populations, evolution and ecosystems) are said whole by Haiku and by Opus; 116 claims, all compiled at the first
  build. The other 12 of 3.7's 31 knowledge rows are headings (G1.13g).
- **The gain of 19:** 17 plain rows (3.7.1-3 and 3.7.3-3 were already whole), the heading rows 3.7.2-3 (gene pool and
  allele frequency) and 3.7.3-9, and 3.1.4.2-2, 3.4.4-3 and 3.5.3-5 moved by the selector rerun; less 3.1.4.2-5,
  3.4.2-7 and 3.4.3-5. Facts stated in 3.1: 63 to 65 of 73.
- **TAXRANK:0000006 is the rank, not a species.** One Opus reviewer read the claims as universals and found 11 points:
  "species" (the rank) used as a taxon in 6 claims, two bare "adaptation is determined by abiotic (biotic) conditions"
  (warning colouration; antifreeze proteins), "two alleles at a locus" read as two kinds of allele, competition for
  mates filed under competition for survival. A second read the rows whole and found 8 points, 7 new (favourable alleles, wide
  variation, one species per population). 17 fixed with a local species taxon, the niche (not each adaptation) set by
  both conditions, allele copies, and new claims; 1 declined (the phenotype depends on the environment is AQA's
  definition). 3.4's claims still use the rank (G1.9j). Codex's review: `count` and `atLeast` count parts, so
  "a population has 1 species" put a species inside a population; restated, no verdict moved.
- **No formula needed.** Hardy-Weinberg (3.7.2-4, -5) and the population estimate (3.7.4-12) are maths rows, outside
  G1's knowledge rows; no plain row of 3.7 needed a difference or ratio of quantities. `docs/g1-judge.md`, "Section
  3.7, plain rows".
## 2026-12-12 (G1.9e, AQA section 3.6 plain rows)

- **G1 44.2 to 48.5 percent (133 to 146 of 301 AQA knowledge rows).** All 14 plain rows of section 3.6 (organisms
  respond to changes) are said whole by Haiku and by Opus; 120 claims, all compiled at the first build. The other 28
  of 3.6's 42 knowledge rows are headings (G1.13f).
- **The gain of 13:** 14 plain rows, and 3.1.2-1 and 3.1.4.2-5 moved by the selector rerun; less 3.1.6-5, 3.2.3-6 and
  3.5.3-5 (NPP = GPP - R, which gained a claim and is now in part for both judges: the core cannot state a
  subtraction). Facts stated in 3.1: 63 of 73, unchanged.
- **Bare claims are universal, a fourth time.** One Opus reviewer found 23 points: 5 false ("a generator potential is
  a depolarisation", false for rods and cones; "every target cell of insulin gains glucose channels", false for liver
  cells; "every skeletal muscle pulls on the skeleton", false for facial muscles; osmoregulation stated for organisms
  with no blood), 9 misleading, 4 gaps. 20 fixed by context (in a hepatocyte, in Mammalia, in a Pacinian corpuscle) or
  a narrower local term; 3 declined.
- **Two ids read back wrong.** PR:000009054, reused from the textbook rounds, reads back as "preproinsulin" (the pinned
  PR label), and UBERON:0001134 as "skeletal muscle tissue"; replaced by CHEBI:145810 (insulin) and UBERON:0014892.
  `docs/g1-judge.md`, "Section 3.6, plain rows".
## 2026-12-12 (G2.9j: GeneReviews as the paper for OMIM-only symptoms)

- **Inborn-errors share 420 to 429 of 559 (75.1 to 76.7 percent).** 9 rows gain a symptom with a paper (all had a
  step): FANCA, FANCE, DKC1, two RTEL1 rows, CTC1 (Coats plus), SBDS, PTEN, CFH. Rows with a symptom: 429 to 438.
- **Rule 4 paid, but only for a quarter.** Of G2.9f's 55 rows (an OMIM disease, no symptom with a paper; 53 when
  G2.9d counted), NCBI maps the OMIM disease of 14 to a GeneReviews chapter, 13 diseases in 6 chapters (Fanconi
  anemia, telomere biology disorders, Shwachman-Diamond, PTEN hamartoma, C3 glomerulopathy, Aicardi-Goutieres).
  Complement, interferon-gamma receptor, MHC and most combined immunodeficiencies have no chapter.
- **Checked quotes, not the mapping alone.** Haiku read each chapter's clinical sections against 48 candidate terms
  and found quotes for 17; Opus kept 12. Rejected: a neutrophil grading-table row, "MDS or AML" as leukemia,
  "persistent or intermittent" as persistent neutropenia. Aicardi-Goutieres 2 (RNASEH2B) states neither candidate.
- **A chapter's statement covers its rarest subtypes by default.** All 12 rest on the chapter's whole disorder ("FA",
  "DC/TBD"); for FANCE (1 percent of FA) or Coats plus that is the authors' generalisation, not a subtype report. A
  first Haiku pass (before the per-gene sections were added) also passed FA-wide quotes for BRCA1 and XRCC2 subtypes,
  which have few reported patients; the second did not.
- **GeneReviews dates.** PubMed gives every chapter 1993 (the book's start); the evidence year is the chapter's last
  update (2016 to 2026). NCBI's FTP files are not versioned: pins fail when NCBI updates them.
## 2026-12-12 (C13b: the evidence search runs without the `claude` CLI)

- `scripts/evidence/link_evidence.py run` and `check` take `--pending FILE` (the C13 route in
  `biolean/model_calls.py`): uncached model calls are written for subagents, `fill` caches their answers, and a rerun
  continues. The helper now takes a script's own cache file and answer field, so every answer the evidence cache held
  before stays valid. A link that waits writes no marks row (an earlier marks.tsv keeps its rows) and the summary
  counts `links_waiting` and `pending_calls`.
- The stages depend on each other, so a link takes up to three rounds of answers (queries, extraction, checker), five
  when it has HPO seed papers: those are read first, and the search starts only once they are judged.
- Proof on G3.13b's two unrun symptom links (nigral gliosis and depression from neuroinflammation), Haiku subagents
  as searcher and checker: four rounds (2, 2, 8 and 13 calls), then a rerun with 0 pending. 53 papers read, 13 quotes
  proposed, all 13 found word for word in their papers, none sound. An Opus recheck of the same 13 (`check
  --checker-model opus`, Opus subagents) also found none sound and agreed on 9 of 13 marks. Nothing counts toward
  G3. The answers are in the shared evidence cache, so G3.13b's rerun of these links with `--searcher-model haiku`
  costs nothing.

## 2026-12-12 (G1.9d, AQA section 3.5 plain rows)

- **G1 37.2 to 44.2 percent (112 to 133 of 301 AQA knowledge rows).** All 21 plain rows of section 3.5 (energy
  transfers: photosynthesis, respiration, productivity, nutrient cycles) are said whole by Haiku and by Opus; 252 claims
  written by Opus, all compiled at the first build. The gain of 21: 20 plain rows (fermentation was already whole) and
  3.4.3-5; none lost.
- **Steps are `has part` of their pathway, not `part of`.** "Every glucose phosphorylation is part of glycolysis" is
  false (glycogen synthesis); 11 such claims were turned round and 3 step orders narrowed before review. One Opus reviewer then found 9 claims false
  as universals (glycolysis feeding a mitochondrion in bacteria, every pyruvate fermentation regenerating NAD, 3 NADH per
  Krebs turn in E. coli, every calorimetry measuring chemical energy); fixed by narrowing or "in most/some cases".
- **Equations are stated as signs only.** NPP = GPP - R and N = I - (F + R) are `determined by` plus signed effects;
  the judges accepted them, but the core cannot state a difference of quantities.
- **Two faults in the subagent route:** Opus answered 6 fact-listing calls with verdicts (`fill` refused them), and a
  Haiku selector answer named out-of-range claims, which `fill` accepted and the selector then failed on until the cache
  file was deleted. `docs/g1-judge.md`, "Section 3.5, plain rows".

## 2026-12-12 (G1.9b, AQA section 3.3 plain rows)

- **G1 33.9 to 37.2 percent (102 to 112 of 301 AQA knowledge rows).** All 5 plain rows of section 3.3 (organisms
  exchange substances) are said whole by Haiku and by Opus; 91 claims, all compiled. The other 21 of 3.3's 26 knowledge
  rows are headings (G1.13c).
- **The gain of 10:** 5 plain rows, 2 heading rows of 3.3, 4 rows elsewhere moved by the selector rerun, less
  3.1.5.1-1. Facts stated in 3.1: 59 to 62 of 73.
- **Bare claims are universal, a third time.** One Opus reviewer found 25 claims false for some member ("every large
  organism has a lower ratio than every small one", "starch hydrolysis is part of digestion", "every dipeptidase is in
  the gut membrane"); fixed by "in most cases" / "in some cases" or by narrowing to mammals. 3 declined.
- **A paraphrase can be the error.** Haiku marked the digestion row in part because our paraphrase put "attached to
  membranes" where it could govern all three peptidases; AQA says only dipeptidases. Fixing the paraphrase (not the
  claims) made it whole for both judges. `docs/g1-judge.md`, "Section 3.3, plain rows".
## 2026-12-12 (G1.11b: Kimball claims to Lean)

- **152 of Kimball's 1,944 `now` and `with_context` claims compile** (112 and 40), in
  `BioLean/Lib/TextbookClaimsKimball/`. OLS4 candidates per mention, one Sonnet pass for the round-3 fields ($7.32),
  every CURIE checked in OLS4 by label or synonym, emitted by the OpenStax round-3 reader; Lean rejected 1. Claims that
  need a context the fields cannot hold are dropped, not stated without it (30), and 12 whose agent or experimental condition changed (LEAFY without UFO, a taxon for its
  mutation, engineered mice stated as mice) are left out (Codex's review of PR 41), and 8 more that a check of every
  read-back against its sentence found unsound (a hedge dropped, a process for a quantity, a false "DNA has part uracil"),
  and 25 more that CodeRabbit's reviews found and 4 more
  that a scan for the same faults found (below).
- **Review of PR 41: the core cannot say gene expression, inhibition, a compartment of an amount, or an infection's
  state.** 25 statements (four review rounds) read one of these as `amount` (turning on or blocking a gene as more or less protein, ABA
  inhibiting gibberellic acid as less of it, inhibited bacterial growth as fewer bacteria, an efflux pump as less
  tetracycline anywhere) or dropped what the effect needs (latent or lytic infection, first or second infection,
  untreated, newborn, adult patient, susceptible bacteria, the night interruption before far-red light, glycoproteins for "carbohydrate", an
  mRNA-antisense duplex for any dsRNA, an engineered insulin analogue for human insulin) or chose a broader term (every organophosphorus compound,
  abnormal maternal nurturing, every zebrafish miRNA). Left out, not restated. One "most" that quantified the activities, not the cases, was dropped, and six bare claims ("a"
  mycoplasma, "often", "can", one oligonucleotide, some Crenarchaeota, CO2 from catabolism) were weakened to "some".
- **Grounding, not logic, stops the rest.** 1,509 claims name something no term in our ten ontologies fits: plant
  anatomy (PO), habitats and soils (ENVO), genes and loci (SO), apparatus, physical chemistry. The bulk run's "fits
  the core" bin ignored grounding. A plant kind (PO) and an environment kind (ENVO) are the next lever.
- **Signed effects:** of 908 `now` claims, 64 compiled as signed effects; 16 state no direction and were dropped;
  35 "X causes disease Y" became RO's unsigned "causes or contributes to condition".
- **G1: rerun pending.** With 189 statements on G1.4's claims, G1 went 12.6 to 13.6 percent (38 to 41 of 301
  whole): one row Kimball's ("insulin lowers blood glucose" completes 3.6.4.2-1), two rerun noise. The Kimball
  statements are kept out of the selector (`NOT_YET_SELECTABLE`) until the next G1 selector/judge rerun; G1 stands at
  main's 33.9 percent (G1.9c). `docs/g1-cc-by-textbooks.md`, "G1.11b".

## 2026-12-12 (G1.9c, AQA section 3.4 plain rows)

- **G1 20.3 to 33.9 percent (61 to 102 of 301 AQA knowledge rows).** 208 claims written by Opus for the 34 plain rows
  of section 3.4 (genetic information, variation, relationships between organisms), all compiled at the first build.
  All 34 are said whole by Haiku and by Opus (second judge; the same verdict on 40 of 42 judgeable rows of 3.4).
- **The gain of 41:** 34 plain rows, 2 heading rows of 3.4 now carried by claims the selector took from them, and 7
  rows in other sections moved by the selector rerun; 3.1.4.1-7 and 3.4.3-5 fell to in part. Facts stated in 3.1: 57
  to 59 of 73.
- **Bare claims are universal, again.** Two Opus reviewers found 31 claims false for some member of their class
  ("transcription outputs mRNA", "every triplet codes for an amino acid", "every mating gives fertile offspring");
  fixed by narrowing the subject or adding "in most cases" / "in some cases", without losing a row.
- **Selector bug found:** its input hash covers read-back text, not claim ids, so a candidate replaced by another with
  the same English keeps the old id in `selected.tsv` (one row here; the test caught it; the judge input is the same).
- **First end-to-end use of C13's subagent route for G1:** the selector (261 rows) and the judges (Haiku on 130 rows,
  Opus on 3.4 and on 16 changed rows of 3.2) ran with no `claude -p` call. Nothing paid.
- **Rule 5 again: Opus is good enough as the writer** (34 of 34 after one round of fixes on 6 rows; 30 of 34 at the
  first reading). 3.4 needed 2.3 new local terms a row (3.2: 1.1): selection, evolution, diversity and classification
  have no pinned ontology. `docs/g1-judge.md`, "Section 3.4, plain rows".
## 2026-12-12 (G3.12: drug to step through ChEMBL targets)

- **ChEMBL mechanisms imported for all 110 diseases.** The 10 large diseases have 282 drugs, and 255 have a target
  (236 human). The small diseases had no treatments list. By MONDO's MeSH xrefs and ChEMBL approved indications,
  21 of 100 have an approved drug (183 rows), and 79 have none.
- **121 of the 282 large-disease treatment rows gain a candidate step** through the target's GO annotations or
  Reactome events. 106 of them hold with curated (non-IEA) evidence and part_of alone. No row is covered yet: G3
  needs sound quotes. A join names the step to search for.
- **Broad step processes would make the join meaningless.** Most steps carry a broad GO process ("metabolic
  process", "immune response"). A step process counts only if at most 1 percent of annotated human proteins
  sit at or below it.
- **Check against G3.8's hand picks:** dopaminergic transmission for 8 of 13 Parkinson's drugs. MAO-B
  inhibitors, amantadine and drugs that act on another drug's amount (COMT and decarboxylase inhibitors) need
  the hand rule. `docs/g3-joins.md`, "G3.12".

## 2026-12-12 (C11b: round-1 Attack studies out of the default build)

- All nine round-1 studies and `BioLean.Proto.AttackRules` now build through `scripts/dev/lake.sh build Attack2`
  alongside the nine program 11b studies. Verified the default target import closure excludes these modules.
- A temporary definition in `Evidence.lean` triggered a default rebuild in 9 min 37 s (107 local modules built).
  That is 12 min 22 s faster than C11's recorded 21 min 59 s on its earlier revision. The timing edit was reverted.
- GitHub Actions still builds the default targets. Attack2's recorded 20.8 GB single-process peak exceeds the
  15,700 MiB available on the runner measured in C10.
## 2026-12-12 (G2.13c, G2.9i: reviewed matches from UniProt disease notes)

- **Inborn-errors share rose from 419 to 420 of 559 (75.1 percent).** The IUIS phenotypic classification gives
  OMIM:617006 for the hypomorphic and activating ZAP70 row.
  The UniProt note cites the compound heterozygous cases (PMID 26783323), which supply five immune HPO terms.
  The separate ZAP70 loss-of-function row remains on OMIM:269840.
  [IUIS phenotypic classification](https://pmc.ncbi.nlm.nih.gov/articles/PMC12829316/)
- Two of the eight HPO conflicts gain disease links. IL1R1 CRMO3 is dominant in IUIS and in the paper cited by
  UniProt (PMID 37315560). HPO records recessive inheritance and cites a general CRMO series (PMID 30532310)
  for its phenotypes. For STING1, UniProt and HPO identify OMIM:615934 as SAVI, and a separate case series
  establishes recessive SAVI (PMID 36275728). HPO's symptom papers describe dominant SAVI. Both rows need
  phenotype evidence specific to the IUIS row before they count toward the share.
- OAS1 OMIM:618042 and OAS2 OMIM:621409 describe dominant diseases (PMIDs 34145065 and 40412389). The
  recessive IUIS OAS1, OAS2 and RNASEL deficiencies are reported in post-infectious MIS-C (PMID 36538032).
  The RNASEL note names hereditary prostate cancer and has no paper. The PMVK, PSMD12 and RHBDF2 notes
  describe dominant porokeratosis, Stankiewicz-Isidor syndrome and tylosis, respectively. Those six rows
  remain conflicts. The reviewed rule requires a cited UniProt MIM id and a paper supporting the IUIS row's
  disease and inheritance before it can use the gene's sole OMIM candidate.

## 2026-12-12 (G2.9e, IUIS cell-count links)

- The pinned IUIS workbook adds 1,110 count-column entries linked to existing CL cell types across 461 of 559 inborn
  errors. It has dedicated T-cell, B-cell and neutrophil fields. Explicit NK count descriptions in three other fields
  supply NK links for 45 rows. Each entry cites the IUIS classification (PMID 41608114).
- **All five G2 shares move by zero.** Cells remain the binding share at 83 of 576 (14.4 percent), with 73 without
  mouse evidence. The cells bar uses lineage, markers and functions, and the inborn-errors bar uses a cited step and
  immune symptom. Inborn errors remain at 420 of 559.

## 2026-12-12 (C13, model calls through subagents when `claude -p` cannot log in)

- **One helper, `biolean/model_calls.py`, holds the route** PR 52 built for `def_functions.py`: a run with
  `--pending FILE` records each uncached model call (with its cache file) instead of making it; subagents of the asked
  model answer them; `fill` checks each answer against the call's schema and model and caches it; a rerun reads the
  cache. `judge.py` and `select_claims.py` now take `--pending`; `link_evidence.py` does not yet (C13b).
- **Proof on AQA section 3.3 (G1.9b's claims, the old claim selection):** 18 rows judged by one Haiku subagent and one
  Opus subagent, in about 30 s each, then a rerun found all 36 answers in the cache. Haiku 4 yes, 13 partly, 1 no; Opus
  5 yes, 9 partly, 4 no; they agree on 14 of 18 (Opus is stricter on 3 rows, looser on 1). Subagent answers are
  recorded as model `haiku (agent)` and cost 0, so verdict files show which route made them.

## 2026-12-12 (C10, default Lean build in GitHub Actions)

- A [cold build with the Mathlib cache](https://github.com/dbolser/BioLean/actions/runs/48967279795) passed
  all 3,275 jobs on `ubuntu-latest`. The build took 21 min 46 s and the full job 23 min 48 s. Runner RAM
  usage peaked at 12,750 of 15,700 MiB in 15-second samples, with zero swap used.
- The [first run](https://github.com/dbolser/BioLean/actions/runs/48965620203) with two Lean runtime threads
  ended with SIGTERM after 10 min 35 s, at 3,252 of 3,274 jobs. The log recorded the signal only. A local
  probe showed that Lake with two runtime threads can launch two compilers at once. CI now uses one
  runtime thread to serialize compilation.

## 2026-12-12 (G2.17c: human functions through GO's logical definitions)

- **Cells share unchanged at 83 of 576 (14.4 percent); without mouse evidence 72 to 73.** Basophil gains its first human
  function (basophil chemotaxis, PMID 17082651; basophil activation). No cell of the share gains its first function.
- **Imported anyway, as it is clean:** 90 statements on 28 cells with 422 papers, from human GAF lines to the 273 GO
  terms go-plus defines on a G2 cell. Cells that do the process (occurs in, results in movement of, causal agent,
  participant) get `capable_of`; cells the process acts on (activation, costimulation, proliferation, homeostasis) get
  `participates_in`. 3 cells outside the share get their first function (follicular dendritic cell, myeloid leukocyte,
  gamma-delta T cell), and 2 more their first human one (CD8-positive alpha-beta T cell, immature T cell).
- **Differentiation terms are left out (243 GAF lines):** "X cell differentiation" results in the features of X, so X
  is its product, not its agent. They are the only route for immature B cell and mature conventional dendritic cell.

## 2026-12-12 (G2.13b: the last 25 step-less inborn errors)

- **Inborn-errors share: 409 to 419 of 559 (75.0 percent).** Rows with a step: 517 to 531. Rule 4 paid off again,
  with two imports and no reading. Of the 25 rows of named genes with no step, 19 already had an immune symptom; 14
  gain a step and 10 of those have a symptom.
- **RNA genes, GO's RNAcentral annotations:** TERC (3 processes, IDA and IMP, 4 papers) and RMRP (3, IDA, 1 paper)
  have experimental process annotations. The GO release's GAF holds RMRP's but not TERC's, so UniProt-GOA's
  `goa_human_rna` file (number 249, 2026-11-30) is pinned beside it. RNU4ATAC and SNORA31 have only automatic (IEA)
  lines; RNU7-1 has none.
- **Proteins, Reactome reactions:** 11 of the 19 proteins sit in human reactions Reactome curates itself (TAS) and
  that cite a paper: 40 reactions, 108 papers, stated as `protein participates in reaction`. The 8 others (FAT4,
  GIMAP6, MAP1LC3B2, PAX1, SAMD9L, SASH3, SP110, ZBTB24) are in none; RAG2 and SRP19 also have reactions Reactome
  inferred from another species (IEA), not used. These steps are weak: the reaction the protein takes part in, not
  the one the disease breaks (FANCA: Fanconi core complex assembly; VPS45: one reaction is SARS-CoV-2's).
- 9 of the 11 rows still without a step have a symptom: FAT4, PAX1, SAMD9L, SASH3, SP110, ZBTB24, RNU4ATAC,
  RNU7-1, SNORA31. They need papers read (no database has a cited step); 4 rows gained a step but have no symptom
  (ALPI, FANCA, RHBDF2, SRP19), so the G2.9h set (a step but no disease) is now 45 rows.

## 2026-12-12 (G2.17b: functions from the CL definitions' own text)

- **Cells share: 77 to 83 of 576 (14.4 percent); 72 without mouse evidence (was 69).** 6 of the 177 cells with a
  definition paper and a marker but no function gain one, each `cell capable_of process` with one cited paper whose
  abstract says it. In human cells: lymphoid tissue inducer cell (cell-cell signaling), granzyme K CD8 T cell (cytokine
  production), uterine NK cell 3 (chemokine production). In mouse cells, so stated in a mouse context as G2.17's MGI
  functions are: long-lived plasma cell (immunoglobulin production), natural helper lymphocyte (cytokine production),
  TREM2-positive macrophage (phagocytosis).
- **The premise was mostly wrong: few of these definitions say what the cell does.** 160 of 177 state only markers,
  stage, place or origin; 17 state a function. Of the 17, 6 have a cited abstract that says it of that very cell; 5
  have none that does; 6 had a quote Haiku passed and Opus rejected (about a broader population, a nearby process, or a
  speculation).
- **Rule 5, Haiku against Opus 5.5's reading:** 40 cells (20 at random, all "no function"; 20 of the 50 definitions with
  a function word). Haiku agreed on whether the definition states a function on 40 of 40 and on 18 of 19 abstract
  checks; at cell level my reading and the final pipeline agree on 38 of 40, and the 2 that differ are my misses, which
  the Opus recheck caught (`data/immunology/cell_def_functions_reference.tsv`). The full run showed Haiku is too
  lenient as the only checker: it passed 3 of 7 new quotes that were about a broader population or a nearby process.
  So, as in G3.6: Haiku extracts and checks, Opus rechecks every quote Haiku passes and names the species the
  evidence is in.
- **The `claude -p` login on this machine has expired** ("this login reached its time limit"), so the script could not
  call models itself. It now writes its uncached calls to a file (`run --pending`), workflow subagents (Haiku, and Opus
  for rechecks) answered them, and `fill` cached the answers; a rerun reads them, so the pinned TSV is reproducible from
  the cache. No dollar cost is recorded: about 1.1 M Haiku and 0.13 M Opus subagent tokens, mostly agent overhead.
## 2026-12-12 (G2.13: UniProt Function notes as steps)

- **Inborn-errors share: 409 of 559 (73.2 percent)**, up from 381. Rows with a step: 483 to 517. Rule 4 paid off:
  of the 59 rows whose gene has no experimental GO process, 34 have a UniProt Function note citing a paper with
  experimental evidence (ECO:0000269); 28 of them already had an immune symptom. Imported as `protein enables
  function`, the function a local entity labelled with UniProt's text (`IEIUniProt.lean`), not a GO term.
- Not counted: Function notes whose only evidence is "by similarity" (RAG2, FANCA, IL21R and 16 more genes) or none,
  and the 5 RNA genes. The step layer is now nearly done; symptoms (131 rows without) cap the share.
- UniProt's disease notes name the row's OMIM disease, with a paper, for 470 of the 479 rows that have one. For the 37
  rows with a step but no disease (G2.9h; 42 after G2.13), 14 genes have a cited disease note (`iei_uniprot.tsv`); several are not the
  IUIS disease (APOL1, PMVK), so each still needs reading. For 4 of the 8 `conflict` rows (STING1, OAS1, OAS2,
  IL1R1) UniProt cites a paper for an immune disease of the gene: the inheritance check, not a missing disease, keeps
  them out (G2.9h should look at these first).

## 2026-12-12 (G3.14: SIGNOR's Parkinson pathway)

- The 35 signed, PMID-cited SIGNOR-PD records match none of the pending G3.7 links. Two are
  related, but the regulatory targets differ (protein quantity versus aggregation, apoptosis
  versus dopaminergic neuron loss). No link skips the search.
- Exact endpoint comparison leaves 58 pending links in the Program 12 DisMech snapshot and
  59 in the current skeleton, where the board had estimated 56. See `docs/g3-joins.md`.

## 2026-12-12 (G2.9g: the inborn errors with no disease)

- **Inborn-errors share: 381 of 559 (68.2 percent)**, up from 379, by rule only. Of the 66 rows with no disease, 3
  gain one (CLCN7, PSMB10 twice), all with an immune symptom; 1 (CLCN7) has a step and joins the share. The other
  gain is RAC2's activated row, moved from an Orphanet disorder with no symptom to OMIM's Immunodeficiency 73B.
- New rule: the IUIS subtable's own HPO term picks among a gene's diseases (HPO annotations, any evidence). It agrees
  with 12 of the 14 Orphanet and model picks it replaces, so it now runs first. It also shows an IUIS slip: the
  table's OMIM id for TRAF3 haploinsufficiency (614849) is the herpes simplex encephalitis disease in HPO; 621096 has
  the autoimmunity. Not overridden: the IUIS id stands and the encephalitis row stays unmatched.
- Rule 4: MONDO's gene links add a disease only where HPO's gene file has none (PSMB10). Most new IUIS genes (ATG4A,
  CRACR2A, ERN1, GINS4, IRAK1) have no disease in MONDO or OMIM, and Orphanet has no release after June 2026. These
  rows need papers read (a model or a person), not another database. 63 rows still have no disease; 37 have a step.

## 2026-12-12 (G2.9d: symptoms for the inborn errors without one)

- **Inborn-errors share: 379 of 559 (67.8 percent)**, up from 344. Rows with a symptom backed by a paper: 384 to 424.
  All by rule, no model calls. Gains: 17 from Orphanet's own phenotype annotations, 9 from bone marrow failure counted
  as an immune symptom, 9 from disease matches made by two new rules (`import_iei.py`, `data/immunology/README.md`).
- Rule 4, Orphanet: HPO's copy of Orphanet's annotations cites only Orphanet (G2.9c), but Orphanet's own product 4
  lists, for 2,959 of its 4,357 disorders, the papers the annotation set was curated from. The list is per disorder,
  not per term, so each paper goes on each term (ECO:0000304, as G2.12 does for CL definitions); G2.7 should sample
  whether the papers say the terms. Used only where HPO gives a row nothing.
- Rule 4, filter: the immune filter was too strict for one case. IUIS Table 9 is bone marrow failure, but HPO files
  pancytopenia, aplastic anaemia and bone marrow hypocellularity under blood, not immune. Symptoms now also count
  under HP:0012145 (several bone marrow lineages): Fanconi anaemia and dyskeratosis congenita rows. Widening to all of
  blood would admit anaemia and thrombosis; IUIS's own table terms would admit short stature and developmental delay.
- Disease matching was too strict in two places. OMIM susceptibilities (mim2gene_medgen POLYGENIC) were dropped, but
  many IUIS Table 6 rows are exactly those: herpes simplex encephalitis for TLR3, TICAM1, UNC93B1, TBK1 and SNORA31,
  aHUS for C3 GOF and CD46. And a merged AD|AR row (IFNGR1) was called ambiguous when each inheritance has its own
  disease.
- Rule 4, not useful: UniProt "Involvement in disease" gives diseases, not symptoms; matching HPO labels in its
  disease text is noisy (FOXN1 got atopic dermatitis), and for genes with several diseases it repeats G2.9c's
  gain-of-function against loss-of-function problem (C3 GOF would get C3 deficiency). ClinVar gives conditions, not
  symptoms. Left without a symptom: 135 rows (66 with no disease, 53 OMIM diseases whose immune annotations cite only
  OMIM or are automatic, 16 Orphanet disorders with none).

## 2026-12-12 (G3.13: Parkinson's symptoms joined to the model)

- **Symptoms joined: 12 of 124 (9.7 percent), from 4. Parkinson's lowest share: 9.7 percent, from 3.2 (still
  symptoms; steps 15.8).** Newly joined: parkinsonism, tremor, dysarthria, gait disturbance, freezing of gait, apathy,
  Lewy bodies, cognitive impairment.
- **Design, no core change** (`docs/g3-joins.md`, "G3.13"). One statement per symptom, "step raises symptom", from the
  step DisMech or the field names: motor signs from basal ganglia circuit dysfunction, chained from nigral neuron loss;
  apathy and urinary urgency from striatal dopamine loss; cognitive, olfactory and autonomic symptoms from
  alpha-synuclein aggregation.
- **Rule 4: HPO's papers settled nothing.** The checklist cites PubMed ids for 87 of 124 terms. The search now reads a
  link's `seed_pmids` first and skips Europe PMC when they give 2 sound papers. 25 links had seeds (16 distinct papers);
  none gave a sound quote. They are family and case reports that list features; they say which symptoms a subtype
  has, not what causes them.
- **Evidence search** (Sonnet 5.5, Haiku 5.5, prompt v2): 31 links, 169 quotes, all found word for word, 53 marked
  sound. $7.01: $0.88 a joined symptom, $0.16 a sound quote after review.
- **The checker is loose on narrow HPO terms.** Reviews (Opus told to reject, then Codex on the pull request) turned
  down 8 of the 53 for naming a neighbouring symptom: "tremor" for pill-rolling tremor, "cognitive decline" for
  dementia, a description of akinesia in a paper not on Parkinson's. That took 3 links below the bar (11 to 8 joined).
  For narrow symptoms, a re-check of every sound quote (G3.6's Opus re-check) is worth its cost.
- **Cautions.** 26 of 44 kept quotes are from reviews and 32 are dated 2026. Pill-rolling tremor and apathy each carry a
  sound quote against. Tremor rests on the dimmer-switch model, where the basal ganglia only trigger tremor.
- G3.6 (pull request 45, Haiku searcher plus an Opus re-check is good enough, $0.018 a confirmed quote) merged
  while this ran; this batch used the earlier default (Sonnet searcher). The next batch should use G3.6's setup.
- The `claude` CLI login expired mid-run, so nigral gliosis and depression were not searched; the CLI's own message
  (printed on stdout) now shows in the error instead of an empty string.

## 2026-12-12 (G1.9a: AQA section 3.2 plain rows; Opus as writer)

- **G1 is 20.3 percent: 61 of 301 AQA knowledge rows said whole** (12.6 before). 148 claims for the 21 plain rows
  of section 3.2 (cells) state all 21 whole (Haiku judge; Opus as second judge 20, the same verdict on 36 of 37
  rows). 20 rows are new; 3 more came from selector noise elsewhere. The 20 heading rows wait for required facts.
- **Rule 5: Opus is good enough as the writer** for sections 3.3 to 3.8: 21 of 21 plain rows, 1.1 new local terms a
  row (Fable on 3.1: 35 of 41, 3.4), 11 minutes to the judged result. 3.2's plain rows are easier than 3.1's (lists of
  parts and steps), so this flatters the comparison. Context (`inCtx`, `refine`) stood in for most would-be local terms.
- The one row Opus marks in part (3.2.1.3-5) is history of ideas; 3.2.2-11 still lacks its "because" (C12).
  `docs/g1-judge.md`, "Section 3.2, plain rows".
- Review fixes: three claims stated too broadly for a universal reading are scoped (division that includes
  mitosis is now mitotic cell division, not all eukaryotic division; only the drug in an antibody-drug conjugate is
  bonded to the antibody; each daughter cell has a chromosome made in replication). Osmosis was GO:0006833 "water
  transport", which includes transpiration; it is now a local term, a kind of water transport. 149 claims; G1 stays
  61 of 301, all four rows keep their verdicts.

## 2026-12-12 (C11: Attack2 out of the default build)

- **A core change now costs 22 minutes, not 63, and one `lean` peaks at 12.1 GB, not 20.8.** The nine Attack2
  studies of program 11b moved from `BioLeanLib` to their own target `Attack2`, built on request
  (`scripts/dev/lake.sh build Attack2`); nothing in the default targets imports them. Measured by adding one
  definition to `Evidence.lean` (reverted): 109 modules recompiled in 21 min 59 s, peak resident memory 12.1 GB.
- **The round-1 Attack studies are now the slow part:** `Stress.Attack.Neurogenesis` 7.3 minutes, `Amyloid` 6.4,
  `Sirtuins` 3.8, `Chemiosmosis09` 2.5, the other five 1 to 2 each. Only Attack2 imports them.
- The shared cache (`~/.elan/toolchains/leanprover--lean4---v4.35.0/lake/cache`) holds 3.8 GB in 25,912 files;
  3,624 of them are linked from no checkout. Not pruned.

## 2026-12-12 (G2.17: functions for the other cells)

- **Cells share: 69 to 77 of 576 (13.4 percent); 69 without mouse evidence.** 185 cells (the board said 173) had a
  definition paper and a marker but no function.
- **Rule 4, how many of the 185 each source gives a function with a paper:** CL axioms 0 (no `capable_of` or
  `capable_of_part_of` on any of them; CL axioms cite no papers); human GO annotations 0 (3 cells named by
  `occurs_in`, GO_REF only); GO-CAM 0 (G2.5); GO's logical definitions (`go-plus`) 1 (basophil chemotaxis, one human
  paper; the other 9 cells appear only in "X cell differentiation" terms); IEDB 1 (basophil; its effector cells are
  broad types such as CD8-positive T cell and PBMC); HPA single cell 0 (expression, no papers); CellMarker 2.0 0
  (markers only, no data licence); **mouse GO annotations (MGI) 8**.
- **Imported: MGI's GAF, read as the human one.** 917 statements on 69 cells, 466 papers, each `cell in mouse
  capable_of term` with mouse evidence (`taxon := mouse`; `Statement.taxonConsistent` holds for all). 8 of the 185
  gain a function: basophil, plasma cell, B-1a, B-2, follicular and germinal center B cells, naive CD4-positive
  alpha-beta T cell, CD4-positive type I NK T cell.
- **The plan's open question now matters:** "coverage counts a human statement as evidenced only if a human paper
  supports it, or a mouse paper plus a stated transfer step" (`docs/plan-2026-12-goals.md` 2.3) was never settled
  (G2.4). The headline counts them; both numbers are pinned in Lean. Many CL definition papers already counted are mouse
  papers too. Most of the 177 still without a function are fine mouse or human subsets (Bm1 to Bm5 B cells, memory B
  cell subsets by CD38 and IgG, dendritic-cell subsets) that no source states a function for.


## 2026-12-12 (G3.6: cheap-model check for the evidence search)

**Haiku 5.5 is good enough for the evidence search; Sonnet is not better.** On 20 Parkinson's links, with Opus 5.5
re-checking every quote marked sound, Haiku as searcher found 42 confirmed sound quotes (6 false sound of 48) and
reached the 2-paper bar on 9 links for $0.76, which is $0.018 per confirmed sound quote. Sonnet as searcher found 34 (6
false of 40) and reached the bar on 8 links for $5.27 ($0.155). As checker on program 12's 89 quotes the prompt was not
tuned on, Haiku agrees on 74 (kappa 0.66), Sonnet on 72 (0.62) at nine times the cost. G3.4 and G3.7 use Haiku
for both steps and count only quotes Opus confirms (about $0.03 per quote). Opus itself was not checked
against program 12, and recall was not measured. Section 17 of `docs/programs/12-disease-pathophysiology.md`.

## 2026-12-12 (G3.8: Parkinson's genes and treatments joined to the model)

- **Genes joined: 11 of 15 (73.3 percent), from 0. Treatments joined: 18 of 29 (62.1 percent), from 0.
  Parkinson's lowest share: 3.2 percent (symptoms, 4 of 124), from 0.** Steps stay at 6 of 38.
- **Design, no core change** (`docs/g3-joins.md`). A gene joins by one statement, "gene has a signed effect on a
  step", about the gene's normal product (loss-of-function evidence that worsens a step is a positive effect on
  the step's process). A treatment joins by one statement, "drug has a signed effect on the step it acts on". A
  drug that acts through another drug takes two, joined by `viaAmount` (entacapone raises the amount of levodopa;
  levodopa raises dopaminergic transmission). The match is by HGNC id, so either meaning of the gene checklist
  works; only the denominator changes.
- **Rule 4.** ChEMBL mechanism of action gives a target protein and action type for 27 of 29 drugs
  (`scripts/diseases/chembl_mechanisms.py`); it picks the step and sign but its references are drug labels, so it
  gives no quotes. GenCC, ClinGen, DisMech and Open Targets state no gene-to-step or drug-to-step link.
- **Evidence search** (`link_evidence.py`, Sonnet 5.5 and Haiku 5.5, prompt v2): 38 links, 258 quotes proposed, all
  found word for word, 157 marked sound, 29 links at the 2-paper bar. $11.03: $0.29 a link, $0.07 a sound quote (G3.5
  paid $0.22). Naming the gene or drug makes the link easy to state in one sentence.
- **Not joined.** One paper short: LRRK2, FBXO7, VPS13C, MAPT, ropinirole, biperiden. No sound quote: istradefylline,
  trihexyphenidyl, benztropine. Not searched: five old muscarinic antagonists. Ioflupane is a diagnostic agent
  and cannot be joined.
- **Cautions.** 90 of the 143 quotes kept in Lean are from reviews and 95 are dated 2026; some sound marks are
  loose. A review of the pull request rejected one (LRRK2 "alters autophagic vesicle dynamics", no direction), which
  took LRRK2 below the bar; rejections now live in `rejected.tsv` and override the checker (`--rejected`). Two treatments (pimavanserin, rivastigmine) are joined to a symptom, not a step. No person has checked
  these marks.
- Europe PMC answered 503 for several minutes with 14 searches side by side; 5 ran clean. A full text it
  cannot serve (HTTP 500) now falls back to the abstract instead of stopping the link.
## 2026-12-12 (G1.4: AQA section 3.1 written row by row)

- **G1 is 12.6 percent: 38 of 301 AQA knowledge rows said whole** (0.3 before). 391 claims written in the existing
  core for section 3.1 (biological molecules) state 37 of its 53 knowledge rows whole, 15 in part, 1 not at all; 58 of
  the 73 required facts. Opus as a second judge: 39 whole, same verdict on 44 of 52 rows. No core file changed.
  A rerun of the selector moved 2 rows from whole to in part with their claims unchanged: read the count as give or take 2.
- **The result rests on local terms.** 181 of the 276 terms are local and 277 of the 391 claims use one; a claim is
  often one relation between two descriptive labels. The statements carry no evidence yet.
- **Rule 4.** A reason link between two claims ("so", "because") is the one construct worth a prototype (4 rows here,
  and "structure suits function" rows elsewhere). A reaction former and a condition on a quantity would remove about
  35 local terms but no rows. Position inside a molecule, numbers on relations other than "has part", "only", and history of ideas held back 9 rows.
- **Cost:** 25 minutes of one Fable session and about $1.85 of model calls ($0.40 without the Opus check).
  `docs/g1-judge.md`, "Claims written per row".

## 2026-12-12 (G2.16: papers for the cells with all three but no definition paper)

**Cells share: 64 to 69 of 576 (12.0 percent).** CL definitions also cite papers as `PMCID:` (10 distinct) and
`DOI:` (6) xrefs, which G2.12 skipped. 14 of the 16 have a PubMed record (PMCIDs by NCBI's id converter, DOIs by
Europe PMC; two preprints have none), pinned in `data/immunology/cells_def_refs.tsv`. 17 cells gain a definition
paper (375 of 576 now have one); 5 of them have all three: four mouse dendritic-cell subsets (PMID 18082389) and
iron-recycling macrophage (three papers). 18 cells with all three still have no paper: neutrophil, granulocyte,
dendritic cell, B cell (CD19-positive), alpha-beta T cell, CD4-positive alpha-beta T cell, mature T cell, mature
NK T cell, alveolar and bone-marrow macrophages, mature eosinophil, three thymocyte stages and four others. Their
definitions cite only textbooks (ISBN), GO curators or web pages, so their lineage and markers carry no paper.
Rule 4: no source cites a paper for a lineage statement such as "neutrophil is a granulocyte". CellMarker 2.0's
paper is CC BY 4.0 but the site states no licence for the data ("freely available"), and markers alone would move
no cell while lineage has no paper, so it was not imported. A parent's or child's definition paper would cover 14
of the 18 (parent 5, child 10); that is Dan's call (TODO.md, Blocked on Dan). CL comments cite 17 more PMIDs
(mostly the dendritic-cell ontology paper, PMID 19243617); none would move a cell, so they are left out.

## 2026-12-12 (G1.10b: Kimball bulk run)

Haiku 5.5 made **8,621 atomic claims** from 124 pages of Kimball's *Biology* (units 1, 2, 5, 8, 11,
16, 17, 18 and 19; CC BY 3.0) for $1.39: `data/textbook/kimball/claims/`. Only 908 (11 percent) are `now`
effects that fit the Lean core as they stand; 77 percent are `missing_construct`.
Per-unit check against Opus on 30 claims each: Haiku states 256 of 270 reference claims and 262 of its 265
claims on those sentences are true to the text (3 untrue: a moved "largely", a swapped direction, a dropped
"estimated"); every unit is at 27 or more of 30, so none was stopped. Checks cost $4.05, total $5.44.
The cached text was gone and was refetched; 15 pages had changed by a few words. 7.6, 15.11 and 20.5 are
not in yet (the extractor fetches whole units).

## 2026-12-12 (G1.12: choosing claims with the judge in the loop)

- **G1 is 0.3 percent: 1 of 301 AQA knowledge rows is said whole** by its compiled claims read back in English, after
  a retriever (BM25 over read-backs and textbook sentences, top 20) and a Haiku selector chose each row's claims and
  the ordinary judge ruled on them. In part 54 to 97, none 58 to 50, no claim 189 to 153. The whole row is "copying
  of DNA happens during interphase". Cost $0.35 for all 301 rows.
- **The library limits G1, not the mapper.** For 175 rows the selector found nothing in 20 candidates; the selector
  is looser than the judge (28 of its 126 choices judged "no"). Writing claims per row (G1.4) moves G1, not retrieval.
  `docs/g1-judge.md`, "Choosing claims with the judge in the loop".

## 2026-12-12 (G2.5: GO-CAM importer)

- **11,023 statements from 1,165 human GO-CAM models, every one citing a paper** (`BioLean/Lib/Immune/GOCAM*.lean`,
  3,178 papers, three modules; built in 38 s). A model is used when it is in production, human, and names a G2 cell,
  process or gene product. Each asserted edge is lifted to a class-level claim the way GO's own export reads it (an
  activity is named by its enabler); each edge's ECO class and reference are kept as evidence.
- **The I5 pilot** (T cell receptor signalling, `gomodel:685de18700002961`): 63 edges, 52 compiled with a paper, 1 with
  only a GO_REF, 10 part_of edges used as context; 40 statements.
- **Dropped for no paper: 8,382 of 33,542 edges**, most from the Reactome-derived models: all 280 human ones cite only
  Reactome ids (as PR 25 found). Curated models cite papers well: 20,067 of 21,563 of their statements keep one.
  5,053 edges are left out by relation, mainly process part_of process (1,472), which does not lift to a class claim.
- **G2.17: GO-CAM adds no cell to the share.** Activities that occur in a G2 cell give 132 functions on 22 cells, but
  they are cells that already had one, except resting double-positive thymocyte (no marker). None of the 173 cells
  with a definition paper and a marker but no function gains one. **Cells share stays 64 of 576.**
## 2026-12-12 (G2.8: Reactome's immune reactions in Lean)

All 1,917 reactions of the G2 list are stated from Reactome's BioPAX file (release 98) and `ReactionPMIDS.txt`, with
the flags BioPAX drops pinned from the content service: 55,539 statements in 12 modules of at most 5,000 (C1's
layout; full build 87 s, about 3.5 GB per module). **Reactions share: 1,894 of 1,917 (98.8 percent)** stated with a
paper; 1,788 (93.3 percent) with the reaction's own human papers, the rest from the mouse, rat or other reaction
Reactome inferred them from; 505 (26.3 percent) stated in full. Losses: residue position 989 reactions, fragment
range 510, entity without an outside id 387, polymer unit 136, "required" 4. The probe's 100 rebuilt from BioPAX
agree on participants, stoichiometry, catalysis and papers for all 100; BioPAX writes Reactome polymers as bare
entities without their unit, which the probe did not list. `docs/g2-reactome-import.md`.

## 2026-12-12 (G3.11: DisMech's own quotes for Parkinson's links)

DisMech cites 61 quotes on 46 of the 69 Parkinson's skeleton links; it offers 2 or more supporting papers on
only 7. Through the G3.5 checker (`scripts/evidence/dismech_quotes.py`, Haiku 5.5, prompt v2): **57 of 61
quotes are in their paper word for word** (47 in the abstract, 10 in the full text; 3 not found: 1 abridged
by DisMech with an ellipsis, 2 table rows written as one line; 1 paper not in Europe PMC), **but only 3 say the link** in their own words.
33 say it in part: a model agent in place of the step (6-OHDA for dopamine deficiency), a neighbouring target
(accumulation for aggregation, microglial activation for neuroinflammation), an association, or a hedge.
**No link reaches the 2-paper bar from DisMech alone**; 3 links are one paper short, and 2 of those
(M3, M4) already meet the bar from program 12. Of the 59 links without known marks, one paper is saved
(reactive astrogliosis raises oxidative stress), so the planned search for G3.4 and G3.7 is not reduced.
DisMech's cited papers remain useful as a starting set for that search. Parkinson's steps share stays at 6 of 38
(no new link enters the compiled model). Checker cost $0.06 in total ($0.001 a quote, $0.02 a sound quote).
Output: `data/evidence/parkinsons/dismech/`. No person has checked these marks.

## 2026-12-12 (G2.14: functions for the cells, with papers)

- **Cells share: 64 of 576 (11.1 percent)**, up from 52 (9.0 percent). Both rule 4 imports were used, in order.
- **GO annotations:** every human GAF line (not only the immune ones) whose extension says the term `occurs_in` one of
  the 576 cells, and that cites a PMID, now gives `cell capable_of term` with that paper
  (`BioLean/Lib/Immune/CellGOFunctions.lean`): 739 statements on 48 cells, 283 papers, mostly IDA and IMP. This adds
  8 cells to the share. GO names few cells: the 48 are mostly broad types (macrophage, T cell, monocyte, microglia).
- **CL `participates_in`:** 23 axioms on 22 cells, added as functions; 4 more cells.
- **What limits the share now:** 185 cells with a definition paper and a marker still have no function from either
  source. 23 cells have all three but no definition paper, so their lineage and markers carry none; GO doubled this
  group (was 12) and it now holds neutrophil, B cell and dendritic cell.
- **Not used, a measure question:** under CL's reading ("every cell of the type is capable of"), `capable_of` passes
  down `is_a`, and all 173 of the remaining cells with a paper and a marker have an ancestor with a function. Counting
  inherited functions would add them, but the paper would back the ancestor's statement, not the cell's.

## 2026-12-12 (C1: Lean build scale for the Reactome importer)

At 20,000 synthetic statements shaped like the Reactome probe, one Lean module took 57.53 s
and peaked at 4.80 GiB. Four 5,000-statement modules and an umbrella took 61.35 s and peaked at
3.61 GiB. Use that sharded layout for G2.8 and keep each module's checks local. At 100,000
statements, one module took 314.65 s at 11.58 GiB and 2,000-statement modules took 403.53 s at
3.37 GiB. See `docs/c1-scale-test.md` for the results and commands.

## 2026-12-12 (G2.12: papers for the cells from CL's own definitions)

CL axioms cite no papers, but CL's text definitions do: 358 of the 576 G2 immune cells have a `def:` line
citing at least one PubMed id (329 distinct papers; 218 cite none, mostly GOC curator ids and textbooks by
ISBN). `scripts/immunology/import_cl.py` now adds each paper to every statement of its cell in
`BioLean.Lib.Immune.Cells` (ECO:0000304, kind `review`). **Cells share: 52 of 576 (9.0 percent)** with
lineage, a marker and a function, each with a paper; the upper bound from CL axioms alone was 64. Functions
are the limit: 87 of the 358 cells with a paper have one. Not checked: that a definition's paper supports
each statement it is now attached to (task G2.7).

## 2026-12-12 (G2.9c: the unmatched inborn errors matched to a disease)

- **Inborn-errors share: 344 of 559 (61.5 percent)**, up from 314. Of the 65 rows HPO's OMIM links left ambiguous (52)
  or in conflict on inheritance (13), 49 now have a disease: 22 through Orphanet, 27 by the model fallback; 30 of them
  gain a stated row. 16 stay unmatched (7 ambiguous, 9 conflict), mostly correctly: OAS1, RNASEL, STING1 and others
  have no record of their IUIS disease. 12 of the 73 rows with no OMIM disease get an Orphanet disorder.
- Rule 4: Orphanet has no IUIS codes in Orphadata, but its gene links, OMIM mappings, inheritance and immunology
  classification settle 22 rows (`import_iei.py`, pinned Orphadata of 2026-06-23). Names and inheritance cannot tell
  a gain-of-function row from a loss-of-function row of one gene (STAT1, STAT2, STAT3, CARD11, RAC2), so a pick
  another row of the gene shares is dropped. MONDO was not needed.
- Rule 5: Haiku picking from the gene's OMIM and Orphanet records agreed with Opus 5.5's blind reference on 18 of 20
  sampled rows ($0.02); the one clear error was CHUK, given fetal encasement syndrome. The other 23 rows cost $0.03;
  checked by eye, no wrong pick, two cautious "none" (TRAF3, ZAP70 GOF).
- HPO's 116,661 Orphanet annotations cite Orphanet, never a paper, so they cannot give the G2.9d rows a symptom
  with a paper. 294 rows now carry Orphanet ids in `iei_stated.tsv` for that task.

## 2026-12-12 (G2.9b: steps for the inborn errors without one)

- **Inborn-errors share: 314 of 559 (56.2 percent)**, up from 176 (31.5 percent). A gene with no experimental immune
  GO annotation now takes its other experimental GO process annotations as the row's step: 221 of the 280 such rows
  gain one, 138 of them already had an immune symptom. Same GAF, filter and statement shape as G2.3, minus the immune
  branch: 215 proteins, 1,140 statements, 835 papers (`BioLean/Lib/Immune/IEISteps*.lean`, `IEIStepTerms.lean`).
- What a step means is weaker for these rows: "a GO process this gene acts in", not an immune one (ACTB: actin
  filament organisation). `iei_stated.tsv` marks each row's `step_source` (immune, other) so the two can be told apart.
- Steps no longer cap the share; symptoms do: 76 rows have no step (59 genes with no experimental GO process
  annotation at all), 208 have no symptom. GO-CAM and Reactome were not needed for this step; Reactome (G2.8) could
  give the 59 a step and a more specific one to the 221.
- One GAF context filler, CL:0005384, is not in the pinned CL release; that refinement is dropped, as G2.3 drops parts.

## 2026-12-12 (G1.10: Kimball extractor and the rule 5 sample)

`scripts/textbook/extract_kimball.py` fetches units of Kimball's *Biology* from LibreTexts (CC BY 3.0,
one request per 5 seconds, cached) and records URL, licence from the page's own tags, and attribution
per page in `data/textbook/kimball/pages.tsv`. The nine target units have 158 pages and 136,000
words, all CC BY 3.0. LibreTexts section pages link only their first subpage; the full list is in a
hidden subpage list, which the extractor reads (16.2 has six subpages, not one). `kimball_claims.py`
turns pages into claims quoting their sentence. Rule 5 sample, pages 8.1 and 8.4, 30 Opus claims as
reference, Opus judge: **Haiku states 23 of 30 and all 26 of its own claims are true to the text**
($0.023 for 1,906 words); Sonnet 24 of 30 and 14 of 15 ($0.14); Opus $0.41. Haiku's misses are mostly
grain on one list sentence. Haiku chosen; the bulk run is about $1.60 plus $2.50 of per-unit checks.
Judge noise is about 3 claims in 30 between two runs. Detail: `docs/g1-cc-by-textbooks.md`, "G1.10".

## 2026-12-12 (G2.6: Reactome probe)

- 100 random immune reactions (seed 20261212, Reactome release 98) against today's core: **27 stated in
  full, 73 with loss, 0 not at all.** 95 cite a paper of their own; 37 cite exactly one.
- Stoichiometry, compartment, complex membership, catalysis and regulation are all stated with no core
  change (`BioLean/Examples/ReactomeProbe.lean`, nine reactions, 98 statements). The plan's worry that
  Reactome's complexes and sets cannot be grounded did not hold: they are named by Reactome id and their
  parts are stated.
- What is lost is the identity of protein forms: the position of a modified residue (56 reactions) and the
  range of a fragment (18). Also candidate set members (12) and participants with no outside id (19).
- Finding: **Reactome's GO-CAM export carries no paper ids** (0 PMIDs in 1,727 models), no stoichiometry, no
  residue positions, 1 of 12 sampled regulations, and 1,874 of our 1,917 reactions. GO's copy of it is a
  release behind.
- Decision: G2.8 imports from BioPAX (all 1,917 reactions, pinned) with `ReactionPMIDS.txt` for papers.
  BioPAX mixes a reaction's own papers with those of the curator's summary (equal for 54 of 100).
- Open for Dan: a protein-form entity former would lift "in full" from 27 to 72 of 100.
  (`docs/g2-reactome-probe.md`)

## 2026-12-12 (C8: shared build cache)
- **A new worktree now builds in seconds, not about an hour.** Lake 5's local artifact cache
  (`enableArtifactCache`, `restoreAllArtifacts` in `lakefile.toml`; `scripts/dev/lake.sh` sets them
  for older branches too) stores every built module once, keyed by a hash of its inputs, and
  hard-links it into any checkout with the same inputs. Module hashes do not depend on the
  checkout's path, so the cache serves every worktree.
- Measured through the lock: an empty worktree at main ran the whole `lake build` (3,227 jobs) in
  4.5 seconds, compiling nothing; a one-line change to a leaf module, 3.8 seconds (1 module); no
  change, 2.8 seconds. Before, each new worktree compiled its own copy; a full build of a fresh
  worktree held the lock 30 to 60 minutes, and one agent waited 80 minutes in the queue.
- What the cache cannot save: a change to a core file still recompiles everything that imports it.
  The `Evidence.lean` change of PR 17 recompiled 72 modules in 63 minutes; `Attack2.Neurogenesis`
  alone took 28 minutes, `Attack2.Junkdna` 17 and `Attack2.Amyloid` 15. Each such change is now
  compiled once on the machine, not once per worktree.
- **Peak memory of one `lean` process: 20.8 GB** (`/usr/bin/time`, during that build), not the 7 to 11
  GB in rule 6. A second build slot is not safe on a 30 GB machine; one lock stays.
- Copying main's `.lake/build` into a worktree also works (3,224 of 3,227 modules reused), but needs
  main to be built and current; the cache needs neither. There is no CI in the repository, so
  "leave the full build to CI" was not an option.

## 2026-12-12 (G2.9: inborn errors of immunity as Lean rows)

- **Inborn-errors share: 176 of 559 (31.5 percent)**, up from 0: rows with a broken step and an immune symptom,
  each with a paper. G2 stays 0: reactions (Reactome) are not in Lean yet.
- Rule 4 answer: the IUIS table gives no paper per row and no symptoms per disease (its HPO columns are per table).
  HPO's own annotations do: disease to phenotype with a PMID (PCS, TAS). Monarch adds nothing for this, as its
  disease-phenotype edges are HPO's. The step reuses the G2.3 GO statements, so no new curation was needed.
- The hard part is the join, not the data: the IUIS OMIM column mostly holds the gene's MIM number, so each row has
  to be matched to an OMIM disease. 421 match by rule (OMIM id, one disease, name words, the one immune disease);
  52 are ambiguous between diseases of one gene, and 13 single matches conflict on inheritance (C1R would have
  become Ehlers-Danlos syndrome without that check). Inheritance alone is not enough: it put the TBK1
  encephalitis row under frontotemporal dementia (found by the Codex review).
- 297 of 559 rows have no step (280 whose gene has no experimental immune GO annotation, 2 unresolved
  symbols, 15 with no single gene), against 208 with no symptom: the step layer caps this share. 101 of the 176 rows rest their symptoms on a single paper (task C2).
## 2026-12-12 (G3.1b: the empty disease checklists filled by import)

`scripts/diseases/build_disease_data.py` now falls back to a second import when the first source has
nothing for a large disease. Symptoms: the DisMech file's own HPO-coded phenotypes, with DisMech's
frequency as an HPO frequency term and its supporting PMIDs per row. Genes: Open Targets Platform
26.09 targets whose **genetic_association score is 0.7 or more** (GWAS with locus-to-gene, gene
burden, ClinVar and others; not literature or expression), indirect evidence included. Rows carry
source, Open Targets disease and Ensembl ids, and score. Results: **symptoms** asthma 10, multiple
sclerosis 22, tuberculosis 10 terms (8, 22 and 5 frequent or more, which `g3.py` counts); **genes**
type 1 diabetes 31, rheumatoid arthritis 72, multiple sclerosis 15, asthma 124, coronary artery
disease 154; tuberculosis none (no target reaches 0.7; 5 reach 0.5). At cuts 0.5 / 0.7 / 0.8 the five
lists would be 114/31/16, 227/72/31, 82/15/6, 297/124/69 and 382/154/85 genes. Open Targets 26.09
has no disease `MONDO_0005301`; multiple sclerosis sits under `EFO_0803536` ("multiple sclerosis
symptom measurement"), which cross-references it. The gene checklist now means two things:
Mendelian validity for 4 diseases, genetic association for 5. Type 2 diabetes keeps its 1 Mendelian
gene, because the fallback only fills empty lists. Rerunning the script with no change reproduced
every row (only export dates moved).

## 2026-12-12 (G3.3: DisMech files as unsigned skeletons)

`scripts/diseases/dismech_skeleton.py` turns a DisMech disease file into a Lean module: one entity
per step, one link per DisMech link with no sign and no belief, DisMech's PMIDs as candidates
(`BioLean/Lib/Diseases/`, `docs/disease-skeletons.md`). On 20 diseases (10 large, 10 small): 20 of
20 modules compile; 290 steps, 536 links. **184 of 290 steps (63 percent) need a local id**: 82
have no process, function or chemical term in DisMech, 102 have several and single none out.
DisMech's terms annotate a step, they do not name it: of 14 Parkinson's steps that got an id, 7
name the step's normal process. 187 links (35 percent) cite no paper. Every ontology id DisMech gives a
symptom or link target is kept; 5 of 364 symptoms have none. Nothing of DisMech's becomes a sign or
a belief: its 433 PMIDs are candidates, and a link with no checked evidence is proved vacuous.

## 2026-12-12 (G2.2: Cell Ontology immune cells in Lean)

- `scripts/immunology/import_cl.py` turns the CL axioms (release 2026-11-13, full `cl.obo`) of the
  576 G2 immune cells into 2,034 Lean statements (`BioLean/Lib/Immune/`). Each cites its CL term,
  how CL states it (asserted, equivalence axiom, or inferred by CL's reasoner: 326 is_a edges) and
  the release, as one curated-database item (ECO:0000305, via the C4 table). No paper ids.
- Stated from CL alone: **576 of 576** cells with their lineage (is_a, develops_from); 349 (60.6
  percent) with a marker (plasma membrane parts present, absent, high or low; expresses); 113
  (19.6 percent) with a function (capable_of); **64 (11.1 percent) with all three**. CL states no
  marker for T cell itself, and no function for most subtypes.
- The plan's G2 cells layer counts a cell only when all three are stated *with a paper id or
  checked quote*: not yet measured, at most 64. CL axioms cite no papers; its term definitions
  often do (next step on the board).
- Left out: part_of, has_part, in_taxon and eleven smaller relations (420 axioms). No new kind or
  relation was needed; `lacks_plasma_membrane_part` became `notRel`.

## 2026-12-12 (G2.3: human experimental GO immune annotations in Lean)
- **Processes 258 of 662 (39.0 percent); genes 1,364 of 1,364.** 3,598 experimental GAF lines (GO release
  2026-08-05) are 2,856 Lean statements citing 1,784 papers, with the GAF qualifier as the RO relation, cell and
  anatomy context from the annotation extension, and kind and ECO id from the C4 table. The genes share is full by
  construction (the list came from the same lines); the processes share is the real G2 number from this source.
- 88 more processes follow from statements about their parts or subclasses (52.3 percent), but are not stated.
- **Most of it rests on one paper.** 89.5 percent of statements cite a single paper; 108 of the 258 stated
  processes and 857 of the 1,364 genes have one paper behind them. Under task C2 most of this would not count.
- 73 percent of annotation lines are IDA, which the C4 table weighs as in vitro (1/2): ECO cannot tell an in vivo
  direct assay from an in vitro one.

## 2026-12-12 (G3.5: the evidence search as one script)
- `scripts/evidence/link_evidence.py`: one link in; Europe PMC search, quotes checked word for word,
  a checker model's marks, Lean statements out. Models pluggable, replies cached.
- Checker alone on program 12's 32 quotes for three Parkinson's links: Haiku agrees on sound for
  26 (kappa 0.59), Sonnet for 24, at $0.004 and $0.020 per sound quote.
- Whole search on the same three links: 3 sound quotes, $0.22 each; meets G3's bar of 2 papers on 1
  link where program 12 met it on 3; no paper in common with program 12's agent searchers. The
  search, not the checker, is the weak step (`docs/programs/12-disease-pathophysiology.md`, section 16).

## 2026-12-12 (G1.13a2: atomic facts, run twice)
- **No-go, and worse.** Asking for atomic facts (one statement, about 20 words) made the merge route
  state fewer of the 73 hand-written facts on section 3.1: 58 and 60 in two runs (79.5 and 82.2
  percent) against 64 before. Lists grew to 1.7 times the hand-written count; 8 of 12 rows break
  the 1.5 times bar. Cost $2.26.
- Noise: the two runs differ by 2 in total, but 14 facts are stated in one run only; rescoring
  moves the total by 1 or 2. 88 against 90 percent is within the noise.
- Readers checking the misses found 2 or 3 really missing a run and the rest close calls on detail;
  off-row facts 0 to 4 a run. Every route states all but 2 to 4 facts in substance; the gap to 90 is
  grain and judge strictness. Recommendation: accept the v1 merge route at about 88 percent with
  the person check, rather than hand-writing 109 rows (`docs/g1-judge.md`).

## 2026-12-12 (G1.13a: model-written required facts, the small sample)
- **No-go for bulk writing.** On the 12 heading rows of section 3.1, the best route (Sonnet and Opus
  write blind, Opus merges, at most 8 a row) states 64 of the 73 hand-written facts (87.7 percent;
  89.0 with half of 3.1 as examples). The bar was 90. The planned route, Sonnet writes and Opus
  prunes, states 63 (86.3). Opus as judge is stricter: 59 and 56. The trial cost $4.40.
- The models miss different facts: two lists together state 70 of 73. My own check counts 4 of the
  merged list's 9 misses as real and 5 as close calls on exact detail.
- Model facts are about 1.3 times as long (about 23 words against 18) and pack two or three
  statements into one fact to stay under the cap. The hand-written list states only 41 percent of
  the merged facts. Fat facts also make a row harder to state whole in Lean. Next: atomic facts and
  a cap that follows the row (`docs/g1-judge.md`).

## 2026-12-12 (G1.13: heading rows and required facts)
- **121 of the 301 AQA knowledge rows (40 percent) are headings**: the paraphrase names a topic and
  does not state the biology, so the judge was supplying the expected content itself. The rule is
  in `scripts/coverage/facts.py` (two patterns plus 26 rows listed by hand after reading all 301).
- `data/alevel/required_facts.tsv` pins that content. Section 3.1 is written by hand: 12 rows, 73
  facts. The judge now marks each fact, and the verdict is a rule: "yes" only when every fact is
  stated. G1 stays 0 of 301; rows said in part fall from 56 to 54, because two 3.1 rows whose claims
  only touched the topic now read "none". 0 of 39 facts are stated on the 5 rows that have claims.
- Haiku is a sound fact judge on a control with a known answer (one fact left out of each of 12 rows:
  Haiku and Opus both find exactly the missing fact in 12 of 12).
- Writing the facts: Haiku states 57 percent of the hand-written facts, Sonnet 80 percent but with
  half as many facts again and some past A-level. The other 109 rows cost about $5 with Sonnet
  writing and Opus pruning (`docs/g1-judge.md`).

## 2026-12-12 (textbook licence; G1 headline)
- Decision (Dan): use a CC BY textbook with no clause against language-model use (task G1.15);
  OpenStax books with that clause are not fed to models.
- Decision (coordinator, at Dan's request): the G1 headline counts AQA knowledge rows and the maths rows
  that are biology formulas; practical skills are reported beside, not in the headline.

## 2026-12-11 (G1.2: G1 coverage script and the reading-back judge)
- `scripts/coverage/g1.py` prints G1 from files: **0 of 301 AQA knowledge rows (0 percent)** are said
  whole by their compiled claims read back in English; 56 in part, 56 not at all, 189 with no mapped
  claim. OCR A: 0 of 193. The G1.1 keyword baseline (53 rows "covered") becomes 37 in part and 16 not
  at all: the mapper finds claims on the row's topic, which rarely state the row (`docs/g1-judge.md`).
- The read-back renders the Lean term from ontology labels, not the textbook sentence, and exposes
  grounding drift ("resting membrane potential" is grounded to "regulation of resting membrane potential").
- Judge choice (rule 5), 50 AQA rows: Haiku agrees with Opus on 45, Sonnet on 39 (more lenient).
  Haiku kept: $0.0008 a row against Opus $0.019. A positive control (the row's own paraphrase as the
  claim) agreed on 48 of 50 and showed that about a third of the paraphrases are topic headings that
  state no biology, so "the whole row" for them is the judge's idea of the A-level answer.

## 2026-12-11 (G2: the five immunology lists, counted)

Pinned in `data/immunology/` (README there): 576 immune cell types (CL), 662 immune processes
(GO), 1,364 human gene products with an experimental immune GO annotation (859 inside the 662
processes; the rest only via regulation terms), 1,917 Reactome immune reactions (119 with no
PMID), 559 inborn errors of immunity (IUIS 2024 table, 498 genes). No source says which cell
signals to which; a sixth list (about 300 CellPhoneDB cytokine pairs) is not worth adding yet.

## 2026-12-11 (G1.1: A-level specification as data and baseline coverage)
- Extracted AQA 7402 (v1.6, July 2026; 405 statements) and OCR A H420 (v4.1, April 2026; 308
  statements) into `data/alevel/spec.tsv` (`713` rows total; `scripts/alevel/extract_spec.py`).
  Per Dan's decision, the boards' wording is not committed: each row holds the id, our own topic
  title and paraphrase, and a SHA-256 of the exact statement; the exact text stays in the ignored
  `data/alevel/source/`. A test fails if committed text shares 8 consecutive words with a statement.
- Mapped all 713 rows to `TextbookClaimsR2`/`R3` (`1,965` compiled claims) and all `4,695` extracted
  OpenStax claims (`scripts/alevel/map_claims.py`; `docs/alevel-baseline.md`). Blind 30-row
  validation (`data/alevel/validation_sample_30.tsv`): 25/30 (83.3 percent) exact 3-way agreement,
  27/30 (90.0 percent) binary agreement, 0 two-step errors.
- Baseline: **12.2 percent** of all spec rows (`87/713`: AQA 13.1, OCR 11.0) and **17.6 percent** of
  declarative biology rows (`87/494`: AQA 17.6, OCR 17.6) are covered in compiled Lean today (38.7
  percent of biology rows including `partly`).
- Two structural findings for G1: (1) `skill/practical` (21.5 percent) and `maths` (9.3 percent) are
  **30.7 percent** of all rows, capping `Claim` coverage of the raw spec at 69.3 percent; (2) all 7
  extracted OpenStax chapters combined cover only **20.9 percent** of all rows (**30.2 percent** of
  biology rows), leaving ecology/nutrient cycles, Mendelian inheritance, evolution/biodiversity,
  plant transport and biotechnology untouched.

## 2026-12-11 (evidence codes to our 13 kinds, task C4)
- `data/evidence/evidence_codes.tsv` maps all 26 GO evidence codes and 2,200 of 2,217 live ECO
  terms to an `EvidenceKind` and its weight. GO codes come from the ECO project's own
  `gaf-eco-mapping.txt` (pinned copy); ECO terms take their kind from 16 hand-chosen anchor terms by
  walking up ECO is_a (`data/evidence/eco_anchors.tsv`). Importers call `biolean.evidence.lookup`;
  an unmapped code raises. `Evidence` gained `eco : Option String` to keep the code as provenance.
- Weights: IMP and IGI 0.7 (mechanistic); EXP, IDA, IPI 0.5 (in vitro); IEP and every
  high-throughput code 0.5 (observational); TAS 0.6; IC 0.8 (curated); similarity codes (ISS, ISO,
  IBA ...) 0.3; IEA and RCA 0.3; NAS 0 (hypothesis); ND dropped.
- The weight comes from the kind, so two codes of one kind cannot differ. A per-code weight needs a
  weight on the item, which is a core change.
- 17 ECO terms have no anchor and are rejected. They are the roots, the "used in manual assertion"
  axis, and combinatorial terms that ECO defines only by intersection, with no is_a parent.
- ECO's "in vivo assay evidence" is defined as tissue grown in a medium, and the "in vivo X assay"
  terms are not below it. So ECO cannot tell an in vivo direct assay from an in vitro one, and both
  get the in vitro weight.

## 2026-12-11 (which sources to import first)

SIGNOR has 11,976 direct human activity-effect rows with a numeric PMID. HPO has
phenotype rows citing PMIDs for 6,403 disease IDs. These are the first two pilots
in the [18-source import survey](docs/research/sources-2026-12.md).

## 2026-12-11 (three goals; decisions)
- Decision (Dan): goals G1 (A-level biology), G2 (human immunology), G3 (10 large and 100 small
  diseases). Accepted all S1 recommendations (`docs/plan-2026-12-goals.md` section 5), listed in
  TODO.md "Decided". TODO.md is now the hand-off board; an hourly coordinator run reads it.

## 2026-12-09 (evidence de-duplication keys on PMID and polarity)
- Fixed: `Statement.distinctEvidence` kept one item per PMID whatever its polarity, so a paper that
  both supports and refutes lost whichever came second. It now keeps one item per PMID and polarity,
  as on the IPF branch (5938a7a). Same rule in `biolean/emit_lean.py` and both Python mirrors.
- Moved, and only these: program 03 R01c (Meselson and Stahl's two generations) gives (7/17, 7/17),
  contested, in either order, where it gave (0.7, 0) or (0, 0.7); its score stays FAIL for another
  reason (entered support for "dispersive"). Program 10a D09 now passes under every scheme (tallies
  one PASS up, one FAIL down). No library or Parkinson's result moved.

## 2026-12-09 (chains: report beside the opinion, keep the rule)
- Decision (Dan): keep `chain` as it is (belief multiplies, disbelief dropped) and report three
  read-outs beside every derivation's opinion: links that multiply, the weakest link, and the
  strongest evidence against any link, flagged at the dispute floor τ = 1/4. No opinion or verdict
  moves. Revisit if a later program hits a dead end with it.
- On the Parkinson's chain: 7 links, weakest and most disputed are both autophagy to aggregation
  (0.57 belief, 0.30 against, flagged). The downstream half: 3 links, weakest 0.83, nothing against.

## 2026-12-09 (program 12: the Parkinson's chain, checked and derived)
- Quote check on DisMech's Parkinson's links (E1): 25 of 62 quotes sound, bar 55. Every quote is in
  its paper; most do not state the link they sit on. Decision (Dan): keep DisMech's steps and links,
  keep the sound quotes, source the rest ourselves.
- Sourced the chain from PubMed in two searches: 56 sound quotes of 121 proposed (52 for, 4 against).
- Gap: "vesicle mistrafficking" is two steps, synaptic and endosomal, and nothing sourced joins them.
  The chain starts at endosomal trafficking; oxidative stress to mitochondria to synaptic vesicles
  is a side branch.
- Derived on the core (`BioLean/Stress/Parkinsons.lean`): trafficking lowers bradykinesia, right
  sign, belief 0.19, unsupported. Found: `chain` multiplies, so three established links (0.83 to
  0.94) chain to an unsupported 0.74; and disbelief does not travel along a chain.
- Order changed: the evidence de-duplication fix (`TODO.md`) comes after the chain. No paper in the
  chain evidence is on both sides of one link, so the bug does not touch these numbers.

## 2026-12-08 to 12-09 (consolidation; Parkinson's is the next deliverable)
- Plan. Five strands had stalled since November. One path now: record what exists, check the 62
  quotes in the DisMech Parkinson's file against their papers, then build the Parkinson's model
  (program 12), starting with the evidence-weight fix. Immunology (10 of 19 batches), the abstracts
  proposals, more attack rules and the IPF extras are parked. The IPF part of the grant was dropped.
- Core change: `Target.disease`, `Kind.variant`, `viaProcess` and `viaPhenotype` merged from the IPF
  side quest (pull request 1). Nine stress and prototype files match with no wildcard and stopped
  compiling, as designed; each got the new case. No program was re-run, so program 02b's "a loop
  through a process cannot be chained" and program 12's "cannot join links with a sign" are out of date.
- Found: the evidence de-duplication bug (a paper that both supports and refutes loses one item) is
  not a one-line fix on main; it moves pinned results in programs 03 and 10a (`TODO.md`).
- Relation Ontology: a maintainer confirmed issue 897; fixes for 897, 898 and 899 are open upstream
  (pull requests 904 to 906). Issue 900 has no reply.

## 2026-11-14 to 11-19 (attacks in place of an end year; Parkinson's proposed)
- Decision (Dan, 2026-11-14): no end year on evidence and no decay. A paper stops counting because
  another statement attacks it; an attack on an attack restores the target, never above its original.
- Program 11: prototype beside the core, nine case studies, 169 cases. Right answers 60 to 94, mostly
  cases the core could not state before; wrong answers stayed at 29. Slater is still never refuted.
- Program 11b: four rule changes, none helps (94 right before, 93 to 95 with one, 94 with all four).
  Where a paper is filed decides the verdict more than any rule does.
- Program 12 written, not run: a disease from cell biology to symptoms, on Parkinson's, with DisMech's
  37 steps, 68 links and 4 rival accounts as the skeleton (62 quotes on 45 links; 23 links have none).

## 2026-10-29 to 11-01 (decisions one at a time; thirteen programs of work)
- Decisions. 1 (from instances to universals): deferred to research; Dan leans to option (k), common
  descent as a defeasible default. 2 (feedback loops): a loop is a claim, `Claim.homeostasis`. 3 to 10:
  "more research needed", each a program with a stress set run on today's core
  (`docs/programs/README.md`). The formal system is written down in `docs/formal-system.md`.
- Annotation fixes: 70 round-2 records with a taxon, anatomy or cell-type context promoted to round 3, so
  the context is applied (centrosome clash gone); 9 statements false as written corrected with `most`,
  `some` or a narrower subject (facts resting on them 337 to 0); 1 promoted record rejected by RO's domain.
- E1 in Lean: experimental instances only widen the coverage gap (cellular organisms 24/25, Eukaryota
  16/153).
- Programs: 906 cases; 263 right, 161 wrong, 406 silent, 76 inexpressible. No core change recommended
  now; 58 extensions prototyped or listed, none adopted. Findings that cut across programs: an end year
  on evidence (03, 09, 10a); three competing union forms (05, 08, 10b); defeat would be the first
  non-monotone rule (01b); M2's exit leans on double entry and illustrative items; M6's exit tests
  nothing new.
- design.md corrected: INDRA's belief score is noisy-OR, not a case of cumulative fusion.
- Process faults, mine. `lake build` built only the core, so two textbook re-emits and the E1 theorems
  were reported as building when they had not been compiled; `defaultTargets` now covers all four
  libraries, and the two failures this exposed are fixed. Running twelve agents at once hit the usage
  limit five times; resuming a workflow replays by call order, so finished agents re-ran until finished
  results were passed in as arguments instead.

## 2026-10-29 (overnight: bracketing from real NCBI children)
- Coverage now counts a target clade's real NCBI children. `import_isa.py` fetches the direct children of eight
  targets (cellular organisms, Eukaryota, Opisthokonta, Metazoa, Bacteria, Archaea, Viridiplantae, Mammalia) from
  OLS4, cached, and imports them. Bins are left out: labels containing "unclassified", "environmental samples",
  "incertae sedis" or "candidat". Eukaryota now has 18 children (was 4 known), Opisthokonta 6 (was 2), Bacteria 5
  (its 7 "Candidatus" phyla binned). 3,548 to 3,575 terms, 4,857 to 4,884 edges; IsA.lean still compiles in 33 s.
- Bracketing now recurses into a lone sampled child, scaled by that child's share (1 / #children). Proved for both
  measures: coverage lies in [0, 1] and never falls as the sample grows (`Measure.eval_mono`). A sample inside one
  child never exceeds 1 / #children (`bracketing_single`).
- Transcription, five model organisms, bracketing: cellular organisms 0.634 (unchanged, 2 of 3 children), Eukaryota
  0.104 (was 0.470; 2 of 18), Opisthokonta 0.307 (was 0.923 and established; 2 of 6), Metazoa 0.0017 (was 0, the
  cliff). With all eight: cellular organisms 0.969, established (unchanged); Eukaryota from six 0.213 (was over 0.7).
  Clade fraction: 0.067, 0.062, 0.076; with eight 0.109 and 0.096.
- Bracketing establishes a clade (4/5) only once about four fifths of its children are sampled: 3 of 3, 5 or 6 of 6,
  15 of 18.
- New flaw, proved (`cellular_above_eukaryota`): bracketing is not monotone in the target. With all eight instances,
  cellular organisms (0.97) beats Eukaryota (0.21), which it entails, because a sampled child counts as covered
  however thinly it is sampled. Below the targets, children are still biolib's, so the Metazoa slope (1/512) is
  generous.

## 2026-10-29 (overnight: closure guards, refinement edges, neuron quantifiers)
- `closure.py` loads Lean's refinement axiom by default (`e ⊓ ∃r.f is_a e`, 999/1000) for the 142 refined entities.
  On the e31670c data: derived 1,614 to 2,287, IC-kept 886 to 1,254, holes 1,046 to 1,300 grouped. `--legacy`
  reproduces every earlier output byte for byte. On the a0e235c data the edges reproduce the phase-3 scratch run
  exactly (129 edges, 2,190 derived, 5 clashes).
- Fixed "some neurons have no dendrites / axons" (body:m45539-54, -109): `m3` with `quant: some`. Four clashes went
  (two direct, two inherited by neuron ⊓ Mammalia). One clash is left, a real round-2 error: "Animal cells also have a
  centrosome" (cell:m45432-318) is annotated as true of every cell, so plant cells get centrioles against cell:m45432-75.
  Not fixed; it needs `taxon: Metazoa`. `TextbookClaimsR3` was not regenerated; the two new `.quant .some` statements
  compile in a scratch file.
- Three guards flag derived effect facts (none is dropped). Feedback flags 95 of 196 chain conclusions (48 percent);
  without the edges 16 of 94. The edges bring the homeostatic loops in (glucose, insulin, glucagon, calcium) and with
  them 45 sign clashes ("glucose lowers insulin"), every one with a flagged side. Parthood and shared cause flag 0 in
  the closure: no effect statement runs between a part and its whole, and the one shared-cause shape (statins) is a
  stated fact and a mechanism. Both shapes occur as holes instead: 16 parthood, 59 shared cause.
- Corrected `docs/closure-search.md` finding 3: "56 of 73 conclusions pass through the ATP feedback statement" was
  wrong; 34 pass through ATP, 6 and 7 use the two ATP statements, the guard flags 15.
- New hole artefact from the edges: 11 of the top 40 holes are "X is_a (Y ⊓ context)", unjudged and false on a read.
  `holes.py` now counts a context against its own base term as reflexive (reflexive drops 2 to 46).
- Fixed `docs/ic-triviality.md`: IC is the default filter; its numbers reproduce with `--no-m3 --legacy` (checked).

## 2026-10-29 (overnight: M3/M2 schema gaps and sound weakenings)
- `Ctx.lifeStage` (UBERON stage, `Kind.anatomy`) beside `Ctx.stage` (GO process). Continuants take it by
  `existence_overlaps` (RO:0002490, the weakest of RO's "physical entity to stage" relations), processes by
  `happens_during`. Applied after `stage`, before the taxon, so no existing curie changes. The five round-3 rejections
  ("adult", "early embryo") compile; `r3_skip.tsv` is empty.
- `Claim.atLeastMeasure` for open-ended measures ("over 6 m"), chosen over an optional `hi` so `compareIntervals`
  stays as it was. `Claim.countBetween whole part lo hi` for count ranges; `count` is the point case.
- The nine "has number of" (PATO:0001555) workaround records got their part as m3 `object`; the emitter turns them
  into `countBetween` (4) or `count` (5). Five of these are approximate in the book and exact in Lean, as before.
- Constructor-plus-blocker records are emitted as weakenings, the blocker named in the text: 53 of 57. Three
  disjunctions are left out ("one ATP (or an equivalent)" as "one ATP" is stronger, not weaker); one is EFO.
- Obsolete CL:0002371 "somatic cell" is CL:0000415 "diploid cell" where the sentence counts chromosomes (six m3
  records, four m2 entity lists, `Examples/Quantity.lean`). Kept for "telomerase is not active in adult somatic
  cells", where "somatic" means "not stem or germ line".
- Round 3 re-emitted: 410 emitted, 410 compiled, 0 rejected. Textbook in Lean: 1,956 of 4,695 (41.7%), from 1,909.

## 2026-10-28 (overnight: M4 generalise with real taxonomy)
- Built `Derivation.generalize` (M4): instances of one `Predicate` of `a.inCtx {taxon := Tᵢ}`, distinct `Tᵢ` all
  is_a `T`, give it at `T`. Opinion: the instances fused, then `Opinion.discount` (new, Jøsang trust discount) by a
  coverage measure from `BioLean/Coverage.lean`: bracketing (needs two children of `T` sampled) or clade fraction
  (known leaves). Proved: belief never exceeds coverage. A Retroviridae instance is refused for cellular organisms.
- Transcription in Lean (`Examples/Transcription.lean`), instances from QuickGO annotation counts. Five model
  organisms: cellular organisms 0.634 by bracketing (2 of 3 children), 0.108 by clade fraction (5 of 44 leaves).
  Eukaryota by bracketing is 0.470, NOT the 0.7 expected: Discoba and Sar are known children nobody sampled.
  Adding Euglena, Paramecium and Halobacterium gives 0.969 (established); clade fraction only reaches 0.176.
  Bracketing has a cliff: Metazoa from mouse and human is 0, both sit under Eumetazoa.
- Known children and leaves are the ancestor closure of used taxa, not NCBI: Eukaryota has 4 here, 18 named clades in
  NCBI (OLS4); Opisthokonta 2 here, 6 in NCBI. So bracketing is generous. Clade fraction mostly measures how
  mammal-heavy biolib's vocabulary is (30 of 44 cellular leaves are animals).
- Imported PATO, MONDO, HP, SO and PR (full pro_reasoned.obo, 200 MB, under a minute), plus round 3's new curies:
  2,911 to 3,548 terms, 4,060 to 4,857 edges. Each term now lists its children; IsA.lean compiles in 33 s, was 19.
  Count proofs 3.4 s and 6.2 s; is_a queries still under a second. Nine PR ids are UniProt accessions with no
  numeric code, left out. PR says PR:000009054 is preproinsulin, not insulin (Examples/Context.lean).
- Fixed area postrema: UBERON:0002162, not 0002163 (inferior cerebellar peduncle).

## 2026-10-28 (overnight: round 3 emit, compile and closure rerun)
- Built `scripts/textbook/emit_lean_m3.py` and lean_lib `TextbookR3` (`BioLean/Lib/TextbookClaimsR3/`, 134 new
  entities). Of the 620 round-3 records, 356 were emitted and 351 compiled (98.6%). The 57 records that have a
  constructor and also a blocker were skipped, as the rule says; 56 of them would emit. All 5 Lean rejections are
  UBERON life stages ("adult") put in `Ctx.stage`, which is `Entity .process`. That is a schema gap, recorded in
  `data/textbook/r3_skip.tsv`. Lean found no emitter bug. A Lean `#eval` showed the emitter's composite curies
  match `Entity.inCtx` for all 351 statements.
- The whole textbook is now 1,909 compiled claims out of 4,695 (40.7%; round 2 was 1,591, 33.9%): relational
  1,376, causal 366, quantity 167. 33 round-3 claims replace weaker round-2 versions of the same sentence.
- Context rule, my call: a site (anatomy, cell type, component) refines the effect's target when the target is an
  amount, process or activity, and refines the subject otherwise. So "rising blood glucose stimulates insulin"
  becomes glucose raising insulin ⊓ blood. That differs from Examples/Context.lean T08, which refines the subject.
- `closure.py` now loads round 3 and uses IC as its default filter (`--hubs` for the old hub filter, `--no-m3` to
  reproduce the earlier run byte for byte). Asserted 1,248 to 1,378; derived 1,551 to 1,606; IC-kept 837 to 881;
  clashes still 2. Holes 6,735 to 7,418; after screening 2,172 to 2,611; grouped 842 to 1,016. None of the eight
  hand-found holes was rediscovered.
- Found: refined entities do not link to their base term in the closure. Loading Lean's `refineAxiom` edges
  (scratch run, not committed) gives 2,190 derived facts and 5 clashes. One clash is a real round-2 error:
  "Animal cells also have a centrosome" was annotated as true of every cell, so plant cells get centrioles.

## 2026-10-28 (overnight: round 3 annotation, quantity and context, cells, photosynthesis, energy)
- Re-annotated the 204 records of `cell-structure-and-function` (106), `photosynthesis` (28) and `how-cells-obtain-energy`
  (70) that M2 blocked as `quantity` (141) or `context_required` (63). Output `data/textbook/claims_m3/<chapter>.json`,
  each record with an `m3` field. 133 now have a constructor (65 percent: 70 of 141 quantity, 63 of 63 context); 71 stay
  `none`. By constructor: rel 63, effect 15, less 12, count 12, measure 10, produces 9, consumes 5, notRel 3, cardinality
  2, yield 2. Quantifiers: most 13, some 5. Context used: taxon 51 (Viridiplantae 20), condition 13, anatomy 11, cellType
  9, component 8, stage 1. 30 curie_changes in 30 records. Confidence: high 83, medium 109, low 12.
- 32 of the 133 keep a blocker beside the constructor: the sentence was encoded as a sound weakening and the blocker names
  what was dropped (proportion 11, compound 10, exclusivity 4, disjunction 3, precondition 2, necessity 1, other 1). The
  71 `none`: other 20, proportion 18, ungrounded entity 12, has_quality 10, precondition 5, necessity 3, exclusivity,
  sequence and unsupported ontology 1 each.
- Gaps the data found, beyond the earlier list. (1) Two contexts in one claim again: "ribosomes are smaller in
  prokaryotic cells", K+ and Na+ inside versus outside a cell. (2) Steps of a process have no GO term (Calvin reduction
  and regeneration steps, the two halves of glycolysis), so "12 ATP in the reduction step" cannot be scoped; "six turns
  make one glucose" is a ratio of runs, not an integer per run. (3) `produces` takes a process, and water splitting is
  only a GO function (GO:0010242), so that record stays `none`. (4) A superlative with no comparator named in the
  sentence ("thinnest", "most prominent") is `less` only when the neighbouring sentences name the other class.
- Judgement calls. Per-turn counts were divided by hand in three records (centriole 9 triplets = 27 microtubules, 6
  carbons in six turns = 1 per turn, 6 carbons of glucose = 6 CO2): arithmetic the book implies, not states. "Prokaryotic"
  as a taxon became Bacteria (3 records): NCBITaxon:131567 would drop the restriction and make "the electron transport
  chain is in the plasma membrane" false of eukaryotes. Hypotonic and hypertonic became environments with PATO decreased
  and increased osmolarity; "hot, dry day" has no single term (`BLN:hot_dry_day`). A damaged cell is filed as an organism
  condition (PATO:0001167) because there are only two kinds.
- Traps. CL:0002371 somatic cell is obsolete and kept in 2 records, as before. GO:0019661 lactic acid fermentation is
  obsolete; GO:0019244 used. The OLS4 id search returns hits from other ontologies (CL:0002371 resolved in AEO and BCGO),
  so a CURIE check has to match the home ontology. The first OLS4 call of a session timed out; later ones were fine.

## 2026-10-28 (overnight: round 3 annotation, quantity and context, molecular biology and inheritance)
- Re-annotated the 198 records of `molecular-biology` (106) and `the-cellular-basis-of-inheritance` (92) that M2 blocked as
  `quantity` (147) or `context_required` (51). Output `data/textbook/claims_m3/<chapter>.json`, each record with an `m3`
  field. 128 now have a constructor (65 percent: 81 of 147 quantity, 47 of 51 context); 70 stay `none`. By constructor: rel 49,
  count 20, measure 15, effect 14, cardinality 7, atLeast 6, yield 6, produces 3, notRel 3, consumes 3, less 1, mediatedBy 1.
  Quantifiers: most 13, some 13. Context used: taxon 75 (Eukaryota 21, human 18, E. coli 16, Metazoa 7, Bacteria 6), stage 10,
  condition 11 (organism 8, environment 3), cellType 6, component 1, anatomy 0. 67 curie_changes in 55 records. Confidence:
  high 77, medium 107, low 14.
- Convention: a constructor with a blocker is a sound weakening and the blocker names what was dropped (25 records: compound 8,
  proportion 5, has_quality 4, exclusivity 4, other 4). The 70 `none` have a blocker too: other 24, ungrounded entity 17,
  proportion 9, precondition 7, compound 5, no current ontology term 2, definition 2, has_quality 3, exclusivity 1. A
  precondition ("only if unrepaired") is never dropped to a bare claim, since that would be stronger than the sentence.
- Checked: all 128 constructed claims elaborate in Lean, with `inCtx` for the context (generated file, not committed).
- What worked. `yield` on ploidy (PATO:0001374) says "meiosis I takes two sets to one" (-1) and "mitosis keeps the number" (0), 6
  records. "Haploid cells have one set" is `measure` of ploidy with unit "chromosome sets", so `BIOLEAN:chromosome_set` is not needed.
  `produces` fits two forks per origin (2), four haploid cells at the end of meiosis II (4, stage) and one Barr body (1).
  Lactose present or absent is an environment condition (CHEBI:17716, or a BLN placeholder for the absent case).
- Gaps. Equality ("as much A as T", one nucleotide per nucleotide read) 6 records; proportions and ratios ("half the
  chromosomes", "twice as fast", "almost entirely") 14, where at best the sign survives (meiosis reduces ploidy, sexual is
  slower than asexual); probability ("equal chance") 4; formulas (2^n); superlatives. 17 records need a part with no term:
  ring, hydrogen bond, strand, chromatin fiber, tetrad, replication mistake. 7 are conditionals (T27-style conclusions such as
  "diploid egg plus haploid sperm gives a triploid zygote" cannot stand alone).
- Data traps. Polysome (GO:0005844) is obsolete with no replacement, so two polysome sentences stay `none`. GO:0000003
  reproduction is obsolete (GO:0022414 used). CL:0002371 somatic cell is obsolete; new records use diploid cell (CL:0000415)
  and it survives only where M1 already had it. `Ctx.stage` is `Entity .process` but "adult" and "early embryo" are UBERON stage
  terms (UBERON:0000113, UBERON:0000068). `cardinality nucleobase 4` (`Quantity.S_bases`) overcounts: uracil is a fifth.
- Decision for Dan: prokaryote became Bacteria (NCBITaxon:2) everywhere. The rule offered NCBITaxon:131567 for sentences naming
  both kinds, but cellular organisms includes Eukaryota, so "transcription occurs in the cytoplasm" would contradict the
  eukaryote sentence by is_a. Archaea are dropped.

## 2026-10-28 (overnight: round 3 annotation, quantity and context, body systems and reproduction)
- Re-annotated the 218 records of `the-body-s-systems-a`, `-b` and `reproduction-at-the-cellular-level` that M2 blocked
  as `quantity` (142) or `context_required` (76), against the M2 context and M3 quantity constructors. Output is
  `data/textbook/claims_m3/<chapter>.json`, each record with an `m3` field. 164 now have a constructor (75 percent:
  91 of 142 quantity, 73 of 76 context); 54 stay `none`. By constructor: effect 47, count 37, rel 31, measure 29,
  atLeast 7, less 5, cardinality 5, notRel 2, produces 1. Quantifiers: most 10, some 6. Context used: taxon 94
  (human 54, Bacteria 11), anatomy 47, cellType 11, stage 6, condition 9, component 0. 74 curie_changes in 65 records.
- The 54 that stay `none`: other 28 (superlatives, rates of change, vague amounts, comparisons with no class), ungrounded
  entity 10, proportion 5, compound 4, precondition 4, no ontology term 3. Confidence: high 43, medium 105, low 16.
- Gaps in the M3 vocabulary the data found. (1) A count range ("20 to 30 alveoli", "one or two axons", "approximately
  100,000 neurons") has no constructor; 9 records use `measure` with PATO:0001555 "has number of". (2) `count` has no
  relation slot: "the trachea divides into two bronchi" and "the CNS is covered by three meninges" carry the RO label in
  `relation`, which the Lean cannot say. (3) `measure` needs an open end ("over 6 m", hi = null). (4) Superlatives
  ("the femur is the longest bone") are not `less`: the class on the left contains the subject. (5) A gradient between two
  contexts of one entity (K+ inside versus outside the neuron) needs two contexts in one claim. (6) A claim with context
  on two entities (blood glucose, alpha cell) has to share one Ctx.
- Data traps. CL:0002371 somatic cell is obsolete (replaced_by CL:0000000, which loses the meaning); it is kept in 4
  records and in `Examples/Quantity.lean`. Prokaryote was NCIT:C14263; it became Bacteria (NCBITaxon:2) in 11 records and
  Archaea are dropped. "Chromosome set" has no term; `BIOLEAN:chromosome_set` was not used, "two sets" became ploidy
  (PATO:0001374). GO:0070997 neuron death is obsolete, cell death used. PR:000009054 is preproinsulin and PR:P01275
  pro-glucagon; kept from M2.

## 2026-10-28 (overnight: ontology is_a import)
- Built `scripts/ontology/collect_entities.py` and `import_isa.py`, emitting `BioLean/Ontology/IsA.lean`.
  Biolib uses 1,493 CURIEs (1,004 in Lean, 1,453 in the M2 claims); 1,158 are in the five imported
  ontologies (GO 562, UBERON 297, ChEBI 182, NCBITaxon 61, CL 56). Their is_a ancestor closure is 2,911
  terms and 4,060 direct edges (longest chain 39), well under the 8,000 cap, so nothing was trimmed. Every
  used term was found. NCBITaxon came from OLS4 (283 calls, cached, release 2026-07-12). PATO, MONDO, NCIT,
  HP, SO, PR and others (335 CURIEs) are not imported.
- 9 used terms are retired: 6 GO and 2 CL obsolete, 1 GO alt_id. Six have `replaced_by`; polysome
  (GO:0005844) and mRNA polyadenylation (GO:0006378) only say `consider`; aging (GO:0007568) says nothing.
  They are in `Ontology.retired` and are not `known`.
- Speed decided the shape. A flat edge list cost 10 s in the kernel for mouse is_a Mammalia, and
  elaborator `decide` on ten such queries did not finish in ten minutes. The terms now sit in a
  balanced search tree keyed on (ontology, id): 60 ms for that query, 0.4 s for a false query from AMP
  (417 paths to the ChEBI root), under 0.5 s for `Taxa.siblings` on curie strings with plain `decide`. Trap:
  `isA` written as `a == b || match fuel with ...` hung elaborator `decide` on a code from `Curie.encode`;
  matching on fuel first fixed it. Nothing needs `native_decide`.
- `Taxa` keeps its API over the import and the hand table is gone; Context tests pass unchanged. E. coli,
  cow and Halobacterium are now known taxa (the last was marked unverified; its CURIE checks out).
- Seen in passing: `areaPostrema` in `Lib/Entities.lean` is UBERON:0002163, the inferior cerebellar
  peduncle; area postrema is UBERON:0002162. A label lint would be noisy: 479 of 1,017 literals differ
  from the ontology label, nearly all textbook surface forms.

## 2026-10-28 (overnight: hole search)
- Built `scripts/search/holes.py`, the first step of hypothesis generation by inverse entailment. For each
  of the 1,223 textbook statements that follow from nothing else, every closure rule is run backwards with
  one premise known; the other premise is then fully determined, and is a hole. 6,735 holes; 2,172 after
  screening (RO sorts, `is_a` across kinds, GO/UBERON/CL/ChEBI refutation, obsolete terms, relation
  patterns never seen in the book); 842 hypotheses once alternatives are grouped. Output
  `data/search/holes.json` and `docs/holes.md` (top 40 judged by hand, with notes).
- The tool did not rediscover G1 or G6, nor any of the eight holes found by hand. Six sit in sentences
  blocked by a missing constructor (quantity, necessity, context, compound, ontology), G3 half, and G6 was
  grounded as "glucose raises insulin" so the drink never appears. G1 needs a rule, not a fact. With the
  drink grounded as sucrose the search does propose "sucrose raises the amount of glucose". The hand-found
  holes live exactly where the formal vocabulary stops, which makes phase 2 the way to reach them.
- Top 40 judged: 13 true but unstated (95 holes in all are confirmed by an ontology), 5 plausible biology,
  20 artefacts of a rule (chain rules have no direction, arbitrary intermediates, class-level overshoot),
  2 of grounding. Best finds: sympathetic and parasympathetic antagonism (the schema needs a symmetric
  "opposes"), LDL receptors lower cholesterol, cyclooxygenase raises fever, "anti-inflammatory drug lowers
  inflammation" as a real induction, p53 acting through checkpoint signalling.
- Side finding: four obsolete ontology terms in the grounding (CL animal cell, GO reproduction, DNA primase
  activity, homolactic fermentation), and thylakoid grounded to two terms. Sentences completed rewards
  coincidence; only the ontology check is a plausibility signal.

## 2026-10-28 (overnight: information content and concept drift)
- Information content as the triviality filter (`docs/ic-triviality.md`, `scripts/ontology/ic.py`,
  `closure.py --ic`): IC = -log(subtree/N) from GO, UBERON, CL and ChEBI (ChEBI fetched in 6 s), over
  is_a plus part_of (is_a alone scores "multicellular organism" 5.96). Score of a fact = min IC of its
  two ends. Threshold 2.5 keeps 837 of 1,551 derived facts, 603 trivial, 111 unjudged (NCBITaxon, PR,
  MONDO, ... not loaded). Of the hub list's 1,175 survivors 423 are IC-trivial, and it removes 183
  facts IC calls non-trivial. The hub list is also nondeterministic (1,159 to 1,187 survivors by hash seed).
- IC finds specific facts, not true ones. The top of the list is ChEBI chemistry (leaf IC saturates at
  12.3) and effect chains through loosely linked entities; 5 of the 23 kept facts in a 42-fact hand
  sample were wrong or dubious. `isaInherit` hands "blood vessel connected to IVC" to the superior vena cava: the
  existential-read-as-universal flaw again. Min IC over the whole derivation did better on the same
  42 labels but 42 labels is too few to choose.
- Concept drift (`docs/concept-drift.md`, `scripts/ontology/concept_drift.py`): the textbook uses 559 GO
  CURIEs (not ~1,000). Live in GO of Dec 2004 / Dec 2009 / Dec 2014 / Jan 2020: 77% / 92% / 97% / 99%
  (statements fully expressible: 906 / 1,080 / 1,136 / 1,168 of 1,171). 33% of the 2005 terms have a
  different name today; of those with the same name 63% have different definition text. 7 retired terms
  are still in use (6 obsolete, 1 merged), all live in 2020. `creation_date` is back-filled for older
  terms (16 of 59 contradict the snapshots), so it is not a mint date. Lipid raft GO:0045121 kept its
  id and changed name, parent (4 times) and definition between 2004 and 2008.

## 2026-10-28 (overnight: argument layer)
- Built: `EvidenceKind.hypothesis` (weight 0), `Claim.noEffect` (a measured null), `opinionAt year`
  on Statement and Derivation (one recursion, `opinionWith`, behind both), and `Rivalry`: belief in
  one rival is fused as disbelief into the others. `Statement.forall_opinionAt` proves a property
  for every year by checking only the evidence years.
- M2 exit test met (`BioLean/Examples/Chemiosmosis.lean`): in 1965 both rivals are contested
  (b = d = 1/3); by 1974 chemiosmotic is established (b = 0.806) and the chemical intermediate refuted
  (d = 0.818). Read as one claim with refutations, chemiosmotic is never established in any year
  (top b = 0.714), as the Python sketch found.
- Finding, proved (`Rivalry.belief_le`): a rivalry decides losers, not winners. It never raises a
  rival above its own evidence. Chemiosmosis wins because the chemical-intermediate reports become
  support for a rival that the experiments then refute, not refutations of chemiosmosis.
- With the items as the script had them, the theorems are false: 1965 chemiosmotic b = 0 (hypothesis
  weighs 0, nothing else before 1966), 1974 b = 0.727. Changed illustrative items only: the 1963
  review is now `.hypothesis` (it restates, no data); one 1965 pro-chemiosmotic item added (stands for
  Mitchell & Moyle 1965, PMID unchecked). The six real papers alone give the 1974 result
  (b = 0.800 exactly, d = 0.889) but not 1965.
- Limit: each experiment is entered on both rivals (as `docs/formalisms/biolean.md` did), so the
  rivalry partly counts it twice. Without those direct refutations both 1974 numbers are 0.714.
  Multinomial opinions would fix this.

## 2026-10-28 (M2 built)
- Context implemented as entity refinement: `Entity.refine e r f` (the class e ⊓ ∃r.f, RO domain
  checked, bracketed composite curie), `Ctx` and `Entity.inCtx` applying fields in a fixed order so
  one context gives one identifier. Organism state refines the taxon filler; environment refines the
  subject. Rules `refineMono`, `isaInheritEffect`, `transport` (sibling taxa only, needs a
  `crossSpecies` evidence item at 3/10, listed in axioms). Evidence gains dose, duration, strain,
  system, taxon; `Statement.taxonConsistent` lint. Pinned taxon table `BioLean/Taxa.lean`.
- S1 to S5 pass as theorems and `#check_failure`s; 38 of the 40 bake-off claims port (the two left
  are preconditions, now rejected by the domain check). NMN in aged humans from aged mice: belief
  0.21, unsupported, with the transport item as an axiom. (`BioLean/Examples/Context.lean`)
- Known limits: one organism state per `Ctx`; the refinement axiom is 999/1000 not 1 (`lt_one`);
  the lint reads curie strings so it is `#guard`, not kernel `decide`; lineage steps through
  ordinary ontology axioms are still capped at 0.9.

## 2026-10-28 (M2 bake-off)
- Three context designs built in isolated worktrees against the same 40 textbook claims plus NMN
  and chemiosmosis, then judged on soundness first (`docs/m2/`). Wrapper-on-the-claim and
  refinement-on-the-entity both enforce "mouse and human evidence cannot fuse" at the type level;
  evidence-level context passes only by discipline and already failed on real data ("in some
  organisms" became universal). Verdict: refinement, hardened.
- The hybrid hypothesis held with one correction: textbook "conditions" are claim-level 23 of 37
  times, misfiled quantifiers 7, preconditions 7, experiment protocol 0. Conditions are refinable
  entities; Evidence carries only protocol (dose, duration, strain, system). Organism state
  (disease, genotype, age) refines the taxon filler. ~93 percent of the 190 context claims covered.
- All three builders found transport costs exactly 0.7 × 0.3 = 0.21 with a proved ceiling. The
  refinement builder found and fixed a composite-identifier collision ("(NMN in human) aged" vs
  "NMN in (aged human)").

## 2026-10-28 (M3: quantity)
- Claims: `count`, `atLeast`, `cardinality`, `measure` (interval with unit), `less`, `produces`,
  `consumes`, `yield`, and a `quant` wrapper for `some` / `most`. Rules with arithmetic side goals
  discharged at construction: `sequencesOver` (4^3 = 64 codons), `pigeonhole` (61 sense codons onto
  20 amino acids gives SOME amino acid two codons), `perSet` (46 / 2 = 23), `fusionAdds` (haploid +
  haploid = diploid; diploid egg + haploid sperm = triploid), `netYield` (4 − 2 = 2 ATP),
  `compareIntervals` (5 µm < 10 µm), `weaken`. Seven textbook counting sentences are theorems
  (`BioLean/Examples/Quantity.lean`); `cardinality codon 65` fails to build.
- The closure's only clash dissolves: "most neurons have axons" and "some neurons have none" are
  different claims under `quant`; no rule connects them. A universal would still clash.
- Decision (Dan): triviality of conclusions and the caveated-chain discount should come from the
  information content of the ontology term, not a hub list or a flat factor. Not implemented.

## 2026-10-28 (closure search)
- First forward-chaining closure over the compiled textbook: 1,248 statements give 1,551 derived
  facts at depth 4; 60 sampled derivations emitted as Lean and **all 60 certified** by the kernel.
  (`docs/closure-search.md`, `BioLean/Examples/Closure.lean`)
- Found two unsound rules of ours: `relInv` (inverting a class-level existential) and the is_a laws
  applied to is_a itself. Both removed/tightened; tests pin them. The first run had produced "DNA is_a
  messenger RNA" and "salivary glands overlap ganglia".
- Finding: sign chains through a feedback inhibitor (ATP inhibits sugar catabolism) are formally
  correct and biologically misleading; 56 of 73 effect conclusions pass through it. Needs a loop
  construct or a report flag.
- The only clash is a quantifier ("most neurons have axons" vs "some have none"): M3 confirmed next.
- Missing Lean rule found: is_a inherits an effect (56 uses in the closure).
- Cancer-to-energy-metabolism path query: connected only through "cells"; nothing provable here.

## 2026-10-27 (RO issues posted)
- Four issues opened on oborel/obo-relations from Dan's account: #897 (immediately preceded by /
  precedes chains), #898 (spatially coextensive chain), #899 (indirectly negatively regulates sign
  chains and transitivity), #900 (provides input for missing inverse). `docs/ro-issues.md`

## 2026-10-27 (RO fixes tested)
- Fixing the seven RO chain axioms in a copy changes nothing under ELK or JFact: RO defines no class
  with these properties, so the chains only fire on data. On test instances the wrong conclusions
  vanish and the missing `provides_input_for` appears. UBERON carries 67 false "spatially coextensive"
  entailments from row 79 under a full DL reasoner, and copies three of the bad chains itself.
- The regulation fix needs care: RO_0002409 is also transitive (neg ∘ neg = neg again); the working
  fix moves the three chains to RO_0002407 and drops transitivity, mirroring RO issue #182 (2017).
  No open RO issue covers any of the seven; #818/#821 (2025) introduced the has_output ∘ has_input
  chain and lost the inverse. Drafts in `docs/ro-issues.md`; regression in `docs/ro-fix-regression.md`.
- Test correction: starts_with is RO_0002224 and ends_with RO_0002230; the pinning test now checks
  the real blocked chain.

- All 4,695 textbook claims re-annotated by Sonnet into structured subject/relation/object fields
  with a fixed blocker list; 1,906 judged expressible, 1,594 emitted, **1,591 compile (99.8%)**.
  Round 1's 132 rejections were mostly my parser guessing entity order from Haiku's Lean strings.
- Schema: `Target.activity` now accepts a protein or a GO molecular function (20 of the 22
  remaining rejections); `viaActivity` generalised. Remaining real rejections: no disease target;
  GO functions used as located things (Lean is right).
- Measured expressibility after M1 is 34 percent emitted and compiled, 41 percent with the
  context and unsupported-ontology claims. (`docs/textbook-lean-check.md`)

## 2026-10-27 (OLS tagger)
- OLS text tagger (`POST /ols4/api/v2/tag_text`) tested with ASCII-normalised input: 1,102 hits vs
  OAK's 1,485; 85 percent agreement with agents where it hits; 96 percent agreement with OAK where
  both hit. Labels only, no synonyms, no plurals. Bug confirmed and written up: offsets are UTF-8 byte
  offsets, not character offsets, so each curly quote shifts later matches by two. Keep OAK first.
  (`docs/ols-tagger-trial.md`)

## 2026-10-27 (OAK trial)
- Ontology Access Kit (oaklib) as local grounder, same 2,803 pairs as Gilda: 1,485 hits, agrees with
  the agents on 80 percent where both answer (Gilda 45). Cross-namespace disagreements fall from 691
  to 147. Still misses the ~1,100 paraphrases and plurals. Decision: OAK as the cheap first pass and
  slip-catcher, agents for the rest. (`docs/oak-trial.md`)

## 2026-10-27 (Lean-checking the book)
- Every "now" textbook claim emitted as a Lean `Statement` and compiled: 811 binned, 702 emitted,
  **570 compile**. Lean rejected 132: 115 target-shape errors, 19 RO domain/range violations
  (14 are `capable_of` with a chemical object where `produces` was meant). `docs/textbook-lean-check.md`
- Schema gap found by the compiler: `Target.activity` should also accept a GO molecular function
  ("enzymes" grounds to GO:0003824). 67 claims blocked only by missing `Kind`s (SO, NCIT, EFO, OBA).
- `BioLean/Tests/RO.lean` pins the RO chains, inverses, blocked chains and domain sorts we rely on.
- Glossary: premise, conclusion, rule, instance.

## 2026-10-27 (M1 checks)
- Chain-length experiment over GO and UBERON: longest part_of chains are depth 10 and 12 and
  biologically correct; product belief falls to 0.35 and 0.28. Decision: RO-chain steps are logical
  and use `Opinion.weakest` (min belief, zero disbelief). Textbook derivations now score 0.80.
- 164 RO chains hand-checked by 8 Haiku agents and reviewed by Opus: 44 / 76 / 25 / 19 sound /
  caveat / suspicious / wrong. Seven chains are faithful imports of RO axioms that look wrong
  (rows 14, 16, 79, 87, 88, 89, 90 in `docs/ro-chains.md`); verified against ro.owl. 38 chains
  blocked by default via `scripts/ro/blocked_chains.tsv`; the importer asserts they still match.
- Measured re-annotation against the M1 schema (8 Haiku agents, 3,730 records): now 17.3 percent,
  with context 30 percent. The construct-name heuristic (62.6) over-counted 3.6x. Top remaining
  blockers: compound sentences, ungrounded entities, quantities. Relations used most: has_part 117,
  is_a 67, produces 32, located_in 28, has_input 25.
- Gilda trial on 2,803 (text, CURIE) pairs: 1,510 hits, 648 agree, 802 disagree of which 691 are
  namespace-only. Verdict: use as a GO/ChEBI checker. (`docs/gilda-trial.md`)
- Glossary written (`docs/glossary.md`). RO release pinned in the generated file (2026-09-04).

## 2026-10-27 (M1)
- Built relational claims: `Claim.rel` / `Claim.notRel` over RO relations, with RO's rdfs:domain
  and range checked by `decide`. RO imported from ro.owl as Lean data (642 relations, 164 chains,
  124 inverses, 45 transitive). Rules: `relChain` (chains, transitivity, is_a inheritance both
  ways), `relInv`, `notRelSub`, `notRelObj`, and `clash` for a positive vs a negated derivation.
- "The gonads produce steroid hormones" is a theorem: `inverse(occurs_in) ∘ has_output ⊑ produces`
  (RO:0003000) applied to "steroidogenesis occurs in gonad" and GO's has_output. Glycolysis in the
  cell, ascending colon in the large intestine, hepatocytes have nuclei, heterocysts lack nuclei
  all check; a text-mined "heterocyst has a nucleus" clashes with the inherited negation and
  loses (d = 0.64).
- Correction: RO has 164 property-chain axioms, not 336 (the earlier count doubled open/close tags).
- Finding: a two-step chain of a textbook sentence (0.8) and an ontology axiom (0.9) scores 0.72,
  below θ. Logical steps dilute like evidential ones. Open decision for M6.
- Re-bin estimate: expressible-now rises from 8.8 to 62.6 percent of textbook claims once RO
  relations are claims (by construct name, not re-annotation).
- Added evidence kinds `textbook` (0.8) and `ontologyAxiom` (0.9); PMID 0 marks non-paper evidence
  and is not deduplicated. Added kinds `component` (GO CC) and `taxon`.

## 2026-10-27
- Textbook milestone run: 4,695 claims from 7 OpenStax chapters. Entities ground at 93 percent;
  8.8 percent of claims fit the signed-effect schema, 21 percent with Context, 79 percent need
  structural constructors. 52 sentences derivable; 4 type-check today. 15 percent of structural
  claims are already ontology axioms. (`docs/textbook-milestone.md`)
- Decision: next core change is relational claims over RO, not more effect machinery.
- Finding: RO ships 336 property-chain axioms and 45 transitive properties; they are the
  structural derivation rules. Its CLIF annotations are sparse and unchecked.
- Notes written on subjective logic as pseudo-counts, canon bubbling up via `generalize`, ILP as the
  inverse of a Derivation, formal systems for conditioning. (`docs/notes-2026-10-27.md`)
- Case studies collected with decisions/gaps/limits per example. (`docs/case-studies.md`)
- Finding: linear clade-fraction coverage leaves transcription "unsupported" as a universal;
  bracketing preferred.

## 2026-10-26
- Chemiosmotic replay: cumulative fusion never reaches *established* because old refutations keep
  voting; supersession or rivals needed.
- Formalism survey: 11 papers in GO-CAM, INDRA, Biolink, BEL, nanopub, BioLean. Only nanopub+SEPIO
  holds argument structure; no formalism has dose, duration, age or strain; four of six merge mouse
  and human evidence silently. (`docs/formalisms/`)
- Context extension drafted (Context.lean, inContext, noEffect, gradient, hypothesis kind); builds
  in a scratch copy. (`docs/formalisms/biolean.md` §5)
- Explainer written for NotebookLM. (`docs/explainer.md`)

## 2026-10-23
- Project started. Related-work sweep (25 projects), framework choice (Lean 4 + subjective logic),
  core built, Ozempic demo: semaglutide reduces feeding established at b = 0.968; sitagliptin and
  nausea-mediation contested. (`docs/related-work.md`, `docs/design.md`)
- Decision: `decide +kernel` on ℚ for strength theorems; statements rendered from curated JSON,
  never hand-edited.
- Pipeline run on 22 abstracts: 5 refused by the safety classifier, 2 JSON failures, 18 Lean
  statements emitted.
