# Program 12: a disease from cell biology to symptoms (Parkinson's)

Written 2026-11-19; reviewed and corrected the same day (section 9). A program of work, not a
decision. **No experiment is run yet.** Two things were run: a count of DisMech's file (section
2.1) and a few INDRA queries (section 5). The rest is the survey, the design and the plan. Nothing
in the core changed. Dan decides at the points in section 8.

Dan's idea (2026-11-19): from everything known about Parkinson's, build a model of how the disease
starts and progresses, from cell biology to symptoms. High level first, then deeper and deeper,
like an exploration map. Each link backed by a number of citations.

Dan's chain, as he gave it: metabolic stress on dopaminergic neurons in the substantia nigra,
mitochondrial maintenance failure, vesicle mistrafficking, impaired protein degradation, protein
misaggregation, immune response, cell death, loss of motor coordination, tremor.

## Summary

- **Someone has very nearly done it.** DisMech (Monarch Initiative, begun December 2025) has a
  Parkinson's file: 37 steps and 68 cause-to-effect links, from alpha-synuclein and mitochondria to
  resting tremor, with four accounts of how the disease starts side by side (not strict rivals:
  two may be patient subtypes). It is written by language-model agents with human review and calls
  itself pre-alpha.
- **Its links are thinly sourced.** I counted the file myself: 62 quoted evidence items sit on the
  68 links, from 36 papers; 23 links have none; one item on a link says "refute". The link to
  resting tremor rests on one quote, a methods sentence that lists the signs of parkinsonism.
  (The file holds 451 evidence items in all: 62 on the links, 97 on the steps themselves, the
  other 292 on genes, exposures, symptoms, treatments and the rest.)
- **Dan's chain is not a path in DisMech.** Mitochondria to vesicles has no link there. The first
  and third links exist with no quote. From protein degradation onward every link is there with 1
  to 3 quotes.
- **Two hand-built relatives** (reported by a checking agent; I did not open them). Adverse Outcome
  Pathway 3 (OECD) is almost Dan's chain, with an expert grade on each link, for toxicants only.
  The Parkinson's Disease Map (Luxembourg) is the exploration map: an overview that opens into 39
  sub-maps, 1,587 papers, stops at the cell.
- **What we did not find anywhere** (four searches, four checkers): a count of supporting and
  refuting papers on every link; a coarse link that opens into a finer chain; machine-checked
  reasoning over the rival accounts.
- **Today's core should be able to state most single links, and cannot join them with a sign.**
  Read from the code; a reviewer compiled two scratch tests that agree. There is no rule that
  chains through a process or a symptom, and no drill-down.
- **INDRA is reachable from this box with no credentials.** Molecular links are rich (PRKN
  activates mitophagy: 3,246 evidence items, all from one reading system). High-level links are
  thin and the direction is noisy (Parkinson's activates tremor 61, inhibits tremor 17).
- **The plan.** Use DisMech's Parkinson's file as the list of steps and links to start from. Put
  INDRA counts on each link, if INDRA has names for the steps: three step names gave 0, and
  settling that is experiment E2's first job. Run program 11's attacks on the four accounts. Do
  not build the chain from INDRA alone.
- **What matters now.** The first choice is the missing chaining rule (section 8, choice 1).
  Without it the library is separate statements, not a chain.

Files so far:
- `data/stress/12/dismech/Parkinsons_Disease.yaml`: the DisMech file, pinned (commit and licence
  in `data/stress/12/README.md`).
- `scripts/stress/dismech_count.py`: counts the pinned file. Output in `data/stress/12/dismech_counts.tsv`.
- `data/stress/12/indra_agent_counts.tsv`: INDRA statement and evidence totals for five agents.

## Words used here

| word | meaning here |
|---|---|
| core | the modules directly in `BioLean/`: claims, evidence, derivation rules |
| step | one event in the disease: "mitochondrial dysfunction", "dopaminergic neuron loss" |
| link | "step A causes step B" |
| sign | whether A raises or lowers B |
| chain | links joined end to end, from cell biology to a symptom |
| loop | steps that lead back to themselves by following links |
| symptom | what the patient has; DisMech's word is phenotype |
| account | one proposed story of how the disease starts (DisMech: "mechanistic hypothesis") |
| drill-down | a coarse link that can be opened into a finer chain proving the same thing |
| evidence item | DisMech: one quoted sentence from one paper. INDRA: one extraction by one reading system, or one database entry; the same sentence read by two systems counts twice |
| INDRA | Harvard's system that reads papers into causal statements, with an evidence count and a belief score each |
| agent | INDRA's word for the thing a statement is about |
| belief | INDRA's estimate, 0 to 1, that the statement was read correctly. It is not a score for the biology |
| CoGEx | INDRA's public query service, `discovery.indra.bio` |
| AOP | Adverse Outcome Pathway: toxicology's format for a chain from a molecular event to harm |
| RO, GO, HP | the Relation Ontology, Gene Ontology and Human Phenotype Ontology |
| `both` | the core's rule that fuses two independent derivations of the same claim |
| attack | program 11: one statement that counts against another |

## 1. The question

1. Has anyone built a sourced causal model of a disease from cell biology to symptoms?
2. Can today's core state such a model, join its links, and weigh its rival accounts?
3. Does INDRA give a usable paper count for each link?
4. What would a drill-down be in BioLean?

## 2. What exists

Marked **read** where I opened the source myself on 2026-11-19; **checker** where a second agent
opened the source and corrected a first agent's report, and I did not.

| resource | what it has | built | reaches symptoms | per-link evidence | rivals | drill-down | checked |
|---|---|---|---|---|---|---|---|
| DisMech, Parkinson's file | 37 steps, 68 links, 4 accounts | language-model agents, human review | yes: 14 links end at a symptom | 0 to 3 quotes; 23 links none | yes, 4 named | no | read |
| Adverse Outcome Pathway 3 | 7 events, 8 links, complex I inhibition to motor deficits | by hand, OECD endorsed | yes, "parkinsonian motor deficits" | expert grade High, Moderate or Low | no | one step, by hand (WikiPathways WP4945) | checker |
| Parkinson's Disease Map | overview plus 39 sub-maps; 1,587 papers; release Nov 2025 | by hand | no, stops at the cell | PubMed ids, no weight | no | yes, two levels | checker |
| Boolean models from that map (Hemedan 2023) | 7 sub-maps made executable, 54 to 391 nodes | automatic conversion | no | none | no | no | checker |
| INDRA, EMMAA, CoGEx | evidence count and belief per statement | automatic reading | no Parkinson's model found | yes, counts | no | no | read (CoGEx) |
| NeuroMMSig (Fraunhofer) | hand-curated causal statements for Parkinson's, grouped by mechanism | by hand | not confirmed | citation and quote | no | no | checker |
| MecCog (2018; agent challenge 2026) | mechanism schemas by level; rival Alzheimer's hypotheses with quotes | by hand; agents in 2026 | to disease | quotes | yes (Alzheimer's) | no | checker |
| GO-CAM | typed causal models with evidence; two cover PINK1 and PRKN mitophagy | by hand | no | yes | no | no | checker |
| Argudas; Hunter and Williams | formal attack and defeat over conflicting biomedical evidence | by hand | n/a | n/a | single facts only | no | checker |
| Proof assistants (Coq, HOL Light) | machine-checked proofs on small pathways; none in Lean | by hand | no | none | no | no | checker |

