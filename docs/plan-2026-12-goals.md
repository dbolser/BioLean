# Plan for the three goals (December 2026)

Written 2026-12-11 by Fable 5.2, task S1 on the board (`TODO.md`). A plan, not a decision. Nothing
in the code changed. Dan decides at the points in section 5. The source survey (task S2,
[research/sources-2026-12.md](research/sources-2026-12.md)) finished while this was written; its
counts and its five pilot imports (I1 to I5) are folded in.

The goals (Dan, 2026-12-11):

| id | goal |
|---|---|
| G1 | Formalise 90 percent of A-level biology in Lean |
| G2 | Capture 90 percent of human immunology, with evidence, in a formal model |
| G3 | Model 10 diseases on the scale of Parkinson's to 90 percent coverage, plus 100 smaller diseases |

## Summary

- **Build one library, and count it three ways.** The goals overlap. A-level has an immunity topic
  and names diseases. Immune diseases count for G2 and G3. Each goal is a script that counts over
  the same library.
- **Import names and curated facts. Spend agents only on what no database holds:** the causal
  links from molecule to symptom, their signs, and checked quotes for and against each link.
- **The core hardly needs to grow.** The relations the goals need are already in our Relation
  Ontology import (checked today, section 1.4). A new relation is a row of data. Five core changes
  are worth doing; they are ranked in section 3.
- **Coverage is always: how much of a list that someone else wrote do we state in Lean.** Where a
  goal has several lists, the headline is the lowest one, so an easy list cannot hide a hard one.
- **"90 percent" is well defined for G1, and not for G2 or G3.** For G2 I propose five lists. For
  G3 I propose four checklists per disease. Both are stated in section 2 with their weak points.
- **The first two weeks do not reach 90 percent of anything.** They produce: every measure printed
  by a script, one working import or search line per goal, and the cost per covered unit. With
  those we can say how long 90 percent takes.
- **The biggest risk is not the logic.** It is that citations attached by others often do not say
  what they are attached to (25 of 62 in DisMech's Parkinson's file, program 12). Every source
  must earn trust on a sample before we count its evidence.

## Words used here