About 20 more were checked and are further away (KEGG, Reactome, WikiPathways, AlzPathway, SPOKE,
Hetionet, PrimeKG, PD-KG, NeuroKG, QSP models, PDON, SemMedDB). SemMedDB is worth a note: it has
text-mined "causes" statements between any medical concepts, so a paper count for cell-to-symptom
links could be computed from it. Nobody appears to have done so for Parkinson's.

### 2.1 DisMech's Parkinson's file, counted

Every row is printed by `scripts/stress/dismech_count.py` on the pinned file. A reviewer
re-counted independently and agreed.

| | count |
|---|---:|
| steps | 37 (one is a drug effect, not a disease step; it has no links) |
| links | 68 (54 to another step, 14 to a symptom) |
| links with no evidence | 23 |
| evidence items on links | 62 (61 support, 1 refute), from 36 papers; 55 distinct quotes |
| evidence items on steps | 97 |
| evidence items in the whole file | 451 (438 support, 13 refute), from 171 references |
| steps that sit on a loop | 10, all on one loop of 14 links, through the gut |
| links on a route to resting tremor | 46 |
| steps with a level tag | 17 |
| links with no account tag | 57 |

The one loop hangs on two links from striatal dopamine deficiency to the gut. The vicious circles
a textbook draws (mitochondria and oxidative stress; cell death and inflammation) are one-way in
this file.

The four accounts:

| account | status in DisMech | evidence on the account | links tagged with it |
|---|---|---|---:|
| alpha-synuclein and dopaminergic degeneration | canonical | 1 support | 0 |
| body-first (starts in the gut) | alternative | 10 support, 1 refute | 8 |
| brain-first (starts centrally) | alternative | 9 support, 1 refute | 1 |
| synaptic vesicle endocytosis | emerging | 2 support | 2 |

The canonical account is the least argued for: it is assumed, and the 57 untagged links appear to
be it by default. Body-first and brain-first may be subtypes of patients, not competing truths.

### 2.2 Dan's chain against the three nearest

| Dan's step | DisMech step | AOP 3 event | Disease Map sub-map |
|---|---|---|---|
| metabolic stress on nigral dopaminergic neurons | oxidative stress; calcium dysregulation | (complex I inhibition) | Mitochondrial and ROS metabolism |
| mitochondrial maintenance failure | mitochondrial dysfunction | mitochondrial dysfunction | Mitophagy |
| vesicle mistrafficking | synaptic dysfunction; LRRK2 GTPase domain dysregulation | none | Endocytic vesicles |
| impaired protein degradation | autophagy-lysosome pathway dysfunction; endoplasmic reticulum stress | impaired proteostasis | Ubiquitin proteasome system; Autophagy |
| protein misaggregation | alpha-synuclein aggregation | inside the impaired proteostasis event | Lewy body formation |
| immune response | neuroinflammation; reactive astrogliosis | neuroinflammation (a loop) | Neuroinflammation |
| cell death | dopaminergic neuron loss | degeneration of nigrostriatal neurons | Cell death |
| loss of motor coordination (in Parkinson's terms: slowness, rigidity, poor balance) | causes: striatal dopamine deficiency; basal ganglia circuit dysfunction. Symptoms: bradykinesia, rigidity, postural instability | parkinsonian motor deficits | Signalling in striatal neurons |
| tremor | resting tremor (a symptom beside those in the row above, not a later step; DisMech marks the link "unknown") | in the text of "motor deficits" | none |

Dan's chain, link by link, in DisMech:

| link | in DisMech | quotes |
|---|---|---:|
| stress to mitochondrial failure | oxidative stress to mitochondrial dysfunction | 0 |
| mitochondrial failure to vesicle mistrafficking | **no link**: nothing leads into synaptic dysfunction or LRRK2 | n/a |
| vesicle mistrafficking to impaired degradation | LRRK2 to autophagy-lysosome dysfunction | 0 |
| impaired degradation to aggregation | autophagy-lysosome dysfunction to alpha-synuclein aggregation | 1 |
| aggregation to immune response | alpha-synuclein aggregation to neuroinflammation | 1 |
| immune response to cell death | neuroinflammation to dopaminergic neuron loss | 3 |
| cell death to motor signs | through striatal dopamine deficiency and basal ganglia circuit dysfunction | 1 each |
| to tremor | basal ganglia circuit dysfunction to resting tremor | 1 |

So the first three links must be hand-written and hand-sourced. No source orders the steps the
way Dan's sentence does: each has a web. Tremor is the weakest end point: it follows dopamine loss
less closely than slowness and rigidity do. Bradykinesia would be a safer end of the chain.

## 3. The options

| | option | for | against |
|---|---|---|---|
| A | Build the chain from INDRA alone | automatic; counts for free | high-level links are thin and the direction is noisy (section 5); a query for "mitochondrial dysfunction" by name gave 0, which may be a naming miss |
| B | Hand-write the chain, as the GLP1 library was | best quality | 3 to 4 times GLP1's work; rivals we wrote ourselves are weaker test material than rivals written by others |
| **C** | **DisMech's steps and links, INDRA counts on each link, program 11 attacks on the accounts** | accounts and links written by others; counts and reasoning are what DisMech lacks | DisMech is pre-alpha and machine-written: every quote must be re-checked; three of Dan's links still need B |
| D | Do nothing; cite DisMech | free | BioLean learns nothing about chains, levels or loops |

I recommend C. It keeps BioLean out of a content race it would lose, and aims it at the three
things we did not find anywhere.

## 4. What today's core can and cannot do

Read from the code on 2026-11-19. A reviewer compiled two scratch files against the built core
for the two chaining rows; the rest is not tested.

| need | today | where |
|---|---|---|
| state one link, such as "mitochondrial dysfunction lowers protein degradation" | yes: an `effect` with a process or phenotype target | `BioLean/Claim.lean:49-60` (targets), `:114` (`effect`) |
| say where: dopaminergic neuron, substantia nigra | yes: context on the entity | `BioLean/Context.lean:30-40, 94-103` |
| join two signed process-to-process links | **no**: the two chaining rules go through `.activity` (a protein or GO molecular function) or `.amount` only. (`.amount` is not restricted by kind, so "amount of" a process would typecheck; program 06 calls that a hole. Not to be used in E3 or E4.) | `BioLean/Derivation.lean:34-46` |
| join links without the sign | yes: RO "causally upstream of" is transitive and the code puts no domain or range on it. Catch: RO itself restricts it to processes; BioLean's import does not inherit that, so a symptom at the end is accepted by the code but is outside RO's typing | `BioLean/RO.lean:813`, `:1279-1281`; `BioLean/Derivation.lean:54-58` |
| "failure of" a process | only as a minus sign on the normal process, or an HP "abnormality" term | |
| a circuit | no kind for it; it is just anatomy | `BioLean/Ontology.lean:15-27` |
| "X causes Parkinson's" as a signed effect | no: `Target` has no disease case | `STATUS.md:124` |
| a loop that makes things worse | no: `homeostasis` has no sign | extension X7, `docs/formal-system.md:242` |
| drill-down | only by fusing a stated coarse link with a finer derivation of the same claim (`both`), as GLP1 does | `BioLean/Lib/GLP1.lean` |
| "this effect runs via m", tied to the two finer effects | stated (`mediatedBy`), but no rule connects it | extension X46, `docs/formal-system.md:281` |
| rival accounts and attacks | prototype only | program 11 |

Which open programs bite, hardest first: import errors (10b), loops (02b), rivals and attacks
(03, 11), context from toxin-model mouse to human patient (10b), "some patients" against "all" (01).

## 5. INDRA, probed

CoGEx answered in 2 to 6 seconds with no credentials. The older INDRA DB service timed out.

```
curl -s -A curl -H 'Content-Type: application/json' \
  -d '{"agent":"SNCA","limit":50000,"evidence_limit":1,"return_source_counts":true}' \
  https://discovery.indra.bio/api/get_statements
```

| agent | statements | evidence items |
|---|---:|---:|
| SNCA | 6,213 | 20,004 |
| LRRK2 | 4,165 | 16,336 |
| PINK1 | 5,401 | 26,116 |
| PRKN | 9,297 | 38,851 |
| "Parkinson Disease" (by name) | 11,742 | 45,726 |

Single statements, evidence items and INDRA's belief:

| statement | evidence items | belief |
|---|---:|---:|
| PRKN activates autophagy of mitochondrion | 3,246 | 0.62 |
| PRKN inhibits autophagy of mitochondrion | 301 | 0.58 |
| PINK1 phosphorylates PRKN (no site given) | 1,163 | 0.91 |
| PINK1 phosphorylates PRKN on Ser65 | 425 | 0.91 |
| SNCA activates cell death | 137 | 0.59 |
| SNCA inhibits autophagy | 98 | 0.67 |
| SNCA activates autophagy | 48 | 0.49 |
| LRRK2 inhibits transport | 24 | 0.67 |
| LRRK2 inhibits vesicle-mediated transport | 6 | 0.51 |
| PRKN activates Parkinson Disease | 357 | 0.71 |
| PRKN inhibits Parkinson Disease | 104 | 0.71 |
| Parkinson Disease activates Tremor | 61 | 0.57 |
| Parkinson Disease inhibits Tremor | 17 | 0.49 |

Each row is the largest statement with those names. Smaller variants (mutated or modified forms
of the agent) exist and are not added in: a second "PRKN activates Parkinson Disease" has 70 items.

What this shows:
- An evidence item is not a paper (see the words table). Papers per link must be counted
  separately; this query cannot give them.
- Opposite directions sit side by side at similar belief. Loss of PRKN causes disease, so "PRKN
  activates Parkinson's" (357 items) looks like a reading error, not a rival view: the one example
  sentence returned says "Recessive mutations in PINK1 and PARKIN can cause PD", and the reader
  dropped "mutations in". The other 356 were not read.
- One subject, verb and object is split over several statements, so a count per link is a sum.
- Queries by identifier failed (MeSH D010300 gave 0 statements); queries by name worked.
- "Mitochondrial dysfunction", "neuroinflammation" and "protein aggregation" as agent names gave
  0. That may be a naming miss. It decides whether E2 works.

## 6. Experiments, in order

None run. Each ends in a table under `data/stress/12/`. The exit test is fixed here, before running.

DisMech links carry no sign. E2, E3, E4(b) and E7 need one, assigned by hand from the step names
and written to `data/stress/12/` before any of them runs.

| | experiment | answers | exit test | size |
|---|---|---|---|---|
| E1 | Check every quote on DisMech's links against the paper (abstract, or full text where the quote is not in the abstract; a reviewer found at least 17 are not). Mark three things: right paper, says this link, right direction. A quote is sound if all three hold | Are the 45 sourced links sound? | at least 55 of 62 sound (program 10b's curated set, judged by title, had 38 of 43). The 23 links with no quote are not tested; they are listed as unsourced | 62 items, 55 distinct quotes, 45 links |
| E2 | First find INDRA's name for each of the 37 steps. Then for each link sum, over all INDRA statements with that subject, sign and object, the supporting and opposing evidence items and distinct papers. Read a sample of 10 sentences per link | Is an INDRA count on a high-level link meaningful? | stop if fewer than half the steps have a name. Meaningful if at least 7 in 10 sampled sentences say the link, in the right direction | 68 links |
| E3 | State all 68 links in Lean on today's core. Mark each: stated; stated with loss (say what was lost: sign, place, circuit); cannot be stated | What the core cannot say | a count of each mark, and the list of what was lost | 68 cases |
| E4 | Derive Dan's chain end to end: (a) unsigned, with "causally upstream of"; (b) signed, with a prototype rule that chains through a process | Choice 1 | (a) passes if the chain derives. (b) passes if it derives and flipping one sign flips the result | 8 links: 5 from DisMech, 3 hand-written first |
| E5 | Drill-down: take two coarse links (mitochondrial dysfunction to neuron loss, 1 quote; LRRK2 to autophagy-lysosome dysfunction, no quote). Write the finer chain for each from the Disease Map sub-map and check its papers by hand. Derive the coarse claim from the finer chain with E4's rule, then fuse it with the stated coarse link using `both` | What a drill-down costs | belief in the fused link is no lower than in the coarse link alone | 2 links |
| E6 | Enter the four accounts in program 11's prototype with the 24 evidence items DisMech puts on them (22 support, 2 refute); the 2 refutes go in as attacks. Body-first and brain-first are entered twice: as rivals, and as not rivals | Do the attacks give a biologist's verdict on accounts somebody else wrote? | before running, Dan writes down the verdict he expects for each account (established, contested, unsupported or refuted). That is the ground truth, not DisMech's labels | 4 accounts, 2 attacks |
| E7 | Run the 14 links of DisMech's one loop, with signs, through program 02b's prototype, using E4(b)'s rule | Does going once round the loop give a wrong claim, as it did for glucose? | wrong means: a step is derived to lower itself | 14 links |