| word | meaning here |
|---|---|
| core | the Lean modules directly in `BioLean/`: claims, evidence, rules |
| statement | one claim with its evidence, as Lean checks it |
| outside list | a list of things to cover that we did not write (an exam specification, an ontology branch, a database release) |
| covered | the item on the list is stated in Lean and passes the goal's test (section 2) |
| link | "A causes B" between two steps of a disease or a response |
| sound quote | a quoted sentence that is in the cited paper, names both ends of the link, and gives the direction (program 12's test) |
| curated source | a database written by people from papers (Gene Ontology annotation, Reactome) |
| machine-written source | a database written by language models (DisMech) or by text mining (INDRA) |
| deep, code, bulk | the three model tiers in `TODO.md` rule 5 |

## 1. How to hold biology at this scale

### 1.1 Five layers

Each layer has a different source and a different kind of worker. The mistake to avoid is using
agents to type what a database already holds.

| layer | what it holds | where it comes from | who does it | how it is checked |
|---|---|---|---|---|
| 1. Names | terms, is_a, part_of | ontologies: GO, CL, UBERON, ChEBI, HP, MONDO, NCBITaxon, RO | a script (as today) | pinned release, Lean tests |
| 2. Curated facts | which gene does what, in which cell, where; which protein switches which on or off; which symptom goes with which disease | GO annotation, GO-CAM, Reactome, SIGNOR (11,976 direct human signed rows with a paper id, S2), Cell Ontology axioms, HPO disease annotations, gene-to-disease lists | importer scripts (code tier) | Lean types; a 100-row sample per source: does the cited paper say it? |
| 3. Causal links across scales | molecule to cell to tissue to symptom, with a sign | DisMech as a skeleton, Adverse Outcome Pathways, reviews; the exam specification for G1 | drafted by bulk agents, reviewed by a deep model | Lean types; two models must agree on the sign |
| 4. Evidence for and against | checked quotes on every link | PubMed search; INDRA for candidates | bulk agents: two searchers, one checker, a script that matches the quote to the abstract (program 12's method) | the script; a sample read by a person |
| 5. Reasoning | chains, rival accounts, verdicts | the core | Lean | the kernel |

Layers 1 and 2 are cheap and large. Layer 3 is the scarce one: nobody has it in a trustworthy
form. Layer 4 is where most agent hours go. Layer 5 exists.

### 1.2 What goes where

| stays in the Lean core | imported as data | needs hand or agent curation |
|---|---|---|
| the claim shapes, kinds and targets | ontology terms and is_a (the closure of terms we use) | splitting a specification row into atomic claims (G1) |
| opinions and their proved laws | Relation Ontology relations, chains, domains and ranges | the sign of each causal link |
| derivation rules | curated facts with their paper ids and evidence codes | context: which cell, which species, healthy or diseased |
| verdicts and rivalry | disease skeletons (steps and links, unsigned) | links that join scales (cell to tissue to symptom) |
| the weights table (swappable) | outside lists used as denominators | quotes for and against; rival accounts |

The core grows only when a probe shows a shape that many list items need and no relation can
carry. Otherwise the new thing is a relation or a table, which is data.

### 1.3 Rules that follow

1. **A fact a curated database holds is never typed by an agent.** Import it, with its paper ids.
2. **A machine-written source gives a skeleton, not evidence.** DisMech's steps and links are
   useful. Its quotes are not counted until checked.
3. **Every source earns trust on a sample.** 100 rows, two checkers: does the cited paper say the
   row? At 80 percent or more the source's citations count. Below that, each row needs its own
   checked quote. Program 10b's curated set scored 38 of 43; DisMech scored 25 of 62.
4. **A disease step is a signed change to a normal thing.** "Mitochondrial dysfunction" is a minus
   on mitochondrial respiration. "Neuron loss" is a minus on the number of that cell. Program 12
   did this and it worked. It removes most need for new "dysfunction" terms.
5. **A link is entered twice, cheap then dear.** First unsigned ("causally upstream of", which is
   transitive in the Relation Ontology), straight from the skeleton. Then signed, after curation.
   The unsigned graph compiles on day one and shows what is missing.
6. **Human and mouse never fuse silently.** This is already a type-level rule. Each imported fact
   keeps its species. The reports show how much human knowledge rests on other species.

### 1.4 New terms and relations: what would save work

I checked `BioLean/RO.lean` today. These are already imported, so a claim using them compiles now:

| need | relation already there |
|---|---|
| gene or exposure linked to a disease, no sign | "causes condition", "contributes to condition", "confers susceptibility to condition", "correlated with" |
| disease has a symptom | "has phenotype", "has symptom" |
| cell marker | "expresses", "has plasma membrane part" (and its negation by `notRel`) |
| cell lineage | "develops from" |
| what a cell or protein does | "capable of", "enables" |
| drug treats disease | "is substance that treats" |
| infection | "has host", "pathogen of", "transmitted by" |
| unsigned causal skeleton | "causally upstream of" (transitive) |

So **unsigned associations need no core change.** They are `Claim.rel` with a relation we hold.

What would still save work:

| gap | cost today | cheap fix |
|---|---|---|
| a step with no ontology term ("basal ganglia circuit dysfunction") | a local id, invented each time | one table of local terms: id, label, parent term, definition, and whether a request went upstream. A lint keeps ids unique |
| "number of cells" as a target | works only by accident: "amount of" accepts any kind (program 06 calls it a hole) | make it official for cell types, keep the lint for the rest |
| how often a symptom occurs | not stated | use the existing `some` and `most`; map HPO's frequency classes onto them |
| things with no kind: plant parts (PO), mouse phenotypes (MP), medical actions (MAXO), sequence features (SO), environments (ENVO) | 122 textbook claims blocked for this alone | map each ontology onto an existing kind where the sort fits (PO to anatomy, MP to phenotype, MAXO to process); add a kind only for sequence features and environments |
| Reactome's own entities (complexes, sets) | no ids we can ground | import Reactome through its GO-CAM export, if task G2.6 confirms it exists and is current (S2 did not look). One importer then serves GO-CAM and Reactome |

I found no case where a new relation of our own is needed. If a probe finds one, it goes in the
local table first.

### 1.5 The goals share work

| piece | G1 | G2 | G3 |
|---|---|---|---|
| A-level immunity topic | yes | yes | |
| diseases named in the A-level specification (G1.1 will list them) | yes | | small diseases |
| inborn errors of immunity (one gene, one broken step, one kind of infection) | | yes | small diseases |
| large diseases with an immune part (rheumatoid arthritis, multiple sclerosis, asthma, type 1 diabetes) | | yes | large diseases |
| cell biology in the A-level specification | yes | the floor G2 stands on | the floor G3 stands on |

This is why the disease lists in section 5 lean toward immune diseases and A-level diseases.

## 2. Measures

### 2.1 The shape common to all three

Coverage = covered items ÷ items on an outside list.

- The list is pinned (source, release, date) and saved under `data/`.
- A script decides "covered" from files in the repo. No judgment at report time.
- Quality checks that need a reader are done on samples and printed beside the coverage number.
- One script, `scripts/coverage/report.py` (task C5), prints all three and fills the "now" column
  of the Goals table.

### 2.2 G1: A-level biology

| | |
|---|---|
| unit | one content statement of the AQA 7402 specification, sections 3.1 to 3.8; one row of `data/alevel/spec.tsv` (task G1.1) |
| denominator | rows tagged "knowledge". Rows that are skills (practical work, maths skills, "evaluate") are tagged, counted and left out |
| covered | (a) every atomic claim written for the row compiles in the default build; and (b) a second model reads only the Lean claims, rendered in English, and judges that they say the whole row. Only "whole" counts; "part" is reported beside |
| script | `scripts/coverage/g1.py` (task G1.2; `docs/g1-judge.md`) |
| now | unknown until G1.1. The nearest number: 34 percent of the claims in 7 textbook chapters compile |

Where it is ill-defined, and what I propose:

- **"Formalise" could mean state or derive.** I propose state. Derivations are a bonus count.
  Deriving 90 percent of a syllabus is a different, much larger goal.
- **A row hides many facts.** "The structure of DNA" is one row and ten facts, and we choose the
  ten. So the number can be flattered by splitting coarsely. Three guards:
  1. the reading-back test above;
  2. **OCR A H420 as a check we never tune to.** Map its rows to our claims after the fact. If its
     coverage is more than 10 points below AQA's, our splitting is too generous;
  3. **mark schemes.** A marking point is the nearest thing to an official atomic fact. Take 200
     from past papers; count how many are stated or derivable. Not committed (copyright).
- **The textbook number will not carry over.** The 7 chapters were cells, energy, inheritance and
  body systems. A-level also has ecology, evolution, genetic crosses, plants and lab techniques.
  Expect those sections to start well below 34 percent (task G1.5 measures it).

Evidence for G1 is one item of kind "textbook" per claim. No literature search is needed.

### 2.3 G2: human immunology

No list of "all of immunology" exists. The field's own textbook is not open. So I propose five
outside lists, one per kind of thing, and **the headline is the lowest of the five**.

| layer | unit | outside list | size | covered when |
|---|---|---|---:|---|
| cells | an immune cell type | Cell Ontology terms under leukocyte (CL:0000738) | 575 | lineage, at least one marker and one function are stated, each with evidence |
| processes | an immune process | GO terms under immune system process (GO:0002376), by is_a and part_of | 673 | at least one human gene product or cell is stated as doing it, with evidence |
| genes | a human gene | human genes with an experimental GO annotation under GO:0002376 | to count (G2.1) | function, process and place are stated, with evidence |
| reactions | a curated reaction | Reactome "Immune System" (R-HSA-168256), release 98 | 1,917 in 225 pathways | the reaction is stated (inputs, outputs, enabler, place) and compiles, with its papers |
| failures | an inborn error of immunity | the IUIS classification | about 485 (from memory) | gene to broken step to immune symptom is stated as a chain, with evidence |

Sizes of the first, second and fourth rows were counted today (OLS4 and Reactome's service).

"With evidence" means: at least one paper id from a source that passed the sample test (rule 3
in 1.3), or one quote checked by our own search. The report also prints, per layer, the share of
statements whose evidence is from humans.

Why the lowest of five: importing GO annotations takes a day and would put a pooled number near
90 percent while the reactions and the failures are empty.

Weak points, stated:

- These lists measure names and curated reactions. They do not measure whether the model can
  answer a question. **A check outside the headline:** run the open immunology chapters (OpenStax
  Anatomy and Physiology, Microbiology, Biology 2e) through the textbook line and count the
  sentences that are stated or derivable from the model (task G2.10).
- Signals between cells (which cell secretes what, which cell answers) are the heart of the
  subject and sit poorly in all five lists. S2 found two partial sources. SIGNOR is curated and
  signed, but mostly about signalling inside a cell. ImmuneXpresso has 6,225 cell-to-cytokine rows,
  but they are text-mined and carry no paper ids, so it could serve as a list and never as
  evidence. Task G2.1 says whether a sixth list is worth adding.
- Left out on purpose: single epitopes (IEDB) and HLA alleles. They are records of instances,
  like sequences. Dan may disagree (section 5).
- Much of the evidence is from mice. Coverage counts a human statement as evidenced only if a
  human paper supports it, or a mouse paper plus a stated transfer step. Task G2.4 counts how
  many fall on each side before we commit to this.

### 2.4 G3: diseases

"90 percent of a disease" means nothing without lists. I propose four checklists per disease,
each from an outside source, and **a disease's coverage is the lowest of the four**.

| checklist | outside source | an item is covered when |
|---|---|---|
| symptoms | HPO annotations for the disease; those marked frequent or more, or all if no frequency is given. S2: 6,403 disease ids have rows that cite a paper | a derivation in Lean runs from a cause to the symptom |
| causal genes | a gene-to-disease validity list (GenCC or ClinGen, "definitive" or "strong") | the gene is joined to a step of the model by a derivation |
| treatments | drugs approved for the disease (ChEMBL or Open Targets) | the drug is joined to a step it acts on |
| steps | DisMech's steps for the disease, plus an Adverse Outcome Pathway's events where one exists | the step lies on a derivation from a cause to a symptom |

In every case **each link on the path must hold sound quotes from different papers: 2 for a large
disease, 1 for a small one.** This is Dan's "each link backed by a number of citations".

- G3's number is two counts: large diseases at 90 or more (target 10), small diseases at 90 or
  more (target 100).
- A small disease is one with a short story: one gene, one broken step, a few symptoms. About 15
  links. A large one is about 150 to 250 (my estimate: DisMech has 68 for Parkinson's before
  genes, drugs and missing symptoms).
- Printed beside, not part of the test: links by verdict, links with a sound quote against, share
  of human evidence.

Weak points, stated:

- **Coverage does not use chain verdicts.** Belief multiplies along a chain, so no chain of three
  links can be "established" (program 12, section 14). Dan kept that rule. Coverage therefore
  tests links, not chains.
- The lists are incomplete. HPO is thin for common diseases. DisMech is machine-written. Drug
  lists miss surgery and devices. A model at 90 percent can still be wrong.
- "Sound" is judged by agents. No person has checked a mark yet (section 5, decision 9).
- Now: Parkinson's has 12 statements. Its coverage on this measure is not computed (task G3.2).

### 2.5 Size of the job

Estimates, with their basis. They exist to size the work, not to promise.

| goal | units | statements | checked quotes |
|---|---|---|---|
| G1 | AQA rows: unknown until G1.1 | perhaps 10,000 (the 7 chapters gave 4,695) | none |
| G2 | 575 + 673 + genes + 1,917 + about 485 | tens of thousands, nearly all imported | samples only: about 100 per source |
| G3 | 10 × about 200 links, 100 × about 15 links: about 3,500 links | about 3,500 | at least 5,500 sound (2 per large link, 1 per small), from up to 35,000 proposed |

The G3 row uses program 12's rate: 121 proposed quotes gave 56 sound ones for 12 statements, so
about 10 proposed per link and about half of them sound. At two searchers and one checker per
link that is roughly 10,000 agent runs. It is a bulk job, and the choice of the cheap model
decides its cost (task G3.6).

## 3. Core changes the goals force, ranked

Ranked by how much of the three goals each one unlocks. The percentages we have are from the
textbook; the rest are my reading and are marked. The probes in section 4 replace my reading with
counts (task S3 re-ranks).

| rank | change | forced by | what it unlocks | cost | basis |
|---:|---|---|---|---|---|
| 1 | **Check statements in bulk.** Today every statement is Lean source compiled in the default build (about 2,100 textbook statements). At tens of thousands this may not hold. Either shard the generated files, or compile the core into a program that checks statements from a file. Published derivations stay kernel-checked | G2, G3; G1 at 10,000 claims | everything imported | 1 to 3 tasks | not measured: task C1 measures first |
| 2 | **One database record must not establish a claim.** Today a curated record weighs 8 and "established" needs 8, so each imported fact is established the moment it lands. Already named as the first job of milestone M6 | G2, G3 | every verdict on imported facts means something | 1 task (weights are swappable; no proof changes) | arithmetic: one item at 4/5 gives belief 4/5, the bar (`statement_established_iff`, `BioLean/Stress/Weights.lean`) |
| 3 | **Null results count against a claim.** "Tested and found nothing" cannot lower belief today. Failed trials and negative studies are common in disease papers. Proposal: for each agent and target, "raises", "lowers" and "no effect" are three rivals, using the `Rivalry` the core already has | G3 most, G2 | the "against" half of every link; what no other resource has | prototype 1 task; adoption is Dan's (open decision) | STATUS open decision; IPF round 2 |
| 4 | **Evidence across species and conditions.** `transport` moves only signed effects, only between sibling taxa. Most immunology and disease evidence is mouse or cell line, and most imported claims are relations. One rule over any context field, with the transfer judgment listed as an axiom (X5, X33, X50 are the same idea) | G2, G3 | whether a human claim with only mouse evidence counts at all | prototype 1 to 2 tasks | to count: task G2.4. Program 12: three of four upstream links are shown only outside the right cell |
| 5 | **Evidence codes as data.** A table from ECO and GO evidence codes to our 13 kinds, used by every importer; the code is kept on the item as provenance. The enum stays | G2, G3 | every importer; electronic annotations get low weight or are dropped | 1 task, no core type change | STATUS open decision (leaning ECO) |
| 6 | **More ontologies on existing kinds; two new kinds** (sequence feature, environment) | G1 most | 122 textbook claims blocked for this alone in round 2; all of plants and ecology | 1 task | `docs/textbook-lean-check.md` |
| 7 | **"About n" and equations between quantities.** 20 of 22 "about" numbers are stored as exact (program 08). A-level has named equations (cardiac output, Hardy-Weinberg, water potential) that no shape holds | G1 only | the quantity rows of the specification; my guess 3 to 6 percent of rows | prototype 2 tasks | program 08; G1.1 will count the rows |
| 8 | **A sign on loops** (X7): vicious circles in disease, positive feedback at A-level | G3, G1 | few items, but they are the ones a biologist looks for | 1 task | program 02b |
| 9 | **A union entity for "or"** (X30) | G1 | about 30 textbook claims | 1 task | program 08 |

Not on the list, on purpose:

- **Unsigned associations.** Already expressible (section 1.4).
- **How belief travels along a chain.** Decided 2026-12-09: keep the rule, print the read-outs.
- **Base rate per claim.** No goal needs it. Leave it open.
- **Attacks in the core.** They stay beside the core (program 11). G3's rival accounts can use
  the prototype.

Most of what blocks G1 is not core at all. In the textbook's 2,789 unexpressed claims the big
groups were: definitions only (472), ungrounded entities (448), process descriptions (382) and
compound sentences (377). Those are annotation work: split the sentence, find the term, write
the steps of a process as parts in order.

## 4. Tasks for the next two weeks

Each task is about an hour for one agent and ends in a pull request. "Needs" lists what must be
merged first. Tier: deep (Fable, Carbon, Astra), code (Opus, Sol), bulk (Sonnet first; Haiku,
Hydrogen or Terra only after a sample shows they match, as finding 11 in STATUS warns).

### Days 1 to 3: lists, measures, first importers

| id | task | needs | tier |
|---|---|---|---|
| I1 to I5 | S2's five pilot imports (SIGNOR, HPO with Mondo, GO annotation with CL, Reactome, GO-CAM): 25 rows or one pathway each, checked by hand. Each is the small first run of an importer below | | code |
| G1.1 | AQA and OCR A specifications as rows; baseline | | bulk, then code |
| G2.1 | The five G2 lists as pinned files with sizes; count the gene list; say if a sixth (signals) exists | | code |
| G3.1 | Disease lists (MONDO ids, DisMech file, size class) and the four checklists per large disease as files | decision 5 helps; I2 | code |
| C1 | Scale test: 10,000 and 100,000 made-up statements; time the build against a compiled checker; recommend one | | code |
| C2 | One database record must not establish a claim: lower the curated weight or need two papers; list every pinned result that moves | | code |
| C4 | Table from ECO and GO evidence codes to our kinds, with tests | | code |
| G2.2 | Import Cell Ontology immune cells: lineage, markers, functions; print the cells layer | | code |
| G3.3 | Any DisMech file to an unsigned skeleton in Lean; run on 20 disorders; report compile rate and how many steps need a local id | | code |

### Days 3 to 6: measures run, probes

| id | task | needs | tier |
|---|---|---|---|
| C5 | `scripts/coverage/report.py`: one report for G1, G2, G3; fills the Goals table | G1.2, G2.1, G3.2 | code |
| G1.2 | G1 coverage script and the reading-back judge; two judges on 50 rows; keep the cheaper if they agree on 45 | G1.1 | code, bulk |
| G1.3 | Tag every uncovered AQA row with its blocker (the 12 fixed ones); rank blockers by rows | G1.2 | bulk |
| G1.4 | One section end to end from the specification, not the textbook: 3.1 biological molecules. Report cost per row | G1.2 | bulk, deep review |
| G2.3 | Import human experimental GO annotations under GO:0002376; print processes and genes layers | C4, G2.1, I3 | code |
| G2.4 | Count evidence by species in those annotations and in Reactome's immune reactions | G2.1 | code |
| G2.6 | Probe: 100 random Reactome immune reactions marked stated, stated with loss, cannot be stated; choose the import route | I4 helps | deep |
| G3.2 | G3 coverage script; Parkinson's baseline on the four checklists | G3.1 | code |
| G3.4 | Signs and normal terms for Parkinson's 68 links by two models; report agreement; settle disagreements with a deep model | G3.3 | bulk, deep |
| G3.5 | The evidence search as one script: a link in; searchers, checker, quote match; marks and Lean evidence out | | code |
| C3 | Null results: 30 sourced cases and a prototype of the three-rival rule beside the core | | deep |

### Days 6 to 10: sources earn trust, the lines run

| id | task | needs | tier |
|---|---|---|---|
| G2.5 | GO-CAM importer; run on the 213 human immune models (S2's count); compile | C4, I5 | code |
| G2.7 | Does the cited paper say it? 100 rows each from GO annotation and Reactome; two checkers; a deep model re-reads 20 | G2.3, G2.6 | bulk, deep |
| G2.8 | Reactome importer by the chosen route; print the reactions layer | G2.6, C1, I4 | code |
| G2.9 | IUIS table as rows: gene, broken step, immune symptom; print the failures layer | G2.1 | code, bulk |
| G3.6 | Cheap-model check: rerun 20 Parkinson's links that have marks with Sonnet, Haiku and one other; agreement and cost per sound quote | G3.5 | bulk |
| G3.7 | Parkinson's: the other 56 DisMech links through the search, in three batches (a, b, c) | G3.4, G3.6 | bulk |
| G3.8 | Parkinson's genes and treatments joined to the model | G3.2 | deep draft, bulk evidence |
| G1.5 | Hard-topic probe: 40 rows from genetics, populations and ecosystems marked stated, with loss, cannot be stated | G1.2 | deep |
| G1.6 | OCR A as the untuned check: map rows to claims; report the gap to AQA | G1.4 | bulk |
| C6 | More ontologies on existing kinds; the local-term table and its lint | G3.3 | code |

### Days 10 to 14: widen, then re-plan

| id | task | needs | tier |
|---|---|---|---|
| G1.7 | Mark-scheme check on 200 marking points (not committed) | G1.4 | bulk, deep sample |
| G1.8 | Equations and "about" numbers: list them from the specification; prototype beside the core | G1.3 | deep |
| G1.9 | Remaining AQA sections 3.2 to 3.8, one task each (a to g), by G1.4's recipe | G1.4, C6 | bulk |
| G2.10 | Open immunology chapters through the textbook line; share stated or derivable from the model | G2.3, G2.8 | bulk |
| G3.9 | Ten inborn errors of immunity end to end: row, chain, evidence, coverage. Cost per small disease | G2.9, G3.6 | bulk |
| G3.10 | Second large disease, rheumatoid arthritis: skeleton, checklists, baseline | G3.3, G3.2 | code, bulk |
| C7 | Evidence across species and conditions: prototype one rule, using G2.4's counts | G2.4 | deep |
| S3 | Re-rank section 3 from the probes; update this plan and the board; estimate time to 90 for each goal | all probes | deep |

### What we will know after two weeks

| question | answered by |
|---|---|
| What is each goal's number today? | C5 |
| What does one covered unit cost, per goal? | G1.4, G2.8, G3.7, G3.9 |
| Can cheap models do the bulk work? | G1.2, G3.4, G3.6 |
| Which sources can be trusted for citations? | G2.7 |
| Does Lean hold the volume? | C1 |
| Which core changes are really needed? | C3, C7, G1.5, G1.8, G2.6, then S3 |

## 5. Decisions for Dan

Each has my recommendation. None blocks the first three days except 5.

| # | decision | my recommendation |
|---:|---|---|
| 1 | G1: which specification is the 90 percent list | AQA 7402. OCR A is the check we never tune to |
| 2 | G1: does "formalise" mean state or derive | State, judged whole by reading back. Count derivations beside it |
| 3 | G1: commit the boards' text? | No. Commit ids and our own short paraphrase, as with the OpenStax text |
| 4 | G2: one list or five | Five, headline the lowest. Leave out single epitopes and HLA alleles |
| 5 | G3: the ten large diseases | Parkinson's, Alzheimer's, type 2 diabetes, type 1 diabetes, rheumatoid arthritis, multiple sclerosis, asthma, coronary artery disease, tuberculosis, colorectal cancer. Five have a strong immune part; several are in the A-level specification. The 100 small: about 50 inborn errors of immunity, the A-level diseases, and the rest single-gene diseases with a DisMech file |
| 6 | G3: how many sound quotes per link | 2 from different papers for large diseases, 1 for small |
| 7 | Null results (open in STATUS) | The three-rival rule, after C3's prototype and its 30 cases |
| 8 | Evidence kinds as ECO (open in STATUS) | Keep the 13 kinds. Store the ECO code on the item. Weights come from a table |
| 9 | A person checks the agents' marks | Dan, or a specialist, rates 50 marks once per line before a bulk run. About an hour each |

## 6. Limits

- **Checked today:** the GO and Cell Ontology counts (OLS4; S2 counted the same 552 strict and 575),
  Reactome's immune counts (release 98), the relations in `BioLean/RO.lean`, and DisMech's 4,621
  disorder files (S2 counted the same). By file name, DisMech has nine of the ten diseases in
  decision 5. For tuberculosis I saw only files for single organs; task G3.1 settles it.
- **From memory, not checked:** the IUIS count, AQA's section numbers, that Reactome publishes a
  GO-CAM export, and the gene-to-disease lists (GenCC, ClinGen). S2 did not cover these. Tasks
  G2.1, G2.6 and G3.1 confirm them before anything is built on them.
- **Not measured:** build time at scale, any G1 number, any G3 coverage number. The ranking in
  section 3 is a reading until the probes run.
- **Agent hours are estimates** from one disease chain (program 12). They could be off by a
  factor of two either way.
- A task list for two weeks assumes several agents at once. With one agent it is about six weeks.
- Coverage is not truth. A model can state 90 percent of a list and be wrong about how the items
  join. The verdicts, the quotes against, and the person's sample are what speak to that.