Order: E1 first; if it fails, C falls back to B. E3 needs E1. E4 needs E1 and the three
hand-written links. E5 and E7 need E4. E6 needs program 11 committed.

E6 is small: 2 attacks, and the canonical account has 1 item so it can only come out unsupported.
It is a smoke test. The file's other 11 "refute" items (1 on a link, 1 on a step, the rest on
exposures, treatments and discussions) would have to be mapped to an account by hand to make it more.

A first library on Dan's chain with drill-down on four or five links, my estimate: about 35 to 45
statements and 200 to 250 checked citations. That is 3 to 4 times GLP1 (12 statements, 66 citations).

## 7. Limits

- No experiment is run. Section 4 is a reading of the code, section 6 is a plan. Only the counts
  in 2.1 and 5 were run.
- DisMech changes daily. The pinned file is one day's copy. Its own site warns that its checks
  guarantee that quotes are real, not that the science is right.
- The survey was done by agents in one afternoon. Rows marked "checker" I did not open myself.
- "Did not find" means four searches and four checkers did not find it.
- One disease. Parkinson's was chosen because Dan named it and the three nearest resources cover it.
- Dan's chain is one ordering. The field does not agree on an ordering; that is the point of the rivals.
- The unsigned chain works only because BioLean's RO import does not inherit domains (section 4).

## 8. Open choices for Dan

1. **Chaining through a process or symptom.** (a) Unsigned only: use "causally upstream of"; no
   core change; the chain says "leads to" and nothing about direction; and a symptom at the end
   is outside RO's own typing. (b) A signed rule through a process; a core change; and "less A
   gives less B" must be said somehow. I lean to (a) first, and (b) as a prototype in E4.
2. **Where the steps and links come from.** DisMech (option C), or hand-written (B). I lean to C
   if E1 passes.
3. **Which links.** All 68, or only those that lead to a motor symptom. That is 46 of the 68, so
   it saves little. A real cut is the 8 links of Dan's chain. I lean to all 68 for E1 to E3, and
   Dan's chain for E4 and E5.
4. **Where the chain ends.** Tremor, as Dan said, or bradykinesia, which is better sourced and
   follows dopamine loss more closely. I lean to both, since they leave the same step.
5. **What a "citation count" is.** Distinct papers, or evidence items; INDRA's raw number, or only
   quotes we have checked. I lean to: show INDRA's distinct papers on the map, and let only
   checked quotes count toward belief.
6. **Is this a library or a stress set.** `BioLean/Lib/` (kept, extended) or `BioLean/Stress/`
   (run once). I lean to a stress set first.

What would change the plan: E1 failing (then B); fewer than half the steps named in INDRA (then
counts come from SemMedDB or from our own reading); DisMech changing its file format.

## 9. What the review changed

Three reviewers read the first draft on 2026-11-19: one on the code claims, one on the data, one
as a reader. Changed:

- "Most evidence is on treatments, genes and symptoms" was wrong; the breakdown is now counted.
- "Parkinson's is mostly loops" was wrong: DisMech's file has one loop, through the gut.
- Dan's chain is not a path in DisMech; the link-by-link table in 2.2 is new.
- E5 named a link that does not exist. E6 double-counted refuting items and had no ground truth.
  E7 could not run without E4's rule. Every experiment now has an exit test.
- "About 20 links on the route to motor symptoms" was wrong: 46.
- The unsigned chain's catch (RO restricts the relation to processes) was missing.
- "PINK1 phosphorylates PRKN, 425" was the Ser65 statement only.
- "Loss of motor coordination" and tremor: reworded in Parkinson's terms; tremor is a sibling of
  the other motor signs, not a later step.
- Code line references corrected. The count script now prints every number in 2.1.

## 10. References

Opened by me on 2026-11-19:
- DisMech, Disorder Mechanisms Knowledge Base. https://github.com/monarch-initiative/dismech
  (created 2025-12-04; BSD-3-Clause). Parkinson's file at commit `d71d777`.
  Site: https://dismech.monarchinitiative.org/
- INDRA CoGEx. https://discovery.indra.bio/ ; code https://github.com/gyorilab/indra_cogex

Opened by a checker, not by me:
- Adverse Outcome Pathway 3. https://aopwiki.org/aops/3 ; Terron et al., Arch Toxicol 2018, 92:41-82,
  doi 10.1007/s00204-017-2133-4
- Parkinson's Disease Map. https://pdmap.pages.uni.lu/ ; Fujita et al., Mol Neurobiol 2014,
  49:88-102, doi 10.1007/s12035-013-8489-4
- Hemedan et al., Front Bioinform 2023, doi 10.3389/fbinf.2023.1189723
- Bachman, Gyori, Sorger, Mol Syst Biol 2023 (INDRA at scale), PMC10167483
- NeuroMMSig: Domingo-Fernandez et al., Bioinformatics 2017, 33:3679-3681, doi 10.1093/bioinformatics/btx399
- MecCog: Darden, Kundu, Pal, Moult, PLoS Comput Biol 2018, doi 10.1371/journal.pcbi.1006540
- GO-CAM: Thomas et al., Nat Genet 2019, 51:1429-1433, doi 10.1038/s41588-019-0500-1
- Argudas: McLeod, Ferguson, Burger, doi 10.1186/1471-2105-13-s1-s8

## 11. Unverified

- Every row marked "checker" in section 2.
- That EMMAA has no Parkinson's model: its model list page would not load for the checker.
- DisMech's size as a whole. Its site said 1,298 disorders and over 21,000 papers (seen by a
  checker); a reviewer counted 4,121 disorder files in the repo at the pinned commit. The two do
  not match and I checked neither.
- The Disease Map's 39 sub-maps and 1,587 papers are from its server's API, seen by a checker.
- Section 4, apart from the two chaining rows a reviewer compiled.
- The 13 single-statement rows in section 5 were read off live responses that were not saved. A
  reviewer re-ran the PRKN and Parkinson's rows and they matched.
- Whether the zero results for "mitochondrial dysfunction" in INDRA are a naming miss.

## 12. E1 result (2026-12-09)

**E1 fails its exit test: 25 of 62 quotes are sound; the bar was 55.**

Marks are in `data/stress/12/e1/marks.tsv`. Each paper was read by two agent checkers working
alone; a third settled the 2 items where they disagreed. No person has checked the marks.

| | quotes |
|---|---|
| quote is in the cited paper (46 in the abstract, 16 in the full text) | 62 of 62 |
| says the link, in the right direction (sound) | 25 |
| says something nearby, in the right direction | 31 |
| says something nearby, and the paper's own order runs the other way | 2 |
| does not say the link at all | 4 |

The one REFUTE item is among the 31: a missing correlation in 18 patients, which speaks only
weakly against its link.

By link: 21 of the 45 sourced links have at least one sound quote; 24 have none. With the 23
links that have no quote, 47 of the 68 links have no sound quote.

What "nearby" means, from the reasons column:
- one end of the link is missing from the quote (for example the quote shows mitochondrial
  defects but never names PGC-1alpha);
- the quote is about Parkinson's as a whole, not the target step ("plays a central role in the
  pathobiology");
- the quote reports an association or a time order where the link claims a cause;
- the cause in the quote is one step upstream of the link's source.

The four that do not say the link are one methods sentence listing the cardinal signs, cited for
basal ganglia dysfunction causing tremor, bradykinesia, rigidity and postural instability. So the
links from circuit dysfunction to the motor signs, the end of Dan's chain, have no sound quote.
The two links before them (neuron loss to dopamine deficiency to circuit dysfunction) are sound.

Reading: DisMech's quotes are real, and no quote contradicts its link except the two noted, but a
quote attached to a link is not evidence for that link more often than it is. This agrees with
the file's own warning (section 7). By the order in section 6, option C as written falls back to
B. A middle course is open: keep DisMech's steps and links as the skeleton, keep the 25 sound
quotes, and source the other links ourselves.

Limits: one run; the bar for "says the link" was strict (the quote itself must state cause and
both ends); full text was read for 5 papers only, where the quote was not in the abstract.

## 13. Evidence for Dan's chain (2026-12-09)

After E1, Dan chose the middle course: keep DisMech's steps and links, keep its 25 sound quotes,
and source the rest ourselves, starting with the chain. Eight links of the chain had no sound
quote. For each, two agent searchers proposed quotes for and against from PubMed abstracts, and
one agent checker marked them with E1's test. A script then matched each quote against its
abstract: 80 of 81 match. The miss (L8b-11, not sound) starts with a section label that PubMed
stores apart from the text. Marks: `data/stress/12/chain/marks.tsv`. No person has checked them.

| link | sound for | sound against | what the support is | main rival cause |
|---|---:|---:|---|---|
| oxidative stress to mitochondrial dysfunction | 3 | 1 | cell and mouse experiments (glutathione loss, dopamine oxidation); none in human nigral neurons; nothing sound for the calcium-pacemaking form | complex I damages itself (human brain) |
| mitochondrial dysfunction to vesicle trafficking failure | 4 | 0 | ATP loss impairs vesicle cycling, but in hippocampal and fly synapses, not dopaminergic neurons | LRRK2 acting on auxilin |
| vesicle trafficking failure to autophagy-lysosome dysfunction | 3 | 0 | one neuron study on the LRRK2-Rab route, two VPS35 studies in non-neuronal cells | LRRK2 binding the lysosomal proton pump, independent of its kinase |
| autophagy-lysosome dysfunction to alpha-synuclein aggregation | 4 | 1 | three cell experiments (glucocerebrosidase loss, blocked chaperone-mediated autophagy), one review | existing misfolded seeds; lysosomal failure worsens but does not start aggregation |
| circuit dysfunction to bradykinesia | 3 | 0 | one mouse intervention, one human stimulation study, one review | disrupted movement-related basal ganglia activity rather than firing rate or oscillations; loss of cortical compensation sets how severe it is (neither sound, and both keep the cause in or near the basal ganglia) |
| circuit dysfunction to rigidity | 4 | 0 | three reviews and a case report; no experiment | brainstem muscle-tone systems (not sound) |
| circuit dysfunction to resting tremor | 3 | 1 | weak form only: two quotes say the basal ganglia trigger the tremor; one review says they produce it jointly with thalamocortical resonance | the cerebello-thalamo-cortical circuit generates it |
| circuit dysfunction to postural instability | 4 | 0 | background statements; no manipulation of basal ganglia output | cholinergic loss in the pedunculopontine nucleus (not sound) |

Totals: 31 sound quotes of 81 proposed (28 for, 3 against). Every chain link now has at least 3
sound supporting quotes.

**The chain is not yet sourced end to end. There is a gap in the middle.** "Vesicle
mistrafficking" was searched as two different things. The link into it ends at a synaptic vesicle
defect (ATP-dependent vesicle cycling at the terminal). The link out of it starts at an endosomal
trafficking defect (LRRK2 and Rab, VPS35, transport of autophagosomes and lysosomal enzymes). No
quote says the first causes the second, and DisMech keeps them as separate steps. So either the
step is split in two and the bridge between them is sourced, or the chain enters at endosomal
trafficking by another route (LRRK2 or VPS35 genetics) and the mitochondrial link is a side branch.
That is Dan's call. A reviewer on the pull request found this.

What this does not show:
- The bridge between the synaptic and the endosomal trafficking defects (above).
- Three of the first four links are supported outside dopaminergic neurons. The chain as a
  statement about nigral neurons rests on extension.
- Rigidity and postural instability are supported by assertion, not experiment.
- The three opposing quotes are real limits, and each names a rival cause. They are inputs for
  E6-style attacks, not noise.
- Searchers were told the link they were looking for. This finds support; it does not measure
  how the literature divides.

## 14. The chain on the core (2026-12-09)

Dan left the gap to my judgement. I took the second course: the chain starts at endosomal
trafficking, and oxidative stress to mitochondria to the synaptic vesicle cycle is a side branch
that does not join it.

**More evidence first.** Four links of the chain had one DisMech quote each. A second search,
same method, proposed 40 quotes for them; 25 are sound (24 for, 1 against). Totals over both
searches: 121 proposed, 120 matched to their abstracts by script, 56 sound (52 for, 4 against).
One of the two searchers for "neuroinflammation to neuron loss" was stopped by the model's
safety filter and returned nothing, so that link was searched from one angle only.

**Stated and derived.** `BioLean/Stress/Parkinsons.lean`: 12 statements, 59 evidence items, every
result pinned. This is E3 and E4(b) for the chain.

| link | belief | against | verdict |
|---|---:|---:|---|
| vesicle trafficking supports autophagy | 0.75 | 0 | unsupported |
| autophagy lowers alpha-synuclein aggregation | 0.57 | 0.30 | contested |
| aggregation raises neuroinflammation | 0.89 | 0 | established |
| neuroinflammation raises nigral neuron loss | 0.68 | 0.22 | unsupported |
| neuron loss lowers striatal dopamine signalling | 0.94 | 0 | established |
| dopamine signalling prevents basal ganglia circuit dysfunction | 0.94 | 0 | established |
| circuit dysfunction raises bradykinesia | 0.83 | 0 | established |
| ... rigidity | 0.85 | 0 | established |
| ... resting tremor | 0.67 | 0.17 | unsupported |
| ... postural instability | 0.83 | 0 | established |
| side branch: oxidative stress lowers mitochondrial respiration | 0.68 | 0.16 | unsupported |
| side branch: respiration supports the synaptic vesicle cycle | 0.88 | 0 | established |

"Established" needs belief of at least 0.8 with little against.

- **The chain derives with the right sign.** Trafficking lowers bradykinesia, through seven links
  with signs `+ - + + - - +`. Flipping one link's sign flips the conclusion (E4(b) passes).
- **Its belief is 0.19, unsupported.** Belief after each link: 0.75, 0.43, 0.38, 0.26, 0.25, 0.23,
  0.19. The fall is upstream, at the two links with a study against them.
- **The downstream half is 0.74, also unsupported.** Neuron loss to dopamine to circuit to
  bradykinesia: three links, each established, and the chain of them is not. The rule multiplies
  belief, so no chain of three or more links at these strengths can be established.
- **Disbelief does not travel.** The two upstream links carry 0.30 and 0.22 against. The
  conclusion carries 0 against. A reader of the conclusion cannot see that anything was disputed.

What was lost in stating it (E3, for these 12 links only):
- "Basal ganglia circuit dysfunction" has no term in HP or MP, so it has a local id. What the
  dysfunction is (raised inhibitory output, beta synchrony, direct against indirect pathway) is
  not stated, because the quotes do not agree on it. A first draft wrote it as raised GABAergic
  output; a reviewer on pull request 7 showed several quotes do not say that.
- "Alpha-synuclein aggregation" is written as inclusion body assembly, which does not name the
  protein.
- Cell type is lost throughout: no claim says "in dopaminergic neurons", though three upstream
  links are shown only in other cells (section 13).
- Evidence kind is coarse: every human study is entered as observational, including two
  stimulation studies; one preprint is entered as a mechanistic study.

Not done: E2 (INDRA counts), E5 (drill-down), E6 (the four accounts with attacks), E7 (the loop),
and the other 56 DisMech links.

## 15. Read-outs beside the chain's opinion (2026-12-09)

Section 14 found two things the chain's opinion hides: belief compounds, so three established links
read as unsupported, and evidence against a link disappears from the conclusion. Dan's decision: keep
the rule, and report beside it. The core now gives, for any derivation:

- **links**: how many beliefs multiply on the longest path;
- **weakest link**: the statement with the least belief;
- **strongest against**: the statement with the most evidence against it, flagged when it reaches
  the dispute floor of 0.25 that the verdicts already use.

No opinion or verdict changed. On the Parkinson's chain (pinned in `BioLean/Stress/Parkinsons.lean`):

| derivation | belief | links | weakest link | most against | flagged |
|---|---:|---:|---|---|---|
| trafficking to bradykinesia | 0.19 | 7 | autophagy to aggregation, 0.57 | autophagy to aggregation, 0.30 | yes |
| neuron loss to bradykinesia | 0.74 | 3 | circuit to bradykinesia, 0.83 | none | no |
| oxidative stress to vesicle cycle | 0.60 | 2 | stress to mitochondria, 0.68 | stress to mitochondria, 0.16 | no |

The downstream half now reads as what it is: three established links, none disputed, compounded to
0.74. The full chain names the link to work on: autophagy to aggregation, which is both the weakest
and the most disputed.

Limit: the read-outs pick one statement each. Inflammation to neuron loss (0.22 against) sits just
below the floor and is not named while autophagy to aggregation is larger. If that matters, the next
step is to list every link above some floor, not just the largest.


## 16. The evidence search as one script (G3.5, 2026-12-12)

`scripts/evidence/link_evidence.py` does sections 13 and 14's method without agents: one link in;
a searcher model (default Sonnet) writes Europe PMC queries for and against it; the script reads
abstracts, and the best-matching full-text paragraphs of open-access papers; the searcher proposes
quotes; the script checks each quote word for word against the paper; a checker model (default
Haiku) marks it supports, refutes or irrelevant, sound or not, with E1's test. Out come a marks
file, a summary with cost per sound quote, and Lean statements (`BioLean/Stress/Parkinsons/Searched.lean`).
Europe PMC replies and model replies are cached, so a rerun is free. Data: `data/evidence/`.

Tried on three links with known marks: L4 (autophagy-lysosome failure to aggregation), L8a
(circuit to bradykinesia), L8c (circuit to resting tremor).

**The checker alone, on program 12's 32 quotes for the three links:**

| checker | agrees on sound | Cohen's kappa | sound here, not in program 12 | sound in program 12, not here | cost per sound quote |
|---|---:|---:|---:|---:|---:|
| Haiku, first prompt | 25 of 32 | 0.58 | 7 | 0 | $0.002 |
| Haiku, stricter prompt (default) | 26 of 32 | 0.59 | 2 | 4 | $0.004 |
| Sonnet, stricter prompt | 24 of 32 | 0.52 | 7 | 1 | $0.020 |

All 32 quotes matched their abstracts word for word (one needed a fix: "P < 0.001" in an abstract
had been read as markup). The first prompt let a near end count ("accumulation" for aggregation,
one nucleus for the circuit, a drug for lysosome failure); every one of its 7 extra sound marks was
a quote program 12 marked "partly says the link". The stricter prompt names those cases. It was
written after seeing these 32 marks, so it is tuned to them; G3.6 must test it on other links.
Sonnet is no better than Haiku here, at about eight times the cost per quote checked.

**The whole search, on the same three links** (24 papers read per link):

| link | program 12: papers with a sound supporting quote | this script | papers in common | meets G3's bar of 2 |
|---|---:|---:|---:|---|
| L4 | 4 | 2 | 0 | both |
| L8a | 3 | 1 | 0 | program 12 only |
| L8c | 3 | 0 | 0 | program 12 only |

Agreement on the bar: 1 of 3 links. 26 quotes proposed, all found in their papers, 3 sound, 0
sound against. Cost $0.67, so **$0.22 per sound quote**, 95 percent of it the searcher. The first
run (relevance order only, first checker prompt) found 9 sound quotes and met the bar on 2 of 3, but
with the lenient checker.

Reading:
- The script works end to end and every quote it keeps is real. It does not yet find what the agent
  searchers found: no paper in common on any link. Europe PMC's relevance order returns mostly
  2025 to 2026 papers; adding a most-cited order helped little at 24 papers.
- Most proposed quotes fail the strict test for the same reasons as in E1: one end missing, or an
  association. Recent full-text paragraphs are discussion sentences that hedge.
- Haiku as checker agrees with program 12's marks about as well as Sonnet does; neither is close to
  a second strict reader. Program 12's marks are themselves agent marks no person has checked.

Limits: three links; one run each, no repeat to measure run-to-run noise; the stricter prompt was
tuned on the comparison set.

## 17. Cheap-model check for the evidence search (G3.6, 2026-12-12)

Before G3.4 and G3.7 run the search over Parkinson's links in bulk: is Haiku good enough? 20 links
(`data/evidence/parkinsons/g3.6/links.json`): program 12's 12 links with known marks, and 8 DisMech links
from G3.7's set. Report: `data/evidence/parkinsons/g3.6/report.json`, written by
`scripts/evidence/cheap_model_check.py`. "False sound" means a quote marked sound that the reference marks
not sound. It is the costly error, because a sound quote becomes evidence in Lean.

**The checker alone, on program 12's 89 quotes for the 9 links the prompt was not tuned on:**

| checker | agrees on sound | Cohen's kappa | marked sound | false sound | missed sound | cost per quote |
|---|---:|---:|---:|---:|---:|---:|
| Haiku 5.5 | 74 of 89 | 0.66 | 39 | 5 | 10 | $0.0012 |
| Sonnet 5.5 | 72 of 89 | 0.62 | 43 | 8 | 9 | $0.011 |

The stricter prompt holds on links it was not written for (kappa 0.66, against 0.59 on the 32 it was
tuned on). Sonnet is again no better, at nine times the cost.

**The whole search, on all 20 links** (24 papers read per link; Haiku as checker in both runs; Opus 5.5
re-checked every quote marked sound):

| searcher | quotes proposed | marked sound | confirmed by Opus | false sound | links at the bar of 2 papers (confirmed) | cost | cost per confirmed sound quote |
|---|---:|---:|---:|---:|---:|---:|---:|
| Haiku 5.5 | 273 | 48 | 42 | 6 (12.5 percent) | 9 of 20 | $0.76 | **$0.018** |
| Sonnet 5.5 | 175 | 40 | 34 | 6 (15 percent) | 8 of 20 | $5.27 | $0.155 |

Haiku proposes more quotes, finds more sound ones, and reaches the bar on as many links, at a seventh of
the cost. The two searchers share 8 confirmed papers; together they reach the bar on 13 links. On
program 12's 12 links (all at the bar there), Haiku reaches it on 6 and Sonnet on 7, with 2 and 0 papers
in common with program 12. The search finds its own papers rather than program 12's. Opus's re-check
cost $0.03 per quote: $1.47 for Haiku's 48.

**Recommendation for G3.4 and G3.7:** Haiku as searcher and checker, then Opus re-checks the quotes
Haiku marks sound and only Opus-confirmed quotes count. That removes most of the 12.5 percent false
sound. For G3.7's 56 links this should cost about $2 for the search and $4 for the re-check.

Limits: Opus as reference was not itself checked against program 12 (budget). Quotes Haiku marked
not sound were not re-checked, so recall is not measured. One run per searcher. The 8 DisMech links'
known marks are Haiku's own (G3.11). Total spend $9.35 (the Sonnet search's $5.27 includes $0.64 for
3 links cached from G3.5).
