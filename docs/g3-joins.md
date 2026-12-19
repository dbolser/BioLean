# G3.8 and G3.13: joining a disease's genes, treatments and symptoms to its model

A disease model in BioLean is a chain of steps from causes to symptoms. Two of G3's four outside
checklists, genes and treatments, are not steps: they act on steps. This note says how each is
joined to the Parkinson's model in the existing core, and what the first run found.

## The design

No new relation, claim or rule is needed.

**A gene** joins by one statement: *gene has a signed effect on a step*.

    def gene_PINK1_oxPhos : Statement where
      claim := .effect g_PINK1 .pos (.process oxPhos)

- The agent is the gene itself (`Entity .gene`, HGNC id), so the coverage script finds it by its id.
- The target is a step already in the model (a mapped DisMech step).
- The statement is about the gene's normal product. Most evidence is loss of function ("loss of
  PINK1 impairs complex I"), which reads as a positive effect on the step's normal-sense process.
  Gain-of-function evidence keeps its own sign (raised LRRK2 kinase activity lowers autophagy).
- The join is the derivation `lit gene_PINK1_oxPhos`. Where the step already leads to a symptom,
  the gene's statement composes with the chain by the existing rules (`viaProcess`,
  `viaPhenotype`), so the gene becomes a cause on a derivation to the symptom.

**A treatment** joins by one statement: *drug has a signed effect on the step it acts on*.

    def drug_pramipexole_dopaminergicTransmission : Statement where
      claim := .effect pramipexole .pos (.process dopaminergicTransmission)

- The step and sign come from an import: ChEMBL's mechanism of action gives the drug's target
  protein and action type (`scripts/diseases/chembl_mechanisms.py`,
  `data/diseases/joins/parkinsons_treatment_mechanisms.tsv`). The drug class fixes the step:

  | class (ChEMBL action and target) | step it acts on | sign |
  |---|---|---|
  | dopamine precursor, dopamine receptor agonists, MAO-B inhibitors, amantadine | dopaminergic transmission (step 2, striatal dopamine deficiency) | raises |
  | COMT inhibitors, DOPA decarboxylase inhibitor | the amount of levodopa, then levodopa's own statement (`viaAmount`) | raises |
  | adenosine A2A antagonist | basal ganglia circuit dysfunction (step 3) | lowers |
  | muscarinic antagonists | resting tremor (a symptom; no step in the model is theirs) | lowers |
  | 5-HT2A inverse agonist, cholinesterase inhibitor | hallucinations, dementia (symptoms) | lowers |

- A drug that acts through another drug takes two statements: "entacapone raises the amount of
  levodopa", then levodopa's statement, joined by `viaAmount`. Both links must meet the quote bar.
- A drug stated directly on its target gets no derivation: the statement is the join. A derivation
  from a drug to a symptom would make the coverage script count the symptom as explained by a cause.
- A drug joined only to a symptom relieves the symptom without acting on a modelled step. The
  coverage script counts it (symptoms are part of the model); the counts below report it apart.

**Entities.** Genes carry HGNC ids. Drugs carry ChEMBL compound ids (`CHEMBL.COMPOUND:CHEMBL1009`),
the checklist's own ids, with a row each in `data/diseases/mappings/parkinsons.tsv`.

## Either meaning of the gene checklist works

The open question (TODO.md, "What a disease's gene checklist means") is whether the gene list is
Mendelian (GenCC/ClinGen, 15 genes for Parkinson's) or Open Targets genetic association at 0.7 or
more. The join does not depend on the answer: a statement is about a gene and a step, not about the
list, and the coverage script matches by HGNC id. Under the Mendelian meaning every gene has
loss- or gain-of-function biology to quote. Under the association meaning some genes are known only
as risk loci, with no mechanism in the literature; those stay unjoined until a functional paper
exists, and that is the honest reading. Only the denominator changes.

## Rule 4: what could be imported

| source | gives | used for |
|---|---|---|
| ChEMBL mechanism of action | drug, action type, target protein for 27 of 29 drugs (ioflupane is a diagnostic agent, piribedil has no row); references are mostly drug labels, 17 PubMed ids in all | choosing the step and sign |
| GenCC/ClinGen | gene to disease, validity class | already the checklist; says nothing about steps |
| DisMech | 69 step-to-step links; G3.11 found 3 of its 61 quotes sound | names of steps |
| Open Targets | gene and drug to disease scores | no step |
| Europe PMC gene-disease sentences, JensenLab DISEASES | text-mined sentences (Europe PMC) or paper lists (JensenLab) where a gene and a disease are named together | no step; found 1 of 337 kept gene quotes (G3.23) |

None states gene to step or drug to step with a quote, so the quotes come from the evidence search
(`scripts/evidence/link_evidence.py`, Sonnet searches and extracts, Haiku checks, prompt v2). Each
link's meaning tells the checker what counts: the quote itself must name the gene or drug and the
step, and say one changes the other. A quote that only says a drug improves symptoms, or only
names its class, is not the link.

## Result of the first run

38 links searched (15 genes, 23 of the 29 treatments), 24 papers read per link, 2026-12-12.
Sonnet 5.5 searched and extracted, Haiku 5.5 checked. No person has checked these marks.

| | before | after |
|---|---|---|
| genes joined at the 2-paper bar | 0 of 15 | **11 of 15 (73.3 percent)** |
| treatments joined at the 2-paper bar | 0 of 29 | **18 of 29 (62.1 percent)** |
| Parkinson's lowest share | 0 (genes, treatments) | **3.2 percent (symptoms, 4 of 124)** |

- 258 quotes proposed (all found word for word in their paper), 157 marked sound by the checker, 1 of those rejected in review, 143 kept in Lean (one per
  paper per link) on 35 statements. 29 of 38 links meet the bar. Cost $11.03 in all: $0.29 a link, $0.07 a sound quote.
- **Genes joined (11):** SNCA to aggregation; GBA1, VPS35, ATP13A2 to autophagy; PINK1, PRKN,
  CHCHD2, PLA2G6 to mitochondrial respiration; PARK7 to oxidative stress; DNAJC6, SYNJ1 to the
  synaptic vesicle cycle. **One paper short (4):** LRRK2, FBXO7 (1 for, 1 against), VPS13C, MAPT.
- **Treatments joined (18):** 16 on a step. Levodopa, 7 dopamine agonists (apomorphine,
  bromocriptine, cabergoline, pergolide, piribedil, pramipexole, rotigotine), 3 MAO-B inhibitors and
  amantadine on dopaminergic transmission; entacapone, opicapone, tolcapone and carbidopa through the
  amount of levodopa. 2 on a symptom only: pimavanserin (hallucinations), rivastigmine (dementia).
- **Searched, not joined (5):** ropinirole and biperiden have 1 paper each; istradefylline,
  trihexyphenidyl and benztropine have none. For istradefylline the checker turned down five quotes
  that name the drug class or the receptor but never say the drug changes the indirect pathway.
- **Not searched (6):** atropine, ethopropazine, methixene, orphenadrine, procyclidine (muscarinic
  antagonists, mostly old drugs with few abstracts) and ioflupane. Ioflupane is a diagnostic imaging
  agent (ChEMBL: "Diagnostic agent"), not a treatment: it can never be joined, so the treatments
  share cannot pass 28 of 29 unless it leaves the checklist.
- **Symptoms are not inflated.** Hallucinations and dementia now have statements (a drug lowers
  them) but stay uncovered: only a derivation from a cause counts for a symptom.
- **Steps do not move** (6 of 38). The joined genes sit upstream of steps already in the model;
  mitochondrial dysfunction, oxidative stress and synaptic dysfunction still do not reach a symptom.

What to know about the quotes:

- 90 of the 143 are from reviews, and 95 are from papers dated 2026: Europe PMC's relevance order
  favours recent papers, and recent reviews restate the textbook mechanism in one sentence, which
  is exactly what the checker asks for. The primary papers are mostly not among them.
- Some sound marks are loose. Cabergoline's first quote is from a heart-valve cell study that names
  its "strong D2L R agonist activity" in passing. A review of this pull request rejected one: LRRK2's
  second quote says the mutation "alters autophagic vesicle dynamics", not that it lowers autophagy,
  which took LRRK2 below the bar. Rejections are recorded in `data/evidence/parkinsons/joins/rejected.tsv`
  and override the checker on every rerun (`--rejected`). The person check (TODO.md, Blocked on Dan)
  covers the rest.
- Two papers' full text gets HTTP 500 from Europe PMC every time; the search now reads their
  abstract only instead of stopping (`EuropePMC.full_text`). 14 searches side by side made
  Europe PMC answer 503 for several minutes; 5 side by side ran clean.

## G3.13: symptoms

A symptom is part of the model, so it joins by a step, not beside one: one statement, *step raises
symptom*, chained onto the derivation that reaches the step. `scripts/coverage/g3.py` counts a
symptom when a derivation whose every link has 2 sound papers ends at it.

    def circuit_dysarthria : Statement where
      claim := .effect circuitDysfunction .pos (.phenotype dysarthria)
    def join_circuit_dysarthria :=
      viaPhenotype (viaProcess (lit neuronLoss_dopamine) (lit dopamine_circuit)) (lit circuit_dysarthria)

| step (DisMech) | symptoms linked | derivation |
|---|---|---|
| basal ganglia circuit dysfunction (3) | 17 motor signs (parkinsonism, tremor, dysarthria, gait, freezing, ...) | from nigral neuron loss, as `neuronLossToBradykinesia` |
| striatal dopamine deficiency (2) | dopamine-responsive parkinsonism, apathy, urinary urgency | from nigral neuron loss |
| alpha-synuclein aggregation (4) | Lewy bodies, dementia, cognitive impairment, hallucinations, smell, constipation, dysphagia, autonomic | `lit` |
| neuroinflammation (8) | nigral gliosis, depression | `lit` (not run yet) |

Links: `data/evidence/parkinsons_symptom_links.json` (33, the most common and cardinal of the 124
first, ranked by how many of the 23 Parkinson's subtypes HPO annotates with the term). No new step,
relation or core change; the symptom entities are in `SymptomEntities.lean`.

**Rule 4: HPO's own papers first.** The checklist keeps HPO's `reference` column, and for 87 of the
124 terms it cites at least one PubMed id. `scripts/diseases/symptom_seeds.py` writes them into the
links as `seed_pmids`, and `link_evidence.py` reads those papers before any search and skips the
search when they give 2 sound papers. **They settled none.** 25 links had seeds, but only 16
distinct papers between them, and those are family and case reports that list a subtype's
features ("the patient had dystonia"). Not one gave a sound quote: none says what causes the symptom.
HPO is the right source for which symptoms belong to the disease, not for why.

**Result (2026-12-12, 31 of the 33 links run).** Sonnet 5.5 searched and extracted, Haiku 5.5 checked.

| | before | after |
|---|---|---|
| symptoms at the 2-paper bar | 4 of 124 | **12 of 124 (9.7 percent)** |
| Parkinson's lowest share | 3.2 percent (symptoms) | **9.7 percent (symptoms)**; steps 15.8 |

- **Joined (8):** parkinsonism, tremor, dysarthria, gait disturbance, freezing of gait (circuit); apathy
  (striatal dopamine); Lewy bodies, cognitive impairment (aggregation).
- **Below the bar after review (3):** dementia and akinesia have 1 paper; pill-rolling tremor has
  none for and 1 against. **One paper short (13):** dystonia, hypomimic face, shuffling gait, hypokinesia, monotonic speech,
  micrographia, weak voice, urinary urgency, hallucinations, mental deterioration, hyposmia, anosmia,
  dysphagia. **No sound quote (7):** stooped posture, mask-like facies, cogwheel rigidity,
  dopamine-responsive parkinsonism, visual hallucination, constipation, autonomic dysfunction.
- **Not run (2):** nigral gliosis and depression. The `claude` CLI login that runs the models
  expired mid-run ("this login reached its time limit"); the CLI's message now shows in the error.
  C13b ran both through the pending route (Haiku subagents as searcher and checker, outside this
  marks file): 53 papers, 13 quotes found word for word, none sound; an Opus recheck agreed (0 sound).
- 169 quotes proposed, all found word for word, 53 marked sound by the checker. Two reviews turned
  down 8 (`data/evidence/parkinsons/symptoms/rejected.tsv`): Opus 5.5, told to reject, 3 of the 39 on
  the then 11 joined links; Codex on the pull request 4 more, and Opus 1 more by the same rule. The
  rule: the quote must name the symptom itself, not a broader or neighbouring one. Pill-rolling tremor's
  three quotes say only "tremor"; dementia's second says "cognitive decline"; akinesia's second says
  "inhibiting the initiation of movement" in a paper on psychomotor retardation. That took those three
  links below the bar. The checker accepts a neighbouring symptom too readily when the link is a narrow
  HPO term. 44 quotes kept in Lean on 24 statements.
- **Cost $7.01:** $0.88 a joined symptom, $0.16 a sound quote after review, $0.23 a link.
- **Cautions.** 26 of the 44 kept quotes are from reviews and 32 are dated 2026, as for G3.8. Pill-rolling
  tremor and apathy each carry a sound quote against (the basal ganglia "cannot be the driving force"
  of resting tremor; no correlation of striatal DAT binding with apathy). Tremor's support is the
  dimmer-switch model, in which the basal ganglia only trigger tremor. Steps do not move: every
  symptom joined hangs off a step already covered.

**G3.13b (2026-12-12): the 16 one paper short or below, read to 48 papers.** Same Sonnet searcher (its cached
queries and first 24 papers cost nothing, and the earlier quotes stay; a Haiku searcher would have started over), Haiku
checker, all through the pending route (subagents; 63 extraction and 62 checker calls). Opus rechecked the 9 new sound
quotes and kept all 9; the review rule above then turned down pill-rolling tremor's 3 (they say resting, Parkinson or
Parkinsonian tremor).

| | before | after |
|---|---|---|
| symptoms at the 2-paper bar | 12 of 124 | **15 of 124 (12.1 percent)** |

- **Joined (3):** akinesia and hypokinesia (circuit; each 1 to 3 papers), mental deterioration (aggregation, 1 to 3;
  the quotes say "cognitive decline", which is HPO's definition of the term: loss of earlier mental abilities).
- **Still short (13):** papers 25 to 48 gave no new sound quote for dementia, dystonia, hypomimic face, shuffling
  gait, monotonic speech, micrographia, weak voice, urinary urgency, hallucinations, hyposmia, anosmia, dysphagia,
  and pill-rolling tremor (0 after review). Reading deeper does not pay for these: a narrow HPO sign is rarely the
  subject of a causal sentence.
- Europe PMC answered 503 and 500 to full-text requests under 5 parallel links; the fetch now tries 6 times with
  backoff (and Retry-After). 5 papers answer 500 every time and are read from the abstract.
- `run --ids` now keeps the other links' rows, summaries and statements (it used to rewrite the marks and the Lean
  file with the chosen links only).

**G3.13c (2026-12-12): four new symptom links.** DisMech first: its only mechanism for anxiety is serotonergic raphe
neuron loss (step 11). It has no edge into fatigue or sleep disturbance; its raphe evidence table names "sleep
disturbances" and PET papers tie fatigue to serotonin (Pavese 2010), so fatigue takes the serotonin route too. The
quotes found measure serotonergic function (transporter binding), not neuron loss, so Lean states the cause in its
normal sense, *serotonergic synaptic transmission (GO:0099153) lowers anxiety*, as `striatalDopamine` does for step 2,
and step 11 is not counted (Codex review of PR 74; a link from raphe neuron loss to serotonergic transmission would
join it) and sleep disturbance takes
alpha-synuclein aggregation in the brainstem sleep nuclei. Dyskinesia in Parkinson's is levodopa-induced, so it is a
treatment-to-symptom link, *levodopa raises dyskinesia*: the model then explains it by its real cause. (Pimavanserin
lowering hallucinations still does not count; a drug that treats a symptom does not explain it.) Same route as
G3.13b: Sonnet searcher, Haiku checker (subagents), sleep, anxiety and fatigue read to 48 papers; Opus rechecked all
25 quotes marked sound and kept 22.

| link | papers with an Opus-confirmed quote | against | verdict |
|---|---|---|---|
| alpha-synuclein aggregation raises sleep disturbance | 4 (2 mouse) | 0 | established |
| serotonergic transmission lowers anxiety | 3 | 0 | unsupported |
| serotonergic transmission lowers fatigue | 2 | 1 | contested |
| levodopa raises dyskinesia | 9 | 0 | established |

| | before | after |
|---|---|---|
| symptoms at the 2-paper bar | 15 of 124 | **19 of 124 (15.3 percent)** |
| steps on a derivation to a symptom | 6 of 38 | 6 of 38 (15.8 percent) |

- **Sleep disturbance rests on REM sleep behaviour disorder.** Every kept quote names RBD or REM sleep without atonia,
  which HPO files under sleep disturbance (HP:5200291 is_a REM parasomnia is_a abnormal REM sleep is_a sleep
  disturbance). A cause of a narrower sign is a cause of its parent, the opposite direction to the is_a question under
  Blocked on Dan, so the PR 47 rule (no broader or neighbouring symptom) holds. Two of the four are idiopathic RBD
  autopsies, not Parkinson's.
- **Opus turned down 3:** a skin biomarker found alongside RBD (sleep), "levodopa-induced dyskinesia is a
  complication" (the cause only in the name), and a second anxiety quote that says "contribution" without the loss
  (its paper keeps another sound quote, so it is not in `rejected.tsv`, which works by paper).
- **Against:** raphe SERT binding correlated with tremor "but not with nonmotor symptoms such as fatigue" (de novo
  patients). "RBD may arise independently of alpha-synuclein pathology" was marked against sleep disturbance and
  rejected (Codex review of PR 74): another cause does not refute this one.

**Step out (G3.13c, rule 4): can the symptoms checklist reach 90 percent?** At about 3 symptoms an hour, 90 percent
of 124 (112) is about 100 more joins. Counted on the checklist (`symptoms.tsv`, HPO release 2026-12-09):

- **All 124 come from subtypes**; none is annotated to Parkinson's disease itself. **66 come only from atypical
  monogenic syndromes** (Kufor-Rakeb, PLA2G6, FBXO7 parkinsonian-pyramidal, CLN12, DNAJC6, SYNJ1, VPS13C, PARK25), not
  from late-onset, young-onset or typical monogenic Parkinson's (PARK1, 2, 4, 6, 7, 8, 17, 21, 22).
- **41 of those 66 are not features of Parkinson's disease at all**, so no step of the model reaches them (one
  reader's call, Opus 5.5): pyramidal signs (spastic paraplegia, hyperreflexia, clonus, scissor gait), supranuclear
  gaze palsy and slow saccades, intellectual disability, ataxia, cerebral atrophy, neurofibrillary tangles, raised
  creatine kinase, talipes, dyslexia, oculogyric crisis and others. The other 25 (anosmia, falls, stooped posture,
  fatigue, freezing of gait, glabellar reflex, urinary incontinence, ...) also occur in Parkinson's.
- **So the ceiling is 83 of 124 (67 percent)** while the checklist keeps them: 90 percent cannot be reached.
- **18 unjoined symptoms sit under a joined one in HPO's is_a tree** (shuffling gait under gait disturbance; pill-rolling,
  postural, intention and hand tremor under tremor; dementia and confusion under cognitive impairment; cogwheel rigidity
  under rigidity; dopamine-responsive parkinsonism under parkinsonism). Micrographia is not under bradykinesia in HPO.
  7 of the 18 are also atypical-only. Allowing is_a inheritance (Blocked on Dan) would take 19 to at most 37 (30 percent).
- **No source joins many at once.** DisMech has 21 phenotypes, 14 on the checklist (its dysphagia is another HPO
  term); 7 are joined and the other 7 (hyposmia, constipation, depression, fatigue, dystonia, anxiety, hallucinations)
  have been or are being searched; their quotes come mostly from one review (PMID 42646502), and G3.11 found DisMech's
  quotes rarely say the link. HPO cites papers for 87 of the 124, but they are case reports that settled 0 of 25 links
  (G3.13). Monarch's Parkinson's phenotypes are the same HPO annotations, with no cause. Each symptom needs its own
  search.

**G3.13d (2026-12-12): import first, then eight more typical-Parkinson's signs. No symptom joined: 19 of 124 stays.**

*Import.* DisMech has no hyposmia edge (only olfactory-bulb-first evidence, which never names the symptom) and one
constipation edge, from enteric alpha-synuclein seeding, marked causal type UNKNOWN ("this edge remains clinically
inferred"), whose only quote says constipation is common. Its quoted chain to neurogenic orthostatic hypotension
(Lewy pathology, sympathetic noradrenergic denervation, failed baroreflex vasoconstriction; steps 35, 37, 38) is the
best import in the file, but both orthostatic hypotension terms (HP:0001278, HP:0004926) fall outside the 124: HPO
marks them occasional in every subtype that has them. So the import here is papers, not links: links now carry
`imported_pmids` (DisMech's citations, and every paper an earlier search quoted for the link or its sibling; hyposmia
and anosmia share 25), which `symptom_seeds.py` adds after HPO's papers. One sibling quote was the find: a paper read
for anosmia says "Hyposmia ... is caused by α-synuclein (aSyn) pathology in the olfactory system" (PMID 42911254),
and it had never been checked against hyposmia.

*Route.* Opus 5.5 searcher and extractor, Haiku 5.5 checker, Opus 5.5 recheck of every quote Haiku marked sound, all
through the pending route (85 Opus, 43 Haiku and 7 recheck calls, answered by subagents). Hyposmia, hypometric
saccades and neurogenic bladder were then read to 48 papers.

| link | step | papers read | quotes | papers with an Opus-kept quote |
|---|---|---|---|---|
| aggregation raises hyposmia | 4 | 66 (25 imported) | 23 | 1 (42911254) |
| aggregation raises anosmia | 4 | 44 (25 imported) | 15 | 0 (was 1) |
| aggregation raises constipation | 4 | 31 (8 imported) | 6 | 0 |
| circuit dysfunction raises hypometric saccades | 3 | 49 | 7 | 1 (42278915, 2 quotes) |
| striatal dopamine lowers neurogenic bladder | 2 | 48 | 4 | 1 (41459336, 2 quotes) |
| circuit dysfunction raises falls | 3 | 25 | 2 | 0 |
| striatal dopamine lowers nocturia | 2 | 25 | 2 | 0 |
| circuit dysfunction raises axial, limb, leg dystonia | 3 | 25 each | 0 | 0 |
| striatal dopamine lowers urinary incontinence | 2 | 25 | 0 | 0 |

- **Opus turned down 2 of Haiku's 7 sound quotes**, both by the PR 47 rule: "olfactory deficits" in a mouse model is not
  hyposmia (27503075), and "hyposmia or anosmia is reported in most patients ... and alpha-synuclein pathology in the
  olfactory bulb" lists the two side by side (42441366). The second was anosmia's only paper since G3.13, so anosmia
  loses its statement; G3 does not move (it was below the bar).
- **The narrow signs have no causal literature, and the search shows it.** For the dystonias and urinary incontinence
  Europe PMC's hits were off topic (Wilson disease, spinocerebellar ataxia, MSA criteria); Opus read them and found
  nothing, which is right. The bladder papers name the mechanism (nigrostriatal loss, lost D1 inhibition of the
  micturition reflex, detrusor overactivity) and the syndrome (overactive bladder, lower urinary tract symptoms), not
  the checklist's terms. Falls papers blame cholinergic and other non-dopaminergic loss, not the basal ganglia.
- All answers came from subagents (no `claude` CLI), about 2 million subagent tokens.

Rerun (cached, so free):

    uv run python scripts/diseases/symptom_seeds.py data/evidence/parkinsons_symptom_links.json \
        data/diseases/checklists/parkinsons/symptoms.tsv
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/parkinsons_symptom_links.json \
        --out data/evidence/parkinsons/symptoms --rejected data/evidence/parkinsons/symptoms/rejected.tsv \
        --lean BioLean/Stress/Parkinsons/SymptomStatements.lean
    # G3.13b's 16 links read further: add --ids (the 16) --max-papers 48 --checker-model haiku --pending FILE
    # G3.13c's 4 new links: --ids S-dyskinesia, then --ids S-sleepDisturbance,S-anxiety,S-fatigue --max-papers 48
    # G3.13d: --searcher-model opus --ids (its 11), then --ids S-hyposmia,S-hypometricSaccades,S-neurogenicBladder --max-papers 48
    uv run python scripts/diseases/render_joins.py data/evidence/parkinsons_symptom_links.json \
        BioLean/Stress/Parkinsons/SymptomStatements.lean BioLean/Stress/Parkinsons/SymptomJoins.lean
    scripts/dev/lake.sh build BioLean.Stress.Parkinsons.SymptomJoins

## How to rerun (genes and treatments)

    uv run python scripts/diseases/chembl_mechanisms.py parkinsons
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/parkinsons_join_links.json \
        --out data/evidence/parkinsons/joins --rejected data/evidence/parkinsons/joins/rejected.tsv --lean BioLean/Stress/Parkinsons/JoinStatements.lean
    uv run python scripts/diseases/render_joins.py data/evidence/parkinsons_join_links.json \
        BioLean/Stress/Parkinsons/JoinStatements.lean BioLean/Stress/Parkinsons/Joins.lean
    scripts/dev/lake.sh build BioLean.Stress.Parkinsons.Joins
    uv run python scripts/coverage/g3.py --disease parkinsons

Model replies and Europe PMC responses are cached, so a rerun costs nothing and gives the same marks.

**When Europe PMC is down (G3.19).** If Europe PMC still answers 5xx after `urllib_fetch`'s retries, the search
switches to NCBI E-utilities for the rest of the run: esearch (PubMed relevance order; PubMed has no most-cited
order, so `--sort cited` also gets relevance) and efetch of titles and abstracts, and PMC efetch for full text.
Query fields are translated (`TITLE:` to `[ti]`, `ABSTRACT:` to `[tiab]`, `EXT_ID:` to `[uid]`, `PUB_TYPE:review`
to `review[pt]`, `OPEN_ACCESS:y` to PMC's open-access filter). The answer is cached under the Europe PMC URL in
Europe PMC's record shape, so check, review and render read it unchanged and a rerun gives the same papers; the
cache record and each hit carry `"source": "pubmed"` (full texts `"pmc"`). Requests are spaced 0.34 s apart
(0.11 s with `NCBI_API_KEY` set) under the generic tool name `biolean-evidence`, with no email. To prefer
Europe PMC again for a search once it is back, run with `--refetch-pubmed` (G3.24).

**When Europe PMC is silent (G3.24).** A timeout or a dropped connection after the retries counts as down, as a 5xx
does. Full texts fall back on their own: when Europe PMC's full text is busy or silent, the rest of the run reads PMC's
copy (efetch, `"source": "pmc"`) while searches stay on Europe PMC; a 500 for one paper asks PMC for that paper only.
On 2026-12-17 Europe PMC's search answered in about 17 s while its full text timed out, so before this each paper
waited about 3 minutes and was read from its abstract. NCBI's BioC API (`pmcoa.cgi/BioC_json`) was tried as a second
full-text source and not added: it serves the PMC open-access set that efetch already gives, and none of 8 sampled
papers whose PMC copy has no body had a BioC copy. `--refetch-pubmed` (on `run`) asks Europe PMC again for each search
whose cached answer came from the PubMed fallback; Europe PMC's answer replaces the record, and if it is still down
the PubMed record stands. A PMC copy with no body (PMC may not redistribute it) is not cached. This replaces
deleting `source: pubmed` records by hand (G3.17d-a). The new papers need new model calls, so such a rerun is not free.

**Full text from PMC by choice (G3.24-b).** On 2026-12-18 Europe PMC's `fullTextXML` connected but never answered
(search 0.4 s, PMC efetch 0.4 s). Europe PMC's full text is now asked once with a 15 s timeout (it was 3 tries of 60 s,
about 3 minutes a run, and more with parallel workers), then PMC answers as above. To skip Europe PMC's full text from
the start, add `--full-text pmc` to `run` or `check`, or set `BIOLEAN_FULL_TEXT=pmc` (which also reaches
`dismech_quotes.py` and `symptom_placement.py`). Searches still go to Europe PMC. Texts are cached under the Europe
PMC URL with `"source": "pmc"`, the shape the fallback writes, so quotes and caches carry over both ways and a text
already cached from Europe PMC is read from the cache. Example:
`uv run python scripts/evidence/link_evidence.py run --full-text pmc --links ... --out ...`.

## G3.14 Parkinson's pathway in SIGNOR

The [SIGNOR-PD pathway API](https://signor.uniroma2.it/getPathwayData.php?pathway=SIGNOR-PD&relations=only)
returned 35 signed, PMID-cited records on 2026-12-12. **None of the pending G3.7 links has a
PMID-cited SIGNOR edge with both model endpoints in the right direction.** There are zero agreeing
and zero opposing signs. The Europe PMC search and quote check still apply to the whole batch.

The original estimate of 56 subtracted 12 Program 12 links from 68 DisMech links. Only 10 of
the 12 have the same ordered endpoints in the pinned Program 12 DisMech file. Program 12's
mitochondria-to-vesicle-trafficking link has no counterpart there, and its
vesicle-trafficking-to-autophagy link uses a broader agent than DisMech's LRRK2 GTPase domain
dysregulation. This leaves 58 exact pending links in the old skeleton. The current skeleton in
[`data/diseases/skeletons.tsv`](../data/diseases/skeletons.tsv) has 69 links because DisMech
split aggregation-to-dysphagia at pharyngeal peripheral nerve pathology. Its
[evidence list](../data/evidence/parkinsons/dismech/links.json) therefore leaves 59 pending links
by the same rule. SIGNOR gives zero matches in either set.

SIGNOR supplies UniProt proteins, SIGNOR phenotypes and SIGNOR stimuli on these edges. The
download has no ChEBI entities or SIGNOR complex endpoints. The mapper keys on the database
and accession together. Proteins named in a step's annotations establish a connection to
the step, but a change in a protein's activity or quantity can differ from a change in the step.
For instance, LRRK2 regulating AKT1 does not say what LRRK2 GTPase domain dysregulation does to
the autophagy–lysosome pathway. ER stress maps by identity, but the SIGNOR edge into it starts
at SNCA protein and there is no corresponding DisMech pair.

The [TSV](../data/evidence/parkinsons/signor.tsv) preserves the two related records and their PMIDs
for inspection. The source data are [SIGNOR 4.0, CC BY 4.0](https://signor.uniroma2.it/documentation/).
Both SIGNOR effects are positive toward their own targets, with sign agreement unassessable for the
model links.

| DisMech link | SIGNOR edge | PMID |
|---|---|---|
| Oxidative stress → alpha-synuclein aggregation | ROS raises SNCA quantity. Accumulation of protein and aggregation are distinct outcomes. | [16000336](https://pubmed.ncbi.nlm.nih.gov/16000336/) |
| Alpha-synuclein aggregation → dopaminergic neuron loss | Lewy body formation up-regulates generic apoptosis. The target lacks dopaminergic neuron specificity. | [20479780](https://pubmed.ncbi.nlm.nih.gov/20479780/) |

Run `uv run python scripts/diseases/signor_parkinsons.py` to download and compare.
For a saved API response, add `--input PATH`. The input used here had SHA-256
`8f45c22ad026113f5cd159c06859be33997c2c10c1c9e89909528eb2fede1cd5`.

## G3.12: drug to step through ChEMBL targets, for every disease

G3.8 picked each Parkinson's drug's step by hand from its class. G3.12 automates the pick for every
disease that has a step checklist.

**Import (all 110 diseases).** `scripts/diseases/chembl_mechanisms.py --all` writes ChEMBL's mechanism of
action for each drug on a disease's treatments list (`data/diseases/joins/<slug>_treatment_mechanisms.tsv`),
and each target's proteins (`chembl_targets.tsv`: 214 targets, 48 of them not human). The small diseases have no
checklists, so the script first imports their approved drugs as G3.1 does for a large disease. It uses ChEMBL
indications with `max_phase_for_ind=4`, matched by the disease's MeSH ids from MONDO's `equivalentTo` xrefs
(`data/diseases/small_treatments.tsv`). 67 of the 100 small diseases have a MeSH id. 21 of them have an approved
drug (183 rows), and 79 have none. Answers are cached in `data/lookup/diseases_cache/chembl/`. ChEMBL answered
slowly (about 5 seconds a call), so the first run took about 40 minutes. Parkinson's file is unchanged from G3.8.

**Join (the 10 large diseases).** `scripts/diseases/target_steps.py` joins a drug to a step when a human target
protein of the drug works in the step's GO process:

- GO: a human GO annotation (`HUMAN-uniprot.gaf`, GO release 2026-08-05, not NOT) puts the protein in the step's
  process or below it by is_a or part_of (`part`), or in a process that regulates it (`regulates`).
- Reactome: the protein takes part in a Reactome reaction or lowest-level pathway (release 98) that GO's
  `reactome2go` maps to such a process.
- **Broad step processes are left out.** A step process counts only if at most 1 percent of annotated human
  proteins sit at or below it (about 180 proteins). Without this cut, "metabolic process" (12,180 proteins),
  "immune response" (1,535) and "protein transport" (753) joined almost every drug to some step.

Output: `chembl_target_steps.tsv` has one row per drug, target protein, step and route. It records the evidence
codes and up to 10 PMIDs from the GO lines. `chembl_target_steps_summary.tsv` has one row per disease.

| disease | drugs | with a target | human target | joined | joined (curated GO or Reactome, part_of) |
|---|---|---|---|---|---|
| Parkinson's | 29 | 27 | 27 | 18 | 18 |
| Alzheimer's | 12 | 7 | 7 | 7 | 7 |
| Type 2 diabetes | 48 | 42 | 41 | 23 | 22 |
| Type 1 diabetes | 6 | 6 | 6 | 0 | 0 |
| Rheumatoid arthritis | 55 | 52 | 50 | 34 | 32 |
| Multiple sclerosis | 31 | 30 | 29 | 4 | 3 |
| Asthma | 43 | 42 | 42 | 21 | 11 |
| Coronary artery disease | 25 | 20 | 20 | 5 | 4 |
| Tuberculosis | 16 | 14 | 0 | 0 | 0 |
| Colorectal cancer | 17 | 15 | 14 | 9 | 9 |
| **all 10** | **282** | **255** | **236** | **121** | **106** |

**A join is a candidate, not a covered row.** The G3 measure counts a treatment only when the model states it
with sound quotes, and no row is covered by this import alone. The join names the step, which cuts G3.8c's
reading to a quote for one named step. The GO PMIDs show that the protein works in the process. They do not
show that the drug acts on the disease step.

**Check against G3.8's hand picks (Parkinson's).** G3.8 chose dopaminergic transmission (step 2) for 13 drugs.
The join finds step 2 for 8 of them: levodopa and the 7 dopamine agonists with a mechanism. It misses piribedil,
which has no ChEMBL mechanism. It also misses the 3 MAO-B inhibitors, because MAOB's process (dopamine
catabolism) is not below step 2's processes, and amantadine (NMDA receptor). COMT and DOPA decarboxylase
inhibitors act on the amount of levodopa, a drug, which no GO process join can say. A joined drug reaches a
median of 5.5 steps, because a receptor works in many processes. The narrowest step process (the
`step_go_proteins` column) is the best first guess.

**Why some diseases join few drugs.** Tuberculosis drugs act on bacterial proteins, and no step is a
bacterial process. Multiple sclerosis drugs act on immune receptors and transporters (S1P receptors,
integrins, CD52), but its specific step processes are not where GO puts those proteins. Type 1 diabetes has
6 drugs, all insulins, and only 5 of its 13 steps carry a GO process.

## G3.12b: checklists for the 21 small diseases with an approved drug

**All four checklists come from the imports G3.1 and G3.1b use for a large disease; nothing is curated.**
`scripts/diseases/build_disease_data.py` now builds a disease's checklists in one function (`write_disease_checklists`)
and calls it for the 10 large diseases and for each small disease with an approved drug. Rerunning it left every
large checklist, `large.tsv` and `small.tsv` byte-identical. Treatments are ChEMBL's approved indications for the
disease's MeSH ids, the same rows G3.12 wrote to `small_treatments.tsv` (a test checks they match). Steps are the
disease's DisMech file. Where it has none, a subtype's file named in `SMALL_DISMECH_SUBTYPES` is used, as CAD and
colorectal cancer do. The build checks the file's disease is a MONDO subtype: AIDS (MONDO:0012268) for HIV, and
paralytic poliomyelitis (MONDO:0000341) for poliomyelitis. No rule picks these: each disease has a sibling subtype
file for a complication (HIV wasting syndrome, postpoliomyelitis syndrome), and taking the nearest subtype by name
chose graphite pneumoconiosis for pulmonary fibrosis. MONDO puts idiopathic pulmonary fibrosis under interstitial lung
disease, not pulmonary fibrosis, so pulmonary fibrosis has no steps. Open Targets has no disease record for cholera or
influenza; their gene checklists are empty and say so.

Counts as `g3.py` counts them (symptoms: frequent or no frequency). A dash is a checklist with no import, which keeps
the disease from counting toward G3. Every share is 0: no small disease has a Lean model yet. "Drugs joined" is
`target_steps.py`'s candidate join of drug to step through the drug's ChEMBL target (`chembl_target_steps.tsv`).
"DisMech step to symptom" counts the file's own downstream edges from a step to one of its phenotypes (not to a name that is also a step,
which the skeleton reads as a step). These are
the links a skeleton would import, as Parkinson's 14 were.

| disease | symptoms | genes | treatments | steps | drugs joined | DisMech step to symptom |
|---|---|---|---|---|---|---|
| atypical hemolytic uremic syndrome | 21 | 7 | 1 | 8 | 1 of 1 | 12 edges, 12 of 13 phenotypes |
| sickle cell disease | 28 | 1 | 7 | 7 | 3 of 7 | 22 edges, 21 of 21 |
| hemophilia A | 24 | 1 | 19 | 6 | 19 of 19 | 15 edges, 14 of 18 |
| phenylketonuria | 36 | 1 | 2 | 17 | 1 of 2 | 25 edges, 25 of 26 |
| cerebrotendinous xanthomatosis | 67 | 1 | 1 | 11 | 1 of 1 | 52 edges, 48 of 48 |
| Duchenne muscular dystrophy | 39 | 1 | 9 | 19 | 2 of 9 | 16 edges, 16 of 17 |
| chronic granulomatous disease | 60 | 6 | 1 | 8 | 1 of 1 | 15 edges, 14 of 16 |
| cystic fibrosis | 37 | 1 | 12 | 29 | 3 of 12 | 21 edges, 21 of 26 |
| Huntington disease | 47 | 1 | 1 | 21 | 0 of 1 | 37 edges, 36 of 43 |
| malaria | 15 | 1 | 20 | 14 | 0 of 20 | 6 edges, 6 of 11 |
| Smith-Magenis syndrome | 109 | 1 | 1 | 5 | 1 of 1 | 28 edges, 27 of 29 |
| neurofibromatosis type 1 | 99 | 1 | 1 | 12 | 1 of 1 | 11 edges, 9 of 18 |
| COPD | 27 | 29 | 20 | 16 | 0 of 20 | 0 |
| measles | 9 | - | 1 | 6 | 0 of 1 | 5 edges, 5 of 9 |
| cholera | 14 | - | 4 | 9 | 0 of 4 | 0 |
| HIV infectious disease | 8 | - | 41 | 10 (AIDS) | 2 of 41 | 6 edges, 6 of 6 |
| influenza | 14 | - | 20 | 7 | 0 of 20 | 0 |
| poliomyelitis | 29 | - | 2 | 6 (paralytic) | 0 of 2 | 0 |
| pulmonary fibrosis | 29 | 7 | 1 | - | - | - |
| pulmonary emphysema | 11 | 1 | 12 | - | - | - |
| atherosclerosis | - | 59 | 7 | - | - | - |

**13 of the 21 have all four checklists; 8 cannot count toward G3 as the measure stands.** The 5 infections have no
gene import (GenCC and ClinGen list no Mendelian gene; Open Targets has none at 0.7 or no record), and 3 common
diseases have no DisMech file (atherosclerosis also has no HPO or DisMech symptoms).

**Nearest to 90 percent: atypical hemolytic uremic syndrome, sickle cell disease and hemophilia A.** Each has a small,
complete set (37, 43 and 50 items), DisMech edges from steps to nearly all of its own phenotypes, and a drug join
for every drug (all 19 hemophilia A drugs reach a step, through F8, F9, F7, VWF, TFPI or PLG; most land on factor VIII deficiency and impaired thrombin generation) or most steps (sickle cell
5 of 7). Phenylketonuria and cerebrotendinous xanthomatosis come next: DisMech step edges reach 25 of 26 and 48 of 48 of
their phenotypes, but they have 17 and 11 steps and 36 and 67 symptoms. The gap to close for each: a skeleton model (`dismech_skeleton.py`, as G3.3
built for cholera, malaria and cystic fibrosis, which are not yet registered as models), then one sound quote per link.
DisMech's phenotypes are not the HPO checklist, so some checklist symptoms will still need a link of their own.

## G3.10: rheumatoid arthritis baseline

**Every checklist and the model came from imports; nothing was curated by hand.** G3.1 and G3.1b had already
imported RA's four checklists and G3.3 had compiled its DisMech skeleton, so G3.10 registers the skeleton as RA's model
(`data/diseases/lean_models.json`, a default build root in `lakefile.toml`) and lets `g3.py` read it.

| checklist | import (pin) | rows | items counted | in the model | covered |
|---|---|---|---|---|---|
| symptoms | HPO `phenotype.hpoa` v2026-12-09, RA and its MONDO v2026-12-01 subtypes | 84 | 45 (of 74 terms; frequent or no frequency) | 8 | 0 |
| genes | Open Targets 26.09, genetic association at least 0.7 (GenCC and ClinGen have no Definitive or Strong RA gene) | 72 | 72 | 12 | 0 |
| treatments | ChEMBL 37 indications, phase 4, MeSH D001172 | 55 | 55 | 0 | 0 |
| steps | DisMech `Rheumatoid_Arthritis.yaml`, commit 6785e66 | 16 | 16 | 16 | 0 |

"In the model" means the skeleton has an entity for the item: symptoms and genes by exact HPO and HGNC id, steps by
DisMech step name (new in `g3.py`: a skeleton step is the checklist step of the same name, so no mapping file is
needed; a mapping row still wins). `uv run python scripts/coverage/g3.py --disease rheumatoid_arthritis` lists them.

**Why every share is 0.** The skeleton has 12 unsigned links and no statement, so no link carries a quote. Quotes
alone would not help steps or symptoms: all 12 DisMech links run step to step, none to a symptom, so no chain reaches
a symptom (Parkinson's DisMech file had 14 links to symptoms). RA needs step-to-symptom links before G3.8c's search.

**Candidates already imported, not yet in the model.** G3.12 joins 34 of the 55 drugs to an RA step through their
ChEMBL target (`chembl_target_steps.tsv`, 7 of 16 steps reached). DisMech names a gene on 9 steps (23 genes, 12 on
the checklist).

**Checklist quirks, left as imported.**
- 9 of the 45 symptom terms come only from psoriasis-related juvenile idiopathic arthritis (ORPHA:85436,
  MONDO:0019436), which MONDO files under RA: nail pits, psoriasiform dermatitis, dactylitis, enthesitis, oligoarthritis
  and 4 more. 20 come only from Felty syndrome, a true RA form. 16 come from RA itself (OMIM:180300), one of them the
  term "Rheumatoid arthritis" (HP:0001370).
- 6 ChEMBL rows rest on a DailyMed label alone and are not RA drugs as such: esomeprazole and famotidine (stomach
  protection in combined NSAID products), isopropyl alcohol, trientine, prasterone, and diflunisal (an NSAID, so
  plausible).
- The genes are association signals, not Mendelian causes (G3.1b's meaning for diseases with no Mendelian gene).

## G3.10b: rheumatoid arthritis, step-to-symptom links

**Step out (rule 4): nothing to import.** DisMech's RA file (commit 6785e66) has 32 phenotype entries and none names a
causing step: the only structured edge is symptom to symptom (symmetric polyarthritis to joint deformity and reduced
mobility). 21 entries carry a free-text note that hints at a cause ("synovial hypertrophy and effusion leading to joint
swelling", "driven by IL-6/hepcidin axis"); those notes chose the step below where they exist. HPO's annotation file
gives disease, term, frequency and onset, no cause, and cites 3 papers for all 16 RA terms (general reviews, not read
as seeds: Parkinson's HPO seeds settled 0 of 25 links, G3.13). So the links are written by hand, as G3.13's were.

**Links: 24 of the 45 counted symptoms** (`data/evidence/rheumatoid_arthritis_symptom_links.json`), each *step raises
symptom*, from 8 of the 16 steps. Each join is the statement alone (`lit`): RA's 12 DisMech step-to-step links have no
statement yet (G3.10c), so no chain leads into a step. New symptom entities are in
`BioLean/Lib/Diseases/RheumatoidArthritis/SymptomEntities.lean`; no core change.

| step (DisMech) | symptoms linked |
|---|---|
| inflammatory cytokine production (2) | arthritis, fatigue, anemia, joint stiffness, weight loss, fever, raised ESR |
| synovial hyperplasia (6) | joint swelling, swan neck deformity, interphalangeal joint erosions, digital flexor tenosynovitis, osteolysis |
| B cell and plasma cell responses (11) | vasculitis, rheumatoid factor, subcutaneous nodule, low neutrophil count |
| autoimmune response (1) | lymphadenopathy, polyarticular arthritis, synovitis |
| cartilage and bone destruction (7) | abnormal joint morphology, limitation of joint mobility |
| JAK/STAT signalling (8) | raised C-reactive protein |
| neutrophil extracellular trap formation (10) | anti-citrullinated protein antibody (ACPA) positivity |
| central sensitization (16) | arthralgia |

**The 21 symptoms with no link, and why.**
- 8 are infections of Felty syndrome (recurrent infections, respiratory infections, pneumonia, sinusitis, otitis media,
  pharyngitis, rhinitis, immunodeficiency): their cause is the low neutrophil count, a symptom, not a step. They need a
  symptom-to-symptom link.
- 3 are a step or the disease itself: autoimmunity (step 1), abnormality of tumour necrosis factor secretion (step 2),
  and the term "Rheumatoid arthritis". A mapping row, not a causal link, would say so.
- 8 come only from psoriasis-related juvenile idiopathic arthritis and are not RA signs (pruritus, nail pits,
  psoriasiform dermatitis, finger and toe dactylitis, oligoarthritis, enthesitis, antinuclear antibody positivity).
- 2 have no clear step: splenomegaly and abnormal lymphocyte morphology (Felty syndrome).

So the ceiling with this model is 35 of 45 (78 percent) even if every link and the infection links are found; 90
percent needs the psoriasis rows dropped (Blocked on Dan).

**Search (2026-12-12): the first 12 links** (the 8 checklist symptoms the skeleton already had, plus arthralgia,
C-reactive protein, ACPA and rheumatoid factor), 24 papers each, pending route: Sonnet subagents wrote queries and
extracted (12 and 48 calls), Haiku subagents checked (31 calls). No person has checked the marks; this agent
(Fable 5.2) read all 10 sound quotes against the rule of G3.13 (the quote names the step and the symptom itself) and
kept them all.

| | before | after |
|---|---|---|
| symptoms at the 2-paper bar | 0 of 45 | **3 of 45 (6.7 percent)** |
| steps on a derivation to a symptom | 0 of 16 | **3 of 16 (18.8 percent)** |
| rheumatoid arthritis's lowest share | 0 | 0 (genes and treatments, not started) |

- **Joined (3):** anemia (cytokine production, 2 papers), ACPA positivity (NET formation, 2 papers), rheumatoid factor
  (B cell and plasma cell responses, 3 papers). Steps 2, 10 and 11 are now covered.
- **One paper short (2):** arthritis (cytokines; 2 sound quotes, both from one paper) and vasculitis (immune complexes).
- **No sound quote (7):** joint swelling, abnormal joint morphology, swan neck deformity, fatigue, lymphadenopathy,
  arthralgia, raised C-reactive protein. The checker turned down associations (central pain "strongly linked to pain
  persistence"), treatment effects ("blocking the IL-6 pathway can improve anemia") and neighbours (joint swelling as
  the "reflection of synovial membrane inflammation", which names inflammation, not hyperplasia).
- **Low yield from extraction.** 288 papers gave 31 quotes (all found word for word), 2.6 a link; Parkinson's symptom
  run gave 5.5 a link. The 12 Sonnet subagents answered 4 calls each in 17 to 47 seconds, on batches of 94 to 311 KB,
  so some probably skimmed. A rerun of extraction with smaller batches (1 or 2 calls) may find more before reading deeper.
- **Cautions.** 8 of the 10 kept quotes are from papers dated 2026 and 7 are from reviews, as for Parkinson's. The
  rheumatoid factor link is close to a definition (plasma cells secrete antibody). One anemia quote is a background
  sentence in a human study and is about anemia of chronic disease in general, not RA alone.
- Europe PMC was slow: fetching the 12 links' papers took about 25 minutes.

Rerun (cached, so free):

    uv run python scripts/evidence/link_evidence.py run --links data/evidence/rheumatoid_arthritis_symptom_links.json \
        --ids S-jointSwelling,S-arthritis,S-jointDeformity,S-swanNeck,S-fatigue,S-anemia,S-vasculitis,S-lymphadenopathy,S-arthralgia,S-crp,S-acpa,S-rf \
        --out data/evidence/rheumatoid_arthritis/symptoms --checker-model haiku --pending FILE \
        --lean BioLean/Lib/Diseases/RheumatoidArthritis/SymptomStatements.lean
    uv run python scripts/diseases/render_joins.py data/evidence/rheumatoid_arthritis_symptom_links.json \
        BioLean/Lib/Diseases/RheumatoidArthritis/SymptomStatements.lean BioLean/Lib/Diseases/RheumatoidArthritis/SymptomJoins.lean
    scripts/dev/lake.sh build BioLean.Lib.Diseases.RheumatoidArthritis.SymptomJoins
    uv run python scripts/coverage/g3.py --disease rheumatoid_arthritis

## G3.10d: rheumatoid arthritis, the symptom search finished

**Route.** All through the pending route, answered by subagents (no `claude` CLI, no Sonnet): Opus 5.5 read the papers
for quotes (batches of 2 calls) and wrote the queries for the new links, Haiku 5.5 checked (batches of 4), Opus 5.5
rechecked every quote Haiku marked sound (`data/evidence/rheumatoid_arthritis/symptoms-opus/`), G3.10b's 10 included.
Opus's turn-downs are in `symptoms/rejected.tsv`, now one row per quote (a new optional `quote` column), so a paper with
another kept quote keeps it.

- **The 9 searched but unjoined links:** the Sonnet queries (and so the papers) were kept; Opus reread the same 24
  papers and 24 more (`--extractor-model opus --keep-earlier --max-papers 48`, both new in `link_evidence.py`; Sonnet's
  18 quotes on these links were kept and checked again from the cache). Opus added 49 quotes: 13 on the same 24
  papers (2 sound) and 36 on papers 25 to 48. So G3.10b's guess that the 4-call Sonnet batches skimmed explains little;
  reading further is what found the new papers.
- **The 12 unrun links:** Opus queries and extraction at 24 papers; the 10 still short read to 48.

| | before (G3.10b, G3.8c) | after |
|---|---|---|
| symptoms at the 2-paper bar | 3 of 45 (6.7 percent) | **10 of 45 (22.2 percent)** |
| genes | 7 of 72 (9.7) | 7 of 72 (9.7) |
| treatments | 30 of 55 (54.5) | 30 of 55 (54.5) |
| steps on a derivation to a symptom | 3 of 16 (18.8) | **4 of 16 (25.0)** |
| rheumatoid arthritis's lowest share | 6.7 percent (symptoms) | **9.7 percent (genes)** |

- **Joined (7 new):** arthritis (cytokines, 4 papers), vasculitis (B and plasma cells, 4: immune complexes of RF and
  other autoantibodies), fever (3), weight loss (2), joint stiffness (2: the morning cytokine surge), low neutrophil count
  (B and plasma cells, 3: anti-neutrophil and anti-G-CSF antibodies), osteolysis (synovial hyperplasia, 2: pannus
  erodes bone). Osteolysis covers step 6, synovial hyperplasia.
- **One paper short (7):** abnormal joint morphology, raised CRP, raised ESR, synovitis, limitation of joint mobility,
  subcutaneous nodule; all read 48 papers. **No sound quote (8):** joint swelling, swan neck deformity, fatigue,
  lymphadenopathy, arthralgia (23 quotes, all associations or treatment effects), polyarticular arthritis, erosions of
  the interphalangeal joints, digital flexor tenosynovitis. The last two had almost no causal literature in Europe PMC.
- **Opus kept 35 of Haiku's 40 sound quotes** (all 10 of G3.10b's). Turned down: IL-1 "inflammation" with no joint
  named (2), "inflammatory responses" in arthritis models (1), a drug-induced lung nodule for a subcutaneous nodule (1),
  granulocyte destruction without naming neutropenia (1).
- **Cautions.** 25 of the 35 kept quotes are from papers dated 2026 and 25 are reviews. Several state the cytokine to
  symptom step outside RA (fever from tumour necrosis, weight loss in cancer cachexia, IL-1 fever in mice, CRP in liver
  fibrosis); the neutropenia quotes are about Felty syndrome and autoimmune neutropenia; one vasculitis quote is about
  lupus-type immune complexes in general. No person has checked the marks.
- **Cost:** 160 Opus extraction calls, 12 query calls, 130 Haiku checks, 40 Opus rechecks, all by subagents (about 4.5
  million subagent tokens); Europe PMC took about 11 minutes per 9 links for papers 25 to 48.

Rerun (cached, so free):

    L=data/evidence/rheumatoid_arthritis_symptom_links.json; D=data/evidence/rheumatoid_arthritis/symptoms
    COMMON="--links $L --out $D --checker-model haiku --rejected $D/rejected.tsv --pending FILE \
        --lean BioLean/Lib/Diseases/RheumatoidArthritis/SymptomStatements.lean"
    # G3.10b's 12 links: the command above under "G3.10b", then the 9 unjoined reread:
    uv run python scripts/evidence/link_evidence.py run $COMMON --searcher-model sonnet --extractor-model opus \
        --keep-earlier --max-papers 48 --ids S-jointSwelling,S-arthritis,S-jointDeformity,S-swanNeck,S-fatigue,S-vasculitis,S-lymphadenopathy,S-arthralgia,S-crp
    # the 12 new links at 24 papers, then the 10 short ones at 48:
    uv run python scripts/evidence/link_evidence.py run $COMMON --searcher-model opus \
        --ids S-jointStiffness,S-weightLoss,S-fever,S-esr,S-polyarthritis,S-synovitis,S-ipErosions,S-tenosynovitis,S-osteolysis,S-limitedMobility,S-nodule,S-neutropenia
    uv run python scripts/evidence/link_evidence.py run $COMMON --searcher-model opus --keep-earlier --max-papers 48 \
        --ids S-jointStiffness,S-esr,S-polyarthritis,S-synovitis,S-ipErosions,S-tenosynovitis,S-osteolysis,S-limitedMobility,S-nodule,S-neutropenia
    # Opus recheck of every Haiku-sound quote; its turn-downs go to $D/rejected.tsv (one row per quote)
    uv run python scripts/evidence/link_evidence.py check --links $L --quotes $D-opus/haiku-sound.tsv --out $D-opus --checker-model opus
    uv run python scripts/diseases/render_joins.py $L BioLean/Lib/Diseases/RheumatoidArthritis/SymptomStatements.lean \
        BioLean/Lib/Diseases/RheumatoidArthritis/SymptomJoins.lean
    uv run python scripts/coverage/g3.py --disease rheumatoid_arthritis

## G3.8c: rheumatoid arthritis, genes and treatments

**Step out (rule 4).** ChEMBL's mechanism of action gives drug to target for 50 of the 55 checklist drugs, and G3.12
(`chembl_target_steps.tsv`) gives 34 of them a candidate step. DisMech names a gene on a step for 9 checklist genes
(PTPN22, CTLA4 on the autoimmune response; STAT4, IL6R, TYK2 on JAK/STAT signalling; TNFAIP3, REL on NF-kB activation;
PADI4 on NET formation; PADI2 on mucosal origins). Open Targets gives gene to disease only. None gives a quote, so the
quotes come from the G3.5 search, as for Parkinson's.

**The links** (`data/evidence/rheumatoid_arthritis_join_links.json`; drug entities in
`BioLean/Lib/Diseases/RheumatoidArthritis/JoinEntities.lean`, each with its `CHEMBL.COMPOUND` id, which `g3.py` now
matches without a mapping row). The narrowest G3.12 step is "inflammatory cytokine production" (GO:0001816, 22
proteins) for 33 of the 34 joined drugs, reached mostly by `regulates`: a candidate, not a mechanism. Where the
ChEMBL target says more, the link follows the target:

| class (ChEMBL action and target) | drugs | step or symptom | sign |
|---|---|---|---|
| TNF-alpha inhibitors, IL-6 receptor antagonists, IL-1 receptor antagonist, JAK inhibitors | 12 | step 8 (Lean process: cytokine-mediated signalling, GO:0019221; DisMech names it JAK/STAT) | lowers |
| glucocorticoid receptor agonists; hydroxychloroquine (TLR7, TLR9); methotrexate; sulfasalazine; auranofin | 14 | step 2, inflammatory cytokine production | lowers |
| abatacept (CD80, CD86), cyclosporine (cyclophilin), leflunomide (DHODH), azathioprine | 4 | step 1, autoimmune response (T-cell activation, lymphocyte proliferation) | lowers |
| rituximab (CD20) | 1 | step 11, B cell and plasma cell responses | lowers |
| cyclooxygenase inhibitors (NSAIDs) | 18 | arthralgia (a symptom; no step is prostaglandin synthesis) | lowers |
| penicillamine (copper chelator) | 1 | rheumatoid factor positivity (a symptom) | lowers |

Step 8 is cut from G3.12's join as broad (GO:0019221 has more than 1 percent of proteins), which is why the cytokine
blockers' narrowest G3.12 step is step 2; TNF signalling is not JAK/STAT, but the step's Lean process covers it.
**Not linked (5):** esomeprazole and famotidine (stomach protection in combined NSAID products), isopropyl alcohol,
trientine and prasterone: label rows with no RA mechanism (G3.10), so the treatments ceiling is 50 of 55 (91 percent).

**Genes (12 links):** the 9 DisMech genes on their DisMech step, plus BACH2 and ETS1 (restrain effector and Th17 T
cells: step 1) and IRF4 (plasma cell differentiation: step 11), the other checklist genes already in the skeleton.
Sign by G3.8's convention (the gene's normal product). The other 60 checklist genes are association signals with no
entity in the model yet.

**Search (2026-12-12): all 62 links**, pending route, Haiku 5.5 subagents for every role: queries (batches of 10),
extraction (batches of 2 calls, as G3.10b advised: no skimming), checker (batches of 4). 12 papers per link, then 24
for the 14 links one paper short. 302 quotes, all found word for word in their paper; Haiku marked 142 sound. This
agent (Opus 5.5) read every sound quote and rejected 3 (`data/evidence/rheumatoid_arthritis/joins/rejected.tsv`):
two IL6R quotes about tocilizumab, not the gene, and one oxaprozin quote about a rat tablet test. 139 kept; 126 in
Lean (one per paper per link) on 46 statements. No person has checked the marks.

| | before | after |
|---|---|---|
| treatments at the 2-paper bar | 0 of 55 | **30 of 55 (54.5 percent)** |
| genes at the 2-paper bar | 0 of 72 | **7 of 72 (9.7 percent)** |
| symptoms | 3 of 45 | 3 of 45 (6.7 percent) |
| steps | 3 of 16 | 3 of 16 (18.8 percent) |
| rheumatoid arthritis's lowest share | 0 (genes, treatments) | **6.7 percent (symptoms)** |

- **Treatments joined (30):** all 12 cytokine blockers (5 TNF inhibitors, tocilizumab, sarilumab, anakinra, 4 JAK
  inhibitors); rituximab; abatacept, cyclosporine, leflunomide, azathioprine; methotrexate, hydroxychloroquine,
  sulfasalazine, auranofin; prednisolone, dexamethasone, dexamethasone phosphate, methylprednisolone acetate; and 5 of
  the 18 NSAIDs on arthralgia (nabumetone, fenoprofen, etodolac, celecoxib, naproxen).
- **One paper short (6):** oxaprozin, ibuprofen, piroxicam, aceclofenac, methylprednisolone hemisuccinate,
  hydrocortisone. **No sound quote (14):** tolmetin, diclofenac, sulindac, meclofenamic acid, ketoprofen, meloxicam,
  indomethacin, valdecoxib, diflunisal, triamcinolone acetonide, cortisone acetate, prednisone, methylprednisolone,
  penicillamine.
- **NSAIDs are the hard class.** The papers Europe PMC ranks first are pharmacology, formulation and side-effect
  studies; few abstracts say the drug relieves joint pain. One RA pain meta-analysis (PMID 41108024) gives sound quotes
  *against*: ibuprofen and ketoprofen "showed little to no improvement in pain scores". Glucocorticoids by their parent
  name (prednisone, methylprednisolone) found no quote that names them and a cytokine; their esters fared better.
- **Genes joined (7):** PTPN22, CTLA4, BACH2 (autoimmune response); TYK2 (cytokine signalling); TNFAIP3 (NF-kB
  activation); PADI4 (NET formation); IRF4 (B and plasma cells). **One paper short:** IL6R (both rejected quotes were
  about tocilizumab), PADI2. **None:** ETS1, STAT4, REL.
- **Steps and symptoms do not move.** A treatment's statement alone joins it, and the gene statements are `lit`: RA's
  DisMech step-to-step links still have no statement (G3.10c), so nothing chains a gene through to a symptom.
- **Cautions.** 70 of the 139 sound quotes are from papers dated 2026 and 55 are from reviews, as for Parkinson's.
  Many mechanism quotes come from other diseases (hydroxychloroquine in a pig virus, auranofin in fatty liver,
  sulfasalazine in placenta): they state the drug's action, not its action in RA synovium.

Rerun (cached, so free; the 14 short links read 24 papers, the rest 12):

    uv run python scripts/evidence/link_evidence.py run --links data/evidence/rheumatoid_arthritis_join_links.json \
        --out data/evidence/rheumatoid_arthritis/joins --searcher-model haiku --checker-model haiku --max-papers 12 \
        --rejected data/evidence/rheumatoid_arthritis/joins/rejected.tsv --pending FILE \
        --lean BioLean/Lib/Diseases/RheumatoidArthritis/JoinStatements.lean [--ids SHORT_IDS --max-papers 24]
    uv run python scripts/diseases/render_joins.py data/evidence/rheumatoid_arthritis_join_links.json \
        BioLean/Lib/Diseases/RheumatoidArthritis/JoinStatements.lean BioLean/Lib/Diseases/RheumatoidArthritis/Joins.lean
    uv run python scripts/coverage/g3.py --disease rheumatoid_arthritis

Run `--ids` with the 14 short links (T-aceclofenac, T-anakinra, T-celecoxib, T-golimumab, T-hydrocortisone,
T-ketoprofen, T-methylprednisoloneAcetate, T-methylprednisoloneHemisuccinate, T-naproxen, T-oxaprozin, T-piroxicam,
G-IL6R, G-PADI2, G-TYK2) separately at `--max-papers 24`; a whole-file run at 24 would read 12 new papers for every link.
## G3.12d: the first small disease models (atypical HUS, sickle cell disease, hemophilia A)

**Each model is its DisMech skeleton, built and registered as G3.10 did for rheumatoid arthritis.**
`dismech_skeleton.py` takes the three by name after G3.3's pick (`SMALL_ADDED`; 23 skeletons, all compile), each is a
default build root and has an entry in `data/diseases/lean_models.json`. Nothing is hand-curated. Every share is still
0: the skeleton links are unsigned and carry no statement.

| disease | symptoms | genes | treatments | steps | skeleton links (to a symptom) | DisMech cited papers |
|---|---|---|---|---|---|---|
| atypical HUS | 0 of 21 (7 in the model) | 0 of 7 (7) | 0 of 1 (0) | 0 of 8 (8) | 19 (12) | 9 on 9 links |
| sickle cell disease | 0 of 28 (15) | 0 of 1 (1) | 0 of 7 (0) | 0 of 7 (7) | 33 (22) | none |
| hemophilia A | 0 of 24 (11) | 0 of 1 (1) | 0 of 19 (0) | 0 of 6 (6) | 19 (15) | 10 on 10 links |

"In the model" (in brackets) means the skeleton has an entity for the item, as in G3.10. Read-outs:
`uv run python scripts/coverage/g3.py --disease <slug>`.

- **aHUS is the nearest.** Its genes are all in the skeleton (7 of 7, THBD and DGKE included), and its one drug
  (eculizumab) has a candidate step (G3.12). Only 7 of its 21 counted symptoms are DisMech phenotypes: 6 of DisMech's 13
  (diarrhoea, seizures, stroke, schistocytosis, low haptoglobin, raised LDH) are not on the counted checklist, and HPO's 21 add terms DisMech has none for.
- **Sickle cell disease cites no paper on any of its 33 links**, so its search has no seeds (rule 4 gives nothing).
- No skeleton holds a drug, as for RA: treatments need G3.8's join links (`<slug>_join_links.json`).

### aHUS evidence (G3.12d, second half)

**aHUS: symptoms 0 to 4 of 21 (19.0 percent), steps 0 to 1 of 8; genes and treatment stay 0.** The 19 DisMech links
are signed on the skeleton's entities (`data/evidence/atypical_hemolytic_uremic_syndrome_links.json`): all raise,
except that two steps named for a loss carry the normal function's GO term (negative regulation of complement
activation; diacylglycerol kinase activity), so their claims are "lowers". DisMech's 9 cited papers were read first as
seeds (rule 4), then the G3.5 search (each link has `"need": 1`, so seeds settle it at 1 sound paper). Opus wrote
queries and extracted quotes, Haiku checked, Opus rechecked the 15 Haiku-sound quotes and turned down 1 (a quote
about "renal failure", not acute kidney injury; `rejected.tsv`). All model calls ran through the pending route.

- **10 of 19 links hold a sound quote** (14 quotes): C3 or factor B gain of function, DGKE loss, complement to C5b-9,
  C5b-9 to platelets, and renal thrombosis to acute kidney injury, end-stage renal disease, hypertension,
  microangiopathic haemolytic anaemia and schistocytes, and extrarenal TMA to seizures. Seeds settled 2 (C3 and factor
  B, DGKE); DisMech's shared review (PMID 40436118), cited on 5 links, gave none.
- **Covered: hypertension, acute kidney injury, microangiopathic haemolytic anaemia, stage 5 chronic kidney disease, and
  step 8 (renal microvascular thrombosis).** Schistocytes and seizures have a quote but are not on the counted checklist.
- **One link breaks the chain from the cause:** "platelet aggregation raises renal microvascular thrombosis" found no
  sound quote in 24 papers, nor did "loss of surface regulation raises pathway dysregulation" in 25. With the first
  alone, steps 2, 4, 5 and 6 would join through C3 gain of function (5 of 8). `skeleton_chains.py` keeps one longest
  chain per symptom, so a second root (DGKE, or loss of regulation once stated) needs one derivation per root. Papers say "thrombotic microangiopathy of the kidney", not
  "platelet aggregation causes renal thrombosis".
- No quote for thrombocytopenia, proteinuria or haematuria (all on the checklist), nor diarrhoea, stroke or low
  haptoglobin.
- `scripts/diseases/skeleton_chains.py` (new) writes one derivation per stated link to a symptom, chained back through
  stated links to the first stated step; any small disease's skeleton can reuse it.

## G3.12f: hemophilia A and sickle cell disease, signed and searched

**Hemophilia A: symptoms 0 to 2 of 24 (8.3 percent), steps 0 to 3 of 6. Sickle cell disease: symptoms 0 to 10 of
28 (35.7 percent), steps 0 to 7 of 7. Genes (1 each) and treatments (19, 7) stay 0, so both lowest shares stay 0.**

**Step out first (rule 4).** G3.12d's aHUS links file came from a one-off generator. `scripts/diseases/skeleton_links.py`
now writes `data/evidence/<slug>_links.json` from the pinned DisMech file through `dismech_skeleton.convert`, so
names match the Lean skeleton. Its sign rule: DisMech reads every link "agent raises target"; a step whose own GO term
DisMech marks `DECREASED` ("Impaired Thrombin Generation" is GO's blood coagulation) is the normal function, so
each such end flips the sign. Rerun on aHUS, it gives all 19 of G3.12d's hand-made claims, names, texts and seeds
exactly (both "lowers"). `meaning` starts from the step names; a rerun keeps hand-written ones. Hemophilia A has 14
"lowers" (normal coagulation lowers bleeding); sickle cell has none.

**Search.** Pending route, subagents only: Opus queries and extraction (batches of 3 calls), Haiku checker, Opus
recheck of every Haiku-sound quote. `"need": 1`; hemophilia A's 10 DisMech PMIDs are seeds, sickle cell has none.
One Opus batch of 5 was refused once by a safety classifier (as in G3.12d); batches of 3 all went through.

| disease | links | papers read | quotes (all found word for word) | Haiku sound | Opus kept | links with a sound quote | chains |
|---|---|---|---|---|---|---|---|
| hemophilia A | 19 | 101 | 137 | 12 | 11, then 8 after review | 6 | 3 |
| sickle cell disease | 33 | 193 | 261 | 108 | 98, then 96 after review | 26 | 16 |

- **Hemophilia A.** Seeds settled 3 links (clot structure, TAFI to joint bleeding, hemarthrosis). Opus turned down a
  quote on acquired hemophilia A (an autoimmune inhibitor disorder, `rejected.tsv`). Codex's review of PR 101 turned
  down 3 more: "hemarthrosis is the most frequent manifestation of severe hemophilia", a case whose first sign was a
  frenulum bleed, and "PPH occurrence was not higher in the haemophilia group" (against). Each names the disease, not
  the unstable clot; the meanings had wrongly let a hallmark statement count. Covered: prolonged APTT, joint
  haemorrhage (through TAFI, a mouse study); steps factor VIII deficiency, impaired thrombin generation, defective
  TAFI activation. The unstable-clot step now leads to no stated symptom. **One link breaks the chain from factor VIII:** "intrinsic
  tenase dysfunction lowers thrombin generation" has no sound quote, so chains start at thrombin generation. No
  quote for 10 bleeding links (abnormal bleeding, bruising, muscle haematoma, after dental extraction or surgery,
  intracranial, menorrhagia, epistaxis, gastrointestinal): papers state "hemophilia causes bleeding", not "an unstable
  clot causes this bleed". The FVIII inhibitor link has a quote, but its symptom is not on the counted checklist.
- **Sickle cell.** Codex's review turned down both "jaundice" quotes: they say haemolysis raises bilirubin and gallstones,
  never jaundice (the meaning had let raised bilirubin stand in). Opus turned down 10 of 108, each for naming a neighbouring end (a fall in deformability, not
  sickling; "poor flow", not occlusion; acute, not chronic, organ injury; bone infarction, not avascular necrosis).
  No quote for jaundice, chest pain, priapism, avascular necrosis, chronic haemolytic anaemia, reticulocytosis, or
  dehydration to haemolysis (avascular necrosis since PR 130, below). **The skeleton has a loop** (sickling raises dehydration raises polymerisation raises
  sickling), so `skeleton_chains.py`'s longest run starts at dehydration, not at HbS polymerisation; every step still
  counts.
- **Unswap (PR 130): avascular necrosis covered, symptoms 10 to 11 of 28.** On the pending route a subagent had
  filed the Haiku answers for `vasoOcclusion__avascularNecrosis-03/-04` and `chronicHemolysis__pigmentGallstones-05/-06`
  under each other's keys (PR 126). Swapped back and rerun from cache, AVN-03 ("AVN ... resulting from recurrent
  vaso-occlusive episodes and chronic microvascular ischemia", PMID 42044072) is Haiku-sound and Opus kept it; AVN-04
  ("bone infarction and structural collapse") is unsound, as Opus said before. The gallstones pair are both sound
  either way. To find a call's cache file, rebuild its prompt: run the search on the link with `--ids` into a scratch
  `--out` and log `ModelCalls.path` for each checker call.
- **Genes stay 0:** F8 and HBB are in the skeletons but no link joins a gene to its first step (G3.8's join links).
  Treatments need G3.8's join links too.

    uv run python scripts/diseases/skeleton_links.py hemophilia_a      # keeps hand-written meanings
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/hemophilia_a_links.json \
        --out data/evidence/hemophilia_a/links --searcher-model opus --checker-model haiku \
        --rejected data/evidence/hemophilia_a/rejected.tsv --lean BioLean/Lib/Diseases/HemophiliaA/Statements.lean
    uv run python scripts/diseases/skeleton_chains.py data/evidence/hemophilia_a_links.json \
        BioLean/Lib/Diseases/HemophiliaA/Statements.lean BioLean/Lib/Diseases/HemophiliaA/Chains.lean

## G3.12i: hemophilia A's bleeding links, tightened and searched

**No change to the measure: symptoms stay 2 of 24 (8.3 percent). The fresh, tightened clot-level search found
no sound quote for congenital hemophilia A on any of the 12 "unstable fibrin clot formation" -> bleed links,
nor on "intrinsic tenase dysfunction -> impaired thrombin generation". The question of a direct
factor-VIII-deficiency -> bleed link is written up for Dan (below).**

**Step 1, tighten the 12 meanings.** The 12 `unstableFibrinClotFormation__*` meanings used to end "a statement that
hemarthrosis is the main bleeding manifestation of hemophilia counts" and, for the others, "tie hemophilia A (or
factor VIII deficiency) to [bleed]" — i.e. a disease-level or hallmark statement counted. Rewritten (G3.12i) so each
quote must name the clot-level defect (an unstable, weak, porous or prematurely lysed clot, or impaired fibrin clot
formation / poor clot stability) **as the cause** of that bleed; a disease-level or hallmark statement no longer
counts. The meaning drives the searcher's queries, the extractor and the checker, so one edit both steers the search
to clot-level evidence and tightens the bar.

**Step 3, Reactome / GO-CAM for the tenase link.** The repo's Reactome import is immunology-only (no coagulation
cascade). Live Reactome has the intrinsic tenase reaction R-HSA-158164 ("factor X -> factor Xa (VIIIa:IXa catalyst)"),
but it cites one 1990 paper (PMID 2110473, normal FX-activation kinetics) on the **normal** reaction; it does not state
the loss-of-function claim "tenase dysfunction lowers thrombin generation", and a kinetics paper yields no quote the
checker can accept. Added 2110473 as a seed only; it gave nothing sound.

**Search (2026-12-16), pending/direct route, subagents' method:** Opus queries + extraction, Haiku checker,
`--max-papers 16`, then **Opus recheck of every Haiku-sound quote**. 13 links (the 12 bleeds + the tenase link).

| link | papers | quotes | Haiku sound | Opus kept |
|---|---|---|---|---|
| intrinsicTenaseDysfunction -> impairedThrombinGeneration | 18 | 8 | 2 | **0** |
| unstableFibrinClotFormation -> prolongedBleeding | 17 | 3 | 2 | **0** |
| the other 11 unstableFibrinClotFormation -> bleed links | ~16 each | 0–3 | 0 | 0 |

- **The only two clot-level / mechanism quotes found are from ACQUIRED hemophilia A, so the Opus recheck turns both
  down.** PMID 42291955 ("Idiopathic Acquired Hemophilia A With High-Titer Factor VIII Inhibitor", a case report):
  "the intrinsic tenase complex fails to assemble, resulting in a marked deficiency of thrombin production". PMID
  42948504 ("Refractory Obstetric Hemorrhage ... Acquired Hemophilia", a postpartum case report): "hyperfibrinolysis
  ... suggesting clot instability and an additional contribution to ongoing clinical bleeding". Acquired hemophilia A
  is an autoimmune FVIII-inhibitor disorder, a neighbouring condition rather than the inherited hemophilia A
  (MONDO:0010602) this model is about — the exact standard G3.12f used to reject acquired-HA quotes
  (`rejected.tsv`). The mechanism is the same (FVIII absent vs neutralised), so Dan may choose to admit acquired-HA
  quotes for the *mechanistic* links (tenase, clot); he cannot for the *symptom* bar without blurring the two diseases.
- **The 11 site-specific bleed links (epistaxis, GI, intracranial, oral, muscle, menorrhagia, PPH, dental, surgery,
  bruising) found no clot-level quote at all.** Papers state the bleed as a manifestation of the disease, not of the
  clot. This confirms G3.12f: the literature speaks at disease level, not clot level, for these bleeds.
- Model unchanged: `Statements.lean` and `Chains.lean` are byte-identical to before. `g3.py`: symptoms 2/24, steps
  3/6, genes 1/1, treatments 17/19; lowest 8.3 percent.

**For Dan (Blocked on Dan): keep the mechanistic clot -> bleed shape, or add direct factor-VIII-deficiency -> bleed
links?** The DisMech skeleton routes every bleed through "unstable fibrin clot formation" (step 6). No paper grounds
that step -> bleed step for congenital HA, so only 2 of 24 symptoms count (prolonged aPTT, hemarthrosis — the latter
through a mouse TAFI study). 11 of 24 symptoms are *reachable* in the model. A direct link from factor VIII deficiency
(step 1) to each bleed would let the abundant disease-level statements ("hemophilia A presents with [bleed]") count,
plausibly raising symptoms from 2 to as many as ~11 of 24 (8.3 -> ~45.8 percent) and so lifting hemophilia A's lowest
share from 8.3 percent to roughly the steps level (3/6, 50 percent). The cost is epistemic: the claim becomes
"the disease causes the symptom", bypassing the mechanism, where every other disease here keeps the mechanistic chain.
Options: (a) keep the mechanistic shape, accept 2/24 as honest and sparse; (b) add direct factor-VIII-deficiency ->
bleed links and search at the disease level; (c) admit acquired-HA quotes for the mechanistic links only (grounds the
tenase link, lifts steps 3/6 -> 5/6, leaves symptoms at 2/24); (d) as (c), and also admit acquired-HA quotes on
clot -> bleed links (PMID 42948504 grounds unstable clot -> prolonged bleeding, HP:0001892, which is on the
checklist, so symptoms would rise above 2/24).

Rerun (cached, so free except new EPMC fetches):

    IDS=$(jq -r '[.links[].id | select(. == "intrinsicTenaseDysfunction__impairedThrombinGeneration"
        or startswith("unstableFibrinClotFormation__"))] | join(",")' data/evidence/hemophilia_a_links.json)
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/hemophilia_a_links.json \
        --out data/evidence/hemophilia_a/links --ids "$IDS" --searcher-model opus --checker-model haiku \
        --max-papers 16 --queries 4 --rejected data/evidence/hemophilia_a/rejected.tsv \
        --lean BioLean/Lib/Diseases/HemophiliaA/Statements.lean
    uv run python scripts/evidence/link_evidence.py review --links data/evidence/hemophilia_a_links.json \
        --out data/evidence/hemophilia_a/links --rejected data/evidence/hemophilia_a/rejected.tsv \
        --lean BioLean/Lib/Diseases/HemophiliaA/Statements.lean
    uv run python scripts/diseases/skeleton_chains.py data/evidence/hemophilia_a_links.json \
        BioLean/Lib/Diseases/HemophiliaA/Statements.lean BioLean/Lib/Diseases/HemophiliaA/Chains.lean

## G3.10c: rheumatoid arthritis, the DisMech step-to-step links

**Step out (rule 4).** DisMech cites 5 quotes on 4 of its 12 RA links (`data/evidence/rheumatoid_arthritis/dismech/`).
Through the checker first: 1 sound (PMID 27974664, leukotoxin A induces a NET-like release of hypercitrullinated
cargo); 3 are a list of RA features, an association or a "may trigger"; the 1 refuting snippet is not word for word in
its paper. The 2 cited papers were also read as seeds before any search.

**The links** (`data/evidence/rheumatoid_arthritis_step_links.json`): every DisMech link reads "agent raises target";
none is a brake. Each `meaning` says what the quote must name, so the checker turns down lists and drug effects.

**Search (2026-12-12).** Pending route, subagents only: Opus queries and extraction (batches of 2 calls, 24 papers a
link), Haiku checker, Opus recheck of every quote Haiku marked sound
(`data/evidence/rheumatoid_arthritis/steps-opus/`). 116 quotes, all found word for word; Haiku marked 51 sound, Opus
kept 39. This agent (Opus 5.5) read the rest and rejected 3 more, and Codex's review of PR 96 a fourth (`steps/rejected.tsv`, 14 papers in all). 28 kept
quotes in Lean, one per paper per link (`BioLean/Lib/Diseases/RheumatoidArthritis/StepStatements.lean`).

| link (agent raises target) | papers kept |
|---|---|
| hypoxic microenvironment raises glycolytic reprogramming | 4 |
| glycolytic reprogramming raises cytokine production | 2 |
| glycolytic reprogramming raises lactate signalling | 2 |
| lactate signalling raises synovial hyperplasia | 3 |
| lactate signalling raises cartilage and bone destruction | 2 |
| synovial hyperplasia raises cartilage and bone destruction | 2 |
| synovial cellular heterogeneity raises cartilage and bone destruction | 4 |
| mucosal dysbiosis raises neutrophil hypercitrullination | 2 |
| neutrophil hypercitrullination raises NET formation | 5 |
| neutrophil hypercitrullination raises B cell responses | 2 |
| cytokine production raises central sensitization | 0 (all 3 papers rejected: glial, not joint, cytokines) |
| epigenetic T cell dysregulation raises the autoimmune response | 0 (4 quotes, none sound) |

**Chains.** A step counts only on a derivation that ends at a symptom. `scripts/diseases/render_step_chains.py`
writes one derivation per path of stated links (each suffix too, since `g3.py` needs every link on it at the bar)
into `Chains.lean`: step links chained onto the symptom joins (G3.10b), with a gene join in front where one exists.
41 step chains and 15 gene chains compile (rendered after G3.10d merged, so on its 16 symptom statements).

| | before (main after G3.10d) | after |
|---|---|---|
| steps on a derivation to a symptom | 4 of 16 | **9 of 16 (56.2 percent)** |
| symptoms, genes, treatments | 10 of 45, 7 of 72, 30 of 55 | unchanged |
| rheumatoid arthritis's lowest share | 9.7 percent (genes) | 9.7 percent |

Against the numbers when the task was set (before G3.10d): symptoms 3 of 45, genes 7 of 72, treatments 30 of 55,
steps 3 of 16; G3.10c alone, on G3.10b's symptoms, gave steps 7 of 16.

- **New steps (5):** 3 hypoxic microenvironment and 4 glycolytic reprogramming (to anemia, arthritis, fever, joint stiffness and weight loss, via
  cytokines), 5 lactate signalling (to osteolysis, via synovial hyperplasia), 12 mucosal dysbiosis and 13 neutrophil
  hypercitrullination (to ACPA via NETs, to rheumatoid factor, vasculitis and low neutrophil count via B cells).
- **Gene chains.** 2 genes reach a symptom at the bar, but directly, with no step link: PADI4 (NETs to ACPA) and IRF4
  (B cells to rheumatoid factor, vasculitis, low neutrophil count). The only gene chain through a step link is PADI2 (mucosa, hypercitrullination, NETs
  or B cells), and PADI2's own join is one paper short. So **0 gene links chain through a step link at the bar**.
- **Why the destruction links do not count yet.** Cartilage and bone destruction and cellular heterogeneity (steps 7,
  15) lead only to destruction's symptoms (abnormal joint morphology, limited mobility), neither joined (G3.10f). They
  join free when one is: rerender `Chains.lean` then.
- **Opus's rejections (10 papers):** glycolysis-to-lactylation quotes from bone marrow cells, gastric cancer and
  Sjogren's glands, and a definition of lactylation; "may promote" and drug-only effects for lactate and bone; leukotoxin
  quotes that never name the periodontal infection as the source; and a list for hypercitrullination and ACPA. This
  agent added: 2 central pain quotes about cytokines made by glia in the brain, not the joint's cytokines, and 1 hedged
  "would activate" quote. Codex's review of PR 96 turned down the third central pain quote by the same rule (IL-6
  stimulating glial mediators in the central nervous system), so that link has no statement.
- **Cautions.** 24 of the 28 kept quotes are from reviews and 22 are dated 2026. Some are about related tissue, not
  RA synovium: osteoarthritis cartilage (lactate, PMID 42246181), macrophages in general (lactylation, 31645732). Two
  mucosa quotes name the bacterium (A. actinomycetemcomitans), not dysbiosis in general. No person has checked the marks.

Rerun (cached, so free):

    uv run python scripts/evidence/link_evidence.py check --links data/evidence/rheumatoid_arthritis_step_links.json \
        --quotes data/evidence/rheumatoid_arthritis/dismech/quotes.tsv --out data/evidence/rheumatoid_arthritis/dismech
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/rheumatoid_arthritis_step_links.json \
        --out data/evidence/rheumatoid_arthritis/steps --searcher-model opus --checker-model haiku --max-papers 24 \
        --rejected data/evidence/rheumatoid_arthritis/steps/rejected.tsv --pending FILE \
        --lean BioLean/Lib/Diseases/RheumatoidArthritis/StepStatements.lean
    uv run python scripts/evidence/link_evidence.py check --links data/evidence/rheumatoid_arthritis_step_links.json \
        --quotes data/evidence/rheumatoid_arthritis/steps-opus/quotes.tsv --out data/evidence/rheumatoid_arthritis/steps-opus \
        --checker-model opus
    uv run python scripts/diseases/render_step_chains.py \
        --steps data/evidence/rheumatoid_arthritis_step_links.json BioLean/Lib/Diseases/RheumatoidArthritis/StepStatements.lean \
        --symptoms data/evidence/rheumatoid_arthritis_symptom_links.json BioLean/Lib/Diseases/RheumatoidArthritis/SymptomStatements.lean \
        --joins data/evidence/rheumatoid_arthritis_join_links.json BioLean/Lib/Diseases/RheumatoidArthritis/JoinStatements.lean \
        --out BioLean/Lib/Diseases/RheumatoidArthritis/Chains.lean
    scripts/dev/lake.sh build BioLean.Lib.Diseases.RheumatoidArthritis.Chains
    uv run python scripts/coverage/g3.py --disease rheumatoid_arthritis


## G3.8d: rheumatoid arthritis, the last genes and treatments

**Step out first (rule 4): why 60 of the 72 checklist genes had no link.** None was searched and failed: they had no
link written, because the model had no entity for them (the DisMech skeleton names 12 checklist genes; G3.8c linked
those 12). The checklist is Open Targets genetic association (GWAS loci), and the join needs *gene acts on a step*.
What each source gives, asked live on 2026-12-12:

| source | gives per RA gene | use |
|---|---|---|
| GWAS Catalog (REST v2) | the study PMID of each association: 56 of 72 genes have 2 or more RA studies as mapped gene, 4 have 1, 12 none (the 12 come from Open Targets' other evidence) | association only; no step. Counts only if a gene may join the disease itself (Blocked on Dan) |
| Open Targets 26.09 | the same GWAS studies (L2G credible sets) plus literature co-mentions | association only |
| DisGeNET | gene to disease with PMIDs and sentences | now needs a licence key (the API answered 401); association only |
| ClinVar | germline variant to condition | RA is not Mendelian; no gene-to-step evidence |
| DisMech | papers per step, genes per step | already used: the 12 skeleton genes |
| **GO annotations (GOA, release 2026-08-05)** | **gene to process, with the PMID of the experiment** | **gene to step**: `scripts/diseases/gene_steps.py` |

`gene_steps.py` is G3.12's target-to-step join with the checklist gene in place of a drug's target: a human GO process
annotation that is a step's GO process, below it (`part`) or regulating it (`regulates`), broad processes cut as in
G3.12; the PMIDs of experimental annotations (EXP, IDA, IMP, IGI, IPI, IEP and the high-throughput codes) become seed
papers. It writes `data/diseases/joins/gene_steps.tsv` and a summary for every disease with genes and steps. For RA,
**29 of 72 genes reach a step, 26 by a curated annotation, 18 with an experimental PMID**; 43 reach no step at all
(no GO process of theirs is at or under one of RA's 9 steps with a specific GO term). Steps 6, 7, 11, 12 and 13 have no
GO process in DisMech, so a gene acting there (IRF4 on B cells) is not found this way.

**Links.** 10 new gene links on the GO-placed step, each with GO's papers as `seed_pmids`: IL12B, IL23R, IL12RB2,
GATA3, IRF5, TNFSF4, CCN4 (raise cytokine production, step 2); ICOS (raises the autoimmune response, step 1); NFKBIA
(lowers NF-kB activation, step 9); EOMES (raises leukocyte activation, step 15). STAT4, REL and IL6R keep their DisMech
step and gain GO's papers as seeds. (Since G3.4b, step 15, "Synovial Cellular Heterogeneity", is a local step, not leukocyte
activation: EOMES's claim reads "raises synovial cellular heterogeneity", while its quotes say leukocyte activation.) The gene entities are in `JoinEntities.lean`.

**Treatments: trial seeds.** `scripts/diseases/trial_seeds.py` asks Europe PMC for randomised trials of the drug in RA
whose abstract names a topic word, and adds their PMIDs as seeds: NSAIDs with `--topic pain,tenderness` (11 of 13 found
trials; meclofenamic acid and oxaprozin none), glucocorticoids with `--topic interleukin,cytokine,TNF --any-type`,
penicillamine with `--topic "rheumatoid factor"`.

**Search (2026-12-12/13), pending route, Haiku 5.5 subagents for every role** (queries, extraction in batches of 2
calls, checks): the 10 GO-placed genes, the 5 short or empty DisMech genes and the 6 short treatments at 48 papers
(`--max-papers 48`, cached papers free), the 14 treatments with no sound quote at 12 papers plus their trial seeds.
Haiku marked 83 new quotes sound; **Opus 5.5 rechecked all 83 and kept 72**
(`data/evidence/rheumatoid_arthritis/joins-opus/`); its 11 turn-downs are in `joins/rejected.tsv`, now one row per
quote (the `quote` column; G3.8c's 3 rows stay paper-level). Turned down: NSAID pain relief not said to be joint pain
or said of both drugs together (4), GATA3 in regulatory T cells, WISP1 with no cell named, ICOS stated only through
disease susceptibility or "this process", dexamethasone (not IkappaB-alpha) as the agent, IkappaB-alpha's mechanism
without the step, and an NK maturation subset for EOMES.

| | before (G3.8c, G3.10d) | after |
|---|---|---|
| genes at the 2-paper bar | 7 of 72 (9.7 percent) | **16 of 72 (22.2 percent)** |
| treatments | 30 of 55 (54.5) | **33 of 55 (60.0)** |
| symptoms | 10 of 45 (22.2) | 10 of 45 (22.2) |
| steps | 4 of 16 (25.0) | 4 of 16 (25.0) |
| rheumatoid arthritis's lowest share | 9.7 percent (genes) | **22.2 percent (genes and symptoms)** |

- **Genes joined (9 new):** IRF5 (13 papers), ICOS (7), TNFSF4 (6), NFKBIA (6), GATA3 (5), CCN4 (4), EOMES (3),
  IL12RB2 (2), and STAT4 (2, at 48 papers with its GO seed). 8 of the 10 GO-placed genes joined; IL12B and IL23R have
  1 paper each. IL12RB2 also has 2 papers against and EOMES and IL12B 1 each: the read-out marks them contested, and
  the bar counts supporting papers only. **Still short:** IL6R, PADI2, ETS1 (1 paper each at 48), REL (none).
- **Treatments joined (3 new):** aceclofenac (2 trial papers), methylprednisolone hemisuccinate (3), hydrocortisone
  (3). **One paper short:** oxaprozin, ibuprofen, piroxicam, tolmetin, ketoprofen, diflunisal; ibuprofen and
  ketoprofen also keep PMID 41108024's quote against. **None:** diclofenac, sulindac, meclofenamic acid, meloxicam,
  indomethacin, valdecoxib, triamcinolone acetonide, cortisone acetate, prednisone, methylprednisolone, penicillamine.
  Trial abstracts say a drug relieves "pain" in RA patients but rarely "joint pain", and the checker holds to the
  link's meaning; the glucocorticoids by parent name still find no paper naming the drug and a cytokine.
- **Cautions.** As for G3.8c, many gene quotes are from mouse or cell studies outside RA (IRF5 in macrophages, NFKBIA
  in cell lines); they state the gene's action on the step, not in RA synovium. No person has checked the marks.

Rerun (cached, so free):

    L=data/evidence/rheumatoid_arthritis_join_links.json; D=data/evidence/rheumatoid_arthritis/joins
    uv run python scripts/diseases/gene_steps.py
    uv run python scripts/diseases/trial_seeds.py $L "rheumatoid arthritis" T-tolmetin,T-oxaprozin,T-diclofenac,T-sulindac,T-meclofenamicAcid,T-ibuprofen,T-piroxicam,T-ketoprofen,T-meloxicam,T-indomethacin,T-valdecoxib,T-diflunisal,T-aceclofenac --topic pain,tenderness --n 6
    uv run python scripts/diseases/trial_seeds.py $L "rheumatoid arthritis" T-methylprednisoloneHemisuccinate,T-triamcinoloneAcetonide,T-cortisoneAcetate,T-hydrocortisone,T-prednisone,T-methylprednisolone --topic interleukin,cytokine,TNF --any-type --n 6
    uv run python scripts/diseases/trial_seeds.py $L "rheumatoid arthritis" T-penicillamine --topic "rheumatoid factor" --n 6
    COMMON="--links $L --out $D --searcher-model haiku --checker-model haiku --rejected $D/rejected.tsv --pending FILE \
        --lean BioLean/Lib/Diseases/RheumatoidArthritis/JoinStatements.lean"
    uv run python scripts/evidence/link_evidence.py run $COMMON --max-papers 48 --ids G-IL12B,G-IL23R,G-IL12RB2,G-GATA3,G-IRF5,G-TNFSF4,G-CCN4,G-ICOS,G-NFKBIA,G-EOMES,G-IL6R,G-PADI2,G-ETS1,G-STAT4,G-REL,T-oxaprozin,T-ibuprofen,T-piroxicam,T-aceclofenac,T-methylprednisoloneHemisuccinate,T-hydrocortisone
    uv run python scripts/evidence/link_evidence.py run $COMMON --max-papers 12 --ids T-tolmetin,T-diclofenac,T-sulindac,T-meclofenamicAcid,T-ketoprofen,T-meloxicam,T-indomethacin,T-valdecoxib,T-diflunisal,T-triamcinoloneAcetonide,T-cortisoneAcetate,T-prednisone,T-methylprednisolone,T-penicillamine
    uv run python scripts/evidence/link_evidence.py check --links $L --quotes $D-opus/haiku-sound.tsv --out $D-opus --checker-model opus
    uv run python scripts/diseases/render_joins.py $L BioLean/Lib/Diseases/RheumatoidArthritis/JoinStatements.lean \
        BioLean/Lib/Diseases/RheumatoidArthritis/Joins.lean
    uv run python scripts/coverage/g3.py --disease rheumatoid_arthritis

Trial seeds come from a live Europe PMC search, so a rerun of `trial_seeds.py` may add new trials; the links file
keeps the seeds used here.

## G3.10f: rheumatoid arthritis, the symptoms one paper short

**Step out first (rule 4).** Two seed sources looked usable; neither gave a quote.
- HPO's `phenotype.hpoa` cites two papers for RA's own rows (joint swelling, raised CRP and ESR): a Lancet seminar
  (PMID 27156434, abstract only) and StatPearls (28723028). Both were read as seeds for all 9 links below: no quote,
  as G3.10b expected. The Felty rows (joint morphology, mobility, nodule, synovitis) cite only Orphanet.
- DisMech's RA phenotypes cite papers for nodules and finger deformities, but as frequency or description ("the most
  common extra-articular manifestation"), not cause; joint swelling, joint deformity and reduced mobility cite none.
- `trial_seeds.py` finds trials by drug name; a trial says a drug lowers CRP or ESR, which every link's `meaning`
  turns down (a drug's effect on the symptom alone). Not used.

**Links.** The 7 short links gain `query_filter: PUB_TYPE:review`, which changes the searcher's prompt, so Opus wrote
new queries (4 a link) and the papers are new; quotes from G3.10d are kept (`--keep-earlier`). Two new links put a
second step on a sign, as CRP's and ESR's quotes suggested (both say IL-6 drives the acute-phase response):
*inflammatory cytokine production raises CRP* (`S-crpCytokines`, step 2) and *JAK/STAT signalling raises ESR*
(`S-esrJakStat`, step 8). A symptom may now have two links, from different steps.

**Search (2026-12-12/13), pending route, subagents only:** Opus queries and extraction (batches of 2 calls), Haiku
checks, Opus rechecks every Haiku-sound quote (`symptoms-opus/`). 24 reviews a link, then reviews 25 to 48 for the 7
still short. About 380 reviews gave only 28 new quotes; Haiku marked 10 sound and Opus kept all 10.

| | before (G3.8d) | after |
|---|---|---|
| symptoms at the 2-paper bar | 10 of 45 (22.2 percent) | **13 of 45 (28.9 percent)** |
| steps on a derivation to a symptom | 9 of 16 (56.2) | **13 of 16 (81.2)** |
| genes | 16 of 72 (22.2) | 16 of 72 (22.2) |
| treatments | 33 of 55 (60.0) | 33 of 55 (60.0) |
| rheumatoid arthritis's lowest share | 22.2 percent (genes and symptoms) | **22.2 percent (genes)** |

- **Joined (3):** abnormal joint morphology (destruction; osteoclasts "destroy articular cartilage and bone,
  resulting in joint stiffness and deformity", and a Korean review: bone erosion at the wrist, "as a result" the ulnar
  head displaces), raised CRP (two links at the bar: JAK/STAT with 2 papers, cytokines with 5), synovitis (autoimmune
  response, 2: plasma cells "secrete these autoantibodies, thereby driving synovial inflammation").
- **Steps (4 new):** 7 cartilage and bone destruction and 15 synovial cellular heterogeneity (via destruction), 8
  JAK/STAT signalling (CRP), 1 autoimmune response (synovitis). `Chains.lean` rerendered: 46 step chains and 69 gene
  chains (15 before: G3.8d's genes had not been chained). **EOMES is the first gene chained through a step link at the
  bar:** leukocyte activation (cellular heterogeneity) raises destruction raises abnormal joint morphology. The other
  6 chains through a step link are PADI2's, still one paper short at its own join. Genes stay 16 of 72: each chained
  gene had already joined.
- **Still one paper short (4):** joint swelling (now 1: "the synovial membrane proliferates, leading to swelling"),
  raised ESR (1, cytokines), limitation of joint mobility (1), subcutaneous nodule (1). **None:** JAK/STAT raises ESR
  (no quote in 50 reviews: reviews name CRP, not ESR, when they give the mechanism).
- **Cautions.** All 10 new quotes are from reviews, 9 dated 2026. 4 of the 5 cytokine-to-CRP papers are not about
  RA (obesity, pentraxins, cancer cachexia, lipoprotein(a)): they state the liver's response to IL-6 in general. One
  JAK/STAT-to-CRP quote is from a juvenile idiopathic arthritis review, the other from a liver fibrosis review. No
  person has checked the marks.
- **Cost:** 54 Opus extraction calls, 9 query calls, 28 Haiku checks, 10 Opus rechecks, by subagents (about 2.3
  million subagent tokens). `papers_read` in `summary.json` now counts this run's papers (seeds plus reviews), not
  G3.10d's 48 as well.

Rerun (cached, so free):

    L=data/evidence/rheumatoid_arthritis_symptom_links.json; D=data/evidence/rheumatoid_arthritis/symptoms
    COMMON="--links $L --out $D --checker-model haiku --rejected $D/rejected.tsv --pending FILE \
        --lean BioLean/Lib/Diseases/RheumatoidArthritis/SymptomStatements.lean --searcher-model opus --keep-earlier"
    uv run python scripts/evidence/link_evidence.py run $COMMON --max-papers 24 \
        --ids S-jointSwelling,S-jointDeformity,S-crp,S-crpCytokines,S-esr,S-esrJakStat,S-synovitis,S-limitedMobility,S-nodule
    uv run python scripts/evidence/link_evidence.py run $COMMON --max-papers 48 \
        --ids S-jointSwelling,S-crp,S-esr,S-esrJakStat,S-synovitis,S-limitedMobility,S-nodule
    # add the new Haiku-sound rows of $D/marks.tsv to $D-opus/haiku-sound.tsv, then
    uv run python scripts/evidence/link_evidence.py check --links $L --quotes $D-opus/haiku-sound.tsv --out $D-opus --checker-model opus
    uv run python scripts/diseases/render_joins.py $L BioLean/Lib/Diseases/RheumatoidArthritis/SymptomStatements.lean \
        BioLean/Lib/Diseases/RheumatoidArthritis/SymptomJoins.lean
    # then render_step_chains.py as under "G3.10c", and g3.py

The G3.10b and G3.10d commands above no longer run free for these 7 links: their `query_filter` changes the
searcher's prompt.
## G3.10h: rheumatoid arthritis, the last 4 symptoms one paper short

**Route.** The `claude` CLI ran again, so no pending route: Opus 5.5 wrote the queries and read the papers, Haiku 5.5
checked, and Opus 5.5 rechecked every quote Haiku marked sound (`symptoms-opus/`). The main thread (Opus) read every
kept quote too.

**Second steps, as the quotes pointed** (`data/evidence/rheumatoid_arthritis_symptom_links.json`, no review filter):

| link | step | papers read | sound papers |
|---|---|---|---|
| `S-limitedMobilitySynovium` synovial hyperplasia raises limitation of joint mobility | 6 | 49 | 1 |
| `S-noduleAutoimmune` the autoimmune response raises subcutaneous nodules | 1 | 24 | 1 (2 before the landing review) |
| `S-jointSwellingCytokines` inflammatory cytokine production raises joint swelling | 2 | 48 | 0 |
| `S-esrBCells` B cell and plasma cell responses raise the sedimentation rate (immunoglobulins, rouleaux) | 11 | 24 | 1 (2 before the landing review) |

`S-esr` (cytokines) lost its review filter and read primary papers: 51 papers in all, no new sound quote (its cached
queries ran out of new papers). ESR's own quotes name fibrinogen and immunoglobulins as what sets the rate, so the
plasma cell step was the second step to try, not IL-6 again.

**Papers found by one link, seeded into another.** Two quotes Haiku turned down for the synovium-to-mobility link state
another link's claim, and one nodule quote names immune complexes, which the plasma cell link accepts. Each paper was
added to that link's `seed_pmids` and read with `--max-papers 0`:
- 39396974 to `S-jointSwelling`: "destruction and synovial hyperplasia, thereby leading to joint pain, swelling and
  stiffness". **Joint swelling joins at 2 papers.**
- 18226189 to `S-limitedMobility`: "synovial inflammation, cartilage destruction and erosion of subchondral bone,
  eventually leading to a substantial loss of joint mobility". **Limitation of joint mobility joins at 2 papers.**
- 40787476 to `S-nodule`: Haiku marked it not sound for the plasma cell link (it names no B cell); it stays at 1.

| | before (main after G3.10e, PR 185) | after |
|---|---|---|
| symptoms at the 2-paper bar | 17 of 36 (47.2 percent) | **19 of 36 (52.8 percent)** |
| genes | 36 of 72 (50.0) | 36 of 72 (50.0) |
| treatments | 26 of 33 (78.8) | 26 of 33 (78.8) |
| steps on a derivation to a symptom | 13 of 16 (81.2) | 13 of 16 (81.2) |
| rheumatoid arthritis's lowest share | 47.2 percent (symptoms) | **50.0 percent (genes)** |

Without G3.10e's 4 Felty infections the same joins take symptoms from 13 to 15. `Chains.lean` rerendered: 51 step chains, 132 gene chains (8 through a step link).

- **Opus's recheck kept all 7 of Haiku's new sound quotes; the landing review (Opus 5.5) turned down 2**, in
  `symptoms/rejected.tsv`, so nodules and raised ESR stay one paper short:
  - `S-noduleAutoimmune`, 40787476: "Intra-osseous rheumatoid nodules result from immune complex-mediated tissue
    necrosis." Nodules inside bone are a neighbouring site, not subcutaneous nodules (D5); G3.10d turned the same quote
    down on `S-nodule` for the same reason.
  - `S-esrBCells`, 43101519: the ESR is "determined largely by fibrinogen and immunoglobulin concentrations". It names
    the rate, not a raised rate, and "determined by" gives no direction, so the quote does not state the link's raise.
  - Kept: the dog paper's quote (42991092), "Its elevation is mainly driven by erythrocyte aggregation, which is
    promoted by ... immunoglobulins". It names the raised rate and the direction; G3 has no human-only rule for
    symptom quotes (animal papers count as mechanistic, as for Parkinson's neuronal loss), and the sentence is general
    physiology citing earlier work, not a canine finding.
- **Cautions.** Both ESR quotes state the physiology in general: one is from a paper on dogs with kidney disease, the
  other from a review of ESR and CRP discordance in rheumatic diseases; neither names B or plasma cells, only the
  immunoglobulins they make. One nodule quote is about intra-osseous nodules, and both nodule quotes name immune
  complexes, which the plasma cell link also claims; the T cell (Th1 granuloma) quote from 2003 was marked not sound.
  The swelling and mobility quotes list RA's lesions together and say they lead to the symptom. 6 of the 7 quotes are
  from papers dated 2025 or 2026 (18226189 is from 2008). No person has checked the marks.
- **Cost:** about $5 of CLI calls (Opus searching and reading, Haiku checking; $4.86 in the first three runs) plus $0.20 for the Opus recheck.

Rerun (cached, so free):

    L=data/evidence/rheumatoid_arthritis_symptom_links.json; D=data/evidence/rheumatoid_arthritis/symptoms
    C="--links $L --out $D --checker-model haiku --rejected $D/rejected.tsv \
        --lean BioLean/Lib/Diseases/RheumatoidArthritis/SymptomStatements.lean --searcher-model opus --keep-earlier"
    uv run python scripts/evidence/link_evidence.py run $C --max-papers 24 \
        --ids S-limitedMobilitySynovium,S-noduleAutoimmune,S-jointSwellingCytokines,S-esrBCells,S-esr
    uv run python scripts/evidence/link_evidence.py run $C --max-papers 48 --ids S-limitedMobilitySynovium,S-jointSwellingCytokines
    uv run python scripts/evidence/link_evidence.py run $C --max-papers 72 --ids S-esr
    uv run python scripts/evidence/link_evidence.py run $C --max-papers 0 --ids S-jointSwelling,S-limitedMobility,S-nodule
    # add the new Haiku-sound rows of $D/marks.tsv to $D-opus/haiku-sound.tsv, then
    uv run python scripts/evidence/link_evidence.py check --links $L --quotes $D-opus/haiku-sound.tsv --out $D-opus --checker-model opus
    uv run python scripts/evidence/link_evidence.py review --links $L --out $D --recheck $D-opus --rejected $D/rejected.tsv \
        --lean BioLean/Lib/Diseases/RheumatoidArthritis/SymptomStatements.lean
    # then render_joins.py and render_step_chains.py as under "G3.10f" and "G3.10c", and g3.py

## G3.10i: rheumatoid arthritis, the 4 symptoms one paper short (nodules, raised ESR, pneumonia, otitis media)

**Route.** The standard G3.5 route through the `claude` CLI: Opus 5.5 wrote the queries and read the papers, Haiku 5.5
checked, and Opus 5.5 rechecked every quote Haiku marked sound (`symptoms-opus/`). The lead (Opus 5.5) read every kept
quote against D5. Five links got `query_filter: OPEN_ACCESS:y` (`S-recurrentPneumonia`, `S-chronicOtitisMedia`,
`S-nodule`, `S-noduleAutoimmune`, `S-esrBCells`; `S-nodule` had `PUB_TYPE:review`): open-access papers come with full
text, whose introductions state the general mechanism that abstracts leave out, and the new filter makes Opus write new
queries. Nodule seeds from a hand phrase search of Europe PMC (40290798, 40755468, 39070924, 37123690) and one pneumonia
seed (39768896). Two rounds: 48 papers a link, then 6 queries of 12 hits for the four still short (up to 120 papers).

**A fix on the way.** With full texts, one extraction prompt passed Linux's 128 KiB limit on a single command-line
argument and the CLI call failed (`Argument list too long`). `biolean/model_calls.py` now sends the prompt on stdin;
the cache key is unchanged, so every earlier cached reply still matches.

| link | papers read | sound papers before | after |
|---|---|---|---|
| `S-esrBCells` plasma cells' immunoglobulins raise the sedimentation rate | 48 | 1 | **2** |
| `S-noduleAutoimmune` the autoimmune response raises subcutaneous nodules | 104 | 1 | **2** |
| `S-nodule` B cell and plasma cell responses raise subcutaneous nodules | 69 | 1 | 1 |
| `S-recurrentPneumonia` neutropenia raises recurrent pneumonia | 120 | 1 | 1 |
| `S-chronicOtitisMedia` neutropenia raises chronic otitis media | 120 | 1 | 0 (landing audit, D5) |

| | before (main after G3.10h, PR 188) | after |
|---|---|---|
| symptoms at the 2-paper bar | 19 of 36 (52.8 percent) | **21 of 36 (58.3 percent)** |
| genes | 41 of 72 (56.9) | 41 of 72 (56.9) |
| treatments | 26 of 33 (78.8) | 26 of 33 (78.8) |
| steps on a derivation to a symptom | 13 of 16 (81.2) | 13 of 16 (81.2) |
| rheumatoid arthritis's lowest share | 52.8 percent (symptoms) | **56.9 percent (genes)** |

- **Joined (2):**
  - Raised ESR, 41798660 (an RA cohort from North India on what raises the ESR): "ESR is influenced by erythrocyte
    aggregation, which is driven primarily by acute-phase reactants such as fibrinogen and immunoglobulins. In
    inflammatory states, increased plasma protein concentrations promote rouleaux formation and accelerate
    sedimentation." It names immunoglobulins, the raised rate ("accelerate sedimentation") and the direction, which the
    G3.10h quote turned down ("determined by") did not. With the dog paper (42991092), 2 papers.
  - Subcutaneous nodule, 34248985 (184 ACPA-positive RA patients): "Immune complexes containing anti-α501-515cit
    antibodies and rheumatoid factors might be involved in the development of rheumatoid nodules". It names rheumatoid
    nodules (RA's subcutaneous nodules, as the kept 42005197 quote does) and the immune complexes. With 42005197, 2 papers.
- **Lead D5 turn-downs (`symptoms/rejected.tsv`), both kept by Opus:**
  - `S-noduleAutoimmune`, 39736915: leflunomide nodules in the lung, formed round rheumatoid factor in alveolar
    macrophages. A neighbouring site, not subcutaneous nodules, as G3.10h's intra-osseous quote.
  - `S-esrBCells`, 43101519: the G3.10h turn-down cut one sentence shorter ("determined largely by fibrinogen and
    immunoglobulin concentrations"); Haiku and Opus both passed the shorter form. Same reason: no raised rate, no direction.
- **Still one paper short (2).** Recurrent pneumonia: 120 papers; the only new quote with both ends, a clozapine review
  ("neutropenia, sialorrhea and Parkinsonian features may contribute to pneumonia risk", 39768896), Haiku turned down
  as hedged and one of three factors; a historical Kostmann pedigree (deaths from "sepsis, cellulitis or pneumonia") and
  a case where pneumonia followed iron overload also failed. Chronic otitis media: 120 papers; every new quote lists otitis
  media among neutropenia's infections ("predisposed to recurrent sinopulmonary infections, otitis media, ...") or names
  severe congenital neutropenia only by its abbreviation. A hand phrase search of open-access full texts found nothing
  better for either.
- **Otitis loses its one quote (landing audit, D5).** HPO's chronic otitis media has only "chronic" synonyms (chronic
  ear infection, chronic middle ear infection). Its one kept quote (41674730, G3.10e) is an acute mastoid and
  middle-ear infection during chemotherapy neutropenia: it names otitis media, the parent, not the chronic form. D5
  turns it down (`symptoms/rejected.tsv`), so the link has no statement (RA statements 126 to 125). The count does not
  change: otitis was already short. The meaning still says "otitis media (middle-ear infection)" and should be narrowed
  before any new search.
- **Landing audit of the two joins.** Nodule (34248985): the abstract's conclusion, after an association (high
  anti-α505-515cit levels with nodules, OR 2.71, 95 percent interval 1.00 to 7.16, p = 0.044). "Might be involved in
  the development of" is a hedged causal claim, not a bare correlation, and the meaning ("causes, drives, induces or
  underlies") takes hedged causal claims as G3.13f (micrographia "likely contributes to") and G3.16e (constipation)
  did. G2.18d's "may trigger" turn-down was a cell-function statement, a different bar. Kept, with the caution that the
  evidence under it is thin. ESR (41798660): names immunoglobulins, the raised rate ("accelerate sedimentation") and
  its direction ("increased plasma protein concentrations promote"); kept.
- **Cautions.** The nodule quote is the hedged conclusion of an association study (high anti-fibrin antibody levels go
  with nodules, OR 2.71, p = 0.044). The ESR quote states general physiology in an RA paper. No person has checked the
  marks.
- **Cost:** about $12 of CLI calls as the last run reports them (Opus searching and reading, Haiku checking), plus about
  $0.4 for the Opus recheck.

Rerun (cached, so free; the pneumonia seed 39768896 was added before the third command only, so the first two
read one paper more for that link if run again):

    L=data/evidence/rheumatoid_arthritis_symptom_links.json; D=data/evidence/rheumatoid_arthritis/symptoms
    R=BioLean/Lib/Diseases/RheumatoidArthritis
    C="--links $L --out $D --checker-model haiku --rejected $D/rejected.tsv --lean $R/SymptomStatements.lean \
        --searcher-model opus --keep-earlier --link-workers 4"
    uv run python scripts/evidence/link_evidence.py run $C --max-papers 48 \
        --ids S-recurrentPneumonia,S-chronicOtitisMedia,S-nodule,S-noduleAutoimmune,S-esrBCells
    uv run python scripts/evidence/link_evidence.py run $C --max-papers 96 \
        --ids S-recurrentPneumonia,S-chronicOtitisMedia,S-nodule,S-noduleAutoimmune
    uv run python scripts/evidence/link_evidence.py run $C --queries 6 --per-query 12 --max-papers 120 \
        --ids S-recurrentPneumonia,S-chronicOtitisMedia,S-nodule,S-noduleAutoimmune
    # add the new Haiku-sound rows of $D/marks.tsv to $D-opus/haiku-sound.tsv, then
    uv run python scripts/evidence/link_evidence.py check --links $L --quotes $D-opus/haiku-sound.tsv --out $D-opus --checker-model opus
    uv run python scripts/evidence/link_evidence.py review --links $L --out $D --recheck $D-opus --rejected $D/rejected.tsv \
        --lean $R/SymptomStatements.lean
    # then render_joins.py and render_step_chains.py as under "G3.10f" and "G3.10c", and g3.py

## G3.12e: atypical HUS, genes, eculizumab and the other symptoms

**aHUS lowest share 0 to 57.1 percent (symptoms, 12 of 21); genes 6 of 7, treatment 1 of 1, steps 8 of 8.** All model
calls through the pending route, answered by subagents: Opus 5.5 wrote the queries and read the papers (batches of 2
calls), Haiku 5.5 checked (batches of 4), Opus 5.5 rechecked every quote Haiku marked sound (`opus/`, `joins-opus/`)
and kept 86 of 98; its 12 turn-downs, and 1 more from the PR 99 review (DGKE, below), are in `rejected.tsv` and `joins/rejected.tsv`, one row per quote.

| | before (G3.12d) | after |
|---|---|---|
| symptoms (1 sound paper a link) | 4 of 21 (19.0 percent) | **12 of 21 (57.1)** |
| genes | 0 of 7 | **6 of 7 (85.7)** |
| treatments | 0 of 1 | **1 of 1** (eculizumab, 10 papers) |
| steps on a derivation to a symptom | 1 of 8 (12.5) | **8 of 8** |

- **Gene and drug joins** (`data/evidence/atypical_hemolytic_uremic_syndrome_join_links.json`, `JoinStatements.lean`,
  `Joins.lean`; eculizumab's entity in `JoinEntities.lean`): CFH, CD46, CFI on step 1 and CFB, C3 on step 2 (DisMech's
  steps), DGKE on step 3, THBD on step 1 by hand (thrombomodulin speeds factor I's inactivation of C3b). Eculizumab
  lowers step 5 (C5b-9), not the steps 2 and 4 G3.12 gave C5: its block is terminal. 3 to 6 papers a gene. **DGKE has none:** its one kept quote was a knockdown in Raw264.7 macrophages, and the step is DGKE activity in glomerular endothelium (the PR 99 review; Opus had turned down the same paper's abstract quote for that reason).
- **14 symptom links** for the checklist symptoms DisMech lacks, added to the main links file (so they chain):
  joined are abnormality of blood (systemic TMA, 3 papers), anaemia, raised creatinine (renal TMA), HUS (alternative
  pathway dysregulation, 6), abnormality of complement (loss of regulation, 4), low factor I (CFI, 3), low
  thrombomodulin (THBD, 2). Thrombocytopenia joins through the DisMech link (platelet consumption, 3 papers).
- **Not joined (9):** proteinuria, haematuria (DisMech links, 48 papers each), low C3, reduced complement, low factor B,
  raised LDH, raised urea, anuria, abnormality of metabolism (48 papers each). The checker wants the cause in the
  quote's own words; papers list these as features ("permanent activation of the alternative pathway with very low
  C3", "C3 levels are typically reduced ... reflecting alternative pathway activation"), which it reads as association.
  Low factor B had 2 Haiku-sound quotes; Opus turned both down (normal turnover; factor H loss, upstream of the step).
- **The broken link stays broken.** "Platelet aggregation raises renal microvascular thrombosis", searched again with
  renal TMA as the target, read 48 papers: 4 quotes, none sound (they name glomerular thrombi or TMA, not platelets).
  Its extrarenal twin also has none. So no chain runs from a cause through step 6 to a kidney symptom; steps 7 and 8
  join only through `lit` links whose agent is the step (abnormality of blood; AKI, ESRD, hypertension, MAHA, anaemia,
  creatinine). Steps 1 to 6 join on chains from a root to thrombocytopenia and HUS. Loss of regulation to
  dysregulation now has 1 sound paper (2 of 3 Haiku-sound quotes turned down by Opus).
- **One derivation per root** (`skeleton_chains.py`): a symptom link that several roots reach gets one chain each,
  named `<link>_from_<root>`. Thrombocytopenia has three (DGKE loss; loss of regulation; C3 gain of function), HUS two.
- **Cautions.** Steps 7 and 8 are one Lean entity (GO:0007596, G3.12g). Several joined symptoms are close to
  definitional (HUS from complement dysregulation, abnormality of complement from loss of regulation). Two gene-agent
  symptom links (CFI to low factor I, THBD to low thrombomodulin) follow G3.8's sign convention, so their claims read
  "CFI lowers decreased factor I". No person has checked the marks.
- **Cost:** about 130 Opus extraction calls, 22 query calls, 270 Haiku checks and 84 Opus rechecks, all by subagents
  (about 8 million subagent tokens).

Rerun (cached, so free; the 14 links the first command names read 48 papers, the rest 24):

    D=data/evidence/atypical_hemolytic_uremic_syndrome; LEAN=BioLean/Lib/Diseases/AtypicalHemolyticUremicSyndrome
    COMMON="--checker-model haiku --searcher-model opus --extractor-model opus --pending FILE"
    uv run python scripts/evidence/link_evidence.py run --links ${D}_links.json --out $D/links --rejected $D/rejected.tsv \
        $COMMON --keep-earlier --max-papers 48 --lean $LEAN/Statements.lean --ids SHORT_IDS
    uv run python scripts/evidence/link_evidence.py run --links ${D}_links.json --out $D/links --rejected $D/rejected.tsv \
        $COMMON --keep-earlier --lean $LEAN/Statements.lean --ids OTHER_NEW_IDS
    uv run python scripts/evidence/link_evidence.py run --links ${D}_join_links.json --out $D/joins \
        --rejected $D/joins/rejected.tsv $COMMON --lean $LEAN/JoinStatements.lean
    # Opus recheck of every Haiku-sound quote of this run: first rebuild $D/sound.tsv and $D/joins/haiku-sound.tsv
    # from the rows of $D/links/marks.tsv and $D/joins/marks.tsv with sound = yes, then
    uv run python scripts/evidence/link_evidence.py check --links ${D}_links.json --quotes $D/sound.tsv --out $D/opus \
        --checker-model opus --pending FILE
    uv run python scripts/evidence/link_evidence.py check --links ${D}_join_links.json --quotes $D/joins/haiku-sound.tsv \
        --out $D/joins-opus --checker-model opus --pending FILE
    # add Opus's turn-downs (sound = no) to $D/rejected.tsv and $D/joins/rejected.tsv, one row per quote, and run the
    # three `run` commands again so the Lean statements drop them
    uv run python scripts/diseases/skeleton_chains.py ${D}_links.json $LEAN/Statements.lean $LEAN/Chains.lean
    uv run python scripts/diseases/render_joins.py ${D}_join_links.json $LEAN/JoinStatements.lean $LEAN/Joins.lean
    uv run python scripts/coverage/g3.py --disease atypical_hemolytic_uremic_syndrome

SHORT_IDS: the 6 G3.12d links rerun (both platelet-to-TMA links, loss of regulation, thrombocytopenia, proteinuria,
haematuria) and the 8 new links still short (`metabolismAbnormality`, `increasedBUN`, `elevatedCreatinine`, `anuria`,
`abnormalLDH`, `reducedComplement`, `decreasedC3`, `decreasedFactorB`). OTHER_NEW_IDS: the other 6 new links.

## G3.8c: type 2 diabetes, genes and treatments

**Step out (rule 4).** As for RA: ChEMBL's mechanism of action gives drug to target
(`data/diseases/joins/type_2_diabetes_treatment_mechanisms.tsv`), the DisMech skeleton gives the steps, and no source
gives a quote, so the quotes come from the G3.5 search. Under PR 102's checklist rules the checklist has 41 treatments
(D6 dropped 7 DailyMed-only rows, among them tolbutamide, chlorpropamide and tolazamide, whose links went) and 243
genes (D12: Open Targets genetic association at 0.7 or more; it had 1, GCK). No drug's only mechanism is
"Diagnostic agent" (D13).

**The links** (`data/evidence/type_2_diabetes_join_links.json`, 35; drug entities in
`BioLean/Lib/Diseases/Type2Diabetes/JoinEntities.lean`). Each drug goes to the step its ChEMBL target acts on; the sign
follows the step's normal process (DisMech grounds each step on one):

| class (ChEMBL target) | drugs | step | sign |
|---|---|---|---|
| sulfonylureas, meglitinides (SUR1/Kir6.2) | 5 | 5, insulin secretion by beta cells | raises |
| GLP-1 receptor agonists, tirzepatide | 7 | 13, GLP-1 receptor activity | raises |
| DPP-4 inhibitors | 5 | 11, incretin axis dysfunction | lowers |
| SGLT2 inhibitors, alpha-glucosidase inhibitors, bromocriptine, colesevelam | 10 | 12, glucose homeostasis | raises |
| insulins (insulin receptor) | 4 | 4, insulin receptor signalling | raises |
| thiazolidinediones (PPAR-gamma) | 2 | 4, insulin receptor signalling | raises |
| metformin (complex I, mGPD) | 1 | 6, hepatic gluconeogenesis | lowers |
| GCK (gene) | 1 | 5, insulin secretion by beta cells | raises |

The first draft put the two thiazolidinediones on the symptom "insulin resistance" (HP:0000855). They now go to step 4:
under D14 a drug joined only to a symptom is reported apart, and improved insulin sensitivity is the step's output.
Every link is on a step, and GCK joins through a step (D1). **Not linked (7):** cyanocobalamin, fenofibrate,
finerenone, folic acid, irbesartan, omega-3-acid ethyl esters, ticagrelor: their indication is a complication, a blood
fat or a supplement, with no type 2 diabetes step. The treatments ceiling is 34 of 41 (83 percent).

**Search (2026-12-13), pending route, Haiku 5.5 subagents for every role** (extraction in batches of 2 calls, checks
in batches of 4): all links at 12 papers, then the short links at 24. On the 35 links that stay, Haiku marked 90 quotes
sound; **Opus 5.5 rechecked all 90 and kept 83** (80 for, 3 against; `data/evidence/type_2_diabetes/joins-opus/`). Its 7 turn-downs are in
`joins/rejected.tsv`, one row per quote: two textbook insulin-signalling quotes that never name the drug (human
insulin), a glipizide quote that only ranks rates, liraglutide "involvement" of GLP-1R in bone, acarbose damping glucose
swings in post-bariatric hypoglycaemia, insulin detemir's lower receptor affinity, and a GCK quote whose variant is not
said in the quote to lose function.

| | before | after |
|---|---|---|
| treatments at the 2-paper bar | 0 of 41 | **22 of 41 (53.7 percent)** |
| genes | 0 of 243 | **1 of 243 (0.4 percent)** |
| symptoms | 0 of 3 | 0 of 3 |
| steps | 0 of 13 | 0 of 13 |
| type 2 diabetes's lowest share | 0 | 0 (symptoms, steps) |

- **Joined (22 drugs):** glyburide, repaglinide, nateglinide; albiglutide, dulaglutide, lixisenatide,
  semaglutide, tirzepatide; sitagliptin, vildagliptin, alogliptin; bexagliflozin, canagliflozin, empagliflozin,
  acarbose, miglitol, bromocriptine, colesevelam; insulin icodec; rosiglitazone, pioglitazone; metformin. **GCK** (3
  papers).
- **One paper short (7):** glipizide, liraglutide, exenatide, linagliptin, ertugliflozin, dapagliflozin, sotagliflozin.
  **None (5):** glimepiride, saxagliptin, insulin glargine, insulin human, insulin detemir.
  The insulins are the hard class: papers describe insulin the hormone, not the named product.
- **Against (1 paper each):** glyburide (chronic glibenclamide in mice ends in impaired secretion), metformin
  (endogenous glucose production unchanged in one clamp study), colesevelam (no effect on postprandial glucose in a
  single-dose trial). Each still has 2 or more papers for.
- **Steps and symptoms do not move.** A treatment's statement alone joins it; type 2 diabetes's DisMech step-to-step
  links have no statements yet, so nothing chains to a symptom. That is the next lever (as G3.10c and G3.12f did).
- **Genes.** GCK is the only gene linked. KCNJ11, PPARG, SLC30A8 and TCF7L2 are in the DisMech skeleton but were
  not on the old checklist, so have no link yet; the other 238 are association signals with no entity (G3.8g, G3.17).
- **Cautions.** 53 of the 83 kept quotes are from papers dated 2026. No person has checked the marks.

Rerun (cached, so free):

    L=data/evidence/type_2_diabetes_join_links.json; D=data/evidence/type_2_diabetes/joins
    COMMON="--links $L --out $D --searcher-model haiku --checker-model haiku --rejected $D/rejected.tsv --pending FILE \
        --lean BioLean/Lib/Diseases/Type2Diabetes/JoinStatements.lean"
    uv run python scripts/evidence/link_evidence.py run $COMMON --max-papers 12 --ids OTHER_IDS
    uv run python scripts/evidence/link_evidence.py run $COMMON --max-papers 24 --ids SHORT_IDS
    uv run python scripts/evidence/link_evidence.py check --links $L --quotes $D-opus/haiku-sound.tsv --out $D-opus \
        --checker-model opus --pending FILE
    uv run python scripts/diseases/render_joins.py $L BioLean/Lib/Diseases/Type2Diabetes/JoinStatements.lean \
        BioLean/Lib/Diseases/Type2Diabetes/Joins.lean
    uv run python scripts/coverage/g3.py --disease type_2_diabetes

SHORT_IDS (24 papers): glimepiride, glyburide, lixisenatide, semaglutide,
liraglutide, exenatide, sitagliptin, vildagliptin, linagliptin, saxagliptin, ertugliflozin, canagliflozin,
empagliflozin, dapagliflozin, sotagliflozin, acarbose, miglitol, insulin glargine, insulin detemir, insulin icodec (as
`T-` ids, insulins `T-insulinGlargine` etc.). OTHER_IDS: the other 15 links. The Opus `check` reads
`joins-opus/haiku-sound.tsv` (the Haiku-sound rows of `joins/marks.tsv`); its turn-downs go to `joins/rejected.tsv`, one
row per quote, and the two `run` commands then drop them.

## G3.12h: atypical HUS, the last 9 symptoms and DGKE

**aHUS lowest share 57.1 to 81.0 percent (symptoms 12 to 17 of 21); genes 6 to 7 of 7; treatment 1 of 1 and steps 8
of 8 unchanged.** Same route as G3.12e (pending route, subagents): Opus wrote queries and read papers (batches of 2),
Haiku checked (batches of 8), Opus rechecked every Haiku-sound quote. Started from a child's unbuilt WIP (branch
`t3/ahus-symptom-coverage`); its links-file changes were kept after review, with the fixes below.

| symptom (HPO) | link now | papers read | result |
|---|---|---|---|
| proteinuria | renal TMA (any cause) raises it; seed PMID 18337603 (VEGF inhibition) | 48 | **joined**: glomerular endothelial barrier injury causes nephrotic proteinuria (PMID 43018434) |
| raised blood urea | acute kidney injury raises it (new agent) | 48 | **joined**: lost filtration leads to azotaemia; urea accumulates due to AKI (PMID 42632888, 2 quotes) |
| abnormal LDH | microangiopathic haemolysis raises it (new agent) | 48 | **joined**: red cell destruction releases LDH (PNH review 43036371; ECMO haemolysis 26606144) |
| low C3 | complement dysregulation raises it; 8 seeds | 7 | **joined from a seed**: factor H deficiency causes severe depletion of plasma C3 (PMID 12091909) |
| low factor B | complement dysregulation (was C3 gain of function) | 51 | **joined**: FH loss leads to complete consumption of C3 and FB from serum (PMID 42325578) |
| haematuria | renal TMA (any cause) | 46 | no quote |
| anuria | acute kidney injury (new agent); oliguria no longer counts | 48 | 9 quotes, none sound |
| abnormality of metabolism/homeostasis | acute kidney injury (new agent) | 48 | 8 quotes, none sound |
| reduced complement | complement dysregulation; 8 seeds | 53 | **1 sound quote against**: FH defects limit local regulation "while in many of these patients, there are no detectable systemic signs of complement consumption" (PMID 36217774) |

- **DGKE joins** (2 papers): "DGKE is found in endothelium, platelets and podocytes ... DGKE normally inactivates DAG
  signaling" (the seed, PMID 23542698, abstract) and "loss-of-function mutations in DGKE result in sustained
  activation of the DAG-PKC pathway, leading to thrombosis, endothelial activation, and podocyte dysfunction" (case
  report 42077707, citing it). Seeds added: 33986189 (endothelial Dgke knockout mouse) and 25498910 (DGKE loss in endothelial cells); neither gave a sound quote for. Caution: 33986189
  argues against the PKC route ("speak against a potential role of increased PKC activity"; loss of Dgke acts through
  PIP2 shortage and Akt). Haiku marked its two quotes as against but not sound, so they are not in Lean; both join
  quotes rest on the 2013 PKC hypothesis.
- **D5 (Dan, 2026-12-13): the quote names the symptom itself.** Meanings now say so. Reduced complement no longer
  takes a quote about C3 or factor B alone; the metabolic abnormality no longer takes one disturbance (uraemia,
  acidosis, hyperkalaemia). Both stay unjoined, and for HP:0001939 (a top-level HPO branch) no paper may ever use the
  general words. **Line taken for LDH:** "raised LDH" was read as naming the checklist's "abnormal circulating LDH
  concentration" (the same analyte, with its direction), although HPO files raised LDH as a child term. Under the
  strictest reading of D5 LDH would not join; Dan to confirm.
- **Two G3.12e joins break a strict D5 reading** and are left for D-task (ii): abnormality of blood (its 3 quotes name
  thrombocytopenia, schistocytes and red cell shearing, not the blood abnormality as such; one is about TTP) and
  anaemia (its quote names microangiopathic haemolytic anaemia, a narrower term). Without them aHUS would be 15 of 21
  (71.4 percent).
- **Anuria:** the meaning no longer accepts oliguria (the PR 99 review). Note that anuria is itself a grade of acute
  kidney injury, so "AKI raises anuria" is close to definitional; no quote passed anyway.
- **The platelet-to-TMA links are closed, not searched again.** "Platelet aggregation and microthrombus formation
  raises renal microvascular thrombosis" (and its extrarenal twin) found no sound quote in 44 and 47 papers. Papers
  describe platelet-fibrin microthrombi as the thrombotic part of the TMA, not its cause: the DisMech link is closer to
  has part than to causes. So no chain runs from a cause through step 6 to a kidney symptom; the kidney and extrarenal
  symptoms join from steps 7 and 8 by `lit` links, as in G3.12e. Re-shaping DisMech's step 6 as the TMA itself is
  left as a question for Dan (no share moves with it).
- **Context changes:** the moved links take a mechanism context ("acute kidney injury of any cause"; "intravascular
  haemolysis, in TMA or of another cause"; "the same complement defects in patients, animal models or plasma"), so
  papers about the mechanism outside aHUS count. LDH's context was widened after Opus had kept a PNH quote under a
  TMA-only context; all LDH quotes were checked again under the new one.
- **Opus recheck:** kept 8 of 9 Haiku-sound symptom quotes (turned down an LDH assay statement, PMID 42561704, now in
  `rejected.tsv`) and 2 of 2 new DGKE quotes; it again turned down the two macrophage DGKE quotes.
- **Not joined (4):** haematuria, anuria, abnormality of metabolism/homeostasis, reduced complement. 90 percent needs
  19 of 21, so 2 more.
- **Cost:** about 87 Opus extraction and query calls, 115 Haiku checks and 15 Opus rechecks, by subagents (about 3
  million subagent tokens).

Rerun (cached): G3.12e's commands with `--ids` set to the 9 links above
(`renalMicrovascularThrombosis__proteinuria,renalMicrovascularThrombosis__hematuria,complementDysregulation_decreasedC3,complementDysregulation_reducedComplement,complementDysregulation_decreasedFactorB,maha_abnormalLDH,aki_increasedBUN,aki_anuria,aki_metabolismAbnormality`,
`--max-papers 48 --keep-earlier`) and `--ids G-DGKE --max-papers 48 --keep-earlier` on the join links; then the Opus
check, `skeleton_chains.py`, `render_joins.py` and `g3.py` as there.

## G3.12k: atypical HUS, a D5 audit and the last symptoms

**aHUS lowest share 81.0 to 90.5 percent (symptoms 17 to 19 of 21; genes 7 of 7, treatment 1 of 1, steps 8 of 8).
It is the first disease G3 counts (small diseases 0 to 1 of 100).** Same route as G3.12h (pending route, subagents):
Opus wrote queries and read papers (up to 64 a link, batches of 2), Haiku checked, Opus rechecked every Haiku-sound
quote and 4 borderline ones. About 1.3 million subagent tokens.

**Rule 4 first.** HPO gives no shortcut: each of the 4 open terms is itself on the Orphanet checklist, and D5 rules out
reaching it through a child or parent. HPO did settle what a quote must name: Hematuria's children are microscopic,
macroscopic and dysmorphic haematuria; Reduced circulating complement's children are the single components (C3,
factor B, factor I, factor H); Abnormality of metabolism/homeostasis has Abnormal metabolism and Abnormal homeostasis
as children; Anemia has Microangiopathic hemolytic anemia below it. The meanings now say so.

**D5 audit of the earlier joins.**

| symptom | quote names | verdict |
|---|---|---|
| abnormality of blood (G3.12e) | platelet consumption, red cell shearing, thrombocytopenia | **off**: narrower signs; rejected in `rejected.tsv` |
| anaemia (G3.12e) | microangiopathic haemolytic anaemia (HPO child) | **off**, then joined again from a new quote (below) |
| proteinuria (G3.12h) | "significant proteinuria", "nephrotic-range proteinuria" in glomerular microangiopathy | kept: names proteinuria; the context (renal TMA of any cause) allows a non-aHUS paper |
| abnormal LDH (G3.12h) | raised LDH (HPO child) | kept on G3.12h's line, which waits on Dan (Blocked on Dan) |
| HUS (G3.12e) | atypical or complement-mediated HUS | kept: HPO has no child term for aHUS |
| abnormality of complement (G3.12e) | uncontrolled, dysregulated complement activation | kept: names the abnormality in general words |
| the other 11 | the term itself (creatinine, urea or azotaemia, C3, factor B, factor I, thrombomodulin, AKI, ESRD, hypertension, MAHA, thrombocytopenia) | kept |

After the audit aHUS stood at 15 of 21 and its step 7 (systemic TMA) lost its only join, which was the blood link.

**New joins (Opus-kept quotes).**

| symptom (HPO) | link and context | papers read | quote |
|---|---|---|---|
| haematuria | renal TMA; context widened to glomerular capillary injury of any glomerular disease (the item's suggestion) | 64 | "hematuria results from disruption of the normal glomerular architecture" (PMID 41975046); "hematuria due to ... segmental splitting of the glomerular basement membrane" (GNE mouse, 17549255) |
| anuria | acute kidney injury of any cause, renal cortical necrosis named | 64 | "anuria, which was found to be secondary to renal cortical necrosis" (dengue, 37904359, a seed); "respond with oliguria/anuria due to the cortical necrosis" (newborns, 28101838) |
| abnormality of metabolism/homeostasis | acute kidney injury; the meaning now says a complication of AKI states the cause | 64 | "AKI ... is frequently complicated by severe metabolic derangements" (43026548) |
| reduced complement | complement dysregulation; seeds added | 64 | factor I deficiency: "absence of alternative pathway activity ... low level of factor B and a moderately low level of factor H, indicating consumption secondary to the factor I deficiency" (16138437, a seed). Also 1 sound quote against (36217774, "no detectable systemic signs of complement consumption"), kept as a refutation, so the link is contested |
| anaemia | renal TMA; context TMA of any cause | 64 | renal-limited TMA: "microvascular endothelial damage ... resulting in erythropoietin production failure and contributing to anemia" (42694968) |
| MAHA, thrombocytopenia (step 7) | systemic TMA, two new links, seeded from G3.12e's papers | seeds | MAHA "occurs secondary to intravascular platelet-fibrin thromboses within the microvasculature" (TTP case, 41988548); "direct consequences of systemic microthrombosis: platelet consumption ... Consumptive thrombocytopenia" (TTP review, 42942177) |

- **Abnormality of blood stays off.** 64 papers; none says TMA causes "haematological abnormalities" in those words
  (papers use the phrase for what is absent in renal-limited TMA, or in lists).
- **Cautions.** The anaemia quote gives an erythropoietin route in renal-limited TMA, not haemolysis. Haematuria's two
  quotes are from glomerular disease in general, not TMA. One Opus recheck answer misquoted one word in its reason
  ("consequence" for "consequences") and `fill` refused it; the word was corrected by hand, the verdict unchanged.
- **Under the strictest D5 reading aHUS would be 17 of 21 (81.0 percent), below the bar.** "Raised LDH" names HPO's
  child of the abnormal-LDH term, and "metabolic derangements" names Abnormal metabolism, a child of Abnormality of
  metabolism/homeostasis. This task took the item's reading (metabolic or homeostatic disturbance in general words
  counts) and G3.12h's line on LDH; both now wait on Dan in one question.
- **Grounding of renal microvascular thrombosis (from Codex on PR 108).** The step stands for renal TMA but is GO's
  blood coagulation. Neither GO nor HPO has a TMA term (only MONDO:0019737, a disease), so a better grounding is a
  local entity; left to G3.12g, which already holds steps 7 and 8 sharing that entity.

**Review fix (PR 140, Codex).** Haematuria came off again: both supporting quotes attribute it to glomerular injury
(podocytopathy, basement-membrane splitting, disrupted glomerular architecture), not to renal microvascular
thrombosis, the link's agent; widening the context did not connect them. Both papers are in `rejected.tsv`. aHUS
is 19 of 21 (90.5 percent) and still counts; haematuria needs a quote naming thrombosis or TMA as its cause, or a
glomerular-injury step with its own supported incoming link (G3.12l).

Rerun (cached): G3.12e's commands with `--max-papers 64 --keep-earlier` and `--ids` set to
`systemicTMA_bloodAbnormality,renalTMA_anemia,renalMicrovascularThrombosis__hematuria,aki_anuria,aki_metabolismAbnormality,complementDysregulation_reducedComplement,systemicTMA_maha,systemicTMA_thrombocytopenia`;
then the Opus check into `opus/`, `link_evidence.py review --links ... --out $D/links --recheck $D/opus --rejected
$D/rejected.tsv --lean $LEAN/Statements.lean`, `skeleton_chains.py` and `g3.py`.

## G3.8f: rheumatoid arthritis, the other GO-placed genes

**RA genes 16 to 25 of 72 (22.2 to 34.7 percent) after review (27 before), still RA's lowest share.**
Symptoms (13 of 36), treatments (26 of 33) and steps (13 of 16) are unchanged (denominators under PR 102's checklist
rules).

**Links.** 8 new gene entities in `JoinEntities.lean` for the remaining curated GO-placed genes in `gene_steps.tsv`
(AIRE, CCR6 on step 1; FCGR2A, IL13, MACIR, TRAF3IP2, RUNX1 on step 2; PTPN2 on step 8), plus 4 second-step links for
genes left short or empty at 48 papers in G3.8d (IL12B and IL23R on step 1, autoimmune response; REL on step 2,
cytokines; ETS1 on step 11, B cell and plasma cell responses), and `query_filter: PUB_TYPE:review` on G-IL6R and
G-PADI2 (14 links in all).

**Search (2026-12-13), pending route:** Opus 5.5 wrote queries and extracted quotes across all 14 links (up to 48
papers each); Haiku 5.5 checked 13 links and Gemini 4 Neon checked the final 5 calls of `G-ETS1-bcells`. All 78
sound quotes across the 14 links were reviewed by Gemini 4 Neon against the strict checker rules (`joins/rejected.tsv`,
6 new quote-level rejections: a speculative radiofrequency hypothesis quote for AIRE, "inflammation-related genes"
without naming cytokines for TRAF3IP2, two MyD88-knockout quotes for IL12B-autoimmune, and two IL6R quotes that did not
name JAK/STAT signalling).

| link | step | papers read | sound for (papers) | sound against | bar |
|---|---|---|---|---|---|
| `G-AIRE` (AIRE lowers autoimmune response) | 1 | 39 | 13 (11) | 0 | yes |
| `G-PTPN2` (PTPN2 lowers JAK/STAT signalling) | 8 | 40 | 17 (11) | 0 | yes |
| `G-REL-cytokines` (REL raises cytokine production) | 2 | 41 | 7 (6) | 0 | yes |
| `G-FCGR2A` (FCGR2A raises cytokine production) | 2 | 48 | 5 (4) | 0 | yes |
| `G-ETS1-bcells` (ETS1 lowers B cell and plasma cell responses) | 11 | 41 | 5 (4) | 0 | yes |
| `G-CCR6` (CCR6 raises autoimmune response) | 1 | 48 | 1 (1) | 2 | no (PR 112 review) |
| `G-TRAF3IP2` (TRAF3IP2 raises cytokine production) | 2 | 43 | 4 (3) | 0 | yes |
| `G-RUNX1` (RUNX1 raises cytokine production) | 2 | 48 | 3 (3) | 1 | yes |
| `G-IL12B-autoimmune` (IL12B raises autoimmune response) | 1 | 50 | 3 (3) | 0 | yes |
| `G-IL6R` (IL6R raises JAK/STAT signalling) | 8 | 49 | 4 (3) | 0 | yes |
| `G-PADI2` (PADI2 raises mucosal citrullination) | 12 | 43 | 1 (1) | 0 | no (PR 112 review) |
| `G-IL23R-autoimmune` (IL23R raises autoimmune response) | 1 | 40 | 1 (1) | 0 | no |
| `G-IL13` (IL13 lowers cytokine production) | 2 | 48 | 0 (0) | 1 | no |
| `G-MACIR` (MACIR lowers cytokine production) | 2 | 39 | 0 (0) | 0 | no |

- **PR 112 review (Codex, accepted):** CCR6's three supporting quotes describe Th17 recruitment into tissue or
  arthritis/EAE severity as a whole, not a change in T-cell activation or differentiation (the named target); PADI2's
  IPF quote is about lung parenchyma, not a mucosal site. All four went to `joins/rejected.tsv` and were removed from
  `JoinStatements.lean` by hand (a cached rerun reshuffled PADI2's paper set while Europe PMC was timing out, so the
  marks were left as searched). CCR6 and PADI2 fall below the bar: genes 25 of 72 (34.7 percent), again the lowest share.
- **Joined (9 new genes after review):** AIRE, ETS1, FCGR2A, IL12B, IL6R, PTPN2, REL, RUNX1, TRAF3IP2 (CCR6 and PADI2 were
  joined before review). `Joins.lean`
  now has 32 joins and `Chains.lean` has 113 gene chains (up from 69), with 7 gene chains through a step link (PADI2
  now reaches ACPA, rheumatoid factor, vasculitis and low neutrophil count through mucosal dysbiosis and
  hypercitrullination at the bar).
- **Still unjoined (3 of the 30 linked genes):** IL23R (1 paper on step 1, 1 on step 2), IL13 (0 for, 1 against in nasal
  epithelial cells), MACIR (0 for; 3 quotes turned down as association or neighbouring target). The other 42 checklist
  genes reach no step by curated GO annotation (4 are IEA-only in `gene_steps.tsv`: CD226, CLNK, IL2RA, RASGRP1).
- **Cautions.** PADI2's second quote (PMID 42960441, IPF review) names smoking upregulating PAD2 and PAD4 together to
  enhance lung protein citrullination. CCR6 (2 against, EAE Treg recruitment and IL-23 ear inflammation) and RUNX1
  (1 against, RA-FLS overexpression suppressing IL-6/IL-1β) carry sound opposing evidence. Europe PMC was timing out
  during the final step, so a separate `joins-opus/` batch recheck was not run; all 78 quotes were reviewed directly
  by Gemini 4 Neon.

Rerun (cached):

    L=data/evidence/rheumatoid_arthritis_join_links.json; D=data/evidence/rheumatoid_arthritis/joins
    uv run python scripts/evidence/link_evidence.py run --links $L --out $D \
        --searcher-model opus --checker-model haiku --max-papers 48 --rejected $D/rejected.tsv --pending FILE \
        --ids G-AIRE,G-CCR6,G-FCGR2A,G-IL13,G-MACIR,G-PTPN2,G-TRAF3IP2,G-RUNX1,G-IL12B-autoimmune,G-IL23R-autoimmune,G-REL-cytokines,G-ETS1-bcells,G-IL6R,G-PADI2 \
        --lean BioLean/Lib/Diseases/RheumatoidArthritis/JoinStatements.lean
    uv run python scripts/diseases/render_joins.py $L BioLean/Lib/Diseases/RheumatoidArthritis/JoinStatements.lean \
        BioLean/Lib/Diseases/RheumatoidArthritis/Joins.lean
    uv run python scripts/diseases/render_step_chains.py \
        --steps data/evidence/rheumatoid_arthritis_step_links.json BioLean/Lib/Diseases/RheumatoidArthritis/StepStatements.lean \
        --symptoms data/evidence/rheumatoid_arthritis_symptom_links.json BioLean/Lib/Diseases/RheumatoidArthritis/SymptomStatements.lean \
        --joins $L BioLean/Lib/Diseases/RheumatoidArthritis/JoinStatements.lean \
        --out BioLean/Lib/Diseases/RheumatoidArthritis/Chains.lean
    uv run python scripts/coverage/g3.py --disease rheumatoid_arthritis

## G3.8i: type 2 diabetes, the DisMech step links signed and searched

**Steps 0 to 8 of 13 (61.5 percent), symptoms 0 to 2 of 3 (66.7 percent). Genes 1 of 243 (0.4) and treatments 22
of 41 (53.7) are unchanged, so the lowest share is now genes, 0.4 percent.**

**Signs.** `skeleton_links.py` gained two rules: a step named for a loss its GO term's label does not say ("Insulin
Resistance" is GO's insulin receptor signaling pathway), or whose own term DisMech marks `ABNORMAL`, is the normal
function and flips the sign; so does a local step named for a `DECREASED` function. aHUS, hemophilia A and sickle cell
claims are unchanged. 14 links, `"need": 2`. (Since the undirected-term fix, an `ABNORMAL`-only term no longer names
its step: "Chronic Hyperglycemia" is a local phenotype and its links read "raises"; same quotes. See CHANGELOG.)

**Symptom links** (`type_2_diabetes_symptom_links.json`, hand-written): no DisMech link ends at a checklist symptom.
Insulin resistance (HP:0000855) from insulin signalling; type II diabetes mellitus (HP:0005978) from beta-cell
failure, insulin resistance and hepatic glucose overproduction. Increased waist to hip ratio has no link: central
obesity causes the disease rather than following from it.

**Search.** Pending route, subagents only: Haiku queries, extraction and checker (24 papers a link; 48 for beta-cell
failure raises type 2 diabetes, which had 1 paper at 24), Opus recheck of every Haiku-sound quote. Steps: 349 papers,
83 Haiku-sound, Opus kept 76; this agent turned down 1 more (gestational diabetes). Symptoms: 120 papers, 9
Haiku-sound, Opus kept 8; this agent turned down a PCOS quote. Every turn-down is in `steps/rejected.tsv` or
`symptoms/rejected.tsv`.

| link | papers kept |
|---|---|
| step links (14) | 2 to 10 each; all 14 at the bar |
| insulin signalling lowers insulin resistance | 2 |
| beta-cell function lowers type 2 diabetes | 3 |
| insulin signalling lowers type 2 diabetes | 2 |
| hepatic glucose overproduction raises type 2 diabetes | 0 (no quote in 24 papers) |

**Steps not covered**, and why: hepatic glucose overproduction (its only symptom link has no quote; its link to
hyperglycaemia has 6, but hyperglycaemia is not on the checklist); chronic hyperglycaemia (leads to retinopathy and
neuropathy, neither on the checklist); FATP1 fatty acid uptake (2 papers, but nothing leads on from it);
mitochondrial dysfunction and GLP-1 receptor engagement (no DisMech link touches them).

**Treatment chains** (`render_step_chains.py --treatments`): 17 derivations put a drug join in front of a step chain;
11 drugs reach a symptom through the model. They are read-outs: a treatment counts for G3 by its join to a step alone.

    L=data/evidence/type_2_diabetes; M=BioLean/Lib/Diseases/Type2Diabetes
    uv run python scripts/diseases/skeleton_links.py type_2_diabetes      # keeps hand-written meanings
    uv run python scripts/evidence/link_evidence.py run --links ${L}_links.json --out $L/steps \
        --searcher-model haiku --checker-model haiku --batch 4 --rejected $L/steps/rejected.tsv --pending FILE \
        --lean $M/StepStatements.lean
    uv run python scripts/evidence/link_evidence.py run --links ${L}_symptom_links.json --out $L/symptoms \
        --searcher-model haiku --checker-model haiku --batch 4 --rejected $L/symptoms/rejected.tsv --pending FILE \
        --lean $M/SymptomStatements.lean          # --ids S-t2dm-betaCell --max-papers 48 for that link
    # rebuild $L/steps-opus/haiku-sound.tsv from the Haiku-sound rows of $L/steps/marks.tsv first, so every new one is rechecked
    uv run python scripts/evidence/link_evidence.py check --links ${L}_links.json --quotes $L/steps-opus/haiku-sound.tsv \
        --out $L/steps-opus --checker-model opus --pending FILE      # likewise symptoms-opus with ${L}_symptom_links.json
    # Opus turn-downs go to $L/steps/rejected.tsv and $L/symptoms/rejected.tsv (one row per quote); rerun the
    # step and symptom searches (cached) so StepStatements.lean and SymptomStatements.lean drop them, before rendering chains
    uv run python scripts/diseases/render_step_chains.py --steps ${L}_links.json $M/StepStatements.lean \
        --symptoms ${L}_symptom_links.json $M/SymptomStatements.lean \
        --joins ${L}_join_links.json $M/JoinStatements.lean --out $M/Chains.lean --treatments

## G3.17: GO placement of D12's gene checklists across all 10 large diseases

**Step out before bulk search (rule 4).** D12 (PR 102) moved every disease without a full Mendelian set to Open Targets
genetic association (0.7 cut), raising type 2 diabetes from 1 to 243 genes, colorectal cancer from 7 to 55, Alzheimer's
from 5 to 51, and Parkinson's from 15 to 39 (784 checklist genes across the 10 large diseases). Searching all 784 genes
would be the largest bulk job on the board. Running `scripts/diseases/gene_steps.py` first places only the genes whose
curated (non-IEA) human GO biological process annotation reaches a disease step's specific GO process (by `is_a`/`part_of`
or one `regulates` step; broad processes above 1 percent of annotated human proteins excluded, as in G3.8d and G3.12).

**Script generalisation (`scripts/diseases/gene_steps.py`).**
- Passing one or more slugs (`uv run python scripts/diseases/gene_steps.py <slug>`) now updates only those slugs in
  `data/diseases/joins/gene_steps.tsv` and `data/diseases/joins/gene_steps_summary.tsv` in place (`merge_by_slug`),
  instead of overwriting the other diseases' rows. `--large` updates all 10 large diseases; no arguments rebuilds all 31
  diseases with imported steps (including 0-gene `tuberculosis`).
- Per `(gene, accession, step, step_go)`, curated annotations now take precedence over IEA-only annotations before `part`
  over `regulates`. Previously an IEA-only `part` annotation shadowed a curated `regulates` annotation on 3 rows,
  including `APC` (`IGI`/`IMP`) on colorectal cancer's Wnt signalling step.

**Per-disease placement across all 10 large diseases** (`data/diseases/joins/gene_steps.tsv`,
`data/diseases/joins/gene_steps_summary.tsv`; GO release 2026-08-05, no paper searches run):

| disease | genes (before D12) | genes now | with protein | joined (any GO) | curated GO | curated + exp. PMID | specific-GO steps / total | steps reached |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Type 2 diabetes | 1 | 243 | 241 | 45 | **43** | 28 | 11 / 13 | 10 |
| Coronary artery disease | 154 | 154 | 154 | 37 | **36** | 27 | 6 / 7 | 6 |
| Asthma | 124 | 124 | 121 | 32 | **31** | 19 | 9 / 10 | 8 |
| Alzheimer's disease | 5 | 51 | 50 | 28 | **28** | 26 | 27 / 31 | 19 |
| Rheumatoid arthritis | 72 | 72 | 71 | 29 | **26** | 18 | 9 / 16 | 6 |
| Parkinson's disease | 15 | 39 | 38 | 24 | **24** | 18 | 27 / 38 | 20 |
| Colorectal cancer | 7 | 55 | 54 | 22 | **22** | 18 | 8 / 13 | 6 |
| Multiple sclerosis | 15 | 15 | 15 | 9 | **9** | 4 | 10 / 13 | 2 |
| Type 1 diabetes | 31 | 31 | 31 | 5 | **5** | 4 | 5 / 13 | 3 |
| Tuberculosis | 0 | 0 | 0 | 0 | **0** | 0 | 7 / 13 | 0 |
| **All 10 large** | **424** | **784** | **775** | **231** | **224** | **162** | | |

- **Search scope cut by 71 percent:** 224 of 784 checklist genes reach a step by curated GO (162 with an experimental
  PMID as seed). The other 560 have no curated GO annotation under any specific step process (7 are IEA-only; 9 have no
  UniProt symbol match in human GAF).
- **Remaining unlinked curated genes in existing models:** type 2 diabetes has **42** unlinked curated genes (GCK is
  already joined; all 4 skeleton genes KCNJ11, PPARG, SLC30A8, TCF7L2 are placed); Parkinson's has **10** new unlinked
  curated genes (14 of the 24 are from the original 15 Mendelian genes already linked in G3.8); rheumatoid arthritis is
  already searched (G3.8d/G3.8f, 25 of 72 joined). Tuberculosis has no gene checklist (`no_good_import`).
- The 8 new small diseases brought in by D3 (Gaucher, Fabry, alpha-mannosidosis, achondroplasia, Rett,
  adrenoleukodystrophy, cystinosis, Friedreich ataxia) were also placed in the same full run: 7 of 8 reach a step by
  curated GO (all except `MECP2` in Rett syndrome).

Rerun (one command per disease, or all diseases):

    uv run python scripts/diseases/gene_steps.py type_2_diabetes
    uv run python scripts/diseases/gene_steps.py --large
    uv run python scripts/diseases/gene_steps.py

## G3.16: Parkinson's steps, what GO-CAM and Reactome hold

**Step out (rule 4) first: neither import states any Parkinson's step link, so nothing was joined. Steps stay 6 of 38
(15.8 percent).** `scripts/diseases/stepout_imports.py parkinsons` writes one row per DisMech link to
[`stepout_imports.tsv`](../data/evidence/parkinsons/stepout_imports.tsv).

- **GO-CAM** (all 2,175 production human models of GO release 2026-08-05, not only the immune ones PR 36 imported):
  **0 of 69 DisMech links** have a PMID-cited causal edge from an activity under the agent step's GO terms to one under
  the target's. A first, loose pass found 3; all were artefacts. LRRK2 GTPase dysregulation and the autophagy-lysosome
  step share GO's autophagy term, so any autophagy edge matched both (none of the 12 models names LRRK2). The other two
  cite no PMID (Reactome-derived models). With shared terms excluded, the few hits left join unrelated steps through
  broad terms (inflammasome pores as "inflammatory response", gephyrin as "vesicle-mediated transport").
- **Reactome** (release 98 events mapped to GO): events sit under 14 of the 38 steps, but Reactome orders reactions
  inside a pathway; it states no cause between disease processes, so it can fill no link by construction.
- **Why:** both describe normal molecular function. The DisMech links are disease-level ("mitochondrial dysfunction
  raises dopaminergic neuron loss"). The models the task named exist (PINK1 role in mitophagy, PINK1-PRKN and VDAC1,
  regulation of LRRK2 by TRIM1, SNCA, dopamine biosynthesis) but say what the proteins do, not what their loss does.
  They bear on gene joins (LRRK2 and FBXO7 are in the model but not covered), not on steps.

**The remainder for paper search.** For each step not covered, the fewest DisMech links to a covered step or a
checklist symptom (g3.py's frequency filter): **23 links would cover 23 steps**, at most 29 of 38 (76.3 percent). None
of the 23 has a sound DisMech-cited quote (`dismech/marks.tsv`: 3 sound of 61; 2 on links already covered, 1 on reactive astrogliosis raises oxidative
stress, which is not on a shortest path).

**9 steps have no path**, so 90 percent (35 of 38) needs more than the DisMech links:

| steps | why | way out |
|---|---|---|
| pontine tegmental alpha-synuclein pathology, loss of descending drive, REM sleep atonia loss | end at REM sleep behaviour disorder, not on the checklist | a hand link to sleep disturbance (HP:0002360, covered) |
| cardiac sympathetic denervation, intermediolateral nucleus loss, deficient norepinephrine release, baroreflex failure | end at neurogenic orthostatic hypotension; orthostatic hypotension is on HPO at 2 of 12, below the frequency bar | a hand link to abnormal autonomic nervous system physiology (HP:0012332, on the checklist) |
| metabolic dysfunction and weight loss | ends at weight loss, which HPO marks occasional | none in the checklist |
| postsynaptic D2/D3 occupancy by agonist therapy | a treatment, no downstream link | none; arguably not a disease step |

With the two hand links, the ceiling is 36 of 38 (94.7 percent).

    uv run python scripts/diseases/stepout_imports.py parkinsons   # offline; GO-CAM, go-basic, reactome2go, GAF cached

## G3.13n: Parkinson's, the 12 checklist symptoms with no link

**Symptoms 33 to 34 of 58 (56.9 to 58.6 percent): myoclonus joins.** Symptoms still set Parkinson's lowest share;
genes 27 of 39, treatments 18 of 27 and steps 35 of 38 are unchanged.

**The count.** The board said 25 symptoms with no link; 25 is the uncovered count (58 - 33). 13 of those already have
links, spent in G3.13g, h, i and j. The ones with no link are 12, exactly the 12 G3.13i left: 6 not features of
Parkinson's disease (spasticity, hyperreflexia, brisk reflexes, Babinski sign, gait ataxia, myoclonus), 5 weak (short
attention span, personality changes, diplopia, loss of ambulation, frequent falls) and short stepped shuffling gait
(its parent, shuffling gait, has 1 paper after 50).

**Placed (4), best odds first.** Two new shapes, both with precedent, no rule change:
- **Symptom to symptom off postural instability** (joined, `circuit_instability`, 4 papers), as rheumatoid arthritis's
  Felty infections (G3.10e) and achondroplasia's floppy infant (G3.15y): *postural instability raises frequent falls*
  and *... raises loss of ambulation*, chained `viaPhenotype` onto the instability derivation. G3.13d's basal ganglia ->
  falls link failed because the papers blame balance, not the circuit; this takes the papers' own cause.
- **Treatment to symptom:** *levodopa raises myoclonus*, as *levodopa raises dyskinesia* (G3.13c). The two differ in
  provenance (Carbon review of PR 309): HPO marks dyskinesia frequent in typical young-onset Parkinson's, but myoclonus is
  on the checklist only through PARK1 (SNCA, no frequency given, where cortical alpha-synuclein pathology can cause
  cortical myoclonus) and the atypical syndromes (Kufor-Rakeb, CLN12, parkinsonian-pyramidal, PLA2G6); levodopa-induced
  myoclonus is uncommon. So the join stands on the dyskinesia precedent, but whether an uncommon drug side effect should
  count for a symptom the checklist carries for a monogenic subtype is a rule question for Dan (Blocked on Dan). The
  intrinsic route, *alpha-synuclein aggregation raises myoclonus* (step 4), is not yet searched (G3.13n-a).
- **Diplopia off basal ganglia circuit dysfunction (step 3)**, through convergence insufficiency.

The other 8 were not placed: the 5 pyramidal and ataxia signs have no step; short attention span and personality
changes have no step with a causal literature (attention is cholinergic, which the model lacks); short stepped
shuffling gait has no better odds than its parent.

**Route.** `claude` CLI direct (it logs in again), Opus searcher, extractor and checker, batch 4, HPO seeds first
(`symptom_seeds.py`); 24 to 29 papers a link, then papers 25 to 48 for the three with any quote (`--keep-earlier`,
`--full-text pmc`: Europe PMC's full text timed out). About $5.80. Then every Opus-sound quote read by hand against D5, and again after the Carbon review of PR 309.

| link | papers read | quotes | sound papers after the D5 read |
|---|---|---|---|
| levodopa raises myoclonus | 46 | 12 | **3 for** (1079721, 77316, 8301877), 1 against (17216651) |
| postural instability raises frequent falls | 44 | 6 | 1 (42723749) |
| basal ganglia circuit raises diplopia | 48 | 1 | 0 (42383162 rejected) |
| postural instability raises loss of ambulation | 29 | 0 | 0 |

**The D5 read.**
- **Myoclonus: kept.** Three are case series or cases in Parkinson's or parkinsonism ("directly related to daily dosage
  of levodopa"; "induced and enhanced by L-dopa", gone when L-dopa stopped; myoclonic attacks "induced by L-dopa and
  bromocryptin in Parkinson patients"). **Rejected** after the Carbon review: 39859113 (a review restating Klawans 1975,
  1079721, with the cause only in the name "levodopa-induced myoclonus") and 42656305 (myoclonus as one form a
  "levodopa-induced side effect" takes: the cause only in the name, the dyskinesia rule of 42086052). 3 papers stand.
  **Against, kept:** 17216651, one patient with "some features of parkinsonism" whose myoclonus improved on
  carbidopa/levodopa. **Rejected** (`symptoms/rejected.tsv`): 41197, guinea-pig 5-HTP-induced myoclonic jumping
  lowered by dopamine agonists, another myoclonus, so not against this link.
- **Frequent falls: one paper.** Kept 42723749, "PD patients are particularly prone to recurrent falls due to postural
  instability". Rejected 41873710: its cause ("profound balance dysfunction") is given for "this high incidence of
  falls", and plain falls is the broader symptom, the chronic constipation rule of G3.13i/j. The other quotes say a
  balance test predicts or discriminates recurrent fallers, which Opus turned down (a test, not a cause).
- **Diplopia: none.** The one Opus-sound quote, 42383162, puts the dopamine depletion in the midbrain (supraoculomotor
  area, which controls vergence), not the basal ganglia; rejected (Carbon review of PR 309). The meaning had widened the
  agent to any "dopamine deficiency"; it now says the basal ganglia's own dopamine loss, as the other step-3 links do.
  Changing it re-asks the extraction calls on any rerun.

**Read-outs (Parkinson's).** 125 links (123), 115 at the bar (114), 68 established, 53 unsupported (51), 4 contested;
19 with a sound quote against (18); 505 quotes (500), 89 human (84).

    P=data/evidence/parkinsons; M=BioLean/Stress/Parkinsons
    uv run python scripts/diseases/symptom_seeds.py ${P}_symptom_links.json data/diseases/checklists/parkinsons/symptoms.tsv
    uv run python scripts/evidence/link_evidence.py run --links ${P}_symptom_links.json --out $P/symptoms \
        --rejected $P/symptoms/rejected.tsv --lean $M/SymptomStatements.lean --searcher-model opus \
        --extractor-model opus --checker-model opus --batch 4 --link-workers 4 \
        --ids S-frequentFalls,S-lossOfAmbulation,S-myoclonus,S-diplopia
    # then --keep-earlier --max-papers 48 --full-text pmc --ids S-myoclonus,S-frequentFalls,S-diplopia
    uv run python scripts/diseases/render_joins.py ${P}_symptom_links.json $M/SymptomStatements.lean $M/SymptomJoins.lean
    uv run python scripts/coverage/g3.py --disease parkinsons

## G3.13n-a: Parkinson's, frequent falls off freezing of gait; myoclonus's own route

**Symptoms 34 to 35 of 58 (58.6 to 60.3 percent): frequent falls joins.** Symptoms still set Parkinson's lowest share;
treatments (18 of 27, 66.7) are next. Genes 27 of 39 and steps 35 of 38 are unchanged.

Two second links, each beside a first link that G3.13n placed:
- **Freezing of gait raises frequent falls** (`S-frequentFallsFreezing`, `freezing_frequentFalls`): symptom to symptom,
  chained `viaPhenotype` onto the circuit -> freezing of gait derivation, as postural instability's link. The meaning
  keeps G3.13n's line: plain falls is the broader symptom.
- **Alpha-synuclein aggregation raises myoclonus** (`S-myoclonusAggregation`, `aggregation_myoclonus`, step 4): the
  intrinsic route, for PARK1 and the Lewy body diseases, beside *levodopa raises myoclonus*. Unlike the other 15
  step-4 links, its meaning admits dementia with Lewy bodies, which MONDO holds as another disease. MSA, Alzheimer's,
  corticobasal and drug-induced myoclonus are excluded in the meaning.

**Route.** As G3.13n: Opus searcher, extractor and checker, batch 4, `--full-text pmc`, 24 and 25 papers; about $1.50.
Every quote read by hand against D5, then a separate Opus read of all 8 quotes with the meanings and no prior marks
(agreed with the checker on all 8).

| link | papers read | quotes | sound papers |
|---|---|---|---|
| freezing of gait raises frequent falls | 24 | 4 | **2** (41772259, 23533953) |
| alpha-synuclein aggregation raises myoclonus | 25 | 4 | **2** (41987879, 41792827), both weak |

**The D5 read.**
- **Frequent falls: joined.** 41772259 (introduction of an rs-fMRI study of freezing): "FOG leads to frequent falls".
  23533953 (systematic review of recurrent falls in Parkinson's): freezing of gait "was associated with increased risk of
  recurrent falls". Not sound: the same review's list of risk factors (a list, no relation for freezing alone) and
  34887830 (a freezing questionnaire predicts multiple falls: an instrument, as G3.13n's balance tests).
- **Myoclonus by aggregation: 2 papers, both weak.** 41987879 (review): myoclonus in dementia with Lewy bodies "may
  relate to the prominent involvement of brainstem and cortical motor circuits by alpha-synuclein pathology", hedged and
  citing Caviness 2010. 41792827 (non-prion rapidly progressive dementias; the quote is from the introduction, citing autopsy
  series of dementia with Lewy bodies first suspected as CJD): Lewy pathology "was associated with ... atypical signs
  like myoclonus". Its own results also find an association adjusted for Alzheimer status (not the quote). Not sound: 40797227 (A53T mice; the
  myoclonus went with tau ablation) and 40702589 (Caribbean atypical parkinsonism, a tauopathy, reasoning from the sign
  back to the pathology). Both quotes are about dementia with Lewy bodies, not Parkinson's (Carbon review): the route holds
  only if G3.15s (Blocked on Dan: does a sentence about another named disease join?) admits another Lewy body disease.
  Myoclonus was already covered by levodopa, so the count does not move; if both Blocked-on-Dan questions go strict,
  myoclonus is off (34 of 58).

**Not done.** Diplopia through a convergence-insufficiency intermediate (G3.13n-b). Loss of ambulation is dropped (0
quotes in 29 papers).

**Read-outs (Parkinson's).** 127 links (125), 117 at the bar (115); 509 quotes (505), 91 human (89).

    P=data/evidence/parkinsons; M=BioLean/Stress/Parkinsons
    uv run python scripts/diseases/symptom_seeds.py ${P}_symptom_links.json data/diseases/checklists/parkinsons/symptoms.tsv
    uv run python scripts/evidence/link_evidence.py run --links ${P}_symptom_links.json --out $P/symptoms \
        --rejected $P/symptoms/rejected.tsv --lean $M/SymptomStatements.lean --searcher-model opus \
        --extractor-model opus --checker-model opus --batch 4 --link-workers 2 --full-text pmc \
        --ids S-frequentFallsFreezing,S-myoclonusAggregation
    uv run python scripts/diseases/render_joins.py ${P}_symptom_links.json $M/SymptomStatements.lean $M/SymptomJoins.lean
    uv run python scripts/coverage/g3.py --disease parkinsons

## G3.13n-b: Parkinson's, diplopia through impaired convergence; myoclonus's seeds

**Symptoms 35 to 36 of 58 (60.3 to 62.1 percent): diplopia joins.** Symptoms still set Parkinson's lowest share;
treatments (18 of 27, 66.7) are next. Genes 27 of 39 and steps 35 of 38 are unchanged.

**Diplopia, two links through an intermediate.** G3.13n's one diplopia quote put the cause in the midbrain's vergence
control, and the papers name convergence insufficiency, not the circuit, as diplopia's cause. So diplopia's route goes
through *impaired convergence* (HP:0000619; convergence insufficiency is its synonym), a phenotype entity that is not on
the checklist (`SymptomEntities.lean`):
- **Basal ganglia circuit dysfunction raises impaired convergence** (`S-impairedConvergence`,
  `circuit_impairedConvergence`, step 3), chained `viaPhenotype` onto the dopamine -> circuit derivation, as the other
  step-3 links. Dopamine loss placed in the midbrain vergence nuclei is excluded in the meaning, as before.
- **Impaired convergence raises diplopia** (`S-diplopiaConvergence`, `convergence_diplopia`): symptom to symptom,
  chained onto the first, as postural instability raises frequent falls.

The coverage script joins diplopia because a qualifying derivation (every link at the bar) ends at its entity.

**Route.** As G3.13n-a: Opus searcher, extractor and checker, batch 4, `--full-text pmc`, 24 papers a link, then papers
25 to 48 for impaired convergence (`--keep-earlier`); about $3.70 with the myoclonus rerun. Every quote read against
D5, then a blind Opus read of the 7 sound quotes with the meanings and no prior marks (agreed on 6).

| link | papers read | quotes | sound papers |
|---|---|---|---|
| basal ganglia circuit raises impaired convergence | 48 | 3 | **2** (41750213, 41924697) |
| impaired convergence raises diplopia | 24 | 7 | **3** (27412389, 38541012, 42383162) |
| alpha-synuclein aggregation raises myoclonus (rerun, 8 seeds) | 45 | 5 | 2 (unchanged, both DLB) |

**The D5 read.**
- **Impaired convergence: 2 papers.** 41750213 (binocular vision in Parkinson's): vergence deficits, "central to this
  process is dopamine depletion, causing disinhibition and subsequent hyperactivity of the subthalamic nucleus, causing
  indirect inhibition of the supra oculomotor area". The cause is a basal ganglia nucleus; the midbrain is the step
  after, so this is not G3.13n's rejected midbrain quote. 41924697 (review abstract): in Parkinson's "convergence
  abnormalities reflect basal ganglia dysfunction"; weaker ("abnormalities", "reflect"), kept by both reads. Not sound:
  the same 41750213's "align with the strong mechanistic link" (no cause for convergence itself).
- **Diplopia: 3 papers.** 38541012 (systematic review): "In 29 out of 44 PD patients with diplopia, diplopia could be
  attributed exclusively to convergence insufficiency", and a case of "horizontal diplopia due to convergence
  insufficiency" in off periods. 27412389: convergence insufficiency in Parkinson's "may lead to double vision on
  reading". 42383162: convergence insufficiency "often contributing to symptoms such as diplopia" (this paper was
  rejected for the direct circuit link, not this one). **Rejected** (`symptoms/rejected.tsv`): 42383162's other quote
  (patients "may report" diplopia: no cause; the blind recheck), and 24955249 (vergence and diplopia in progressive
  supranuclear palsy, another disease; G3.15s is open). 21188269 (also PSP) the checker had already turned down.
- **Myoclonus by aggregation: no Parkinson's quote.** Seeds: Caviness's papers on myoclonus in Parkinson's and Lewy body
  disorders (11968449, 12210853, 12578948, 14534920, 9613750, 18267267, 12618052) and 16964263. They describe small
  amplitude cortical myoclonus and its physiology but never name alpha-synuclein or Lewy pathology as its cause, so they
  give nothing. Papers 25 to 45 added none; the link keeps its 2 weak DLB papers (G3.13n-a) and the G3.15s caveat.

**Read-outs (Parkinson's).** 129 links (127), 119 at the bar (117), 69 established (68), 56 unsupported (55); 514
quotes (509), 92 human (91).

    P=data/evidence/parkinsons; M=BioLean/Stress/Parkinsons
    uv run python scripts/evidence/link_evidence.py run --links ${P}_symptom_links.json --out $P/symptoms \
        --rejected $P/symptoms/rejected.tsv --lean $M/SymptomStatements.lean --searcher-model opus \
        --extractor-model opus --checker-model opus --batch 4 --link-workers 3 --full-text pmc \
        --ids S-impairedConvergence,S-diplopiaConvergence
    # then --keep-earlier --max-papers 48 --search-anyway --ids S-impairedConvergence,S-myoclonusAggregation
    uv run python scripts/evidence/link_evidence.py review --links ${P}_symptom_links.json --out $P/symptoms \
        --rejected $P/symptoms/rejected.tsv --lean $M/SymptomStatements.lean
    uv run python scripts/diseases/render_joins.py ${P}_symptom_links.json $M/SymptomStatements.lean $M/SymptomJoins.lean
    uv run python scripts/coverage/g3.py --disease parkinsons

## G3.13n-c: Parkinson's, ropinirole and biperiden; hypomimic face off bradykinesia

**Symptoms 36 to 37 of 58 (62.1 to 63.8 percent), treatments 18 to 20 of 27 (66.7 to 74.1 percent).** Symptoms
still set Parkinson's lowest share. Genes 27 of 39 and steps 35 of 38 are unchanged.

- **Ropinirole and biperiden, one paper short since G3.8, rerun with Opus** (searcher, extractor and checker, batch 4,
  `--full-text pmc`, 48 papers, `--keep-earlier`). G3.8's Haiku checker had turned down quotes that name the drug as a
  D2/D3 receptor agonist; Opus reads that as the link (the drug directly stimulates dopamine receptors).
- **Hypomimic face, a symptom-to-symptom link** (`S-hypomimicFaceBradykinesia`, `bradykinesia_hypomimicFace`):
  *bradykinesia raises hypomimic face*, chained `viaPhenotype` onto the circuit -> bradykinesia derivation, as freezing
  raises frequent falls. Hypomimia is facial bradykinesia in the movement-disorder literature (Bologna 2013, "Facial
  bradykinesia"); the meaning asks the quote to say bradykinesia causes, underlies or shows as hypomimia, and leaves
  emotional or limbic causes to another link. Seeds: 23236012, 24508573, 33569034, 38275529, 42249915, 26365284. The
  direct circuit -> hypomimic face link stays at 1 paper.

| link | papers read | quotes | sound papers |
|---|---|---|---|
| ropinirole raises dopaminergic transmission | 48 | 27 | **13** (best: 36958527, 42313174, 34797288, 41267559) |
| biperiden lowers resting tremor | 43 | 7 | **3** (38752280, 26154659, 42394942); 1 refute rejected |
| bradykinesia raises hypomimic face | 28 | 4 | **3** (23236012, 42393353, 42170062) |

**The D5 read, and a blind Opus recheck** of all 21 sound quotes with the meanings and no prior marks (agreed on 20).
- **Ropinirole: joined.** 36958527: dopamine agonists such as ropinirole act "by activating dopamine D2-class receptors
  and thereby compensating for the declining dopaminergic transmission in the dorsal striatum". 42313174, 34797288,
  41267559: ropinirole directly stimulates, or is an agonist selective for, D2/D3 receptors. Several of the 13 are loose
  (receptor action named in passing in a gum-inflammation rat study 36684647, ALS motor neurons 40826812, brain-haemorrhage
  inflammation 26464797), but the four above carry the bar alone.
- **Biperiden: joined, weakly.** 38752280 (review): biperiden "treats movement disorders such as rigidity and to a
  lesser extent tremor in PD". 26154659 (review): anticholinergics including biperiden "effectively ameliorates tremor and
  rigidity" (a list, as G3.8 accepted). 42394942 (one case, Parkinson's with bipolar disorder): "biperiden improved
  tremor"; the tremor type is not stated. **Rejected** (`joins/rejected.tsv`): 42656305's refuting quote, no benefit
  for levodopa-exacerbated tremor in four patients, a drug-induced subtype, not resting tremor (its quotes 02 and 06
  were already turned down for this).
- **Hypomimic face: joined.** 42170062: "hypomimia, or facial masking, due to facial muscle bradykinesia". 23236012:
  reduced facial expressions "are features of facial bradykinesia in PD". 42393353: hypomimia, "also known as facial
  bradykinesia", is "reduced and slowed mobility of facial muscles and, consequently, diminished ... expressiveness".
  Not sound: 42249915 ("Facial bradykinesia, or hypomimia": synonyms, no cause).

Cost about $3.60 (drugs $3.01, hypomimic face $0.61).

**Read-outs (Parkinson's).** 130 links (129), 122 at the bar (119), 72 established (69), 54 unsupported (56); 531
quotes (514), 96 human (92).

    P=data/evidence/parkinsons; M=BioLean/Stress/Parkinsons; D=$P/joins
    uv run python scripts/evidence/link_evidence.py run --links ${P}_join_links.json --out $D --rejected $D/rejected.tsv \
        --recheck $D-opus --lean $M/JoinStatements.lean --searcher-model opus --extractor-model opus \
        --checker-model opus --batch 4 --link-workers 2 --full-text pmc --max-papers 48 --keep-earlier \
        --ids T-ropinirole,T-biperiden
    uv run python scripts/evidence/link_evidence.py run --links ${P}_symptom_links.json --out $P/symptoms \
        --rejected $P/symptoms/rejected.tsv --lean $M/SymptomStatements.lean --searcher-model opus \
        --extractor-model opus --checker-model opus --batch 4 --full-text pmc --ids S-hypomimicFaceBradykinesia
    uv run python scripts/diseases/render_joins.py ${P}_join_links.json $M/JoinStatements.lean $M/Joins.lean
    uv run python scripts/diseases/render_joins.py ${P}_symptom_links.json $M/SymptomStatements.lean $M/SymptomJoins.lean
    uv run python scripts/coverage/g3.py --disease parkinsons

## G3.13n-e: Parkinson's, cogwheel rigidity off tremor

**Symptoms 38 to 39 of 58 (65.5 to 67.2 percent); treatments stay 22 of 27 (81.5 percent).** Symptoms still set
Parkinson's lowest share. Genes 27 of 39 and steps 35 of 38 are unchanged.

- **Cogwheel rigidity off tremor, not resting tremor.** The task asked for resting tremor (G3.13n-d's lead,
  33923397). A first run on *resting tremor raises cogwheel rigidity* found that paper only. But its quote says
  "superimposed tremor", and the paragraph before it puts cogwheeling at 6 to 9 Hz, above the 4 to 5 Hz rest tremor;
  Findley 1981 (7276968) places it with postural and action tremor. By D5 the quote must name the agent, so the link
  became *tremor raises cogwheel rigidity* (HP:0001337, any kind), chained `viaPhenotype` onto circuit -> tremor
  (`circuit_anyTremor`), seeds 33923397 and 7276968. The resting-tremor rows were dropped. Opus searcher, extractor
  and checker, batch 4, `--full-text pmc`, 48 papers.
- **Shuffling gait off hypokinesia** rerun at 48 papers with `--keep-earlier`, seed 36590154.
- **Istradefylline** (no sound quote since G3.8, Haiku) rerun with Opus at 48 papers, `--keep-earlier`, as
  trihexyphenidyl and benztropine in G3.13n-d.

| link | papers read | quotes | sound papers |
|---|---|---|---|
| tremor raises cogwheel rigidity | 49 | 6 | **4** (7276968, 27366343, 33923397, 41038844) |
| hypokinesia raises shuffling gait | 48 | 6 | 1 (36590154) |
| istradefylline lowers basal ganglia circuit dysfunction | 39 | 7 | 1 (42445254; 2 more rejected in review) |

**The D5 read** (every quote read by hand against its meaning).
- **Cogwheel rigidity: joined.** 33923397: superimposed tremor "gives rise to 'cog wheel' rigidity in PD". 27366343:
  "Cogwheel phenomenon is the result of coexisting rigidity and tremor". 41038844 (STN-DBS cohort): "the cogwheel
  phenomenon in rigidity may reflect subclinical tremor" (a cited hypothesis, hedged). 7276968: postural tremor and
  "the low frequency type of active or passive cogwheeling ... possibly involve a common spinal mechanism" (hedged, a
  shared mechanism, which the meaning accepts). Two the checker passed are **rejected** (`symptoms/rejected.tsv`):
  23439931 and 35274833 are about essential tremor, not Parkinson's; 23439931 even contrasts its cogwheeling with
  "the rigidity seen in PD patients".
- **Istradefylline: 1 paper, short.** The checker passed 3; review (CodeRabbit, PR 326) turned down 2, which I agree
  with, so they are in `joins/rejected.tsv`. 42974025 says A2A antagonists "modulate" the striatopallidal pathway: no
  direction, so it cannot support "lowers". 42368109 says A2AR activation raises indirect-pathway activity, but what it
  says the antagonist does is enhance D2R signalling; the drug's effect on the circuit is inferred across sentences.
  The one that stands is 42445254: "Adenosine A2A receptor antagonism theoretically suppresses indirect pathway
  activity in the basal ganglia", istradefylline "the sole A2A antagonist approved" (hedged, a
  class claim naming the drug). The checker also turned down 42921407 (A2A receptors "modulate the indirect pathway"),
  for the same reason as 42974025. A second paper must say the drug lowers indirect-pathway or basal ganglia output.
- **Shuffling gait: still 1.** Five new quotes, none sound. 30828632 ("Hypokinetic gait is characterized by ...
  shuffling") has the same shape as the one accepted (36590154) but names no disease; the checker turned it down.
  Accepting both or neither is a consistency call (Ready, G3.13n-f); the other four are lists or name joint range,
  not hypokinesia.
- **G3.13n-f, the consistency call: both turned down (2026-12-18).** A fresh Opus recheck of the two reproduced the
  split (36590154 sound, 30828632 not), but its reason for dropping 30828632 ("does not mention Parkinson's") is
  equally true of 36590154, which names Parkinson's only in the next sentence, not the quoted one. The two are the
  same proposition: a definitional review statement that shuffling is a feature of hypokinetic gait, neither about
  Parkinson's, neither causal. For a large disease at the 2-paper bar, crossing on two such sentences is the weakest
  possible pass, and the pipeline gives the lead only a reject override, not a promote; so both go. 36590154 added to
  `symptoms/rejected.tsv`, `hypokinesia_shufflingGait` dropped (0 sound). Shuffling gait stays mapped-but-uncovered;
  symptoms 39 of 58, unchanged. The link needs a substantive quote that hypokinesia produces or explains shuffling.

Cost about $4.10 (cogwheel $1.15 plus part of the first symptom run's $1.93, istradefylline $1.02).

**Read-outs (Parkinson's).** 137 links (135), 126 at the bar (125), 74 established (73), 59 unsupported (58); 546
quotes (541), 101 human (99).

    P=data/evidence/parkinsons; M=BioLean/Stress/Parkinsons; D=$P/joins
    uv run python scripts/evidence/link_evidence.py run --links ${P}_symptom_links.json --out $P/symptoms \
        --rejected $P/symptoms/rejected.tsv --lean $M/SymptomStatements.lean --searcher-model opus \
        --extractor-model opus --checker-model opus --batch 4 --full-text pmc --max-papers 48 --keep-earlier \
        --link-workers 2 --ids S-shufflingGaitHypokinesia
    uv run python scripts/evidence/link_evidence.py run --links ${P}_symptom_links.json --out $P/symptoms \
        --rejected $P/symptoms/rejected.tsv --lean $M/SymptomStatements.lean --searcher-model opus \
        --extractor-model opus --checker-model opus --batch 4 --full-text pmc --max-papers 48 --search-anyway \
        --ids S-cogwheelRigidityTremor
    uv run python scripts/evidence/link_evidence.py run --links ${P}_join_links.json --out $D --rejected $D/rejected.tsv \
        --recheck $D-opus --lean $M/JoinStatements.lean --searcher-model opus --extractor-model opus \
        --checker-model opus --batch 4 --full-text pmc --max-papers 48 --keep-earlier --ids T-istradefylline
    uv run python scripts/diseases/render_joins.py ${P}_join_links.json $M/JoinStatements.lean $M/Joins.lean
    uv run python scripts/diseases/render_joins.py ${P}_symptom_links.json $M/SymptomStatements.lean $M/SymptomJoins.lean
    uv run python scripts/coverage/g3.py --disease parkinsons

## G3.13n-d: Parkinson's, mask-like facies off bradykinesia; trihexyphenidyl and benztropine join

**Symptoms 37 to 38 of 58 (63.8 to 65.5 percent), treatments 20 to 22 of 27 (74.1 to 81.5 percent).** Symptoms
still set Parkinson's lowest share. Genes 27 of 39 and steps 35 of 38 are unchanged.

- **Five symptom-to-symptom links**, each chained `viaPhenotype` onto the derivation that reaches its agent, as
  G3.13n-c's hypomimic face. Opus searcher, extractor and checker, batch 4, `--full-text pmc`, 24 papers each, no
  seeds. Each meaning asks the quote to name the checklist symptom itself (D5): masked face or facial masking, not
  hypomimia alone; shuffling, not short steps alone; cogwheel, not a statement that it is a kind of rigidity;
  imbalance while walking, not postural instability alone.
- **Trihexyphenidyl and benztropine**, 0 papers since G3.8 (Haiku), rerun with Opus at 48 papers and `--keep-earlier`,
  the run that lifted biperiden.

| link | papers read | quotes | sound papers |
|---|---|---|---|
| bradykinesia raises mask-like facies | 24 | 2 | **2** (42170062, 42393353) |
| bradykinesia raises shuffling gait | 24 | 0 | 0 |
| hypokinesia raises shuffling gait | 24 | 3 | 1 (36590154) |
| rigidity raises cogwheel rigidity | 24 | 2 | 1 (33923397) |
| postural instability raises gait imbalance | 24 | 0 | 0 |
| trihexyphenidyl lowers resting tremor | 48 | 9 | **2** (23225012, 39803037) |
| benztropine lowers resting tremor | 48 | 4 | **4** (23225012, 26154659, 39557871, 42764833) |

**The D5 read** (every quote read by hand against its meaning).
- **Mask-like facies: joined.** 42170062: "hypomimia, or facial masking, due to facial muscle bradykinesia". 42393353:
  reduced and slowed facial movement, "consequently, diminished ... expressiveness, resulting in the typical 'masked'
  appearance". Both name the masked face, so D5 holds; they are two of hypomimic face's three papers, as the two HPO
  terms are near synonyms.
- **Trihexyphenidyl: joined, weakly.** 23225012: anticholinergics "(e.g. trihexyphenidyl and benztropine) can be
  effective at reducing tremor". 39803037: anticholinergics "can significantly reduce dyskinesia and tremors in patients
  with PD ... Anticholinergics such as trihexyphenidyl and benztropine are highly effective". Both are class claims with
  the drug named, as G3.8 and G3.13n-c accepted. The checker turned down 41750227, which reads about as well ("decrease
  the symptoms of PD, particularly tremors"; trihexyphenidyl in the list); left as marked. One case report
  (43006005, no change after trihexyphenidyl post partum) is not sound: tremor with dyskinesia, symptoms judged together.
- **Benztropine: joined.** 23225012 (above); 26154659 (the list biperiden joined on); 39557871: anticholinergics
  including benztropine "have found special favour in reducing the severity of tremor"; 42764833, one case, "continued
  due to reported benefit for tremor" (weak, but the other three carry the bar).
- **Short.** Shuffling gait off hypokinesia: 36590154 "Shuffling ... characterizes hypokinetic gait disorder" is sound
  but a classification; the other two are lists of gait features. Cogwheel rigidity off rigidity: 33923397's sound quote
  says PD hypertonicity is "regularly interrupted as a 'cogwheel phenomenon'"; the same paper's other quote puts the
  cause in a superimposed tremor ("superimposed tremor ... gives rise to 'cog wheel' rigidity in PD"), so the better
  route is resting tremor raises cogwheel rigidity. Shuffling gait off bradykinesia and gait imbalance off postural
  instability proposed no quote in 24 papers.

Cost about $4.60 (symptoms $2.40, drugs $2.20).

**Read-outs (Parkinson's).** 135 links (130), 125 at the bar (122), 73 established (72), 58 unsupported (54); 541
quotes (531), 99 human (96).

    P=data/evidence/parkinsons; M=BioLean/Stress/Parkinsons; D=$P/joins
    uv run python scripts/evidence/link_evidence.py run --links ${P}_symptom_links.json --out $P/symptoms \
        --rejected $P/symptoms/rejected.tsv --lean $M/SymptomStatements.lean --searcher-model opus \
        --extractor-model opus --checker-model opus --batch 4 --full-text pmc \
        --ids S-maskLikeFaciesBradykinesia,S-shufflingGaitBradykinesia,S-shufflingGaitHypokinesia,S-cogwheelRigidityRigidity,S-gaitImbalancePosturalInstability
    uv run python scripts/evidence/link_evidence.py run --links ${P}_join_links.json --out $D --rejected $D/rejected.tsv \
        --recheck $D-opus --lean $M/JoinStatements.lean --searcher-model opus --extractor-model opus \
        --checker-model opus --batch 4 --link-workers 2 --full-text pmc --max-papers 48 --keep-earlier \
        --ids T-trihexyphenidyl,T-benztropine
    uv run python scripts/diseases/render_joins.py ${P}_join_links.json $M/JoinStatements.lean $M/Joins.lean
    uv run python scripts/diseases/render_joins.py ${P}_symptom_links.json $M/SymptomStatements.lean $M/SymptomJoins.lean
    uv run python scripts/coverage/g3.py --disease parkinsons

## G3.13j: Parkinson's, the 5 symptom links G3.13i placed that found nothing

**No change: symptoms stay 33 of 58 (56.9 percent), Parkinson's lowest share.** Each of the five links G3.13i
placed but could not support was read to 48 or more papers, Opus the searcher, extractor and checker (no Haiku
stage, so the checker is the Opus read of every found quote); every found quote was then read by hand against D5.
None reached the 2-paper bar.

- **Cerebral cortical atrophy: 1 paper (was 0).** The cross-link G3.13i flagged is sound: 41484352 (an LRRK2
  cohort with CSF alpha-synuclein seed amplification) says "those with evidence of aggregated alpha-synuclein
  experienced pronounced neurodegeneration and increased cortical thinning". It names aggregated alpha-synuclein and
  cortical thinning, a correlation in patients, which the meaning accepts (the row is `S-corticalAtrophy-x01` in
  `symptoms/marks.tsv`, checked with `check`, not search). The aggregation is detected in CSF, not in brain tissue, so
  it is the weaker kind of evidence. The fresh read to 48 papers found 3 more quotes, 0 sound (42298873 gives the
  agent only as "alpha-synuclein-related degeneration", an example of nonspecific processes; 28592453 and 42418450
  attribute cortical atrophy to Alzheimer co-pathology, not Lewy pathology). So the link has 1 of the 2 papers it
  needs.
- **Global brain atrophy: 0 sound (50 papers).** The best candidate, 42706463, is a transgenic mouse in which "brain
  atrophy" is "accompanied by" aggregated alpha-synuclein, with the causal clause crediting "alpha-syn expression
  accelerates tauopathy and structural degeneration" (overexpression, an excluded agent) via tau, and the atrophy not
  named as global or whole-brain.
- **Gait imbalance: 0 sound (49 papers).** The best candidate, 28122432, attributes disturbed posture-gait control
  and falling to cognitive impairment from damage across cerebral cortex, basal ganglia and cerebellum together, not
  to basal ganglia output, and names posture-gait control and falling, not balance impairment.
- **Focal dystonia: 0 sound (49 papers).** The best candidate, 8530933, is idiopathic focal hand dystonia (not PD);
  its causal clause names reduced cortical inhibitory excitability as the factor contributing to the dystonic muscle
  contraction, with the basal ganglia only as what the cortical changes "reflect" (upstream, not the stated cause).
- **Chronic constipation: 0 sound (55 papers).** G3.13i's note was followed: the meaning's "lasting months or years
  before the motor signs" clause was cut (it invited early-onset quotes), in both
  `scripts/diseases/parkinsons_step_links.py` and `data/evidence/parkinsons_step_links.json`, and the meaning now
  says constipation that precedes the motor signs is early onset, not chronic. Every one of the 11 found quotes fails:
  25476529 and 35897024 say the constipation "precedes motor symptoms by years"/"by decades" (early onset); 30774946,
  41808195 and 41207395 are presymptomatic or list constipation side by side with colonic alpha-synuclein; 20856865
  and 43030098 are correlation or a multifactorial list and name plain "constipation", not chronic; 41231011 names
  "chronic constipation" but the agent is "Colonic alpha-synuclein", not named as aggregates or Lewy pathology;
  40835100 names colonic myenteric pS129-alpha-synuclein causing constipation, but the condition is opioid-induced
  constipation (OIC), not PD, and not called chronic; 28057070 names only "ENS pathology" and states a research aim;
  42718434 is a bibliometric review that says enteric alpha-syn neurodegeneration "is linked to" chronic constipation
  while acknowledging causality is not established.

**Where the pending model calls were answered.** The constipation checks (8 under the tightened meaning, plus 4 on
the new candidates) and the 7 symptom checks were answered by the orchestrator (Opus 4.8) in the main thread, cached
as "opus (orchestrator, main thread)", as G2.17e batches 6 and 7 did. The paper extractions (24 symptom calls, 12
step calls) were answered by Opus subagents in batches of 3, cached as "opus (agent)". No `claude` CLI; Europe PMC
and model replies cached.

**Ceiling unchanged.** The 13 symptoms still mapped-but-not-covered are the 8 of G3.13g plus these 5; the G3.13i
ceiling (near 52 of 58) stands. The two routes left for the narrow signs (is_a under a joined parent; counting
dopa-responsive parkinsonism from parkinsonism + levodopa) are rule changes for Dan, not search.

    P=data/evidence/parkinsons; M=BioLean/Stress/Parkinsons
    uv run python scripts/diseases/parkinsons_step_links.py           # the tightened chronic constipation meaning
    uv run python scripts/evidence/link_evidence.py run --links ${P}_symptom_links.json --out $P/symptoms \
        --rejected $P/symptoms/rejected.tsv --lean $M/SymptomStatements.lean --searcher-model opus \
        --extractor-model opus --checker-model opus --batch 4 --keep-earlier --max-papers 48 --link-workers 4 --pending FILE \
        --ids S-gaitImbalance,S-focalDystonia,S-corticalAtrophy,S-globalBrainAtrophy
    uv run python scripts/evidence/link_evidence.py run --links ${P}_step_links.json --out $P/steps \
        --rejected $P/steps/rejected.tsv --lean $M/StepStatements.lean --searcher-model opus \
        --extractor-model opus --checker-model opus --batch 4 --keep-earlier --max-papers 48 --pending FILE \
        --ids entericAlphaSynucleinSeeding__chronicConstipation
    # the cortical-atrophy cross-link (S-corticalAtrophy-x01) is checked with `check` and appended to symptoms/marks.tsv
    uv run python scripts/diseases/render_joins.py ${P}_symptom_links.json \
        $M/SymptomStatements.lean $M/SymptomJoins.lean      # 33 joins, unchanged
    uv run python scripts/coverage/g3.py --disease parkinsons

## G3.13i: Parkinson's, links for the checklist symptoms that had none

**Symptoms 30 to 33 of 58 (51.7 to 56.9 percent): spastic/hyperactive bladder, postural tremor and neuronal loss in the
central nervous system join.** Symptoms still set Parkinson's lowest share (56.9 percent); genes 26 of 39, treatments
18 of 27 and steps 35 of 38 are unchanged.

**Which of the 20 unlinked symptoms a step can reach** (G3.13c's ceiling call, applied to D4's 58; one reader, Opus 5.5).
- **Not features of Parkinson's disease (6):** spasticity, hyperreflexia, brisk reflexes, Babinski sign (pyramidal signs),
  gait ataxia, myoclonus. They come from the atypical monogenic syndromes (Kufor-Rakeb, PLA2G6, CLN12 and others); no
  step of the model causes them.
- **Weak, not placed (5):** short attention span, personality changes, diplopia, loss of ambulation, frequent falls.
  No step has a causal literature that names them (falls: G3.13d read 25 papers on basal ganglia and falls, 0 sound;
  the papers blame cholinergic loss, which the model lacks).
- **Placed (9 reachable; 8 linked, 1 left):**

| symptom | link (step) | papers read | sound papers after the D5 read |
|---|---|---|---|
| spastic/hyperactive bladder | striatal dopamine lowers it (2) | 4 (seeds) | **2** (41459336, 40783248) |
| neuronal loss in the CNS | alpha-synuclein aggregation raises it (4) | 9 (seeds) | **4** (all animal or cell) |
| postural tremor | basal ganglia circuit dysfunction raises it (3) | 27 | **2** (42097154, 22382359) |
| gait imbalance | basal ganglia circuit (3) | 25 | 0 |
| focal dystonia | basal ganglia circuit (3) | 25 | 0 |
| cerebral cortical atrophy | aggregation (4) | 26 | 0 |
| global brain atrophy | aggregation (4) | 26 | 0 |
| chronic constipation | enteric alpha-synuclein seeding (18), hand link in `parkinsons_step_links.json` | 31 | 0 (Opus 2, both rejected) |

Short stepped shuffling gait (under shuffling gait, which has 1 paper after 50) was reachable but not linked: no
better odds than its parent.

**Cheapest first.** A scan of every found Parkinson's quote for the 20 symptoms' words gave the seeds: 4 papers on
urinary links name detrusor overactivity or overactive bladder (`imported_pmids` on S-hyperactiveBladder), 8 papers
on other links name alpha-synuclein pathology and neuronal loss (S-neuronLossCNS), and 42097154 names re-emergent
postural tremor (S-posturalTremor). The bladder and neuronal-loss links were settled by these seeds alone, with no
search.

**Route.** As G3.13g: pending route, Opus searcher, extractor and checker (no Haiku stage, so the checker is the Opus
read of every found quote), batch 4; about 85 Opus calls in 5 rounds, answered by 23 subagents. Then each Opus-sound
quote was read by hand against D5 (the quote names the symptom itself).

**The D5 read.**
- **Hyperactive bladder: kept, with a caution.** "Detrusor overactivity" and "detrusor hyperactivity" name the
  bladder's own overactivity, which is what HP:0005340 is (it has no definition or synonyms in HPO). Both quotes are
  hedged ("evidence has suggested", "the hypothesis most widely proposed ... may cause"), as micrographia's were in
  G3.13f. 41459336's first sentence also counts for urinary urgency, whose meaning lists detrusor overactivity; the
  word fits hyperactive bladder better.
- **Neuronal loss in the CNS: kept.** The meaning counts loss of nigral dopaminergic neurons as neuronal loss in the
  CNS (HPO's term is defined by place, and Parkinson's neuronal loss is nigral first). 3 of the 4 quotes say
  dopaminergic neurons (23161999, Lewy pathology "resulted in progressive loss of dopamine neurons in the substantia
  nigra"; 15791003, cell culture; 41507136); 42459575 says "neuronal death" after fibril injection. No human paper:
  all are mouse, rat or culture studies. Under G3.15p's stricter reading (a narrower term is out) only 42459575 would
  stay, and the link would fall to 1 paper; say so if that reading becomes the rule. **D5 judged for PR 182 (G3.13k):
  kept.** G3.15p's "narrower term is out" is tied to HPO's is_a hierarchy, and HP:0034694 (substantia nigra
  dopaminergic neuron loss) is not an is_a descendant of the checklist's HP:0002529 (its HPO ancestors are all in the
  morphology branch; HP:0002529 has no HPO children), nor is it a Parkinson's checklist term of its own. So D5's
  inheritance bar does not bite here: the substantia nigra is in the CNS, so a quote naming neuron loss there names
  the symptom itself, and nigral dopaminergic loss is the canonical CNS neuronal loss of Parkinson's. 4 sound quotes
  stand, above the 2-paper bar; symptoms stay 33 of 58. Dan may still fold the reading into D5's text.
- **Postural tremor: kept.** 42097154 (rejected for pill-rolling tremor in G3.13g because it says rest tremor) names
  "re-emergent postural components or pure postural" tremor "driven by abnormal pallido-thalamo-cortical (PTC)
  oscillations". 22382359 (the dimmer-switch review) says striato-pallidal activity explains why Parkinson's tremor
  is seen "during fixed postural holding (re-emergent tremor)". Both are the dimmer-switch model, in which the basal
  ganglia trigger the tremor and the cerebellar circuit carries it, as tremor's own support (G3.13).
- **Chronic constipation: both Opus-sound quotes rejected** (`steps/rejected.tsv`). 25476529 and 35897024 say
  constipation "often precedes the onset of motor symptoms by years" (or decades): that is early onset, not
  constipation the quote calls chronic. The meaning I wrote admits "lasting months or years before the motor signs",
  which is too loose; I left the text unchanged (a new meaning re-asks every extraction call) and rejected by hand.
  A rerun of this link should first tighten that clause. 41231011 says "Colonic alpha-synuclein is associated with
  chronic constipation", but colonic alpha-synuclein is not named as aggregates or Lewy pathology (Opus: not sound).
- **Cerebral cortical atrophy: one candidate unchecked.** 41484352, read for global brain atrophy, says "those with
  evidence of aggregated alpha-synuclein experienced pronounced neurodegeneration and increased cortical thinning"
  (a CSF seed amplification assay cohort). It names cortical thinning, so it fits the cortical atrophy link, but it
  was never checked against it. With it, that link would have 1 paper. The papers read say Alzheimer's
  co-pathology, not Lewy pathology, drives cortical atrophy (42418450).

**Other diseases.** None of the 8 kept quotes is about another disease; 15791003 and 42459575 are general (culture,
fibril injection).

**Read-outs (Parkinson's).** 122 links (119), 113 at the bar (110), 68 established (67), 50 unsupported (48), 4
contested; 18 with a sound quote against; 496 quotes (488), 78 human (76). Chains: 428 step chains, 448 gene chains.

    P=data/evidence/parkinsons; M=BioLean/Stress/Parkinsons
    uv run python scripts/diseases/symptom_seeds.py ${P}_symptom_links.json data/diseases/checklists/parkinsons/symptoms.tsv
    uv run python scripts/diseases/parkinsons_step_links.py          # adds the chronic constipation hand link
    uv run python scripts/evidence/link_evidence.py run --links ${P}_symptom_links.json --out $P/symptoms \
        --rejected $P/symptoms/rejected.tsv --lean $M/SymptomStatements.lean --searcher-model opus \
        --extractor-model opus --checker-model opus --batch 4 --link-workers 7 --pending FILE \
        --ids S-hyperactiveBladder,S-gaitImbalance,S-posturalTremor,S-focalDystonia,S-neuronLossCNS,S-corticalAtrophy,S-globalBrainAtrophy
    uv run python scripts/evidence/link_evidence.py run --links ${P}_step_links.json --out $P/steps \
        --rejected $P/steps/rejected.tsv --lean $M/StepStatements.lean --searcher-model opus \
        --extractor-model opus --checker-model opus --batch 4 --pending FILE \
        --ids entericAlphaSynucleinSeeding__chronicConstipation
    # rounds until 0 pending; then review (both files, with --recheck $P/symptoms-opus and $P/steps-opus),
    # render_joins.py and render_step_chains.py as in "G3.13g" and "G3.16a, b"

## G3.13g: Parkinson's, the 11 symptom links still short after G3.13f and G3.16d

**Symptoms 27 to 30 of 58 (46.6 to 51.7 percent): dystonia, monotonic speech and visual hallucination join.**
Parkinson's lowest share 46.6 to 51.7 percent: G3.17s (landed first) raised genes to 26 of 39, so symptoms set it;
steps 35 of 38 and treatments 18 of 27 are unchanged. G3.16d had already joined hallucinations and dysphagia, so 11 of G3.13f's 13 were left: 4 with 1
paper (dystonia, hypomimic face, shuffling gait, monotonic speech) and 7 with none.

**Cheapest first: quotes found on one link that name another's symptom.** A scan of every found quote in
`data/evidence/` for the 11 symptoms' words gave two new rows (ids `-x0n` in `symptoms/marks.tsv`, Opus-checked with
`check`, no search):
- **Monotonic speech, 2nd paper:** 41682687 (read for weak voice): hypokinetic dysarthria "caused by basal ganglia
  dysfunction", with "monopitch" among its typical features. Same shape as weak voice's accepted quote, so it
  carries the same caution (the causal sentence is about the dysarthria, and the symptom is listed as a feature).
- **Visual hallucination, 1st paper:** 42477717's Harding sentence ("a positive association between LB density in
  the basal nucleus and the experience of visual hallucinations in PD patients"); the meaning accepts correlation.
- **Against visual hallucination:** 20563819 (rejected on dementia because it says cognitive decline) also names
  visual hallucinations: "Most studies failed to correlate Lewy body density with ... visual hallucinations". The
  meaning accepts correlation for, so a failed correlation counts against (PR 141's one reading both ways). Opus and
  this read both keep it. The link is contested.
- Shuffling gait's candidate (42873566, rejected on parkinsonism) is already its one paper, so no gain there.

**Two meaning decisions.**
- **Dopa-responsive parkinsonism: "motor symptoms" that levodopa improves does not count** (42125157 stays out).
  The meaning already says "a symptom's response to a drug alone is not the link"; "Levodopa improves motor
  symptoms by restoring dopamine deficiency" is a drug's mechanism, and "motor symptoms" is broader than
  parkinsonism (it covers dyskinesia, freezing, dysarthria), the D5 rule. The fresh search found 3 more papers of the
  same kind (DAT binding against bradykinesia, rigidity or "cardinal motor features"); all are rejected by hand
  (`symptoms/rejected.tsv`). A better shape than more search: the HPO term is parkinsonism plus a treatment
  response, and the model already holds both (parkinsonism joined, levodopa joined). Counting it from those two
  would be a rule change for Dan, not a link.
- **Nigral gliosis is a restatement of neuroinflammation unless the quote names a signal.** Gliosis (reactive
  astrocytes and microglia) is part of what "neuroinflammation" means, so a quote showing activated glia in the nigra
  says the step, not the link. The meaning now asks for a named signal (microglial TNF-alpha, IL-1alpha, IL-1beta, C1q,
  other cytokines, inflammasome, alpha-synuclein acting through microglia) that causes, drives or correlates with
  nigral or midbrain gliosis, and says the restatement and gliosis from neuron loss alone are not the link. Opus
  reread its 6 found quotes and 25 papers under it: 0 sound.

**Fresh Opus search on what remained.** Pending route, Opus subagents only: searcher, extractor and checker all
Opus (no Haiku stage, so no recheck), `--keep-earlier`, batch 4, the 10 links still short (monotonic speech had its 2
papers from the scan). Most queries were cached from G3.13d's Opus runs, so the round was the reading: 118 Opus
calls in 5 rounds, 26 subagents (each link 24 to 31 papers from Opus's queries; earlier runs read up to 52). Opus called sound: dystonia 41004649 (new), visual hallucination 42741404 and
43136440 (new), pill-rolling tremor 42097154, dopa-responsive parkinsonism 3 papers. Read by hand against D5:
- **Kept: dystonia 41004649** (a Parkinson's clinic review of running-induced dystonia): "Dystonia is likely mediated
  by central processing abnormalities in areas such as the basal ganglia, cerebellum, supplementary motor areas and
  sensorimotor cortex". Hedged, about dystonia in general (as its first paper, 42581342, on pain in PD), and the basal
  ganglia are one of four sites named. It passes the meaning ("underlies", hedges allowed as for constipation), but it
  is the weakest join here.
- **Kept: visual hallucination 42741404** ("correlations between visual hallucinations and Lewy body pathology in
  neocortical and limbic regions of PD patients") **and 43136440** (a conference abstract supplement: a component
  "linking sleep disturbances and visual hallucinations with Lewy Body pathology"; its cohort is not named in the
  quote). The link holds 3 papers for, 1 against: contested, at the bar.
- **Rejected:** pill-rolling tremor 42097154 says "rest tremor" (the G3.13b and f rule); the 3 dopa-responsive papers
  as above.
- **Still short (8):** hypomimic face and shuffling gait 1 paper; mask-like facies, cogwheel rigidity, pill-rolling
  tremor, dopa-responsive parkinsonism, nigral gliosis and leg dystonia 0 (leg dystonia: 25 papers reread by Opus, no quote).
  Pill-rolling tremor now has 27 found quotes, every one saying rest or Parkinson tremor: the literature does not use
  the HPO term in a causal sentence.

**Other diseases.** `other_disease_quotes.py` covers the small diseases only. By hand: none of the 6 new quotes is
about another disease. 41004649 and 42581342 (dystonia) are about dystonia in general, in papers on Parkinson's;
42477717 is from a Lewy body disease paper but its sentence says PD patients; 43136440's cohort is unstated.

**Read-outs (Parkinson's, on top of G3.17s).** 119 links (118), 110 at the bar (107), 67 established, 48 unsupported, 4
contested (3); 18 with a sound quote against (17); 488 quotes (482), 76 human (72).

    P=data/evidence/parkinsons; M=BioLean/Stress/Parkinsons
    # the cross-link rows (ids -x0n) are in $P/symptoms/marks.tsv; their Opus check:
    uv run python scripts/evidence/link_evidence.py check --links ${P}_symptom_links.json \
        --ids S-monotonicSpeech,S-visualHallucination --quotes XQ.tsv --out OUT --checker-model opus --pending FILE
    # monotonic speech's row then appended to $P/symptoms-opus/quotes.tsv and marks.tsv
    uv run python scripts/evidence/link_evidence.py run --links ${P}_symptom_links.json --out $P/symptoms \
        --rejected $P/symptoms/rejected.tsv --lean $M/SymptomStatements.lean --searcher-model opus \
        --extractor-model opus --checker-model opus --batch 4 --keep-earlier --link-workers 6 --pending FILE \
        --ids S-dystonia,S-hypomimicFace,S-shufflingGait,S-visualHallucination,S-maskLikeFacies,S-cogwheelRigidity,S-pillRollingTremor,S-dopaResponsiveParkinsonism,S-nigralGliosis,S-legDystonia
    uv run python scripts/evidence/link_evidence.py review --links ${P}_symptom_links.json --out $P/symptoms \
        --lean $M/SymptomStatements.lean --recheck $P/symptoms-opus --rejected $P/symptoms/rejected.tsv
    # then render_joins.py for symptoms and render_step_chains.py as in "G3.16a, b"

## G3.13f: Parkinson's, Opus reads every found quote on the 17 symptom links still short

**Symptoms 21 to 25 of 58 (36.2 to 43.1 percent): dementia, micrographia, weak voice and urinary urgency join.**
Parkinson's lowest share 36.2 to 41.0 percent: genes (16 of 39 since G3.17f, p) are the lowest again; steps (21 of 38)
and treatments (18 of 27) are unchanged. No new search: every link had cached papers (nigral gliosis's 25 from C13b's
Haiku run, replayed free into `symptoms/marks.tsv`; leg dystonia's 25 gave no quote, so nothing to check).

**Check.** Opus (pending route, 11 Opus subagents, 95 calls; 9 were cached from C13b's recheck) read all 104 found
quotes on the 17 links, not only Haiku's 12 sound ones (`symptoms-opus/quotes.tsv`; its marks replace only these
links' rows in `symptoms-opus/marks.tsv`, as G3.17p did). Opus called 38 sound. Each was then read by hand against
the link's meaning and the rule from the Codex review of PR 47, which says the quote must name the symptom itself.
That rule was applied the same way to quotes for and against (PR 141 review). 10 papers rejected
(`symptoms/rejected.tsv`; 12 since PR 147's review):
- **Pill-rolling tremor: 0 for, 0 against (was 0 for, 1 against).** Opus accepted 4 more quotes, but they say "rest
  tremor", "Parkinson tremor" or "Parkinsonian tremor" (3 were already rejected for that in G3.13b). The one quote
  against ("the basal ganglia cannot be the driving force behind resting tremor", PMID 22382359) says resting tremor
  too, so it fails by the same rule. With no sound quote the link has no statement, so 16 chains that ended at
  pill-rolling tremor are gone (step chains 128 to 122, gene chains 180 to 170).
- **Dementia: 3 papers for, 0 against (was 1 for).** For: Lewy pathology stages and cortical Lewy burden "are
  associated with higher dementia risk" (41889331); more α-synuclein pathology in the hippocampus and cortex "of PDD
  compared to PDND cases" (33272323); occipital Lewy-related pathology "associated with ... a faster progression to
  dementia in the PD groups" (26721587). The meaning accepts correlation. Opus also called 2 quotes against sound: 55 percent of
  Parkinson's cases at Braak stage 5 to 6 "lacked clinical evidence of dementia" (25888551); no clinical dementia at
  death "irrespective of the presence of cortical Lewy bodies" (28725699). **Rejected in PR 147's review (Codex):**
  the meaning says "Lewy pathology found without the symptom ... is not the link", so such cases are no evidence for
  or against. Also rejected: 3 quotes that say cognitive decline or impairment
  (43070417, 42028419, 42185736), and 20563819's quote against for the same reason. 33272323's old paper-level
  rejection (its "cognitive decline" sentence) is now quote-level, so its PDD sentence counts. The link was contested
  (belief and disbelief 0.43) until the review; now unsupported (belief 0.75), at the bar.
- **Micrographia: 3 papers (was 1).** Basal ganglia output dysfunction "resulting in progressive micrographia"
  (42312129, stated); micrographia "would reflect functional changes in the cortico‐basal ganglia‐thalamo‐cortical
  circuit" (40622366, hedged: "compelling evidence suggests"); basal ganglia motor circuit dysfunction "likely
  contributes to progressive micrographia" (26525918, hedged).
- **Weak voice: 3 papers (was 1).** Dysarthria "stems from the dysfunction of the basal ganglia" and shows as "reduced
  loudness" (43088368, review); hypokinetic dysarthria "caused by basal ganglia dysfunction", with "reduced loudness"
  among its features (41682687); basal ganglia to periaqueductal gray connectivity "may underlie the reduced voice
  loudness" (42875899, hedged).
- **Urinary urgency: 2 papers (was 1).** Nigrostriatal degeneration "impairs the inhibitory control of the micturition
  reflex, resulting in detrusor overactivity" (41459336, hedged: "evidence has suggested"); lower urinary tract
  symptoms "closely associated with dopaminergic degeneration in the substantia nigra-striatal pathway", translating to
  "detrusor overactivity and urgency/urge incontinence" (41947851). The meaning names detrusor overactivity and
  accepts correlation.
- **Dopa-responsive parkinsonism: 0 (Opus 3, all rejected).** Freezing of gait, not parkinsonism (42349894);
  levodopa improves "motor symptoms" (42125157); DAT PET tracks motor severity (42248873). The second is close; a
  meaning that accepted "motor symptoms" of Parkinson's as parkinsonism would admit it, so that is a decision for the
  meaning, not this check.
- **Mask-like facies: 0.** Its one Opus-sound quote says hypomimia, a separate HPO term (42955392 counts for hypomimic
  face). Still 1 paper: dystonia, hypomimic face, shuffling gait, monotonic speech, hallucinations, dysphagia. None:
  cogwheel rigidity, visual hallucination, nigral gliosis (6 quotes, none sound: they describe glial activation itself or glia in general), leg
  dystonia.

**Hedged quotes.** 2 of the 4 new links rest on them. Micrographia has 1 stated paper and 2 hedged; urinary urgency
has 1 stated and 1 hedged. The basal ganglia meaning asks that the first "causes, drives or underlies" the second, and
a hedged causal claim passes, as for constipation in G3.16e. Correlation alone does not pass, and none of these quotes
is only a correlation. The striatal dopamine meaning (urinary urgency) also accepts correlation. Weak voice keeps 2
papers and dementia 3 without a hedge.

**Cautions.** Weak voice's two stated papers describe dysarthria and list reduced loudness among its features. They
name the symptom, but the causal sentence is about the dysarthria. Dementia's quotes for are correlations from
clinicopathological series; Lewy pathology without dementia is common (the two rejected quotes say so), which
the meaning does not count against the link. No person has
checked the marks.

**Read-outs (Parkinson's).** 98 links (99 before; pill-rolling tremor lost its statement), 82 at the bar (78), 53
established, 42 unsupported, 3 contested; 12 with a sound quote against (pill-rolling tremor's rejected); 365 quotes,
65 human.

    P=data/evidence/parkinsons; M=BioLean/Stress/Parkinsons
    IDS=S-dystonia,S-hypomimicFace,S-shufflingGait,S-pillRollingTremor,S-monotonicSpeech,S-micrographia,S-maskLikeFacies,S-weakVoice,S-cogwheelRigidity,S-dopaResponsiveParkinsonism,S-urinaryUrgency,S-dementia,S-hallucinations,S-visualHallucination,S-dysphagia,S-nigralGliosis,S-legDystonia
    uv run python scripts/evidence/link_evidence.py run --links ${P}_symptom_links.json --out $P/symptoms \
        --rejected $P/symptoms/rejected.tsv --lean $M/SymptomStatements.lean --searcher-model haiku \
        --checker-model haiku --pending FILE --ids S-nigralGliosis                      # cached (C13b), 0 pending
    awk -F'\t' -v re="^(${IDS//,/|})\$" 'NR==1 || ($2 ~ re && $9!="not found")' $P/symptoms/marks.tsv > Q.tsv
    uv run python scripts/evidence/link_evidence.py check --links ${P}_symptom_links.json --ids $IDS --quotes Q.tsv \
        --out OUT --checker-model opus --pending FILE                                   # rounds until 0 pending
    # Q.tsv's rows and OUT/marks.tsv's rows replace these links' rows in $P/symptoms-opus/quotes.tsv and marks.tsv
    uv run python scripts/evidence/link_evidence.py review --links ${P}_symptom_links.json --out $P/symptoms \
        --lean $M/SymptomStatements.lean --recheck $P/symptoms-opus --rejected $P/symptoms/rejected.tsv
    # then render_joins.py for symptoms and render_step_chains.py as in "G3.16a, b"

## G3.13e: Parkinson's raphe link, depression by serotonin, hyposmia

**Symptoms 19 to 21 of 58 (depression, hyposmia); steps 20 to 21 of 38 (step 11, serotonergic raphe neuron loss).
Parkinson's lowest share 32.8 to 35.9 percent: genes (14 of 39) are now the lowest; symptoms 36.2, steps 55.3.**

**Carried onto main (PR 141, replaces PR 138).** PR 138 was stacked on PR 137's branch and closed when that branch
was deleted. Its source changes (the raphe hand link in `parkinsons_step_links.py`, `S-depressionSerotonin`, the 5
hyposmia rejections) were re-applied on top of PR 137's two review fixes, which touched only the REM and gut links;
the three G3.13e meanings did not change, so every check is cached and nothing was searched or checked again.
`parkinsons_step_links.py` reproduces the links file byte for byte; `review --recheck`, `render_joins.py` and
`render_step_chains.py` give the same Lean files as PR 138. Read-outs: 99 links, 76 at the bar, 54 established, 41
unsupported, 4 contested, 12 with a sound quote against, 347 quotes (59 human). **Hedges (PR 137's standard: kept only
where the meaning allows):** the raphe link's 2 quotes are stated; depression (5 of 6 hedged) and hyposmia (2 of 3)
rest on hedged quotes, both meanings accept "underlies or correlates with", and neither has 2 stated papers.

**Scope: two of the item's parts are off the checklist.** Stooped posture (HP:0025403), glabellar reflex (HP:0030904),
hypometric saccades (HP:0000571) and neurogenic bladder (HP:0000011) are not among the 58: D4 and D6 dropped them as
features of the atypical monogenic syndromes only (`data/diseases/manifest.json`, `dropped`). They were not searched;
G3.13e was written before D4. Of the three "one paper short", only hyposmia counts.

- **Raphe link (hand).** `parkinsons_step_links.py` writes a hand link from DisMech step 11 to the model's
  serotonergic transmission (GO:0099153, the agent of the anxiety and fatigue links), as program 12's nigral neuron loss
  lowers striatal dopamine; `HAND` now takes a model entity in its normal sense (`entity`), and such a link reads
  "lowers". Its meaning names the raphe neurons' loss and accepts less serotonin, 5-HIAA, SERT or serotonergic
  innervation, in Parkinson's, an animal model or in general. 25 papers, 2 sound: median raphe neuron loss "leads to
  corresponding serotonergic denervation throughout the neuraxis" (PMID 22033559) and 5,7-DHT raphe lesions in rats
  "produced selective and substantial 5-HT depletion" (PMID 40903701). The chain raphe loss, serotonergic transmission,
  anxiety (and fatigue, depression) now joins step 11.
- **Depression by serotonin** (`S-depressionSerotonin`, beside G3.13's neuroinflammation link, which has none). Seeds:
  DisMech's raphe table (PMID 42646502) and HPO's papers. 30 papers, 6 sound after the Opus recheck (Haiku 7; Opus
  turned down 42969617: depression from chronic pain, not Parkinson's). 5 of the 6 are hedged ("might explain", "may
  contribute", "may be the primary cause", "is thought to contribute"); the meaning allows "underlies or correlates
  with", so they stay. The one stated quote is SERT PET: "the significant contribution of SERT dysfunction within the
  limbic system to the development of apathy, depression, and anxiety" (PMID 42064680).
- **Hyposmia: Opus checked Haiku's 22 turn-downs** (all found quotes on the link, `symptoms-opus/quotes.tsv`), as
  G3.16e did for steps. Opus called 11 quotes sound in 9 papers. **5 papers were rejected by hand** (`symptoms/rejected.tsv`):
  they say "olfactory dysfunction", a broader target than hyposmia, the PR 47 rule G3.13d applied to "olfactory
  deficits" (27503075); Opus applied it to that one and not to these. **Kept 3 papers, 2 hedged**: "it is caused by
  α-synuclein (aSyn) pathology in the olfactory system" (42911254, from G3.13d), "Their appearance correlates with the
  systemic distribution of Lewy pathology" of hyposmia among other prodromal signs (28282814), and α-synuclein
  pathology in olfactory circuits "provides a biological rationale" for hyposmia (42513284). The meaning allows
  correlation, so both hedged quotes count; without them hyposmia stays at 1.

**Review fix (PR 141, Codex): one reading of "correlates with", for and against.** The depression meaning accepts
correlation and SERT imaging, but the checker's general rule ("an association ... is not the link") made Haiku turn
down correlations in both directions, and Opus had read only Haiku's 7 sound quotes. Opus read the other 8 (no new
search; `symptoms-opus/quotes.tsv` now holds all 15):
- **For, 4 more quotes:** 2 say dorsal raphe loss is worse in depressed than non-depressed PD patients (42348768,
  42194091, papers already counted), 1 hedged review (42646502, "possibly causing depression"), and the PRKN PET
  study's conclusion (41606302, below). Still out: a list of neurotransmitters (30653247) and "In PD patients without
  depression, apathy, or anxiety, the serotonergic system is likely to remain relatively preserved" (42064680).
- **Against, both sound:** in PRKN-PD "greater severity of depressive symptoms ... were paradoxically associated with
  higher [11C]DASB binding" (41606302, human PET), and a review of genetic PD imaging: "increased SERT binding is
  linked with severe depressive symptomatology" (42244206). Kept: the meaning counts SERT binding as the measure of
  serotonergic integrity (41606302's authors use it "to quantify serotonergic terminals integrity"), and quotes for
  are accepted on that basis (42587556, 42064680). **Caveat:** the review's next sentence explains the finding by
  "concomitant SERT upregulation, typical of depression, and serotonin denervation", so higher binding need not mean
  more serotonin; the review's refs 62 to 67 may include 41606302.
- **Rejected by hand (quote-level, `symptoms/rejected.tsv` now has a quote column):** 41606302's conclusion as
  support ("serotonergic dysfunction ... linked to key non-motor symptoms, particularly depression"). The abstract's
  link to depression is the reversed correlation (higher [11C]DASB binding with higher Beck Depression Inventory
  scores), so the paper counts against, not for. The renderer keeps one quote per paper, so without this the paper's
  result against was hidden behind its conclusion for.
- **Result: depression 7 papers for, 2 against (was 6 and 0); the link is unsupported, not established** (belief
  0.77, disbelief 0.17; contested needs both at least 0.25). Depression still counts toward symptoms (21 of 58
  unchanged). Parkinson's: 53 established, 42 unsupported, 4 contested; 13 links with a sound quote against; 350
  quotes (60 human).
- **Hyposmia: no stricter rule against.** Opus read all 23 found quotes and accepted correlations for (28282814,
  39499184). The one quote against (Witt et al.: "total α-syn expression and distribution exhibited comparable
  levels" across PD, hyposmic and control groups, 41299532) fails because expression levels are not aggregation, the
  rule that also turned down 3 quotes for (overexpressing mice, twice; toxin-raised α-synuclein).

**Search.** As G3.16c, e: pending route, subagents only (Opus queries and extraction, batch 4; Haiku check; Opus
recheck of every Haiku-sound quote on the two new links and of hyposmia's turn-downs; then `review --recheck`).
About 20 subagent calls.

    P=data/evidence/parkinsons; M=BioLean/Stress/Parkinsons
    uv run python scripts/diseases/parkinsons_step_links.py
    uv run python scripts/diseases/symptom_seeds.py ${P}_symptom_links.json data/diseases/checklists/parkinsons/symptoms.tsv
    OPUS="--checker-model haiku --batch 4 --keep-earlier --extractor-model opus --searcher-model opus --pending FILE"
    uv run python scripts/evidence/link_evidence.py run --links ${P}_step_links.json --out $P/steps \
        --rejected $P/steps/rejected.tsv --lean $M/StepStatements.lean $OPUS \
        --ids serotonergicRapheNeuronLoss__serotonergicTransmission          # rounds until 0 pending
    uv run python scripts/evidence/link_evidence.py run --links ${P}_symptom_links.json --out $P/symptoms \
        --rejected $P/symptoms/rejected.tsv --lean $M/SymptomStatements.lean $OPUS --ids S-depressionSerotonin
    # recheck: the raphe link's Haiku-sound rows appended to steps-opus/haiku-sound.tsv, then G3.16e's check;
    # symptoms-opus/quotes.tsv = every depression row (Haiku-sound ones first; the rest since the review fix) and
    # every hyposmia row found in its paper:
    uv run python scripts/evidence/link_evidence.py check --links ${P}_symptom_links.json \
        --ids S-depressionSerotonin,S-hyposmia --quotes $P/symptoms-opus/quotes.tsv --out $P/symptoms-opus \
        --checker-model opus --pending FILE
    uv run python scripts/evidence/link_evidence.py review --links ${P}_symptom_links.json --out $P/symptoms \
        --lean $M/SymptomStatements.lean --recheck $P/symptoms-opus --rejected $P/symptoms/rejected.tsv
    # same review for steps (steps-opus), then render_joins.py for symptoms and render_step_chains.py as in G3.16a, b

## G3.16d: Parkinson's, Opus rereads the 15 step links G3.16c left

**Steps 21 to 35 of 38 (55.3 to 92.1 percent); symptoms 25 to 27 of 58 (hallucinations, dysphagia). Parkinson's lowest
share 43.1 to 46.2 percent: genes (18 of 39) are the lowest share again, just below symptoms (27 of 58, 46.6);
treatments 18 of 27 (66.7) are unchanged.** All 15 zero-paper links reached the 2-paper bar and cover 14 more steps.
Step 36 (intermediolateral nucleus preganglionic neuron loss) is a separate link, not one of the 15: it still has 0
sound papers in 47 and feeds deficient norepinephrine release on standing (step 37), already covered, so it moves no
measure (its own route stays G3.16f).

**The meanings were the gap.** G3.16c reread 13 of the 30 links and left 15 at 0 papers after 24 Haiku-read papers; each
still carried `skeleton_links.py`'s one-line meaning ("name both and say the first causes the second"). Haiku had
proposed almost nothing from them. Each of the 15 was rewritten first to name the two ends in the words papers use and
to say what counts and what does not (the MAPK link names JNK, p38, ERK and serine-129 aggregation; the senescence link
names p16/p21, lost lamin B1 and the SASP; the LRRK2 link asks for a ROC/COR GTPase-domain variant, not G2019S alone;
the pharyngeal link names the pharyngeal and laryngeal nerves and muscle).

**Search.** Pending route, subagents only, as G3.16c: Opus wrote the queries (the new meaning is in the prompt, so the
cache missed) and read the papers for quotes (`--extractor-model opus --keep-earlier`, batch 4), Haiku checked. All 15
ran at 24 papers; the 5 still short (hallucinations, LRRK2, synaptic, PP2A, pharyngeal) then ran at 48. **Opus rechecked
every found quote**, not only the Haiku-sound ones (164 quotes found in a paper across the 15 links; 59 Haiku-sound, 91
Opus-sound, 89 after 2 review rejections), the alpha-mannosidosis rule. The recheck folder is `steps-opus`; `review --recheck` then wrote the marks,
summary and Lean. One safety filter stopped two Opus subagent batches mid-run (G3.16c saw the same); their calls stayed
pending and ran in smaller batches.

**What it shows.**
- **The one-line meaning, not the papers, was the block.** All 15 links had the evidence in Europe PMC all along; a
  meaning that names the measure and the mechanism is what lets Opus find and keep it. G3.16c predicted this ("Opus
  reads more out of the same papers") and G3.16d is the larger test: 15 links from 0 to 2+ papers.
- **Haiku stays the bottleneck.** Nigral senescence: 21 quotes found, Opus kept 14 sound, Haiku 7; calcium: 15 found,
  Opus 10. The recheck of every found quote (not Haiku-sound only) is where most of the gain is.
- **Three links carry a sound quote against as well as for** (LRRK2 autophagy, intestinal tight junction, PP2A): all
  still at the bar (the bar counts supporting papers), but their verdicts are unsupported, not established. The LRRK2
  and tight-junction dissents come from papers that also support the link; the generator used to keep one quote per
  paper and dropped them. It now keeps one per paper and polarity, as `Statement.distinctEvidence` counts them (PR 163
  review). That fix also restores entacapone's dissent (PMID 42730819, `JoinStatements.lean`; established to
  unsupported) and type 2 diabetes's colesevelam dissent (PMID 38551029; stays unsupported). Parkinson's verdicts: 62
  established, 47 unsupported, 4 contested; 16 links with a sound quote against.
- **Review rejection (PR 163).** The Slc10a4 quote (PMID 42380609, conditional deletion of a transporter in serotonergic
  neurons) does not show raphe neuron loss and is rejected in `steps/rejected.tsv`; the raphe-to-anxiety link keeps 5
  papers.

    P=data/evidence/parkinsons; M=BioLean/Stress/Parkinsons
    COMMON="--links ${P}_step_links.json --out $P/steps --checker-model haiku --batch 4 --rejected $P/steps/rejected.tsv \
        --lean $M/StepStatements.lean --link-workers 6 --keep-earlier --extractor-model opus --searcher-model opus --pending FILE"
    uv run python scripts/evidence/link_evidence.py run $COMMON --ids <the 15>                      # rounds until 0 pending
    uv run python scripts/evidence/link_evidence.py run $COMMON --ids <the 5 still short> --max-papers 48
    # recheck every found quote (the 15 links' rows as --quotes, plus the file's other links unchanged) into steps-opus:
    uv run python scripts/evidence/link_evidence.py check --links ${P}_step_links.json --quotes QUOTES \
        --out $P/steps-opus --checker-model opus --pending FILE
    uv run python scripts/evidence/link_evidence.py review --links ${P}_step_links.json --out $P/steps \
        --lean $M/StepStatements.lean --recheck $P/steps-opus --rejected $P/steps/rejected.tsv
    uv run python scripts/diseases/render_step_chains.py ... --through ${P}_step_links.json ... --out $M/Chains.lean

## G3.16e: Parkinson's REM, baroreflex and gut chains finished

**Steps 13 to 20 of 38 (34.2 to 52.6 percent); symptoms 17 to 19 of 58 (constipation, abnormal autonomic physiology).
Parkinson's lowest share 29.3 to 32.8 percent: symptoms stay lowest (genes 14 of 39 since G3.17f, PR 136);
treatments 18 of 27 unchanged.** New steps on a derivation to a
checklist symptom: pontine tegmental alpha-synuclein pathology (to REM atonia loss, then sleep disturbance); gut
dysbiosis, intestinal inflammation and enteric alpha-synuclein seeding (to constipation); cardiac and vascular
denervation, deficient norepinephrine release on standing and baroreflex failure (to autonomic dysfunction).

**Review fix (PR 137, Codex).** The REM hand link's second paper (PMID 28007991, silencing or degeneration of
sublaterodorsal glutamatergic neurons in rats) says nothing about alpha-synuclein pathology, the link's agent, so it
is now in `steps/rejected.tsv`. That left the link 1 paper and steps 19 of 38, until the next fix.

**Review fix 2 (PR 137, CodeRabbit): meanings tightened to the grounded step.** Both enteric seeding and pontine
pathology are grounded as inclusion body assembly (GO:0070841), but the gut meanings accepted alpha-synuclein
expression, levels or accumulation, and the REM meaning accepted a lesion or silencing of the SLD with no
alpha-synuclein. The three meanings now require alpha-synuclein aggregation, aggregates or inclusions, Lewy pathology,
phosphorylated (serine 129) alpha-synuclein pathology or injected fibrils (in the SLD for REM); levels, accumulation,
overexpression, and phosphorylation named only as a drug's signalling step, do not count. All 47 cached quotes found in
their papers on the 3 links were checked again with no new search: Haiku (`check`), then Opus on every one of them, not
only the Haiku-sound ones, so the hedged and the opioid quotes get one judgment (`steps-opus/tightened-in.tsv`).
- **Enteric seeding to constipation: 4 to 3 papers.** Out: the rat opioid quote ("GSK3β/α-Syn hyperphosphorylation
  signaling axis", PMID 40835100; a drug's signalling step, not enteric pathology). Kept: the stated one (phosphorylated
  aggregates "leads to" disturbed colon peristalsis, PMID 42627490) and both hedged ones ("is believed to result from"
  α-synuclein-related pathology, PMID 43030098; Lewy body pathology in the gut plexuses "could explain" constipation,
  PMID 35897024): a hedge does not fail the test elsewhere either (as PMID 40208114, G3.17a). Haiku's new sound quote
  (GI inclusions and dysmotility "tightly connected to αS overexpression", PMID 30774946) Opus turned down as an
  association.
- **Intestinal inflammation to enteric seeding: 2 for and 1 against, to 6 for and 0 against.** Out: "αSyn
  accumulation" after colitis (PMID 37284635). The quote against ("did not show significant changes in colonic α-Syn",
  PMID 32674367) is about levels, so under the same meaning it no longer counts against (rejected in review); the
  same paper's review sentence that enteric inflammation "favors α-Syn aggregation" now counts for. Opus, reading all
  29 quotes, found 4 more papers that name enteric aggregation or pathology (22145021, 42045285, 43081068, 43091756;
  three are reviews, most hedged). 5 Opus-sound quotes are rejected in review by G3.16e's rule for PMID 42921324 (the
  aggregation must be named as enteric) or for naming only overexpression: 42921324's second quote, 42787718,
  43091756's second quote and 34220443.
- **Pontine pathology to REM atonia loss: 1 to 2 papers; steps 19 to 20 of 38.** The lesion sentence of PMID
  33170925 ("manipulative lesion or inactivation of the neurons within the sublaterodorsal tegmental nucleus") now
  fails, so the Lean note is that paper's alpha-synuclein quote ("the α-synucleinopathy and neuron degeneration
  identified within the sublaterodorsal tegmental nucleus acted as the neuropathological substrates"); the renderer
  takes each paper's first sound quote and cannot choose, but the tightened meaning leaves only this one. The second
  paper is a 2022 review (PMID 36362177: "inoculation of α-syn PFFs into the sublaterodorsal (SLD) tegmental nucleus
  ... leading to stationary RWA phenotypes"), which restates the same 2020 experiment. Counted, as G3.12h's DGKE case
  report citing its seed was; **caution: the link rests on one study.** G3.16f looks for an independent one.

**Step out first (rule 4), one decision per chain.**
- **REM: a hand link.** Papers state a sublaterodorsal lesion's outcome (REM sleep without atonia), not the lost
  projection, so G3.16c's pontine pathology to descending drive found 0. `parkinsons_step_links.py` now writes a hand
  link from pontine tegmental alpha-synuclein pathology straight to REM atonia loss (`HAND` takes a skeleton step as
  `target` as well as a symptom); its meaning names the sublaterodorsal nucleus (subcoeruleus, coeruleus/subcoeruleus
  complex) and counted fibril injection, lesion or silencing in animals (since review fix 2, alpha-synuclein
  pathology only), but not the locus coeruleus alone. The DisMech
  two-step route stays in the file (still 0 papers; the step it leaves out, loss of descending drive, is covered).
- **Baroreflex: seeds.** Goldstein's group's cardiac MIBG / fluorodopamine and plasma norepinephrine papers seeded by
  PMID (`SEEDS`: 11971094, 10979878, 18661549, 16216982, 21762927, 9041100, 25638582 and others), plus 27061071 on the
  intermediolateral link. **They gave nothing:** their abstracts give the findings side by side (low supine
  norepinephrine, low fluorodopamine uptake) and no causal sentence; the second papers came from the 48-paper search.
- **Gut: a reworded meaning, plus seeds.** "Enteric alpha-synuclein seeding" is the start of enteric alpha-synuclein
  pathology, so the meanings (until review fix 2 narrowed them) accepted alpha-synuclein expression, accumulation, aggregation or serine-129
  phosphorylation in enteric neurons, and for constipation its measures (slowed transit, weaker colon contractions,
  fewer stools). Seeds: colitis papers (Grathwohl 2021, Stolzenberg 2017, Kishimoto 2019, Resnikoff 2019) and
  gut-seeded fibril papers (Challis 2020, Rota 2019, Kim 2019). A hand link would have needed the same papers.

**Search.** As G3.16c: pending route, subagents only; Opus queries and extraction (`--keep-earlier`, batch 4), Haiku
check, Opus recheck of every Haiku-sound quote, then `--max-papers 48` on the 5 links still short. 271 papers on the 7
links, 86 quotes, 14 Haiku-sound; Opus kept 13 and turned down 1 (PMID 42921324: "α-syn pathology" not named as
enteric; in `steps/rejected.tsv`).

**New: Opus also checks Haiku's turn-downs on the links still short.** After the recheck, 3 links were one paper short
(denervation to norepinephrine, norepinephrine to baroreflex failure, enteric seeding to constipation) and the
intermediolateral link had none. Opus checked all 25 quotes Haiku had turned down on those 4 links
(`steps-opus/haiku-turndowns.tsv`, both directions) and found 8 sound, all supporting: "Neurogenic orthostatic
hypotension is due to a deficiency of norepinephrine release due to damage to sympathetic nerves" (PMID 40851689; Haiku
wanted a standing measurement, though the meaning accepts low norepinephrine in neurogenic orthostatic hypotension);
"insufficient norepinephrine release from sympathetic nerves" as the cause of failed postural vasoconstriction (PMID
28050656); and 4 constipation quotes, 2 hedged ("is believed to result from", "could explain"; PMIDs 43030098,
35897024), 1 stated (phosphorylated alpha-synuclein aggregates in the enteric nervous system "leads to" disturbed colon
peristalsis, PMID 42627490) and 1 in rats with opioids as the trigger (PMID 40835100). `review --recheck` applies
these marks as it does the recheck's. This is the check G3.16c asked for ("Haiku stays the bottleneck").

| link | papers read | papers kept (before) |
|---|---|---|
| pontine pathology raises REM atonia loss (hand, new) | 6 (seeds) | 2 (-); after both review fixes 2, from 1 study |
| cardiac and vascular denervation lowers norepinephrine release on standing | 53 | 4 (1) |
| deficient norepinephrine release raises baroreflex failure | 52 | 2 (1) |
| baroreflex failure raises autonomic dysfunction | 53 | 4 (1) |
| intestinal inflammation raises enteric alpha-synuclein seeding | 7 (seeds) | 2 (0); 1 against; after review fix 2: 6, 0 against |
| enteric alpha-synuclein seeding raises constipation | 53 | 4 (0); after review fix 2: 3 |
| intermediolateral neuron loss lowers norepinephrine release | 47 | 0 (0) |

**What it shows.**
- **One sound quote against (until review fix 2, which counts it as about levels).** "dextran sulfate-induced gut inflammation did not show significant changes in colonic
  α-Syn" (PMID 32674367); the link stays at the bar (2 papers for, 1 against).
- **The REM hand link settled from 2 seed papers (both changed in review, above):** SLD-injected fibrils in mice (Shen 2020, PMID 33170925) and
  genetic silencing of SLD glutamate neurons in rats (Valencia Garcia 2017, PMID 28007991; hedged "might be due to").
- **The intermediolateral link is the one left on these chains** (0 in 47 papers): papers count the neuron loss but
  do not say it lowers norepinephrine release. Its step (36) has no other route to a symptom.

    P=data/evidence/parkinsons; M=BioLean/Stress/Parkinsons
    uv run python scripts/diseases/parkinsons_step_links.py        # hand link, SEEDS; keeps hand-written meanings
    COMMON="--links ${P}_step_links.json --out $P/steps --checker-model haiku --batch 4 --rejected $P/steps/rejected.tsv \
        --lean $M/StepStatements.lean --keep-earlier --extractor-model opus --searcher-model opus --pending FILE"
    uv run python scripts/evidence/link_evidence.py run $COMMON --ids <the 7>          # rounds until 0 pending
    uv run python scripts/evidence/link_evidence.py run $COMMON --ids <the 5 short> --max-papers 48
    awk -F'\t' 'NR==1 || $14=="yes"' $P/steps/marks.tsv > $P/steps-opus/haiku-sound.tsv
    # Haiku turn-downs (found in the paper, not sound) on the links still short:
    awk -F'\t' 'NR==1 || ($2 ~ /^(cardiacAndVascular|deficientNorepinephrineReleaseOnStanding__|intermediolateral|entericAlphaSynucleinSeeding__constipation)/ \
        && $9!="not found" && $14!="yes")' $P/steps/marks.tsv > $P/steps-opus/haiku-turndowns.tsv
    { cat $P/steps-opus/haiku-sound.tsv; tail -n +2 $P/steps-opus/haiku-turndowns.tsv; } > IN.tsv
    uv run python scripts/evidence/link_evidence.py check --links ${P}_step_links.json --quotes IN.tsv \
        --out $P/steps-opus --checker-model opus --pending FILE
    uv run python scripts/evidence/link_evidence.py review --links ${P}_step_links.json --out $P/steps \
        --lean $M/StepStatements.lean --recheck $P/steps-opus --rejected $P/steps/rejected.tsv
    # then render_step_chains.py as in G3.16a, b
    # Review fix 2 (meanings edited in ${P}_step_links.json and HAND); IDS = the 3 links; no search:
    uv run python scripts/evidence/link_evidence.py check --links ${P}_step_links.json --ids $IDS \
        --quotes $P/steps/marks.tsv --out H --checker-model haiku --pending FILE        # rounds until 0 pending
    awk -F'\t' 'NR==1 || $9!="not found"' H/marks.tsv > $P/steps-opus/tightened-in.tsv
    uv run python scripts/evidence/link_evidence.py check --links ${P}_step_links.json --ids $IDS \
        --quotes $P/steps-opus/tightened-in.tsv --out O --checker-model opus --pending FILE
    # the 3 links' rows in $P/steps/marks.tsv replaced by H's, in $P/steps-opus/marks.tsv (and summary) by O's;
    # 5 rejections added to $P/steps/rejected.tsv; then `review` as above and render_step_chains.py

**Subagent note.** Haiku subagents wrote "alpha" for "α" when quoting the prompt in a reason, so `model_calls fill`
held 3 answers back as possibly swapped, round after round. Asking them to copy quoted words character for character
(α stays α) cleared it.

## G3.16f: the intermediolateral step decided, the REM link given an independent paper

Two leftovers from G3.16e, the baroreflex and REM chains. Coverage is unchanged (steps 35 of 38, symptoms 33 of 58,
Parkinson's lowest 56.9 percent): both touch links that already met the bar.

**Step 36 (intermediolateral nucleus preganglionic neuron loss) is the wrong level for Parkinson's; recorded and left,
no hand link.** Step out first (rule 4): the question was whether to give step 36 a hand link to baroreflex failure,
as G3.16e did for the pontine/REM link. The answer is no, on the biology. In Parkinson's the cardiovascular
autonomic lesion is **postganglionic** (cardiac sympathetic denervation on 123I-MIBG / 18F-dopamine, Lewy pathology in
postganglionic sympathetic neurons and ganglia); the intermediolateral cell column (preganglionic) is relatively
spared in PD and is the lesion site in **multiple system atrophy** (where cardiac MIBG is typically normal). The model
already carries the baroreflex chain to the autonomic-dysfunction symptom (HP:0012332) by the postganglionic route:
step 35 (cardiac and vascular sympathetic noradrenergic denervation) → step 37 (deficient norepinephrine release on
standing) → step 38 (baroreflex failure) → symptom, every link at the bar. Adding a hand link from step 36 would
assert the MSA mechanism as PD's (wrong) and change no coverage (the symptom is already covered). So step 36 stays
unsupported — g3.py shows it as "mapped but not covered", the one baroreflex step left. The single quote found in 47
papers (PMID 40719373) names the IML among five central sites with "pathological changes", not neuron loss, and does
not mention standing; it stays not sound.

**REM hand link (pontine tegmental alpha-synuclein pathology → REM atonia loss): now has an independent paper, so it
no longer rests on one study.** G3.16e left it on Shen 2020 (PMID 33170925, SLD fibril injection in mice) and a 2022
paper restating that experiment (PMID 36362177, an A53T BAC-SNCA striatal-inoculation study whose intro quote restates
Shen; the G3.16e note loosely called it "a review"). Two independent alpha-synuclein SLD seeds were added to
`SEEDS` in `parkinsons_step_links.py`:
- **PMID 41548850 (Yasugaki et al. 2026, *Neurosci Res*; Tsukuba WPI-IIIS / Osaka — a group independent of Shen's
  Soochow lab): sound.** G51D mutant α-syn fibrils microinjected into the pontine tegmental area → sequential
  emergence of RBD-like behaviours, motor deficits and dopaminergic loss. Opus: names both ends, right direction,
  verbatim from the abstract. This is the independent confirmation G3.16f sought. (Its first quote, "into the
  brainstem" without the pontine/SLD word, was turned down; the renderer keeps the SLD-naming one.)
- **PMID 31816026 (Taguchi et al. 2020, *Brain*; Kyoto, independent): not sound.** A53T SNCA BAC transgenic mice show
  REM sleep without atonia and phosphorylated α-synuclein in the sublaterodorsal tegmental nucleus, but the sentence
  ties the two only with "Consistent with this observation" — an association, not a causal statement, which the
  meaning (no causal word → not the link) turns down. A near-miss worth recording: the independent biology is there,
  the abstract just does not phrase it causally.
- **PMID 39095359 (GBA L444P SLD fibril model, 2024): not sound.** Same Soochow group as Shen (so a second model, not
  an independent group), and its quotes name sleep fragmentation / a model, not α-syn SLD pathology causing atonia
  loss.

The REM link now has 3 sound papers (33170925, 36362177, 41548850), one of them independent. Still a thin literature:
a wild-type-mouse SLD-seeding preprint (not in PubMed) reports no sleep-architecture change, a contrary finding to
keep in view.

    P=data/evidence/parkinsons; M=BioLean/Stress/Parkinsons
    uv run python scripts/diseases/parkinsons_step_links.py        # adds 31816026, 39095359 to the REM link's SEEDS
    uv run python scripts/evidence/link_evidence.py run --links ${P}_step_links.json --out $P/steps \
        --checker-model haiku --batch 4 --rejected $P/steps/rejected.tsv --lean $M/StepStatements.lean --keep-earlier \
        --extractor-model opus --searcher-model opus \
        --ids pontineTegmentalAlphaSynucleinPathology__remSleepMuscleAtoniaLoss
    # Opus recheck of this link's found rows (sound + turn-downs) into a temp dir, then merge its rows into
    # $P/steps-opus/marks.tsv (replace this link's rows), then:
    uv run python scripts/evidence/link_evidence.py review --links ${P}_step_links.json --out $P/steps \
        --lean $M/StepStatements.lean --recheck $P/steps-opus --rejected $P/steps/rejected.tsv
    # then render_step_chains.py as in "G3.16a, b", scripts/dev/lake.sh build the StepStatements module, and g3.py

## G3.16c: Parkinson's step links reread by Opus

**Steps 8 to 13 of 38 (21.1 to 34.2 percent). Steps are no longer Parkinson's lowest share: genes are (11 of 39,
28.2 percent); symptoms 17 of 58 (29.3) and treatments 18 of 27 (66.7) are unchanged.** New steps on a derivation to a
checklist symptom: mitochondrial dysfunction, oxidative stress (both to dopaminergic neuron loss), ER stress (to
autophagy), blood-brain barrier dysfunction (to neuroinflammation), and loss of descending drive to the inhibitory
premotor neurons (to REM atonia loss, then sleep disturbance).

**Which links.** 13 of the 30 G3.16a, b links: the 6 with one paper, the 2 links that would finish the gut chain to
constipation, the baroreflex hand link, and the 5 upstream REM and baroreflex links that found nothing. Their
`meaning` was rewritten first: the REM links now name the sublaterodorsal nucleus (subcoeruleus, peri-locus coeruleus
alpha) and its glutamatergic drive to the GABA/glycinergic premotor neurons of the ventromedial medulla (magnocellular
reticular formation, ventral gigantocellular nucleus); the baroreflex links name postganglionic denervation (MIBG,
fluorodopamine), the intermediolateral cell column, and the plasma norepinephrine rise on standing. The other 15
zero-paper links were not reread (G3.16d).

**Search.** Pending route, subagents only. The 8 unchanged links kept their Haiku queries and papers; the 5 rewritten
links got new Opus queries (the meaning is in the prompt, so the cache missed). Opus read the papers for quotes
(`--extractor-model opus --keep-earlier`, batch 4), then `--max-papers 48` for the 9 links still short. Haiku checked,
Opus rechecked every Haiku-sound quote. 529 papers on the 13 links; quotes 62 to 207 (Opus proposed 145); Haiku-sound
5 to 39 on these links; Opus kept 38 of 47 Haiku-sound quotes across the file and turned down 9 (in
`steps/rejected.tsv`, one row per quote). One sound quote is against a link: Ndufs4 knockout in mice does not cause
dopaminergic neuron loss (PMID 38744846, mitochondrial dysfunction).

| link | papers read | papers kept (before) |
|---|---|---|
| mitochondrial dysfunction raises dopaminergic neuron loss | 49 | 4 (1) |
| oxidative stress raises dopaminergic neuron loss | 48 | 5 (1) |
| ER stress lowers autophagy | 24 | 2 (1) |
| blood-brain barrier dysfunction raises neuroinflammation | 48 | 4 (1) |
| loss of descending drive raises REM atonia loss | 24 | 5 (0) |
| gut dysbiosis raises intestinal inflammation | 50 | 3 (1) |
| cardiac denervation, deficient norepinephrine on standing, baroreflex failure to autonomic dysfunction (3 links) | 48, 48, 24 | 1 each (0) |
| pontine pathology raises loss of descending drive | 24 | 0 (0) |
| intestinal inflammation to enteric seeding; enteric seeding to constipation; intermediolateral neuron loss | 50, 46, 46 | 0 (0) |

**What it shows.**
- **Opus reads more out of the same papers.** On the 24 cached papers Opus found the second paper for ER stress; the
  other 3 one-paper links into the model needed papers 25 to 48 as well, as RA's G3.10d found.
- **Haiku stays the bottleneck on generic links.** Mitochondrial dysfunction: 42 quotes, 8 Haiku-sound, Opus kept 4.
  Haiku turned down "mitochondrial dysfunction-induced DAergic neurodegeneration" (PMID 43167331) as the agent being
  only "the inducer"; Opus's checker never saw it.
- **The REM chain's intermediate step is not how papers say it.** SLD papers say a lesion or ablation of the
  sublaterodorsal neurons causes REM sleep without atonia; Opus rejected both Haiku-sound quotes on pontine pathology
  to descending drive because they state the outcome, not the lost projection. Merging the two DisMech steps (or a
  hand link "sublaterodorsal damage raises REM atonia loss") would join pontine pathology (G3.16e).
- **Two chains are one paper short on every link.** Baroreflex: denervation, deficient norepinephrine and baroreflex
  failure have 1 paper each; the gut chain stops at intestinal inflammation (0 papers on both links after it in about
  50 each).
- A safety filter stopped one Opus subagent (6 extraction calls on gut papers); a fresh subagent answered them.

    P=data/evidence/parkinsons; M=BioLean/Stress/Parkinsons
    COMMON="--links ${P}_step_links.json --out $P/steps --checker-model haiku --batch 4 --rejected $P/steps/rejected.tsv \
        --lean $M/StepStatements.lean --link-workers 6 --keep-earlier --extractor-model opus --pending FILE"
    uv run python scripts/evidence/link_evidence.py run $COMMON --ids <8 unchanged> --searcher-model haiku   # rounds until 0 pending
    uv run python scripts/evidence/link_evidence.py run $COMMON --ids <5 rewritten> --searcher-model opus
    # then the same two with --max-papers 48 and --ids the links still short; Opus recheck as in G3.16a, b;
    # turn-downs to $P/steps/rejected.tsv, rerun (cached), render_step_chains.py as in G3.16a, b.
    # After rebasing on PR 126: `link_evidence.py review --links ... --out $P/steps --lean $M/StepStatements.lean
    #     --recheck $P/steps-opus --rejected $P/steps/rejected.tsv` (no change: every quote Opus kept, it marked as Haiku did).

## G3.16a, b: Parkinson's DisMech step links signed and searched

**Steps 6 to 8 of 38 (15.8 to 21.1 percent), still Parkinson's lowest share. Symptoms 17 of 58 (29.3), genes 11 of 39
(28.2) and treatments 18 of 27 (66.7) are unchanged.** Iron accumulation and ferroptosis (step 29) reaches the motor
symptoms through program 12's chain; REM sleep muscle atonia loss (step 22) reaches sleep disturbance on its own link.

**Why not `skeleton_links.py`.** Parkinson's model is program 12's hand-built chain (`BioLean/Stress/Parkinsons`), not
the DisMech skeleton, so a link searched on the skeleton's entities would never chain onto the stated steps.
`scripts/diseases/parkinsons_step_links.py` writes the 30 links on the model's entities where a step is already in it
(dopaminergic neuron loss is `nigralNeuronLoss`, mitochondrial dysfunction is `oxPhos`), the other 27 steps as new
entities with the skeleton's grounding (`StepEntities.lean`) and a mapping row each, by entity name only: three new
steps are inclusion body assembly in a context, and a curie would have matched them to alpha-synuclein aggregation
(a false 3-step gain, caught before the search). Signs are set from which end is the normal function, not by
`skeleton_links.flipped`, which flips local steps named for a dysregulation ("LRRK2 GTPase Domain Dysregulation").

The 30 links: the 23 with `fills_steps` set (`stepout_imports.tsv`), the 5 upstream links on the REM sleep and
baroreflex chains, and 2 hand symptom links (REM atonia loss raises sleep disturbance, HP:0002360; baroreflex
vasoconstriction lowers abnormal autonomic physiology, HP:0012332). Dysphagia is the checklist's HP:0002015; DisMech's
link ends at oropharyngeal dysphagia (HP:0200136), its child.

**Search.** Pending route, Haiku queries, extraction and checker (24 papers a link), Opus recheck of every Haiku-sound
quote. 737 papers read, 142 quotes proposed (0 to 9 a link), 15 Haiku-sound, Opus kept 13. Opus turned down tight
junction loss raising intestinal inflammation (the quote never says the junction proteins are lost in the disease)
and cardiac denervation lowering norepinephrine release on standing (general noradrenergic depletion, not release on
standing); both are in `steps/rejected.tsv`. Europe PMC was slow and dropped requests throughout (about 15 a minute).

| link | papers kept |
|---|---|
| REM atonia loss raises sleep disturbance (hand) | 6 |
| iron accumulation and ferroptosis raise dopaminergic neuron loss | 2 |
| mitochondrial dysfunction, oxidative stress raise dopaminergic neuron loss; ER stress lowers autophagy; blood-brain barrier dysfunction raises neuroinflammation; gut dysbiosis raises intestinal inflammation | 1 each |
| the other 23 | 0 |

**The yield is the finding.** Haiku proposed few quotes from 24 papers a link (type 2 diabetes's G3.8i found 83
Haiku-sound in 349 papers; here 15 in 737). One more paper each on the 4 one-paper links into the model would cover
mitochondrial dysfunction, oxidative stress, ER stress and blood-brain barrier dysfunction (12 of 38). The REM chain's
upstream links (pontine pathology, loss of descending drive) found nothing in 24 papers.

**Chains.** `render_step_chains.py` now takes `--steps` and `--symptoms` more than once, `--namespace`, and `--through
LINKS` (only chains using one of that file's links; a new symptom link is then a derivation on its own), so the new
links chain onto program 12's statements and the G3.13 symptom links without re-rendering those: 117 step chains and
126 gene chains (read-outs: PINK1, PRKN and CHCHD2 reach the motor symptoms through oxidative phosphorylation and
the new mitochondrial link, not yet at the bar).

    P=data/evidence/parkinsons; M=BioLean/Stress/Parkinsons
    uv run python scripts/diseases/parkinsons_step_links.py        # keeps hand-written meanings
    uv run python scripts/evidence/link_evidence.py run --links ${P}_step_links.json --out $P/steps \
        --searcher-model haiku --checker-model haiku --batch 4 --rejected $P/steps/rejected.tsv --pending FILE \
        --lean $M/StepStatements.lean --link-workers 6
    awk -F'\t' 'NR==1 || $14=="yes"' $P/steps/marks.tsv > $P/steps-opus/haiku-sound.tsv
    uv run python scripts/evidence/link_evidence.py check --links ${P}_step_links.json \
        --quotes $P/steps-opus/haiku-sound.tsv --out $P/steps-opus --checker-model opus --pending FILE
    # Opus turn-downs to $P/steps/rejected.tsv, rerun the search (cached), then:
    uv run python scripts/diseases/render_step_chains.py --steps ${P}_links.json $M/Statements.lean \
        --steps ${P}_step_links.json $M/StepStatements.lean --symptoms ${P}_symptom_links.json $M/SymptomStatements.lean \
        --symptoms ${P}_step_links.json $M/StepStatements.lean --joins ${P}_join_links.json $M/JoinStatements.lean \
        --through ${P}_step_links.json --namespace BioLean.Stress.Parkinsons --out $M/Chains.lean

## G3.15: skeletons for the 8 small diseases D3 brought in

**Each is its DisMech skeleton, built and registered as G3.12d did** (`SMALL_ADDED`; 31 skeletons, all compile), a
default build root with an entry in `data/diseases/lean_models.json`, and a signed links file from
`skeleton_links.py` (`data/evidence/<slug>_links.json`, `"need": 1`) ready for the G3.5 search. Nothing is
hand-curated and nothing is searched yet, so every share stays 0, as G3.12d's did before its search.

| disease | symptoms | genes | treatments | steps | links (claims that read "lowers") | links with a DisMech seed |
|---|---|---|---|---|---|---|
| Gaucher disease | 0 of 147 (20 in the model) | 0 of 1 (1) | 0 of 5 (0) | 0 of 21 (21) | 51 (12) | 49 |
| Fabry disease | 0 of 67 (19) | 0 of 1 (1) | 0 of 4 (0) | 0 of 18 (18) | 52 (16) | 44 |
| alpha-mannosidosis | 0 of 92 (54) | 0 of 1 (1) | 0 of 1 (0) | 0 of 5 (5) | 77 (72) | 11 |
| achondroplasia | 0 of 63 (28) | 0 of 1 (1) | 0 of 1 (0) | 0 of 11 (11) | 38 (0) | 28 |
| Rett syndrome | 0 of 46 (13) | 0 of 1 (1) | 0 of 1 (0) | 0 of 10 (10) | 29 (14) | 0 |
| adrenoleukodystrophy | 0 of 92 (10) | 0 of 1 (1) | 0 of 1 (0) | 0 of 10 (10) | 23 (2) | 19 |
| cystinosis | 0 of 92 (44) | 0 of 1 (1) | 0 of 1 (0) | 0 of 7 (7) | 64 (0) | 7 |
| Friedreich ataxia | 0 of 57 (12) | 0 of 1 (1) | 0 of 1 (0) | 0 of 9 (9) | 25 (3) | 25 |

"In the model" (brackets) means the skeleton has an entity for the item. Read-outs:
`uv run python scripts/coverage/g3.py --disease <slug> -v`.

- **Every gene and every step is in the model; no drug is**, as for the first three. Treatments need join links.
- **Symptoms are the gap.** DisMech lists 10 to 54 of each checklist's HPO terms; Gaucher has 20 of 147, adrenoleukodystrophy
  10 of 92. The rest need hand-written symptom links, as RA's G3.10b did.
- **Alpha-mannosidosis reads 72 of 77 claims as "lowers".** Its storage step carries GO's normal process (glycoprotein
  catabolic process, `DECREASED`), so `skeleton_links.py` flips every link out of it: "glycoprotein catabolic process
  lowers hearing impairment". That is the rule working; the `meaning` keeps DisMech's direction for the checker.
- **Rett syndrome cites no paper on any link**, as sickle cell did: its search has no seeds.


## G3.8c: asthma, genes and treatments

**Step out (rule 4).** As for RA and type 2 diabetes: ChEMBL's mechanism of action gives drug to target for all 35
checklist drugs, the DisMech skeleton (`BioLean/Lib/Diseases/Asthma.lean`, 10 steps, 12 symptoms, 17 genes) gives the
steps, and `gene_steps.py` (`gene_steps.tsv`, G3.8g) places 31 checklist genes on a step (with GO experimental seed
papers where available). None gives a quote, so the quotes come from the G3.5 search.

**The links** (`data/evidence/asthma_join_links.json`, 66: all 35 checklist drugs and 31 GO- or DisMech-placed
checklist genes; entities in `BioLean/Lib/Diseases/Asthma/JoinEntities.lean`). Every link is on a skeleton step (D1,
D14; no symptom-only joins):

- **Treatments (35):** 12 on step 3, bronchoconstriction (beta-2 agonists, epinephrine, tiotropium, theophylline,
  montelukast, zileuton, cromolyn, methacholine); 6 biologics on step 2, type 2 immune response / Th2 signaling
  (omalizumab, mepolizumab, reslizumab, benralizumab, dupilumab, tezepelumab); 17 glucocorticoids on step 1, airway
  inflammation.
- **Genes (31):** 17 on step 2 (type 2 immune response: IL4, IL13, IL4R, STAT6, IL5, GATA3, IRF4, TNFSF4, IL33, CD28,
  FCER1G, PRKCQ, RORA, NOD2, IL6, TBX21, PTPRC), 2 on step 3 (bronchoconstriction: ADORA1, TPCN2), 5 on step 1 (airway
  inflammation: IL2RA, IL18R1, APOE, SHARPIN, SLC39A8), 3 on step 5 (airway remodeling: SMAD3, PPARG, IL2), 1 on step 6
  (deacetylation: HDAC7), 3 on step 8 (early-life rhinovirus wheeze: CDHR3, IRF1, TRAF3).

**Search (2026-12-13), pending route:** all 66 links at 12 papers per link (extraction in batches of 2 calls, first check
in batches of 8, via Flash subagents; started from coordinator WIP `c4cd4ad`). 197 quotes proposed, all found word for
word; 172 marked sound in the first pass. **Strict recheck** (`data/evidence/asthma/joins-opus/`, Gemini 4 Neon
subagents) rechecked all 172 and kept **128** (44 turned down, recorded in `data/evidence/asthma/joins/rejected.tsv`).
111 quotes kept in Lean (one per paper per link) on 39 statements (20 treatments, 19 genes); 27 links meet the 2-paper
supporting bar.

| | before | after |
|---|---|---|
| treatments at the 2-paper bar | 0 of 35 | **17 of 35 (48.6 percent)** |
| genes at the 2-paper bar | 0 of 124 | **10 of 124 (8.1 percent)** |
| symptoms | 0 of 8 | 0 of 8 (0.0 percent) |
| steps | 0 of 10 | 0 of 10 (0.0 percent) |
| asthma's lowest share | 0 | 0.0 percent (symptoms, steps) |

- **Treatments joined (17):** albuterol, formoterol, salmeterol, epinephrine, tiotropium, theophylline, montelukast,
  methacholine (bronchoconstriction); all 6 biologics — omalizumab, mepolizumab, reslizumab, benralizumab, dupilumab,
  tezepelumab (type 2 response); budesonide, dexamethasone phosphoric acid, fluticasone propionate (airway
  inflammation). **One supporting paper short (3):** dexamethasone (1 for, 1 against), vilanterol (1), methylprednisolone
  (1). **No sound quote (15):** pirbuterol, zileuton, cromolyn, and 12 glucocorticoids (beclomethasone dipropionate,
  ciclesonide, flunisolide, fluticasone furoate, hydrocortisone, hydrocortisone hemisuccinate, methylprednisolone
  hemisuccinate, mometasone furoate, prednisolone, prednisolone phosphoric acid, prednisone, triamcinolone acetonide).
  As for RA, glucocorticoid esters/salts by exact checklist name rarely appear in mechanistic airway-inflammation
  sentences.
- **Genes joined (10):** IL4, STAT6, IL5, GATA3, IRF4, TNFSF4, IL33, RORA, PTPRC (type 2 response); CDHR3 (rhinovirus
  wheeze). **One supporting paper short (9):** APOE (1 for, 1 against), SHARPIN (2 quotes in 1 paper), IL13, IL4R,
  PRKCQ, NOD2, IL6, SMAD3, PPARG. **No sound quote (12):** CD28, FCER1G, TBX21, ADORA1, TPCN2, IL2RA, IL18R1, SLC39A8,
  IL2, HDAC7, IRF1, TRAF3.
- **Against (4 links, 1 paper each):** dexamethasone (PMID 42389502), dexamethasone phosphate (PMID 42948214), TNFSF4
  (PMID 42409961), APOE (PMID 41042267).
- **Steps and symptoms do not move.** DisMech's 22 asthma skeleton links are still unsigned (11 step-to-step, 11 step-to-symptom), so no derivation
  reaches a symptom yet; signing and searching them (as G3.8i did for type 2 diabetes) is the next lever.
- **Cautions.** 97 of the 128 kept quotes are from papers dated 2026 and 63 are from reviews (24 human, 32 animal,
  9 cell). No person has checked the marks.

Rerun (cached, so free):

    L=data/evidence/asthma_join_links.json; D=data/evidence/asthma/joins
    uv run python scripts/evidence/link_evidence.py run --links $L --out $D \
        --searcher-model haiku --checker-model haiku --max-papers 12 --link-workers 5 \
        --rejected $D/rejected.tsv --pending FILE \
        --lean BioLean/Lib/Diseases/Asthma/JoinStatements.lean
    uv run python scripts/evidence/link_evidence.py check --links $L --quotes $D-opus/haiku-sound.tsv --out $D-opus \
        --checker-model opus --pending FILE
    uv run python scripts/diseases/render_joins.py $L BioLean/Lib/Diseases/Asthma/JoinStatements.lean \
        BioLean/Lib/Diseases/Asthma/Joins.lean
    uv run python scripts/coverage/g3.py --disease asthma
## G3.15b: Friedreich ataxia, signed and searched

**Symptoms 0 to 3 of 57 (5.3 percent), steps 0 to 5 of 9 (55.6 percent). Genes (FXN, 0 of 1) and treatments
(omaveloxolone, 0 of 1) stay 0, so the lowest share stays 0.** First of the 8 G3.15 skeletons searched.

**Search.** Pending route, subagents only: Opus queries and extraction (batches of 3 calls), Haiku checker (batches of
8), Opus recheck of every Haiku-sound quote. `"need": 1`; all 25 links have a DisMech seed. 588 papers read, 108
quotes (59 papers), all found word for word. Europe PMC was slow (other agents searching too); a run stops after three
time-outs on one paper, and the HTTP cache lets a rerun resume.

**Compound step names.** DisMech names four steps as pairs ("Frataxin Deficiency and Iron-Sulfur Cluster Assembly
Defect", "Mitochondrial Bioenergetic Failure and Oxidative Stress", "FXN GAA Repeat Expansion and Epigenetic
Silencing", "Dentate Nucleus and Spinocerebellar Tract Degeneration"). The generated meaning ("the quote must name
both") made Haiku ask for all four parts: 81 of 108 quotes were "partly", and the root link (GAA expansion to frataxin
deficiency) had 0 sound of 18, although many quotes say "GAA expansion ... leading to reduced frataxin". The 14
meanings that touch these steps now say a quote names such a step if it names either part. Only the checker ran again
on the 108 quotes (the meaning is also in the query and extraction prompts, so a full rerun would have searched again).

| | Haiku sound | Opus kept | links with a sound quote |
|---|---|---|---|
| first meanings | 11 | 9 | 6 |
| compound steps by either part | 37 | 34 (one against) | 10 (9 supporting) |

- **Joined:** GAA expansion raises frataxin deficiency / Fe-S assembly defect (11 quotes from 9 papers); frataxin
  deficiency raises bioenergetic failure and oxidative stress (12 quotes from 9 papers); oxidative stress to DRG neuron loss, optic atrophy (a general LHON/DOA statement),
  beta-cell apoptosis; DRG loss to peripheral neuropathy and impaired proprioception; corticospinal tract degeneration
  to Babinski sign and spasticity (general statements; the spasticity one is about HSP).
- **Against:** the one sound quote on muscle weakness says the subclinical mitochondrial myopathy "does not typically
  lead to weakness; most weakness is related to upper motor neuron issues" (PMID 41447358).
- **Opus turned down 3** (`rejected.tsv`): beta-cell "death" is not apoptosis in the quote's own words (so diabetes
  stays unjoined), DRG pooled with peripheral nerves for "overall ataxia severity", and an optic nerve energy statement.
- **No quote:** ataxia, dysarthria, nystagmus, dysphagia (dentate step reached by none), hypertrophic cardiomyopathy
  (cardiomyocyte step), scoliosis and pes cavus (skeletal step), areflexia, vibratory sense. Several of these are the
  counted symptoms DisMech holds; papers state them as features of the disease, not as results of a step.
- **Genes and treatment need join links** (G3.8's route), as for the first three small diseases.
- **Sign fix after the search (PR 122 review).** The checker ran with the old signs: the root link and the two
  cardiomyocyte links read "lowers" in its prompt and in `check/summary.json` and `opus/summary.json`, which are kept
  as run. All three now read "raises" (`skeleton_links.py`, `NAMED_FOR_FUNCTION`). The root link's kept quotes all say
  GAA expansion reduces frataxin, which is the corrected claim; the cardiomyocyte links have no sound quote.

    uv run python scripts/evidence/link_evidence.py run --links data/evidence/friedreich_ataxia_links.json \
        --out data/evidence/friedreich_ataxia/links --searcher-model opus --checker-model haiku \
        --rejected data/evidence/friedreich_ataxia/rejected.tsv --link-workers 2 --pending FILE
    # checker only, on every quote, with the edited meanings
    uv run python scripts/evidence/link_evidence.py check --links data/evidence/friedreich_ataxia_links.json \
        --quotes data/evidence/friedreich_ataxia/links/marks.tsv --out data/evidence/friedreich_ataxia/check \
        --checker-model haiku --pending FILE
    # sound.tsv = the rows of check/marks.tsv with sound = yes; Opus recheck renders the Lean statements
    uv run python scripts/evidence/link_evidence.py check --links data/evidence/friedreich_ataxia_links.json \
        --quotes data/evidence/friedreich_ataxia/sound.tsv --out data/evidence/friedreich_ataxia/opus \
        --checker-model opus --lean BioLean/Lib/Diseases/FriedreichAtaxia/Statements.lean --pending FILE
    uv run python scripts/diseases/skeleton_chains.py data/evidence/friedreich_ataxia_links.json \
        BioLean/Lib/Diseases/FriedreichAtaxia/Statements.lean BioLean/Lib/Diseases/FriedreichAtaxia/Chains.lean

## G3.17a: type 2 diabetes, the curated GO-placed genes

**Genes 1 to 14 of 243 (0.4 to 5.8 percent), still type 2 diabetes's lowest share.** Symptoms (2 of 3), treatments
(22 of 41) and steps (8 of 13) are unchanged.

**The links** (35 new, `data/evidence/type_2_diabetes_join_links.json`; 31 new gene entities in
`BioLean/Lib/Diseases/Type2Diabetes/JoinEntities.lean`, the 4 skeleton genes reuse `Type2Diabetes.lean`). Of the 42
unlinked checklist genes that `gene_steps.tsv` places on a step by curated GO, each gets one step, seeded with that
annotation's PMIDs (20 links have seeds). The sign is the gene's normal product on the step's normal process (G3.8's
convention): KATP subunits ABCC8 and KCNJ11, MTNR1B, PIM3 and INHBB lower insulin secretion; ENPP1, GRB10 and GRB14
lower insulin receptor signalling; GCKR lowers glucose homeostasis (its loss-of-function P446L lowers fasting glucose).
**Not linked (7):** the GO placement says nothing about the step. BEND3, HCN1 and SLC1A2 reach step 10 (islet amyloid
polypeptide oligomerisation) only through their own homo-oligomerisation; TTN and AKAP6 reach step 11 (incretin axis)
through cAMP/PKA signalling in heart and muscle; ZNF236 is IEP only (its expression responds to glucose); TFAP2B's IMP
rests on genetic association alone (PMIDs 15940393, 19325541), with no direction.

**Search (2026-12-13), pending route as G3.8c:** Haiku 5.5 subagents wrote the queries, extracted quotes (up to 12
papers a link) and checked them; six rounds of answers to reach 0 waiting calls (35, 55, 76, 43, 50, 1 calls). 135
quotes, 56 Haiku-sound. **Opus 5.5 rechecked all 56 and kept 48**; its 8 turn-downs are in `joins/rejected.tsv` (rows
marked G3.17a), mostly quotes naming the gene and the step with no direction (KCNJ11 "necessary for normal regulation",
SLC30A8 "regulates insulin secretion", INHBB hyperinsulinaemia without secretion), plus FGFR4 as a conduit of intestinal
FXR, IRS1 with the kinase cascade as agent, and a T-cell LEPR knockout.

| | genes |
|---|---|
| **Joined, 2 or more papers for (13 new):** | ABCC8 (4), ADCY5 (2), ENPP1 (2), GCKR (3), GRB10 (2), GRB14 (3), HNF1A (3), INS (2), LEPR (2), RFX6 (2), SLC30A8 (3), TCF7L2 (4 for, 1 against), VPS13C (2) |
| **One paper short (8):** | AKT2, INHBB, IRS1, IRS2, KCNJ11, PIM3, PPARG, WIPI1 |
| **No sound quote (14):** | ACSL1, FBXW7, FGFR4, HNF4A, IGF1R, IL12B, LPL, MTNR1B, NKX6-1, PDE3A, PGM1, PNPLA3, PTPN22, WFS1 |

Review fix (PR 125): G-INHBB-03 (activin B did not change islet insulin secretion) is against, as the Opus recheck
said; Haiku's row had another quote's reason. INHBB now has 0 papers for and 1 against. Cause (found after): on the
pending route a subagent filed the Haiku answers for -03 and -04 under each other's keys; `model_calls fill` now holds
such answers back, and `link_evidence.py run --recheck` / `review` let the Opus mark reach Lean.

Unswap (PR 130): the two cached Haiku answers were swapped back (with sickle cell's two pairs, G3.12f), and the
rerun from cache makes G-INHBB-04 Haiku-sound: "activin B signaling via ALK7 in the pancreas may be important for
inhibiting basal and glucose-dependent insulin secretion" (PMID 40208114, a review). Opus kept it (hedged, but names
both ends and the direction). INHBB: 1 paper for, 1 against; still one short (G3.17i).

**48 papers with PMC full text does not reach a second paper (G3.17i-a).** After G3.17i joined 5 of the 8 one-short
genes at 24 papers, INHBB, PIM3 and WIPI1 were reread at `--max-papers 48 --full-text pmc` (Europe PMC search, PMC
full text), then the Haiku-sound rows rechecked by Opus. The searches returned 33 (WIPI1), 36 (INHBB) and 40 (PIM3)
papers — below the 48 cap, so the queries are exhausted. Only one new quote appeared, INHBB G-INHBB-07 (PMID
37761001), not sound; PIM3 and WIPI1 surfaced none. Each keeps one sound support (INHBB 19273500, WIPI1 39961409, PIM3
21099329 — both PIM3 quotes are this one paper), so none reaches the 2-paper bar and the three are dropped from the
one-short list. WIPI1's only route to a second link would be a second step (autophagy/mitophagy in place of the weak
mitochondrial-dysfunction step), not pursued (low priority; the gene ceiling moves the share little). Rerun:

    D=data/evidence/type_2_diabetes/joins
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/type_2_diabetes_join_links.json \
        --out $D --rejected $D/rejected.tsv --searcher-model haiku --checker-model haiku --max-papers 48 \
        --keep-earlier --full-text pmc --ids G-INHBB,G-PIM3,G-WIPI1 --link-workers 3 \
        --lean BioLean/Lib/Diseases/Type2Diabetes/JoinStatements.lean
    # then the Opus recheck / review below, confined to the 3 ids so the shared joins-opus marks are not clobbered

- **Ceiling:** 36 of 243 genes now have a link (GCK and the 35); the other 207 reach no step by curated GO.
  The gene share cannot pass 14.8 percent without new steps or a looser placement.
- **Chains:** `Chains.lean` now has 31 gene chains, 7 of them through a DisMech step link.
- **Cautions.** SLC30A8's sign is contested: human loss-of-function carriers are protected from type 2 diabetes,
  while the kept quotes (overexpression raises secretion, loss impairs crystallisation and secretion) are for. TCF7L2
  has one sound quote against (overexpression in human islets lowers secretion). VPS13C's two quotes are from
  Parkinson's work (mitochondrial dysfunction outside the islet). INS's quotes are textbook insulin signalling. No
  person has checked the marks.

Rerun (cached, so free): as G3.8c's commands, with the 35 `G-` ids in OTHER_IDS (12 papers), then

    D=data/evidence/type_2_diabetes/joins
    awk -F'\t' 'NR==1 || $14=="yes"' $D/marks.tsv > $D-opus/haiku-sound.tsv
    uv run python scripts/evidence/link_evidence.py check --links data/evidence/type_2_diabetes_join_links.json \
        --quotes $D-opus/haiku-sound.tsv --out $D-opus --checker-model opus --pending FILE
    # the recheck's marks win, then rejections (added after PR 125; no model call)
    uv run python scripts/evidence/link_evidence.py review --links data/evidence/type_2_diabetes_join_links.json \
        --out $D --recheck $D-opus --rejected $D/rejected.tsv --lean BioLean/Lib/Diseases/Type2Diabetes/JoinStatements.lean
    uv run python scripts/diseases/render_joins.py ...      # as G3.8c
    uv run python scripts/diseases/render_step_chains.py ... # as G3.8i, --treatments

## G3.17-gaf: the GO annotation's own PMIDs as the first (and only) source

**Test, not a change.** Would the PMID the human GAF cites behind each gene placement reach the 2-paper bar on its
own, before (or instead of) the free PubMed search? For type 2 diabetes's 14 GO-placed genes with no sound quote
(ACSL1, FBXW7, FGFR4, HNF4A, IGF1R, IL12B, LPL, MTNR1B, NKX6-1, PDE3A, PGM1, PNPLA3, PTPN22, WFS1).

**The seeding already exists.** `gene_steps.py` reads the pinned human GAF (`bl.fetch("gaf")`, UniProt 2026-07-28) and
`gene_links.py` writes each link's `seed_pmids` from the experimental PMIDs (`EXP`/`IDA`/`IMP`/... ) on the term that
placed the gene. `link_evidence.py run` reads those seed papers first and searches only when they leave the link
short (`run_link`); `--max-papers 0` reads the seeds and never searches. So "GAF papers alone" is one command, no new
option:

    uv run python scripts/evidence/link_evidence.py run --links data/evidence/type_2_diabetes_join_links.json \
        --ids G-ACSL1,G-FBXW7,G-FGFR4,G-HNF4A,G-IGF1R,G-IL12B,G-LPL,G-MTNR1B,G-NKX6-1,G-PDE3A,G-PGM1,G-PNPLA3,G-PTPN22,G-WFS1 \
        --out OUT --searcher-model haiku --checker-model haiku --max-papers 0

**Result: 0 of 14 reach the bar from GAF papers alone, the same 0 as the 12-paper search, for $0.002 (cached).** No
Haiku-sound support on any seed paper, so there was nothing for the Opus recheck to see.

- **6 of the 14 have no GAF seed at all** (FGFR4, HNF4A, IGF1R, NKX6-1, PDE3A, PGM1): the pinned snapshot places them
  only by homology or electronic annotation (`ISS`/`IEA`/`IBA`) or by an author statement (`TAS`, which the
  experimental-only filter drops), so the GAF cites no experimental paper. `--max-papers 0` reads nothing for them.
- **The 8 with a GAF seed give 0 sound supports.** Four (IL12B, LPL, PNPLA3, WFS1) yield no proposed quote from the
  seed abstract; four (ACSL1, FBXW7, MTNR1B, PTPN22) propose quotes the checker marks irrelevant. These sit on weak
  steps (adipose-tissue inflammation, mitochondrial dysfunction): the annotation paper shows the gene in a process,
  never that the gene changes the disease step.

So for this set the free search was never the bottleneck — the papers (seed or searched) do not state these
gene-to-step links. GAF PMIDs are not a cheaper better first source here, and they are already tried first anyway.

**The real lever is a stale snapshot, not a new route.** A QuickGO spot-check of live GO (2026-12) finds experimental
PMIDs on the exact placing terms that the 2026-07-28 GAF lacks for the 6 "no seed" genes, e.g. FGFR4 → PMID 17664243
(`involved_in GO:0042593`, IMP), HNF4A → 15761495, IGF1R → 19406747, NKX6-1 → 21108535, ACSL1 → 23024797. Fed as a
seed, FGFR4's 17664243 ("FGFR4-deficient mice ... features of metabolic syndrome that include ... hyperglycemia")
is Haiku-sound. Refreshing the pinned GO/GAF release would add seeds for a few of these; a `--seed-pmids-from-gaf`
option would not, because it would read the same stale snapshot that `gene_links.py` already reads. See Ready
("G3.17-go-refresh").

## G3.17l: one writer for gene join links

**`scripts/diseases/gene_steps.py links <slug>`** writes a disease's gene join links from `gene_steps.tsv` into
`data/evidence/<slug>_join_links.json` and adds the gene entities they need to its `JoinEntities.lean`. It is
G3.17a's hand-run writer as one command (code in `scripts/diseases/gene_links.py`, rules in its docstring). Run it
with `--dry-run` first: it prints each link's step, sign, seeds and `basis` (the GO terms and evidence that place
the gene, and where the sign came from), and the genes left out with the reason.

Rules (code): curated rows only, a gene not yet linked; a row is dropped when its evidence is IEP only or every GO
term placing it is the protein's own homo-oligomerisation; the step is a process before a phenotype, then one with
experimental PMIDs, then the most specific GO, then the first; seeds are that step's experimental PMIDs; the sign
is the gene's normal product on the step's normal process, read from the GO terms ("negative regulation of"
lowers, "positive regulation of" or taking part raises, bare "regulation of" says nothing), flipped on a step that
reads as a dysfunction.

Decisions (data, each row with a reason): `data/diseases/joins/gene_link_decisions.tsv` overrides a step or sign,
or leaves a gene out for a reason the rules cannot see (`off-tissue`, `association only`, ...);
`data/diseases/joins/gene_link_steps.tsv` says how a step GO term reads on a step's Lean entity (`normal` or
`dysfunction`), the phrase for the Lean text, and the Lean entity of a step no link or skeleton names. The GO sign
is used as is only when the step GO term the gene reaches is the Lean entity's own GO term; any other term needs a
step row. The command writes nothing while a gene or step lacks what it needs, and lists the rows to add.

**Check: it reproduces G3.17a.** From the type 2 diabetes links file without G3.17a's 35 gene links, it gives the
same 35 ids, steps, signs, seed PMIDs and Lean claims, and leaves out the same 7 genes
(`tests/test_gene_links.py`). The text fields differ: `agent` is the symbol with GAF's protein name, `meaning` is a
template (the sign convention, no gene-specific mechanism), the Lean name uses the step name
(`gene_ABCC8_betaCellDysfunction`, was `gene_ABCC8_insulinSecretion`), and each link has a `basis`. G3.17a's hand
calls are 13 decision rows: 8 signs, 2 steps, 3 exclusions. Of the 8 signs, 4 are where GO gives none (ABCC8 has
both directions; ADCY5, FBXW7, HNF4A only "regulation of") and 4 where the GO rule would be wrong (GCKR, GRB10,
GRB14 are parts of a process they inhibit; VPS13C negatively regulates mitophagy but protects mitochondria). So the
GO sign was wrong for 4 of the 31 genes it would have signed alone: read every `basis` before the search. The 2
steps put IRS1 and IRS2 on insulin receptor signalling, not insulin secretion (the rule's most specific step).

**Dry runs now (2026-12-13).** Type 2 diabetes: nothing to add. Asthma (G3.17c): G3.8c already linked 29 of its 31
GO-placed genes; TNFRSF11A is ready and RUNX1 needs a sign (bare "regulation of connective tissue replacement").
Parkinson's (G3.17f): APOE is ready (on step 4 by tau tangle assembly, a weak fit for alpha-synuclein aggregation);
the other 9 need step rows: step 5's Lean entity is oxidative phosphorylation (`oxPhos`) but BST1 and FYN reach it
by reactive oxygen species metabolism, HIP1R and RAB29 by mitochondrion organization; GAK reaches step 28 by synaptic
vesicle endocytosis (`synapticVesicleCycle`); GPNMB, RIT2 and STK39 (step 7) and SH3GL2 (step 30) are on steps with
no Lean entity. Coronary artery disease, Alzheimer's, colorectal cancer, MS and type 1 diabetes had no join
links file yet; since G3.17m the command registers one itself.
## G3.8n: asthma, the DisMech links signed and searched

**Steps 0 of 10 and symptoms 0 of 8, unchanged; asthma's lowest share stays 0.** 7 of the 11 step-to-step links now
reach the 2-paper bar, but none of the 11 step-to-symptom links does, so no derivation ends at a checklist symptom yet.

**Signs.** `skeleton_links.py asthma` wrote all 22 links as "raises". DisMech's "SIRT1-Mediated NAD+ Signaling and
Protective Deacetylation" step is a protective function ("SIRT1 ... exerts protective effects in asthma"; each of its
four downstream descriptions says it inhibits or suppresses the target), so it joins `NAMED_FOR_FUNCTION` and its 4
links read "lowers". The other 18 raise. The chain-sign test treats such a root as lowering its symptoms. The
default `meaning` now says "lowers" for a lowering link.

**Compound names.** SIRT1, "Type 2 Immune Response / Th2 Signaling" and "Early-Life Rhinovirus Wheezing Illness and
Asthma Inception" are named either part, as PR 122 did for Friedreich ataxia. All 22 meanings are hand-written
(`data/evidence/asthma_links.json`); the 11 symptom meanings carry D5 (the quote names the symptom itself).

**One links file.** DisMech gives asthma's symptom links, so steps and symptoms share `asthma_links.json` and
`Asthma/Statements.lean`. `render_step_chains.py` without `--symptoms` takes the steps file's links to a `p_` entity
as the chain ends.

**Search.** Pending route, subagents only: Haiku queries, extraction and checker at 24 papers a link, Opus recheck of
every Haiku-sound quote. 89 quotes from 69 papers; Haiku marked 37 sound, Opus kept 33 (4 turned down: the quote names
eosinophils, mast cells or IL-17A, not airway inflammation; `skeleton/rejected.tsv`).

| link | papers kept |
|---|---|
| type 2 response raises mucus overproduction | 6 |
| type 2 response raises airway inflammation | 4 |
| rhinovirus wheezing illness raises type 2 response | 4 |
| reduced CC16 raises airway remodelling | 3 |
| airway inflammation raises bronchoconstriction | 2 |
| reduced CC16 raises type 2 response | 2 |
| SIRT1 lowers airway remodelling | 2 |
| SIRT1 lowers type 2 response; SIRT1 lowers bronchoconstriction | 1 each |
| SIRT1 lowers mucus overproduction; house dust mite signalling raises airway inflammation | 0 |
| bronchoconstriction raises chest tightness; raises (reduced) exercise tolerance | 1 each |
| the other 9 symptom links | 0 |

**Why the symptom links fail.** Papers state asthma's symptoms as a list beside its mechanism ("asthma is
characterised by episodes of airway narrowing leading to ... wheeze, shortness of breath, chest tightness and cough",
PMID 32317829), and the checker reads such a sentence as a statement about the disease as a whole, as its rules say.
Of the 31 quotes on symptom links, Haiku called 2 sound; most of the rest were turned down as symptom lists, as
another disease (COPD, bronchiolitis, tumour obstruction), or as a narrower sign (ventilatory muscle fatigue). Two
quotes go against: mucus plugs often occur without cough (PMIDs 41713949, 42839791).

**Ceiling.** Airway remodelling and beta2 agonist occupancy have no DisMech link to a symptom, so DisMech's links can
cover at most 8 of 10 steps. 86 chain derivations are rendered (12 step chains, 34 gene chains, 40 treatment
chains); they count once a symptom link holds 2 papers.

    L=data/evidence/asthma; M=BioLean/Lib/Diseases/Asthma
    uv run python scripts/diseases/skeleton_links.py asthma      # keeps hand-written meanings
    uv run python scripts/evidence/link_evidence.py run --links ${L}_links.json --out $L/skeleton \
        --searcher-model haiku --checker-model haiku --batch 4 --max-papers 24 --link-workers 5 \
        --rejected $L/skeleton/rejected.tsv --pending FILE --lean $M/Statements.lean
    # $L/skeleton-opus/haiku-sound.tsv = the sound rows of $L/skeleton/marks.tsv
    uv run python scripts/evidence/link_evidence.py check --links ${L}_links.json \
        --quotes $L/skeleton-opus/haiku-sound.tsv --out $L/skeleton-opus --checker-model opus --pending FILE
    # Opus turn-downs go to $L/skeleton/rejected.tsv; rerun the search (cached) so Statements.lean drops them
    uv run python scripts/diseases/render_step_chains.py --steps ${L}_links.json $M/Statements.lean \
        --joins ${L}_join_links.json $M/JoinStatements.lean --out $M/Chains.lean --treatments

## G3.8p: asthma, hand-written symptom links

**Symptoms 0 to 4 of 8 (50.0 percent), steps 0 to 6 of 10 (60.0 percent). Asthma's lowest share is now genes, 8.1
percent (10 of 124); treatments stay 17 of 35 (48.6).** Wheezing, cough, chest tightness and exercise intolerance
join; steps 1, 2, 3, 4, 7 and 8 lie on a derivation to one of them.

**Links** (`data/evidence/asthma_symptom_links.json`, 8 links, statements in `Asthma/SymptomStatements.lean`). Each
names the mechanism papers state for one checklist symptom, with the bronchoconstriction or mucus step as agent, so
chains reuse the 7 stated step links: bronchoconstriction makes the wheeze sound; mucus hypersecretion triggers cough;
bronchoconstriction triggers cough (cough-variant asthma); nocturnal bronchoconstriction disturbs sleep;
bronchoconstriction is felt as chest tightness; bronchoconstriction limits exercise; airway obstruction drives hyperventilation;
severe bronchoconstriction causes respiratory distress. A separate file because `skeleton_links.py` rewrites
`asthma_links.json`. **Seeds:** Europe PMC proximity queries (`"wheeze narrowed airways"~6` and the like, the
G3.21a-d-g method) and a sentence filter (both ends and a causal word) gave 17 seed papers; a person (this agent)
picked them from the kept sentences.

**Code.** `render_step_chains.py` now takes the steps files' links to a `p_` symptom as chain ends always, and adds
any `--symptoms` files' links beside them (before, `--symptoms` replaced them). No other disease is affected: no steps
file used with `--symptoms` has a `p_` link. 412 chain derivations (86 before). Identical symptom links that arrive from both `--steps` and `--symptoms` (one file given as both) end each chain once (review fix); two different links that would name the same chain still stop the run.

**Search.** CLI route (`claude -p` works again): Haiku 5.5 queries, extraction (batches of 2) and checker at 24 papers,
48 for the 2 still short (hyperventilation, respiratory distress); the 2 one-paper DisMech links (chest tightness,
reduced exercise tolerance) reread at 48 with `--keep-earlier`. Opus 5.5 rechecked all 29 Haiku-sound quotes
(`symptoms-opus/`, and 7 rows appended to `skeleton-opus/`); it turned down 2 (nocturnal "symptoms" not
bronchoconstriction, 42278699; hypocapnia causing bronchoconstriction, the reverse direction, 40483586). Cost about
$1.20 ($0.39 Haiku, $0.81 Opus).

| link | papers with a sound quote |
|---|---|
| bronchoconstriction raises wheezing (hand; review fix) | 2: 21659974 (seed), 18650915 (4 before, as "airway narrowing", see Cautions) |
| bronchoconstriction raises cough (hand) | 4: 19930579, 7961323, 22672909, 28718683 (all seeds) |
| bronchoconstriction raises chest tightness (DisMech, 48 papers) | 4 (1 before) |
| bronchoconstriction raises reduced exercise tolerance (DisMech, 48 papers) | 4 (1 before) |
| bronchoconstriction raises exercise intolerance (hand) | 3 |
| mucus hypersecretion raises cough (hand) | 2: 35143153, 43121197 |
| bronchoconstriction raises chest tightness (hand; review fix) | 2: 42795768, 38395082 (2 before, as "airway narrowing") |
| nocturnal bronchoconstriction, hyperventilation, respiratory distress (hand) | 1 each |

**Review fix (PR 285, CodeRabbit).** The wheeze link first read "airway narrowing raises wheezing" and its meaning
took any narrowing; its 4 quotes named narrowing from broncholiths, lymphoid tissue, post-tuberculosis fibrosis and
inflammation, not smooth muscle contraction, yet the agent is `s_bronchoconstriction` (smooth muscle contraction).
The wheeze link (now `S-wheezeBronchoconstriction`, `sy_wheezeBronchoconstriction`) and the hand chest tightness link
now require bronchoconstriction, bronchospasm or airway smooth muscle contraction (or narrowing the quote ties to it,
such as exercise-induced bronchoconstriction), and say narrowing from another cause is not the link. Both were
searched again (Haiku, 24 papers, chest tightness keeping its earlier quotes) and the Haiku-sound quotes rechecked by
Opus, which kept all 4. Wheeze: 2 papers, 21659974 ("wheeze occurring due to bronchoconstriction, airway
hyperresponsiveness and mucous hypersecretion", a mechanism list) and 18650915 ("contraction of bronchial smooth
muscle (producing airflow obstruction and wheezing)"). Chest tightness: 2 papers, 42795768 and 38395082, both a
mechanism before a symptom list. The counts stay symptoms 4 of 8, steps 6 of 10. Modelling airway narrowing as its own
entity was the other route; it needs a stated bronchoconstriction-to-narrowing link and adds nothing the tightened
meaning does not already give.

**Cautions.** No person has checked the marks. Several chest tightness quotes are the very sentence shape G3.8n said the checker turns down, a mechanism with a
causal word before a symptom list ("airway narrowing leading to ... wheeze, shortness of breath, chest tightness and
cough", 32317829, 25032820, 39124824, 42795768). Opus kept them, as it kept G3.8n's 15260457; this agent left Opus's
marks, so chest tightness counts under the current practice. It bears on the open "symptom list" question under
Blocked on Dan: if lists are ruled out, chest tightness drops (27880056 alone states it plainly), wheeze drops to 1
paper (18650915), and symptoms fall to 2 of 8.
Two cough quotes are method sentences ("bronchoconstriction-triggered cough", 22672909; "cough response to
bronchoconstriction", 28718683); cough holds on 19930579 and 7961323 without them.

**Not joined (4):** sleep disturbance (1 paper: "bronchial obstruction deteriorate sleep", 41280587), hyperventilation
(1: 41953411), respiratory distress (1: an anaphylaxis case, 41220452) and fatigue (no hand link: papers give work of
breathing or poor sleep, a symptom-to-symptom link). Steps 5, 6, 9, 10: airway remodelling and beta2 agonist occupancy
have no symptom link (G3.8q), SIRT1 and house dust mite signalling lack their step links (G3.8q).

Rerun (cached, so free):

    L=data/evidence/asthma; M=BioLean/Lib/Diseases/Asthma
    uv run python scripts/evidence/link_evidence.py run --links ${L}_symptom_links.json --out $L/symptoms \
        --searcher-model haiku --checker-model haiku --batch 2 --max-papers 24 --link-workers 8 \
        --rejected $L/symptoms/rejected.tsv --lean $M/SymptomStatements.lean
    uv run python scripts/evidence/link_evidence.py run --links ${L}_symptom_links.json --out $L/symptoms \
        --ids S-hyperventilation,S-respiratoryDistress --searcher-model haiku --checker-model haiku --batch 2 \
        --keep-earlier --max-papers 48 --rejected $L/symptoms/rejected.tsv --lean $M/SymptomStatements.lean
    uv run python scripts/evidence/link_evidence.py run --links ${L}_symptom_links.json --out $L/symptoms \
        --ids S-wheezeBronchoconstriction,S-chestTightness --keep-earlier --searcher-model haiku --checker-model haiku \
        --batch 2 --max-papers 24 --link-workers 2 --rejected $L/symptoms/rejected.tsv --lean $M/SymptomStatements.lean
    uv run python scripts/evidence/link_evidence.py run --links ${L}_links.json --out $L/skeleton \
        --ids bronchoconstriction__chestTightness,bronchoconstriction__reducedExerciseTolerance --searcher-model haiku \
        --checker-model haiku --batch 2 --keep-earlier --max-papers 48 --rejected $L/skeleton/rejected.tsv \
        --recheck $L/skeleton-opus --lean $M/Statements.lean
    # $L/symptoms-opus/haiku-sound.tsv = the sound rows of $L/symptoms/marks.tsv
    uv run python scripts/evidence/link_evidence.py check --links ${L}_symptom_links.json \
        --quotes $L/symptoms-opus/haiku-sound.tsv --out $L/symptoms-opus --checker-model opus
    uv run python scripts/evidence/link_evidence.py review --links ${L}_symptom_links.json --out $L/symptoms \
        --lean $M/SymptomStatements.lean --recheck $L/symptoms-opus --rejected $L/symptoms/rejected.tsv
    uv run python scripts/diseases/render_step_chains.py --steps ${L}_links.json $M/Statements.lean \
        --symptoms ${L}_symptom_links.json $M/SymptomStatements.lean \
        --joins ${L}_join_links.json $M/JoinStatements.lean --out $M/Chains.lean --treatments
    uv run python scripts/coverage/g3.py --disease asthma

## G3.8q: asthma, a hand step link and the one-paper-short step reruns

**Steps 6 to 9 of 10 (90.0 percent). Symptoms 4 of 8, treatments 17 of 35 and genes 10 of 124 (8.1 percent) are
unchanged, so genes still set asthma's lowest share and the G3 headline is unchanged.** Airway remodelling (step #5),
SIRT1 (step #6) and house dust mite (step #9) now reach a symptom; only beta2 agonist occupancy (step #10) is left.

**Hand step link** (`data/evidence/asthma_hand_step_links.json`, statement in `Asthma/HandStepStatements.lean`).
Airway remodelling and SIRT1 reach no symptom through DisMech's own links (ceiling 8 of 10, G3.8n), so a hand-written
step-to-step link, **airway remodelling raises bronchoconstriction**, carries them. Airway remodelling (step #5) now
reaches bronchoconstriction (step #3), and so the wheeze and chest-tightness symptoms. It is a separate `--steps` file
because `skeleton_links.py` rewrites `asthma_links.json`. The link's meaning admits airway hyperresponsiveness (AHR) as
the end, since AHR is the tendency to bronchoconstrict; a feature of remodelling (smooth muscle mass, wall thickening,
subepithelial fibrosis, collagen or matrix deposition) must be the agent, not narrowing from another cause. It holds on
6 distinct papers (Haiku at 48 papers, Opus kept all 7 quotes). Because **SIRT1 lowers airway remodelling** already
holds at the bar (2 papers, G3.8n), SIRT1 (step #6) reaches a symptom through it, independent of SIRT1's own direct
links.

**Step reruns at 48 papers** (`asthma_links.json`, `Asthma/Statements.lean`; Haiku search, Opus recheck of every
Haiku-sound quote, kept all 8):

| link | result |
|---|---|
| house dust mite oxidant signalling raises airway inflammation | 2 papers (0 before): 42219575, 42478233 — lights step #9 |
| SIRT1 lowers type 2 response | contested: 1 supporting (42181267), 1 refuting (38938285) — below the bar |
| SIRT1 lowers bronchoconstriction | 1 paper (42181267) — below the bar |
| SIRT1 lowers mucus overproduction | 0 — no statement rendered |

SIRT1's direct links stay short, but SIRT1 is covered through airway remodelling, so step #6 counts anyway.

**Cautions.** No person has checked the marks. The second house-dust-mite paper (42478233) is a methods sentence
describing an HDM challenge that triggers allergic airway inflammation; the first (42219575) is a plain mechanistic
statement, so HDM rests on one solid quote and one methods-style quote. Both quotes establish HDM exposure causing
airway inflammation; neither names the protease activity or oxidant/ROS signalling in the DisMech step's full name
("House Dust Mite Allergen Protease-Induced Epithelial Oxidant Signaling"). The link's meaning, set in G3.8n with the
skeleton, deliberately admits "HDM exposure" as the agent and asks only for HDM and airway inflammation, so the quotes
meet the link as defined; this is the same lead-term reading applied to the other compound step names (e.g. the SIRT1
step is named by "SIRT1 activity" without its "NAD+ signalling" clause). Read against the full entity name, the
protease/oxidant intermediate is taken on trust, not shown by these two quotes. The SIRT1-to-type2 refuting quote (38938285,
"activation of SIRT1 can directly upregulate ... STAT6 and GATA3") disagrees with the supporting paper (42181267,
"SIRT1 functions as a critical suppressor of Th2 responses"); it is left as a contested link, not counted.

**Not done (step #10).** Beta2 agonist occupancy of airway smooth muscle receptors reaches no symptom; the hand link
"beta2 agonist occupancy lowers bronchoconstriction" would lift asthma to 10 of 10 steps (new Ready item, G3.8q-a). It
was out of this task's scope.

Rerun (cached, so free):

    L=data/evidence/asthma; M=BioLean/Lib/Diseases/Asthma
    uv run python scripts/evidence/link_evidence.py run --links ${L}_hand_step_links.json --out $L/hand-steps \
        --searcher-model haiku --checker-model haiku --batch 2 --max-papers 48 --link-workers 1 \
        --rejected $L/hand-steps/rejected.tsv --lean $M/HandStepStatements.lean
    uv run python scripts/evidence/link_evidence.py check --links ${L}_hand_step_links.json \
        --quotes $L/hand-steps-opus/haiku-sound.tsv --out $L/hand-steps-opus --checker-model opus
    uv run python scripts/evidence/link_evidence.py review --links ${L}_hand_step_links.json --out $L/hand-steps \
        --lean $M/HandStepStatements.lean --recheck $L/hand-steps-opus --rejected $L/hand-steps/rejected.tsv
    IDS=sirt1MediatedNADSignalingAndProtectiveDeacetylation__type2ImmuneResponseTh2Signaling,sirt1MediatedNADSignalingAndProtectiveDeacetylation__mucusOverproduction,sirt1MediatedNADSignalingAndProtectiveDeacetylation__bronchoconstriction,houseDustMiteAllergenProteaseInducedEpithelialOxidantSignaling__airwayInflammation
    uv run python scripts/evidence/link_evidence.py run --links ${L}_links.json --out $L/skeleton \
        --ids "$IDS" --keep-earlier --searcher-model haiku --checker-model haiku --batch 2 --max-papers 48 \
        --link-workers 4 --rejected $L/skeleton/rejected.tsv --lean $M/Statements.lean
    # $L/skeleton-opus/haiku-sound-g3.8q.tsv = the sound rows of those 4 links in $L/skeleton/marks.tsv;
    # Opus-checked into $L/skeleton-opus-g38q, then merged into $L/skeleton-opus/marks.tsv (G3.8q)
    uv run python scripts/evidence/link_evidence.py review --links ${L}_links.json --out $L/skeleton \
        --lean $M/Statements.lean --recheck $L/skeleton-opus --rejected $L/skeleton/rejected.tsv
    uv run python scripts/diseases/render_step_chains.py \
        --steps ${L}_links.json $M/Statements.lean \
        --steps ${L}_hand_step_links.json $M/HandStepStatements.lean \
        --symptoms ${L}_symptom_links.json $M/SymptomStatements.lean \
        --joins ${L}_join_links.json $M/JoinStatements.lean --out $M/Chains.lean --treatments
    uv run python scripts/coverage/g3.py --disease asthma

## G3.15b: adrenoleukodystrophy, signed and searched

**Steps 0 to 3 of 10 (30.0 percent), symptoms 0 to 2 of 92 (2.2 percent). Gene (ABCD1, 0 of 1) and treatment (0 of 1)
stay 0, so the lowest share stays 0.** Second of the 8 G3.15 skeletons searched.

**Before the search.** Two checks the Friedreich run taught.

- *Signs.* "Adrenocortical dysfunction raises cortisol" was wrong: DisMech marks the `Cortisol` biomarker
  `presence: DECREASED` (its own quote: "low serum cortisol"), and `skeleton_links.py` read only step modifiers. A
  biomarker target DisMech marks DECREASED now flips the link ("lowers cortisol"), unless its name already says the fall
  (alpha-mannosidosis's "Reduced acid alpha-mannosidase activity" stays as it was). Rerunning every skeleton links file
  changed only this link. Every other chain still raises its symptom (the PR 122 test).
- *Compound names.* "Astrocyte metabolic and inflammatory dysfunction", "Microglial and macrophage activation" and the
  symptom "Bladder and Bowel Dysfunction (AMN)" now let a quote name either part, as in PR 122. The 5 links on them and
  the biomarker links (cortisol, ACTH, CSF chitotriosidase), the two axonopathy links and the demyelination link got
  hand-written meanings (12 of 23). All of this was done before the search, so no rerun was needed.

**Search.** Pending route, subagents only: Opus queries and extraction (batches of 3 calls), Haiku checker (batches of
3 to 8), Opus recheck of every Haiku-sound quote (batches of 3). `"need": 1`; 19 of 23 links have a DisMech seed. 547
papers read, 155 quotes (67 papers), all found word for word (122 in full text). Six rounds; Europe PMC was slow again
(round 2 took 20 minutes).

| | quotes | links with a sound quote |
|---|---|---|
| Haiku sound | 44 of 155 | 16 of 23 |
| Opus kept | 36 of 44 (all supporting) | 15 of 23 |

- **Joined, on chains to a checklist symptom:** ABCD1 transport defect raises VLCFA accumulation (8 quotes, 6 papers);
  VLCFA accumulation raises adrenocortical dysfunction (6 quotes, 5 papers); adrenocortical dysfunction raises adrenal
  insufficiency (2 papers) and hyperpigmentation (1). That chain covers steps 1, 2 and 9 and those two symptoms. Weight
  loss and anorexia also join (1 and 2 papers), but they are not on the checklist.
- **Stated but not on a full chain:** VLCFA raises oxidative stress (1 paper, the seed), inflammatory cerebral
  demyelination (1), AMN spinal cord axonopathy (2) and gonadal dysfunction (1). Oxidative stress raises astrocyte
  dysfunction (1) and the axonopathy (1). Astrocyte dysfunction raises blood-brain barrier dysfunction (4 papers).
  Microglial and macrophage activation raises cerebral demyelination (1). Adrenocortical dysfunction lowers cortisol (1).
- **No sound quote, which leaves the symptoms unreached:** blood-brain barrier dysfunction to microglial activation (2
  quotes) breaks the cerebral branch. Inflammatory demyelination to CNS demyelination, white matter lesions and CSF
  chitotriosidase (14 quotes) leaves those symptoms out. Axonopathy to spastic paraplegia (Opus turned down the one
  Haiku-sound quote: "affected" tracts, not an axonopathy) and to bladder and bowel dysfunction (2 quotes) has none, so the AMN branch reaches no symptom.
  Gonadal dysfunction to hypogonadism (2 quotes) and adrenocortical dysfunction to ACTH (6) have none either. As in
  Friedreich ataxia, papers state these as features of the disease, not as results of a step.
- **Opus turned down 8** (`rejected.tsv`). 4 are on the root link: they name "pathogenic variants in ABCD1" or
  impaired beta-oxidation, not a transport defect. The others are VLCFA listed beside apoptosis as causes of
  hypogonadism, a familial glucocorticoid deficiency statement on cortisol, cortisol deficiency (not the adrenal
  cortex) causing hyperpigmentation, and the paraplegia quote.
- **Gene and treatment need join links** (G3.8's route). G3.17 placed ABCD1 on step 1 by curated GO, so its join link
  can seed from there.

    uv run python scripts/diseases/skeleton_links.py adrenoleukodystrophy   # sign fix; meanings kept from the file
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/adrenoleukodystrophy_links.json \
        --out data/evidence/adrenoleukodystrophy/links --searcher-model opus --checker-model haiku \
        --rejected data/evidence/adrenoleukodystrophy/rejected.tsv --link-workers 2 --pending FILE
    # sound.tsv = the rows of links/marks.tsv with sound = yes; Opus recheck renders the Lean statements
    uv run python scripts/evidence/link_evidence.py check --links data/evidence/adrenoleukodystrophy_links.json \
        --quotes data/evidence/adrenoleukodystrophy/sound.tsv --out data/evidence/adrenoleukodystrophy/opus \
        --checker-model opus --lean BioLean/Lib/Diseases/Adrenoleukodystrophy/Statements.lean --pending FILE
    uv run python scripts/diseases/skeleton_chains.py data/evidence/adrenoleukodystrophy_links.json \
        BioLean/Lib/Diseases/Adrenoleukodystrophy/Statements.lean BioLean/Lib/Diseases/Adrenoleukodystrophy/Chains.lean

## G3.17k: type 2 diabetes genes beyond curated GO

**No import places materially more genes. The checklist is too wide for a mechanism model, and that is Dan's call
(TODO.md, "Blocked on Dan").** 207 of 243 type 2 diabetes checklist genes have no join link. Every route the board
named was measured on those genes and the same 13 steps (`scripts/diseases/gene_routes.py`, GO release 2026-08-05,
Reactome 98; no paper search, no model call).

| route | genes placed, of 243 | new among the 207 |
|---|---:|---:|
| curated GO (the baseline, `gene_steps.py`) | 43 | 7 (the 7 G3.17a left out by hand) |
| electronic (IEA) GO let in | 45 | 2 (SLC2A2, HNF1B) |
| Reactome, the protein's own reactions and lowest pathways mapped to GO | 6 | 2 (SLC2A2, GLP1R) |
| Reactome, every pathway above them too | 11 | 2 (the same) |
| GO-CAM, an activity the protein enables is part of a step process | 4 (2 citing a paper) | 1 (GLP1R) |
| GO-CAM, the protein only shares a model with a step process | 4 | 1 (GLP1R) |
| **all of the above together** | **46** | **3 (SLC2A2, HNF1B, GLP1R)** |
| curated GO with broad step processes let in (inflammatory response, protein transport) | 59 | 16 |

- **Reactome, GO-CAM and IEA add 3 genes of 207 (1.4 percent).** All 3 are real beta-cell biology on steps 5 and 11
  (insulin secretion, incretin axis), so link them (G3.17n). The gene ceiling moves from 36 to 39 of 243 (16.0
  percent).
- **Loosening the breadth cut is not a route.** Its 16 genes reach a step only through a process more than 1 percent
  of human proteins share: APOE and IL13 on adipose inflammation by "inflammatory response", TFRC and SSR1 on GLUT4
  uptake by "protein transport". Those are the placements the cut exists to stop.
- **No new step would help either.** The 197 genes no route places are spread thin: with `--terms 40`, no specific
  process holds more than 9 of them, and the top ones are developmental growth, cell junction assembly, synapse
  organisation, cell cycle and pigmentation, not diabetes. 20 of the 207 have no curated process annotation at all.

**Why: 216 of the 243 genes are on the checklist by a GWAS locus alone.** Open Targets' genetic association score
mixes two kinds of evidence (`scripts/diseases/gene_sources.py`, `data/diseases/joins/gene_sources.tsv`, the live
release on 2026-12-13). A GWAS credible set names a locus and Open Targets picks the likeliest gene at it; nothing
says what the gene does. The other sources are about the gene itself: rare coding variants (gene burden, ClinVar)
and curated Mendelian disease (Genomics England, Gene2Phenotype, UniProt, Orphanet, ClinGen).

| type 2 diabetes genes | on the checklist | placed by curated GO | placed by any strict route | joined now (2 papers) |
|---|---:|---:|---:|---:|
| evidence about the gene itself | 27 | 16 (59.3 percent) | 19 (70.4) | 9 (33.3) |
| GWAS locus alone | 216 | 27 (12.5 percent) | 27 | 5 |

A higher score cut does not separate them: curated GO places 21 of 130 genes scoring 0.7 to 0.8, 13 of 89 at 0.8 to
0.9, and 9 of 24 at 0.9 or more (37.5 percent). The 8 gene-level genes no route places (ADAMTS9, CDKAL1, GIGYF1,
KCNQ1, KSR2, PAM, PAX4, SLC16A11) all have diabetes papers and are few enough to place by hand; 200 locus genes are
not.

**It applies to every large disease D12 covers**, though unevenly. Routes first, then the evidence split:

| disease | genes | curated GO | all strict routes | new on genes with no link | gene-level genes | of those, curated GO | GWAS locus alone | of those, curated GO |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Type 2 diabetes | 243 | 43 | 46 | 3 | 27 | 16 | 216 | 27 |
| Coronary artery disease | 154 | 36 | 53 | 17 | 9 | 7 | 145 | 29 |
| Asthma | 124 | 31 | 33 | 1 | 2 | 1 | 122 | 30 |
| Rheumatoid arthritis | 72 | 26 | 32 | 4 | 6 | 3 | 66 | 23 |
| Colorectal cancer | 55 | 22 | 23 | 1 | 38 | 16 | 17 | 6 |
| Alzheimer's disease | 51 | 28 | 29 | 1 | 12 | 10 | 39 | 18 |
| Parkinson's disease | 39 | 24 | 24 | 0 | 20 | 14 | 19 | 10 |
| Type 1 diabetes | 31 | 5 | 5 | 0 | 5 | 0 | 26 | 5 |
| Multiple sclerosis | 15 | 9 | 9 | 0 | 2 | 1 | 13 | 8 |
| **All 9** | **784** | **224** | **254** | **27** | **121** | **68 (56.2 percent)** | **663** | **156 (23.5)** |

- **The other routes add 27 genes of 784, 17 of them in coronary artery disease**, and those 17 are weak: they come
  from Reactome's top-level "Extracellular matrix organization" and "Hemostasis" (chymotrypsin CTRB1 on plaque
  formation, the sodium pump subunit ATP1B1 on thrombosis). Read each before linking; expect few to survive.
- **A gene-level checklist would be thin for immune diseases:** asthma 2 genes, multiple sclerosis 2, type 1
  diabetes 5 (none placed), rheumatoid arthritis 6. Their known mechanism genes (IL33, TSLP, IL2RA) are GWAS-only in
  Open Targets and curated GO still places 23 to 30 of them. A middle rule, a GWAS gene also counts when a mouse
  model (IMPC) or a drug target with clinical precedence (Open Targets' ChEMBL evidence: approved or in trial; the data
  do not say which) backs it, gives 225 genes across the 9 diseases, 118 of them placed by curated GO (52.4 percent;
  131 by any strict route): type 2 diabetes 53 (22 by curated GO, 25 by any strict route), rheumatoid arthritis 33
  (18, 22), asthma 15 (10, 11).

**Recommendation.** Build no Reactome, GO-CAM or IEA gene route: curated GO already holds what they know. Link type 2
diabetes's 3 extra genes by hand. Ask Dan to narrow the gene checklist to genes with evidence about the gene itself
and show the GWAS-locus genes beside the share, as D1 already does for a gene's own GWAS association; no import can
place 216 locus genes, and a mechanism model should not be scored on mechanisms nobody has found.

    uv run python scripts/diseases/gene_routes.py                             # offline after the first run
    uv run python scripts/diseases/gene_routes.py type_2_diabetes --terms 40  # processes of the unplaced genes
    uv run python scripts/diseases/gene_sources.py                            # Open Targets, needs the network

## G3.17v: Reactome participants as a gene seed for G3.17b, d, e

**Step out before the bulk searches (rule 4). Reactome seeds 19 of the 86 genes, and the seeds are weak: a sound
quote comes only for the handful of genes whose product *is* the step, which any search finds anyway.** Do not seed
G3.17b/d/e from Reactome. No search was run for this check.

The 86 curated GO-placed genes of G3.17b (coronary artery disease, 36), G3.17d (Alzheimer's, 28) and G3.17e
(colorectal cancer, 22) wait on paper searches. The idea: if a gene's protein takes part in a Reactome reaction that
already joins the skeleton step the gene is placed on, the reaction's cited papers could seed the search instead of an
open query. `scripts/diseases/reactome_gene_seed.py` counts them. GO's `reactome2go` maps every human Reactome
*reaction* to a molecular function only (6,591 of 6,591 lines, GO release 2026-07-26), never a process, so a reaction
reaches a step only through a lowest-level pathway that contains it and maps to a process reaching the step (the same
`is_a`/`part_of`, one `regulates` step and 1 percent breadth cut as `gene_steps.py`). The reaction's PubMed references
come from the pinned release's `ReactionPMIDS.txt`; a pathway's reactions from Reactome's content service.

**Counts, before any search (`data/diseases/joins/reactome_gene_seeds.tsv`):**

| disease | placed genes | seeded (reaction on the same step) | with a cited PMID | distinct seed PMIDs |
|---|---:|---:|---:|---:|
| Coronary artery disease | 36 | **4** (COL4A1, COL4A2, LOXL4, PLG) | 4 | 36 |
| Alzheimer's disease | 28 | **7** (ADAM10, APH1B, APOE, APP, CLU, CR1, SORL1) | 7 | 52 |
| Colorectal cancer | 22 | **8** (AMER1, APC, AXIN2, CTNNB1, DUSP10, ERBB2, NRAS, PIK3CA) | 8 | 189 |
| **All three** | **86** | **19** | **19** | |

Every one of the 19 is a gene curated GO already places (by construction: the reaction reaches the step through the
same GO process route), so Reactome places **no gene the search queue does not already hold**. It only offers
alternative seed papers for 19 of the 86.

**Sample quote check (12 cited abstracts across the three diseases, read by hand).** Gene-to-step, in the disease, is
the bar (the links need a quote that the gene's product changes the step's process). The seeds split in two:

- **Sound, where the gene's product is the step.** ADAM10 (PMID 10097139, 20676056: alpha-secretase cleavage of APP
  "precludes the formation of the amyloidogenic peptides") and APP (25523424: APP processed by BACE1/γ-secretase to
  generate Aβ) on Amyloid Plaque Formation; PIK3CA (19805105: the His1047Arg mutant, "one of the two most frequently
  mutated oncogenes in human cancers", is activating) on PI3K/Akt/mTOR activation. These read soundly — but the gene
  defines the step, so an open search finds the same papers.
- **Not sound, where the gene is a pathway component.** CR1 (293688, 1386357) and CLU (8345200) sit on
  Complement-Mediated Microglial Synapse Elimination through "Regulation of Complement cascade", but the papers are
  complement-regulation biochemistry in erythrocytes and liposomes with no synapse or Alzheimer's context. APC
  (10421629, 17318175) and DUSP10 (22569528) reach the Wnt/RAS step through generic Wnt-complex and ERK-cascade
  reactions; the DUSP10 seed is a general ERK1/2 review that is not even about DUSP10. COL4A1 (19729652: "A sulfilimine
  bond identified in collagen IV") and LOXL4 (5246001) reach Atherosclerotic Plaque Formation through collagen-fibril
  biochemistry with no atherosclerosis. PLG's top seed on Plaque Rupture and Thrombosis (2318848) characterises the
  plasminogen *gene's* exon structure, not any mechanism.

This is the G3.12s pattern read for genes: Reactome states normal molecular function, so its PMIDs seed a disease
mechanism link only when the molecule's normal function is the step itself. For the pathway-component genes — the
majority, and the ones a seed would most help — the cited papers would not pass the quote bar. **Recommendation:
G3.17b/d/e run an open search as planned; do not route their seeds through Reactome.** For the three or four
gene-defines-step cases, the Reactome PMIDs are worth dropping into the query, no more.

    uv run python scripts/diseases/reactome_gene_seed.py            # offline after the first run (content service cached)
    uv run python scripts/diseases/reactome_gene_seed.py alzheimers

## G3.17f: Parkinson's, the 10 new curated GO-placed genes

**Genes 11 to 14 of 39 (28.2 to 35.9 percent).** Genes were Parkinson's lowest share; symptoms (17 of 58, 29.3
percent) now are. Steps (13 of 38) and treatments (18 of 27) are unchanged.

**The links** (9 new, `data/evidence/parkinsons_join_links.json`, written by `gene_steps.py links parkinsons`; 9 gene
entities in `JoinEntities.lean`). Each `basis` was read; 4 step rows (`gene_link_steps.tsv`) and 5 decision rows
(`gene_link_decisions.tsv`) say how:

| gene | step (Lean entity) | sign | how it reads |
|---|---|---|---|
| APOE | 4, alpha-synuclein aggregation (`inclusionAssembly`) | raises | GO places it by tau tangle assembly (seed PMID is about A-beta); kept there by decision: APOE4 raises alpha-synuclein pathology, and its other steps fit worse |
| FYN | 25, oxidative stress (`oxidativeStress`), not step 5 | raises | decision. GO reaches step 5 only by ROS metabolism, which is not oxidative phosphorylation. Its GO term (negative regulation of H2O2 biosynthesis) is ISS from cardiomyocyte NOX4 (PMID 27525436); in Parkinson's models Fyn drives PKC-delta and microglial oxidative damage |
| RAB29 | 5 (`oxPhos`) | raises | step row: mitochondrion organization reads `normal` on oxidative phosphorylation (phrase "mitochondrial function"). Its IMP is Rab32-family binding of Drp1 (PMID 25767741) |
| HIP1R | 5 (`oxPhos`) | lowers | decision: its term is positive regulation of mitochondrial outer membrane permeabilization in apoptosis (BAK-dependent death, PMID 19255499), which damages mitochondria; the GO rule would have said raises |
| GAK | 28 (`synapticVesicleCycle`) | raises | step row: synaptic vesicle endocytosis reads `normal` (part of the cycle); GAK uncoats vesicles, as DNAJC6 (auxilin) |
| SH3GL2 | 28 (`synapticVesicleCycle`), not step 30 | raises | decision: endophilin A1 is a core vesicle endocytosis protein; its MAPK and blood-brain barrier placements (PMID 24854121) are from brain endothelial cells |
| GPNMB, RIT2, STK39 | 7, MAPK dysregulation (`mapkDysregulation`, the G3.16 step entity) | raises | step row: DisMech annotates the step as MAPK, JNK and p38 cascades INCREASED, so it reads `normal`; GO says positive regulation of ERK1/2, MAPK and p38 cascades |
| BST1 | not linked | | decision (`other`): its only placement is a TAS from a CD38/CD157 enzymology review (PMID 23576305), bare regulation of superoxide metabolism, no direction, no neural evidence |

So the GO rule, unaided, would have put FYN and HIP1R the wrong way round and BST1, FYN, HIP1R and RAB29 on
oxidative phosphorylation through terms that do not name it. The links file now imports `StepEntities` (for
`mapkDysregulation`); step 30 needs no Lean entity.

**Search (2026-12-13), pending route as G3.17a:** Haiku 5.5 subagents wrote the queries, read up to 24 papers a
link and checked the quotes (5 rounds; Europe PMC was slow, so `--link-workers 3`). 35 quotes, 11 Haiku-sound.
**Opus 5.5 rechecked all 11 and kept 10**; it turned down a FYN review sentence on "oxidative/nitrosative stress
responses" (a neighbouring target), now in `joins/rejected.tsv`.

| | genes |
|---|---|
| **Joined, 2 papers for (3 new):** | FYN (knockdown and overexpression in mesangial cells, PMID 36538986; Nrf2 inhibition in macrophages, 40864777), SH3GL2 (endophilin A1 in ultrafast endocytosis, 41823255; antibody block stops vesicle recycling at the lamprey synapse, 10677033; vesicle endocytosis sustained by endophilin 1 in cultured hippocampal neurons, 26682072), STK39 (SPAK activates p38, 10980603; STK39 activates p38 via MAPK14, 42600550) |
| **One paper:** | RIT2 (ERK phosphorylation falls in RIT2-knockout cells, 30137437); HIP1R (overexpression dissipates mitochondrial membrane potential in 293T cells, 19255499); GPNMB 1 against (it lowers p38, JNK and ERK activation after stroke, 39643105); APOE 1 for (low apoE raises alpha-synuclein aggregation in vitro, 26921451) and 1 against (apoE inhibits fibril formation, 43023002) |
| **No sound quote:** | GAK, RAB29 |

- **Chains:** `Chains.lean` now has 180 gene chains (126 before) and 121 step chains, all through a DisMech step link.
- **Cautions.** None of the 5 kept quotes for FYN and STK39 is from neurons: kidney, macrophages, cotransfected cells
  and septic cardiomyocytes. RIT2's one paper is a Parkinson's drug-repurposing study.
  SH3GL2's quotes are general synapse biology. APOE's two papers disagree in vitro, by concentration. No person has
  checked the marks.

**Review fixes (PR 136).** (1) `gene_links.py` copied another link's `target` on the same step, worded for loss of
a gene ("Loss of PINK1 raises Mitochondrial Dysfunction"), so RAB29 and HIP1R named "Mitochondrial Dysfunction" while
claiming mitochondrial function, and GAK and SH3GL2 named "Synaptic Dysfunction" while claiming the vesicle cycle. The
search and checker prompts read agent + effect + target, so they asked about the opposite signed relation. The writer
now always words the target from the step's phrase ("Mitochondrial function (the step Mitochondrial Dysfunction)").
APOE and FYN keep their copied targets, which name the same signed relation. The 13 cached quotes of the 4 links were
checked again with no new search (Haiku: 7 sound; Opus kept 4): HIP1R gains 19255499, SH3GL2 gains 26682072, and
SH3GL2's Alzheimer quote (01) and two others Opus turned down. (2) GPNMB's quote that it negatively regulates p38, JNK
and ERK activation was marked unsound by Haiku only for opposing the link; Opus marks it a sound refutation, which
`check_quote` allows, so GPNMB now has a statement with 1 paper against. Genes stay 14 of 39.

Rerun (cached, so free):

    L=data/evidence/parkinsons_join_links.json; D=data/evidence/parkinsons/joins
    IDS=G-APOE,G-FYN,G-GAK,G-GPNMB,G-HIP1R,G-RAB29,G-RIT2,G-SH3GL2,G-STK39
    uv run python scripts/evidence/link_evidence.py run --links $L --out $D --searcher-model haiku --checker-model haiku \
        --rejected $D/rejected.tsv --pending FILE --lean BioLean/Stress/Parkinsons/JoinStatements.lean \
        --max-papers 24 --ids $IDS --link-workers 3
    awk -F'\t' 'NR==1 || ($14=="yes" && $2 ~ /^G-(APOE|FYN|GAK|GPNMB|HIP1R|RAB29|RIT2|SH3GL2|STK39)$/)' \
        $D/marks.tsv > $D-opus/haiku-sound.tsv
    # PR 136 review: also G-GPNMB-01 (a refutation Haiku marked unsound); the 4 retargeted links' Haiku marks came from
    # `check --quotes $D/marks.tsv --ids G-GAK,G-HIP1R,G-RAB29,G-SH3GL2`, copied into $D/marks.tsv by row id
    uv run python scripts/evidence/link_evidence.py check --links $L --quotes $D-opus/haiku-sound.tsv --out $D-opus \
        --checker-model opus --pending FILE
    uv run python scripts/evidence/link_evidence.py review --links $L --out $D --recheck $D-opus \
        --rejected $D/rejected.tsv --lean BioLean/Stress/Parkinsons/JoinStatements.lean
    uv run python scripts/diseases/render_joins.py $L BioLean/Stress/Parkinsons/JoinStatements.lean \
        BioLean/Stress/Parkinsons/Joins.lean
    # then render_step_chains.py as in "G3.16a, b"

## G3.17p: Parkinson's, the 6 GO-placed genes short of the bar, searched to 48 papers

**Genes 14 to 16 of 39 (35.9 to 41.0 percent): RIT2 and APOE join.** Parkinson's lowest share moves 35.9 to 36.2
percent: symptoms (21 of 58 since G3.13e, PR 141) are lowest again. Steps (21 of 38) and treatments (18 of 27) are
unchanged.

**Search (2026-12-13), pending route as G3.17f:** Haiku 5.5 subagents wrote the queries, read up to 48 papers a link
and checked the quotes (4 rounds, 40 Haiku calls). The 4 links whose target text PR 136's review corrected (GAK,
HIP1R, RAB29; SH3GL2 is already joined) got new queries, since the query prompt reads the target. Europe PMC gave 27
to 47 papers a link, so no link reached 48. 25 quotes, all found in their papers; Haiku called 6 sound.
**Opus 5.5 checked all 25, not only Haiku's 6**, because Haiku marks a sound refutation unsound for opposing the link
(GPNMB, PR 136 review). Opus kept all 6 and found 8 more: 14 sound (11 for, 3 against).

| gene | papers for | against | verdict | the quotes |
|---|---|---|---|---|
| **RIT2** | 3 | 0 | unsupported (joins; review: 38395968 is cell culture) | ERK phosphorylation falls in RIT2-knockout cells (30137437); Rit2 "is required for NGF-mediated ERK phosphorylation" (38395968); "Rin specifically activates neurotrophin-mediated p38α MAPK signaling" (30071902; Rin is RIT2's other name) |
| **APOE** | 6 | 2 | unsupported (contested before) | low apoE raises aggregation in vitro (26921451); APOE genotype "directly regulates αSyn pathology", ε4 exacerbates it (32024799); fewer aggregation puncta in ApoE-knockdown SH-SY5Y cells (35955451); Christchurch APOE reduces aggregation compared with wild type (43007869); two reviews (42118167, 42421081). Against: apoE inhibits fibril formation (43023002); recombinant ApoE leaves the aggregation profile unchanged (31270237, a null result) |
| GPNMB | 0 | 2 | unsupported | GPNMB negatively regulates p38, JNK and ERK activation after stroke (39643105); basal ERK and JNK phosphorylation already raised in siGPNMB endothelial cells (41492208) |
| HIP1R | 1 | 0 | unsupported | overexpression dissipates mitochondrial membrane potential in 293T cells (19255499), as before |
| GAK | 0 | 0 | | 6 quotes: expression association with synaptic genes, "a role in synaptic endocytosis", participation in uncoating; one loss-of-function sentence names clathrin-mediated endocytosis in general, not at the synapse (22563501) |
| RAB29 | 0 | 0 | | 1 quote: dominant-negative Rab29 doubles collapsed mitochondria (25767741), which is mitochondrial position and fission, not function |

- **Hedged quotes.** No link rests on one. APOE's two reviews are hedged ("Emerging evidence indicates", "converging
  evidence ... support a direct role"); without them it still has 4 papers. RIT2's quotes state their finding; two of
  the three are citing sentences (38395968, 30071902), as SH3GL2's are.
- **Cautions.** APOE's papers compare alleles (ε4, ε2, Christchurch) or knock APOE down; the link reads them as
  changes in the normal product's activity, as G3.17f's decision on APOE did. Its verdict is unsupported because two
  sound refutations weigh against six supports from reviews and in-vitro work. GPNMB's two papers say the
  opposite of its GO placement (IEA and TAS, positive regulation of ERK1/2). No gene is dropped: each paper speaks to
  its step, even if only against it or only weakly. No person has checked the marks.
- **Chains:** unchanged (180 gene chains, 128 step chains; a chain is rendered whatever its evidence).

Rerun (cached, so free):

    L=data/evidence/parkinsons_join_links.json; D=data/evidence/parkinsons/joins
    IDS=G-RIT2,G-APOE,G-GAK,G-GPNMB,G-HIP1R,G-RAB29
    uv run python scripts/evidence/link_evidence.py run --links $L --out $D --searcher-model haiku --checker-model haiku \
        --rejected $D/rejected.tsv --pending FILE --lean BioLean/Stress/Parkinsons/JoinStatements.lean \
        --max-papers 48 --ids $IDS --link-workers 3                                   # rounds until 0 pending
    awk -F'\t' 'NR==1 || $2 ~ /^G-(APOE|GAK|GPNMB|HIP1R|RAB29|RIT2)$/' $D/marks.tsv > $D-opus/g3-17p-quotes.tsv
    uv run python scripts/evidence/link_evidence.py check --links $L --quotes $D-opus/g3-17p-quotes.tsv --ids $IDS \
        --out OUT --checker-model opus --pending FILE
    # OUT/marks.tsv's rows replace the 6 links' rows in $D-opus/marks.tsv (the other links' rechecks stay)
    uv run python scripts/evidence/link_evidence.py review --links $L --out $D --recheck $D-opus \
        --rejected $D/rejected.tsv --lean BioLean/Stress/Parkinsons/JoinStatements.lean
    # then render_joins.py and render_step_chains.py as in "G3.17f"

**Review fix (PR 145, Codex).** PMID 38395968's quote cites cell-culture work ("in cell culture models"), but the
recheck marked it `animal`, weighting it as mechanistic evidence (0.7) instead of in vitro (0.5). Now `cell` in both
marks files. RIT2 still joins (3 papers for) but its verdict falls from established to unsupported (belief about 0.78,
under the 0.8 bar). Parkinson's links: 53 established, 43 unsupported.

## G3.15b: Gaucher disease, signed and searched

**Steps 0 to 13 of 21 (61.9 percent), symptoms 0 to 7 of 147 (4.8 percent). Gene (GBA1, 0 of 1) and treatments (0 of
5) stay 0, so the lowest share stays 0.** Third of the 8 G3.15 skeletons searched (after Friedreich ataxia, PR 122, and
adrenoleukodystrophy, PR 132).

**Before the search.** The two checks the earlier runs taught.

- *Signs.* All 51 links read right. No link ends at a biomarker (PR 132's low-cortisol case), so every end is a step or
  a symptom. Five steps are flipped because DisMech marks their own GO term DECREASED: glucocerebrosidase deficiency
  (glucosylceramidase activity), impaired sphingolipid catabolism and glucosylsphingosine accumulation (both GO's
  sphingolipid catabolic process), bone marrow infiltration (haematopoiesis, in marrow) and GBA1-associated
  alpha-synuclein proteostasis (sphingolipid catabolism in brain neurons). Their 12 "lowers" claims all say the normal
  function protects ("glucosylceramidase activity lowers neuronal glycosphingolipid accumulation", "hemopoiesis lowers
  thrombocytopenia"). Bone remodelling imbalance is a local step since PR 135 (its GO term is only DYSREGULATED); the INCREASED steps
  stay as named. PR 135 landed during the search; the statements were rendered again from cache and only that
  step's kind changed (process to phenotype).
- *Compound names.* One step is a pair: "Neuronal Dysfunction and Loss" (11 links). Its meanings let a quote name
  either part. The alpha-synuclein step, glucosylsphingosine, bone marrow infiltration and the glucosylsphingosine
  target steps got plain-words meanings, and every symptom link says the quote must name the symptom itself (D5): 32
  of 51 meanings hand-written, before the search.

**Search.** Pending route, subagents only: Opus queries and extraction (batches of 3 calls), Haiku checker (batches of
8), Opus recheck of every Haiku-sound quote (batches of 3). `"need": 1`; 49 of 51 links have a DisMech seed. 969 papers
read, 206 quotes (100 papers), all found word for word (162 in full text). Six rounds of answers.

| | quotes | links with a sound quote |
|---|---|---|
| Haiku sound | 55 of 206 | 31 of 51 |
| Opus kept | 40 of 55 (all supporting) | 25 of 51 |

- **Joined, on chains to a checklist symptom:** the root chain GBA1 mutation lowers GCase activity (the seed review),
  GCase deficiency impairs glucosylceramide breakdown (3 papers), which raises glucosylsphingosine (1), which raises
  bone remodelling imbalance (2) and neuronal dysfunction and loss (1). From these: osteopenia and Erlenmeyer flask
  deformity (bone), myoclonus (neurons). Gaucher cells to marrow infiltration (1) to thrombocytopenia and anaemia;
  visceral infiltration to hepatomegaly and splenomegaly (the same review sentence); splenic sequestration to
  thrombocytopenia (4 papers). 7 checklist symptoms: osteopenia, myoclonus, splenomegaly, thrombocytopenia, anaemia,
  hepatomegaly, Erlenmeyer flask deformity.
- **Stated but not on the checklist:** progressive spasticity (1 paper) and parkinsonism (1, through the
  alpha-synuclein step) are joined, but neither HPO term is on Gaucher's checklist. Glucosylsphingosine raises
  lysolipid-reactive B-cell stimulation (4 papers), but its link to monoclonal gammopathy has none (8 quotes).
- **No sound quote (26 links), which leaves the symptoms unreached:** bone pain (6 quotes over two links),
  pathologic fracture (3), avascular necrosis (1), fatigue (1), failure to thrive (0), and six of the eight neurological
  signs (oculomotor apraxia and gaze palsy 0 quotes; seizures, dysphagia, developmental delay, strabismus 1 to 4). The
  macrophage branch (complement C5aR1, Mincle, mediator release, glucosylceramide synthesis) has no sound link. As in
  the first two diseases, papers list these as features of the disease, not as results of a step.
- **Opus turned down 15** (`rejected.tsv`). Most name an end too broadly: glycosphingolipid accumulation not said to be
  in neurons (6; two of them also say "inflammation", not neuroinflammation), GCase deficiency or a GBA mutation
  where the link starts at impaired catabolism (4), storage or cytokines not said to be in macrophages (4); and one review sentence whose
  claim runs from infiltration to symptoms, not from Gaucher cells to infiltration.
- **Cautions.** 33 of the 40 kept quotes are from reviews. Splenic sequestration to thrombocytopenia rests on general
  statements from other diseases (myelofibrosis, Wiskott-Aldrich, infection); the stromal secretome link on age-related
  bone loss; the myoclonus link on paediatric neurodegeneration in general. One kept quote (PMID 41199336) is a figure
  legend. No person has checked the marks.
- **Two steps share one entity.** The skeleton grounds both "Impaired Sphingolipid Catabolism" and "Glucosylsphingosine
  Accumulation" on GO:0030149 (DisMech marks it DECREASED on both), so their joined link reads "sphingolipid catabolic
  process raises sphingolipid catabolic process", and every chain to bone and neurons passes through it. The search
  used the step names, so the evidence is right; the Lean claim says nothing. A local entity for glucosylsphingosine
  (as G3.3 does for steps with no term) would fix it. Fixed in G3.4b: glucosylsphingosine accumulation and GBA1-associated alpha-synuclein
  proteostasis are local steps (`data/diseases/step_terms.tsv`); the link reads "sphingolipid catabolic process lowers
  glucosylsphingosine accumulation", same quote, and the chains run through phenotypes.
- **Gene and treatments need join links** (G3.8's route). G3.17 placed GBA1 on a step by curated GO.

    uv run python scripts/evidence/link_evidence.py run --links data/evidence/gaucher_disease_links.json \
        --out data/evidence/gaucher_disease/links --searcher-model opus --checker-model haiku \
        --rejected data/evidence/gaucher_disease/rejected.tsv --link-workers 2 --pending FILE
    # sound.tsv = the rows of links/marks.tsv with sound = yes (before the recheck)
    uv run python scripts/evidence/link_evidence.py check --links data/evidence/gaucher_disease_links.json \
        --quotes data/evidence/gaucher_disease/sound.tsv --out data/evidence/gaucher_disease/opus \
        --checker-model opus --pending FILE
    uv run python scripts/evidence/link_evidence.py review --links data/evidence/gaucher_disease_links.json \
        --out data/evidence/gaucher_disease/links --recheck data/evidence/gaucher_disease/opus \
        --rejected data/evidence/gaucher_disease/rejected.tsv --lean BioLean/Lib/Diseases/GaucherDisease/Statements.lean
    uv run python scripts/diseases/skeleton_chains.py data/evidence/gaucher_disease_links.json \
        BioLean/Lib/Diseases/GaucherDisease/Statements.lean BioLean/Lib/Diseases/GaucherDisease/Chains.lean

## G3.15e: Friedreich ataxia and adrenoleukodystrophy, genes and treatments

**Friedreich ataxia lowest share 0 to 5.3 percent, adrenoleukodystrophy 0 to 2.2 percent.** Each checklist has one gene
and one drug; both now join, so the lowest share is the symptoms' (3 of 57 and 2 of 92). Gaucher disease was not done:
PR 139 reached main after this task started (G3.15f).

**Registration (as G3.8c and G3.12e).** `data/evidence/<slug>_join_links.json` (context, `lean.imports` with the
disease's `JoinEntities`, namespace), `JoinEntities.lean` with the drug's ChEMBL id, `<Disease>.Joins` in
`lakefile.toml` and `data/diseases/lean_models.json`. G3.17m (register every disease at once) is still open, so this
was by hand.

**The links** (`"need": 1`, every link on a skeleton step):

| link | step | claim | basis |
|---|---|---|---|
| FXN | 2, frataxin deficiency and Fe-S cluster assembly defect | lowers | curated GO: Fe-S cluster assembly, iron homeostasis (takes part, so raises the process; the step is its failure) |
| omaveloxolone | 3, mitochondrial bioenergetic failure and oxidative stress | lowers | ChEMBL: NFE2L2 activator; Nrf2 is the antioxidant-response factor |
| ABCD1 | 1, ABCD1-mediated peroxisomal fatty acid transport defect | lowers | curated GO: very long-chain fatty acid import into peroxisome, beta-oxidation |
| elivaldogene autotemcel | 1, the same defect | lowers | ChEMBL: ABCD1 exogenous gene |

- *Gene links* came from `gene_steps.py links <slug>` after one `gene_link_steps.tsv` row per step (`dysfunction`).
  Both `basis` lines read right: each gene takes part in the process its step is the failure of. The generated
  meanings were made specific: FXN's lets a quote name either part of the compound step, and counts frataxin loss
  lowering Fe-S enzymes (aconitase, complexes I to III); ABCD1's turns down a quote that names only a pathogenic
  variant (4 of PR 132's root quotes were turned down for that).
- *Omaveloxolone's step.* G3.12's GO route puts NFE2L2 on step 4 (ferroptosis in the dorsal root ganglion), by one
  IMP annotation of negative regulation of ferroptosis outside Friedreich ataxia (PMID 26403645). The drug's own
  mechanism is the antioxidant response, which step 3 names, so the link is on step 3.
- *Each target text matches its signed claim* (PR 136 review): all four read "lowers" the defect or stress, and the
  Lean claims are `.neg` on those phenotypes (`tests/test_disease_joins.py`).

**Bug: gene links had no `need`.** `gene_links.py` wrote no `need` field, and `link_evidence.py` reads a missing
`need` as 2, so any small disease's gene links would have asked for 2 papers. Every gene link now carries `need`
(2 for a disease in `large.tsv`, 1 otherwise). The large diseases' existing gene links are unchanged (2 by default).

**Search (2026-12-13), pending route.** Haiku queries, extraction and checker (12 papers a link; subagents), Opus
recheck of every Haiku-sound quote. The gene links read only their 6 GO seed papers each.

| link | quotes | Haiku sound | Opus kept |
|---|---|---|---|
| FXN | 4 | 4 | 4 papers, all for |
| ABCD1 | 5 | 2 | 2 papers, for |
| omaveloxolone | 4 | 4 | 2 for, 2 against |
| elivaldogene autotemcel | 5 | 1 | 1 paper (a review), for |

- **Omaveloxolone is contested.** For: a Friedreich ataxia paper ("activates the Nrf2 pathway, enhancing
  mitochondrial function and cellular defense against oxidative stress", PMID 43105379) and a tumour paper (PMID
  42325926). Against, kept as sound refutations: in SCA3 cells it raised Nrf2 targets "without significantly altering
  intracellular or mitochondrial reactive oxygen species levels" (PMID 42621215), and in another cell model it raised
  ROS and MitoSOX signal (PMID 43121619). The join counts because the bar is 1 sound supporting paper.
- **Haiku turned down 3 ABCD1 quotes that look sound** ("ALDP ... is involved in the transport of acyl-CoA esters
  across the peroxisomal membrane", PMID 18757502, and two similar). The route rechecks only Haiku-sound quotes, so
  they were not rechecked; the link holds without them.
- **Eli-cel quotes are mostly clinical** (ALD protein measured, transplant course); only the review sentence naming
  the functional ABCD1 gene passed.
- **Cautions.** All 4 omaveloxolone papers and the eli-cel review are dated 2026. No person has checked the marks.
- **Chains do not change.** `skeleton_chains.py` reads only the skeleton links; rerun, both Chains files are as before.

Rerun (cached, so free), for `S` in `friedreich_ataxia`, `adrenoleukodystrophy` (`M` its module):

    L=data/evidence/${S}_join_links.json; D=data/evidence/$S/joins
    uv run python scripts/evidence/link_evidence.py run --links $L --out $D --searcher-model haiku \
        --checker-model haiku --max-papers 12 --link-workers 2 --rejected $D/rejected.tsv --pending FILE
    # $D-opus/haiku-sound.tsv = the rows of $D/marks.tsv with sound = yes
    uv run python scripts/evidence/link_evidence.py check --links $L --quotes $D-opus/haiku-sound.tsv --out $D-opus \
        --checker-model opus --pending FILE
    uv run python scripts/evidence/link_evidence.py review --links $L --out $D --recheck $D-opus \
        --rejected $D/rejected.tsv --lean BioLean/Lib/Diseases/$M/JoinStatements.lean
    uv run python scripts/diseases/render_joins.py $L BioLean/Lib/Diseases/$M/JoinStatements.lean \
        BioLean/Lib/Diseases/$M/Joins.lean
    uv run python scripts/coverage/g3.py --disease $S

## G3.15f: Gaucher disease, genes and treatments

**Gaucher disease's lowest share 0 to 4.8 percent; symptoms (7 of 147) now set it.** GBA1 joins (gene 1 of 1), and
the two substrate reduction drugs join (treatments 0 to 2 of 5). The three enzyme replacement drugs do not: no sound
quote in 24 papers each. Steps stay 13 of 21. Registered as G3.15e (links file, `JoinEntities.lean` with the five
drugs, `GaucherDisease.Joins` in `lakefile.toml` and `lean_models.json`). Skeleton steps as main's after PR 142.

**The links** (`"need": 1`):

| link | step | claim | basis |
|---|---|---|---|
| GBA1 | 3, impaired sphingolipid catabolism (GO:0030149) | raises | `gene_steps.py links`: curated GO glucosylceramide catabolic process (GO:0006680; IBA, IDA, IMP), sign from GO |
| imiglucerase, velaglucerase alfa, taliglucerase alfa | 2, glucocerebrosidase deficiency (term GO:0004348, glucosylceramidase activity, read DECREASED) | raises the activity | ChEMBL: glucocerebroside hydrolytic enzyme |
| eliglustat, miglustat | 17, increased glucosylceramide synthesis | lowers | ChEMBL: ceramide glucosyltransferase inhibitor |

- *GBA1's step.* The `basis` reads right: GBA1's enzyme breaks down glucosylceramide, a sphingolipid. Step 2 (the
  enzyme's own activity) would be narrower, but `gene_steps.tsv` places genes by GO process only, so it offers steps 3,
  9 and 14, and the rule takes the process step 3. The generated meaning was made specific (hydrolysis of
  glucosylceramide or glucosylsphingosine; loss lowering that breakdown; a variant or association alone is not the link).
- *Treatments by their own mechanism.* Enzyme replacement supplies glucocerebrosidase, so it sits on the step whose
  term is that activity (`.pos (.activity ...)`). Substrate reduction blocks glucosylceramide synthase, so it lowers
  step 17, the narrowest step that names glucosylceramide being made (`.neg (.phenotype ...)`). Each target text says
  the signed claim ("raises glucosylceramidase activity", "lowers increased glucosylceramide synthesis");
  `tests/test_disease_joins.py` now checks Gaucher with the other two small diseases.

**Search (2026-12-13), pending route.** Haiku queries, extraction and checker (subagents), 12 papers a link; the three
enzyme replacement links read on to 24 (`--keep-earlier`). Opus rechecked every Haiku-sound quote and kept all 11.
No quote refutes any link.

| link | papers read | quotes | Haiku sound | Opus kept |
|---|---|---|---|---|
| GBA1 | 7 (GO seed papers) | 4 | 1 | 1 paper (GBA1 silencing blocked glucosylceramide degradation, PMID 19279011) |
| eliglustat | 12 | 8 | 5 | 5 papers |
| miglustat | 12 | 9 | 5 | 5 papers |
| imiglucerase | 24 | 2 | 0 | 0 |
| velaglucerase alfa | 24 | 6 | 0 | 0 |
| taliglucerase alfa | 24 | 5 | 0 | 0 |

- **Enzyme replacement quotes say what the drug is, not what it does.** The 13 quotes are product descriptions ("a
  native human β-glucocerebrosidase preparation", "produced in genetically modified carrot cells"), clinical outcomes
  (Lyso-Gb1 falling) or assay comparisons. Haiku turned each down as not stating that the drug raises GCase activity.
  Two came close: taliglucerase's mannose residues "enable uptake by Gaucher cells" (PMID 41096096; the meaning names
  macrophages, not Gaucher cells) and a figure legend of tissue GCase activity after velaglucerase in mice (PMID
  40340248). The route rechecks only Haiku-sound quotes, so neither was rechecked. Next step in G3.15g.
- **Substrate reduction quotes are mostly mechanism statements in introductions** ("a specific inhibitor of
  glucosylceramide synthase"); they name the drug and the inhibited synthesis, which is the link.
- **GBA1 is thin**: 1 paper, a cell line (MCF-7). Haiku turned down "Silencing GBA1 ... attenuated acid
  glucocerebrosidase activity" (the readout is ceramide, not glucosylceramide breakdown) and a liposome paper naming
  "glucosylceramidase" (not one of the names the meaning allows).
- **Cautions.** No person has checked the marks. Chains do not change (`skeleton_chains.py` rerun, same file).

Rerun (cached, so free), `S=gaucher_disease`, `M=GaucherDisease`:

    L=data/evidence/${S}_join_links.json; D=data/evidence/$S/joins
    uv run python scripts/evidence/link_evidence.py run --links $L --out $D --searcher-model haiku \
        --checker-model haiku --max-papers 12 --link-workers 2 --rejected $D/rejected.tsv --pending FILE
    uv run python scripts/evidence/link_evidence.py run --links $L --out $D --searcher-model haiku \
        --checker-model haiku --max-papers 24 --keep-earlier --ids T-imiglucerase,T-velaglucerase,T-taliglucerase \
        --link-workers 2 --rejected $D/rejected.tsv --pending FILE
    # since G3.15g the quotes file is $D-opus/quotes.tsv (see G3.15g)
    uv run python scripts/evidence/link_evidence.py check --links $L --quotes $D-opus/quotes.tsv --out $D-opus \
        --checker-model opus --pending FILE
    uv run python scripts/evidence/link_evidence.py review --links $L --out $D --recheck $D-opus \
        --rejected $D/rejected.tsv --lean BioLean/Lib/Diseases/$M/JoinStatements.lean
    uv run python scripts/diseases/render_joins.py $L BioLean/Lib/Diseases/$M/JoinStatements.lean \
        BioLean/Lib/Diseases/$M/Joins.lean
    uv run python scripts/coverage/g3.py --disease $S

## G3.15g: Gaucher disease, the three enzyme replacement drugs

**Gaucher treatments 2 to 4 of 5 (40 to 80 percent): imiglucerase and velaglucerase alfa join; taliglucerase alfa
still has no sound quote.** Gaucher's lowest share stays 4.8 percent, set by symptoms (7 of 147); gene 1 of 1 and
steps 13 of 21 are unchanged. Chains do not change (`skeleton_chains.py` rerun, same file).

**The step stays step 2.** The three drugs sit on step 2, glucocerebrosidase deficiency (term GO:0004348,
glucosylceramidase activity, read DECREASED), with the claim `.pos (.activity s_glucocerebrosidaseDeficiency)` and
target text "raises glucosylceramidase activity"; claim and text agree. Fabry's G3.15h put its enzyme replacements on
the same kind of step (its step 1, the enzyme deficiency). A storage step (4, glucocerebroside accumulation in
macrophages) would fit a substrate quote but not an activity quote; supplying the enzyme is the drug's own mechanism,
and substrate falling is that activity read out, as G3.15h read Gb3.

**Meanings widened as G3.15h.** Each now accepts a quote that the drug supplies or restores glucocerebrosidase
activity in patients, cells or tissue; is taken up by macrophages or Gaucher cells and reaches lysosomes as active
enzyme; or lowers glucosylceramide, glucosylsphingosine (lyso-Gb1) or Gaucher cell storage. It still turns down what
the product is (source, glycans, sequence, "intended to replace"), and spleen, liver, blood counts, chitotriosidase,
CCL18, bone, dosing, infusion reactions and antibodies. Taliglucerase got 5 seed papers by hand (Europe PMC: the 2009
preclinical and phase I study, 19277123; the 6-study and 36-month summaries, 29471850, 27102949, 27174694; bone marrow
infiltration, 30066229), since its queries reach only 17 papers.

**Search (2026-12-13), pending route.** Haiku subagents wrote new queries, read the papers (24 a link; taliglucerase
22: 17 found by search, 5 seeds) and checked every quote, the 13 earlier ones again under the new meaning.
**Opus then rechecked every found quote** (26, for and against alike, not only Haiku's 4 sound), as G3.15h; its marks
win (`joins-opus/quotes.tsv`, `marks.tsv`).

| link | quotes found | Haiku sound | Opus sound | hand rejected | papers for | against |
|---|---|---|---|---|---|---|
| imiglucerase | 5 | 2 | 2 | 0 | 2 | 0 |
| velaglucerase alfa | 12 | 2 | 3 | 1 | 2 | 0 |
| taliglucerase alfa | 9 | 0 | 1 | 1 | 0 | 0 |

- **Kept.** Imiglucerase: "a median 1.4-fold increase in glucocerebrosidase intra-monocyte activity from the
  pre-treatment activity (p = 0.04)" (30128966), and an introduction saying enzyme replacement therapy (imiglucerase)
  "breaks down the glucosylceramide accumulated in the tissues" (42244925; a textbook sentence, as GLA's in G3.15h).
  Velaglucerase alfa: lyso-Gb1 falls on treatment (41181181, a single-centre infant series; 34299318, "a steeper and
  faster decrease of lyso-Gb1 levels").
- **One rule for and against: two hand rejections** (`joins/rejected.tsv`). Opus kept velaglucerase 39881421
  ("Decreases ... for velaglucerase alfa-treated patients ... (-32.6 vs. - 8.6 ng/mL)") but turned down imiglucerase
  27441734 ("marked reduction" of unnamed levels) and taliglucerase 38464899 ("a reduction of 41%"), all because the
  quote never names what fell; so 39881421 is out too. Opus kept taliglucerase 22654679 (in-vitro activity "toward
  fluorescent substrate" and macrophage uptake comparable with imiglucerase) but turned down imiglucerase 34299318
  (in-vitro specific activity) and 41599285 (uptake compared between products), and taliglucerase 29471850 (the same
  comparison sentence), as product properties; so 22654679 is out too. Velaglucerase keeps 2 papers either way.
- **Taliglucerase's literature names it in clinical outcomes or production only.** Its quotes are carrot-cell
  production (5), a bone marrow fat-fraction readout that "indicates clearance of Gaucher cells" (23199589; Opus: the
  clearance is inferred from imaging), a lyso-Gb1 fall that the sentence does not name, and the product comparisons
  above. The 2009 preclinical paper calls the drug prGCD, so no quote of it can name taliglucerase.
- **No sound refutation** for any of the three.
- **Cautions.** No person has checked the marks. Each joined drug rests on 2 papers, one of them an introduction
  (imiglucerase) or a small series (velaglucerase).

Rerun (cached, so free), `S=gaucher_disease`, `M=GaucherDisease`, `IDS=T-imiglucerase,T-velaglucerase,T-taliglucerase`:

    L=data/evidence/${S}_join_links.json; D=data/evidence/$S/joins
    uv run python scripts/evidence/link_evidence.py run --links $L --out $D --searcher-model haiku \
        --checker-model haiku --max-papers 24 --keep-earlier --ids $IDS --link-workers 3 \
        --rejected $D/rejected.tsv --pending FILE                       # rounds until 0 pending
    uv run python scripts/evidence/link_evidence.py run ... --max-papers 48 --ids T-taliglucerase ...   # same 22 papers
    # $D-opus/quotes.tsv = G3.15f's Opus-checked rows of the other links + every found ERT row of $D/marks.tsv
    uv run python scripts/evidence/link_evidence.py check --links $L --quotes $D-opus/quotes.tsv --out $D-opus \
        --checker-model opus --pending FILE
    uv run python scripts/evidence/link_evidence.py review --links $L --out $D --recheck $D-opus \
        --rejected $D/rejected.tsv --lean BioLean/Lib/Diseases/$M/JoinStatements.lean
    uv run python scripts/diseases/render_joins.py $L BioLean/Lib/Diseases/$M/JoinStatements.lean \
        BioLean/Lib/Diseases/$M/Joins.lean
    uv run python scripts/coverage/g3.py --disease $S

## G3.17q: Parkinson's, the 4 GO-placed genes still short after 48 papers

**Genes 16 to 18 of 39 (41.0 to 46.2 percent): GPNMB and RAB29 join; HIP1R dropped; GAK still short.** Parkinson's
lowest share moves 41.0 to 43.1 percent, now set by symptoms (25 of 58). Steps (21 of 38) and treatments (18 of 27)
are unchanged.

**Imports first (rule 4).** None settles a gene. Reactome has GAK in the clathrin-uncoating reactions (Hsc70 and
auxilin recruitment) and GPNMB only in an EGFR, PTK6 and LRRK2 cancer pathway: participants, unsigned, no quote.
GO-CAM has one RAB29 model (regulation of LRRK2 activity by TRIM1), none for the other three. Monarch gives
gene-to-disease associations only.

**Decisions** (`data/diseases/joins/gene_link_decisions.tsv`, one row each):

| gene | was | now | why |
|---|---|---|---|
| GPNMB | step 7, raises | step 7, **lowers** (relinked by `gene_steps.py links`) | GO's positive regulation of ERK1/2 is IEA and TAS only; both papers found in G3.17p (stroke, endothelial cells) say GPNMB damps p38, JNK and ERK |
| GAK | step 28, no seeds | step 28, **3 seeds by hand** | GAK and auxilin knockout papers: 18434600 (conditional knockout), 26345367 (GAK fragments in brain), 20160091 (auxilin knockout synapses) |
| RAB29 | step 5, oxidative phosphorylation | **step 13, autophagy-lysosome pathway** (hand link, seeds 23395371, 27424887) | its step 5 IMP (25767741) is Drp1 binding and mitochondrial fission, not function; RAB29 (RAB7L1) loss gives endolysosomal sorting and lysosome defects. GO has no curated row on step 13, so the writer cannot place it there; the decision row records the move |
| HIP1R | step 5, lowers | **dropped** (`other`) | its only placement and only paper (19255499) is ectopic HIP1R triggering BAK-dependent death in 293T cells: apoptosis, not mitochondrial function in neurons |

The stale Opus marks of GPNMB, HIP1R and RAB29 (written against the old sign or target) were taken out of
`joins-opus/marks.tsv` before the search, so they cannot override the new checks.

**Search (2026-12-13), pending route as G3.17p:** Haiku 5.5 subagents wrote the queries, read up to 48 papers a
link (`--keep-earlier`, so the earlier quotes were checked again under the new sign or target) and checked the
quotes (5 rounds, 41 Haiku calls). 29 quotes; **Opus 5.5 checked all 29** (23 calls; one answer filed under the
wrong key was caught by `fill` and answered again).

| gene | papers for | against | verdict | the quotes |
|---|---|---|---|---|
| **RAB29** | 2 | 0 | unsupported | RAB29 expression rescues pathogenic LRRK2 endolysosomal trafficking deficits (32709066, cells); Rab29 knockout mice have an age-associated lysosomal defect in the kidney (29125462, a citing sentence) |
| **GPNMB** | 3 | 6 | contested | For: it negatively regulates p38, JNK and ERK after stroke (39643105, mice); ERK and JNK phosphorylation rise in siGPNMB endothelial cells (41492208); MEK/ERK activated when GPNMB is suppressed (31347172, gastric cancer). Against: ERK1/2 phosphorylation up in GPNMB transgenic mice after cerebral ischemia (25010402); GPNMB activates MEK/ERK through Na+/K+-ATPase (27836549, glioma); recombinant GPNMB leaves ERK, p38 and JNK unchanged (34639184); GPNMB raises ERK in renal carcinoma cells (34966452), aortic fibroblasts (36566014) and breast cancer cells (42970014) |
| GAK | 0 | 0 | | 7 quotes, none sound: the knockout paper (18434600) says GAK deletion disrupts clathrin-mediated endocytosis in general, never the synaptic vesicle cycle; the other seeds gave no quote |

- **GPNMB's direction depends on the tissue.** In brain the two studies disagree (stroke: lowers; ischemia
  transgenic: raises), and most of the papers against are cancer or fibroblast lines. Either sign would reach the
  2-paper bar (6 papers for "raises", 3 for "lowers"), so the gene counts whichever way it is signed; the measure
  does not tell a contested link from a supported one. Kept at "lowers" for the step's neuroinflammatory reading.
- **RAB29's two papers** are kidney and cell-line work, one a citing sentence; neither seed (MacLeod 2013, paywalled,
  abstract only; Kuwahara 2016) gave a quote.
- **Chains:** HIP1R's 17 gene chains are gone (153 gene chains, 122 step chains). RAB29 on autophagy and GPNMB on
  MAPK reach no symptom yet.
- No person has checked the marks.

Rerun (cached, so free):

    L=data/evidence/parkinsons_join_links.json; D=data/evidence/parkinsons/joins
    IDS=G-GPNMB,G-GAK,G-RAB29
    uv run python scripts/diseases/gene_steps.py links parkinsons                  # writes G-GPNMB (indent 1 after)
    uv run python scripts/evidence/link_evidence.py run --links $L --out $D --searcher-model haiku --checker-model haiku \
        --rejected $D/rejected.tsv --pending FILE --lean BioLean/Stress/Parkinsons/JoinStatements.lean \
        --max-papers 48 --ids $IDS --link-workers 3 --keep-earlier                     # rounds until 0 pending
    awk -F'\t' 'NR==1 || $2 ~ /^G-(GAK|GPNMB|RAB29)$/' $D/marks.tsv > $D-opus/g3-17q-quotes.tsv
    uv run python scripts/evidence/link_evidence.py check --links $L --quotes $D-opus/g3-17q-quotes.tsv --ids $IDS \
        --out OUT --checker-model opus --pending FILE
    # OUT/marks.tsv's rows replace the 3 links' rows in $D-opus/marks.tsv
    uv run python scripts/evidence/link_evidence.py review --links $L --out $D --recheck $D-opus \
        --rejected $D/rejected.tsv --lean BioLean/Stress/Parkinsons/JoinStatements.lean
    # then render_joins.py and render_step_chains.py as in "G3.17f"

## G3.17t: Parkinson's, VPS13C and GAK, placed but one paper short

**Genes 26 to 27 of 39 (66.7 to 69.2 percent): VPS13C joins; GAK still short.** Parkinson's lowest share is
unchanged at symptoms (33 of 58, 56.9 percent, after G3.13i landed first); steps (35 of 38) and treatments (18 of 27) are unchanged. This is
the ceiling G3.17s named (about 28 of 39): the gene share cannot carry Parkinson's to 90 percent under D12 (see
"G3.17u" and Blocked on Dan).

**Route, as G3.17s (G3.5 pending route): Opus extraction, Haiku checker, Opus recheck of every found quote.** Opus
5.5 subagents wrote the queries and read the papers (`--max-papers 72 --keep-earlier --search-anyway`, so the earlier
quotes were rechecked and more papers only added quotes); Haiku 5.5 subagents checked; **Opus 5.5 rechecked all 28
quotes** (19 VPS13C, 9 GAK). VPS13C: 39 papers, 19 quotes; GAK: 45 papers, 9 quotes. Europe PMC answered 502/503 for
stretches, so the rounds were slow, not lost.

| gene | papers for | against | verdict | the quotes, in short |
|---|---:|---:|---|---|
| **VPS13C** | 3 | 0 | **joins** (was 1) | VPS13C-KO HeLa cells show altered lysosome homeostasis — increased, defective and leaky lysosomes — and decreased lysosomal acidification (LysoView 633) (40211074, the De Camilli ER-lysosome-contact paper, cell work); knockout of VPS13C leads to defective lysosomes (37001140, review); VPS13C is indispensable for the ER-to-lysosome lipid transfer that preserves lysosome integrity (42393076, the G3.17s quote, kept) |
| GAK | 0 | 0 | still short | 45 papers, 9 quotes, none sound. The experimental papers (GAK/auxilin knockout: 18434600, 26345367, 20160091) say clathrin-mediated endocytosis or synaptic-vesicle endocytosis defects in general or for auxilin, not GAK's own effect on the synaptic vesicle cycle; the Parkinson's papers (38595283, 42951886, 34208795, 27508417, 36100231) name GAK only as a GWAS risk locus "involved in" SV recycling — genetic association, not a manipulation of GAK |

- **VPS13C's three papers.** The decisive new evidence is 40211074: in VPS13C-KO cells, lysosomes are defective and
  leaky and their acidification drops (two sound quotes, one paper). 37001140 (a review) states KO of VPS13C gives
  defective lysosomes. 42393076 (the lysosome-repair paper G3.17s already had) stays. Opus turned down the other
  supporting candidates as neighbouring processes, not the target: lysosomal membrane repair / lipid delivery to
  damaged lysosomes (42284733, 42393076 other quotes, 41517720, 40349217 TFEB biogenesis), a vague "alterations in
  homeostasis" (40362688), and a no-effect result in a narrow macrolipophagy assay (33288726). The old refutes quote
  (26942284, silencing gives mitochondrial dysfunction and *more* PINK1/Parkin mitophagy) Opus now marks irrelevant
  to the autophagy-lysosome target.
- **GAK: drop or keep?** Its link stays short after 45 papers and 3 hand seeds across G3.17p, q and t. The step-28
  reading (synaptic vesicle cycle) is credible for GAK's biology — it is the ubiquitous Hsc70 co-chaperone that
  uncoats clathrin-coated vesicles alongside neuronal auxilin (DNAJC6) — but no quote states that changing GAK itself
  changes the synaptic vesicle cycle: the knockout papers report general clathrin-mediated-endocytosis loss (and
  lethality), and the synapse-specific endocytosis defect is auxilin's (20160091), which GAK up-regulation partly
  compensates. Left as a Next step: either accept a GAK knockout → clathrin-uncoating quote as the vesicle-cycle
  mechanism (a decision row widening the meaning), or drop GAK (`other`). No person has checked the marks.
- **Chains:** unchanged (VPS13C's autophagy-lysosome link reaches no symptom chain, as the other step-13 lysosome
  links do not; the render reproduces main's `Chains.lean`). Readouts, on top of G3.13i: 122 links, 114 at the bar (113 before),
  evidence 498 (496 before); verdicts unchanged.

Rerun (cached, so free):

    L=data/evidence/parkinsons_join_links.json; D=data/evidence/parkinsons/joins
    IDS=G-VPS13C,G-GAK
    uv run python scripts/evidence/link_evidence.py run --links $L --out $D --searcher-model opus --extractor-model opus \
        --checker-model haiku --rejected $D/rejected.tsv --pending FILE --lean BioLean/Stress/Parkinsons/JoinStatements.lean \
        --max-papers 72 --ids $IDS --link-workers 2 --keep-earlier --search-anyway            # rounds until 0 pending
    awk -F'\t' 'NR==1 || $2 ~ /^G-(VPS13C|GAK)$/' $D/marks.tsv > QUOTES
    uv run python scripts/evidence/link_evidence.py check --links $L --quotes QUOTES --ids $IDS \
        --out OUT --checker-model opus --pending FILE                                          # recheck EVERY quote
    # OUT/marks.tsv's rows replace the 2 links' rows in $D-opus/marks.tsv
    uv run python scripts/evidence/link_evidence.py review --links $L --out $D --recheck $D-opus \
        --rejected $D/rejected.tsv --lean BioLean/Stress/Parkinsons/JoinStatements.lean
    # then render_joins.py and render_step_chains.py as in "G3.17s" and "G3.16a, b", and g3.py

## G3.17s: Parkinson's, the 21 unjoined genes

**Why each is short (2026-12-14, before any search).** Genes were Parkinson's lowest share, 18 of 39 (46.2 percent;
D12's Open Targets list at 0.7). Steps (35 of 38) and treatments (18 of 27) are higher, so genes decide whether the
first large disease can reach 90 percent (36 of 39). "Placed" means a curated (non-IEA) human GO process annotation
reaches a step (`gene_steps.tsv`, G3.17); the GO processes listed are each gene's curated ones.

| gene | Open Targets score | why short | detail |
|---|---:|---|---|
| LRRK2 | 0.93 | placed (step 13), 1 sound paper | G3.8 link, 4 quotes from a small early search, checked by Haiku only |
| FBXO7 | 0.88 | placed (step 5), 1 for, 1 against | G3.8 link, 3 quotes, Haiku only |
| VPS13C | 0.82 | placed (step 13), 1 sound paper | G3.8 link, 5 quotes, Haiku only |
| MAPT | 0.72 | placed by hand (step 1), 1 sound paper | G3.8 link, 6 quotes, Haiku only; GO places it on steps 4, 5, 8, 9, 13, 25 |
| GAK | 0.76 | placed (step 28), no sound quote | 48 papers and 3 hand seeds (G3.17p, q): its papers say clathrin-mediated endocytosis in general, not at the synapse (G3.17r) |
| HIP1R | 0.81 | dropped (G3.17q) | its one placement and one paper are BAK-dependent death in 293T cells |
| BST1 | 0.84 | dropped (G3.17f) | one TAS on superoxide metabolism; curated processes are neutrophil and B-cell work |
| NR4A2 | 0.77 | no step placement | dopaminergic neuron differentiation (IBA, ISS), negative regulation of apoptotic signalling (IMP); Nurr1 keeps adult midbrain dopamine neurons, so step 1 is credible |
| TMEM175 | 0.88 | no step placement | lysosomal lumen pH elevation (IDA), K+ and H+ transport; step 13's GO terms do not include lysosomal pH, so step 13 is credible by hand |
| CTSB | 0.74 | no step placement | proteolysis, protein catabolic process; a lysosomal protease that degrades alpha-synuclein fibrils, so step 13 is credible |
| ITPKB | 0.82 | no step placement | inositol trisphosphate metabolism (IDA), cellular response to calcium; its loss raises ER-to-mitochondria calcium and alpha-synuclein aggregation, so step 4 is credible |
| CD38 | 0.73 | no step placement | T and B cell activation (IMP, IDA); GO-CAM near step 7 only; CD38 knockout damps microglial activation, so step 8 is credible but weaker |
| TMEM163 | 0.76 | no step placement | zinc export (IDA), myelination (IMP); no step on zinc |
| PACRG | 0.85 | no step placement | one TAS (response to unfolded protein); it shares PRKN's promoter, so its score likely rides on PRKN |
| DDOST | 0.92 | no step placement | N-linked glycosylation; only a broad term reaches a step; it sits next to PINK1 on 1p36 |
| SLC2A13 | 0.75 | no step placement | myo-inositol transport; next to LRRK2 on 12q12, likely the same signal |
| FLG, HRNR | 0.73, 0.71 | no step placement | skin barrier (cornification); no brain role known |
| SIPA1L2, IGSF9B | 0.76, 0.77 | no step placement | no curated process |
| ENSG00000288636 | 0.84 | no step placement | no gene symbol, no protein |

None of the 21 is contested (GPNMB, the one contested gene link, joins).

**Step out (rule 4).** No import places any of the 15 unplaced genes on a step.
- *Reactome and GO-CAM*: G3.17k's `gene_routes.tsv` already ran both for Parkinson's: neither reaches a step for any
  of the 15 (CD38 only lands near step 7 by a GO-CAM model).
- *SIGNOR*: its Parkinson's pathway (SIGNOR-PD, 35 relations, fetched 2026-12-14) names none of the 15; its one
  unjoined gene is LRRK2 (on AKT1 and on SNCA serine 129), not on LRRK2's step.
- *Curated GO*: as in the table; the credible steps come from what the proteins are known to do, not from GO.
- *One new step?* No. The 5 credible genes fit steps the model has (1, 4, 8, 13). The other 9 have no
  Parkinson's mechanism to model: 3 sit next to a joined gene at their locus (PACRG by PRKN, DDOST by PINK1,
  SLC2A13 by LRRK2), and the rest are skin genes, a zinc exporter or have no known function.

**So the ceiling is about 28 of 39 (71.8 percent), not 90.** 18 joined, the 4 G3.8 links, GAK and the 5 credible
new links make 28. Reaching 36 of 39 would need 8 of the other 11 (the 9 above and the 2 dropped), which have no
Parkinson's mechanism. Under D12's Open Targets list at 0.7, Parkinson's cannot reach 90 percent on genes; that is a
decision for Dan (a higher cut, Open Targets' locus-to-gene score, or one gene per locus).

**The batch: 9 genes, genes 18 to 26 of 39 (46.2 to 66.7 percent).** Parkinson's lowest share moves 46.2 to 46.6
percent, now set by symptoms (27 of 58). Steps (35 of 38) and treatments (18 of 27) are unchanged.

- *Which 9.* The 4 G3.8 links (LRRK2, FBXO7, VPS13C, MAPT), searched little and checked by Haiku only, and the 5
  credible unplaced genes, placed by hand with one decision row each (`gene_link_decisions.tsv`; entities in
  `JoinEntities.lean`): NR4A2 lowers dopaminergic neuron loss (step 1), TMEM175 and CTSB raise autophagy-lysosome
  function (step 13), ITPKB lowers alpha-synuclein aggregation (step 4), CD38 raises neuroinflammation (step 8). Each
  meaning says what counts as the step (for CTSB, its protease activity alone does not).
- *Search (2026-12-14), pending route as G3.17p:* Haiku 5.5 subagents wrote the queries, read up to 48 papers a link
  (`--keep-earlier`) and checked the quotes (4 rounds; Europe PMC answered 502 and 503 for long stretches, so rounds
  were slow, not lost). 30 to 47 papers a link, 108 quotes, Haiku called 52 sound. **Opus 5.5 checked all 108** (18
  of the old quotes first, then 90): 58 sound (56 for, 2 against). Every Opus-sound quote was then read by hand for the
  gene (or its protein) and the step; none was turned down.

| gene | papers for | against | the quotes, in short |
|---|---:|---:|---|
| **LRRK2** | 8 | 0 | mutant MEFs and R1441G knock-in cells: lower lysosomal degradation and CMA (30983487); LRRK2 inhibition improves lysosomal function (40899651); a review of G2019S neurons with less acidic lysosomes and lower autophagic flux (32523507); 4 more reviews |
| **FBXO7** | 5 | 1 | mutations lower membrane potential and raise ROS (40189860, a citing sentence); a review: mutant FBXO7 aggregates and impairs mitochondrial function in SK-N-SH cells (42088060); 3 more papers. Against: knockdown keeps membrane potential in high-glucose kidney HK-2 cells (42471341) |
| **MAPT** | 2 | 0 | AD-tau injected into macaques causes nigral TH neuron loss (40221462); P301S tau mice lose substantia nigra neurons (42929880, a citing sentence) |
| **NR4A2** | 5 | 0 | Nurr1 overexpression rescues alpha-synuclein-driven loss (25815475); reviews: Nurr1 conditional knockout mice lose dopaminergic neurons (36555826), Nurr1 is needed for their survival (40353414, 41955024, 20012068) |
| **TMEM175** | 8 | 1 | deficiency destabilises lysosomal pH and impairs autophagosome clearance (28193887); restoring TMEM175 rescues lysosomal clearance of alpha-synuclein in patient cells (42969231); knockout blocks autophagosome-lysosome fusion (42728995). Against: selective inhibitors raise lysosomal degradative activity (42958598, the same review also supports) |
| **CTSB** | 2 | 0 | cathepsin B inhibition impairs autophagy and lowers GCase activity; CTSB knockdown impairs fibril degradation (39587654); deficiency gives abnormal lysosomal function (42797720, a general sentence) |
| **ITPKB** | 2 | 0 | knockdown or inhibition raises insoluble phospho-alpha-synuclein in primary neurons, "a negative regulator of α-synuclein aggregation" (33443159); loss of lfe-2, the worm ITPKB, raises inclusions (36768321; the quote spells it "Ife-2") |
| **CD38** | 5 | 0 | inhibition or knockout lowers neuroinflammation in white matter injury (40543993), MS models (42996606), 5xFAD and APP/PS1 mice (42614928, 43090433) and CNS inflammation (41892278) |
| VPS13C | 1 | 0 | VPS13C is indispensable for ER-to-lysosome lipid transfer that preserves lysosome integrity (42393076), as before; still short |

- **Cautions.** CD38's 5 papers are about stroke, MS and Alzheimer's models, none Parkinson's; the meaning allows
  neuroinflammation in general. One CD38 quote (42614928-05) names meningeal TH17 immunity and cortical IL-1β, not
  neuroinflammation; its paper counts by its other quote. MAPT's link reads tau pathology as the gene's product, as
  G3.8 set it. About half of the 38 supporting papers are reviews; the rest are cell and animal work. No person has checked the marks.
- **GAK (G3.17r), folded in as a check only.** The primary source of the citing sentence is Egawa 2022 (PMID
  35883152): the GAK inhibitor SGC-GAK-1 cuts neurite length and synapse number in cultured neurons. That is synapse
  formation, which the link's meaning does not count as the synaptic vesicle cycle, so GAK stays short.
- **Chains:** unchanged (the render reproduces main's `Chains.lean`).

Rerun (cached, so free):

    L=data/evidence/parkinsons_join_links.json; D=data/evidence/parkinsons/joins
    IDS=G-LRRK2,G-FBXO7,G-VPS13C,G-MAPT,G-NR4A2,G-TMEM175,G-CTSB,G-ITPKB,G-CD38
    uv run python scripts/evidence/link_evidence.py run --links $L --out $D --searcher-model haiku --checker-model haiku \
        --rejected $D/rejected.tsv --pending FILE --lean BioLean/Stress/Parkinsons/JoinStatements.lean \
        --max-papers 48 --ids $IDS --link-workers 3 --keep-earlier                     # rounds until 0 pending
    awk -F'\t' 'NR==1 || $2 ~ /^G-(LRRK2|FBXO7|VPS13C|MAPT|NR4A2|TMEM175|CTSB|ITPKB|CD38)$/' $D/marks.tsv > QUOTES
    uv run python scripts/evidence/link_evidence.py check --links $L --quotes QUOTES --ids $IDS \
        --out OUT --checker-model opus --pending FILE
    # OUT/marks.tsv's rows replace the 9 links' rows in $D-opus/marks.tsv
    uv run python scripts/evidence/link_evidence.py review --links $L --out $D --recheck $D-opus \
        --rejected $D/rejected.tsv --lean BioLean/Stress/Parkinsons/JoinStatements.lean
    # then render_joins.py as in "G3.17f" and render_step_chains.py as in "G3.16a, b"

## G3.15b: Fabry disease, signed and searched

**Symptoms 0 to 12 of 67 (17.9 percent), steps 0 to 14 of 18 (77.8 percent). Gene (GLA, 0 of 1) and treatments (0
of 4) stay 0, so the lowest share stays 0.** Fourth of the 8 G3.15 skeletons searched (after Friedreich ataxia,
adrenoleukodystrophy and Gaucher disease).

**Before the search.**

- *Signs.* Both biomarkers (lyso-Gb3, renal Gb3 inclusions) are `presence: Increased`, so no biomarker link flips.
  One step was grounded on a term that is not the step: "Peripheral small-fiber and autonomic glycosphingolipid
  storage" was GO's sweat secretion (DECREASED), so its six symptom links read "sweat secretion lowers acroparesthesia",
  "... lowers pain", "... lowers nausea and vomiting". A `step_terms.tsv` row makes it local, as PR 142 did for the
  vascular step; regenerating every skeleton changed only Fabry. 3 links now read "lowers", all through podocyte
  autophagy (DisMech marks autophagy DECREASED there, the step itself).
- *Meanings.* All 52 hand-written before the search. 10 steps are pairs ("Lysosomal Gb3 and lyso-Gb3 accumulation",
  "Renal glycosphingolipid storage and podocyte injury", "Innate immune activation and inflammation", ...): a quote names
  such a step if it names either part (PR 122). Myocardial hypertrophic and fibrotic remodeling to fibrosis must name
  the first end as hypertrophy or remodeling, so one fibrosis is not named twice. The 26 symptom links carry D5's line
  (the quote names the symptom itself or a plain synonym; albuminuria counts for proteinuria, cardiac hypertrophy for
  left ventricular hypertrophy, a named arrhythmia for arrhythmia). The two readout links (lyso-Gb3, renal Gb3
  inclusions) may say the readout comes from or reflects the storage. One looser choice: the peripheral storage step
  is also named by the small-fibre or autonomic neuropathy that storage causes.

**Search.** Pending route, subagents only: Opus queries and extraction (batches of 3 calls), Haiku checker (batches of
8), Opus recheck (batches of 3). `"need": 1`; 44 of 52 links have a DisMech seed. 300 quotes from 127 papers, all found
word for word (237 in full text). Seven rounds of answers; one Europe PMC read broke mid-file and a rerun resumed from
the cache. `fill` held back 7 Haiku answers as possible swaps; 6 were swaps and were asked again, 1 was a false alarm
(the reason wrote "alpha-galactosidase" where the prompt has "α-galactosidase"; only that spelling was changed).

| | quotes | links with a sound quote |
|---|---|---|
| Haiku sound | 108 of 300 | 34 of 52 |
| Opus kept | 96 supporting of 108, plus 1 refutation | 34 of 52 (one also against) |

Opus also read the 5 quotes Haiku marked "refutes" but unsound, to keep counterevidence: it kept 1 as a sound
refutation. A case report says podocyte foot process effacement "was not prominent and could not explain the nephrotic
syndrome phenotype" (PMID 42290669). So nephrotic syndrome has 1 paper for and 1 against, and it counts at the 1-paper
bar, as GPNMB does for Parkinson's (G3.17q). It turned down an ER stress null result (no named enzyme deficiency) and
an autophagy result that runs the other way (overactive autophagy in Fabry podocytes, PMID 23691056; it does not name
Gb3 storage).

- **Joined, on chains to a checklist symptom (12):** proteinuria (7 papers), nephrotic syndrome (1 for, 1 against),
  congestive heart failure (3), left ventricular hypertrophy (3 through cardiomyocyte stress, 1 through fibrosis),
  hearing impairment (3), tinnitus (1), transient ischemic attack (1), hypohidrosis (2), heat intolerance (1), abdominal
  pain (1), conjunctival telangiectasia (2), angiokeratoma (1).
- **Root chain:** enzyme deficiency raises Gb3 and lyso-Gb3 accumulation (12 papers), which raises tissue storage (4),
  which raises vascular endothelial (5) and peripheral small-fibre storage (3). Innate immune activation raises fibrosis
  (7), vascular dysfunction (3) and podocyte injury (2).
- **No sound quote (18 links):** both readouts (lyso-Gb3, 12 quotes; renal Gb3 inclusions, 12), plasma Gb3, tissue storage
  to the kidney, renal microvessels, cardiomyocytes, eye and skin (papers list the organs beside the storage, not as
  its result), podocyte storage to impaired autophagy, cardiomyocyte storage to autophagy and to atrial remodeling,
  hypertrophy to fibrosis, and four symptoms: acroparesthesia (6 quotes), nausea and vomiting, cornea verticillata,
  corneal opacity and cataract (1 quote each). Not reached on the checklist: those five, plasma Gb3 and decreased
  alpha-galactosidase A activity (no link).
- **Opus turned down 12** (`rejected.tsv`). 6 do not place the storage or its effect in the kidney, heart or small
  fibres; 2 name kidney damage or dysfunction where the link needs renal storage or chronic kidney disease; 1 ties
  end-stage renal disease to fibrosis, not to storage; 2 list inclusions beside injury; 1 names lyso-Gb3 as a biomarker
  without saying storage raises it. Every link Haiku had a sound quote on keeps at least one.
- **Hedged quotes.** 18 of the 96 kept quotes hedge ("may", "suggests", "hypothesized", "thought to"). 5 links rest
  on hedged quotes alone: podocyte storage to mitochondrial dysfunction, ER stress to inflammation, autophagy to
  proteinuria, vascular storage to transient ischemic attack ("It has been hypothesized ... which may lead to") and
  peripheral storage to abdominal pain ("thought to arise from ... autonomic neuropathy"). The meanings do not forbid
  hedging. Two checklist symptoms (TIA, abdominal pain) rest on them.
- **Cautions.** 62 of the 96 kept quotes are from reviews, 24 human, 6 animal, 4 cell. The atrial ECG and arrhythmia
  links rest on one iPSC cardiomyocyte study with in silico atrial models (PMID 40557493). No person has checked the
  marks.
- **Gene and treatments need join links** (G3.15e's route, PR 143). G3.17 placed GLA on a step by curated GO.

    uv run python scripts/diseases/dismech_skeleton.py                    # step_terms.tsv row: peripheral step local
    uv run python scripts/diseases/skeleton_links.py fabry_disease        # meanings kept from the file
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/fabry_disease_links.json \
        --out data/evidence/fabry_disease/links --searcher-model opus --checker-model haiku \
        --rejected data/evidence/fabry_disease/rejected.tsv --link-workers 2 --pending FILE
    # sound.tsv = rows of links/marks.tsv with sound = yes or mark = refutes (counterevidence Haiku marked unsound)
    uv run python scripts/evidence/link_evidence.py check --links data/evidence/fabry_disease_links.json \
        --quotes data/evidence/fabry_disease/sound.tsv --out data/evidence/fabry_disease/opus \
        --checker-model opus --pending FILE
    uv run python scripts/evidence/link_evidence.py review --links data/evidence/fabry_disease_links.json \
        --out data/evidence/fabry_disease/links --recheck data/evidence/fabry_disease/opus \
        --rejected data/evidence/fabry_disease/rejected.tsv --lean BioLean/Lib/Diseases/FabryDisease/Statements.lean
    uv run python scripts/diseases/skeleton_chains.py data/evidence/fabry_disease_links.json \
        BioLean/Lib/Diseases/FabryDisease/Statements.lean BioLean/Lib/Diseases/FabryDisease/Chains.lean

## G3.15h: Fabry disease, genes and treatments

**Fabry disease's lowest share 0 to 17.9 percent; symptoms (12 of 67) now set it.** GLA joins (gene 0 to 1 of 1) and
all four drugs join (treatments 0 to 4 of 4). Steps stay 14 of 18. Registered as G3.15e, f (links file,
`JoinEntities.lean` with the four drugs, `FabryDisease.Joins` in `lakefile.toml` and `lean_models.json`; the joins test
covers Fabry). Skeleton and step links as PR 151's.

**The links** (`"need": 1`), all on step 1, alpha-galactosidase A deficiency (a local phenotype; DisMech grounds it by
alpha-galactosidase activity and glycolipid catabolic process). Each claim lowers the deficiency (`.neg (.phenotype
s_alphaGalactosidaseADeficiency)`), and each target text says "lowers".

| link | basis |
|---|---|
| GLA | `gene_steps.py links`: curated GO glycosylceramide and glycosphingolipid catabolic process (IDA, IMP); one `gene_link_steps.tsv` row reads step 1 as the `dysfunction` of glycolipid catabolism, so the sign flips to lowers |
| agalsidase alfa, agalsidase beta, pegunigalsidase alfa | recombinant alpha-galactosidase A (enzyme replacement) |
| migalastat | ChEMBL: GLA stabiliser (pharmacological chaperone of amenable variants) |

- *GLA's `basis` reads right*: the enzyme takes part in the catabolism whose failure step 1 is. Step 2 (Gb3
  accumulation, GO glycosphingolipid metabolic process) was the other candidate; the rule took step 1, the more specific
  term. The generated meaning was made specific: the enzyme hydrolyses Gb3; GLA loss lowers the activity or blocks Gb3
  breakdown; restoring GLA restores it; a variant or association alone is not the link.
- *Meanings after G3.15f.* Gaucher's enzyme replacement quotes described the product, not its activity (G3.15g). Here
  each enzyme replacement meaning accepts a quote that the drug replaces or restores alpha-galactosidase A activity, is
  taken up as active enzyme, **or lowers Gb3 or lyso-Gb3** (the enzyme's activity read out on its substrate), and turns
  down what the product is, renal or cardiac outcomes, dosing and antibodies. Migalastat's accepts its own mechanism
  (binds, stabilises or chaperones the enzyme; raises its activity or trafficking) or Gb3 lowered by it.

**Search (2026-12-13), pending route.** Haiku subagents wrote the queries, read the papers (12 a link; GLA its 2 GO
seeds and search hits) and checked. **Opus then rechecked every found quote** (32, for and against alike, not only
Haiku's 14 sound), as G3.13f; its marks win (`joins-opus/quotes.tsv`, `marks.tsv`). Two subagent answers were filed
under the wrong key and refused by `fill`; asked again.

| link | quotes found | Haiku sound | Opus sound | papers for | against |
|---|---|---|---|---|---|
| GLA | 10 | 1 | 5 | 4 (1 rejected by hand, below) | 0 |
| agalsidase alfa | 4 | 2 | 3 (1 against) | 2 | 0 (1 rejected by hand, below) |
| agalsidase beta | 6 | 3 | 2 | 2 | 0 |
| pegunigalsidase alfa | 3 | 1 | 1 | 1 | 0 |
| migalastat | 9 | 7 | 8 | 8 | 0 |

- **Gb3 clearance carried the enzyme replacements.** Every kept enzyme replacement quote is a Gb3 or lyso-Gb3 fall in
  patients ("treatment with agalsidase beta ... significantly reduces plasma globotriaosylceramide (Gb3) levels",
  42403387; "sustains GL-3 clearance in capillary endothelial cells", 17409312; lyso-Gb3 down 31 percent on switching to
  pegunigalsidase alfa, 42631801). Opus turned down the product statements, as in Gaucher: agalsidase beta "is intended
  to replace deficient endogenous α-galactosidase A" (21092187) and mannose-6-phosphate receptor uptake named without
  saying the enzyme arrives active (43163472). So G3.15g's second option (widen Gaucher's meaning to substrate read-outs,
  glucosylceramide or lyso-Gb1) is likely to work there too.
- **One rule for and against: a hand rejection** (`joins/rejected.tsv`). PMID 42620782 is one boy's course. Opus kept
  its quote against agalsidase alfa ("Despite continued agalsidase alfa therapy ... plasma Lyso-Gb3 remained elevated")
  but turned down its quote for agalsidase beta ("after switching to agalsidase beta ... plasma Lyso-Gb3 decreased") as a
  time order. Both are the same kind of statement about the same patient, so both are out. Cohort results with a test
  (migalastat: "GLA activity increased significantly after migalastat initiation (P = 0.03)", 42933686) are kept.
- **Migalastat's refutation was not sound.** Amenable variants that "failed to show a biochemical response" (33721270)
  names no activity or Gb3; the same bar a quote for must meet.
- **GLA rests partly on intro sentences.** Of its 4 papers, one is the 1996 cell-free liposome assay (degradation of
  Gb3 "dependent on the presence of ... alpha-galactosidase", 8804427), one a knockout mouse statement in the
  introduction of a clinical cohort paper (43005614), one prime-edited cardiomyocytes regaining activity and losing Gb3
  (43061294); 42824490 is a textbook opening sentence.
- **PR 153 review (CodeRabbit).** Three study types corrected in `joins/marks.tsv`, so the Lean evidence kind and its
  weight follow the paper: migalastat's quotes from two reviews (30875019 "Migalastat: A Review in Fabry Disease",
  33721270 "Fabry Disease: The Current Treatment Landscape") were Haiku's `cell` and are now `review`, as the Opus
  recheck said (the `apply_recheck` gap under Bugs to fix); the liposome assay (8804427) was `other`, which renders as
  `.review`, and is now `cell` (in vitro). GLA's fifth paper (43089385, "These variants may disrupt the catalytic
  center ... leading to reduced α-Gal A activity") is rejected by hand: the quote never names GLA, and it is hedged.
  43005614 stays `animal`: it is a cohort study, not a review, and the quote reports knockout mice.
- **Cautions.** No person has checked the marks. Pegunigalsidase alfa has 1 paper (a review citing BRIDGE). Chains do
  not change (`skeleton_chains.py` rerun, same file).

Rerun (cached, so free), `S=fabry_disease`, `M=FabryDisease`:

    L=data/evidence/${S}_join_links.json; D=data/evidence/$S/joins
    uv run python scripts/evidence/link_evidence.py run --links $L --out $D --searcher-model haiku \
        --checker-model haiku --max-papers 12 --link-workers 2 --rejected $D/rejected.tsv --pending FILE
    awk -F'\t' 'NR==1 || $9!="not found"' $D/marks.tsv > $D-opus/quotes.tsv
    uv run python scripts/evidence/link_evidence.py check --links $L --quotes $D-opus/quotes.tsv --out $D-opus \
        --checker-model opus --pending FILE
    uv run python scripts/evidence/link_evidence.py review --links $L --out $D --recheck $D-opus \
        --rejected $D/rejected.tsv --lean BioLean/Lib/Diseases/$M/JoinStatements.lean
    uv run python scripts/diseases/render_joins.py $L BioLean/Lib/Diseases/$M/JoinStatements.lean \
        BioLean/Lib/Diseases/$M/Joins.lean
    uv run python scripts/coverage/g3.py --disease $S
## G3.15b: alpha-mannosidosis, signed and searched

**Steps 0 to 5 of 5 (100 percent), symptoms 0 to 16 of 92 (17.4 percent). Gene (MAN2B1, 0 of 1) and treatment
(velmanase alfa, 0 of 1) stay 0, so the lowest share stays 0.** Fifth of the 8 G3.15 skeletons searched.

**Before the search.**

- *Signs.* All 77 links read right. The storage step is GO's glycoprotein catabolic process (DECREASED), so its 16
  symptom links read "glycoprotein catabolic process lowers ..."; the immune step is GO's innate immune response
  (DECREASED), so storage to immune deficiency reads "raises innate immune response" (two flips) and its 9 infection
  links read "lowers". Both biomarkers already read their change: "Reduced acid alpha-mannosidase activity" (the
  deficiency raises it) and "Increased urinary mannose-rich oligosaccharides" (catabolism lowers it). Both GO terms are
  the right term for their step (the Fabry check, PR 151); the other three steps are local.
- *Compound and grouping steps.* Three of the five steps are DisMech groupings of the disease's features:
  "Neurodevelopmental and motor impairment" (17 links), "Immune deficiency and recurrent infections" (9) and "Skeletal
  and craniofacial storage manifestations" (31). Their meanings let either part name the step, and add two rules: a
  list of the disease's features ("characterised by A, B and C") does not say one causes another, and the same words
  may not name both ends. For the immune step's infection targets the cause must be named as immune deficiency or a
  named immune defect, not as "recurrent infections". Every symptom meaning carries D5's line; DisMech's "infantile
  form" and "adult form" tags need not be in the quote (same HPO term). All 77 meanings were written
  before the search.

**Search.** Pending route, subagents only: Opus queries and extraction (batches of 3 calls), Haiku checker (batches of
8), then **Opus rechecked every found quote**, not only the Haiku-sound ones. `"need": 1`; 11 of 77 links have a
DisMech seed. 24 papers a link (1,830 paper reads), 110 quotes from 60 papers, all found word for word (90 in full
text). Six rounds of answers; Europe PMC was slow (three other searches running) and one run died on a dropped
connection, resumed from the HTTP cache.

| | quotes sound | links with a sound quote |
|---|---|---|
| Haiku | 24 of 110 | 17 of 77 |
| Opus recheck of all 110 | 43 (all supporting) | 23 of 77 |
| after the lead's reread | 42 | 23 of 77 |

Opus kept 22 of Haiku's 24 and turned 21 of Haiku's turn-downs into sound quotes (13 Haiku had marked "supports, not
sound", 8 "irrelevant"). No quote refutes a link. The lead read all 43 and turned down one (`rejected.tsv`): PMID
39381850 calls the proneness to infections "this immunodeficiency", which equates the two rather than saying one
causes the other.

- **Joined (16 checklist symptoms):** oligosacchariduria (storage; an alpha-mannosidosis paper and a beta-mannosidosis
  one); ataxia ("ataxia due to cerebral atrophy and cerebral demyelination", the DisMech seed review), atypical
  behaviour, global developmental delay, hypotonia (neurological step); recurrent infections, immunodeficiency,
  pneumonia (immune step); dysostosis multiplex, hip dysplasia, scoliosis, skeletal dysplasia, kyphosis, craniofacial
  hyperostosis, macroglossia, open bite (skeletal step). Also joined but not on the checklist: macrocephaly, avascular
  necrosis, dental malocclusion, recurrent respiratory infections. Root links: MAN2B1 deficiency to storage (seed,
  PMID 36849760) and to reduced acid alpha-mannosidase activity (2 papers).
- **The groupings stand apart from the root.** Storage to each of the three grouping steps has no sound quote (5, 2
  and 0 quotes), so `skeleton_chains.py` derives 21 chains but only oligosacchariduria's runs from the root; the other
  20 are one-link chains from a grouping step. The three steps count as steps covered because a link from them is
  stated. The nearest miss is the seed review's "Oligomannosides with five and six mannose residues bind to
  interleukin-2 (IL-2) receptors ... It can therefore be speculated that blockage of this receptor is the mechanism
  causing the immune deficiency" (PMID 18651971): Opus turned it down because it names the oligomannosides, not their
  storage, and the cause is only speculated.
- **Most symptom joins rest on other diseases.** 10 of the 42 kept quotes are about alpha-mannosidosis; the rest state
  the step in general or for another disease (mucopolysaccharidoses for most skeletal links, Gaucher for avascular
  necrosis, Paget's and craniometaphyseal dysplasia for hyperostosis, SCID, CVID and inborn errors of immunity for
  infections, GM2 gangliosidosis and MPS IIIA for the neurological links). 12 of the 16 joined symptoms have no
  alpha-mannosidosis quote; only ataxia, recurrent infections, immunodeficiency and oligosacchariduria do. The
  meanings allow "in general", as for the earlier diseases.
- **Hedged quotes.** 7 of the 42 hedge ("may", "can", "thought to", "possibility"); no link rests on hedged quotes
  alone.
- **Not reached:** hearing impairment (0 quotes on storage to hearing), the eye signs (cataract, corneal opacity,
  strabismus, refraction errors), hepatosplenomegaly, coarse facial features (1 quote, not sound), intellectual
  disability (1), and 22 more skeletal and craniofacial signs.
- **One inconsistency, left as Opus marked it.** The beta-mannosidosis sentence "Oligosacchariduria ... results from
  the accumulation of oligosaccharides" (PMID 41235131) is sound on the oligosacchariduria link and not sound on the
  urinary-oligosaccharide biomarker link (Opus: not alpha-mannosidosis). The biomarker is not on the checklist, so no
  measure changes; there is no accept file to overrule a recheck.
- **Cautions.** 21 of the 42 kept quotes are from reviews, 17 human, 4 animal. No person has checked the marks.
- **Gene and treatment need join links** (G3.15e's route, PR 143). G3.17 placed MAN2B1 on steps 1 and 2 by curated
  GO (IC, IDA); velmanase alfa's ChEMBL mechanism is "high mannose oligosaccharides hydrolytic enzyme".

    uv run python scripts/evidence/link_evidence.py run --links data/evidence/alpha_mannosidosis_links.json \
        --out data/evidence/alpha_mannosidosis/links --searcher-model opus --checker-model haiku \
        --rejected data/evidence/alpha_mannosidosis/rejected.tsv --link-workers 2 --pending FILE
    # all-quotes.tsv = links/marks.tsv as the search wrote it (every quote, not only Haiku-sound ones)
    uv run python scripts/evidence/link_evidence.py check --links data/evidence/alpha_mannosidosis_links.json \
        --quotes data/evidence/alpha_mannosidosis/all-quotes.tsv --out data/evidence/alpha_mannosidosis/opus \
        --checker-model opus --pending FILE
    uv run python scripts/evidence/link_evidence.py review --links data/evidence/alpha_mannosidosis_links.json \
        --out data/evidence/alpha_mannosidosis/links --recheck data/evidence/alpha_mannosidosis/opus \
        --rejected data/evidence/alpha_mannosidosis/rejected.tsv \
        --lean BioLean/Lib/Diseases/AlphaMannosidosis/Statements.lean
    uv run python scripts/diseases/skeleton_chains.py data/evidence/alpha_mannosidosis_links.json \
        BioLean/Lib/Diseases/AlphaMannosidosis/Statements.lean BioLean/Lib/Diseases/AlphaMannosidosis/Chains.lean

## G3.15i: alpha-mannosidosis, gene and treatment

**Alpha-mannosidosis's lowest share 0 to 17.4 percent; symptoms (16 of 92) now set it.** MAN2B1 joins (gene 0 to 1 of
1) and velmanase alfa joins (treatment 0 to 1 of 1). Steps stay 5 of 5. Registered as G3.15e (links file,
`JoinEntities.lean` with the drug, `AlphaMannosidosis.Joins` in `lakefile.toml` and `lean_models.json`; the joins test
now covers alpha-mannosidosis). Built on PR 152's branch, which was not yet on main when this started.

**The links** (`"need": 1`):

| link | step | claim | basis |
|---|---|---|---|
| MAN2B1 | 2, mannose-rich oligosaccharide lysosomal storage (GO:0006516, glycoprotein catabolic process) | raises | `gene_steps.py links`: curated GO glycoprotein catabolic process (IC, IDA), sign from GO |
| velmanase alfa | 1, MAN2B1 lysosomal alpha-mannosidase deficiency | lowers | ChEMBL: high-mannose oligosaccharide hydrolytic enzyme (recombinant lysosomal alpha-mannosidase) |

- *MAN2B1's step.* The `basis` reads right: the enzyme takes part in glycoprotein breakdown, and step 2's Lean entity
  is that GO process, so no `gene_link_steps.tsv` row was needed. Step 1 (the deficiency) is a local phenotype; the
  rule prefers the process step. The generated meaning was made specific (cleaving alpha-mannosidic linkages of
  N-glycans or mannose-rich oligosaccharides in lysosomal breakdown; loss makes them accumulate; a variant, the
  structure or the diagnostic assay alone is not the link).
- *Velmanase alfa's step.* The drug is the missing enzyme, so it sits on the step that names the enzyme's deficiency
  (its annotation is alpha-mannosidase activity, DECREASED), as `.neg (.phenotype s_man2b1...)`. Following G3.15g's
  finding (PR 146: enzyme replacement quotes describe the product, not what it does), the meaning accepts a quote
  that the drug replaces or restores alpha-mannosidase activity, is taken up into cells or lysosomes as active
  enzyme, or lowers stored or excreted mannose-rich oligosaccharides; a product description or a clinical outcome
  alone (walking test, IgG, lung function) is not the link.

**Search (2026-12-13), pending route.** Haiku queries, extraction and checker (subagents), 12 papers a link (MAN2B1
read only its 2 GO seed papers). **Opus rechecked every found quote**, not only Haiku's sound ones (as PR 152), with one
rule for and against. No quote refutes either link.

| link | papers read | quotes | Haiku sound | Opus kept |
|---|---|---|---|---|
| velmanase alfa | 12 | 5 | 4 | 3 papers |
| MAN2B1 | 2 (GO seed papers) | 3 | 1 | 2 papers |

- **Velmanase alfa, kept:** a review ("reaches lysosomes through mannose-6-phosphate receptors and breaks down
  accumulated mannose-rich oligosaccharides", PMID 42482083), a case report (ERT with recombinant alpha-mannosidase
  gives "reduced serum oligosaccharide levels", PMID 42553539) and a mouse study (rhLAMAN given intravenously,
  "immunohistochemistry revealed lysosomal delivery of the injected enzyme", PMID 18713755). Opus turned down a Haiku
  pass from a mouse study ("human LAMAN ... sufficient to clear liver, kidney and heart from neutral oligosaccharides",
  PMID 15269179: the quote names neither the recombinant drug nor mannose-rich oligosaccharides) and agreed with
  Haiku's turn-down of "neuropathology ... can be efficiently treated" (an outcome only).
- **MAN2B1, kept:** "This enzyme is required for the degradation of N-linked carbohydrates during glycoprotein
  catabolism" (PMID 8910458) and "LysMan cleaved all of the alpha-linked mannose residues from high mannose
  oligosaccharides except the core alpha1-6mannose residue" (PMID 16115860, a Haiku turn-down Opus passed). Opus
  turned down the cDNA expression sentence of PMID 8910458 (it names the enzyme only in the sentence before).
- **The ERT meaning worked where Gaucher's did not:** the enzyme-replacement quotes that passed state uptake,
  lysosomal delivery or oligosaccharide clearance, the three things the meaning lists.
- **Cautions.** The two human velmanase papers are dated 2026, one a single case report; the third is a mouse study.
  No person has checked the marks. Chains do not change (`skeleton_chains.py` rerun, same file); 20 of 21 chains
  still start at a grouping step (G3.15j).

Rerun (cached, so free), `S=alpha_mannosidosis`, `M=AlphaMannosidosis`:

    L=data/evidence/${S}_join_links.json; D=data/evidence/$S/joins
    uv run python scripts/evidence/link_evidence.py run --links $L --out $D --searcher-model haiku \
        --checker-model haiku --max-papers 12 --link-workers 2 --rejected $D/rejected.tsv --pending FILE
    # $D-opus/all-quotes.tsv = $D/marks.tsv as the search wrote it (every quote)
    uv run python scripts/evidence/link_evidence.py check --links $L --quotes $D-opus/all-quotes.tsv --out $D-opus \
        --checker-model opus --pending FILE
    uv run python scripts/evidence/link_evidence.py review --links $L --out $D --recheck $D-opus \
        --rejected $D/rejected.tsv --lean BioLean/Lib/Diseases/$M/JoinStatements.lean
    uv run python scripts/diseases/render_joins.py $L BioLean/Lib/Diseases/$M/JoinStatements.lean \
        BioLean/Lib/Diseases/$M/Joins.lean
    uv run python scripts/coverage/g3.py --disease $S
## G3.15b: achondroplasia, signed and searched, with FGFR3 and vosoritide

**Achondroplasia's lowest share 0 to 12.7 percent, now set by symptoms (8 of 63).** Gene 1 of 1 (FGFR3), treatment 1
of 1 (vosoritide), steps 0 to 5 of 11. Sixth of the 8 G3.15 skeletons searched (after Friedreich ataxia, PR 122,
adrenoleukodystrophy, PR 132, Gaucher disease, PR 139, Fabry disease, PR 151, and alpha-mannosidosis, PR 152); the gene
and drug joins (G3.15e's route) are in the same PR.

**Before the search.**

- *Signs.* All 38 links read "raises" and all read right. Every step is a local entity named for the bad state
  ("reduced longitudinal growth", "spinal-canal constraint"), so no step flips and no link ends at a biomarker.
- *Compound names.* Six steps are pairs or carry a rider: the G380R gain-of-function "with impaired receptor
  down-regulation", "primary cilium shortening and disrupted ciliary signaling", "impaired endochondral ossification
  and chondrodysplasia", "cranial-base and vertebral synchondrosis dysplasia", "craniofacial and upper-airway
  restriction", "congenital spinal-canal constraint with superimposed degeneration". Their meanings let a quote name
  either part, and list the parts in plain words.
- *Meanings.* All 38 written by hand before the search (each step in plain words); every symptom link says the quote
  must name the symptom itself (D5).

**Search.** Pending route, subagents only: Opus queries and extraction (batches of 3 calls), Haiku checker (batches of
8), Opus recheck of every Haiku-sound quote (batches of 3). `"need": 1`; 28 of 38 links have a DisMech seed. 749
papers read, 146 quotes (70 papers; 119 from full text), all found word for word. Six rounds of answers; Europe PMC
was slow (three agents searching at once), so a round took 10 to 30 minutes.

| | quotes | links with a sound quote |
|---|---|---|
| Haiku sound | 50 of 146 | 21 of 38 |
| Opus kept, less 1 hand rejection | 37 of 50 (all supporting) | 17 of 38 |

- **Joined, on chains to a checklist symptom:** cranial-base synchondrosis dysplasia to foramen magnum stenosis (3
  papers), central sleep apnoea and craniofacial and upper-airway restriction (1 each); that
  restriction to midface retrusion, obstructive sleep apnoea, middle ear dysfunction (3) and otitis media with
  effusion; jugular-foramen venous outflow to hydrocephalus; impaired endochondral ossification to bowing of the legs
  and to the congenital spinal-canal constraint, which raises spinal canal stenosis (8 papers). 8 checklist symptoms.
- **The trunk is joined but does not reach a symptom.** G380R to prolonged FGFR3 signalling (7 papers), prolonged
  signalling to chondrocyte dysregulation and to cilium shortening (1 each), endochondral ossification to reduced
  longitudinal growth (1). The chain breaks at chondrocyte dysregulation to impaired endochondral ossification (1
  quote, turned down by Opus: it names "longitudinal bone growth retardation", not ossification) and at endochondral
  ossification to cranial-base synchondrosis dysplasia (10 quotes, 0 sound: the quotes give both as side-by-side
  results of FGFR3 activation, or name chondrocyte proliferation as the cause). So steps 1 to 4 and 6 are not on a
  chain from a cause to a symptom.
- **No sound quote on any growth-to-symptom link:** disproportionate short stature (5 quotes), rhizomelia (4), limb
  undergrowth (4), brachydactyly, trident hand, delayed gross motor development, short phalanges. Opus turned down the
  near misses because they name "defective endochondral ossification" or "rhizomelic shortening" as the cause, not
  reduced bone elongation: papers state these as features of the disease or of impaired ossification, which is one
  step upstream. Elbow links (contracture, radial head, limited extension) and thoracic hypoplasia: 0 to 2 quotes.
- **Opus turned down 12** (all applied through `--recheck`). One hand rejection in review (CodeRabbit, PR 155):
  synchondrosis dysplasia to cervical myelopathy rested on "FMS can cause spinal cord compression", and compression is
  not myelopathy (a related sign, D5); the meaning's "(cervicomedullary cord compression)" gloss is now "(spinal cord
  dysfunction, not compression alone)". Cervical myelopathy is not on the checklist, so no share moves. Most name the
  right end at the wrong step: chondrocyte proliferation and differentiation where the link starts at impaired
  ossification (4), impaired ossification where it starts at reduced growth (2); one names G380R without chondrocytes;
  two on spinal stenosis describe the narrow canal without saying it causes stenosis, or name degenerative stenosis in
  general.
- **Step 11, CNP-NPR2 counter-regulation, has no DisMech link**, so no chain can cover it; the best the skeleton allows
  is 10 of 11 steps.

**Joins** (`data/evidence/achondroplasia_join_links.json`, `"need": 1`; registered as G3.15e):

| link | step | claim | basis |
|---|---|---|---|
| FGFR3 | 2, prolonged FGFR3 signalling in growth-plate chondrocytes | raises | `gene_steps.py links`: curated GO MAPK cascade, JAK-STAT, positive regulation of ERK1/2 (IMP, TAS); one `gene_link_steps.tsv` row reads step 2 as `normal` |
| vosoritide | 11, CNP-NPR2 counter-regulation of FGFR3-MAPK signalling | raises | ChEMBL: NPR2 (NPR-B) binding agent; a CNP analogue, so its own mechanism is the step |

- Haiku search and check at 12 papers (FGFR3 reads only its GO seed paper), Opus rechecked and kept all 5 Haiku-sound
  quotes. Vosoritide 4 papers (binds NPR-B, inhibits FGFR3-driven MAPK); FGFR3 1 paper (an activated FGFR3 construct
  raises MAPK, STAT1 and STAT3 phosphorylation, PMID 11294897, in vitro).
- *Cautions.* 3 of vosoritide's 4 papers are dated 2026, 3 are reviews; FGFR3 rests on one cell-line paper. Most kept
  skeleton quotes are from reviews. No person has checked the marks.

    uv run python scripts/evidence/link_evidence.py run --links data/evidence/achondroplasia_links.json \
        --out data/evidence/achondroplasia/links --searcher-model opus --checker-model haiku \
        --rejected data/evidence/achondroplasia/rejected.tsv --link-workers 2 --pending FILE
    # answer FILE's calls (split, answer, fill) and rerun until 0 pending, before the next command
    # sound.tsv = the rows of links/marks.tsv with sound = yes (before the recheck)
    uv run python scripts/evidence/link_evidence.py check --links data/evidence/achondroplasia_links.json \
        --quotes data/evidence/achondroplasia/sound.tsv --out data/evidence/achondroplasia/opus \
        --checker-model opus --pending FILE
    uv run python scripts/evidence/link_evidence.py review --links data/evidence/achondroplasia_links.json \
        --out data/evidence/achondroplasia/links --recheck data/evidence/achondroplasia/opus \
        --rejected data/evidence/achondroplasia/rejected.tsv --lean BioLean/Lib/Diseases/Achondroplasia/Statements.lean
    uv run python scripts/diseases/skeleton_chains.py data/evidence/achondroplasia_links.json \
        BioLean/Lib/Diseases/Achondroplasia/Statements.lean BioLean/Lib/Diseases/Achondroplasia/Chains.lean
    # joins: as G3.15e with S=achondroplasia, M=Achondroplasia

## G3.15m: achondroplasia, the growth trunk and the Haiku turn-downs

**Achondroplasia's lowest share 12.7 to 22.2 percent (symptoms 8 to 14 of 63); steps 5 to 9 of 11.** Gene 1 of 1 and
treatment 1 of 1 as before.

- **Opus rechecked all 146 found quotes**, not only the 50 Haiku-sound ones (the alpha-mannosidosis rule): 97 new Opus
  calls, in the same `opus` folder, so the 50 cached verdicts stand. Opus calls 65 sound: 37 of the 50 Haiku-sound and
  **28 of the 96 Haiku turn-downs**. Haiku is too strict here as it was too loose elsewhere; a Haiku "no" is not a
  verdict. The turn-downs alone join conductive hearing loss and depressed nasal bridge, and put a sound quote on
  impaired ossification to synchondrosis dysplasia, to reduced growth, and on cilium shortening to chondrocyte
  dysregulation.
- **One hand rejection** (`rejected.tsv`): reduced growth to disproportionate short stature, PMID 27355317, defines
  mesomelic short stature (forearm and lower-leg shortening), a different form, and states no cause. PMID 42028063
  still carries the link; short stature is not on the checklist, so no share moves.
- **The trunk joins.** Chondrocyte dysregulation to impaired endochondral ossification had 1 quote (not sound). Rerun
  with an Opus extractor and checker (`run --keep-earlier`, 26 papers): 4 papers sound, among them PMID 42650460
  ("suppressing chondrocyte proliferation and hypertrophic differentiation and thereby impairing endochondral
  ossification") and PMID 42098082 (Ptpn11-deficient chondrocytes, mouse). So FGFR3 G380R now chains through
  signalling, chondrocyte dysregulation and ossification to every symptom below it: steps 1 to 4 join. Step 6
  (reduced longitudinal growth) still has no chain to a checklist symptom; its only sound symptom link ends at short
  stature, which the checklist lacks.
- **Four hand links** from impaired endochondral ossification straight to a symptom, as G3.16e's pontine link: papers
  name impaired ossification as the cause, one step above DisMech's reduced longitudinal growth. Marked `"hand": true`
  in the links file; `skeleton_links.py` now keeps such links on a rerun. Seeds are the papers whose quotes Opus had
  turned down on the growth links; each kept quote names the symptom itself (D5):

| hand link | papers | kept quote (D5: names the symptom) |
|---|---|---|
| to rhizomelia | 2 | "rhizomelic limb shortening ... This disproportion reflects impaired endochondral ossification" (42651392); "disruption of endochondral ossification results in ... rhizomelic limb shortening" (42028063) |
| to limb undergrowth | 3 | the same two, and "limb shortening ... all attributable to defective endochondral ossification" (42232456) |
| to trident hand | 1 | "trident hand, all attributable to defective endochondral ossification" (42232456) |
| to brachydactyly | 1 | "Genetic mutations underlie brachydactyly, with distinct phenotypes arising from disruptions in endochondral bone formation or skeletal patterning" (41036481) |

- *Cautions.* All four rest on reviews; 42232456 also blames macrocephaly on defective ossification, so it lists
  features rather than tracing each. The brachydactyly quote is about brachydactyly in general and hedges ("or
  skeletal patterning"). The short phalanx symptoms are not joined (no quote names them with a cause).
- **Bug fixed** (`link_evidence.py`): with `--keep-earlier`, earlier quotes from a seed paper were checked before that
  paper's full text was loaded, so full-text quotes read "not found" and a settled link searched again. Seed full
  text now loads first (test `test_kept_full_text_seed_quote_still_settles_a_link`).
- **Left:** 49 symptoms. 14 are in the model but not joined (macrocephaly, frontal and parietal bossing, thoracolumbar
  kyphosis, lumbar hyperlordosis, cervical spinal canal stenosis, limited elbow extension, thoracic hypoplasia, short
  phalanges, joint hypermobility, floppy infant, anteverted nares); 35 have no link.

    uv run python scripts/evidence/link_evidence.py check --links data/evidence/achondroplasia_links.json \
        --quotes data/evidence/achondroplasia/links/marks.tsv --out data/evidence/achondroplasia/opus \
        --checker-model opus --pending FILE
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/achondroplasia_links.json \
        --ids growthPlateChondrocyteDysregulation__impairedEndochondralOssificationAndChondrodysplasia,<the 4 hand ids> \
        --out data/evidence/achondroplasia/links --searcher-model opus --checker-model opus --keep-earlier \
        --rejected data/evidence/achondroplasia/rejected.tsv --recheck data/evidence/achondroplasia/opus \
        --link-workers 2 --pending FILE --lean BioLean/Lib/Diseases/Achondroplasia/Statements.lean
    # then review --recheck and skeleton_chains.py as in G3.15b

## G3.15c: the symptoms the 8 skeletons lack, placed by import (Fabry disease first)

**Fabry disease symptoms 12 to 16 of 67 (17.9 to 23.9 percent), which is its lowest share.** No query was written
and no new paper searched: the 4 new symptoms come from 39 papers the earlier Fabry search had already quoted.

**The question (rule 4).** A symptom counts only on a chain that ends at it, so it first needs a link from a step.
DisMech names 200 of the 656 checklist symptoms of the 8 small diseases; the other 456 have no link and no search can
join them. Can an import write those links? `scripts/diseases/symptom_placement.py measure`
(`data/diseases/joins/symptom_placement.tsv`, one row per missing term):

| disease | checklist | in the model | missing | placed by HPO is_a | placed by anatomy | either | neither | missing terms with an HPO-cited paper (distinct papers) |
|---|---|---|---|---|---|---|---|---|
| Gaucher disease | 147 | 20 | 127 | 14 | 4 | 17 | 110 | 21 (9) |
| Fabry disease | 67 | 19 | 48 | 10 | 13 | 20 | 28 | 5 (4) |
| alpha-mannosidosis | 92 | 54 | 38 | 14 | 10 | 16 | 22 | 4 (2) |
| achondroplasia | 63 | 28 | 35 | 9 | 0 | 9 | 26 | 16 (2) |
| Rett syndrome | 46 | 13 | 33 | 9 | 0 | 9 | 24 | 8 (4) |
| adrenoleukodystrophy | 92 | 10 | 82 | 10 | 3 | 11 | 71 | 4 (1) |
| cystinosis | 92 | 44 | 48 | 21 | 9 | 24 | 24 | 25 (15) |
| Friedreich ataxia | 57 | 12 | 45 | 11 | 5 | 14 | 31 | 2 (1) |
| all 8 | 656 | 200 | 456 | 98 | 44 | 120 | 336 | 85 (38) |

- **HPO is_a (98 terms).** The missing term has a parent or a child that a skeleton step already links to: "Nausea"
  and "Vomiting" under the step DisMech gives "Nausea and vomiting"; "Renal insufficiency" under the three steps that
  lead to "Chronic kidney disease". The step is the relative's step.
- **Anatomy (44 terms, 22 of them not placed by is_a).** HPO defines the term (or its nearest defined ancestor) on an
  UBERON structure, the pattern uPheno shares across species, and that structure is_a or part_of a step's DisMech
  `locations` term: "Hematuria" (kidney) under the renal storage step, "Hyperkeratosis" (epidermis) under the
  cutaneous one. It only works where steps carry a location: 10 of Fabry's 18 steps do, 6 of Gaucher's 21, none of
  achondroplasia's 11.
- **HPO's cited papers are too few to carry a search.** 85 of the 456 missing terms cite a PubMed id, but only 38
  distinct papers stand behind them, and 5 of the 8 diseases have 1 to 4 papers; the rest of HPO's references are
  Orphanet and OMIM records. G3.13 already found that such papers list a disease's features and do not say what
  causes them (0 of 25 Parkinson's links settled). They are kept as seed papers, since reading them is free.
- **MONDO holds no symptom.** Each disease's entry gives its gene and the molecular function it disrupts (the root
  step, already in the skeleton) and nothing between a step and a phenotype.
- **336 terms (74 percent) have no import route.** For Fabry these are signs outside any step's organ ("Diarrhea",
  "Fatigue", "Anemia", "Short stature", "Cognitive impairment") or organ signs whose step has no location term
  ("Myocardial infarction", "Atrioventricular block"). They still need a hand-written step, or a decision on whether
  the root step may carry them (TODO, Blocked on Dan).

**What is sound under the rules.** An import may say *where* a symptom hangs; it may not say that it is *true*. D5
forbids inheriting a symptom link's evidence along is_a, in either direction, and nothing here does that: a placed
link is a new claim (step raises this very term) with no evidence, and it counts only when a quote names the step
and the symptom itself. So is_a and anatomy are sound as routes to *candidate links*, and unsound as joins. The
placement also names its source in the links file (`placed_by`), so a reader can see which links a person chose and
which an ontology did.

**Seed papers without a search.** A placed link's seeds are HPO's cited papers, then up to 6 of the papers the
disease's earlier searches quoted (any mark) whose title, abstract or open full text names the symptom by its HPO
label or an exact synonym, those quoted for the placing step's own links first. `link_evidence.py` reads seeds before
it searches; `--max-papers 0` (new) stops there, so a link costs one extraction call and no query. Its `meaning` words
the step as the earlier search's hand-written meanings did (a step named for two parts is named by either), then
D5's line.

**Fabry disease, the first run** (most to gain: 20 of its 48 missing symptoms placed, 30 points of share).
`symptom_placement.py links fabry_disease` wrote 30 links for the 20 symptoms (a symptom gets one link per placing
step); 21 links, for 14 symptoms, had a seed paper (39 distinct papers; 4 of them HPO's). One meaning edited by hand:
myocardial remodeling to ventricular septal hypertrophy must name its first end apart from the septal hypertrophy.
Pending route, subagents only, three rounds: 24 Opus extraction calls, 22 Haiku checks, then an Opus recheck of all
22 quotes (every quote was found word for word).

| | quotes | links with a sound quote |
|---|---|---|
| Haiku sound | 1 of 22 | 1 of 21 |
| Opus sound | 7 of 22 | 7 of 21 |
| kept after the lead's D5 audit | 5 | 5 (4 symptoms) |

- **Joined (4):** renal insufficiency, twice: podocyte injury as a mechanism of progression to kidney failure, and
  autophagy defects promoting "progressive renal dysfunction" (both PMID 42415779, a 2026 review); nausea and
  vomiting, each on "recurrent nausea and vomiting ... are thought to arise from a combination of autonomic
  neuropathy ..." (PMID 43005614), the sentence that joined abdominal pain in G3.15b; paresthesia, on "small-fiber
  neuropathy, which presents as pain, paresthesia, ..." (42415779). All four chains run back to alpha-galactosidase A
  deficiency except autophagy to renal insufficiency, which stands alone.
- **Turned down by hand (2), both D5** (`symptoms-rejected.tsv`): "Angiokeratomas are elicited by accumulation of
  undegraded glycosphingolipids" names the parent, not angiokeratoma corporis diffusum; "renal involvement results
  from progressive glycolipid deposition in podocytes ... causing proteinuria, chronic kidney disease" names renal
  involvement and a narrower term, not nephropathy. **Beside the share, by inheritance: 1** (angiokeratoma corporis
  diffusum, through angiokeratoma's own quote).
- **Haiku alone would have found 1 of the 5.** It turned down hedged causes ("thought to arise from"), "presents as"
  and "kidney failure" for renal insufficiency (HPO lists "Renal failure" as an exact synonym). An Opus read of
  every quote is needed here, as in PR 152.
- **No sound quote (16 of the 21 links read):** 6 had quotes: nephropathy (5), chronic pain (3: "associated with",
  "linked to"), hyperkeratosis, mitral regurgitation and fibrosis to renal insufficiency (features listed side by
  side, or a time order), and angiokeratoma corporis diffusum (turned down by hand). 10 had seed papers and no quote
  at all.
- **Cautions.** The 5 kept quotes come from 2 papers, both dated 2026. Two hedge ("thought to arise from"). "Presents
  as" is the weakest causal wording kept. "Progressive renal dysfunction" stands for renal insufficiency by HPO's
  definition of the term (reduced performance of the kidneys), not by its name. PMID 43005614 is rendered as a human
  study, as in G3.15b, though the sentence is its background. No person has checked the marks.
- **Found on the way.** G3.15b marked the same sentence unsound for DisMech's own "Nausea and vomiting" link
  (`...__nauseaAndVomiting-02`), which the quote names word for word; it was never rechecked by Opus (TODO G3.15r).

**What the route is worth.** 4 symptoms for 68 model calls and no search, against 12 symptoms for the 52-link full
search of G3.15b. Its ceiling is low: 16 placed symptoms stay unjoined (6 with no paper naming them among the earlier
ones), and they need the ordinary search on their placed links. 21 of Fabry's 28 unplaced symptoms are also named in
an earlier quoted paper, so the papers are not what is missing for them: a step is.

    uv run python scripts/diseases/symptom_placement.py measure
    uv run python scripts/diseases/symptom_placement.py links fabry_disease   # then read every meaning
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/fabry_disease_symptom_links.json \
        --out data/evidence/fabry_disease/symptoms --searcher-model opus --checker-model haiku --max-papers 0 \
        --lean BioLean/Lib/Diseases/FabryDisease/SymptomStatements.lean --pending FILE
    uv run python scripts/evidence/link_evidence.py check --links data/evidence/fabry_disease_symptom_links.json \
        --quotes data/evidence/fabry_disease/symptoms/marks.tsv --out data/evidence/fabry_disease/symptoms-opus \
        --checker-model opus --pending FILE
    uv run python scripts/evidence/link_evidence.py review --links data/evidence/fabry_disease_symptom_links.json \
        --out data/evidence/fabry_disease/symptoms --recheck data/evidence/fabry_disease/symptoms-opus \
        --rejected data/evidence/fabry_disease/symptoms-rejected.tsv \
        --lean BioLean/Lib/Diseases/FabryDisease/SymptomStatements.lean
    uv run python scripts/diseases/skeleton_chains.py data/evidence/fabry_disease_links.json \
        BioLean/Lib/Diseases/FabryDisease/Statements.lean BioLean/Lib/Diseases/FabryDisease/Chains.lean \
        data/evidence/fabry_disease_symptom_links.json BioLean/Lib/Diseases/FabryDisease/SymptomStatements.lean

## G3.15p: alpha-mannosidosis, placed symptoms read from earlier papers

**Alpha-mannosidosis symptoms 16 to 18 of 92 (17.4 to 19.6 percent), which is its lowest share.** The G3.15c route
on the second disease: no query, no new paper.

`symptom_placement.py links alpha_mannosidosis` wrote 16 links for 16 symptoms (one placing step each); 10 links had
a seed paper (23 distinct papers, from the 64 the earlier search had quoted). Meanings edited by hand: the 9 links
from "Skeletal and craniofacial storage manifestations" now read "lead to"; "MAN2B1 deficiency leads to decreased
circulating alpha-mannosidase activity" named one thing twice, so it now says the first end is the genetic or
lysosomal defect and the second the low activity a blood test measures (no seed paper, so not read). Pending route,
subagents only: 10 Opus extraction calls, 8 Haiku checks, then an Opus recheck of all 8 quotes.

| | quotes | links with a sound quote |
|---|---|---|
| Haiku sound | 2 of 8 | 1 of 10 |
| Opus sound | 5 of 8 | 2 of 10 |
| kept after the lead's D5 audit | 5 | 2 (2 symptoms) |

- **Joined (2):** frontal bossing, from the skull's sutures closing late or not at all (PMID 42382681, pycnodysostosis)
  and from achondroplasia's "disproportionate neurocranium ... giving rise to ... frontal bossing" (43082607);
  thoracolumbar kyphosis, from "defective growth of the anterosuperior vertebral bodies" (40989062, MPS I) and from
  "vertebral body hypoplasia, wedging, and anterolisthesis" and storage "within bones, joints ... and growth plates"
  (42997816, a mucopolysaccharidosis review). Both chains start at the skeletal grouping step (`lit`), as all of
  this disease's skeletal chains do (G3.15j).
- **Lead's D5 audit: none turned down.** All 5 Opus-sound quotes name the symptom itself, not kyphosis or a skull
  shape in general. `symptoms-rejected.tsv` is empty.
- **Haiku alone would have found 1 of the 2 symptoms** (thoracolumbar kyphosis, 2 quotes). It turned down both frontal
  bossing quotes (one as irrelevant) and called the review's "sequelae can include" sentence irrelevant. Same result as Fabry: the
  Opus read of every quote is needed.
- **No sound quote (8 of the 10 links read):** 2 had quotes. Recurrent bacterial infections (leukocyte adhesion
  deficiency II: infections and the neutrophil defect side by side, no cause) and spondylolisthesis (a count of
  patients, no cause). 6 had seed papers and no quote: cerebellar atrophy, generalized hypotonia, gait ataxia,
  cerebral cortical atrophy, enlarged cisterna magna, flat occiput. 6 had no seed paper: malar flattening, abnormal
  rib cage morphology, limb ataxia, femoral bowing, increased vertebral height, decreased circulating
  alpha-mannosidase activity.
- **Cautions.** None of the 5 kept quotes is about alpha-mannosidosis: they come from pycnodysostosis, achondroplasia
  and the mucopolysaccharidoses, which the meaning allows ("in this disease or in general"). The achondroplasia
  sentence lists megalencephaly beside the skull among what gives rise to frontal bossing. No person has checked the
  marks.

**What the route is worth here.** 2 symptoms for 26 model calls and no search (Fabry: 4 for 68). The neurological
placements found papers but no causal sentence; the 14 placed symptoms still short need the ordinary search on
their links (as G3.15q for Fabry).

    uv run python scripts/diseases/symptom_placement.py links alpha_mannosidosis   # then read every meaning
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/alpha_mannosidosis_symptom_links.json \
        --out data/evidence/alpha_mannosidosis/symptoms --searcher-model opus --checker-model haiku --max-papers 0 \
        --lean BioLean/Lib/Diseases/AlphaMannosidosis/SymptomStatements.lean --pending FILE
    uv run python scripts/evidence/link_evidence.py check --links data/evidence/alpha_mannosidosis_symptom_links.json \
        --quotes data/evidence/alpha_mannosidosis/symptoms/marks.tsv \
        --out data/evidence/alpha_mannosidosis/symptoms-opus --checker-model opus --pending FILE
    uv run python scripts/evidence/link_evidence.py review --links data/evidence/alpha_mannosidosis_symptom_links.json \
        --out data/evidence/alpha_mannosidosis/symptoms --recheck data/evidence/alpha_mannosidosis/symptoms-opus \
        --rejected data/evidence/alpha_mannosidosis/symptoms-rejected.tsv \
        --lean BioLean/Lib/Diseases/AlphaMannosidosis/SymptomStatements.lean
    uv run python scripts/diseases/skeleton_chains.py data/evidence/alpha_mannosidosis_links.json \
        BioLean/Lib/Diseases/AlphaMannosidosis/Statements.lean BioLean/Lib/Diseases/AlphaMannosidosis/Chains.lean \
        data/evidence/alpha_mannosidosis_symptom_links.json \
        BioLean/Lib/Diseases/AlphaMannosidosis/SymptomStatements.lean

## G3.15p: Gaucher disease, placed symptoms read from earlier papers

**Gaucher disease symptoms stay at 12 of 147 (8.2 percent), still its lowest share.** The G3.15c route on the third
disease: no query, no new paper. One placed link reaches the bar, but its symptom (spasticity) already counted.

`symptom_placement.py links gaucher_disease` kept G3.15ad's file: 26 links, 21 of them HPO-import placements (the 5
hand placements were G3.15ad's and were left alone with `--ids`). 15 of the 21 had a seed paper from the 135 the
earlier searches quoted (one new seed, 27441734, on the immunoglobulin link); 6 had none (abnormality of the eye,
of the skeletal system, of movement, abnormal bone structure, bilateral tonic-clonic seizure, increased
susceptibility to fractures), so they were not read. One meaning edited by hand ("b-cell" to "B-cell"); none named one
thing twice. Pending route, subagents only: 16 Opus extraction calls, 9 Haiku checks, then an Opus recheck of all 9
quotes (34 calls).

| | quotes | links with a sound quote |
|---|---|---|
| Haiku sound | 1 of 9 | 1 of 15 |
| Opus sound | 3 of 9 | 2 of 15 |
| kept after the lead's D5 audit | 2 | 1 (spasticity, already counted) |

- **Reached the bar (1):** neuronal dysfunction and loss -> spasticity (`..._spasticity_2`), on "the resulting
  neurodegeneration produces ... weakness and spasticity due to involvement of white matter tracts" (PMID 22647656,
  the sphingolipidoses) and "spasticity ... resulting from the progressive degeneration of motor neurons" (39525762,
  lysosomal storage diseases in general). Spasticity counted before only through G3.15x's mapping row (the skeleton's
  progressive spasticity for the checklist's spasticity); it now also stands on quotes that name it. Three chains
  run back to GBA1 mutation or neuroinflammation.
- **Turned down by hand (1), D5** (`symptoms-rejected.tsv`): "The main cause of the cytopenia, splenomegaly,
  hepatomegaly ... is considered to be the infiltration of the bone marrow, spleen, and liver by Gaucher cells"
  (28218669) names hepatosplenomegaly's two HPO parents, not hepatosplenomegaly. Both parents already count for
  Gaucher, so nothing is lost beside the share. If Dan reads "splenomegaly and hepatomegaly" as hepatosplenomegaly
  itself, this link joins (13 of 147, 8.8 percent).
- **Haiku alone** found 1 of the 3 Opus-sound quotes (the 22647656 one); it called the hepatosplenomegaly sentence
  and the second spasticity review unsound. Same as Fabry and alpha-mannosidosis.
- **No sound quote (14 of the 15 links read):** 5 had quotes. Supranuclear gaze palsy and hypertonia (signs listed
  as "evidence of brainstem dysfunction" or "reflecting ... neuronal dysfunction" in Niemann-Pick A); hypersplenism (2:
  "associated" with splenomegaly, and "due to hepatosplenomegaly from glucocerebroside accumulation", lipid not
  infiltration); hepatosplenomegaly's second quote (substrate in macrophages, not organ infiltration); increased
  immunoglobulin (lipid injection through NKT cells, not B-cell stimulation). 9 had seed papers and no quote:
  microcephaly (3 links), cerebral atrophy (3 links), esotropia, generalized myoclonic seizure, decreased body weight.
- **Cautions.** Both kept quotes are general lysosomal-storage reviews, not about Gaucher disease. No person has
  checked the marks.

**What the route is worth here.** No new symptom for 34 model calls (Fabry: 4 for 68; alpha-mannosidosis: 2 for 26).
Gaucher's placed symptoms are central nervous and visceral signs that its papers list without a cause; the next gain
needs the ordinary search on the 20 short placed links (as G3.15q for Fabry), or the 110 unplaced symptoms a step.

    uv run python scripts/diseases/symptom_placement.py links gaucher_disease   # then read every meaning
    IDS=<the 21 link ids whose placed_by does not start "hand">
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/gaucher_disease_symptom_links.json \
        --ids $IDS --out data/evidence/gaucher_disease/symptoms --searcher-model opus --checker-model haiku \
        --max-papers 0 --rejected data/evidence/gaucher_disease/symptoms-rejected.tsv \
        --lean BioLean/Lib/Diseases/GaucherDisease/SymptomStatements.lean --pending FILE
    cp data/evidence/gaucher_disease/symptoms/marks.tsv data/evidence/gaucher_disease/symptoms-opus/all-quotes.tsv
    uv run python scripts/evidence/link_evidence.py check --links data/evidence/gaucher_disease_symptom_links.json \
        --quotes data/evidence/gaucher_disease/symptoms-opus/all-quotes.tsv \
        --out data/evidence/gaucher_disease/symptoms-opus --checker-model opus --pending FILE   # all links: hand ones cached
    uv run python scripts/evidence/link_evidence.py review --links data/evidence/gaucher_disease_symptom_links.json \
        --out data/evidence/gaucher_disease/symptoms --recheck data/evidence/gaucher_disease/symptoms-opus \
        --rejected data/evidence/gaucher_disease/symptoms-rejected.tsv \
        --lean BioLean/Lib/Diseases/GaucherDisease/SymptomStatements.lean
    uv run python scripts/diseases/skeleton_chains.py data/evidence/gaucher_disease_links.json \
        BioLean/Lib/Diseases/GaucherDisease/Statements.lean BioLean/Lib/Diseases/GaucherDisease/Chains.lean \
        data/evidence/gaucher_disease_symptom_links.json BioLean/Lib/Diseases/GaucherDisease/SymptomStatements.lean

## G3.15p: Friedreich ataxia, placed symptoms read from seed papers

**Friedreich ataxia symptoms 5 to 9 of 57 (8.8 to 15.8 percent), still its lowest share; steps 6 to 7 of 9.** Gene
1 of 1 and treatment 1 of 1 as before. No query: every link read only its seed papers (`--max-papers 0`). All 4 new
symptoms come from hand placements; the 19 import placements joined nothing new.

**Placements.** `symptom_placement.py links friedreich_ataxia` placed 14 symptoms by HPO is_a or anatomy (19 links;
9 symptoms with a seed among the 67 papers the earlier searches quoted). Before placing by hand, the G3.23 proposer
ranked steps for the 31 terms no import places (`symptom_proposer.py friedreich_ataxia`). Its top 3 held a fitting step
for 3 hand placements (decreased SNAP amplitude, rank 1; intention tremor and congestive heart failure, rank 2). Each
was read before it was accepted. Most of the 31 got only generic proposals: urinary, vascular and vestibular terms
scored only the root term (0.04), and the coordination terms tie across three steps. Cervical spinal cord atrophy,
which anatomy put only under the dentate step, was also placed by hand under ganglion loss, the cause its papers name
(`HAND`, 4 links).

**Seeds from `sentence_search.py` (G3.28).** Europe PMC full-text searches, one for each hand link, with a regex for
each end (and a causal-verb regex where hits were many): SNAPs with DRG or neuronopathy (300 papers, 23 sentences), the
dentate nucleus with intention or kinetic tremor (300, 41), Friedreich ataxia with heart failure and mitochondria
(150, 36), and Friedreich cervical cord atrophy (58, 7). The causal sentences' papers went into `HAND_SEEDS`.
Two candidates were dropped before reading. Decreased sensory nerve conduction velocity: a 2025 review says velocities
"remain near normal" in FRDA (39810753). Dorsal column morphology: HPO has dorsal column degeneration as a child term,
so the many "atrophy of the posterior columns" sentences would fail D5.

Four meanings were edited by hand: the SNAP link now spells out reduced or absent SNAPs and names the first end as
loss of the ganglion's sensory neurons; the dentate step counts a lesion of, damage to or loss of the nucleus; and
the two DRG-to-neuropathy links, which named one thing twice, now say the first end is the loss of cell bodies and the
second the neuropathy of their fibres.

| | quotes | links with a sound quote |
|---|---|---|
| Haiku sound | 4 of 26 | 3 of 18 read |
| Opus sound | 12 of 26 | 6 of 18 |
| kept after the lead's D5 audit | 9 | 5 (4 new symptoms) |

23 links: 18 had a seed paper and were read, 5 had none (abnormality of the cardiovascular system, muscular
subvalvular aortic stenosis, abnormal foot morphology, dorsal column morphology, cervical cord atrophy under the
dentate step).

- **Joined (4):**
  - **Congestive heart failure**, off cardiomyocyte mitochondrial injury, 3 papers. One Friedreich ataxia sentence:
    frataxin loss is "damaging mitochondrial function, which is manifested as HCM and heart failure" (37721634). Two
    sentences on iron overload: mitochondrial dysfunction "leading to heart failure" (39396974), and heart failure "may
    be largely due to mitochondrial damage" (21910880, hedged).
  - **Intention tremor**, off the dentate step, 1 paper: "lesions of the dentate nucleus ... may cause disinhibition of
    thalamic nuclei, which are the main producers of intention tremor" (23439953, hedged). This lights step 5 (dentate
    nucleus and spinocerebellar tract degeneration). The chain starts at step 5, because no sound link leads into it.
  - **Decreased amplitude of sensory action potentials**, off DRG sensory neuronopathy, 2 papers. Platinum drugs
    provoke "damage on the dorsal root ganglion and consequently a primarily sensory neuropathy, with consequent
    reduced sensory nerve action potentials" (34300182). "Sensory neuronopathy evolves towards a complete disappearance
    of SNAPs" (39076534, a CANVAS review). HPO has no separate term for absent SNAPs, so "complete disappearance" counts
    as the far end of decreased amplitude.
  - **Cervical spinal cord atrophy**, off DRG sensory neuronopathy, 2 papers. A Friedreich ataxia figure legend:
    "cervical spinal cord atrophy ... due to ganglionic degeneration" (41596528). A sensory neuronopathy review: "DRG
    damage leads to degeneration of their central projections ... which results in spinal cord atrophy ... Cervical
    spinal cord MRI scans therefore show ... volumetric reduction" (22312482).
- **Reached the bar, already counted:** DRG neuronopathy -> sensory neuropathy (41447358, a Friedreich ataxia review).
  Before, sensory neuropathy counted only through G3.15x's mapping row.
- **Turned down by hand (3), D5** (`symptoms-rejected.tsv`): the three quotes for cardiomyopathy, from two links, all
  from 43008814. They name hypertrophic cardiomyopathy, the HPO child of cardiomyopathy, which already counts.
  **Beside the share, by inheritance: 1** (cardiomyopathy).
- **Haiku alone** found 3 of the 9 kept quotes: 39396974, 34300182 and 41596528. Same as the other G3.15p diseases:
  the Opus read of every quote is needed.
- **No sound quote (the other 12 links read):** 6 had quotes. The two gait ataxia links rest on one quote, which names
  ataxia in general. Frataxin to concentric HCM links the two only through the disease. The 3 other SNAP quotes are
  disc compression (a focal lesion, not a neuronopathy) or describe findings side by side. The other 2 intention
  tremor quotes are cooling of the nucleus, which is not degeneration, and a diagnostic inference. 6 had seed papers
  and no quote: dysmetria (2 links), limb ataxia (2), diminished deep tendon reflex, diabetic ketoacidosis, sensory
  axonal neuropathy and the concentric HCM link from mitochondrial injury.
- **Quotes about another disease (G3.15s).** 6 newly joined quotes do not name Friedreich ataxia. All 6 were read as
  general, because each sentence names no disease (`other_disease_reads.tsv`). The strict line would still cost only
  optic atrophy (9 to 8 of 57).
- **Cautions.** Intention tremor rests on one hedged general sentence about a lesion, not a degeneration. Both SNAP
  quotes come from papers on other conditions (platinum toxicity, CANVAS), though each sentence is general. No person
  has checked the marks.

**What the route is worth here.** 4 symptoms and 1 step for about $3.63 (Opus extraction on seeds $2.75, Haiku check
$0.04, Opus check of all 26 quotes $0.85). The cost is what the run's summary reports; no new search was run. Hand
placements from the proposer's shortlist, seeded by sentence search, did all of it. The import placements read seeds
that list Friedreich features without a cause, as for Gaucher.

    uv run python scripts/diseases/symptom_proposer.py friedreich_ataxia --out /tmp/fa_props.tsv
    uv run python scripts/evidence/sentence_search.py search --query '("Friedreich ataxia" OR "Friedreich'"'"'s ataxia") AND "heart failure" AND (mitochondrial OR mitochondria OR cardiomyocyte OR cardiomyocytes) AND OPEN_ACCESS:y AND HAS_FT:y' \
        --n 150 --sort 'CITED desc' --term 'mitochondri\w*|cardiomyocytes?' --term 'heart failure|cardiac failure' \
        --term 'caus\w*|result\w*|lead\w*|due to|because|driv\w*|consequen\w*|progress\w* to' --out /tmp/hf.tsv   # and alike
    uv run python scripts/diseases/symptom_placement.py links friedreich_ataxia   # then read every meaning
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/friedreich_ataxia_symptom_links.json \
        --out data/evidence/friedreich_ataxia/symptoms --searcher-model opus --checker-model haiku --max-papers 0 \
        --full-text pmc --lean BioLean/Lib/Diseases/FriedreichAtaxia/SymptomStatements.lean
    cp data/evidence/friedreich_ataxia/symptoms/marks.tsv data/evidence/friedreich_ataxia/symptoms-opus/all-quotes.tsv
    uv run python scripts/evidence/link_evidence.py check --links data/evidence/friedreich_ataxia_symptom_links.json \
        --quotes data/evidence/friedreich_ataxia/symptoms-opus/all-quotes.tsv \
        --out data/evidence/friedreich_ataxia/symptoms-opus --checker-model opus
    uv run python scripts/evidence/link_evidence.py review --links data/evidence/friedreich_ataxia_symptom_links.json \
        --out data/evidence/friedreich_ataxia/symptoms --recheck data/evidence/friedreich_ataxia/symptoms-opus \
        --rejected data/evidence/friedreich_ataxia/symptoms-rejected.tsv \
        --lean BioLean/Lib/Diseases/FriedreichAtaxia/SymptomStatements.lean
    uv run python scripts/diseases/skeleton_chains.py data/evidence/friedreich_ataxia_links.json \
        BioLean/Lib/Diseases/FriedreichAtaxia/Statements.lean BioLean/Lib/Diseases/FriedreichAtaxia/Chains.lean \
        data/evidence/friedreich_ataxia_symptom_links.json BioLean/Lib/Diseases/FriedreichAtaxia/SymptomStatements.lean
    uv run python scripts/diseases/other_disease_quotes.py --unread --disease friedreich_ataxia

## G3.15o: Gaucher disease, the Haiku turn-downs read by Opus

**Gaucher disease's lowest share 4.8 to 6.8 percent (symptoms 7 to 10 of 147); steps 13 to 16 of 21.** Gene 1 of 1
and treatments 4 of 5 as before. No new search.

- **Opus rechecked all 206 found quotes**, not only the 55 Haiku-sound ones (G3.15m's route): 151 new Opus calls in
  the same `opus` folder, so the 55 cached verdicts stand. Opus calls 91 sound: 40 of the 55 Haiku-sound and **51 of
  the 151 Haiku turn-downs** (achondroplasia: 28 of 96). Seizure, global developmental delay and dysphagia join from
  neuronal dysfunction and loss; macrophage inflammatory mediator release, neuronal glycosphingolipid accumulation and
  complement C5aR1 activation join as steps.
- **D5 audit of the 24 newly sound symptom quotes: 22 kept, 2 rejected** (`rejected.tsv`), neither on the checklist:
  pathologic fractures (PMID 42458565: "elevated fracture risk" in osteoporosis, a risk, not a fracture) and
  parkinsonism (PMID 41465169: GBA1 loss leads to alpha-synuclein accumulation, but the quote never says that causes
  PD). The pathologic fracture link is left with no sound quote; parkinsonism keeps its earlier paper.
- **Quotes about another disease (G3.15s).** No joined Gaucher symptom rests only on such quotes. Seizure rests on one
  general sentence on epilepsy ("Chronic neuronal loss ... predisposing circuits to synchronized epileptic
  discharges", PMID 41622484), which goes on to name Lafora disease as an example. Global developmental delay has one
  general paediatric neurodegeneration quote and one about the mucopolysaccharidoses. Splenic sequestration to
  thrombocytopenia, which G3.15f found resting on other diseases only, now has the Gaucher review sentence ("These
  cytopenias are attributed to splenic sequestration and bone marrow infiltration", PMID 28218669); 6 of its 8 sound
  quotes are still about sarcoidosis, chronic liver disease, portal vein obstruction, Wiskott-Aldrich syndrome and
  myelofibrosis.
- **One quote against is sound now.** GCase deficiency to stromal inflammatory secretome: GBA1-knockout osteoblast-model
  cells secreted no more IL-1β, IL-6, TNF-α or IL-8 (PMID 42866281), against the mesenchymal stromal cell study for it
  (PMID 19587377). The cells are an osteoblast model, not marrow stromal cells, and only 4 cytokines were measured; it
  is left standing, so the link reads contested.
- **Chaining fix** (`skeleton_chains.py`). A chain kept only the longest run of stated links from each root. The new
  sound link from GCase deficiency to stromal inflammatory secretome stopped that step from being a root, and its
  shorter run to osteopenia lost to the glucosylsphingosine run, so step 21 dropped out although every link on it is
  sound. A shorter run is now written too (`..._via_<step>`) when it passes a step no longer run covers (test
  `test_a_shorter_chain_through_a_new_step_is_kept`). Rerendered for every skeleton: Fabry disease gains step 14
  (endoplasmic reticulum stress, 14 to 15 of 18; lowest share unchanged at 23.9 percent); the rest are unchanged.
- **Left:** 137 symptoms. 10 are in the model but not joined (strabismus, oculomotor apraxia, failure to thrive,
  hydrops fetalis, bone pain, gaze palsy, corneal opacity, ichthyosis, avascular necrosis, fatigue); 117 have no link.

    uv run python scripts/evidence/link_evidence.py check --links data/evidence/gaucher_disease_links.json \
        --quotes data/evidence/gaucher_disease/links/marks.tsv --out data/evidence/gaucher_disease/opus \
        --checker-model opus --pending FILE
    uv run python scripts/evidence/link_evidence.py review --links data/evidence/gaucher_disease_links.json \
        --out data/evidence/gaucher_disease/links --recheck data/evidence/gaucher_disease/opus \
        --rejected data/evidence/gaucher_disease/rejected.tsv --lean BioLean/Lib/Diseases/GaucherDisease/Statements.lean
    uv run python scripts/diseases/skeleton_chains.py data/evidence/gaucher_disease_links.json \
        BioLean/Lib/Diseases/GaucherDisease/Statements.lean BioLean/Lib/Diseases/GaucherDisease/Chains.lean

## G3.15o: Friedreich ataxia, the Haiku turn-downs read by Opus

**Friedreich ataxia's lowest share 5.3 to 7.0 percent (symptoms 3 to 4 of 57); steps 5 to 6 of 9.** Gene 1 of 1 and
treatment 1 of 1 as before. No new search. Same route as Gaucher disease (above).

- **Opus rechecked all 108 found quotes**: 82 Opus calls answered by Opus subagents in 9 batches. 71 are Haiku's
  turn-downs; the other 11 were Opus-checked in G3.15b but their prompts no longer matched the cache (the link
  meanings are unchanged since then), and all 11 got the same verdict again. Opus calls 45 sound: the 34 it called
  sound before and **11 of Haiku's 71 turn-downs** (Gaucher disease: 51 of 151; achondroplasia: 28 of 96). 6 of the
  11 are on step links (GAA expansion to frataxin deficiency; frataxin or Fe-S cluster deficiency to oxidative stress,
  3; respiratory chain failure or oxidative stress to sensory neuron death, 2), 5 on symptom links.
- **D5 audit of the 5 newly sound symptom quotes: 3 kept, 2 rejected** (`rejected.tsv`):
  - kept: hypertrophic cardiomyopathy, 2 quotes from one Friedreich ataxia review (PMID 43008814: the cardiomyopathy
    "reflects massive proliferation of abnormal mitochondria within the cardiomyocyte"; "these changes produce the
    hypertrophic cardiomyopathy"). It joins, and step 7 (cardiomyocyte mitochondrial injury) with it. The link into
    step 7 from oxidative stress still has no sound quote, so the chain starts at step 7.
  - kept: optic atrophy, PMID 42828162, a sentence on Leber hereditary optic neuropathy (mitochondrial stress in
    retinal ganglion cells leading to optic nerve atrophy). It says the link, but for another disease (below).
  - rejected: progressive gait and limb ataxia, PMID 41501569 (spinocerebellar ataxia type 3). The cause is
    degeneration of "these structures", the dorsal root ganglia pooled with peripheral nerves and anterior horn cells;
    G3.15b rejected another sentence of this paper for the same pooling.
  - rejected: scoliosis, PMID 17049077. A hypothesis under debate ("it is proposed") on adolescent idiopathic
    scoliosis; the vertebral wedging it names is the scoliotic curve itself, not a deformity that causes it.
- **Quotes about another disease (G3.15s).** `other_disease_quotes.py` listed one unread quote, the new optic atrophy
  one, read as "other" (LHON) into `data/diseases/joins/other_disease_reads.tsv`. Optic atrophy still rests only on
  sentences about LHON and dominant optic atrophy, so a strict D5 line would take Friedreich ataxia's symptoms from 4
  to 3 of 57 (7.0 to 5.3 percent). Hypertrophic cardiomyopathy's quotes name Friedreich ataxia.
- **Left:** 53 symptoms. 8 are in the model but not joined (nystagmus, ataxia, dysarthria, muscle weakness, pes
  cavus, impaired vibratory sensation, areflexia of lower limbs, scoliosis); 45 have no link. Steps 5 (dentate
  nucleus and spinocerebellar tract degeneration), 8 (pancreatic beta-cell apoptosis) and 9 (progressive skeletal
  deformity) are not joined.

    uv run python scripts/evidence/link_evidence.py check --links data/evidence/friedreich_ataxia_links.json \
        --quotes data/evidence/friedreich_ataxia/links/marks.tsv --out data/evidence/friedreich_ataxia/opus \
        --checker-model opus --pending FILE
    uv run python scripts/evidence/link_evidence.py review --links data/evidence/friedreich_ataxia_links.json \
        --out data/evidence/friedreich_ataxia/links --recheck data/evidence/friedreich_ataxia/opus \
        --rejected data/evidence/friedreich_ataxia/rejected.tsv \
        --lean BioLean/Lib/Diseases/FriedreichAtaxia/Statements.lean
    uv run python scripts/diseases/skeleton_chains.py data/evidence/friedreich_ataxia_links.json \
        BioLean/Lib/Diseases/FriedreichAtaxia/Statements.lean BioLean/Lib/Diseases/FriedreichAtaxia/Chains.lean
    uv run python scripts/diseases/other_disease_quotes.py --unread --disease friedreich_ataxia

## G3.15o: adrenoleukodystrophy, the Haiku turn-downs read by Opus

**Adrenoleukodystrophy's lowest share unchanged at 2.2 percent (symptoms 2 of 92); steps unchanged at 3 of 10.**
19 links now meet the 1-quote bar (17 before), 8 of them established (3 before). Gene 1 of 1 and treatment 1 of 1
as before. Same route as Gaucher disease above, no new search.

- **Opus rechecked all 155 found quotes**: 111 new Opus calls in the `opus` folder (one answer, which shortened a
  quoted phrase, was refused by `fill` and asked again), so the 44 cached verdicts stand (36 sound). Opus calls
  **29 of Haiku's 111 turn-downs sound** (Gaucher: 51 of 151; achondroplasia: 28 of 96), 65 sound in all.
  Blood-brain barrier dysfunction to microglial and macrophage activation and AMN spinal cord axonopathy to
  progressive spastic paraplegia reach the bar for the first time.
- **D5 audit of the 10 newly sound symptom quotes: 10 kept, 0 rejected.** Each names the symptom: adrenal
  insufficiency (2), hyperpigmentation (2), weight loss (2), anorexia (3) and spastic paraparesis (1). The paraparesis
  quote sits in a paragraph on AMN: "Neurological symptoms include a progressive ataxic gait and spastic paraparesis
  and most probably reflect the degeneration of long spinal cord axons" (PMID 30050403). Rejections already in
  `rejected.tsv` (G3.15b) still apply to the same quotes on other links.
- **Why the measure does not move.** The new chain (ABCD1 defect, VLCFA, oxidative stress, spinal cord axonopathy,
  progressive spastic paraplegia) ends at HP:0007020, the skeleton's term. The checklist holds its parent HP:0001258
  (Spastic paraplegia) and HP:0007199 (Progressive spastic paraparesis, the quote's own word), not HP:0007020, and
  `g3.py` matches only an exact term or a mapping row; adrenoleukodystrophy has no mapping file. Test rows mapping
  both to HP:0007020 (not committed) give symptoms 4 of 92 (4.3 percent) and steps 5 of 10 (oxidative stress and
  spinal cord axonopathy join); HP:0001258 alone gives 3 of 92. Weight loss and anorexia are joined but not on the checklist. Steps 4 to 7 (the
  cerebral branch) still have no sound link to a checklist symptom.
- **Quotes about another disease (G3.15s).** 0 of the 2 joined symptoms rest only on such quotes (1 of 2 before):
  hyperpigmentation, which rested on one APS II sentence, now also has a general one on the signs of adrenal
  insufficiency (PMID 43090903) and one in an X-ALD paper (PMID 41871978). The 2 unread quotes are both general; read
  into `data/diseases/joins/other_disease_reads.tsv`.

    uv run python scripts/evidence/link_evidence.py check --links data/evidence/adrenoleukodystrophy_links.json \
        --quotes data/evidence/adrenoleukodystrophy/links/marks.tsv --out data/evidence/adrenoleukodystrophy/opus \
        --checker-model opus --pending FILE
    uv run python scripts/evidence/link_evidence.py review --links data/evidence/adrenoleukodystrophy_links.json \
        --out data/evidence/adrenoleukodystrophy/links --recheck data/evidence/adrenoleukodystrophy/opus \
        --rejected data/evidence/adrenoleukodystrophy/rejected.tsv \
        --lean BioLean/Lib/Diseases/Adrenoleukodystrophy/Statements.lean
    uv run python scripts/diseases/skeleton_chains.py data/evidence/adrenoleukodystrophy_links.json \
        BioLean/Lib/Diseases/Adrenoleukodystrophy/Statements.lean BioLean/Lib/Diseases/Adrenoleukodystrophy/Chains.lean

## G3.15o: Fabry disease, the Haiku turn-downs read by Opus

**Fabry disease's lowest share 23.9 to 25.4 percent (symptoms 16 to 17 of 67).** Gene 1 of 1, treatments 4 of 4 and
steps 15 of 18 as before. No new search. Same route as Gaucher disease and Friedreich ataxia (above). This also
closes G3.15r: nausea and vomiting joins on the sentence that already joined nausea and vomiting apart.

- **Opus rechecked all 300 found quotes**: 187 Opus calls (Haiku's turn-downs) answered by Opus subagents in 10
  batches; the 113 Haiku-sound quotes kept their G3.15b verdicts from the cache. Opus calls 177 sound: 97 of the 113
  and **80 of Haiku's 187 turn-downs** (Gaucher disease: 51 of 151; Friedreich ataxia: 11 of 71). 54 of the 80 are on
  step links (36 of them on tissue storage to an organ's storage step), 2 on the renal Gb3 inclusions readout and 24
  on symptom links.
- **D5 read of the 24 new symptom quotes, and the 2 on the readout: 20 kept, 6 rejected** (`rejected.tsv`, quote by
  quote):
  - chronic kidney disease, PMID 42212514: "progressive kidney damage", a related sign, not kidney disease or failure;
  - congestive heart failure, PMID 28992817: fibrosis "appears to govern vulnerability to ... heart failure", a risk
    (as Gaucher disease's fracture risk);
  - neuropathic pain, PMID 42738907: names "acroparesthesias", a separate, narrower checklist term (HP:0031006);
  - cataract, PMID 42417999: Gb3 in conjunctival and retinal vessels "leads to vascular tortuosity ... along with lens
    opacities (Fabry cataract) and angiokeratomas", a list of findings; the storage named is in vessels, not the lens.
    Keeping it would have joined cataract (18 of 67): a judgement call;
  - cardiac arrhythmia, PMID 42783044, the sentence "We explore how ...": the review's scope, not a claim (the same
    paper's "fibrosis-induced arrhythmogenesis" stands);
  - renal Gb3 inclusions, PMID 42415779: Gb3 storage "promotes ... myelin-like inclusions within lysosomes", with no
    kidney named.
- **Nausea and vomiting joins** (HP:0002017; G3.15r): PMID 43005614, "recurrent nausea and vomiting ... are thought to
  arise from a combination of autonomic neuropathy ... related to glycosphingolipid accumulation of the GI tract".
  The other kept quotes add papers to symptoms already joined (chronic kidney disease, left ventricular hypertrophy,
  stroke, transient ischemic attack, hearing impairment, neuropathic pain, heat intolerance, abdominal pain).
- **Quotes about another disease (G3.15s).** `other_disease_quotes.py --unread` lists no Fabry quote: the 7 new
  quotes on the last link of a chain into a joined symptom each name Fabry disease (or their paper's title does).
  `other_disease_quotes.tsv` gains those 7 rows; the script also writes 17 Gaucher rows that PR 167 left out (7
  unread), which this PR leaves for a Gaucher task.
- **Left:** 50 symptoms. 22 are in the model but not joined (cataract, corneal opacity, cornea verticillata,
  acroparesthesia, hematuria and nephropathy among them); 28 have no link. Steps 5 (renal microvascular storage), 9
  (atrial electrophysiological remodeling) and 15 (mitochondrial dysfunction) are not joined: step 5 has 4 sound
  quotes in but none on its one link out (to renal inclusions); step 9's link in (from cardiomyocyte storage) has
  none; step 15 has a sound link in (from podocyte injury) but no sound link out to a symptom.

    uv run python scripts/evidence/link_evidence.py check --links data/evidence/fabry_disease_links.json \
        --quotes data/evidence/fabry_disease/links/marks.tsv --out data/evidence/fabry_disease/opus \
        --checker-model opus --pending FILE
    uv run python scripts/evidence/link_evidence.py review --links data/evidence/fabry_disease_links.json \
        --out data/evidence/fabry_disease/links --recheck data/evidence/fabry_disease/opus \
        --rejected data/evidence/fabry_disease/rejected.tsv --lean BioLean/Lib/Diseases/FabryDisease/Statements.lean
    uv run python scripts/diseases/skeleton_chains.py data/evidence/fabry_disease_links.json \
        BioLean/Lib/Diseases/FabryDisease/Statements.lean BioLean/Lib/Diseases/FabryDisease/Chains.lean \
        data/evidence/fabry_disease_symptom_links.json BioLean/Lib/Diseases/FabryDisease/SymptomStatements.lean
    uv run python scripts/diseases/other_disease_quotes.py --unread

## G3.15q: Fabry disease, the 25 placed symptom links searched

**Fabry disease's lowest share 25.4 to 28.4 percent (symptoms 17 to 19 of 67).** Nephropathy and abnormal autonomic
nervous system physiology join. Gene 1 of 1, treatments 4 of 4 and steps 15 of 18 as before.

The 25 links in `fabry_disease_symptom_links.json` with no statement (G3.15c read them on seed papers only) ran the
ordinary search through the claude CLI: Opus queries and extraction, Haiku check, 24 papers a link beyond the seeds
(`--keep-earlier`), then `check --checker-model opus` on every quote. 24 to 30 papers a link, 18 new quotes (30 with
the 12 earlier ones), about 13 US dollars.

**Two meanings fixed before the search.** Angiokeratoma corporis diffusum listed "Fabry syndrome" as a synonym (HPO's),
so any sentence naming the disease by its old name could have joined the skin sign; the meaning now asks for the
lesions called diffuse or widespread. Gb3 accumulation to abnormal glycosphingolipid metabolism now says the enzyme
defect causing the storage is the reverse direction, and that ceramide or sphingolipids in general are a broader class.

| | quotes on the 25 links | links with a sound quote |
|---|---|---|
| Haiku sound | 2 of 30 | 2 |
| Opus sound | 7 of 30 (6 new) | 6 |
| kept after the lead's D5 audit | 2 | 2 (2 symptoms) |

- **Joined (2):** nephropathy, "podocyte injury may play a pivotal role in the development and progression of Fabry
  nephropathy" (PMID 21160462, biopsies of young patients); abnormal autonomic nervous system physiology, "minor fiber
  damage and accumulation of lipids in the autonomic ganglia in Fabry patients create symptoms and signs compatible
  with autonomic dysfunction" (38613662, a review; "autonomic dysfunction" is an HPO exact synonym). Both quotes name
  Fabry disease, so `other_disease_quotes.tsv` sorts them "this" by text.
- **Turned down by hand (4 new, D5; `symptoms-rejected.tsv`):** fibrosis to renal insufficiency, "progression of renal
  damage to ESRD" (41234045): end-stage renal disease is a narrower term; nephropathy, "studies have analyzed podocyte
  damage as a driving factor in kidney injury" (40299366): kidney injury is a neighbouring sign, and the sentence
  reports what studies examined; abnormal glycosphingolipid metabolism, lower ceramide "may reflect negative feedback"
  from Gb3 (43144943): names sphingolipid metabolism, the broader class, and guesses; chronic pain, neuropathic pain
  that "persists throughout life" (40564187): names neuropathic pain, a separate checklist term, not chronic pain.
  The seventh Opus-sound quote (42738907, renal involvement to chronic kidney disease) was already turned down in
  G3.15c. Renal insufficiency was joined already, so the first turn-down changes no share.
- **No quote at all (12 links):** abnormal renal tubule morphology, hematuria, subcutaneous nodule, all 3 aortic valve
  links, 2 of 4 mitral regurgitation links, 2 of 3 ventricular septal hypertrophy links, arthralgia, both mucosal
  telangiectasiae links. Papers list these signs (hematuria, valve thickening, septal thickness on MRI) and never say
  what causes them.
- **Quotes, none kept (11 links):** the 4 links of the hand turn-downs above, and 7 with no Opus-sound quote:
  hyperkeratosis, angiokeratoma corporis diffusum ("Angiokeratomas, which cover the whole body, are punctate deposits
  of capillaries": a description, not a cause), mitral regurgitation from cardiomyocyte storage and from atrial
  remodeling ("atrial functional MR", 21939832, atrial fibrillation, not Fabry storage), myalgia, ventricular septal
  hypertrophy from cardiomyocyte storage (sarcomeric HCM by contrast), telangiectasia of the skin.
- **Haiku alone would have found both joins** this time, and Opus added 4 quotes the lead then turned down: here the Opus
  recheck widened, and the D5 read narrowed back.
- **Cautions.** The nephropathy quote hedges ("may play"); the autonomic quote is a review's background sentence with
  "compatible with". One reader.
- **Landing audit (PR 198): both joins kept.** *Nephropathy:* the quote hedges, and no rule on hedges is settled
  (Blocked on Dan). The closest precedent is Fabry's own G3.15c, which kept hedged general mechanisms (TIA, "It has
  been hypothesized ... which may lead to"; abdominal pain, "thought to arise from") because the meanings do not
  forbid hedging, as G3.13f and G3.16e did for Parkinson's. This quote is the same kind: the abstract's conclusion
  ("Hence, ...") about Fabry nephropathy in general, drawn from the authors' own biopsies of 14 young patients, and
  it names nephropathy itself. It is not G2.18d's rejected "may trigger" (a guess at "an as yet unidentified
  stimulus") nor PR 195's "presumed" (a working assumption about one patient). The data behind it are correlations
  (foot process width with age and proteinuria); the sentence itself states the causal role. If Dan rules that a
  hedge never counts, this join goes and Fabry returns to 18 of 67. *Abnormal autonomic nervous system physiology:*
  the sentence is word for word in the full text of 38613662 and names "autonomic dysfunction", an exact synonym the
  meaning lists, with "create" as the cause; no hedge.
- **Left.** 14 placed symptoms unjoined (32 of 67 is still the ceiling with every placed one joined); a 24-paper search
  found no causal sentence for 12 of them, so more papers are unlikely to help. 28 checklist symptoms have no link.

    uv run python scripts/evidence/link_evidence.py run --links data/evidence/fabry_disease_symptom_links.json \
        --ids <the 25 links with no statement> --out data/evidence/fabry_disease/symptoms \
        --searcher-model opus --extractor-model opus --checker-model haiku --keep-earlier --max-papers 24 \
        --rejected data/evidence/fabry_disease/symptoms-rejected.tsv --link-workers 4 \
        --lean BioLean/Lib/Diseases/FabryDisease/SymptomStatements.lean
    uv run python scripts/evidence/link_evidence.py check --links data/evidence/fabry_disease_symptom_links.json \
        --quotes data/evidence/fabry_disease/symptoms/marks.tsv --out data/evidence/fabry_disease/symptoms-opus \
        --checker-model opus --workers 4
    # then review --recheck and skeleton_chains.py as in G3.15c, and other_disease_quotes.py --write

## G3.15q-next: Fabry disease, the 14 placed symptoms with imported and hand seeds

**Fabry disease's symptoms stay at 20 of 67 (lowest share 29.9 percent).** No placed symptom joins. Gene 1 of 1,
treatments 4 of 4 and steps 15 of 18 as before.

**Step-out first (rule 4).** No import states why these signs occur: HPO and Orphanet only list them, and DisMech
already supplied the skeleton. What the imports do give is cited papers, so `symptom_seed_papers.py seed
fabry_disease` (G3.15t; not run on Fabry before) added them: one paper, the Fabry GeneReviews chapter (20301469), to
19 placed links, and 2 papers (20301469, 17073606) to 5 DisMech links. GeneReviews is read as its abstract. It gave no
quote.

**Hand search.** Europe PMC abstract search, sentence by sentence, then a grep of the full text of up to 40
open-access Fabry papers a symptom, for a sentence that names the symptom, a storage, deposit or neuropathy word,
and a causal verb: ventricular septal hypertrophy, mitral regurgitation, aortic valve, telangiectasia, chronic pain,
hematuria, angiokeratoma corporis diffusum, hyperkeratosis, arthralgia and myalgia, renal tubule. Two candidate
sentences in all, added as hand seeds (`HAND_SEEDS["fabry_disease"]` in `symptom_placement.py`):
27960019 for hematuria (a review of the glomerular lipidoses) and 42908601 for chronic pain (painful peripheral
polyneuropathy as a cause of chronic pain).

The 22 links of the 14 symptoms were read on their seeds only (`--max-papers 0 --keep-earlier`; 18 had a new seed,
4 none), with Opus extraction and a Haiku check, then an Opus check of every quote. About 1.30 US dollars.

| | new quotes | links with a sound quote |
|---|---|---|
| Haiku sound | 0 of 1 | 0 |
| Opus sound | 1 of 1 | 1 |
| kept after the lead's D5 read | 0 | 0 |

- **Turned down (1), D5** (`symptoms-rejected.tsv`): hematuria, "Lipid deposition causes parenchymal structural
  changes especially of glomeruli resulting in renal function impairment and proteinuria and haematuria appearance"
  (PMID 27960019). It names hematuria itself, but the cause is "lipid deposition" in a review that also covers the
  hyperlipoproteinaemias, LCAT deficiency and other secondary lipidoses. The link's meaning lists what names the
  cause (Gb3 or glycosphingolipid storage in the kidney or podocytes, or podocyte injury), and lipid in general is a
  broader class: the same reason G3.15q turned down 43144943's "sphingolipid". The lead first kept it under the
  "in general" clause; the Gemini Carbon review of the pull request said no, and the lead agreed. Counting it would
  give 21 of 67 (31.3 percent).
- **Chronic pain:** 42908601 gave no quote; the four earlier quotes stay unsound (they name neuropathic pain, or say
  "associated with").
- **Nothing on the heart links.** Across about 40 open-access full texts, no sentence says cardiomyocyte storage,
  remodelling or oxidative stress causes septal hypertrophy, mitral regurgitation or an aortic valve abnormality.
  The sentences that exist name storage in the valve itself: "Valvular structural abnormalities are frequent due to
  valvular infiltration" (11758683), "subvalvular apparatus storage of glycosphingolipids" (34713487), mitral valve
  fibroblast storage (14989466), the highest Gb3 in the mitral valve (824066). Only a valvular storage step could use
  them, and even then most name "valve disease" or "valvular regurgitation", broader than the checklist terms.
- **Nothing on the skin, joint and tubule links.** Papers describe angiokeratomas, telangiectasias, hyperkeratotic
  papules and tubular inclusions; none says what causes them in a sentence that names both ends.
- **Left.** 14 placed symptoms unjoined (ceiling 34 of 67 with all joined). The other 5 skeleton symptoms not joined
  (cataract, corneal opacity, cornea verticillata, acroparesthesia, elevated circulating Gb3) sit on DisMech links,
  not placed ones; the DisMech links' new seeds were not read here.

    uv run python scripts/diseases/symptom_seed_papers.py seed fabry_disease
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/fabry_disease_symptom_links.json \
        --ids <the 22 links of the 14 symptoms> --out data/evidence/fabry_disease/symptoms \
        --searcher-model opus --extractor-model opus --checker-model haiku --keep-earlier --max-papers 0 \
        --rejected data/evidence/fabry_disease/symptoms-rejected.tsv --link-workers 4 \
        --lean BioLean/Lib/Diseases/FabryDisease/SymptomStatements.lean
    uv run python scripts/evidence/link_evidence.py check --links data/evidence/fabry_disease_symptom_links.json \
        --quotes data/evidence/fabry_disease/symptoms/marks.tsv --out data/evidence/fabry_disease/symptoms-opus \
        --checker-model opus --workers 4
    # then review --recheck and skeleton_chains.py, as in G3.15q

## G3.15q-next-b: Fabry disease, the DisMech links' seeds and a valvular storage step (not added)

**Fabry disease's symptoms stay at 20 of 67 (lowest share 29.9 percent).** No join, and no new step. Gene 1 of 1,
treatments 4 of 4 and steps 15 of 18 as before.

**Cheaper first: the 5 DisMech links' unread seeds.** Five skeleton symptoms sit on DisMech links that G3.15q-next
seeded but did not read: elevated circulating Gb3 (from lysosomal Gb3 accumulation), acroparesthesia (from peripheral
small-fiber storage), and cornea verticillata, corneal opacity and cataract (from ocular deposition). Their seeds are
the GeneReviews chapter (20301469, an abstract), a review of Gb3 as a biomarker (17073606) and a review already read
on 2 of the links (31939530). They were read with `--max-papers 0 --keep-earlier`, Opus extraction and a Haiku check,
then an Opus check of every quote; about 0.25 US dollars. Two new quotes, both unsound to Haiku and to Opus:

- Elevated circulating Gb3, 17073606: the enzyme deficiency "leads to the progressive intra-lysosomal accumulation of
  ... (Gb3), in different cell types and body fluids". The agent is the deficiency, not lysosomal storage, and storage
  in cells and in "body fluids" are parallel results; it never says storage raises plasma Gb3.
- Cornea verticillata, 31939530: Gb3 in the eyes, among other organs, "may lead to different clinical scenarios", and
  cornea verticillata is in a later list of symptoms. A list, not a stated link.

The GeneReviews abstract lists the signs (acroparesthesia, "characteristic corneal and lenticular opacities") after
the storage and gives no quote.

**The valvular storage step: not worth adding.** Fabry's checklist names two valve signs, mitral regurgitation
(HP:0001653) and abnormal aortic valve morphology (HP:0001646), both from Orphanet; no broader valve term is on it. A
hand step (valvular glycosphingolipid storage, from tissue storage, to the two signs) joins one only if a sentence
names storage in the valve as the cause and the sign by name (D5). The test, before any building: Europe PMC's
open-access Fabry papers that mention mitral regurgitation, the aortic valve or valvular infiltration (644; 641 name
Fabry), fetched whole (Europe PMC, then NCBI efetch when Europe PMC throttled), plus every Fabry paper in the
pipeline's own cache that mentions a valve (305 files). A grep kept sentences with a storage word, a valve-sign word and
a causal verb; the lead read all 70 and the 14 cache hits.

- **About 15 Fabry papers say storage causes valve trouble**, and every one names it broadly: "valvular disease"
  or "valve disease" (PMC10272370, PMC10297357, PMC8123068, PMC8233708), "valvular abnormalities" (PMC11975216, PMC12078773,
  PMC12193899), "valvular dysfunction" (PMC13323576, PMC9198369), "valvular involvement" (PMC11647495), "valve dysfunction" (PMC7495998), "valvular
  pathologies" from infiltrated valvular fibroblasts (PMC11031672), "valvular
  pathology" (PMC13051149), "valve disease ... secondary to endocardial cerebroside infiltration" (PMC8411827). The
  nearest is PMC8123068, "GB3 accumulation in valve fibroblasts may ultimately lead to valve thickening and fibrosis
  and regurgitation", which names no valve; and PMC13155782, endocardial Gb3 deposits "can also affect valve tissue,
  causing mild valvular regurgitation".
- **One names the mitral valve, with a sign not on the checklist:** Gb3 in valvular tissue "leads to increased wall
  thickness, mitral valve thickening, and conduction abnormalities" (PMC12452492). Mitral valve thickening is a valve
  shape, not regurgitation, and HPO puts it under abnormal mitral valve morphology, which Fabry's checklist lacks.
- **None names mitral regurgitation or an aortic valve abnormality with a storage cause.** The sentences naming those
  signs list Fabry among causes of mitral stenosis or of left ventricular thickening, or are exclusion criteria; the one
  sentence that gives infiltration as a cause of mitral regurgitation is about sarcoidosis (PMC7915769). The rest of
  the 70 are about amyloid, the mucopolysaccharidoses or Gaucher disease.
- So the step would rest on sound quotes but join 0 checklist symptoms under D5: its links would read "valvular
  disease", a broader term than both. Not added. No reading of D5 should change this: valve disease does not imply
  mitral regurgitation, so a broader quote cannot stand for the narrower sign (the reverse of G3.15x's open question,
  where a narrower join might count for its parent).
- **Left.** Every placed or skeleton symptom Fabry has is now searched (25 placed links at 24 to 30 papers, G3.15q;
  their imported and hand seeds, G3.15q-next; the DisMech links at 24 to 25 papers, G3.15c, and their seeds, here).
  19 symptoms in the model stay unjoined; 28 checklist symptoms have no link at all. The realised ceiling for the
  placed symptoms looks near 20 of 67; only placing the 28 could move it.

    uv run python scripts/evidence/link_evidence.py run --links data/evidence/fabry_disease_links.json \
        --ids <the 5 DisMech links above> --out data/evidence/fabry_disease/links \
        --searcher-model opus --extractor-model opus --checker-model haiku --keep-earlier --max-papers 0 \
        --rejected data/evidence/fabry_disease/rejected.tsv --link-workers 4
    uv run python scripts/evidence/link_evidence.py check --links data/evidence/fabry_disease_links.json \
        --quotes data/evidence/fabry_disease/links/marks.tsv --out data/evidence/fabry_disease/opus \
        --checker-model opus --workers 4
    # then review --recheck and skeleton_chains.py, as in G3.15h (Lean unchanged)

## G3.15t: cited papers for the unjoined symptoms of four small diseases

A step-out (TODO rule 4) before G3.15k and G3.15n search symptom by symptom: do the imports already cite papers for
the unjoined disease-symptom pairs? `scripts/diseases/symptom_seed_papers.py measure` reads two sources for the
symptoms G3 counts but does not cover:

- **HPO `phenotype.hpoa`** (v2026-12-09, the checklist's `reference` column): a PubMed id cited for this term in this
  disease. Per pair.
- **Orphanet product 4** (the G2 import's pinned download, `import_iei.PINS["orpha_pheno"]`): each disorder's HPO
  terms and the disorder's source papers (mostly GeneReviews and reviews). Cited for the whole set of terms, not per
  pair, so they are weaker seeds.

| disease | symptoms | unjoined | HPO paper | Orphanet paper | either | distinct papers | unjoined with a link | linked, with a paper not yet read |
|---|---|---|---|---|---|---|---|---|
| alpha-mannosidosis | 92 | 74 | 4 | 41 | 43 | 8 | 52 | 41 |
| achondroplasia | 63 | 49 | 19 | 21 | 36 | 7 | 5 | 5 |
| Gaucher disease | 147 | 140 | 27 | 89 | 99 | 24 | 10 | 9 |
| Fabry disease | 67 | 51 | 5 | 39 | 43 | 6 | 22 | 21 |

"Not yet read" means no row in any `marks.tsv` of the disease for that link and paper (a paper read with no quote
leaves no row, so this overcounts a little). Tables: `data/diseases/joins/symptom_seed_papers.tsv` (one row per
symptom and source) and `symptom_seed_papers_summary.tsv`.

- **Few papers, many symptoms.** 45 distinct papers in all. One paper often stands for many symptoms: HPO cites
  16411219 (a case report) for 18 achondroplasia symptoms and 22713811 for 16 Gaucher ones; Orphanet's alpha-mannosidosis
  source (ORPHA:61) is two papers on Mongolian spots, attached to 22 symptoms they will not mention.
- **Abstracts only, for most.** `link_evidence.py` reads full text only for open-access papers with a PMCID. None of
  alpha-mannosidosis's 8 papers has one; achondroplasia has 3 (30606190, 31497119, 31727132), Gaucher 4. The 4
  GeneReviews chapters (20301570, 20301331, 20301469, 20301446) are read as their abstracts.
- **Earlier yield.** Of the 15 papers for the two diseases, only 2 were quoted before: 30606190 (achondroplasia review,
  10 quotes, 2 sound on other links) and 20301570 (alpha-mannosidosis GeneReviews, 2 quotes, none sound).
- **Achondroplasia's modelled symptoms mostly have no link.** Of the 14 skeleton symptoms not joined (G3.15n), only 5
  are the target of a DisMech link (limited elbow extension, thoracic hypoplasia, short middle and proximal phalanges,
  and cervical spinal canal stenosis). Macrocephaly, frontal and parietal bossing, lumbar hyperlordosis, thoracolumbar kyphosis, knee and
  hip hypermobility, floppy infant and anteverted nares are skeleton entities with no link, so a rerun cannot reach
  them; and `symptom_placement.py` skips them because they are in the model. They need hand links (as G3.15m's four).
  31 of achondroplasia's 36 symptoms with a cited paper have no link.

**Wired in.** `symptom_seed_papers.py seed <slug>` appends a disease's unread cited papers to `seed_pmids` of every
link that targets the symptom, in `<slug>_links.json` and `<slug>_symptom_links.json`; `link_evidence.py run` reads
seeds before it searches (beyond `--max-papers`), so the reruns need no new flag. Done for alpha-mannosidosis (150
papers on 43 skeleton links, 8 on 3 placed links) and achondroplasia (26 on 5 links). A rerun of
`skeleton_links.py` or `symptom_placement.py links` rewrites `seed_pmids`: run `seed` again after one. Gaucher is not
seeded (no rerun planned yet); the same command applies. Fabry was seeded in G3.15q-next.

    uv run python scripts/diseases/symptom_seed_papers.py measure
    uv run python scripts/diseases/symptom_seed_papers.py seed alpha_mannosidosis
    uv run python scripts/diseases/symptom_seed_papers.py seed achondroplasia

## G3.15s: joins that rest on quotes about another disease

**11 of the 92 joined symptoms of the 9 small diseases with joins rest only on sentences about a different disease;
9 of them are alpha-mannosidosis's.** A strict reading of D5 would take alpha-mannosidosis's symptoms from 18 to 9
of 92 (19.6 to 9.8 percent, its lowest share), adrenoleukodystrophy's from 2 to 1 of 92 (2.2 to 1.1) and Friedreich
ataxia's from 3 to 2 of 57 (5.3 to 3.5). Atypical HUS, the one small disease G3 counts, is untouched (19 of 21).

`scripts/diseases/other_disease_quotes.py` lists the sound quotes on the last link of every qualifying chain into a
joined symptom (186 quotes) and sorts each one: **this** (the quote or its paper's title names the disease; text
decides, 115; one more by read), **general** (the symptom's cause in general, or in a class of diseases that holds this one, such as
the lysosomal storage disorders or thrombotic microangiopathy; 41) or **other** (a sentence about one or more other
named diseases; 29). The 71 quotes that do not name their disease were read by the lead (Opus 5.5), one verdict
and reason each, in `data/diseases/joins/other_disease_reads.tsv`; every quote and its verdict is in
`data/diseases/joins/other_disease_quotes.tsv`. The script then takes every "other" quote off its link and reruns
`g3.py`'s coverage.

| disease | joined | quotes | this | general | other | joins lost | symptoms share before, after |
|---|---|---|---|---|---|---|---|
| atypical HUS | 19 | 37 | 14 | 21 | 2 | 0 | 90.5, 90.5 |
| sickle cell disease | 11 | 30 | 30 | 0 | 0 | 0 | 39.3, 39.3 |
| hemophilia A | 2 | 2 | 2 | 0 | 0 | 0 | 8.3, 8.3 |
| Gaucher disease | 7 | 11 | 6 | 2 | 3 | 0 | 4.8, 4.8 |
| Fabry disease | 16 | 33 | 24 | 7 | 2 | 0 | 23.9, 23.9 |
| alpha-mannosidosis | 18 | 32 | 8 | 4 | 20 | 9 | 19.6, 9.8 |
| achondroplasia | 14 | 35 | 30 | 5 | 0 | 0 | 22.2, 22.2 |
| adrenoleukodystrophy | 2 | 3 | 1 | 1 | 1 | 1 | 2.2, 1.1 |
| Friedreich ataxia | 3 | 3 | 1 | 1 | 1 | 1 | 5.3, 3.5 |

- **The 11 joins lost.** Alpha-mannosidosis: macroglossia and dysostosis multiplex (mucopolysaccharidoses, MPS I),
  atypical behaviour (MPS IIIA), hypotonia (GM2 gangliosidoses), frontal bossing (pycnodysostosis, achondroplasia),
  pneumonia (common variable immunodeficiency, therapy-induced immunosuppression), scoliosis and skeletal dysplasia
  (Morquio syndrome), craniofacial hyperostosis (Paget disease of bone, craniometaphyseal dysplasia).
  Adrenoleukodystrophy: hyperpigmentation of the skin (autoimmune polyglandular syndrome type II). Friedreich ataxia:
  optic atrophy (LHON and dominant optic atrophy).
- **Why alpha-mannosidosis.** Its skeletal and immune steps are named for what the disease shares with others, and
  the search for "storage causes kyphosis" finds the mucopolysaccharidoses, whose storage is glycosaminoglycans,
  not alpha-mannosidosis's oligosaccharides. Even oligosacchariduria rests partly on beta-mannosidosis (it keeps a
  quote about alpha-mannosidosis itself).
- **Joins that survive on a second quote.** Kyphosis, thoracolumbar kyphosis, open bite and hip dysplasia each have
  an MPS or pycnodysostosis quote and a second whose sentence states the cause with no disease named (for example
  "vertebral body hypoplasia, wedging, and anterolisthesis ... result in a thoracolumbar kyphosis", from an MPS
  review). Gaucher's thrombocytopenia, Fabry's heart failure and left ventricular hypertrophy, and aHUS's
  thrombocytopenia and anuria likewise keep a general quote.
- **The line is the sentence, not the paper.** Judged by the paper's disease instead (a general sentence in a paper
  on COVID-19, sepsis or immune TTP counts as other), atypical HUS would fall to 16 of 21 (76.2 percent; it loses
  thrombocytopenia, decreased factor B and decreased C3, all on general mechanism sentences) and alpha-mannosidosis
  to 6. That reading throws away sound general statements, so the proposed line reads the sentence.
- **Cautions.** One reader, no second read; the borderline calls are the deficiency states (factor H or factor I
  deficiency read as a mechanism, not another disease) and the sentences that name no disease inside a paper on
  one. No join was changed: the D5 rule is Dan's.

    uv run python scripts/diseases/other_disease_quotes.py            # table and the joins lost
    uv run python scripts/diseases/other_disease_quotes.py --write    # also rewrite other_disease_quotes.tsv
    uv run python scripts/diseases/other_disease_quotes.py --unread   # quotes still needing a read (JSON lines)

## G3.15u: alpha-mannosidosis's own sentences for the 9 joins on other diseases

**None found: 0 of the 9 symptoms joined only on sentences about other diseases (G3.15s) gains a sound sentence about
alpha-mannosidosis.** Symptoms stay 18 of 92 (19.6 percent) under today's D5 and 9 of 92 (9.8 percent) under the
proposed line, as before.

The 9 links (8 in `alpha_mannosidosis_links.json`, frontal bossing in `alpha_mannosidosis_symptom_links.json`) gain
`query_filter: ("alpha-mannosidosis" OR "alpha mannosidosis" OR "α-mannosidosis" OR MAN2B1)`, ANDed to every query
(1,348 Europe PMC papers match it). Frontal bossing's seed papers already settled it (G3.15p), so a new
`--search-anyway` flag runs the search on a settled link. Pending route, subagents only: 9 Opus query calls, 36 Opus
extraction calls, 11 Haiku checks, then an Opus recheck of the 11 new quotes (earlier quotes kept, `--keep-earlier`,
their Opus verdicts cached).

| | papers read | new quotes | new quotes Opus-sound |
|---|---|---|---|
| 9 links | 221 (24 a link, 29 for frontal bossing with its seeds) | 11 | 0 |

- **The disease's own papers list its features; they do not say what causes them.** 7 of the 11 new quotes are
  lists ("Osteo-skeletal abnormalities in alpha-mannosidosis include multiple dysostoses, ... scoliosis", PMID
  42553539; "craniofacial dysmorphism (macroglossia)", 40427026; "cranial hyperostosis" among first signs, 37791705).
  Opus turned each down as a feature list with no cause named. That is D5's point working, not a checker miss: a
  sentence that the disease has a sign does not say the storage step causes it.
- **The rest:** pneumonia, "may indicate ... phagocytic deficiency", with pneumonia only beside sepsis as a cause of
  death (35871018); skeletal dysmorphisms "might easily be viewed as the results of excessive undegraded substrates"
  (33459519, hedged and about lysosomal storage diseases in general, not sound); skeletal abnormalities such as scoliosis
  "further impair mobility" (39926434: scoliosis as a cause, not an effect); frontal bossing from achondroplasia again (38791606).
- **Atypical behaviour and hypotonia found no new quote** in 24 filtered papers each.
- **What this means for D5.** If Dan takes the proposed line, these 9 joins go and the papers on alpha-mannosidosis
  itself cannot bring them back through the grouping steps; a chain would need a mechanism sentence such papers do
  not write. The general sentences (`general` in `other_disease_quotes.tsv`) are the route left: a quote on
  glycoprotein or lysosomal storage in bone or brain in general.

    # after adding query_filter to the 9 links
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/alpha_mannosidosis_links.json --ids IDS \
        --out data/evidence/alpha_mannosidosis/links --searcher-model opus --extractor-model opus --checker-model haiku \
        --keep-earlier --rejected data/evidence/alpha_mannosidosis/rejected.tsv --link-workers 4 --pending FILE
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/alpha_mannosidosis_symptom_links.json \
        --ids skeletalAndCraniofacialStorageManifestations__frontalBossing --search-anyway \
        --out data/evidence/alpha_mannosidosis/symptoms --searcher-model opus --extractor-model opus \
        --checker-model haiku --keep-earlier --rejected data/evidence/alpha_mannosidosis/symptoms-rejected.tsv --pending FILE
    # then `check --checker-model opus` on each whole marks.tsv into opus/ and symptoms-opus/ (cached verdicts stay),
    # `review --recheck` and `skeleton_chains.py` as in G3.15p, and
    uv run python scripts/diseases/other_disease_quotes.py --disease alpha_mannosidosis

## G3.15n: achondroplasia, the modelled symptoms not joined

**Achondroplasia's lowest share 22.2 to 28.6 percent (symptoms 14 to 18 of 63).** Macrocephaly, frontal bossing,
thoracolumbar kyphosis and anteverted nares join, all from impaired endochondral ossification. Gene 1 of 1,
treatment 1 of 1 and steps 9 of 11 as before.

- **Hand links first.** 9 of the 14 modelled, unjoined symptoms had no link (G3.15t), so no rerun could reach them.
  8 hand links (`"hand": true`, as G3.15m's four) where a step fits: impaired endochondral ossification to
  macrocephaly, frontal bossing, parietal bossing, thoracolumbar kyphosis, lumbar hyperlordosis and anteverted nares;
  cranial-base and vertebral synchondrosis dysplasia to anteverted nares and floppy infant (hypotonia through foramen
  magnum compression). Knee and hip hypermobility got none: no step explains joint laxity. Seeds were the papers whose
  earlier quotes name the sign, plus HPO and Orphanet's cited papers (`symptom_seed_papers.py seed`).
- **`symptom_seed_papers.py` now sees hand links** (`hand_symptom_links`, matched by the claim's Lean target). Before,
  it read only DisMech's links, so `seed achondroplasia` added 0 papers to the hand links; after, 35 papers on 12 links.
- **Search.** The 5 linked symptoms and the 7 new links rerun with an Opus extractor and checker (`run
  --keep-earlier`, 24 papers beyond the seeds, pending route, Opus subagents): 4 rounds, 62 model calls, 7 to 30
  papers a link, 11 new quotes. The eighth link (ossification to anteverted nares) was added after the search on a
  turned-down quote and read on its seed only (`--max-papers 0`).

| link | papers | sound | kept quote (D5: names the symptom) |
|---|---|---|---|
| ossification to macrocephaly | 10 | 3 | "mutant mice exhibited macrocephaly and shortened limbs due to retarded endochondral bone growth" (10587515, mouse); "macrocephaly ... all attributable to defective endochondral ossification" (42232456); "thereby impairing endochondral ossification ... Clinically, this manifests as ... macrocephaly with frontal bossing" (42306228) |
| ossification to frontal bossing | 8 | 1 | 42306228, the same sentence |
| ossification to thoracolumbar kyphosis | 7 | 1 | "caused by reduced endochondral ossification resulting in ... skeletal deformities, including thoracolumbar kyphosis (TLK)" (41783511) |
| ossification to anteverted nares (hand, after the search) | 1 | 1 | "midface hypoplasia ... due to inhibition of endochondral ossification ... The underdeveloped cartilaginous bones of the midface also result in a concave nasal bridge and a short anteverted nose" (41340868) |

- **D5 read (lead, Opus 5.5):** all 6 new sound quotes name the symptom itself ("short anteverted nose" is a
  plain synonym of anteverted nares) and give impaired ossification as the cause; all kept. `other_disease_quotes.py`
  sorts all 6 as about achondroplasia by text, so none needed a hand read; no join rests on another disease.
- **Still short.** Parietal bossing and lumbar hyperlordosis (28 and 29 papers, 0 quotes: papers list them, never
  with a cause). Cervical spinal canal stenosis (29 papers, 6 quotes, 0 sound: the quotes say "spinal stenosis" or
  "canal encroachment", not cervical; D5). Floppy infant: one quote gives "severe hypotonia" in babies as a sign of
  foramen magnum stenosis, which the model holds as a symptom, not a step, so no link from it exists. Anteverted nares
  from the cranial base: Opus turned it down for naming the midface bones, which led to the ossification hand link.
  Limited elbow extension, short middle and proximal phalanges (28 to 29 papers, 0 quotes) and thoracic hypoplasia
  (29 papers, 1 quote on Jeune syndrome) found nothing.
- *Cautions.* Every new join rests on reviews except the mouse paper; 42232456 and 42306228 list features after one
  cause, as G3.15m noted. One reader.

    uv run python scripts/diseases/symptom_seed_papers.py measure
    uv run python scripts/diseases/symptom_seed_papers.py seed achondroplasia
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/achondroplasia_links.json \
        --ids <the 12 links> --out data/evidence/achondroplasia/links --searcher-model opus --checker-model opus \
        --keep-earlier --rejected data/evidence/achondroplasia/rejected.tsv --recheck data/evidence/achondroplasia/opus \
        --link-workers 3 --pending FILE --lean BioLean/Lib/Diseases/Achondroplasia/Statements.lean
    # then review --recheck, skeleton_chains.py as in G3.15b, and other_disease_quotes.py --write
    # (only the achondroplasia rows of other_disease_quotes.tsv kept; the Gaucher rows it adds are G3.15w's)

## G3.15w: Gaucher disease, its unread other-disease quotes

`other_disease_quotes.py --unread` listed 7 Gaucher quotes with no read row (of the 17 PR 167 left out of
`other_disease_quotes.tsv`; the other 10 name Gaucher disease in the text or were read before). Opus 5.5 read each
sentence into `data/diseases/joins/other_disease_reads.tsv` (reader `opus-5.5 (G3.15w)`):

| symptom | PMID | about | why |
|---|---|---|---|
| osteopenia | 42458565 | general | bone loss from an osteoblast-osteoclast imbalance; "this condition" is osteoporosis, read as the phenotype (HP:0000939, a kind of osteopenia), not another disease's own sign. Borderline; osteopenia also has a Gaucher quote, so the call changes nothing |
| seizure | 41622484 | general | neuronal loss and gliosis drive epileptic discharges; Lafora disease named only as one example |
| global developmental delay | 39525762 | other (mucopolysaccharidoses) | a class that does not hold Gaucher disease |
| global developmental delay | 42123674 | general | neurodegeneration in children causes developmental delay, across diseases |
| thrombocytopenia | 32293205 | other (sarcoidosis) | cytopenias in sarcoidosis |
| thrombocytopenia | 43175145 | other (chronic liver disease) | sequestration in chronic liver disease |
| anemia | 42290801 | general | hypersplenism causes cytopenias in general |

Gaucher disease now has 28 listed quotes on its 10 joined symptoms: 16 name it, 6 general, 6 other, 0 unread. **No
Gaucher join rests only on other-disease quotes**, so under the proposed D5 line (G3.15s) its symptoms stay 10 of 147
(6.8 percent). Across the small diseases the strict rule still removes 10 joins: alpha-mannosidosis 18 to 9 of 92 and
Friedreich ataxia 4 to 3 of 57 (adrenoleukodystrophy no longer loses one since G3.15o).

## G3.15x survey: skeleton symptoms on a narrower HPO term than the checklist's

Option (b) of the G3.15x question lets a join to a skeleton symptom count for every checklist term that is its strict
HPO is_a ancestor (`hp.obo` v2026-12-09, the release of the checklists' `phenotype.hpoa`). The survey added those
mappings in memory and reran `g3.evaluate_disease`; no file or measure changed. 189 pairs (skeleton term, checklist
ancestor) across 11 diseases with a symptom checklist and a model; 56 pairs have a child not yet joined.

| disease | symptoms now | under (b) | steps | lowest share | checklist terms gained (via) |
|---|---|---|---|---|---|
| adrenoleukodystrophy | 2/92 (2.2) | 6/92 (6.5) | 3 to 5 of 10 | 2.2 to 6.5 | spastic paraplegia and spasticity (progressive spastic paraplegia), abnormality of adrenal physiology (adrenal insufficiency), abnormal skin pigmentation (hyperpigmentation) |
| Gaucher disease | 10/147 (6.8) | 16/147 (10.9) | 16 to 17 of 21 | 6.8 to 10.9 | spasticity, hypertonia (progressive spasticity), abnormality of the skeletal system, abnormal bone structure (osteopenia), increased circulating immunoglobulin (paraproteinemia), abnormality of movement (myoclonus) |
| achondroplasia | 18/63 (28.6) | 22/63 (34.9) | 9 to 10 of 11 | 28.6 to 34.9 | kyphosis (thoracolumbar kyphosis), hearing impairment (conductive), disproportionate short stature (short-limb, rhizomelia), abnormal midface morphology (midface retrusion) |
| Friedreich ataxia | 4/57 (7.0) | 6/57 (10.5) | 6 of 9 | 7.0 to 10.5 | cardiomyopathy, abnormality of the cardiovascular system (hypertrophic cardiomyopathy) |
| rheumatoid arthritis | 13/36 (36.1) | 15/36 (41.7) | 13 of 16 | 34.7 (genes) | limitation of joint mobility (joint stiffness), autoimmunity (rheumatoid factor positive) |
| sickle cell disease | 11/28 (39.3) | 13/28 (46.4) | 7 of 7 | 0 (genes, treatments) | renal insufficiency (chronic kidney disease), stroke (ischemic stroke) |
| hemophilia A | 2/24 (8.3) | 3/24 (12.5) | 3 of 6 | 0 | abnormal bleeding (menorrhagia) |
| atypical HUS | 19/21 (90.5) | 20/21 (95.2) | 8 of 8 | 90.5 to 95.2 | abnormality of blood and blood-forming tissues (thrombocytopenia) |
| Fabry disease | 17/67 (25.4) | 18/67 (26.9) | 15 of 18 | 25.4 to 26.9 | mucosal telangiectasiae (conjunctival telangiectasia) |
| alpha-mannosidosis | 18/92 (19.6) | 19/92 (20.7) | 5 of 5 | 19.6 to 20.7 | abnormal skeletal morphology (macrocephaly; 22 skeleton terms sit under it) |
| Parkinson's, Rett syndrome, cystinosis | | no gain | | | |

Type 2 diabetes and asthma have no such pair. (b) gains 24 checklist terms in all and G3's count stays at 1 small
disease. 8 of the 24 are broad "abnormality of" groupings (skeletal system, skeletal morphology, bone structure,
blood, cardiovascular system, movement, adrenal physiology, skin pigmentation): HPO's true-path rule makes them sound,
but they are joined by any one narrow sign. The coordinator's estimate for adrenoleukodystrophy under (b), 2 to 3 of
92, counted only spastic paraplegia; spasticity, adrenal physiology and skin pigmentation also come in.

## G3.15x: a skeleton symptom whose sound quote names the checklist's term

**Adrenoleukodystrophy's lowest share 2.2 to 3.3 percent (symptoms 2 to 3 of 92; steps 3 to 5 of 10).** Four other
skeletons gain one symptom each by the same rule: Gaucher disease 6.8 to 7.5 (10 to 11 of 147), achondroplasia
28.6 to 30.2 (18 to 19 of 63; steps 9 to 10 of 11, its ceiling), Friedreich ataxia 7.0 to 8.8 (4 to 5 of 57),
cystinosis symptoms 28 to 29 of 92 (lowest stays 0: gene and treatment unjoined). G3's count stays 2 small. No Lean
file changed: each gain is one row in `data/diseases/mappings/<slug>.tsv` and a `mapping_file` in `lean_models.json`.

**The rule used (not the G3.15x question's option (b)).** A joined skeleton symptom counts for a checklist term when
the link's sound quote names that term in its own words, as the D5 audit already reads quotes. This does not depend
on the HPO hierarchy, so it is narrower than (b) (true-path: any ancestor) and needs no ruling from Dan; it can go up
(spasticity), down (sensory neuropathy) or sideways (diabetes mellitus).

- **Adrenoleukodystrophy: HP:0007199 (progressive spastic paraparesis), not HP:0001258 (spastic paraplegia).** The
  link (AMN spinal cord axonopathy to the skeleton's HP:0007020, progressive spastic paraplegia) has one sound quote
  of 5, and it, like the 4 unsound ones, says paraparesis: "Neurological symptoms include a progressive ataxic gait
  and spastic paraparesis and most probably reflect the degeneration of long spinal cord axons" (PMID 30050403).
  HPO defines paraparesis as partial and paraplegia as complete loss of lower-limb movement (hp-base v2026-12-09), so
  HP:0001258 would rest on DisMech's choice of term, not on the quote. HP:0001258 is left to the G3.15x question.
  The coordinator's test (both terms, 4 of 92) overcounted by that one.
- **Gaucher disease: HP:0001257 (spasticity)** from HP:0002191 (progressive spasticity): "weakness and spasticity
  due to involvement of white matter tracts" (PMID 22647656, a general lysosomal storage sentence already read in
  `other_disease_reads.tsv`). Hypertonia, also an ancestor, is not named.
- **Achondroplasia: HP:0003498 (disproportionate short stature)** from HP:0008873 (disproportionate short-limb short
  stature): "... rhizomelic shortening of the limbs, leading to disproportionate short stature" (PMID 42028063).
  Rhizomelia is named only as a cause, so it is not mapped.
- **Friedreich ataxia: HP:0000763 (sensory neuropathy)** from HP:0009830 (peripheral neuropathy, not on the
  checklist): "Progressive destruction of dorsal root ganglia accounts for ... neuropathy of sensory nerves" (PMID
  23334592). Not sensory axonal neuropathy (HP:0003390): no quote says axonal.
- **Cystinosis: HP:0000819 (diabetes mellitus)** from HP:0012093 (abnormality of endocrine pancreas physiology, not
  on the checklist): both sound quotes name it, "Diabetes mellitus (DM) is a prominent complication of cystinosis ...
  This results from progressive cystine accumulation in beta cells of the pancreas" (PMID 40369127).

**The scan.** Every joined skeleton symptom (a qualifying chain ends on it) whose HPO term is not a kept checklist
term, against kept checklist terms that are its HPO ancestor, descendant or sibling: 37 such symptoms over 11
diseases, 17 with a related checklist term. Besides the 5 above:

- already covered by another entity: sickle cell stroke (HP:0001297), Fabry renal insufficiency (HP:0000083);
- left for the G3.15x question, as the quote names only the narrower term: Gaucher increased circulating
  immunoglobulin (quotes say monoclonal gammopathy), and the groupings: aHUS abnormality of blood (schistocytosis),
  alpha-mannosidosis abnormal skeletal morphology (macrocephaly) and recurrent infections (recurrent respiratory
  infections; its one sound quote is about inborn errors of immunity), Parkinson's gait disturbance (freezing of gait);
- judgement calls, not mapped: alpha-mannosidosis open bite (HP:0010807; the quote lists "anterior open bite ...
  and malocclusion" as "the result of both soft tissue infiltration and skeletal abnormalities", a list of findings,
  as Fabry's cataract quote in G3.15o); achondroplasia recurrent otitis media (HP:0000403; the quote says "recurrent
  upper airway infections and chronic middle ear effusion", not otitis media);
- descendants a quote does not name: Fabry pain's (abdominal pain, arthralgia, myalgia, chronic pain), Fabry stroke's
  transient ischemic attack, achondroplasia's rhizomelia and neonatal short-limb short stature.

The scan was a one-off script over `g3.load_lean_disease_model` and hp-base.obo, not kept; redo it when a skeleton
gains a symptom chain.

## G3.8r: rheumatoid arthritis, the 47 unjoined genes

**Why each is short (2026-12-14, before any search).** Genes are RA's lowest share, 25 of 72 (34.7 percent; D12's
Open Targets list at 0.7). Symptoms are 13 of 36, treatments 26 of 33, steps 13 of 16. "Placed" means a curated
(non-IEA) human GO process annotation reaches a step (`gene_steps.tsv`, G3.17); "routes" are G3.17k's
`gene_routes.tsv` (IEA, Reactome, GO-CAM). "Known mechanism" is what the protein is known to do in the immune
system, written before any search, and the step it would fit.

| gene | Open Targets score | why short | known mechanism, the step it would fit |
|---|---:|---|---|
| IL23R | 0.88 | placed, 1 paper on step 1 and 1 on step 2 | G3.8f, 48 papers each, Haiku checker only; Th17 expansion (step 1) |
| CCR6 | 0.82 | placed, contested: 1 for, 2 against | PR 112 review: its quotes are Th17 recruitment, not activation (step 1) |
| PADI2 | 0.78 | placed by hand (step 12), 1 paper | PR 112 review took its IPF lung quote off |
| MACIR | 0.80 | placed (IBA, step 2), 0 papers in 39 | restrains macrophage cytokines; 3 quotes turned down as association |
| IL13 | 0.72 | placed (NAS, step 2), 0 for, 1 against | 1 quote in 48 papers; an anti-inflammatory sign is contested in RA |
| CLNK | 0.80 | placed (IBA, step 15), no link | mast cell adaptor; no RA step fits well |
| IL2RA | 0.91 | IEA only (step 14), Reactome step 14 | CD25, the IL-2 receptor that Tregs need; deficiency gives autoimmunity: lowers step 1 |
| RASGRP1 | 0.89 | IEA only (step 14) | TCR-to-Ras signalling in thymocytes; loss gives both immune deficiency and autoimmunity: sign unclear |
| CD226 | 0.75 | IEA only (steps 2, 5, 9) | DNAM-1 costimulation of T and NK cells: step 1, weak literature |
| TNFRSF1A | 0.75 | no step placement (broad only) | TNFR1, the TNF receptor that activates canonical NF-kB (SIGNOR TNF and NF-kB pathways): raises step 9 |
| CD40 | 0.95 | no step placement (broad only) | CD40 ligation activates NF-kB in B cells, dendritic cells and synovial fibroblasts (SIGNOR non-canonical NF-kB): raises step 9 |
| NFKBIE | 0.86 | no step placement, no curated process route | IkB-epsilon holds NF-kB in the cytoplasm: lowers step 9 |
| TNIP1 | 0.74 | no step placement (broad only) | ABIN-1, an A20-binding inhibitor of NF-kB; mutant mice get autoimmune arthritis: lowers step 9 |
| IFNGR2 | 0.76 | no step placement (broad only) | IFN-gamma receptor chain, signals through JAK1, JAK2 and STAT1 (SIGNOR Crohn lymphocyte pathway): raises step 8 |
| IFNAR2 | 0.73 | no step placement (broad only) | type I IFN receptor chain, signals through JAK1, TYK2, STAT1 and STAT2: raises step 8 |
| SH2B3 | 0.94 | no step placement (broad only) | LNK, an adaptor that damps JAK2 signalling: lowers step 8 |
| BCL2L11 | 0.80 | no step placement | BIM deletes autoreactive lymphocytes; Bim knockout mice get autoimmunity: lowers step 1 |
| TAGAP | 0.78 | no step placement | a T-cell RhoGAP; reported to drive Th17 differentiation: raises step 1, one lab |
| UBASH3A | 0.89 | no step placement (broad only) | STS-2 damps TCR signalling: lowers step 1, mostly type 1 diabetes work |
| BLK | 0.84 | no step placement (broad only) | B-cell receptor kinase: raises step 11, weak |
| PLCL2 | 0.84 | no step placement (broad only) | damps B-cell receptor signalling in mice: lowers step 11, one lab |
| TNFSF15 | 0.71 | no step placement | TL1A raises Th1 and Th17 cytokines: step 2, moderate |
| CCL21 | 0.71 | no step placement (broad only) | CCR7 ligand; T-cell homing, ectopic lymphoid tissue: step 2 or 15, moderate |
| NCF2 | 0.70 | no step placement (broad only) | p67phox of the NADPH oxidase, which NET formation needs: raises step 10; but Ncf1-deficient rodents get worse arthritis, so contested for RA |
| LBH | 0.88 | no step placement | in RA synovial fibroblasts, sets the cell cycle: step 6, sign unclear |
| CD83 | 0.83 | no step placement (broad only) | activation marker of dendritic and T cells: sign unclear |
| FCRL3 | 0.85 | no step placement (broad only) | Fc receptor-like on B cells and Tregs: sign unclear |
| ERAP1 | 0.74 | no step placement (broad only) | trims MHC class I peptides: no RA step |
| FLT3 | 0.81 | no step placement (broad only) | dendritic cell development: no RA step |
| SPRED2 | 0.76 | no step placement | damps Ras-ERK: no RA step |
| ARID5B | 0.86 | no step placement (broad only) | chromatin; T-cell metabolism reports: no clear step |
| GPR35 | 0.71 | no step placement (broad only) | orphan receptor in gut epithelium: no RA step |
| ITPR3 | 0.81 | no step placement (GO-CAM near 14) | IP3 receptor, calcium release: no clear step |
| B3GNT2 | 0.79 | no step placement | poly-LacNAc on lymphocyte receptors: no clear step |
| SYNGR1 | 0.89 | no step placement (Reactome broad only) | synaptogyrin, a synaptic vesicle protein: no immune role |
| SUOX | 0.87 | no curated step | sulfite oxidase; at the IKZF4 locus on 12q13 |
| AFF3, RTKN2, FAM8A1, MMEL1, NRSN1 | 0.70 to 0.81 | no step placement | no known immune mechanism |
| ANKRD55, TMEM151B, C1orf141 | 0.71 to 0.79 | no curated process | no known function; ANKRD55 sits at the IL6ST locus, C1orf141 at IL23R's |
| RAD51B, AARS2, DRC5 | 0.70 to 0.79 | no step placement | DNA repair, mitochondrial tRNA charging, cilia: no immune role |

5 are placed and searched but short (IL23R, PADI2, MACIR, IL13 below the bar; CCR6 contested), 4 have only IEA or
IBA placement (CLNK, IL2RA, RASGRP1, CD226), and 38 have no step placement.

**Step out (rule 4).** Imports place none of the 38 with no step placement except as noted.
- *Reactome and GO-CAM*: G3.17k's `gene_routes.tsv` already ran both for RA. Reactome reaches a step for IL2RA
  (step 14, IL-2 signalling) and SYNGR1 and PADI2 (step 15, by a broad pathway); GO-CAM reaches none (ITPR3 lands
  near step 14 only).
- *SIGNOR* has no RA pathway (149 pathways, fetched 2026-12-14). Its NF-kB canonical, NF-kB non-canonical, TNF-alpha,
  T-cell activation, Toll-like receptor, IL-6, innate immune and Crohn's disease pathways name 3 of the 47:
  TNFRSF1A (NF-kB canonical, TNF-alpha), CD40 (NF-kB non-canonical) and IFNGR2 (Crohn's lymphocyte). All three fit
  steps the model has (9, 9 and 8).
- *Curated GO*: as in the table; the credible steps come from what the proteins are known to do.
- *One new step?* No. The genes with a known mechanism fit steps the model has: NF-kB activation (step 9:
  TNFRSF1A, CD40, NFKBIE, TNIP1), JAK/STAT signalling (step 8: IFNGR2, IFNAR2, SH2B3), the autoimmune response
  (step 1: IL2RA, BCL2L11, TAGAP, UBASH3A, CD226) and B-cell responses (step 11: BLK, PLCL2). A step for antigen
  presentation would take only ERAP1 and FLT3, weakly.

**Ceiling under D12.** 25 joined, 5 placed and short, 9 strong hand placements (steps 1, 8, 9), and about 10 with a
moderate or one-lab mechanism (TAGAP, UBASH3A, CD226, BLK, PLCL2, TNFSF15, CCL21, NCF2, LBH, CLNK) make at most 49 of
72 (68 percent). The other 23 have no known mechanism on an RA step, so RA, like Parkinson's (G3.17s), cannot reach
90 percent on genes under D12's Open Targets list at 0.7 (65 of 72 would need 16 of those 23).

**The batch: genes 25 to 36 of 72 (34.7 to 50.0 percent).** RA's lowest share moves 34.7 to 36.1 percent, now set by
symptoms (13 of 36). Treatments (26 of 33) and steps (13 of 16) are unchanged.

- *Which 11.* The 9 strong hand placements, one decision row each (`gene_link_decisions.tsv`; entities in
  `JoinEntities.lean`): TNFRSF1A and CD40 raise NF-kB activation, NFKBIE and TNIP1 lower it (step 9); IFNGR2 and
  IFNAR2 raise cytokine-mediated JAK/STAT signalling, SH2B3 lowers it (step 8); IL2RA and BCL2L11 lower the autoimmune
  response (step 1). Each meaning says what counts as the step (for step 9, cytokine output without NF-kB named does
  not). And G3.8m's recheck: Opus checked all 61 earlier quotes of IL23R (both links), IL13, MACIR, PADI2 and CCR6, which
  joins IL23R and PADI2.
- *Search (2026-12-14), pending route, all Opus:* the lead wrote the queries (4 a link); Opus 5.5 subagents read up
  to 48 papers a link (63 extraction calls in batches of 6) and checked every quote (115 calls). One check batch was
  stopped by a safety classifier and the lead answered its 15 calls. Europe PMC timed out once; the cached rerun
  went on. 23 to 24 quotes for CD40 and TNFRSF1A, 3 for IFNGR2.
- *Rule 5 sample (Haiku against Opus), the 61 earlier quotes:* the Haiku checker had called 6 sound, Opus called 40.
  So Haiku is not good enough as the only checker here either (as G3.15p found).
- *The lead read every Opus-sound quote for the gene and the step.* All on the 9 new links stand. Of the recheck,
  17 were turned down (`rejected.tsv`): 11 CCR6 quotes on Th17 trafficking or disease severity, kept out under PR
  112's reading of the target (T-cell activation or differentiation, not recruitment), and 6 PADI2 quotes on
  citrullination outside a mucosa (synovial fibroblasts, macrophages, microglia, myelin, a citrullinome, and the
  smoking paper 18413445, whose citrullinated proteins are in the alveoli, lung parenchyma, as PR 112 ruled).

| gene | step | papers for | against | the quotes, in short |
|---|---|---:|---:|---|
| **TNFRSF1A** | 9 | 15 | 0 | TNFR1 variants impair NF-kB activation after TNF (43037062); TNFRSF1A knockdown blocks NF-kB activation in renal tubular cells (42121010); TNFR1 nanobodies block TNF-induced NF-kB reporter activity (43132826); TNF-driven NF-kB in RA synovial fibroblasts (42506979); reviews |
| **CD40** | 9 | 14 | 0 | mutating CD40's juxtamembrane lysines impairs CD40L-induced NF-kB activation (42458059); NEMO links CD40 to NF-kB in B cells (42533086); CD40L degrades TRAF3 to drive non-canonical NF-kB (41587214); reviews naming CD40 as a non-canonical NF-kB receptor |
| **NFKBIE** | 9 | 8 | 0 | NFKBIE knockout releases RelA to the nucleus (41986344); IkB-epsilon loss activates NF-kB in CLL cells (38575671); IkB-epsilon-deficient B cells have more NF-kB activation (41545700); reviews |
| **SH2B3** | 8 | 14 | 1 | Lnk-/- CD8 T cells and cDC1 have more STAT3 phosphorylation (42519390, 41027725); LNK loss raises JAK-STAT signalling in eosinophils (43074785); inactivating SH2B3 mutations in MPN (42161666, 42731102, 43107356); reviews. Against: LNK binds gp130 and drives STAT3 in glioblastoma cells (41858757, the same review also supports) |
| **IFNAR2** | 8 | 6 | 0 | Ifnar2 knockout cells lose ISRE reporter activation (43041536); reviews: IFNAR1/IFNAR2 activate JAK1, TYK2 and STATs |
| **BCL2L11** | 1 | 6 | 1 | Bim deficiency predisposes mice to autoimmunity (42935787) and SLE (41492852); BIM is needed to delete autoreactive thymocytes (42941850, 42344906, 41465366, 42023717). Against: BIM-deficient T cells escape deletion yet do not cause autoimmune disease (39824797) |
| **TNIP1** | 9 | 4 | 1 | TNIP1 with TNFAIP3 inhibits p65 nuclear translocation (41479556); ABIN-1 overexpression inhibits TNF- and IL-1-induced NF-kB (39996775); ABIN-1 alterations give hyperactive NF-kB (41714924); a GWAS review. Against: a citing sentence that TNIP1 activates NF-kB (42714762) |
| **IL2RA** | 1 | 3 | 0 | loss-of-function IL2RA variants cause early-onset autoimmunity and a breakdown of tolerance (41694357); CD25 deficiency is an IPEX-like syndrome with autoimmunity (43047365); reduced IL-2R signalling impairs Tregs and accelerates type 1 diabetes in NOD mice and humans (42740916) |
| **IFNGR2** | 8 | 2 | 0 | a truncated IFNGR2 impairs JAK-STAT signalling (42450175); IFNGR2 haploinsufficiency impairs STAT phosphorylation (42183200) |
| **IL23R** | 2 | 5 | 0 | iNKT cells respond to IL-23 through IL-23R and secrete IL-17 (42112876); IL-23R signalling drives IL-17, IL-22 and IFN-gamma (43032036); IL-23R risk variants raise IL-17 (42539675); IL-23 binding IL-23R on Th17 cells induces IL-17A (41536464); a screen lists IL23R among type III cytokine regulators (42267671). Its autoimmune link has 7 papers too |
| **PADI2** | 12 | 2 | 0 | exogenous PAD2 raises epithelial protein citrullination in HT29 colon cells (42939670); PAD2 citrullination disrupts mucosal immune homeostasis (42960441, a review) |

- **Still short:** CCR6 (0 for after the PR 112 reading, 2 against), IL13 (its one Haiku refute is unsound to Opus: 0
  and 0) and MACIR (0 for, 1 against: MACIR silencing lowers IL-6 in macrophages, 43089359, the opposite sign).
- **Cautions.** PADI2 joins on two weak papers: a colon cell line, not a mucosa in vivo, and a review sentence. The
  join link meaning names lung as a mucosal site while PR 112 turned down lung parenchyma; that is worth one ruling.
  Most supporting papers for the 9 new genes are reviews or work outside RA (MPN for SH2B3, CLL for NFKBIE, type 1
  diabetes and SLE for IL2RA and BCL2L11); the meanings allow any cell type or autoimmune disease. No person has
  checked the marks.
- **Chains:** 118 gene chains (113 before), new ones from IFNGR2, IFNAR2 and SH2B3 through JAK/STAT to CRP, and from
  IL2RA and BCL2L11 through the autoimmune response to synovitis. NF-kB (step 9) still has no symptom link, so the 4
  step-9 genes join but chain to no symptom. IL13's quote-less chains give way to MACIR's (render order only).
- **Ceiling.** 36 joined. 10 more have a moderate or one-lab mechanism (TAGAP, UBASH3A, CD226, BLK, PLCL2, TNFSF15,
  CCL21, NCF2, LBH, CLNK), and CCR6, IL13 and MACIR are searched and short. At most 49 of 72 (68 percent). RA cannot
  reach 90 percent on genes under D12's Open Targets list at 0.7.

Rerun (cached, so free):

    L=data/evidence/rheumatoid_arthritis_join_links.json; D=data/evidence/rheumatoid_arthritis/joins
    R=BioLean/Lib/Diseases/RheumatoidArthritis
    IDS=G-TNFRSF1A,G-CD40,G-NFKBIE,G-TNIP1,G-IFNGR2,G-IFNAR2,G-SH2B3,G-IL2RA,G-BCL2L11
    uv run python scripts/evidence/link_evidence.py run --links $L --out $D --searcher-model opus --checker-model opus \
        --rejected $D/rejected.tsv --pending FILE --lean $R/JoinStatements.lean --max-papers 48 --ids $IDS --link-workers 3
    awk -F'\t' 'NR==1 || $2 ~ /^G-(IL23R|IL23R-autoimmune|IL13|MACIR|PADI2|CCR6)$/' $D/marks.tsv > QUOTES
    uv run python scripts/evidence/link_evidence.py check --links $L --quotes QUOTES \
        --ids G-IL23R,G-IL23R-autoimmune,G-IL13,G-MACIR,G-PADI2,G-CCR6 --out OUT --checker-model opus --pending FILE
    # OUT/marks.tsv's rows replace those 6 links' rows in $D-opus/marks.tsv
    uv run python scripts/evidence/link_evidence.py review --links $L --out $D --recheck $D-opus \
        --rejected $D/rejected.tsv --lean $R/JoinStatements.lean
    # then render_joins.py and render_step_chains.py as in "G3.8f"

## G3.8s: rheumatoid arthritis, the 10 genes with a moderate or one-lab mechanism

**Genes 36 to 41 of 72 (50.0 to 56.9 percent). RA's lowest share moves from 50.0 percent (genes) to 52.8 percent
(symptoms, 19 of 36); genes, treatments (26 of 33) and steps (13 of 16) are unchanged otherwise.**

G3.8r's ceiling list named 10 checklist genes with a moderate or one-lab RA mechanism and no curated GO row on a step.
Each was placed by hand on the step its protein is reported to act on, one decision row in `gene_link_decisions.tsv`
(entities in `JoinEntities.lean`), sign on the gene's normal product (G3.8's convention):

| gene | step | sign | mechanism placed on |
|---|---|---|---|
| TAGAP | 1 Autoimmune Response | raises | a T-cell RhoGAP reported to drive Th17 differentiation |
| UBASH3A | 1 Autoimmune Response | lowers | STS-2 damps TCR signalling; loss gives autoimmunity |
| CD226 | 1 Autoimmune Response | raises | DNAM-1 costimulates T and NK cells |
| BLK | 11 B Cell and Plasma Cell Responses | raises | B-cell-receptor Src kinase |
| PLCL2 | 11 B Cell and Plasma Cell Responses | lowers | damps B-cell-receptor signalling |
| TNFSF15 | 2 Inflammatory Cytokine Production | raises | TL1A raises Th1/Th17 cytokine output |
| CCL21 | 2 Inflammatory Cytokine Production | raises | CCR7 ligand; T-cell homing, ectopic lymphoid tissue |
| NCF2 | 10 Neutrophil Extracellular Trap Formation | raises | p67phox of the NADPH oxidase NETs need (kept to NET formation; contested for RA elsewhere) |
| LBH | 6 Synovial Hyperplasia | lowers | restrains FLS cell cycle; knockdown raises proliferation |
| CLNK | 15 Synovial Cellular Heterogeneity | raises | SLP-76-family immunoreceptor adaptor; no RA step fits well |

**Search (2026-12-16), claude-CLI route (the login works again):** the Opus searcher wrote the queries and the Opus
extractor read up to 48 papers a link; a Haiku checker marked every quote, then an Opus recheck (`check
--checker-model opus`) re-marked all 47 matched quotes. The lead read every Opus-sound supporting quote against the
link's meaning before counting it. Europe PMC was mid-outage (503s) through the run, so some papers fell back to their
abstract. The Opus recheck kept 38 of 47 sound and is the count below (Haiku had called 35 sound across the ten).

| gene | step | papers | sound-support papers (Opus) | against | joins |
|---|---|---:|---:|---:|---|
| **TNFSF15** | 2 | 38 | 11 | 0 | yes; TL1A raises IFN-γ/IL-17/GM-CSF output across IBD, EAE, asthma, GvHD and RA (RA-specific: 40507829) |
| **UBASH3A** | 1 | 44 | 4 | 0 | yes; Sts-2 loss worsens EAE, CIA and colitis (40707988, 41091129, 37240179, 39679790) |
| **TAGAP** | 1 | 36 | 2 | 2 | yes, contested; 2 for Th17/EAE and RA (28462950, 39998561) vs 2 gut papers where TAGAP *restrains* Th17 (36704549, 41058702) |
| **PLCL2** | 11 | 39 | 2 | 0 | yes; PLCL2-null B cells are hyper-proliferative (35126281, 15747061) |
| **LBH** | 6 | 48 | 2 | 0 | yes; both quotes (42178582, 32849810) name LBH lowering FLS proliferation, both citing the one Ekwall primary |
| BLK | 11 | 48 | 1 | 2 | no; 1 supporting paper (42336993) says BLK drives BCR activation, but 2 papers say Blk-knockout mice make *more* B-1a cells and anti-dsDNA (42183278, 34638804), the opposite sign |
| CD226 | 1 | 37 | 1 | 0 | no; 1 paper (39945256, EAE) |
| CCL21 | 2 | 39 | 1 | 0 | no; 1 RA paper (42840471: CCL21 raises macrophage IL-6/IL-23) |
| NCF2 | 10 | 48 | 1 | 0 | no; 2 sound quotes but both from one paper (40696520, NCF2 knockdown lowers NETs), so 1 distinct paper |
| CLNK | 15 | 48 | 0 | 0 | no; its one quote is a bare "positive regulator of immune response signalling", no step named causally |

**Joined (5): TAGAP, UBASH3A, PLCL2, TNFSF15, LBH** — about half, as G3.8r expected. All 5 are in the covered list.

**Cautions (no person has checked the marks).** TAGAP joins at the bar but is genuinely contested: the two supporting
papers (a Stanford EAE study and an RA review) say TAGAP promotes Th17, while two gut studies say TAGAP deficiency
*increases* Th17 and worsens colitis — a one-lab split, counted because 2 sound supporting papers meet the bar.
LBH's two quotes are both review/secondary sentences tracing to the single Ekwall FLS study (the PADI2 caution of
G3.8r); PLCL2's two likewise rest on one lab's knockout plus a review of it. BLK did not join only because its one
pro-activation paper is outweighed by two Blk-knockout autoimmunity papers of the opposite sign; a person may want to
decide whether BLK's step or sign is right (its lupus-like knockout phenotype suggests BLK may *lower*, not raise, B-cell
autoreactivity). The meanings allow any cell type or autoimmune disease, as G3.8r's did.

**Ceiling.** 41 joined. The 5 short here (BLK, CD226, CCL21, NCF2, CLNK) and CCR6, IL13, MACIR (searched and short,
G3.8t) leave the realised ceiling near 41 of 72; the other 23 genes have no known mechanism on an RA step (G3.8r), so
RA still cannot reach 90 percent on genes under D12's Open Targets list at 0.7.

Rerun (cached, so free):

    L=data/evidence/rheumatoid_arthritis_join_links.json; D=data/evidence/rheumatoid_arthritis/joins
    R=BioLean/Lib/Diseases/RheumatoidArthritis
    IDS=G-TAGAP,G-UBASH3A,G-CD226,G-BLK,G-PLCL2,G-TNFSF15,G-CCL21,G-NCF2,G-LBH,G-CLNK
    uv run python scripts/evidence/link_evidence.py run --links $L --out $D --searcher-model opus --extractor-model opus \
        --checker-model haiku --rejected $D/rejected.tsv --lean $R/JoinStatements.lean --max-papers 48 --ids $IDS --link-workers 3
    awk -F'\t' 'NR==1 || $2 ~ /^G-(TAGAP|UBASH3A|CD226|BLK|PLCL2|TNFSF15|CCL21|NCF2|LBH|CLNK)$/' $D/marks.tsv > QUOTES
    uv run python scripts/evidence/link_evidence.py check --links $L --quotes QUOTES --ids $IDS \
        --out $D-opus-g3.8s --checker-model opus
    uv run python scripts/evidence/link_evidence.py review --links $L --out $D --recheck $D-opus-g3.8s \
        --rejected $D/rejected.tsv --lean $R/JoinStatements.lean
    # then render_joins.py and render_step_chains.py as in "G3.8f"; scripts/dev/lake.sh build the Chains module; g3.py

## G3.12h: sickle cell disease and hemophilia A, genes and treatments

**Both lowest shares leave 0 percent. Sickle cell disease: genes 0 to 1 of 1, treatments 0 to 7 of 7; lowest 0 to
39.3 percent (now set by symptoms, 11 of 28). Hemophilia A: genes 0 to 1 of 1, treatments 0 to 17 of 19 (89.5
percent); lowest 0 to 8.3 percent (now set by symptoms, 2 of 24).** G3.12f had signed and searched the DisMech step
links for both; their genes (HBB, F8) and treatments (7, 19) had no join link, so both lowest shares sat at 0. This
task adds G3.8/G3.12e join links: one per checklist gene and treatment, joining it to the skeleton step it acts on.

Route as G3.12e: the `claude` CLI directly (it works again), Opus the searcher and extractor (queries + reads 24
papers a link), Haiku the checker, then Opus rechecks every Haiku-sound quote. Drug entities carry their ChEMBL
compound id as `CHEMBL.COMPOUND:<id>` in `JoinEntities.lean`; the coverage script matches a drug by that id and a
gene by its HGNC id. Gene links follow G3.8's sign convention (the statement is about the gene's normal product).
Small disease: 1 sound paper a link.

| | links | papers | Haiku sound | Opus kept | links joined |
|---|---|---|---|---|---|
| sickle cell (1 gene, 7 drugs) | 8 | 24 each | 39 | 39 | 8 of 8 |
| hemophilia A (1 gene, 19 drugs) | 20 | 24 each | 71 | 69 | 18 of 20 |

- **Sickle cell** (`data/evidence/sickle_cell_disease_join_links.json`, `JoinStatements.lean`, `Joins.lean`,
  `JoinEntities.lean`). HBB on step 1 (its sickle product, HbS, polymerises): raises hemoglobin polymerization, 10
  papers. Treatments, all joined: voxelotor, hydroxyurea, lovotibeglogene autotemcel and exagamglogene autotemcel
  lower hemoglobin polymerization (step 1; voxelotor stabilises oxy-Hb, hydroxyurea and exa-cel raise HbF, lovo-cel
  adds anti-sickling βA-T87Q); crizanlizumab lowers endothelial activation and leukocyte recruitment (step 4,
  anti-P-selectin); L-glutamine lowers chronic hemolysis (step 6, oxidative stress); deferiprone lowers chronic organ
  damage (step 7, iron chelation). Opus kept all 39 Haiku-sound quotes.
- **Hemophilia A** (`data/evidence/hemophilia_a_join_links.json`, same four files). F8 on step 1: lowers factor VIII
  deficiency (its product is factor VIII), 2 papers. Treatments by mechanism: the 14 factor VIII replacement,
  stabilising (von Willebrand factor) and gene-therapy (valoctocogene roxaparvovec) products lower factor VIII
  deficiency (step 1); emicizumab lowers intrinsic tenase dysfunction (step 5, it bridges FIXa and FX for the missing
  FVIIIa); eptacog alfa, eptacog beta and marstacimab raise thrombin generation (step 3, bypassing/rebalancing agents);
  tranexamic acid lowers defective TAFI activation and premature fibrinolysis (step 4, antifibrinolytic).
- **Two hemophilia A treatments not joined.** Octocog alfa (full-length recombinant factor VIII) found no Haiku-sound
  quote in 24 papers: its papers name Advate/Kogenate and bleed rates, not "octocog alfa is a factor VIII". Eptacog
  beta (activated) had one Haiku-sound quote that Opus turned down (it named rFVIIa in general, not eptacog beta). So
  treatments reach 17 of 19; both are reachable with a wider search (see Next step). Opus also dropped 1 of 3 human
  coagulation factor VIII quotes, which still has 2.
- **Cautions.** The gene sign convention makes F8 read "F8 lowers factor viii deficiency" and the replacement drugs
  "X lowers factor viii deficiency". The step-3 entity is GO:0007596 blood coagulation, so the bypassing agents read
  "X raises thrombin generation". No person has checked these marks.

Rerun (cached, so free):

    for S in sickle_cell_disease hemophilia_a; do
      D=data/evidence/$S; L=data/evidence/${S}_join_links.json
      LEAN=BioLean/Lib/Diseases/$( [ $S = sickle_cell_disease ] && echo SickleCellDisease || echo HemophiliaA )
      uv run python scripts/evidence/link_evidence.py run --links $L --out $D/joins --rejected $D/joins/rejected.tsv \
          --searcher-model opus --extractor-model opus --checker-model haiku --keep-earlier --max-papers 24 \
          --link-workers 4 --lean $LEAN/JoinStatements.lean
      uv run python scripts/evidence/link_evidence.py check --links $L --quotes $D/joins/haiku-sound.tsv \
          --out $D/joins-opus --checker-model opus       # haiku-sound.tsv: the sound=yes rows of $D/joins/marks.tsv
      uv run python scripts/evidence/link_evidence.py review --links $L --out $D/joins --recheck $D/joins-opus \
          --rejected $D/joins/rejected.tsv --lean $LEAN/JoinStatements.lean
      uv run python scripts/diseases/render_joins.py $L $LEAN/JoinStatements.lean $LEAN/Joins.lean
      uv run python scripts/coverage/g3.py --disease $S
    done
## G3.10e: rheumatoid arthritis, the Felty-syndrome infections as symptom-to-symptom links

**The idea.** 8 of RA's unjoined checklist symptoms are the infections of Felty syndrome (recurrent infections,
respiratory infections, pneumonia, sinusitis, otitis media, pharyngitis, rhinitis, immunodeficiency). None follows from
a DisMech step; all follow from the low neutrophil count, which is itself a symptom joined since G3.10d (B cell and
plasma cell responses raise a decreased neutrophil count, 3 papers). So each is a symptom-to-symptom link
*neutropenia raises <infection>*, chained onto the neutropenia derivation by `viaPhenotype`, exactly as G3.13 chains
Parkinson's signs onto a step derivation:

    def join_neutropenia_recurrentInfections :=
      viaPhenotype (join_bCells_neutropenia) (lit neutropenia_recurrentInfections)

so `scripts/coverage/g3.py` reaches the infection from the model (B cells to neutropenia to the infection) and counts
it when both links hold 2 sound quotes. Entities in `SymptomEntities.lean`; the 8 links are in
`data/evidence/rheumatoid_arthritis_symptom_links.json` with `lean.via = {rule: viaPhenotype, from: join_bCells_neutropenia}`
and no `dismech_step`. No core change, no new rule.

**Search (2026-12-16), pending route, all Opus** (the `claude` CLI login is still expired, Blocked on Dan): the lead
wrote the queries (4 to 6 a link, for and against), Opus subagents read the papers for quotes (batches of 4) and checked
every matched quote (the checker, not Haiku, since G3.15p showed Haiku alone is not good enough), and the lead read every
Opus-sound quote against D5. 24 papers a link first, then papers 25 to 48 for the 6 still short. The meaning (D5): the
quote must name neutropenia (a low, reduced, decreased or deficient neutrophil count, neutropenia, agranulocytosis or
granulocytopenia) and the infection itself, and say the first causes, predisposes to or underlies the second.

| | before (G3.8r) | after |
|---|---|---|
| symptoms at the 2-paper bar | 13 of 36 (36.1 percent) | **17 of 36 (47.2 percent)** |
| rheumatoid arthritis's lowest share | 36.1 percent (symptoms) | **47.2 percent (symptoms)** |

- **Joined (4):** recurrent infections (7 papers: severe/chronic/congenital neutropenia and agranulocytosis all named as
  predisposing to frequent or recurrent infection), immunodeficiency (4 papers: neutropenia named as the principal cause
  of impaired host defence, or as constituting a primary immunodeficiency), recurrent respiratory infections (3: neutropenia
  raises lung/lower-respiratory-tract infection), sinusitis (2: prolonged neutropenia lowers fungal clearance in the sinus
  cavities; a case of neutropenia with invasive fungal sinusitis). Genes (36 of 72), treatments (26 of 33) and steps
  (13 of 16) are unchanged, so symptoms set the lowest share.
- **One paper short (2):** recurrent pneumonia (1: severe neutropenia raises the likelihood of pneumonia among opportunistic
  infections) and chronic otitis media (1: chemotherapy-induced neutropenia predisposed to mastoid and middle-ear infection).
- **None (2):** rhinitis (0 sound; the one neutropenia paper names fungal sinusitis, a neighbouring site) and recurrent
  pharyngitis (0 after the lead turned down the one quote, which names gingival ulceration, a different oral site, not the
  throat).
- **Lead turn-downs (`symptoms/rejected.tsv`):** pharyngitis 41709350 (gingival ulceration, not pharyngitis) and sinusitis
  41523889 (a logistic-regression odds ratio for recalcitrant acute rhinosinusitis, an association, not a causal statement).
- **Cautions.** Nearly all kept quotes are from 2026 reviews or case reports, and the causal literature tying neutropenia to
  one named infection is thin for the narrower ENT terms. The quotes draw on severe chronic, congenital and drug-induced
  neutropenia as well as Felty syndrome: the meaning allows neutropenia of any cause, since the neutropenia-to-infection
  step is the same biology. No person has checked the marks.
- **The other 3 unjoined symptoms (a step or the disease itself), not touched here:** autoimmunity (HP:0002960, = step 1
  Autoimmune Response), the term "Rheumatoid arthritis" (HP:0001370), and abnormality of tumour necrosis factor secretion
  (step 2; not in the counted 36). g3.py counts a symptom only at the end of a derivation, so a model node or the disease
  label cannot be counted without a mapping-row rule. Question left under Blocked on Dan.

Rerun (cached, so free):

    L=data/evidence/rheumatoid_arthritis_symptom_links.json; D=data/evidence/rheumatoid_arthritis/symptoms
    R=BioLean/Lib/Diseases/RheumatoidArthritis
    IDS=S-recurrentInfections,S-recurrentRespiratoryInfections,S-recurrentPneumonia,S-sinusitis,S-chronicOtitisMedia,S-recurrentPharyngitis,S-rhinitis,S-immunodeficiency
    uv run python scripts/evidence/link_evidence.py run --links $L --out $D --searcher-model opus --checker-model opus \
        --rejected $D/rejected.tsv --lean $R/SymptomStatements.lean --max-papers 48 --keep-earlier --ids $IDS --link-workers 3
    uv run python scripts/evidence/link_evidence.py review --links $L --out $D --rejected $D/rejected.tsv \
        --lean $R/SymptomStatements.lean
    uv run python scripts/diseases/render_joins.py $L $R/SymptomStatements.lean $R/SymptomJoins.lean
    scripts/dev/lake.sh build BioLean.Lib.Diseases.RheumatoidArthritis.SymptomJoins
    uv run python scripts/coverage/g3.py --disease rheumatoid_arthritis

## G3.12m: sickle cell disease, the last symptoms

**Sickle cell symptoms 11 to 24 of 28 (39.3 to 85.7 percent). Genes 1 of 1, treatments 7 of 7 and steps 7 of 7 were
already full, so symptoms set the lowest share and sickle cell does not count for G3 yet (G3 small stays 1 of 100).**
The search reached 26 of 28 (92.9 percent); the landing audit (below) turned down the only quote on chest pain and on
iron deficiency anaemia.

**Three parts.** (1) The 6 DisMech links G3.12f left with no quote: chest pain, priapism, chronic hemolytic anemia,
reticulocytosis, jaundice and erythrocyte dehydration to chronic hemolysis (avascular necrosis was already joined, PR
130). (2) Jaundice's meaning tightened (G3.12i): the quote must name jaundice, icterus or yellowing itself; raised
bilirubin, hyperbilirubinaemia or bilirubin gallstones alone no longer count. The other five meanings got D5 lines
too (chest pain listed as a sign of acute chest syndrome does not count; haemolysis or nitric oxide depletion is a
different route to priapism). (3) The 13 checklist symptoms with no link, placed and seed-read as G3.15c did:
`symptom_placement.py links sickle_cell_disease` placed 5 by HPO is_a (stroke under ischemic stroke, hemolytic anemia
under chronic hemolytic anemia, abdominal pain under pain, renal insufficiency under chronic kidney disease, recurrent
bacterial infections under recurrent infections); the other 8 had no import route, so a person placed them
(`symptom_placement.HAND`, new, `placed_by: hand (G3.12m): <mechanism>`): hematuria and hepatomegaly on
vaso-occlusion, hypertension and iron deficiency anemia on chronic hemolysis, increased total leukocyte count on chronic
hemolysis and on abnormality of the spleen, target cells on abnormality of the spleen, increased red cell sickling
tendency on hemoglobin polymerization, and cardiomegaly on chronic hemolytic anemia. A link may now start at a
skeleton symptom; `skeleton_chains.py` chains it by `viaPhenotype` (as G3.10e's neutropenia links). Every meaning was
written by hand with D5's line. `symptom_seed_papers.py` now takes sickle cell too (`seed` added Orphanet's 5 papers
to 9 links); 2 links that no earlier paper names by label got the papers of the skeleton link that shares their
mechanism (`HAND_SEEDS`).

**Route.** The `claude` CLI direct: Opus extraction, Haiku checker, then an Opus check of every found quote (not only
the Haiku-sound ones), then the lead's D5 read. The 6 DisMech links: `--keep-earlier --max-papers 48` (24 read
before). The 14 placed links: seeds first (`--max-papers 0`), then `--max-papers 24 --keep-earlier` for the 7 with
nothing. Model calls cost about $14.

| link | papers read | quotes | Opus sound | kept papers |
|---|---|---|---|---|
| jaundice | 4 (seeds settled it) | 5 | 1 | 1 (20301551) |
| chest pain | 51 | 6 | 2 | 0 (38738097, a case report, turned down at landing) |
| priapism (not on the 28) | 39 | 8 | 2 | 2 |
| chronic hemolytic anemia | 4 (seeds) | 4 | 1 | 1 (20301551) |
| reticulocytosis | 51 | 11 | 4 | 4 |
| dehydration to chronic hemolysis (step) | 46 | 6 | 1 | 1 (42145778) |
| renal insufficiency | 3 (seeds) | 2 | 2 | 1 |
| hematuria | 6 (seeds) | 3 | 3 | 3 |
| hypertension | 30 | 4 | 3 | 2 |
| stroke | 6 (seeds) | 3 | 1 | 1 |
| cardiomegaly (from chronic hemolytic anemia) | 25 | 2 | 2 | 1 |
| hemolytic anemia | 10 (seeds) | 2 | 2 | 2 |
| iron deficiency anemia | 32 | 3 | 1 for, 2 against | 0 for (41658679 turned down at landing), 1 against |
| increased total leukocyte count, from chronic hemolysis | 33 | 1 | 0 | 0 |
| increased total leukocyte count, from abnormality of the spleen | 33 | 4 | 1 | 1 (39415287) |
| abdominal pain | 29 | 3 | 0 | 0 |
| hepatomegaly | 5 (seeds) | 4 | 1 | 1 |
| recurrent bacterial infections | 6 (seeds) | 5 | 5 | 5 |
| increased red cell sickling tendency | 6 (seeds) | 8 | 7 | 5 |
| target cells | 30 | 1 | 0 | 0 |

- **The lead's D5 read turned down 2 Opus-sound quotes.** Chest pain: "Pain arising from thoracic bone infarction
  (ribs, sternum, and thoracic spine)" (29279787) names pain and an infarct site, never chest pain; thoracic spine pain
  is back pain (`rejected.tsv`). Renal insufficiency: "End-stage renal disease (glomerulosclerosis) ... are
  manifestations of ... obstructive vasculopathy" (16267411) names a narrower term (`symptoms-rejected.tsv`). Both
  links keep another paper.
- **Opus read every quote, not only Haiku's sound ones, and that joined 2 symptoms Haiku alone would have missed:**
  chest pain (the case report) and increased total leukocyte count (splenectomy), where Haiku had marked nothing sound.
  It also found further sound quotes on hematuria (2), hypertension, priapism and recurrent bacterial infections. With
  Haiku alone sickle cell would have sat at 24 of 28 before the landing audit (23 after). Haiku called 2 quotes sound that Opus turned down (reticulocytosis as a
  marker of haemolysis, the reverse direction; a drug lowering dense cells and haemolysis side by side).
- **Iron deficiency anemia was contested (as the search left it; the landing audit below turned the PNH quote down).** For: a PNH case ("recurrent iron-deficiency anemia likely reflected chronic
  hemoglobin and iron loss through hemoglobinuria", 41658679), which names haemoglobinuria, the urinary product of
  intravascular haemolysis, not haemolysis itself. Against: a 2025 review on sickle cell disease (40047486) that
  credits chronic haemolysis, and the iron it frees, with *protecting* against iron deficiency anemia. G3 counts the
  link (1 paper for, as the small-disease bar asks), and the verdict reads contested. A reader who holds that an
  other-disease quote not naming haemolysis should not carry the link takes sickle cell to 89.3 percent.
- **Cautions.** Jaundice and chronic hemolytic anemia rest on one sentence of the GeneReviews sickle cell entry
  (20301551, "Chronic hemolysis can result in varying degrees of anemia, jaundice, ..."); hemolytic anemia and chronic
  hemolytic anemia accept "anaemia" when the quote says haemolysis causes it (a haemolytic anaemia by definition).
  Cardiomegaly's quote is about chronic anaemia in hereditary spherocytosis; leukocytosis's is about splenectomy in
  general; both are allowed by their meanings ("in sickle cell disease or in general"). Chest pain rested on a case
  report's "presumed to be secondary to an acute vaso-occlusive crisis". Increased red cell sickling tendency is the
  checklist's name for what step 2 (red blood cell sickling) is; its link restates step 1 to step 2. No person has
  checked the marks.
- **Landing audit (PR 195) turned down 2 single-paper joins** (`rejected.tsv`, `symptoms-rejected.tsv`).
  *Iron deficiency anaemia:* the one quote is about a PNH patient ("likely reflected chronic hemoglobin and iron loss
  through hemoglobinuria", 41658679). The link's meaning is set in sickle cell disease and, unlike cardiomegaly's and
  leukocytosis's, does not add "or in general"; the quote is hedged; and the only sickle cell paper, a systematic
  review (40047486), says chronic haemolysis protects against iron deficiency anaemia in sickle cell disease. This
  rests on the meaning as written, not on G3.15s (whether a sentence about another disease may join), which stays
  open for Dan. *Chest pain:* the one quote is a case report on calvarial infarcts whose team "presumed" the chest pain
  was "secondary to an acute vaso-occlusive crisis" (38738097). A working assumption about one patient is weaker than
  the hedged general mechanisms G3.13f and G3.16e kept, and it names no site, while the meaning asks for vaso-occlusion
  or infarction of the lung, ribs or sternum (the lead had already turned down 29279787 for the site without chest
  pain). *Kept after reading:* jaundice and chronic haemolytic anaemia rest on one GeneReviews sentence (20301551,
  "Chronic hemolysis can result in varying degrees of anemia, jaundice, ..."), which names each symptom itself and
  gives haemolysis as the cause in sickle cell disease.
- **Not joined (2): abdominal pain and target cells.** Abdominal pain's papers list it among vaso-occlusive pains or
  in a hepatic crisis case, never as caused by abdominal vaso-occlusion in so many words (29 papers). Target cells'
  one quote uses them to diagnose hyposplenism (30 papers). The chronic hemolysis to leukocytosis link found nothing
  (33 papers); leukocytosis is joined through the spleen.
- **Found on the way.** `claude -p PROMPT` passed the prompt as one argument, so an extraction call over six full-text
  papers failed with "Argument list too long" (Linux caps one argument at 128 KiB). `biolean/model_calls.claude_cli`
  now sends it on stdin; cached answers are unchanged (the key is the prompt, not the command).

**Ceiling.** 28 of 28 if abdominal pain, target cells, chest pain and iron deficiency anaemia join (G3.12n). Next: abdominal pain needs a quote such as "mesenteric
vaso-occlusion causes abdominal pain" (seed reviews of the abdominal crisis, `ABSTRACT:"abdominal crisis" AND sickle`);
target cells need a hyposplenism or HbSC paper that gives their cause. Either at `--max-papers 48 --keep-earlier`.

    uv run python scripts/diseases/symptom_placement.py links sickle_cell_disease   # keeps hand-written meanings
    uv run python scripts/diseases/symptom_seed_papers.py measure && uv run python scripts/diseases/symptom_seed_papers.py seed sickle_cell_disease
    S=sickle_cell_disease D=data/evidence/$S L=BioLean/Lib/Diseases/SickleCellDisease
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/${S}_symptom_links.json --out $D/symptoms \
        --searcher-model opus --extractor-model opus --checker-model haiku --max-papers 0 --lean $L/SymptomStatements.lean
    # then --ids (the links still short) --keep-earlier --max-papers 24; the 6 DisMech links: --links ${S}_links.json
    #   --out $D/links --rejected $D/rejected.tsv --keep-earlier --max-papers 48 --lean $L/Statements.lean
    uv run python scripts/evidence/link_evidence.py check --links data/evidence/${S}_symptom_links.json \
        --quotes $D/symptoms/marks.tsv --out $D/symptoms-opus --checker-model opus   # every quote, not only Haiku-sound
    uv run python scripts/evidence/link_evidence.py review --links data/evidence/${S}_symptom_links.json --out $D/symptoms \
        --recheck $D/symptoms-opus --rejected $D/symptoms-rejected.tsv --lean $L/SymptomStatements.lean
    uv run python scripts/diseases/skeleton_chains.py data/evidence/${S}_links.json $L/Statements.lean $L/Chains.lean \
        data/evidence/${S}_symptom_links.json $L/SymptomStatements.lean

## G3.15b: cystinosis, signed and searched

**Symptoms 0 to 28 of 92 (30.4 percent), steps 0 to 7 of 7. Gene (CTNS, 0 of 1) and treatment (cysteamine, 0 of 1,
not in the model) stay 0, so the lowest share stays 0.** Seventh of the 8 G3.15 skeletons searched; Rett syndrome is
the last. Ceiling for symptoms on this skeleton: 44 of 92 (the checklist symptoms the model has a link to).

**Before the search** (PR branch `t3/cystinosis-skeleton-search`, 2026-12-14). Signs and each step's one term checked,
no change. All 64 meanings written by hand: the compound steps ("Proximal tubule cell dysfunction and renal Fanconi
syndrome", "Electrolyte wasting, rickets, and growth failure", "Intralysosomal cystine accumulation and lysosomal
dysfunction") let any part name the step, with the list and same-words rules of PR 152, and where the target repeats
part of the step's name (renal Fanconi syndrome, renal tubular dysfunction, renal insufficiency) the meaning names
which part must carry the first end. Every symptom meaning carries D5's line.

**Search.** Opus queries and extraction, Haiku checker, through the `claude` CLI (not subagents); `"need": 1`; 7 links
have a DisMech seed. The first run (2026-12-14) cached round 1's queries but its Europe PMC reads ran past the 2-hour
tool limit. This run fetched Europe PMC alone first (`--pending`, so no model call raced it; about 10 minutes, a few
503s retried), then ran the 235 waiting model calls. 24 papers a link, 262 quotes (211 from full text). Cost: search
$34.46, Opus recheck $7.95.

| | quotes sound | links with a sound supporting quote |
|---|---|---|
| Haiku | 117 of 262 | 39 of 64 |
| Opus recheck of all 262 | 176 (175 supporting, 1 refuting) | 42 of 64 |
| after the lead's D5 audit | 146 | 39 of 64 |

Opus kept 108 of Haiku's 117, dropped 9 and passed 68 that Haiku turned down. **The lead read all 176 and turned down
30** (`rejected.tsv`), most under D5: a narrower term (hypophosphatemic rickets, disproportionate short stature,
primary hypothyroidism, primary hypogonadism, renal tubular acidosis, medullary nephrocalcinosis, end-stage renal
disease, low-molecular-weight or tubular proteinuria, albuminuria, reduced visual acuity); a sentence that does not
name the symptom (nephrogenic diabetes insipidus from "impairs the urinary concentrating mechanism", feeding
difficulties in a management sentence); one-patient readings (a case's low carnitine "compatible with" renal loss, one
case's osteomalacia); and a study-aim sentence. Three links lost their only quotes: feeding difficulties, nephrogenic
diabetes insipidus and renal tubular dysfunction (whose one quote named proximal tubule dysfunction, the first end's
own words).

- **Joined (28 checklist symptoms):** renal Fanconi syndrome, proteinuria, glycosuria, aminoaciduria,
  hyperphosphaturia, polydipsia, dehydration (proximal tubule step); rickets, osteomalacia, short stature, growth delay,
  hypophosphatemia, hypokalemia, hyponatremia, metabolic acidosis, nephrocalcinosis, kidney stone (electrolyte wasting
  step); renal insufficiency (progressive kidney failure); photophobia, corneal opacity, band keratopathy, visual
  impairment (corneal crystals); hypothyroidism, hypogonadism, myopathy, hepatomegaly, dysphagia, vomiting (extrarenal
  storage). Also stated but not on the checklist: malabsorption, portal hypertension, abnormal endocrine pancreas
  (impaired insulin secretion, as the meaning allows for a grouping term), low carnitine, renal tubular solute wasting.
- **All 7 steps are stated** and all 6 step-to-step links have a sound quote, so `skeleton_chains.py` derives 32 chains, every
  one from the root (CTNS deficiency).
- **One link is contested.** Lysosomal cystine storage to proximal tubule dysfunction has a sound supporting review
  (PMID 41596280) and a sound refuting mouse study: "the renal FS in cystinosis is due to cystinosin-specific function
  in the PTCs, and not due to the toxic impact of the cystine storage" (PMID 41876818, 2026). All 19 renal chains pass
  through this link. The refutation says cystinosin loss causes the tubulopathy by another route, so a direct link
  from CTNS deficiency to the proximal tubule step would hold under both papers; not added here.
- **Hedged quotes (flagged for Dan's open hedge question).** 5 checklist joins rest only on hedged quotes: band
  keratopathy ("can lead to", 41102237), visual impairment ("potential vision loss", 41102237), hepatomegaly
  ("presumed to be the cause", 38393360), hypogonadism ("presumed to be related to", 34944047) and vomiting ("potential
  underlying mechanisms include", 43016260). All are hedged general mechanisms, kept under today's practice (option
  b); a ruling that a hedge never counts (option a) makes symptoms 23 of 92 (25.0 percent). Malabsorption and low
  carnitine (not on the checklist) also rest on hedges. Myopathy rests on a treatment sentence (cysteamine "depletes
  the muscle parenchyma of cystine hereby reducing myopathy", 27102039).
- **Most renal and bone joins rest on other diseases.** The electrolyte wasting links are stated mostly for
  hypophosphatemic rickets, tumour-induced osteomalacia, renal tubular acidosis and Fanconi syndromes of other causes;
  the meanings allow "in general", as for the earlier diseases. The corneal and extrarenal links are stated for
  cystinosis.
- **Not reached** (checklist symptoms in the model with no sound quote): nephropathy, renal tubular dysfunction,
  retinopathy, delayed puberty, muscle weakness, failure to thrive, splenomegaly, constipation, hypocalcemia, elevated
  alkaline phosphatase, myopathic EMG, nephrogenic diabetes insipidus, feeding difficulties, aciduria, fatigue, type 1
  diabetes. Hypocalcemia's one Haiku-sound quote was turned down by Opus. The biomarker link to elevated leukocyte
  cystine (not on the checklist) has no sound quote.
- **Landing audit (PR 204, a second reader).** A sample of 10 kept quotes reread against D5: all 10 pass (the
  three step links CTNS to storage, storage to corneal crystals and tubule dysfunction to solute wasting; photophobia,
  hypokalemia twice, nephrocalcinosis, and two tubule-to-wasting step quotes). *Hedges, under option (b):* all 5
  hedge-only joins are general statements about cystinosis or its mechanism, none a guess about one patient, so all
  5 stay. Band keratopathy ("corneal crystal accumulation can lead to ... band-shaped keratopathy") and visual
  impairment ("potential vision loss if untreated") are general clinical statements in 41102237. Hepatomegaly's
  "presumed to be the cause of hepatomegaly ... in cystinosis" (38393360) is a review's reading of several case reports
  and cohorts, not of one case, unlike PR 195's "presumed" chest pain. Hypogonadism's "now presumed to be related to
  inflammation and fibrosis caused by cystine deposition" (34944047) is a field-wide view. Vomiting's "potential
  underlying mechanisms include ... cystine crystal deposition" (43016260) is the weakest: one of four listed causes.
  38393360's unhedged sentence ("GI sequelae, such as vomiting ... result from ... cystine crystal accumulation in the
  GI tract"), already kept for dysphagia, names vomiting too, so a quote row on the vomiting link would take it off
  the hedge list (G3.15z). *Contested link:* kept and counted, as G3.17q did for GPNMB and G3.8s (PR 191) for TAGAP:
  the statement carries both papers (supports 41596280, refutes 41876818), the link stays at the bar, and it is
  labelled contested here and on the board. Symptoms stay 28 of 92, steps 7 of 7.
- **Cautions.** 76 of the 146 kept quotes are from reviews, 52 human, 6 animal, 6 cell. No person has checked the marks.
- **Gene and treatment need join links** (G3.15e's route): CTNS, and cysteamine, which the skeleton does not name.

    uv run python scripts/evidence/link_evidence.py run --links data/evidence/cystinosis_links.json \
        --out data/evidence/cystinosis/links --searcher-model opus --checker-model haiku \
        --rejected data/evidence/cystinosis/rejected.tsv --link-workers 3 --workers 4 [--pending FILE]
    # all-quotes.tsv = links/marks.tsv as the search wrote it (every quote, not only Haiku-sound ones)
    uv run python scripts/evidence/link_evidence.py check --links data/evidence/cystinosis_links.json \
        --quotes data/evidence/cystinosis/all-quotes.tsv --out data/evidence/cystinosis/opus --checker-model opus --workers 4
    uv run python scripts/evidence/link_evidence.py review --links data/evidence/cystinosis_links.json \
        --out data/evidence/cystinosis/links --recheck data/evidence/cystinosis/opus \
        --rejected data/evidence/cystinosis/rejected.tsv --lean BioLean/Lib/Diseases/Cystinosis/Statements.lean
    uv run python scripts/diseases/skeleton_chains.py data/evidence/cystinosis_links.json \
        BioLean/Lib/Diseases/Cystinosis/Statements.lean BioLean/Lib/Diseases/Cystinosis/Chains.lean

## G3.12r-a: cystic fibrosis, gene and treatments

**Cystic fibrosis's lowest share 0 to 23.8 percent; symptoms (5 of 21) now set it.** CFTR joins (gene 0 to 1 of 1)
and 10 of the 11 drugs join (treatments 0 to 10 of 11; azithromycin has only a refuting quote). Steps stay 15 of 29.
Registered as G3.15z (links file, `JoinEntities.lean` with the 11 drugs, `CysticFibrosis.Joins` in `lakefile.toml`
and `lean_models.json`; the joins test covers cystic fibrosis).

| link | step | claim | basis |
|---|---|---|---|
| CFTR | 16, pancreatic duct obstruction (bicarbonate transport in pancreatic duct cells) | raises | `gene_steps.py links`: curated GO bicarbonate transport (IDA), sign from GO; the rule picks the most specific process step |
| ivacaftor, lumacaftor, tezacaftor | 1, CFTR dysfunction | lowers | ChEMBL: CFTR potentiator / stabiliser |
| dornase alfa, acetylcysteine | 6, mucus plugging | lowers | ChEMBL: DNA hydrolytic enzyme; mucolytic thiol |
| mannitol | 3, airway surface liquid depletion | lowers | osmotic agent (ChEMBL: unknown) |
| tobramycin, aztreonam, colistimethate, levofloxacin, azithromycin | 8, chronic bacterial infection | lowers | ChEMBL: bacterial ribosome, PBP, membrane, gyrase inhibitors |

**Search (2026-12-17), Europe PMC still 503, so every search went through the PubMed fallback (G3.19).** Opus queries
and extraction, Haiku checker, 12 papers a link (CFTR also read its 2 GO seeds), Opus recheck of all 61 quotes. Cost
$3.53 search, about $1.7 recheck. No quote was turned down by the lead.

| link | quotes | Opus sound | papers kept |
|---|---|---|---|
| CFTR | 9 | 6 | 4 |
| ivacaftor | 12 | 12 | 9 |
| lumacaftor | 9 | 7 | 6 |
| tezacaftor | 3 | 3 | 2 |
| dornase alfa | 7 | 5 | 5 |
| acetylcysteine | 7 | 3 | 2 for, 1 against (contested) |
| mannitol | 4 | 3 | 2 |
| tobramycin | 2 | 2 | 2 |
| aztreonam | 2 | 1 | 1 |
| colistimethate | 1 | 1 | 1 |
| levofloxacin | 4 | 3 | 3 |
| azithromycin | 1 | 1 | 0 for, 1 against |

- **Azithromycin unjoined.** The one sound quote is the Cochrane review's null result on eradication (37268599: "Adding
  azithromycin may make no difference to the number of participants eradicating P aeruginosa"). Its accepted role in
  CF is anti-inflammatory and anti-virulence, which step 8 reads only through Pseudomonas virulence; step 10
  (neutrophilic airway inflammation) may be the better step (G3.12r-b).
- **Weak passes, kept, for a person to check.** Acetylcysteine's two supporting quotes are not from CF (burn casts,
  29461292; COVID-19 aspirates with bromelain, 35272139) and its refuting quote is intubated adults (30409442).
  Colistimethate's only quote credits nebulised colistin given with oral ciprofloxacin (16023416, a review).
  Lumacaftor's and tezacaftor's quotes are mostly background sentences from modulator papers, not their own results.
- **Cautions.** PubMed relevance order, not Europe PMC's most-cited order; rerun once Europe PMC is back. No person has
  checked the marks.

Rerun (cached, so free), `S=cystic_fibrosis`, `M=CysticFibrosis`, then the G3.15i commands from `run` on:

    uv run python scripts/evidence/link_evidence.py run --links $L --out $D --searcher-model opus \
        --checker-model haiku --max-papers 12 --link-workers 4 --rejected $D/rejected.tsv

## G3.12r-b: cystic fibrosis, azithromycin's step and two weak passes

**Lowest share unchanged, 38.1 percent, set by symptoms (8 of 21); treatments stay 10 of 11 (90.9), azithromycin
still the one not covered.** Three things changed inside the model, none of them the floor.

- **Azithromycin: moved to step 10, still unjoined.** Its accepted role in cystic fibrosis is anti-inflammatory, not
  antibacterial, so the join link was moved from step 8 (chronic bacterial infection) to step 10 (neutrophilic airway
  inflammation) and the meaning rewritten to ask for a quote that azithromycin lowers airway neutrophilic inflammation
  in cystic fibrosis. Re-searched on the G3.24 fallback (Europe PMC search, PMC full text), 12 papers, Opus recheck:
  **0 quotes.** It stays modelled-but-uncovered, but now on the right step, so it no longer collects the refuting
  Cochrane quote (37268599, no difference in eradicating Pseudomonas) it had on step 8. That quote is gone; it was
  always the wrong objection, since azithromycin at CF doses is not meant to eradicate Pseudomonas.
- **The two weak passes a person was asked to read, firmed up by the Europe PMC refetch** (`--refetch-pubmed`
  replaced the earlier PubMed-order quotes). Acetylcysteine is no longer contested: its old refuting quote (intubated
  adults, 30409442) and its two non-CF supporting ones (burn casts, COVID BromAc) are replaced by four Opus-sound
  mucolytic-mechanism quotes — NAC breaks mucin disulphide bonds and lowers mucus viscosity (34208683, 42158130,
  26456916 conjunctival mucins, 43186345). Still none from cystic fibrosis, but the meaning asks only for the
  mucolytic mechanism, which these state plainly; the link needs 1 (small disease). Colistimethate now rests on a
  cystic-fibrosis quote (42807670, RCTs: inhaled colistin lowers bacterial density in CF) in place of the old
  colistin-plus-ciprofloxacin review sentence (16023416).

Opus recheck (every quote): acetylcysteine 4 of 5 sound, colistimethate 1 of 3 sound (the refutes and tolerance
sentences turned down), azithromycin 0. Read-outs: 57 links (58 before), 0 contested (1 before), 5 with a sound quote
against (7). Cost ~$1.1 (search $0.84, Opus recheck $0.24). No person has checked the new marks.

**Next step (Ready).** Azithromycin's anti-inflammatory evidence is real but was not reached at 12 papers; a deeper
search on step 10 (more papers, or sputum/BAL neutrophil and IL-8 terms) could join it. Acetylcysteine's and
colistimethate's quotes are still mostly from reviews and, for acetylcysteine, not from CF.

Rerun (cached), `L=data/evidence/cystic_fibrosis_join_links.json; D=data/evidence/cystic_fibrosis/joins`:

    uv run python scripts/evidence/link_evidence.py run --refetch-pubmed --searcher-model opus --checker-model haiku \
        --max-papers 12 --links $L --out $D --rejected $D/rejected.tsv \
        --ids T-azithromycin,T-acetylcysteine,T-colistimethate --link-workers 3
    uv run python scripts/evidence/link_evidence.py check --links $L --quotes $D/marks.tsv --out $D-opus \
        --checker-model opus --ids T-azithromycin,T-acetylcysteine,T-colistimethate
    uv run python scripts/evidence/link_evidence.py review --links $L --out $D --recheck $D-opus \
        --rejected $D/rejected.tsv --lean BioLean/Lib/Diseases/CysticFibrosis/JoinStatements.lean
    uv run python scripts/diseases/render_joins.py $L BioLean/Lib/Diseases/CysticFibrosis/JoinStatements.lean \
        BioLean/Lib/Diseases/CysticFibrosis/Joins.lean
    uv run python scripts/coverage/g3.py --disease cystic_fibrosis

## G3.12r-d: cystic fibrosis, the 13 uncovered symptoms (two mapping rows, seven hand placements)

**Cystic fibrosis's lowest share 38.1 to 57.1 percent (symptoms 8 to 12 of 21), still symptoms; steps 15 to 17 of 29
(58.6 percent) are now close behind.** Absent vas deferens, elevated sweat chloride, hyperpolarized nasal potential
difference and chronic lung disease join. Gene 1 of 1 and treatments 11 of 11 as before. 22 chains (18 before). The model now
holds 20 of the 21 (8 before); only hypercalciuria is unplaced.

**Step out (TODO rule 4).** Two terms needed no search, only a mapping row (`data/diseases/mappings/cystic_fibrosis.tsv`,
as G3.15ad-b did for bronchiectasis and malabsorption): absent vas deferens *is* the DisMech step Vas Deferens
Agenesis, already reached by a sound link from CFTR dysfunction, so it joins at once; the step Small-Airway
Obstruction is a kind of airway obstruction, so the symptom joins once a sound branch reaches that step
(`g3.step_symptom_reached`). None does yet: the link into it (mucus plugging -> small-airway obstruction) has no sound
quote, and no symptom link out of it found one either. HPO is_a placed recurrent pneumonia and recurrent bronchopulmonary infections under chronic
bacterial infection and clubbing under respiratory failure; anatomy placed the same infections under five more lung
steps (not searched: an anatomical neighbour is not a mechanism).

**The G3.23 proposer as a shortlist.** It ranks steps for the 11 terms no import places; of the 9 placed here (by hand
or mapping row), its top step matched the chosen step for 1 (diarrhea, fat malabsorption) and its top 3 for 2 (also
absent vas deferens). It cannot see the steps that carry the CF signs: sweat gland dysfunction leads to no checklist
symptom at all (both sweat terms scored only the root term's 0.04), and ENaC hyperabsorption, small-airway obstruction
and neutrophilic inflammation reach skeleton symptoms only several steps downstream, so busier steps outscore them. Same shape as Alzheimer's (G3.23): useless where the right step has no symptom yet. Hand placements
(`symptom_placement.HAND`): sweat chloride and salty skin under Sweat Gland Dysfunction; nasal potential difference
under ENaC Hyperactivity; FEF25-75 under Small-Airway Obstruction; FEV1 under Small-Airway Obstruction and Neutrophilic
Airway Inflammation; diarrhea under Fat Malabsorption; chronic lung disease under Neutrophilic Airway Inflammation.

**Seeds from known papers.** A Europe PMC abstract-sentence search (most-cited first, `"cystic fibrosis"` plus the
sign and step terms) found Quinton 1983 (6823316, perfused sweat ducts), Knowles 1981 and 1983 and a CF-mouse study
(7300874, 6853720, 7515571, nasal PD) and Sagel 2012 (22904182, sputum elastase and FEV1 decline), put in `HAND_SEEDS`.
Searched as G3.15ah-a (Opus queries and extraction, Haiku checker, 12 papers a link, PMC full text), 11 links (8 hand
links for the 7 hand terms, 3 is_a ones), then an Opus recheck of all 19 quotes and the lead's D5 read.

| link | quotes | Haiku sound | Opus sound | papers kept |
|---|---|---|---|---|
| Sweat Gland Dysfunction -> elevated sweat chloride | 3 | 0 | 2 | 1: 6823316 (seed) |
| ENaC Hyperactivity -> hyperpolarized nasal PD | 4 | 1 | 1 | 1: 21594779 (HPO's cited paper) |
| Neutrophilic Airway Inflammation -> chronic lung disease | 6 | 1 | 2 | 2: 32616918 (earlier quoted), 35197267 |
| the other 8 | 6 | 0 | 0 | 0 |

- **Sweat chloride.** Quinton 1983: "abnormally low Cl- permeability in cystic fibrosis leads to poor reabsorption of
  NaCl in the sweat duct, and hence to a high concentration of NaCl in the sweat". Turned down by the lead (D5,
  `symptoms-rejected.tsv`): 33296276, a conditional ("would result") about reduced ENaC absorption, not CFTR loss.
- **Nasal PD.** 21594779: "the basal PD in CF is much more negative due to increased ENaC activity". Opus turned the
  three seeds down: Knowles 1981 reports only the larger amiloride response; Knowles 1983 says excess Na+ transport
  "can account for" a raised PD in respiratory epithelia and offers low Cl- permeability as the alternative; the mouse
  study calls its raised nasal PD only "consistent with" raised Na+ transport.
- **Chronic lung disease.** 32616918: "These changes in airway pH, bacterial clearance, and inflammatory milieu
  facilitate chronic lung disease ... over the lifetime of the CF patient"; 35197267 (a NET review): "Neutrophilic
  inflammation has a key role in the pathophysiology of multiple chronic lung diseases", sound under "in general".
- **Short.** Clubbing: three quotes, all association with hypoxaemia, and none names respiratory failure. FEF25-75:
  "a decrease in FEF25-75 ... [is a] characteristic of small airway obstruction" (26996570), a definition, not a
  cause. FEV1 under either step, diarrhea, salty skin and recurrent bronchopulmonary infections: no quote at all.
  Recurrent pneumonia: two non-CF association sentences.
- **Seeding versus search.** 3 of the 4 sound papers were seeds (one hand seed, one HPO citation, one paper an earlier
  CF search quoted); the search added one, a general review. Seeding wins again, as in G3.12r-c.
- **Cautions.** No person has checked the marks. Three of the four joins rest on one paper (the small-disease bar).
  Cost: search $3.03, Opus recheck $0.51.

**Ceiling.** 12 of 21 now. A sound link out of Small-Airway Obstruction (to FEF25-75 or FEV1) joins that symptom;
airway obstruction also needs the link into the step (mucus plugging -> small-airway obstruction) to be sound; the spirometry and clubbing links need a causal sentence,
which the CF literature mostly states as correlation. Salty skin is named in textbooks more than abstracts.

Rerun (cached), `S=cystic_fibrosis; M=BioLean/Lib/Diseases/CysticFibrosis`, IDS = the 11 link ids above:

    uv run python scripts/diseases/symptom_placement.py links $S
    D=data/evidence/$S; L=data/evidence/${S}_symptom_links.json
    uv run python scripts/evidence/link_evidence.py run --links $L --out $D/symptoms --lean $M/SymptomStatements.lean \
        --searcher-model opus --extractor-model opus --checker-model haiku --rejected $D/symptoms-rejected.tsv \
        --max-papers 12 --link-workers 4 --workers 2 --full-text pmc --ids $IDS
    cp $D/symptoms/marks.tsv $D/symptoms-opus/all-quotes.tsv
    uv run python scripts/evidence/link_evidence.py check --links $L --quotes $D/symptoms-opus/all-quotes.tsv \
        --out $D/symptoms-opus --checker-model opus --workers 4 --full-text pmc
    uv run python scripts/evidence/link_evidence.py review --links $L --out $D/symptoms --recheck $D/symptoms-opus \
        --rejected $D/symptoms-rejected.tsv --lean $M/SymptomStatements.lean
    uv run python scripts/diseases/skeleton_chains.py data/evidence/${S}_links.json $M/Statements.lean $M/Chains.lean \
        $L $M/SymptomStatements.lean

## G3.12r-e: cystic fibrosis, the small-airway obstruction step and FEV1

**Cystic fibrosis's lowest share 57.1 to 62.1 percent, now set by steps (18 of 29); symptoms 12 to 14 of 21 (66.7
percent).** The skeleton link mucus plugging -> small-airway obstruction now has sound quotes, so the step Small-Airway
Obstruction is reached and its mapping row joins airway obstruction (HP:0006536); a sound link out of the step joins
reduced FEV1 (HP:0032342). FEF25-75 does not join. 23 chains (22 before). Gene 1 of 1 and treatments 11 of 11 as before.

**Seeds by `sentence_search.py` (G3.28).** Three Europe PMC full-text queries, 400 hits each, all with PMC full text
(about 15 minutes; the three ran side by side and NCBI answered many fetches with a retry):

| query (cystic fibrosis AND ...) | terms a kept sentence must match | sentences in papers |
|---|---|---|
| mucus plug(ging) AND small airway or bronchiole | mucus; small airway; obstruct/occlude/block/narrow | 199 in 88 |
| FEV1 AND mucus plugging or airway obstruction | FEV1; mucus/plug/small airway/obstruction; a causal or lowering verb | 229 in 101 |
| FEF25-75 or mid-expiratory flow AND small airway or mucus | FEF; small airway/mucus/plug | 332 in 146 |

Most kept sentences are correlations (mucus-plug score with FEV1) or definitions (FEF25-75 "reflects" small-airway
obstruction), as G3.12r-d found. A grep for causal verbs gave the seeds: for the skeleton link 43030499 (CF children,
plethysmography), 37954759 (muco-obstructive disease review), 32653467, 40174553 and 41297961, spliced with
`sentence_search.py seed`; for FEV1 26180315 (bronchopulmonary dysplasia), 41977039 (bronchiolitis obliterans syndrome)
and 40248591; for FEF25-75 26180315 and 41884050, both put in `HAND_SEEDS`. Seeds-only run (`--max-papers 0
--keep-earlier`, Opus queries and extraction, Haiku checker, PMC full text), then an Opus recheck.

| link | new quotes | Haiku sound | Opus sound | papers kept |
|---|---|---|---|---|
| Mucus Plugging -> Small-Airway Obstruction | 9 (1 before) | 6 | 6 | 5: 33526571 (the DisMech seed, now read in full text), 37954759, 40174553, 41297961, 43030499 |
| Small-Airway Obstruction -> reduced FEV1 | 2 | 1 | 2 | 2: 26180315, 41977039 |
| Small-Airway Obstruction -> decreased FEF25-75 | 3 (1 before) | 0 | 0 | 0 |

- **Into the step.** 43030499 (CF): "Air trapping reflects small-airway obstruction caused by mucus plugging,
  inflammation, and airway wall remodeling." 33526571: "mucous plugging from dehydrated thick secretions results in
  inflammation, chronic infection, progressive small airways obstruction". Opus turned down 32653467 (plugs and
  obstruction side by side, both results of poor clearance) and 23434445's "plugging ... resulting in severe airway
  obstruction" (plugging not said to be mucus, obstruction not small-airway).
- **FEV1.** 26180315: "airway obstruction in the large and small airways which is the cause of significantly lower
  FEV1, FEV1/FVC, PEF, and FEF25–75%" (bronchopulmonary dysplasia); 41977039: a BOS definition, "≥20% decrease in FEV1
  ... due to persistent small airway obstruction". Both are other diseases, read as general physiology under the
  link's "in general"; the second is a definition that states the cause. The lead keeps both.
- **FEF25-75 short.** The BPD sentence (26180315) names FEF25–75% too, but the Opus extractor quoted it only under
  FEV1, also when rerun on the FEF link alone with `--batch 1` (one paper a call, $0.10). 41884050 sets obstruction
  and the low FEF25-75 side by side as joint results of bronchiolitis obliterans (Opus: not sound). Every other FEF
  sentence calls the low value a marker of obstruction. The pipeline has no way to hand a found sentence to the
  checker directly; that is the next step (G3.12r-f).
- **Side change.** The rerendered `Statements.lean` drops 25879106 from fat malabsorption -> vitamin deficiency: G3.22
  counts it and 28829533 as one Cochrane review, and the committed file predated that rule. The link keeps 3 papers.
- **Cautions.** No person has checked the marks. The FEV1 join rests on two non-CF papers. Cost: seeds-only runs $0.53,
  Opus recheck $0.33; the sentence searches use no model.

**`sentence_search.py` friction.** `seed` wrote every links file with indent 1, so a splice into one of the 15 files
written with indent 2 (`cystic_fibrosis_links.json` among them) rewrote the whole file; it now keeps the file's own
indent (test added). The skeleton links file has no `HAND_SEEDS`, so a rerun of `skeleton_links.py` drops the spliced
seeds (the script's hint names `HAND_SEEDS`, which only `symptom_placement.py` reads). Three searches side by side make
NCBI answer many fetches with a retry; one at a time is no slower overall.

Rerun (cached), `S=cystic_fibrosis; M=BioLean/Lib/Diseases/CysticFibrosis; D=data/evidence/$S; L=${D}_symptom_links.json`:

    uv run python scripts/diseases/symptom_placement.py links $S --ids smallAirwayObstruction__reducedForcedExpiratoryVolumeInOneSecond,smallAirwayObstruction__decreasedForcedExpiratoryFlow2575
    uv run python scripts/evidence/sentence_search.py seed --links ${D}_links.json --id mucusPlugging__smallAirwayObstruction \
        43030499 37954759 32653467 40174553 41297961
    uv run python scripts/evidence/link_evidence.py run --links $L --out $D/symptoms --lean $M/SymptomStatements.lean \
        --searcher-model opus --extractor-model opus --checker-model haiku --rejected $D/symptoms-rejected.tsv \
        --max-papers 0 --keep-earlier --workers 2 --full-text pmc --ids <the two symptom links>
    uv run python scripts/evidence/link_evidence.py run --links ${D}_links.json --out $D/links --rejected $D/rejected.tsv \
        --searcher-model opus --extractor-model opus --checker-model haiku --max-papers 0 --keep-earlier --workers 2 \
        --full-text pmc --lean $M/Statements.lean --ids mucusPlugging__smallAirwayObstruction
    cp $D/symptoms/marks.tsv $D/symptoms-opus/all-quotes.tsv; cp $D/links/marks.tsv $D/all-quotes.tsv
    # check (Opus) into $D/symptoms-opus and $D/opus, review both, skeleton_chains.py: as G3.12r-d and G3.19-a

## G3.15z: cystinosis, gene and treatment

**Cystinosis's lowest share 0 to 31.5 percent; symptoms (29 of 92) now set it.** CTNS joins (gene 0 to 1 of 1) and
cysteamine joins (treatment 0 to 1 of 1). Steps stay 7 of 7. Registered as G3.15i (links file, `JoinEntities.lean`
with the drug, `Cystinosis.Joins` in `lakefile.toml` and `lean_models.json`; the joins test covers cystinosis).

| link | step | claim | basis |
|---|---|---|---|
| CTNS | 1, CTNS lysosomal cystine transporter deficiency | lowers | curated GO L-cystine transport (GO:0015811); `gene_link_steps.tsv` reads step 1 as its failure, so the sign flips |
| cysteamine (CHEMBL602) | 2, intralysosomal cystine accumulation and lysosomal dysfunction | lowers | ChEMBL: cystine reducing agent |

**Search (2026-12-16), Europe PMC down all run, so every search and fetch went through the PubMed fallback (G3.19;
relevance order only).** Opus queries and extraction, Haiku checker (`claude` CLI), 12 papers a link beyond seeds
(CTNS read its 5 GO seed papers and stopped), Opus recheck of every quote, then the lead's read. Cost $0.32 search,
$0.58 recheck.

| link | papers read | quotes | Haiku sound | Opus sound | kept after the lead's read |
|---|---|---|---|---|---|
| cysteamine | 12 | 15 | 12 | 14 | 12 quotes, 7 papers |
| CTNS | 5 (GO seeds) | 6 | 4 | 5 | 5 quotes, 4 papers |

- **Cysteamine, kept:** "cysteamine depletes lysosomes of cystine by participating in a thiol-disulphide interchange
  reaction to produce cysteine and cysteine-cysteamine mixed disulphide" (4026796, cystinotic leucocyte fractions),
  "administration of cysteamine, resulting in depletion of cystine that is trapped inside the lysosomes" (25114580),
  "a striking decrease in the number of corneal crystals in the cysteamine-treated eye" (3821824, one eye treated, the
  other the control), and 2088469, 2988568, 31177550, 35203319. Opus turned down the PQLC2 sentence of 23169667 (it
  names neither cystine nor the lysosome).
- **The lead turned down two Opus passes** (`joins/rejected.tsv`): 7494398 compares Cystagon with older forms of the
  same drug, not drug with no drug; 35598215 says only "crystals", and doubts the solution's efficacy in the same breath.
- **CTNS, kept:** "cystinosin represents a novel H(+)-driven transporter that is responsible for cystine export from
  lysosomes" (11689434), "cystinosin exports ... cystine from lysosomes and is impaired in cystinosis" (22232659), and
  15128704, 18337546. Opus turned down 15128704's "impaired transport is the most frequent cause of pathogenicity"
  (names neither cystine nor the lysosome).
- **Cautions.** No refuting quote was found, but PubMed's relevance order is not Europe PMC's most-cited order, so a
  rerun once Europe PMC is back may read other papers. No person has checked the marks. G3.15z-a (one sentence, two
  verdicts) and G3.15z-b (direct CTNS-to-tubule link) stay open; neither moves a share today.

Rerun (cached, so free), `S=cystinosis`, `M=Cystinosis`, then the G3.15i commands from `run` on:

    uv run python scripts/evidence/link_evidence.py run --links $L --out $D --searcher-model opus \
        --checker-model haiku --max-papers 12 --link-workers 2 --rejected $D/rejected.tsv

## G3.15b: Rett syndrome, signed and searched

**Symptoms 0 to 8 of 46 (17.4 percent), steps 0 to 9 of 10. Gene (MECP2) and treatment (trofinetide, not in the
model) stay 0, so the lowest share stays 0 (G3.15aa).** Last of the 8 G3.15 skeletons. The first fetch stopped at 17
of 29 links when Europe PMC went down (2026-12-16, about 21:30 UTC); G3.19-a finished it the same night through the
PubMed fallback (G3.19), so most of the 12 later links were searched in PubMed relevance order.

**Search (2026-12-16, 23:4x UTC).** Opus queries and extraction, Haiku checker (`claude` CLI), 24 papers a link,
`"need": 1`, no seeds. 148 quotes. Cost: search $14.54 (Opus's 29 query sets, $0.53, cached from PR 209), Opus
recheck about $4.6.

| | quotes sound | |
|---|---|---|
| Haiku | 67 of 148 | |
| Opus recheck of all 148 | 86 (85 supporting, 1 refuting) | |
| after the lead's read | 84 | 2 turned down (`rejected.tsv`) |

- **Turned down by the lead:** loss of spoken language's only quote (24605086, a list of the disease's features
  that names no electrophysiology cause), and the one refuting quote on MeCP2 loss to gene expression (42949966:
  one gene, KCC2, unchanged at the mRNA level is not evidence against dysregulated gene expression).
- **Joined (8 checklist symptoms):** seizures, gait disturbance, constipation, sleep disturbance, developmental
  regression, scoliosis, abnormal breathing pattern, hand stereotypies. Steps: all but reduced neuronal soma size
  (2 quotes, 0 sound). `skeleton_chains.py` derives 16 chains.
- **Strong:** scoliosis by variant (10 quotes, 8 human genotype-phenotype papers: R294X and R306C milder, R168X,
  R255X, R270X and large deletions worse), breathing by brainstem dysfunction (8 quotes, 6 papers, including the
  Kölliker-Fuse GABA studies 26507912 and 34077559), and the four trunk links (MECP2 variants to loss of MeCP2 function,
  loss to gene expression, to glial injury, gene expression to E/I imbalance; 7 to 12 quotes each).
- **Weak, kept (flag for a person):** constipation rests on opiates' suppression of enteric motor neuron excitability
  (21181441; "in general", not Rett, and the enteric not the central nervous system). Gait rests on a Parkinson's
  review ("impaired inhibitory control ... may contribute to gait and postural instability", 42349894). Seizures,
  sleep disturbance and regression by electrophysiology rest on hedged general mechanisms ("may", "proposed as"),
  kept under today's practice (option b of the hedge question). Hand stereotypies rest on "E/I imbalance is ...
  fundamental to diverse RTT neurological symptoms, including stereotypic hand movements" (35250460): E/I imbalance
  is read as abnormal network activity, the electrophysiology step's own allowance.
- **Not reached:** autistic behaviour, global developmental delay, absent speech, bruxism, secondary microcephaly
  (the soma-size step has no sound quote, so microcephaly has no chain either).
- **Cautions.** No person has checked the marks. Links searched after the outage used PubMed relevance order, not
  Europe PMC's most-cited order.

**Signs and each step's one term.** Two steps sat on a GO term that is not the step, as Fabry's sweat secretion did.
Both are now local (`data/diseases/step_terms.tsv`), and the skeleton and links file were regenerated (only Rett
changed across the 31 skeletons):

- "Non-Cell-Autonomous Glial Injury of Neurons" was GO:0048813 dendrite morphogenesis (DECREASED). The step is
  MeCP2-deficient glia harming neurons; fewer dendrites is a consequence, and the term is also the spine-density
  step's, so the glial step's link to it read "dendrite morphogenesis lowers reduced synapse and dendritic spine
  density".
- "Reduced Neuronal Soma Size" was GO:0048812 neuron projection morphogenesis (DECREASED) in neurons. A smaller cell
  body is not axon or dendrite growth, and the loss word flipped its two links ("lowers neuron projection
  morphogenesis", "neuron projection morphogenesis lowers secondary microcephaly").

All 29 links now read "raises", which matches DisMech for every one (each step is named as the disease state; no
biomarker target). No Rett step is on an ontology term now: 9 have a local id, 1 has no term.

**Meanings, all 29 by hand.** Each end has a list of what names it. Compound steps let any part name the step:
"Altered Neuronal Calcium Signaling and Electrophysiology" (calcium signalling or electrophysiology: excitability,
firing, synaptic transmission or plasticity) and "Reduced Synapse and Dendritic Spine Density" (fewer synapses or
fewer spines; reduced dendritic branching counts too, since DisMech marks dendrite growth lowered on this step). The
root names MECP2 mutations or named variants, not MECP2 duplication; the second step names loss of MeCP2 or of its
function (Mecp2-null cells and mice count). "Variant-Dependent Clinical Severity" is a genotype-phenotype relation,
so its links need a quote that a particular MECP2 variant or class carries more of the symptom than others (one
patient's variant does not count). Every symptom meaning carries D5's line; each lists the plain synonyms allowed
(hand stereotypies for stereotypical hand movements, acquired microcephaly for secondary microcephaly, irregular
breathing for breathing abnormalities).

**MECP2's step (hand-placed, not yet a link).** G3.17 found no curated GO annotation of MECP2 under a step process:
every step its GO terms could reach is local. The step it belongs on is 2, "Loss of MeCP2 Epigenetic Regulation":
MeCP2 binds methylated DNA and recruits co-repressors (DisMech annotates step 2 with epigenetic regulation of gene
expression, chromatin organization and RNA splicing, all DYSREGULATED). As FXN in G3.15e, the claim is
`.effect g_mecp2 .neg (.phenotype s_lossOfMeCP2EpigeneticRegulation)` (MeCP2's normal product lowers the step named
for its loss), from a `gene_link_steps.tsv` row (`rett_syndrome  2    dysfunction  loss of MeCP2 epigenetic
regulation`). Not step 1: the variants are the gene's own change, so a gene-to-variants link would be circular.

**Search so far.** Opus wrote the 29 query sets ($0.53). The `--pending` fetch then ran alone (no model call made):
17 links fetched before a search request got HTTP 500, then 503 on every retry; the papers fetched are in the shared
cache (`~/.cache/biolean/evidence/http`), so a rerun only fetches the 12 links left.

    uv run python scripts/evidence/link_evidence.py run --links data/evidence/rett_syndrome_links.json \
        --out data/evidence/rett_syndrome/links --searcher-model opus --checker-model haiku \
        --rejected data/evidence/rett_syndrome/rejected.tsv --link-workers 3 --workers 4 --pending FILE
    # until no link fetches; then the same without --pending, then:
    uv run python scripts/evidence/link_evidence.py check --links data/evidence/rett_syndrome_links.json \
        --quotes data/evidence/rett_syndrome/all-quotes.tsv --out data/evidence/rett_syndrome/opus --checker-model opus --workers 4
    uv run python scripts/evidence/link_evidence.py review --links data/evidence/rett_syndrome_links.json \
        --out data/evidence/rett_syndrome/links --recheck data/evidence/rett_syndrome/opus \
        --rejected data/evidence/rett_syndrome/rejected.tsv --lean BioLean/Lib/Diseases/RettSyndrome/Statements.lean
    uv run python scripts/diseases/skeleton_chains.py data/evidence/rett_syndrome_links.json \
        BioLean/Lib/Diseases/RettSyndrome/Statements.lean BioLean/Lib/Diseases/RettSyndrome/Chains.lean

## G3.15aa: Rett syndrome, gene and treatment

**Rett syndrome's lowest share 0 to 17.4 percent; symptoms (8 of 46) now set it.** MECP2 joins (gene 0 to 1 of 1) and
trofinetide joins (treatment 0 to 1 of 1). Steps stay 9 of 10. Registered by G3.17m's `new_links_file` (links file
and `JoinEntities.lean`, with the drug added by hand), `RettSyndrome.Joins` in `lakefile.toml` and
`lean_models.json`; the joins test covers Rett syndrome.

| link | step | claim | basis |
|---|---|---|---|
| MECP2 | 2, loss of MeCP2 epigenetic regulation | lowers | by hand: no curated-GO row places MECP2 (every step its GO terms reach is local); `gene_link_steps.tsv` reads step 2 as the dysfunction, so the sign flips |
| trofinetide (CHEMBL197084) | 6, reduced synapse and dendritic spine density | lowers | ChEMBL gives no mechanism; a glypromate (IGF-1 N-terminal tripeptide) analogue said to restore synapses and dendrites |

- *MECP2's step.* Step 2's annotations (epigenetic regulation of gene expression, chromatin organization, RNA
  splicing, all DYSREGULATED) are what MeCP2 does; step 1 (the variants) is the gene's own change, so not there.
  `gene_steps.py links rett_syndrome` adds nothing (no `gene_steps.tsv` row), so the link is written by hand, as FXN's
  meaning was made specific in G3.15e: a quote must name the protein binding methylated DNA, recruiting a
  co-repressor, or regulating chromatin, transcription or splicing (or its loss abolishing that); a variant alone is
  not the link, and MECP2 duplication is another disease.
- *Trofinetide's meaning* requires the drug's name (not glypromate or IGF-1) and a synapse, spine or dendrite
  outcome; a clinical score (RSBQ, CGI-I), dosing or side effects alone is not the link.

**Search (2026-12-17), Europe PMC down (503) all run, so the PubMed fallback (G3.19).** Opus queries and extraction,
Haiku checker (`claude` CLI), no seeds; MECP2 12 papers, trofinetide 12 then read to 36 (24 found). Opus rechecked
every quote, then the lead's read. Cost $1.40 search, $1.18 recheck.

| link | papers read | quotes | Haiku sound | Opus sound | kept after the lead's read |
|---|---|---|---|---|---|
| MECP2 | 12 | 17 | 11 | 16 | 16 quotes, 11 papers |
| trofinetide | 24 | 4 | 3 | 2 | 1 quote, 1 paper |

- **MECP2, kept:** "MeCP2 selectively binds CpG dinucleotides ... and mediates transcriptional repression through
  interaction with histone deacetylase and the corepressor SIN3A" (10508514), "MeCP2 acts as a molecular 'bridge'
  between methylated DNA and the co-repressor complex NCoR" (38719804), "When a mutation occurs in the MBD, such as
  R106W, R133C, and T158M, MECP2 loses its DNA-binding ability and thus cannot regulate gene expression" (40943197),
  and 8 more. Opus turned down "the biogenesis of heterochromatin compartments does not involve or require MeCP2"
  (38719804): one chromatin role ruled out, not the regulation the step names.
- **Trofinetide rests on one review citing the sponsor:** "According to the sponsor (Acadia Pharmaceuticals and Neuren
  Pharmaceuticals), Trofinetide improves ... morphology (increased branching of dendrites)" (37568516). The lead
  turned down Opus's second pass, "restores dendritic morphology" (39020317, `joins/rejected.tsv`): the same vague
  phrase Opus itself turned down in 30918097, under "potential mechanisms have been suggested". The 24 papers read
  are clinical (trials, approval, diarrhoea); none is a primary mouse study naming trofinetide or NNZ-2566.
- **Cautions.** The trofinetide join is weak: one secondary source, and the sponsor's word. The primary papers it
  cites (its refs 35 to 38) or NNZ-2566's preclinical work would make it sound. PubMed's relevance order is not
  Europe PMC's most-cited order. No person has checked the marks. Chains do not change.

Rerun (cached, so free), `S=rett_syndrome`, `M=RettSyndrome`, then the G3.15i commands from `check` on:

    L=data/evidence/${S}_join_links.json; D=data/evidence/$S/joins
    uv run python scripts/evidence/link_evidence.py run --links $L --out $D --searcher-model opus \
        --checker-model haiku --max-papers 12 --link-workers 2 --rejected $D/rejected.tsv
    uv run python scripts/evidence/link_evidence.py run --links $L --out $D --searcher-model opus \
        --checker-model haiku --max-papers 36 --ids T-trofinetide --rejected $D/rejected.tsv

## G3.15ac: Rett syndrome, the 5 short symptoms and the soma-size step

**Rett syndrome's lowest share 17.4 to 21.7 percent (symptoms 8 to 10 of 46).** Autistic behaviour and absent speech
join; global developmental delay, bruxism and secondary microcephaly stay short, and so does step 7 (reduced neuronal
soma size). That step's incoming link now has 2 sound papers, but the step counts only on a chain to a symptom, and its
one symptom is microcephaly. Gene, treatment and steps (9 of 10) do not move. 20 chains (16 before).

**Route.** Europe PMC still 503 (2026-12-17), so the lead searched PubMed abstracts sentence by sentence (esearch,
relevance order, up to 200 abstracts a query; a sentence kept when it names both ends) and added the papers found as
hand seeds (`HAND_SEEDS["rett_syndrome"]` in `skeleton_links.py`, and the 4 links' `seed_pmids`). Seeds read first
(`--max-papers 0 --keep-earlier`), then bruxism, microcephaly and developmental delay searched to 24 more papers
(`--search-anyway`, PubMed fallback). Opus extraction, Haiku checker, Opus recheck of every new sound quote, then the
lead's D5 read. Model calls about $1.30.

| link | seeds | papers read | Haiku sound | Opus sound | kept |
|---|---|---|---|---|---|
| spine density -> autistic behaviour | 5 | 5 | 2 | 2 | 2 (34781058, 33550075) |
| gene expression -> soma size | 2 | 2 | 2 | 2 | 2 (16446138, 27781091) |
| soma size -> secondary microcephaly | 2 | 26 | 0 | | 0 |
| electrophysiology -> bruxism | 5 | 25 | 0 | | 0 |
| spine density -> global developmental delay | 0 | 24 | 0 | | 0 |
| electrophysiology -> absent speech | | | | 1 (G3.15b) | 1 (24605086, turn-down undone) |

- **Autistic behaviour:** "prenatal DEHP exposure induces Nischarin expression, causes dendritic spine loss, and
  finally leads to autism-like behavior in mouse offspring" (34781058), with the hedged "reduced dendritic length and
  complexity of branching pattern, and spine density ..., which may contribute to autistic-like behaviors" (33550075).
  Both are general (toxicant mouse and rat models), which the meaning allows. Turned down by the checkers: 41742408
  (microglial synaptic pruning leading to autistic-like behaviours; pruning is the process, not reduced density) and
  32332993 (social behavioural abnormalities, not named as autistic).
- **Absent speech: the G3.15b turn-down is undone.** 24605086's quote is two sentences: the disease's features,
  loss of speech among them, then "These symptoms result from an impaired synaptic maturation and plasticity as well
  as a general dysfunction of MeCP2-deficient neuronal networks". The turn-down read only the first ("names no change
  in neuronal signalling or electrophysiology as the cause"); the second names synaptic plasticity and network
  dysfunction, the electrophysiology step's own allowances, as the cause. Opus called it sound in G3.15b. It is one
  cause for a list of symptoms, not a list of causes for a list (cystinosis's 38393360, G3.15z-a). Removed from
  `rejected.tsv`; since `review` leaves a rejected row as it is, the link was rerun from cache with `--recheck`.
- **Soma size, step 7's incoming link:** "loss of BDNF caused smaller brain size, smaller CA2 neurons" (16446138, Bdnf
  conditional mutant mice, studied for Rett-relevant pathology; the meaning counts one named gene such as BDNF) and
  "downregulation of rictor and alteration of the mTOR signaling pathway in the Mecp2 A140V brain represents a key
  element linking MeCP2 mutation to reduced neuronal size" (27781091; Opus notes the downregulation may be of protein,
  not mRNA).
- **Not reached.** Microcephaly: the only quote (25792865, Git1 null mice) says neuronal cell bodies were smaller and
  that "Git1 might be associated with secondary microcephaly", not that the small soma causes it. Rett-specific
  abstracts list small neurons and small brains side by side (9452924, 12112730) without a cause. Bruxism: every
  abstract sentence ties it to "central neurotransmission" or arousal, mostly hedged; none to excitability or synaptic
  transmission as the meaning names them. Global developmental delay: no abstract names fewer synapses or spines as
  its cause; Rett's early development is near normal, so the symptom may fit the disease poorly.
- **Cautions.** No person has checked the marks. Both autism quotes and both soma quotes come from models that are
  not Rett (toxicants, Bdnf mutants), allowed by "in this disease or in general". PubMed abstracts only.

## G3.15ae: Rett syndrome, the 3 short symptoms rerun with full text

**Rett syndrome's lowest share 21.7 to 23.9 percent (symptoms 10 to 11 of 46).** Bruxism joins; secondary
microcephaly and global developmental delay stay short, and so does step 7 (reduced neuronal soma size), which waits on
microcephaly. Gene, treatment and steps (9 of 10) do not move. 22 chains (20 before).

**Route (2026-12-18).** Europe PMC's search answered again, so the 3 links were rerun with `--refetch-pubmed` (its
interleaved relevance and most-cited order in place of G3.15ac's PubMed relevance order), full texts from NCBI PMC
`efetch` (the default since G3.24-c; Europe PMC's `fullTextXML` still failed), 48 papers each beyond the seeds,
`--keep-earlier --search-anyway`. Opus queries and extraction, Haiku checker, then `check --checker-model opus` over
every quote of the links file into `opus/` (all 163; the earlier ones re-checked, about $5.0), then the lead's D5 read.
Search $3.64.

| link | papers read | quotes | Haiku sound | Opus sound | kept |
|---|---|---|---|---|---|
| electrophysiology -> bruxism | 53 | 7 | 2 | 2 | 2 (41884172, 42855873) |
| soma size -> secondary microcephaly | 50 | 2 | 0 | 0 | 0 |
| spine density -> global developmental delay | 48 | 0 | | | 0 |

- **Bruxism, kept:** "Pathological conditions such as chronic stress and sodium channel dysfunction induce MTN
  hyperexcitability or irregular firing, contributing to bruxism ..." (41884172, a 2026 review of the mesencephalic
  trigeminal neuron; general, which the meaning allows) and "frontal lobe lesions, such as those occurring in
  frontotemporal dementia or Rett syndrome, can lead to reduced cortical inhibition, affecting the trigeminal motor
  nucleus ... and potentially resulting in bruxism" (42855873, the discussion of a case report; hedged, kept under
  today's practice, option b of the hedge question). Turned down by Opus: 20711185 ("related to" striatal dysfunction),
  39410996 twice (excitability found in sleep bruxism patients, an association), and the one refuting quote 43137640
  (no corticomotor excitability difference in sleep bruxism; a cross-sectional group comparison, not Rett).
- **Microcephaly, not reached.** The nearest quote is 22119903: "The decreased brain size and weight in Mecp2-null mice
  are purported to occur, at least in part, through a reduction in neuronal soma size". Opus turned it down under D5:
  a small brain is a related sign, not microcephaly (head size) or slowed head growth. A Europe PMC abstract search
  for microcephaly with dendrite, neuropil or soma in Rett or MECP2 papers finds only lists of features (38057990), so a
  second route off the spine-density step (reduced dendritic arborization -> microcephaly) was not added. 25792865
  (Git1) stays out, as in G3.15ac.
- **Global developmental delay, not reached:** 48 papers in Europe PMC order with full text gave no quote at all. With
  Rett's near-normal early development, the symptom may fit the disease poorly (Blocked on Dan).
- **Autistic behaviour, a re-check held:** the whole-file Opus recheck now passes 32332993 ("reduced formation and
  maturation of synapses are one of core synaptic mechanisms underlying autism-like synaptic dysfunction and social
  behavioral abnormalities"), which G3.15ac's checkers turned down. The lead kept the turn-down (`rejected.tsv`, D5:
  the behaviour named is social behavioural abnormality; "autism-like" qualifies the synaptic dysfunction). Autistic
  behaviour keeps its 2 papers.
- **G3.15ad (trofinetide) not folded in.** The one primary NNZ-2566 paper with a spine result, 25613838 (Fmr1 knockout
  mice), "normalizes aberrant dendritic spine density"; in fragile X spines are in excess, so that is the opposite
  direction to the step. Europe PMC finds no primary Mecp2 paper naming NNZ-2566 or trofinetide with a spine,
  dendrite or synapse result; the Mecp2 data seem to be the sponsor's, cited by reviews (29740174, 30820643,
  27746717, 39525048). A second review would add a paper but not a primary source.
- **Cautions.** No person has checked the marks. Both bruxism quotes are general or hedged; `paper_versions.py`: no
  preprint or twin among the new PMIDs.

Rerun (cached), `S=rett_syndrome`:

    IDS=reducedNeuronalSomaSize__secondaryMicrocephaly,alteredNeuronalCalciumSignalingAndElectrophysiology__bruxism,reducedSynapseAndDendriticSpineDensity__globalDevelopmentalDelay
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/${S}_links.json --ids $IDS \
        --out data/evidence/$S/links --searcher-model opus --checker-model haiku --rejected data/evidence/$S/rejected.tsv \
        --recheck data/evidence/$S/opus --keep-earlier --search-anyway --refetch-pubmed --max-papers 48 --link-workers 3
    cp data/evidence/$S/links/marks.tsv data/evidence/$S/all-quotes.tsv
    uv run python scripts/evidence/link_evidence.py check --links data/evidence/${S}_links.json \
        --quotes data/evidence/$S/all-quotes.tsv --out data/evidence/$S/opus --checker-model opus --workers 4
    # then G3.15b's review and skeleton_chains.py commands

## G3.15ag: Rett syndrome, secondary microcephaly and the soma-size step

**Rett syndrome's lowest share 23.9 to 26.1 percent (symptoms 11 to 12 of 46); steps 9 to 10 of 10.** Secondary
microcephaly joins on one primary Mecp2 mouse paper that names the patients' microcephaly, not only a small brain (D5),
and step 7 (reduced neuronal soma size) joins with it, since its incoming link was already sound (G3.15ac). Gene and
treatment do not move. 23 chains (22 before). The one symptom left in the model is global developmental delay
(G3.15ae-a, Blocked on Dan); the model's ceiling is 13 of 46.

**Route (2026-12-18).** (G3.28: now one command, `scripts/evidence/sentence_search.py`; see "G3.28" at the end.) The lead searched PMC full text sentence by sentence: Europe PMC queries (Rett or MECP2, a head
term: microcephaly, head circumference, head growth or head size, and a neuron term: soma, cell body, neuronal size,
small neurons, dendritic), the top 200 and 400 hits with a PMC id, each full text fetched by NCBI PMC `efetch` (466
papers), keeping sentences that hold both a head term and a soma or dendrite term. A PubMed abstract search (405 Rett or
MECP2 abstracts naming a head term) gave only lists of features (12768363, 11738840: "decreased brain growth and reduced
size of individual neurons"). The primary neuropathology papers the task named (Bauman 1995, Armstrong 1995) are not in
PMC; their abstracts name brain, not head. 6 sentences that tie soma size to the head were added as hand seeds
(`HAND_SEEDS["rett_syndrome"]` in `skeleton_links.py` and the link's `seed_pmids`), read with `--max-papers 0
--keep-earlier`: Opus extraction, Haiku checker, then `check --checker-model opus` over every quote of the links file
(169), then the lead's D5 read. No keyword search was needed past the seeds. Model calls about $5.5 (the whole-file Opus
recheck $5.15).

| pmid | kind | Haiku | Opus | kept |
|---|---|---|---|---|
| 23659895 | primary (Mecp2 mouse models), background sentence | sound | sound | yes |
| 36253345 | primary (MECP2-null human stem-cell neurons) | no | no | no |
| 36430969 | primary (patient stem-cell neurons), background sentence | no | no | no |
| 31284522 | review | no | no | no |
| 25792865 | primary (Git1 null mice), G3.15ac | no | no | no |
| 22119903 | primary (Mecp2 T158A mice), G3.15ae | no | no | no |

- **Kept:** "As both reduced dendritic outgrowth and soma size are believed to contribute to RTT patient microcephaly
  and reduced soma size has been reported in RTT post-mortem tissue (Bauman et al., 1995), we also measured soma size in
  our Mecp2 mutation mice at both early- and late-symptomatic time points" (23659895, Wang et al. 2013). It names the
  head sign in patients ("RTT patient microcephaly"; Rett's microcephaly is the acquired kind, so it counts as secondary)
  and says smaller somas contribute to it. Hedged ("believed to"), kept under today's practice (option b of the hedge
  question), and it is the paper's motivation, citing Bauman 1995.
- **Turned down:** 36253345, "decreased average soma area ... recapitulating the known classic RTT-associated phenotypes
  that are implicated in microcephaly", with unchanged soma area "consistent with the normal head circumference" of the
  preserved-speech variant: Opus read "implicated in" as loose and the target as microcephaly in general. The lead would
  have kept it (the second sentence pairs normal soma with normal head size in the same disease), but one paper meets
  Rett's bar, so the checkers' mark stands. 36430969 and 31284522 say "associated"; 25792865 and 22119903 as before.
- **Not added:** a second route, spine density -> microcephaly. 23659895's sentence also names reduced dendritic outgrowth,
  which the spine-density step counts, so a hand link could join on the same quote; it would not move a share
  (microcephaly is joined) and so was left.
- **Cautions.** No person has checked the mark. The one quote is a hedged background sentence; if a person turns it
  down, 36253345 is the next candidate. `paper_versions.py`: no preprint or twin (one new PMID).

Rerun (cached), `S=rett_syndrome`:

    uv run python scripts/evidence/link_evidence.py run --links data/evidence/${S}_links.json \
        --ids reducedNeuronalSomaSize__secondaryMicrocephaly --out data/evidence/$S/links --searcher-model opus \
        --checker-model haiku --rejected data/evidence/$S/rejected.tsv --recheck data/evidence/$S/opus \
        --keep-earlier --max-papers 0 --link-workers 1
    cp data/evidence/$S/links/marks.tsv data/evidence/$S/all-quotes.tsv
    uv run python scripts/evidence/link_evidence.py check --links data/evidence/${S}_links.json \
        --quotes data/evidence/$S/all-quotes.tsv --out data/evidence/$S/opus --checker-model opus --workers 4
    # then G3.15b's review and skeleton_chains.py commands

## G3.15ah: Rett syndrome, the 33 symptoms not in the model (rule 4, then a random 10)

**Rett syndrome's lowest share 26.1 to 39.1 percent (symptoms 12 to 18 of 46), still its lowest.** Apnea, intermittent
hyperventilation, loss of acquired purposeful hand skills, loss of acquired spoken language, cerebral cortical atrophy
and skeletal muscle atrophy join. Gene 1 of 1, treatment 1 of 1 and steps 10 of 10 as before. 33 chains (23 before).
The model now holds 25 of the 46 (13 before).

**Step out (TODO rule 4).** Rett had no symptom links file. `symptom_placement.py links rett_syndrome` wrote one: HPO's
is_a placed 9 of the 33 (17 links: apnea and intermittent hyperventilation under the brainstem respiratory step, the
two regression signs, gait ataxia and gait apraxia under three steps each, and so on); HPO anatomy placed none (the
skeleton's steps carry no location that holds the terms' structures); MONDO carries no symptom mechanism; no checklist
term is a DisMech step itself, so no mapping row applies (EEG abnormality is the nearest, a readout of step 8, but a
recording is not the step). Searched as G3.15p-gaucher-next-a: Opus queries and extraction, Haiku checker, 12 papers a
link, PMC full text (NCBI efetch), then an Opus recheck of every quote. 1 of the 17 import links reached a Haiku-sound
quote; the Opus recheck kept apnea (4 quotes, 3 papers).

**Sample.** 10 of the 24 unplaced drawn at random (Python `random.seed(20261218)`). For each, 2 or 3 Europe PMC queries
restricted to `(Rett OR MECP2)` (`"cortical volume"~5` and the like), the abstract and PMC full text (NCBI efetch) of
up to 40 hits a query, kept sentences that name the symptom and a causal word, then read by the agent for one that
also names a Rett step.

| symptom (HPO) | papers | causal sentences (naming Rett or MECP2) | reachable? |
|---|---|---|---|
| abnormality of the dentition (HP:0000164) | 66 | 102 (3) | no (lists: "patients exhibit dental issues") |
| spasticity (HP:0001257) | 95 | 91 (4) | no ("whether the mechanisms underlying spasticity ... remain unknown") |
| cerebral cortical atrophy (HP:0002120) | 100 | 27 (3) | yes: "Mecp2 deficiency causes a reduction of the thickness of the motor and somatosensory cortex" (35242007) |
| motor deterioration (HP:0002333) | 81 | 7 (2) | yes: MECP2 mutations "affect transcriptional regulation and synaptic plasticity, contributing to ... progressive motor deterioration" (41179085) |
| kyphosis (HP:0002808) | 67 | 13 (1) | no |
| skeletal muscle atrophy (HP:0003202) | 106 | 253 (7) | yes: "Mecp2 deficiency induces severe skeletal muscle atrophy" (34308425) |
| short stature (HP:0004322) | 109 | 115 (14) | no (feeding and nutrition; "not caused by growth hormone deficiency") |
| abnormal T-wave (HP:0005135) | 70 | 270 (96) | no step: repolarisation papers name a cardiac or autonomic cause the skeleton lacks |
| progressive language deterioration (HP:0007064) | 75 | 19 (10) | no (lists: "leading to ... loss of speech" at the disease level) |
| high-pitched cry (HP:0025430) | 74 | 24 (6) | no |

3 of 10 looked reachable, above the task's bar of 2, so they were placed by hand (`symptom_placement.HAND`, seeds in
`HAND_SEEDS`): cortical atrophy under Loss of MeCP2 Epigenetic Regulation and Reduced Neuronal Soma Size; muscle atrophy
under Loss of MeCP2 Epigenetic Regulation; motor deterioration under Dysregulated Neuronal Gene Expression and Reduced
Synapse and Dendritic Spine Density. The language search also found 36430969, "early developmental regression leading
to loss of language, purposeful use of the hands", so the two regression signs got a second placement under the joined
symptom Developmental Regression (chained by `viaPhenotype`), beside their is_a placements. 24910619, read for the
apnea link, names "episodes of hyperventilation", so it seeds the intermittent hyperventilation link (`--max-papers 0`).

| link | Haiku sound | Opus sound | papers kept |
|---|---|---|---|
| Brainstem Respiratory Circuit Dysregulation -> apnea | 1 of 6 | 4 of 6 | 3: 42811632, 24910619, 41989852 |
| Brainstem Respiratory Circuit Dysregulation -> intermittent hyperventilation | 0 of 3 | 1 of 3 | 1: 24910619 |
| Developmental Regression -> loss of acquired purposeful hand skills | 1 of 5 | 1 of 5 | 1: 36430969 |
| Developmental Regression -> loss of acquired spoken language | 0 of 12 | 2 of 12 | 1: 36430969 (28163986 turned down) |
| Loss of MeCP2 Epigenetic Regulation -> cerebral cortical atrophy | 0 of 1 | 1 of 1 | 1: 35242007 |
| Loss of MeCP2 Epigenetic Regulation -> skeletal muscle atrophy | 1 of 1 | 1 of 1 | 1: 34308425 |
| Reduced Neuronal Soma Size -> cerebral cortical atrophy | 0 | 0 | none (12 papers, no quote) |
| the two motor deterioration links | 0 of 2 | 0 of 2 | none |

- **Apnea.** 24910619: "brainstem dysfunction, which results in autonomic disturbances such as breathing deficits,
  typified by episodes of breathing cessation intercalated with episodes of hyperventilation"; 41989852 (Mecp2 mice):
  "central obstructive apneas likely caused by a failure of the respiratory CPG"; 42811632 is hedged ("thought to
  reflect dysfunction of brainstem regulatory circuits").
- **Intermittent hyperventilation.** 24910619, the same sentence: "episodes of hyperventilation" is the intermittent
  kind. Opus turned down 42811632 and 41039661, which name plain hyperventilation.
- **Regression signs.** 36430969's introduction, a background sentence. The link is close to a tautology (HPO makes
  both signs children of developmental regression); it is kept because the quote says "leading to".
- **Cortical atrophy.** 35242007, a figure title in Mecp2-null mice: cortical thinning, not volume. Opus kept it as a
  judgement call.
- **Turned down by hand (1):** 28163986 on regression -> loss of spoken language, "the regression particularly involves
  loss of expressive language skills": what the regression consists of, not a cause (`symptoms-rejected.tsv`).
- **Motor deterioration** stays out: Opus read 41179085's subject as the mutations, one step upstream of either agent.
- **Cautions.** No person has checked the marks. Five of the six joins rest on one paper, the small-disease bar. Haiku
  alone would have joined only 3 (rule 5: Haiku is not enough here). `paper_versions.py`: no new preprint or twin.
  Cost: searches $9.64, Opus rechecks $2.15.

**Ceiling.** 3 of a random 10 looked reachable and 2 of those joined, so roughly 5 of the 14 unsampled unplaced may be;
by the same shapes the likeliest are dystonia and bradykinesia (the late motor stage), EEG abnormality (step 8) and
feeding difficulties and gastroesophageal reflux (brainstem). The cardiac signs (abnormal T-wave, prolonged QTc) and
coldness need an autonomic step the skeleton lacks. 7 placed terms are still unjoined: progressive microcephaly, motor
stereotypy, gait ataxia, gait apraxia, profound intellectual disability, motor deterioration and global developmental
delay (G3.15ae-a, Blocked on Dan).

Rerun (cached), `S=rett_syndrome`:

    uv run python scripts/diseases/symptom_placement.py links $S
    D=data/evidence/$S; L=data/evidence/${S}_symptom_links.json
    uv run python scripts/evidence/link_evidence.py run --links $L --out $D/symptoms \
        --lean BioLean/Lib/Diseases/RettSyndrome/SymptomStatements.lean --searcher-model opus --extractor-model opus \
        --checker-model haiku --rejected $D/symptoms-rejected.tsv --max-papers 12 --link-workers 3 --workers 2 \
        --full-text pmc --keep-earlier
    cp $D/symptoms/marks.tsv $D/symptoms-opus/all-quotes.tsv
    uv run python scripts/evidence/link_evidence.py check --links $L --quotes $D/symptoms-opus/all-quotes.tsv \
        --out $D/symptoms-opus --checker-model opus --workers 4 --full-text pmc   # no --ids
    uv run python scripts/evidence/link_evidence.py review --links $L --out $D/symptoms --recheck $D/symptoms-opus \
        --rejected $D/symptoms-rejected.tsv --lean BioLean/Lib/Diseases/RettSyndrome/SymptomStatements.lean
    uv run python scripts/diseases/skeleton_chains.py data/evidence/${S}_links.json \
        BioLean/Lib/Diseases/RettSyndrome/Statements.lean BioLean/Lib/Diseases/RettSyndrome/Chains.lean \
        $L BioLean/Lib/Diseases/RettSyndrome/SymptomStatements.lean

## G3.15ah-a: Rett syndrome, the 14 unplaced symptoms G3.15ah did not sample

**Rett syndrome's lowest share 39.1 to 43.5 percent (symptoms 18 to 20 of 46), still its lowest.** EEG abnormality and
growth delay join. Gene 1 of 1, treatment 1 of 1 and steps 10 of 10 as before. 36 chains (33 before). The model now
holds 27 of the 46 (25 before).

**Search.** The 12 of the 14 that are not the autonomic signs (prolonged QTc and coldness were left out by instruction;
abnormal T-wave was in G3.15ah's sample), by G3.15ah's method: 1 to 4 Europe PMC queries each, restricted to
`(Rett OR MECP2)`, the abstract and PMC full text (NCBI efetch) of up to 40 hits a query, sentences kept that name the
symptom and a causal word, then read by the agent for one that also names a Rett step. A second, narrower round for
dystonia, bradykinesia, EEG abnormality and growth delay (`Mecp2 AND "tyrosine hydroxylase" AND dystonia` and the like,
30 hits a query) found the seeds below.

| symptom (HPO) | papers | causal sentences (naming Rett or MECP2) | reachable? |
|---|---|---|---|
| dystonia (HP:0001332) | 98 | 534 (7) | no step: "the progressive nature of dystonia in RTT was attributed to dysfunction of the dopaminergic system" (40448273; also 34673817) |
| bradykinesia (HP:0002067) | 50 | 25 (1) | no step: "the altered dopamine dysfunction in Rett syndrome ... bradykinesia" (38250256) |
| EEG abnormality (HP:0002353) | 81 | 259 (16) | yes: "deleting MeCP2 only from glutamatergic neurons induced seizure-like abnormal EEGs" (27328325) |
| feeding difficulties (HP:0011968) | 80 | 53 (2) | no (lists; "choking ... due to swallowing dysfunction", no step) |
| gastroesophageal reflux (HP:0002020) | 59 | 42 (1) | no step: "secondary to reduced GI motility ... as well as autonomic dysfunction" (37971297) |
| failure to thrive (HP:0001508) | 40 | 16 (0) | no |
| growth delay (HP:0001510) | 105 | 39 (5) | yes: "In rat models, loss of Mecp2 results in growth retardation" (34755500) |
| truncal ataxia (HP:0002078) | 40 | 4 (0) | no |
| abnormal muscle tone (HP:0003808) | 64 | 41 (4) | no (lists; tone named as a cause, of hip displacement) |
| cachexia (HP:0004326) | 40 | 139 (2) | no (cancer cachexia papers) |
| limb apraxia (HP:0030217) | 3 | 0 | no |
| hand flapping (HP:0100023) | 40 | 3 (0) | no |

2 of 12 were reachable from a skeleton step, so they were placed by hand (`symptom_placement.HAND`, seeds in
`HAND_SEEDS`): EEG abnormality under Loss of MeCP2 Epigenetic Regulation and Cortical Excitation/Inhibition Imbalance;
growth delay under Loss of MeCP2 Epigenetic Regulation. Searched as G3.15ah (Opus queries and extraction, Haiku checker,
12 papers a link, PMC full text), then an Opus recheck of every quote in the file and the lead's D5 read.

| link | Haiku sound | Opus sound | papers kept |
|---|---|---|---|
| Loss of MeCP2 Epigenetic Regulation -> EEG abnormality | 1 of 6 | 4 of 6 | 4: 27328325, 21068835, 42802491, 42594875 |
| Cortical Excitation/Inhibition Imbalance -> EEG abnormality | 1 of 5 | 1 of 5 | 1: 42338965 |
| Loss of MeCP2 Epigenetic Regulation -> growth delay | 1 of 6 | 4 of 6 | 3: 34755500, 27313794, 28993314 |

- **EEG abnormality, MeCP2 loss.** 27328325 (Meng 2016, conditional knockout): deleting MeCP2 from glutamatergic
  neurons "induced seizure-like abnormal EEGs"; 21068835 (Chao 2010): MeCP2 deficiency in GABAergic neurons gives
  "abnormal EEG hyperexcitability"; 42802491 quotes Chao 2010 word for word, so it is the same finding, not a third
  lab; 42594875: reactivating Mecp2 in adult deficient mice "rescued ... EEG abnormalities".
- **EEG abnormality, excitation/inhibition.** 42338965 is an autism review ("disturb the E/I balance, leading to network
  instability, EEG irregularities"), sound under the meaning's "in general". Opus turned down the Rett review 34069993
  ("may contribute to seizures and/or EEG epileptiform activity") and Chao 2010's "could cause hyperexcitable network
  activity", both hedged.
- **Growth delay.** 34755500 (review: "loss of Mecp2 results in growth retardation"), 27313794 (Mecp2-/Y rats) and
  28993314 (mecp2-null zebrafish): knockout phenotypes, so model organisms only. 39408797 turned down (a list of rat
  signs, Opus).
- **Cautions.** No person has checked the marks. Haiku alone would have joined both (1 sound quote a link); Opus kept
  6 more quotes. `paper_versions.py`: no new preprint or twin. Cost: searches about $0.85, Opus recheck of the whole
  file $1.61.

**Not reachable, and why.** Dystonia and bradykinesia: every Rett sentence names a dopaminergic deficit, which the
skeleton lacks; HPO has no brain dopamine-deficit term to make a `HAND_NODE` from (only CSF dopamine, HP:0012656, and
substantia nigra neuron loss, HP:0034694, which Rett does not have). Gastroesophageal reflux joins abnormal T-wave,
prolonged QTc and coldness as needing an autonomic step. Feeding difficulties has a cause in the papers (swallowing
dysfunction) but no step for it; 39544232 says it causes growth retardation, a second route if it is ever placed. The
other 6 are named only in lists.

**Ceiling.** 20 of 46 now. The 7 placed-unjoined (G3.15ah-b), dystonia and bradykinesia (a dopaminergic intermediate)
and the 4 autonomic signs would take it to about 33 of 46 (72 percent); the other 13 have no mechanism sentence.

Rerun (cached): as G3.15ah.

## G3.15ah-d: Rett syndrome, dystonia and bradykinesia through a dopaminergic deficit

**Rett syndrome's lowest share 43.5 to 45.7 percent (symptoms 20 to 21 of 46), still its lowest.** Dystonia joins
through a new intermediate, a dopaminergic deficit; bradykinesia does not. Gene 1 of 1, treatment 1 of 1 and steps 10
of 10 as before. 39 chains (36 before). The model now holds 29 of the 46 (27 before).

**Code.** `symptom_placement.HAND_NODE` maps an id to its names. An HPO id takes HPO's label and synonyms as before
(Alzheimer's nigral neuron loss); a local `BIOLEAN:` id takes the names given, label first, which seed the paper
matching and word the link's meaning. HPO has no brain dopamine-deficit term (only CSF dopamine, HP:0012656, and
nigral neuron loss, HP:0034694, which Rett lacks). A GO process (dopamine biosynthesis or secretion) was the other
route; it would make the node a process whose loss is the cause, so every sign on and off it flips, for no gain in
what a quote must say. So the node is `BIOLEAN:rett_syndrome.dopaminergic_deficit`, "Dopaminergic deficit", a
phenotype entity as the skeleton's local steps are, placed under Dysregulated Neuronal Gene Expression (the task's
pick: Mecp2 loss lowers tyrosine hydroxylase) and Loss of MeCP2 Epigenetic Regulation. Its meanings were written by
hand: reduced brain dopamine (level, synthesis or release), fewer tyrosine hydroxylase-positive neurons, or a
dopaminergic deficit or dysfunction count as the node. Seeds: Samaco 2009 (20007372), Panayotis 2011 (20951208), two
monoamine reviews (34366796, 39768168) and G3.15ah-a's sentences (40448273, 34673817, 38250256).

Searched as G3.15ah (Opus queries and extraction, Haiku checker, 12 papers a link, PMC full text), then an Opus
recheck of every quote in the file.

| link | Haiku sound | Opus sound | papers kept |
|---|---|---|---|
| Loss of MeCP2 Epigenetic Regulation -> dopaminergic deficit | 4 of 6 | 5 of 6 | 3: 20007372, 39768168, 34366796 |
| Dysregulated Neuronal Gene Expression -> dopaminergic deficit | 0 of 5 | 1 of 5 | 1: 34366796 |
| dopaminergic deficit -> dystonia | 1 of 2 | 1 of 2 | 1: 40448273 |
| dopaminergic deficit -> bradykinesia | 0 of 2 | 0 of 2 | none |

- **MeCP2 loss to the deficit.** 20007372 (Samaco 2009): deleting Mecp2 from TH-positive neurons "decreased
  corresponding neurotransmitter concentration"; 34366796: "disruption of Mecp2 expression leads to a progressive loss
  of SNc DA neurons" with "diminished DA synthesis capacity"; 39768168 reports Panayotis 2011's fall in TH-positive
  nigral neurons and lower dopamine release. Both reviews cite the mouse work, so the primary evidence is two labs.
  Opus turned down Panayotis's own abstract ("nigrostriatal deficits" does not say dopaminergic).
- **Gene expression to the deficit.** 34366796 alone, and weak: "alterations in ... gene expression (Mecp2) ... can
  impact DA neuron structure and function". Opus kept it; a person may not. Samaco 2009 was turned down here: it names
  deleting Mecp2 (one step upstream) and the enzyme route only as "likely through MeCP2 regulation of rate-limiting
  enzymes".
- **Dystonia.** 40448273 (a Rett movement-disorder cohort): "the progressive nature of dystonia in RTT was attributed to
  dysfunction of the dopaminergic system". A background sentence; 34673817's "suggested to be associated with" was
  turned down as hedged.
- **Bradykinesia stays out.** 38250256 lists it among "signs of the altered dopamine dysfunction in Rett syndrome";
  Opus read "signs of" as not causal, and the causal sentence that follows ("reduction in dopamine content in the
  striatum explains motor deficits", Mecp2-null mice) names motor deficits, not bradykinesia. 25914621 is Parkinson's
  and a threshold, not a cause.
- **Cautions.** No person has checked the marks. Dystonia rests on one background sentence, the small-disease bar.
  `paper_versions.py`: no new preprint or twin. Cost: searches $1.35, Opus recheck of the whole file $2.05.

**Next.** Bradykinesia needs a sentence that a dopamine deficit causes it, in Rett, Mecp2 mice or in general (a
Parkinson's sentence would count under the meaning's "in general" if it is causal). Rigidity and parkinsonism are not
on Rett's checklist, so the node carries no other symptom.

Rerun (cached): as G3.15ah.

## G3.15ah-e: Rett syndrome, bradykinesia off the dopaminergic deficit (and G3.15ah-b)

**Rett syndrome's lowest share 45.7 to 47.8 percent (symptoms 21 to 22 of 46), still its lowest.** Bradykinesia joins
through the dopaminergic deficit G3.15ah-d added. Gene 1 of 1, treatment 1 of 1 and steps 10 of 10 as before. 40
chains (39 before). The model holds 29 of the 46, as before.

**Route.** Seed known papers, then a seeds-only run (G3.12r-c, G3.21a-d-i-h). (G3.28: now one command, `scripts/evidence/sentence_search.py`; see "G3.28" at the end.) A Europe PMC title search,
`TITLE:(dopamine OR dopaminergic) AND TITLE:(bradykinesia OR akinesia OR hypokinesia)`, cited-count order (G3.28's
rerun: this query gives 40 papers and finds 37847966 and 27196975, not 40966690, whose title lacks bradykinesia), then the
PMC full text of the open hits grepped for sentences naming dopamine, bradykinesia and a causal verb. Three papers were
added to `HAND_SEEDS` and read with `--max-papers 0 --keep-earlier`, Opus searcher, extractor and checker:

| link | quotes | Opus sound | papers kept |
|---|---|---|---|
| dopaminergic deficit -> bradykinesia | 6 | 3 | 2: 40966690, 37847966 |

- **40966690** (2026 review, psychomotor retardation): "Reduced dopaminergic transmission in the dorsal striatum leads
  to some of the cardinal motor signs of Parkinson's disease, specifically bradykinesia ..." and "a dopaminergic deficit
  in the sensorimotor striatum is specific to bradykinesia". Both sound.
- **37847966** (essential tremor, DaT imaging): "nigrostriatal degeneration is the key factor contributing to
  bradykinesia in PD". Sound; its conclusion ("correlates with subtle dopaminergic dysfunction") was not.
- **27196975** (loss of D2 receptor signalling drives bradykinesia) gave no quote; 38250256 and 25914621 stay turned
  down as in G3.15ah-d.
- **Cautions.** Both supports are Parkinson's or general sentences, admitted by the meaning's "in general"; no Rett
  paper says the deficit causes bradykinesia. The chain to MECP2 runs through the weak gene-expression link (one review,
  34366796). No person has checked the marks. `paper_versions.py --check`: clean. Cost $0.45.

**G3.15ah-b (the 6 other placed, unjoined symptoms): nothing joins.** A PMC full-text sentence search (G3.28: now `scripts/evidence/sentence_search.py`; Europe PMC
query restricted to `(Rett OR MECP2)` and open access, sentences naming the symptom, the step and a causal verb) for
progressive microcephaly (neuronal size), motor deterioration and profound intellectual disability (synapses, gene
expression), gait ataxia and gait apraxia (excitation/inhibition, calcium, variant), and motor stereotypy (calcium,
electrophysiology). The only Rett sentence it found, 41179085 for motor deterioration, is already a seed and was turned
down. For stereotypy, 42457413 (reducing astrocyte calcium signalling causes repetitive behaviour, mouse) was seeded
and read: no quote; 21068835 (Chao 2010) and 41210134 stay turned down (GABAergic dysfunction, not calcium or
electrophysiology, and not named as the cause). Cost $0.31. These signs are listed in Rett papers, not explained; the
causal literature for each is about other diseases (progressive microcephaly: ST3GAL5, PLAA, AARS) or names a broader
sign (microcephaly, not progressive microcephaly; repetitive behaviour by GABAergic loss).

Rerun (cached), `S=rett_syndrome`, then G3.15ah's `review` and `skeleton_chains.py`:

    uv run python scripts/diseases/symptom_placement.py links $S
    D=data/evidence/$S; L=data/evidence/${S}_symptom_links.json
    uv run python scripts/evidence/link_evidence.py run --links $L \
        --ids dopaminergicDeficit__bradykinesia,alteredNeuronalCalciumSignalingAndElectrophysiology__motorStereotypy \
        --out $D/symptoms --lean BioLean/Lib/Diseases/RettSyndrome/SymptomStatements.lean --searcher-model opus \
        --extractor-model opus --checker-model opus --rejected $D/symptoms-rejected.tsv --max-papers 0 --workers 3 \
        --full-text pmc --keep-earlier
    # the new rows of $D/symptoms/marks.tsv (Opus-checked) are appended to $D/symptoms-opus/marks.tsv

## G3.19-a: cystic fibrosis and malaria, signed and searched (PubMed fallback)

**Cystic fibrosis symptoms 0 to 5 of 21 (23.8 percent), steps 0 to 15 of 29 (51.7 percent); gene (CFTR) and 11
treatments stay 0, so the lowest share stays 0. Malaria symptoms 0 to 2 of 15 (13.3 percent), steps 0 to 2 of 14 (14.3
percent); gene (ABO) and 18 treatments stay 0, so the lowest share stays 0.** The G3.12r searches, paused by Europe
PMC's outage (`## When Europe PMC is down (G3.19)`). Europe PMC answered 503 to every query for the whole run, so every
paper came from the NCBI E-utilities fallback (PR 214). Route: Opus 5.5 queries and extraction, Haiku 5.5 checker,
`--link-workers 2–3`, then an Opus recheck of every quote (`check --checker-model opus` on `all-quotes.tsv`, the full
`marks.tsv`), then `review --recheck` and the lead's D5 audit.

- **Cystic fibrosis** (59 links). Haiku marked 109 of 484 quotes sound on 46 links; the Opus recheck kept 155 of 484
  on 46 links; the lead's D5 audit turned down 2 (a strain-recurrence statistic on the recurrent-infection link; a
  study-methods sentence on the vas-deferens link), neither link losing its join, leaving 153. **Symptoms joined (5):**
  failure to thrive (EPI → poor weight gain), recurrent respiratory infections (chronic bacterial infection),
  focal biliary cirrhosis (hepatobiliary obstruction), male infertility (CBAVD/vas deferens agenesis), chronic
  sinusitis (sinonasal disease). 15 of 29 steps have a sound step-to-step quote; `skeleton_chains.py` derives 18
  chains. 8 checklist symptoms are in the model; the 3 not reached are exocrine pancreatic insufficiency, malabsorption
  and bronchiectasis (their step-to-symptom links found no quote naming the symptom as caused by that step). Cost:
  search $25.51, recheck $12.92.
- **Malaria** (15 links). Haiku marked 53 of 200 sound; the Opus recheck kept 81 on 12 links; no D5 turn-down.
  **Symptoms joined (2):** anaemia (bystander destruction of uninfected erythrocytes in severe malarial anaemia; many
  human and review quotes) and fever (erythrocytic schizont rupture, the malaria paroxysm). 2 of 14 steps have a sound
  step-to-step quote. **One contested link:** ABO-dependent rosetting → infected-erythrocyte sequestration has a sound
  refuting quote (PMID 38259428, on placental rosetting reducing microvascular contact) alongside its support; kept and
  labelled contested, as G3.17q and G3.8s. Malaria is an infection, so most steps act on the parasite (the G3.12c
  pathogen-target gap); the hypnozoite-relapse link is heavily supported but its target (relapsing vivax fever) is not
  a checklist HPO term. Cost: search $9.35, recheck $6.60.
- **Gene and treatments need join links** (G3.12r-a): CFTR and ABO, and the CF modulators / antimalarials, are not in
  the DisMech skeleton, so they join by `JoinEntities.lean` / `JoinStatements.lean` as G3.15z did for cysteamine. Until
  then both lowest shares stay 0.
- **Cautions.** No person has checked the marks. Many kept quotes are from reviews. Europe PMC full text was often
  unavailable (500s) during the outage, so some papers were read from the abstract only.

Rerun (cached, so free except new NCBI fetches; `--pending FILE` if the `claude` CLI cannot run):

    for D in cystic_fibrosis malaria; do
      uv run python scripts/evidence/link_evidence.py run --links data/evidence/${D}_links.json \
        --out data/evidence/$D/links --searcher-model opus --checker-model haiku \
        --rejected data/evidence/$D/rejected.tsv --link-workers 3 --workers 4
      cp data/evidence/$D/links/marks.tsv data/evidence/$D/all-quotes.tsv
      uv run python scripts/evidence/link_evidence.py check --links data/evidence/${D}_links.json \
        --quotes data/evidence/$D/all-quotes.tsv --out data/evidence/$D/opus --checker-model opus --workers 4
    done
    uv run python scripts/evidence/link_evidence.py review --links data/evidence/cystic_fibrosis_links.json \
        --out data/evidence/cystic_fibrosis/links --recheck data/evidence/cystic_fibrosis/opus \
        --rejected data/evidence/cystic_fibrosis/rejected.tsv --lean BioLean/Lib/Diseases/CysticFibrosis/Statements.lean
    uv run python scripts/diseases/skeleton_chains.py data/evidence/cystic_fibrosis_links.json \
        BioLean/Lib/Diseases/CysticFibrosis/Statements.lean BioLean/Lib/Diseases/CysticFibrosis/Chains.lean
    # same review + chains for malaria with its paths

## G3.12n: sickle cell disease, the 4 symptoms left

**Sickle cell symptoms 24 to 27 of 28 (85.7 to 96.4 percent). Genes, treatments and steps were already full, so sickle
cell now counts for G3: small diseases at 90 or more go from 1 to 2 of 100 (atypical HUS and sickle cell).** Chest
pain, abdominal pain and target cells joined; iron deficiency anaemia did not. Without target cells, the weakest of the
three (below), sickle cell would sit at 26 of 28 (92.9) and still count.

**Route.** The G3.5 route by the `claude` CLI: Opus queries and reads, Haiku checks, Opus checks every quote, then the
lead's D5 read. New this time: the lead first searched Europe PMC abstracts sentence by sentence for each symptom and
its cause (e.g. `ABSTRACT:"chest pain" AND ABSTRACT:(rib OR sternal OR ...) AND ABSTRACT:sickle`, grepping sentences
that hold both) and added the papers found as hand seeds, read before any searcher's papers: `HAND_SEEDS` in
`symptom_placement.py` (now added to every link's seeds, not only those with no imported paper) and a new `HAND_SEEDS`
in `skeleton_links.py` (after DisMech's). The seeds settled chest pain and abdominal pain at once (`--max-papers 0
--keep-earlier`); target cells and iron deficiency anaemia were then searched to 48 more papers (`--search-anyway
--keep-earlier`). Model calls cost about $6.

| link | papers read | quotes | Opus sound | kept after the D5 read |
|---|---|---|---|---|
| chest pain (DisMech link) | 7 seeds this time (51 before) | 8 | 3 | 1 (1869989; 29279787 and 38738097 stay turned down from G3.12m) |
| abdominal pain | 12 seeds this time (29 before) | 11 | 6 | 5 papers (15833695, 18390028, 20215064, 30843001, 31949419) |
| target cells | 58 | 3 | 1 | 1 (31696780) |
| iron deficiency anaemia | 56 | 5 | 3 for, 2 against | 0 for; 1 against (40047486) |

- **Chest pain: "presented with severe chest pain secondary to acute infarction of the body of the sternum ... with no
  evidence of acute chest syndrome"** (1869989, a 1991 case report in sickle cell anaemia). It names chest pain itself,
  names the site the meaning asks for (the sternum), and states the cause without a hedge, unlike the "presumed" case
  report turned down in PR 195. Caution: the abstract's bone scan only "suggests" the sternal infarct; the sentence
  quoted states it plainly. Turned down by both checkers: Bellet 1995 (7637747, "thoracic bone infarction is common in
  patients ... hospitalized with acute chest pain", a co-occurrence) and Rucknagel 1991 (1672922, "rib infarcts ...
  cause bone pain", hedged, and bone pain not chest pain).
- **Abdominal pain: "Abdominal pain is very common in SCD and is usually due to sickling"** (20215064, a review of the
  gut and liver in sickle cell disease), with "These episodes are often attributed to micro-vessel occlusion and
  infarcts of mesentery and abdominal viscera" (15833695, a review) and "sickling process may cause acute and chronic
  abdominal pain due to vaso-occlusive crisis" (30843001). The lead turned down one Opus-sound quote: 20215064's "right-sided
  abdominal pain" (a narrower sign, D5); the same paper's general sentence carries the link.
- **Target cells: "target cells or Howell-Jolly bodies, which are erythrocyte sequelae of asplenia"** (31696780, a
  methods sentence in a mouse tissue-engineered spleen study). The meaning allows a general quote ("in sickle cell
  disease or in general"), and "sequelae" says asplenia causes them. Haiku read the "which" as about Howell-Jolly
  bodies alone; Opus read it as both (the plural "are" fits either). The lead kept it: the natural reading of "X or Y,
  which are" covers both, and both are textbook post-splenectomy findings. It is the weakest of the three joins: a
  side sentence, mouse paper, and a parse that the two checkers split on. A reader who turns it down puts sickle cell
  at 26 of 28 (92.9), which still counts.
- **Iron deficiency anaemia stays unjoined, as G3.12m expected.** The only new "for" quotes are about foot-strike
  haemolysis in one endurance runner (42830765, hedged "may"), turned down for the same reason as the PNH case in PR
  195: the meaning is set in sickle cell disease and does not add "or in general". The sickle cell systematic review
  (40047486) still says chronic haemolysis protects against iron deficiency anaemia. This symptom may simply be false
  for sickle cell disease; it is the 28th and not needed for the bar.
- **Landing audit (PR 199) kept all three joins; sickle cell stays at 27 of 28.** *Chest pain (1869989):* passes D5
  and option (b) of the hedge question. It names chest pain and the sternum, and states the cause as the authors'
  finding ("secondary to acute infarction of the body of the sternum"); the only caution, the bone scan "suggesting"
  the infarct, is about how the infarct was shown, not a guess at the cause. PR 195's "presumed ... secondary to an
  acute vaso-occlusive crisis" was a working guess about one patient with no site, so the two differ. *Target cells
  (31696780):* kept. The methods sentence explains why the smears were read for both signs ("to investigate the presence
  of target cells or Howell-Jolly bodies, which are erythrocyte sequelae of asplenia"); reading the clause as covering
  Howell-Jolly bodies alone would leave no reason to look for target cells. Still the weakest join (the paper's results
  report only Howell-Jolly bodies). *Abdominal pain:* "usually due to sickling" (20215064) and "ischemic duodenal
  ulceration ... caused by sickling" (18390028) name the cause plainly, with no hedge. The `HAND_SEEDS` change touches
  only sickle cell (the dict is keyed by disease): `g3.py` on main and on this branch differ only in sickle cell's row.
- **Found on the way.** Regenerating `sickle_cell_disease_symptom_links.json` with `symptom_placement.py links` now
  reorders and swaps other links' imported seed papers (more quoted papers exist since G3.12m), so this change edits
  only the 3 links' `seed_pmids` in the JSON; the code yields the same seeds for them.

```shell
S=sickle_cell_disease D=data/evidence/$S L=BioLean/Lib/Diseases/SickleCellDisease
uv run python scripts/evidence/link_evidence.py run --links data/evidence/${S}_symptom_links.json \
    --ids vasoOcclusion__abdominalPain,abnormalityOfTheSpleen__targetCells --out $D/symptoms --searcher-model opus \
    --extractor-model opus --checker-model haiku --max-papers 0 --keep-earlier --lean $L/SymptomStatements.lean
uv run python scripts/evidence/link_evidence.py run --links data/evidence/${S}_links.json --ids vasoOcclusion__chestPain \
    --out $D/links --rejected $D/rejected.tsv --searcher-model opus --extractor-model opus --checker-model haiku \
    --max-papers 0 --keep-earlier --lean $L/Statements.lean
# then target cells and iron deficiency anaemia: --max-papers 48 --keep-earlier --search-anyway
uv run python scripts/evidence/link_evidence.py check --links data/evidence/${S}_symptom_links.json \
    --quotes $D/symptoms/marks.tsv --out $D/symptoms-opus --checker-model opus
# links: --quotes = $D/opus/marks.tsv plus the new chest pain rows, --out $D/opus
uv run python scripts/evidence/link_evidence.py review --links data/evidence/${S}_symptom_links.json --out $D/symptoms \
    --recheck $D/symptoms-opus --rejected $D/symptoms-rejected.tsv --lean $L/SymptomStatements.lean
uv run python scripts/evidence/link_evidence.py review --links data/evidence/${S}_links.json --out $D/links \
    --recheck $D/opus --rejected $D/rejected.tsv --lean $L/Statements.lean
uv run python scripts/diseases/skeleton_chains.py data/evidence/${S}_links.json $L/Statements.lean $L/Chains.lean \
    data/evidence/${S}_symptom_links.json $L/SymptomStatements.lean
```

## G3.17m: a disease's join links file registers itself

**`gene_steps.py links <slug>` no longer stops at a disease with no `data/evidence/<slug>_join_links.json`.** It
builds what G3.8c, G3.12e and G3.15e wrote by hand from the disease's DisMech skeleton
(`BioLean/Lib/Diseases/<Slug>.lean`, the slug in CamelCase): an empty links file (`context` from the manifest
name, `lean.imports` naming `<Slug>.JoinEntities`, the skeleton's namespace) and a `JoinEntities.lean` that
imports the skeleton (`gene_links.new_links_file`). `--dry-run` writes neither; the first real run writes both,
with the gene entities. The Lean side (`<Slug>.Joins` in `lakefile.toml` and `data/diseases/lean_models.json`) is
still added when `render_joins.py` writes `Joins.lean`: registering a model before it has joins would change
nothing in the measure but would list an empty model. A test checks the rule gives the namespace and imports of
every file registered by hand (all but Parkinson's, in `BioLean.Stress`); the generated context differs only in
case for proper-noun diseases (rule: lower the first letter unless the first word has an apostrophe or is all
capitals, so "Fabry disease" would become "fabry disease"; cosmetic, it only fills the search prompts).

**Dry runs (2026-12-16), links ready / rows to add** (`gene_link_decisions.tsv`, `gene_link_steps.tsv`):
coronary artery disease 18 / 20, Alzheimer's 4 / 24, colorectal cancer 10 / 12, multiple sclerosis 0 / 9, type 1
diabetes 0 / 6. Most rows are step readings: the skeleton steps are phenotypes, so each GO term reaching one needs
`normal`, `dysfunction` or `disorder`.

**Measure unchanged.** `scripts/coverage/g3.py` gives the same report before and after (no data file changes; the
five stay at 0 percent lowest share, no model registered).

## G3.12s: Reactome's cited reactions as seeds for mechanism links (closed, no gain)

**Question.** Can a Reactome reaction (or GO-CAM model) that joins a step link's two ends give the link its
sound quote from the reaction's cited papers, before any open paper search? Tried on hemophilia A's one open
mechanism link, "intrinsic tenase dysfunction lowers thrombin generation" (0 sound quotes after G3.12f's search
of 12 papers; 4 of them state normal tenase function and the checker rightly turned them down).

**Findings (2026-12-16).**

1. **Not imported.** The G2 Reactome import (`data/immunology/reactions.tsv`, 1,917 reactions) holds only the three
   immune branches (R-HSA-168249, -1280215, -1280218); no hemostasis reaction. The imported GO-CAM models
   (`gocam_models.tsv`) hold one coagulation model (thrombin-thrombomodulin activating protein C), not the tenase.
2. **No single reaction joins the two ends.** Live Reactome states the step as two reactions: factor X to Xa by
   VIIIa:IXa (R-HSA-158164) and prothrombin to thrombin by Va:Xa (R-HSA-140664). Its disease module "Defective
   factor VIII causes hemophilia A" (R-HSA-9662001) stops at FXa: "FVIIIa variant:FIXa does not convert FX to the
   active FXa" (R-HSA-9668365). Reactome states molecular conversions, not "dysfunction lowers generation".
3. **The cited papers give no sound quote.** 22 PMIDs from those reactions, the hemophilia A module and the
   "Amplification and propagation of coagulation cascade" pathway (R-HSA-9769743), abstracts read by hand from
   PubMed (Europe PMC returned 503 all evening, so `link_evidence.py` could not run). None says a defective
   tenase lowers thrombin generation. They are of two kinds: normal-function biochemistry (prothrombinase
   assembly, FXa binding sites on FVa, the cell-based model's "large amounts of thrombin are generated on the
   platelet surface"), which the checker turns down as G3.12f's run did; and hemophilia A variant kinetics
   ("The catalytic activities of the factor Xase complex composed of the hemophilia A-associated FVIII species
   were markedly reduced", PMID 12091341), which ends at FXa, so it speaks to the factor VIII deficiency to
   tenase link (already joined) and not this one. The one abstract that names thrombin generation in the defect
   direction (StatPearls, 29261993) names factor VIII deficiency, not the tenase, and G3.12f already turned it down.
4. **Few open links have Reactome's shape.** Of the unjoined step links in 13 disease models scanned (hemophilia A,
   Gaucher, Fabry, achondroplasia, adrenoleukodystrophy, Friedreich ataxia, cystinosis, alpha-mannosidosis,
   aHUS, asthma, Parkinson's steps, rheumatoid arthritis steps, type 2 diabetes), nearly all run from a tissue or
   organ state to a symptom ("reduced longitudinal growth of endochondral bones raises rhizomelia"); Reactome
   models none of these. The molecular links it does model (enzyme deficiency to substrate storage in Gaucher,
   Fabry, alpha-mannosidosis; complement in aHUS) already joined by open search.

**Decision.** Not added as a seed source: on the one link that fit, the reactions' papers state the reaction, not
the link in its direction, and few other open links fit at all. Reactome's papers might still serve gene-to-step
joins (G3.17v), where "the protein does this reaction" is closer to what the link says; that is its own check.

## G3.4c: EOMES moved to cytokine production (RA)

Since G3.4b, RA's step 15 ("Synovial Cellular Heterogeneity") is local: the cell make-up of the synovium, not GO's
leukocyte activation, which is how GO placed EOMES (CD8 T cell differentiation, IMP 17566017). Its claim read "EOMES
raises synovial cellular heterogeneity" while its quotes said something else. Reread on disk, no search: the 3 sound
quotes (17566017 siRNA in human CD8 T cells; 37279078 EOMES knockout NK cells; 42553973 a review) each say EOMES
raises IFN-gamma production, which is step 2, inflammatory cytokine production, and none names the synovium's cells.
EOMES moves by hand to step 2 (`gene_link_decisions.tsv` row, `dismech_step` 2 in the links file, as G3.8s's hand
placements). The one sound quote against (42757465: EOMES lowers CD226, limiting CD8 T-cell activation and
proliferation) names no cytokine, so it is turned down for the moved link (`joins/rejected.tsv`). Not passed, though
it now reads on the step: 14605368 (ectopic Eomes gives effector CD8 T cells IFN-gamma, perforin and granzyme B,
marked partly); `link_evidence.py` cannot pass a quote, and EOMES has 3 papers already.

Result: RA's shares do not move; EOMES's statement goes from unsupported to established (`g3.py`: established 56 to
57); its 2 chains through step 15 become 7 through cytokine production. Rerun (cached, no model call):

    L=data/evidence/rheumatoid_arthritis_join_links.json; D=data/evidence/rheumatoid_arthritis/joins
    R=BioLean/Lib/Diseases/RheumatoidArthritis
    uv run python scripts/evidence/link_evidence.py review --links $L --out $D --rejected $D/rejected.tsv \
        --lean $R/JoinStatements.lean
    uv run python scripts/diseases/render_joins.py $L $R/JoinStatements.lean $R/Joins.lean
    uv run python scripts/diseases/render_step_chains.py \
        --steps data/evidence/rheumatoid_arthritis_step_links.json $R/StepStatements.lean \
        --symptoms data/evidence/rheumatoid_arthritis_symptom_links.json $R/SymptomStatements.lean \
        --joins $L $R/JoinStatements.lean --out $R/Chains.lean

CLNK sits on step 15 the same way (G3.8s, "leukocyte activation", not joined): G3.4e.

## G3.4e: CLNK moved to the autoimmune response (RA)

CLNK sat on step 15 by G3.8s's hand placement, its meaning still reading the step as leukocyte activation, the reading
G3.4b retired. CLNK (MIST) is an SLP-76-family adaptor for B-cell receptor, T-cell and mast-cell Fc epsilon RI
signalling; GO places it by mast-cell degranulation (IBA, step 15's old term) and by NK-cell cytokine production (IEA
only, step 2). Neither names an RA step well; lymphocyte activation is step 1, Autoimmune Response, where the T-cell
activation links already sit. CLNK moves by hand to step 1 (`gene_link_decisions.tsv`, `dismech_step` 1), meaning
rewritten to lymphocyte (or mast-cell immunoreceptor) activation. No search: CLNK had no sound quote, so nothing
moves. Its cached marks were checked against the old meaning; a new search should recheck them. Rerun as G3.4c.

## G3.12r-a: malaria, the gene and treatments joined

**Malaria's lowest share 0 to 13.3 percent; symptoms (2 of 15) now set it.** The checklist gene ABO joins (genes 0 to
1 of 1, 100 percent) and 13 of the 18 checklist antimalarials join (treatments 0 to 13 of 18, 72.2 percent); steps stay
2 of 14 and symptoms 2 of 15, so symptoms are now the floor. Registered as `Malaria.Joins` (`JoinEntities.lean` with
the 18 drugs, `Joins` in `lakefile.toml` and `lean_models.json`; the small-disease joins test covers malaria). The
malaria half of G3.12r-a; cystic fibrosis was a separate agent.

| link | step | claim | basis |
|---|---|---|---|
| ABO | 8, ABO-dependent rosetting and severe malaria risk | raises | the A/B antigen the gene's glycosyltransferase builds is the rosetting receptor; non-O groups form larger rosettes, O is protective |
| 16 blood schizonticides | 3, erythrocytic schizont rupture and malaria paroxysm | lowers | each kills the asexual intraerythrocytic (blood-stage) parasite, so erythrocytic schizogony and the febrile paroxysm fall |
| primaquine, tafenoquine | 10, hypnozoite persistence and vivax relapse | lowers | 8-aminoquinolines kill the dormant liver-stage hypnozoite (radical cure), preventing P. vivax/ovale relapse |

**Search (2026-12-17), Europe PMC 503 all run, so every search and fetch went through the PubMed fallback (G3.19).**
Opus 5.5 queries and extraction, Haiku 5.5 checker (`claude` CLI), 12 papers a link beyond seeds, `"need": 1` (small
disease), then an Opus recheck of every quote (`check --checker-model opus` on `all-quotes.tsv`), then `review
--recheck`. Cost: search $5.61, recheck $2.79. 52 sound quotes.

- **ABO (gene), kept:** "Rosetting iRBCs show a 'preference' for uninfected A or B RBCs, and form larger, more stable
  rosettes than with O RBCs ... The protection against severe malaria associated with blood group O" (37708213, 2023
  review). One sound paper (the bar for a small disease).
- **Joined treatments (13):** amodiaquine, chloroquine, halofantrine, lumefantrine, mefloquine (4-aminoquinolines /
  aryl-amino-alcohols, haem/hemozoin), artemisinin, artemether, artenimol, artesunate (endoperoxides), atovaquone
  (cytochrome bc1), doxycycline (apicoplast), and primaquine, tafenoquine (8-aminoquinolines, hypnozoites). Examples:
  "Artemisinin derivatives ... are effective at killing all asexual blood stages of P. falciparum" (31210357);
  "Doxycycline is a slow-acting blood schizontocidal agent" (26555664); "Complete inhibition of trophozoite and
  schizont maturation occurred in the wells containing 400 ng/ml of artesunate" (24663013); "Tafenoquine is an
  alternative anti-relapse treatment for vivax malaria" (33306921).
- **Not reached (5 treatments):** hydroxychloroquine (no quote found — it is not a first-line antimalarial in modern
  use), quinine (the two quotes were about haem morphology and sequestration catalysis, not killing the blood-stage
  parasite), proguanil (quotes named only its metabolite cycloguanil's DHFR action, not proguanil killing the
  parasite), pyrimethamine (one quote, an anticancer/antibacterial DHFR aside), artemotil (one quote, not sound). These
  are search misses under PubMed's relevance order, not modelling gaps; a rerun once Europe PMC is back may find
  parasite-killing quotes for quinine, proguanil and pyrimethamine.
- **Cautions.** No person has checked the marks. Many kept quotes are from reviews. PubMed's relevance order is not
  Europe PMC's most-cited order, so a rerun once Europe PMC is back may read other papers (to prefer Europe PMC again,
  delete the cache records whose `source` is `pubmed`).

Rerun (cached, so free except new NCBI fetches), then the review and render:

    uv run python scripts/evidence/link_evidence.py run --links data/evidence/malaria_join_links.json \
        --out data/evidence/malaria/joins --lean BioLean/Lib/Diseases/Malaria/JoinStatements.lean \
        --searcher-model opus --checker-model haiku --rejected data/evidence/malaria/joins/rejected.tsv \
        --max-papers 12 --link-workers 3
    cp data/evidence/malaria/joins/marks.tsv data/evidence/malaria/joins/all-quotes.tsv
    uv run python scripts/evidence/link_evidence.py check --links data/evidence/malaria_join_links.json \
        --quotes data/evidence/malaria/joins/all-quotes.tsv --out data/evidence/malaria/joins-opus --checker-model opus
    uv run python scripts/evidence/link_evidence.py review --links data/evidence/malaria_join_links.json \
        --out data/evidence/malaria/joins --recheck data/evidence/malaria/joins-opus \
        --rejected data/evidence/malaria/joins/rejected.tsv --lean BioLean/Lib/Diseases/Malaria/JoinStatements.lean
    uv run python scripts/diseases/render_joins.py data/evidence/malaria_join_links.json \
        BioLean/Lib/Diseases/Malaria/JoinStatements.lean BioLean/Lib/Diseases/Malaria/Joins.lean

## G3.17b: coronary artery disease, the 36 curated GO-placed genes searched

**Genes 1 of 36 at the 2-paper bar (SH2B3).** Open Europe PMC/PubMed search (not Reactome-seeded, per G3.17v/PR 218),
Haiku searcher and checker at 12 papers a link, then an Opus recheck of every Haiku-sound quote. PR 224.

**Sign curation (read every basis, G3.17l).** 18 of the 36 genes needed a step or decision row; the other 18 took the
GO sign as is. Step 2 (subendothelial LDL retention) reads as a *dysfunction*, so a gene that takes part in cholesterol
homeostasis lowers it by default (LDLR, ABCA1, ABCG5, ABCG8, APOA5); decision rows flip the pro-atherogenic genes to
raises (PCSK9 degrades LDLR; CETP, APOC3, LIPC, LIPG). Step 3 (macrophage foam cell formation) reads *normal*, so its
genes raise it (APOB, LPL, FTO); SCARB1 and DAB2IP flipped to lowers (reverse cholesterol transport; protective). Step
4 (plaque formation) takes GO's "positive regulation of smooth muscle cell proliferation" as raises (CDH13, PHB1).
CELA2A on step 6 signed raises by decision (bare "regulation of platelet aggregation").

**Caveat: PubMed abstracts only.** Europe PMC answered 503 for the whole run, so the search fell back to NCBI
E-utilities and read abstracts with no full-text paragraphs. Yield is a floor; the cached rerun on Europe PMC full text
is G3.17b-a.

**Result.** 425 papers read, 13 sound quotes after the Opus recheck.

| | genes |
|---|---|
| **Joined, 2 supporting papers (1):** | SH2B3 (LNK deficiency accelerates arterial thrombosis and NETosis in hypercholesterolaemia, PMIDs 27430239, 34846914; its normal product lowers coagulation, matching GO's negative regulation of platelet aggregation) |
| **One supporting paper:** | APOE (apoE stimulates NO synthase), FN1, HGFAC (coagulation), LPL (foam cells; a second quote turned down by Opus) |
| **Sound refutation, GO sign opposite to the disease-level evidence:** | CDH13 (2 papers: CDH13 loss is atherogenic, so it lowers plaque, not raises), FTO (4), SCARB1 (1) |
| **No sound quote (the rest):** | ABCA1, ABCG5, ABCG8, ADAMTS7, APOA5, APOB, APOC3, CELA2A, CETP, COL4A1, COL4A2, DAB2IP, FURIN, IL6R, LDLR, LIPC, LIPG, LOXL4, PCSK9, PHB1, PLG, PPARG, SERPINH1, SMAD3, ST3GAL4, SVEP1, TGFB1, UBASH3B |

The three refutations are worth a reread (G3.17b-a): the GO/mechanistic sign (CDH13 raises SMC proliferation; FTO
raises lipid storage; SCARB1 via cholesterol storage) runs opposite to the whole-disease direction the papers report.
No person has checked the marks.

    uv run python scripts/diseases/gene_steps.py links coronary_artery_disease   # writes links file + JoinEntities.lean
    D=data/evidence/coronary_artery_disease/joins
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/coronary_artery_disease_join_links.json \
        --out $D --searcher-model haiku --checker-model haiku --max-papers 12 --link-workers 5 \
        --rejected $D/rejected.tsv --lean BioLean/Lib/Diseases/CoronaryArteryDisease/JoinStatements.lean
    awk -F'\t' 'NR==1{for(i=1;i<=NF;i++) if($i=="sound") c=i; print; next} $c=="yes"' $D/marks.tsv > ${D}-opus/haiku-sound.tsv
    uv run python scripts/evidence/link_evidence.py check --links data/evidence/coronary_artery_disease_join_links.json \
        --quotes ${D}-opus/haiku-sound.tsv --out ${D}-opus --checker-model opus
    uv run python scripts/evidence/link_evidence.py review --links data/evidence/coronary_artery_disease_join_links.json \
        --out $D --recheck ${D}-opus --rejected $D/rejected.tsv \
        --lean BioLean/Lib/Diseases/CoronaryArteryDisease/JoinStatements.lean
    uv run python scripts/diseases/render_joins.py data/evidence/coronary_artery_disease_join_links.json \
        BioLean/Lib/Diseases/CoronaryArteryDisease/JoinStatements.lean BioLean/Lib/Diseases/CoronaryArteryDisease/Joins.lean

## G3.17b-a: CAD rerun on Europe PMC full text, and two signs flipped

**Genes 1 -> 4 of 154 at the 2-paper bar (SH2B3, LPL, CDH13, FTO).** Europe PMC was healthy, so the whole G3.17b
search was rerun on full text with `run --refetch-pubmed` (searches on Europe PMC, full texts from PMC when Europe
PMC's full text timed out mid-run, as it did here; G3.24). Haiku searcher and checker at 12 papers a link, Opus recheck
of every Haiku-sound quote, same review. PR (G3.17b-a).

**Full text alone moved one gene, both ways.** LPL rose from 1 to 2 supporting papers (foam-cell formation; PMIDs
10377176, 12573449), so it joined. SCARB1's one abstract-era refute did not survive the full-text search (0 sound
quotes now), as the full-text lesson (G3.17d-a, G3.17d-b) warned a floor can fall as well as rise. SH2B3 stayed joined
(now 4 papers). APOE stayed at one supporting paper.

**Two contested signs flipped where the disease-level direction is settled (the point of the reread).** G3.17b read
three genes as GO-signed against the whole-disease evidence; full text settles two of them, so their decision rows are
flipped (`gene_link_decisions.tsv`) and the links regenerated:

- **CDH13: raises -> lowers plaque formation.** Three knockout papers agree T-cadherin deficiency *enhances*
  atherogenesis and plaque (PMIDs 28062540, 42871922, 41645736), so the normal product lowers plaque; GO's "positive
  regulation of smooth muscle cell proliferation" names a molecular function, not the net disease effect. Joined,
  3 supporting / 1 against (the one against, from 41645736, is the same SMC/calcium-signalling mechanism GO encodes, so
  the gene stays mechanistically contested while its disease-level direction is settled).
- **FTO: raises -> lowers foam cell formation.** Three papers agree FTO-catalysed m6A demethylation *lowers* macrophage
  lipid uptake and foam-cell formation (reduced PPARgamma, raised cholesterol efflux; PMIDs 28253220, 35005107,
  42889010). G3.17b's abstract-level reasoning (FTO knockdown lowers foam cells, so the gene raises them) was backwards.
  Joined, 3 supporting / 0 against.
- **SCARB1: unchanged (lowers).** Its reasoned decision (SR-BI mediates reverse cholesterol transport; deficiency
  worsens atherosclerosis) is the settled direction and is now unrefuted, so no flip.

Flipping the sign makes the link's own fresh search (the searcher re-queries for the corrected direction) return the
supporting papers the old framing counted as refutations, so these are not the same papers with their stance inverted
by hand. No person has checked the marks. g3.py reads CAD genes 4 of 154 (established 2, the two single-against/short
links unsupported); `uv run pytest -q` 526 passed; the Diseases `CoronaryArteryDisease.Joins` module builds.

    # flip CDH13 and FTO in data/diseases/joins/gene_link_decisions.tsv, drop their two links from the json, then:
    uv run python scripts/diseases/gene_steps.py links coronary_artery_disease   # regenerates the two flipped links
    D=data/evidence/coronary_artery_disease/joins
    uv run python scripts/evidence/link_evidence.py run --refetch-pubmed --links data/evidence/coronary_artery_disease_join_links.json \
        --out $D --searcher-model haiku --checker-model haiku --max-papers 12 --link-workers 5 \
        --rejected $D/rejected.tsv --lean BioLean/Lib/Diseases/CoronaryArteryDisease/JoinStatements.lean
    # then the same haiku-sound, Opus check, review and render steps as G3.17b above

## G3.17e: colorectal cancer, the 22 curated GO-placed genes searched

**Genes 5 of 22 at the 2-paper bar (BMP2, ERBB2, FBXO11, PIK3CA, SH2B3), so genes 0 -> 5 of 55.** Open Europe
PMC/PubMed search (not Reactome-seeded, per G3.17v/PR 218), Haiku searcher and checker at 12 papers a link, then an
Opus recheck of every Haiku-sound quote. PR for G3.17e. Colorectal's model had no joins before this (symptoms, steps
and treatments all 0), so the lowest share stays 0; the gene checklist goes 0 -> 5 of 55.

**Sign curation (read every basis, G3.17l).** Step rows for the two phenotype steps whose Lean entity is not a GO term:
step 4 (WNT and RAS Pathway Cooperation, via GO:0016055 Wnt and GO:0000165 MAPK) and step 6 (EMT-Linked Invasive
Dissemination, via GO:0001837 EMT) both read as *normal* (active pathway raises the step), so APC and DUSP10 (negative
regulation) lower step 4, the rest raise. Steps 8 (angiogenesis), 9 and 11 (PI3K/AKT) are GO-term entities, so the GO
sign carries. Three decision rows: AMER1 lowers (WTX destruction-complex tumour suppressor; GO annotates both
directions of canonical Wnt), CTNNB1 moved to step 4 (beta-catenin is the central WNT effector; GO's step-8
angiogenesis placement is secondary and mixed in sign), SMAD4 lowers (a colorectal tumour suppressor whose loss drives
invasion, though GO reads it as taking part in TGF-beta-induced EMT).

**Caveat: PubMed abstracts only.** Europe PMC answered 503 for the whole run, so the search fell back to NCBI
E-utilities and read abstracts with no full-text paragraphs. Yield is a floor; the cached rerun on Europe PMC full
text is the next step (delete the `source: pubmed` cache records and rerun). Two concurrent gene searches (this one and
Alzheimer's G3.17d) exhausted the unauthenticated NCBI 3-req/s limit twice (429s); the run finished at
`--link-workers 1`, resuming the cached links.

**Result.** 298 papers read, 19 sound supporting + 5 sound refuting quotes after the Opus recheck.

| | genes |
|---|---|
| **Joined, 2+ supporting papers (5):** | FBXO11 (lowers EMT invasion: FBXO11 degrades Snail/ZEB1, 3 papers), SH2B3 (lowers PI3K/AKT: LNK binds SHP2 and represses PI3K-AKT, 3 papers, 1 off-tissue refute), BMP2 (raises EMT-linked invasion, 2 papers, 1 refute), ERBB2 (raises PI3K/AKT, 2), PIK3CA (raises PI3K/AKT: activating His1047Arg, 2) |
| **One supporting paper (short of the bar):** | APC (lowers WNT/RAS cooperation), FGFR3 (raises PI3K/AKT), TGFBR2 (raises angiogenesis) |
| **Sound refutation, GO/decision sign opposite to the disease-level evidence:** | SMAD4 (1 CRC-supporting lowers vs 2 off-tissue TGF-beta-EMT papers where SMAD4 knockdown reduces invasion), BMP4 (BMP4 inhibits tumour angiogenesis via TSP1 in CRC, so it lowers, not raises) |
| **No sound quote (the rest):** | AMER1, AXIN2, BRAF, BRCA1, CTNNB1, DUSP10, EP300, FGFR2, FLCN, NRAS, PTGER4, SMAD7 |

**Reactome seeds add nothing an open search does not find (G3.17v confirmed).** For the gene-defines-step cases the
Reactome PMIDs (`reactome_gene_seeds.tsv`) were dropped into the query: PIK3CA (PI3K is step 11) and CTNNB1
(beta-catenin is step 4). NRAS also defines the RAS branch of step 4, but its 150 Reactome reaction PMIDs are the
generic RAS-cycle biochemistry G3.17v flagged, so they were not dropped in. PIK3CA joined on search papers, not its
seeds (`seed_papers_with_sound_support` 0); CTNNB1 read 37 papers (seeds + search) and found no sound quote.

SMAD4 and BMP4 are worth a reread (as CAD's CDH13/FTO/SCARB1): the GO or decision sign runs opposite to the
whole-disease direction the papers report. Like CAD (G3.17b), these large-disease gene joins are not yet wired into
g3.py's `lean_models.json` registry, so the G3 headline measure does not count them yet. No person has checked the
marks.

**Audit against PR 228's two counting bugs (G3.22), 2026-12-17.** PR 228 (Alzheimer's, same pipeline) over-counted two
genes: GRN joined on a bioRxiv preprint PMID plus its published-article PMID (one paper counted twice), and CD33 joined
on one supporting + one refuting sound quote counted as two supports. All 5 of colorectal's joined genes were checked
against both classes. **None fails; the count stands at 5.** The qualifying supporting PMIDs are all distinct papers
with distinct PMCIDs, none a preprint/published pair (BMP2 15110716 + 19639199; ERBB2 23200669 + 34663410; PIK3CA
23275335 + 33318517; FBXO11 25827072 + 39309441 + 39409891; SH2B3 22028877 + 27430239 + 35589677). Every counted quote
is genuinely `mark=supports` on reread; the refuting quotes (BMP2 40288441, SH2B3 24704825) sit in `sound_refutes` and
are excluded from `papers_with_sound_support`, which the counting code (`link_evidence.py` `sound_pmids(..., "supports")`)
dedupes by PMID. The off-tissue reliance of the marginal 2-paper joins (BMP2 myocardial, ERBB2 mammary, PIK3CA
lymphocyte/glioma) is a separate quality concern already queued as the full-text rerun G3.17e-a, not one of these two
bugs.

**BMP2's second paper challenged (PR 229 Codex P2), kept, 2026-12-17.** A reviewer argued PMID 15110716 is unsound for
this link: it describes embryonic endocardial cells forming cardiac-cushion mesenchyme and invading a collagen gel (a
developmental endothelial-to-mesenchymal transition), not the colorectal model's cancer-cell dissemination, and if
dropped BMP2 falls to 1 supporting + 1 refuting and fails the bar (4 of 55). Decided on the project's rule for
off-tissue papers (the three-part soundness test in `link_evidence.py`, which gates on mechanism and direction, not
tissue or disease; off-tissue cell and animal quotes count, as ERBB2's mammary and PIK3CA's lymphocyte/glioma joins
do). The kept quote names BMP-2 and the step: adding BMP-2 drove a marker-switch EMT (endothelial PECAM-1 lost,
mesenchymal SM alpha-actin gained) *with invasion into collagen gels*, a gain-of-function in the stated direction. The
step is GO:0001837 (epithelial to mesenchymal transition); cardiac-cushion EndMT is its GO is-a child
(GO:0003198, EMT involved in endocardial cushion formation), so the phenotype is a subtype of the link's step, not a
neighbouring one — unlike this paper's *other* quote (cushion-cell *formation*), which was turned down for naming only
cell formation, not EMT or invasion. So 15110716 legitimately states the EMT-invasion mechanism and stays; **BMP2
keeps its two supporting papers, colorectal stays 5 of 55.** Honest caveat (unchanged): BMP2's join is genuinely
contested *within colorectal cancer* — its one in-CRC support (19639199, CT26, BMP2 siRNA prevents invasion) is opposed
by one in-CRC sound refute (40288441, HCT116/HT29/CT26, BMP2 overexpression reverses invasion), so the directional
claim is tie-broken by the off-tissue cardiac paper. That off-tissue reliance is the quality concern already queued for
the full-text rerun G3.17e-a, not a soundness failure under the rule.

    uv run python scripts/diseases/gene_steps.py links colorectal_cancer   # writes links file + JoinEntities.lean
    D=data/evidence/colorectal_cancer/joins
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/colorectal_cancer_join_links.json \
        --out $D --searcher-model haiku --checker-model haiku --max-papers 12 --link-workers 1 \
        --rejected $D/rejected.tsv --lean BioLean/Lib/Diseases/ColorectalCancer/JoinStatements.lean
    awk -F'\t' 'NR==1{for(i=1;i<=NF;i++) if($i=="sound") c=i; print; next} $c=="yes"' $D/marks.tsv > ${D}-opus/haiku-sound.tsv
    uv run python scripts/evidence/link_evidence.py check --links data/evidence/colorectal_cancer_join_links.json \
        --quotes ${D}-opus/haiku-sound.tsv --out ${D}-opus --checker-model opus
    uv run python scripts/evidence/link_evidence.py review --links data/evidence/colorectal_cancer_join_links.json \
        --out $D --recheck ${D}-opus --rejected $D/rejected.tsv \
        --lean BioLean/Lib/Diseases/ColorectalCancer/JoinStatements.lean
    uv run python scripts/diseases/render_joins.py data/evidence/colorectal_cancer_join_links.json \
        BioLean/Lib/Diseases/ColorectalCancer/JoinStatements.lean BioLean/Lib/Diseases/ColorectalCancer/Joins.lean

## G3.17e-a: colorectal genes rerun on Europe PMC full text; SMAD4 and BMP4 reread

**Genes 7 -> 3 of 55 (12.7 -> 5.5 percent): full text lowered the floor.** G3.17e was PubMed abstracts only (Europe PMC
down), so its yield was a floor. This rerun used the G3.24 fallback (`run --refetch-pubmed`): Europe PMC's search
answered in about 1 s, its full-text service 500'd for most papers, so the rest of the run read PMC's copy or the
abstract. Haiku searcher and checker at 12 papers a link, then an Opus recheck of every Haiku-sound quote. As the
Alzheimer's lesson warned (G3.17d-a), full text did **not** lift the floor — it lowered it, because full text gave
Opus the variant- and tissue-direction context the abstracts hid, and because Europe PMC's search ranking returned a
different paper set from PubMed's. No person has checked the marks.

| | genes |
|---|---|
| **Joined, 2+ supporting papers (3):** | FBXO11 (lowers EMT invasion, 2), FGFR3 (raises PI3K/AKT, 2 — **newly joined**), SH2B3 (lowers PI3K/AKT, 2) |
| **Dropped from the G3.17e bar (5):** | AXIN2, BMP2, ERBB2, PIK3CA, TGFBR2 (each 1 sound support or fewer on full text after the Opus recheck) |
| **One supporting paper:** | APC (lowers WNT/RAS), SMAD4 (lowers EMT invasion, 1 in-CRC support), SMAD7 (lowers seed-and-soil) |

**SMAD4 reread: sign "lowers" confirmed, still below the bar.** The one in-CRC full-text paper (42014683) calls SMAD4
"a key tumor suppressor that can mediate anti-metastatic effects of TGF-β signaling" and shows ectopic SMAD4 suppresses
invasion — so in colorectal cancer SMAD4 lowers invasive dissemination, which supports the decision-row sign. The one
sound refute (30741461) is off-tissue (esophageal ESCC, where SMAD4 knockdown reduced invasion). So the GO reading
("raises", from SMAD4 taking part in TGF-β-induced EMT) is the off-tissue direction; the disease-level direction
(SMAD4 is a CRC tumour suppressor whose loss drives invasion) is settled and the "lowers" decision stands. SMAD4 has 1
in-CRC support + 1 off-tissue refute, so it does not reach the 2-paper bar.

**BMP4 reread: GO sign "raises" kept, not flipped; 0 sound quotes.** The full-text rerun found no sound quote for
BMP4. Its only directional new quote (43122973, abstract, not sound) says "BMP4 overexpression restored PI3K/AKT
phosphorylation and VEGFA production", which points the GO way (BMP4 raises angiogenesis), not toward the older
TSP1-inhibition story that G3.17e noted. One off-context paper does not settle a flip against GO's angiogenesis
annotation, and the full text surfaced no in-CRC evidence that BMP4 lowers angiogenesis, so the sign is left as GO's
"raises" with no statement (0 sound quotes). The sign reread is therefore not settled to "lowers"; this stays the GO
reading, like G1.13q's judge calls.

**Scope and drugs untouched.** This run reruns only the 22 gene links (`--ids` the G- links). The committed drug marks
(`$D/marks.tsv` T- rows), the drug statements in `JoinStatements.lean` / `Joins.lean`, and therefore treatments
(7 of 16) are byte-for-byte as before. Only the gene statements changed in the Lean. The colorectal lowest share stays
**genes**, now 5.5 percent (was 12.7). Audit against the G3.22 counting bugs: the 3 joined genes rest on distinct
supporting PMIDs (FBXO11 25827072 + 42469172; FGFR3 42337603 + 42882896; SH2B3 22028877 + 27430239), none a
preprint/published pair, and refuting quotes are excluded from the count. `scripts/dev/lake.sh build Diseases` (3302
jobs) and `uv run pytest -q` (535 passed, 4 skipped) green.

Rerun (cached from here), `D=data/evidence/colorectal_cancer/joins`:

    GENE_IDS=$(python3 -c "import json;print(','.join(l['id'] for l in json.load(open('data/evidence/colorectal_cancer_join_links.json'))['links'] if l['id'].startswith('G-')))")
    uv run python scripts/evidence/link_evidence.py run --refetch-pubmed --searcher-model haiku --checker-model haiku \
        --max-papers 12 --link-workers 8 --ids "$GENE_IDS" --links data/evidence/colorectal_cancer_join_links.json \
        --out $D --rejected $D/rejected.tsv
    awk -F'\t' 'NR==1{for(i=1;i<=NF;i++) if($i=="sound") c=i; print; next} $c=="yes"' $D/marks.tsv > ${D}-opus/haiku-sound.tsv
    uv run python scripts/evidence/link_evidence.py check --links data/evidence/colorectal_cancer_join_links.json \
        --quotes ${D}-opus/haiku-sound.tsv --out ${D}-opus --checker-model opus
    uv run python scripts/evidence/link_evidence.py review --links data/evidence/colorectal_cancer_join_links.json \
        --out $D --recheck ${D}-opus --rejected $D/rejected.tsv \
        --lean BioLean/Lib/Diseases/ColorectalCancer/JoinStatements.lean
    uv run python scripts/diseases/render_joins.py data/evidence/colorectal_cancer_join_links.json \
        BioLean/Lib/Diseases/ColorectalCancer/JoinStatements.lean BioLean/Lib/Diseases/ColorectalCancer/Joins.lean

Note: the `run` is restricted to the gene `--ids` on purpose — the links file now also holds the drug links (added in
G3.21a), and an unrestricted run re-extracts those with Haiku and overwrites their Opus marks. If a rendered
`JoinStatements.lean` ever shows a *duplicate* `drug_*_pi3k...` statement, it is the two duplicate pi3k drug entries in
the links JSON being emitted twice; keep one. (G3.17e-a-next removed the duplicate entries from the JSON, so a plain
`review`/`render_joins` is now safe.)

## G3.17e-a-next: colorectal genes, the 5 dropped by full text chased with a wider Opus search

**Genes 3 -> 7 of 55 (5.5 -> 12.7 percent): a wider Opus search recovered 4 of the 5 that G3.17e-a's full-text rerun
dropped (AXIN2, BMP2, ERBB2, PIK3CA join; TGFBR2 stays out).** Colorectal's lowest share was genes at 5.5 percent and
is still genes, now 12.7 percent (symptoms sit just above at 14.8). This reverses the G3.17e-a drop (7 -> 3) by a better
search, not the abstract-only one it reversed: Opus as searcher *and* checker, 24 papers a link (G3.17n-b's method),
`--keep-earlier --search-anyway`, and three hand seeds added to PIK3CA (15016963 the discovery paper, 15950905 mutant
PIK3CA promotes invasion, 15930273 functional analysis in CRC). Europe PMC's full-text service was 500ing, so the run
used `BIOLEAN_EPMC_DOWN=1` (straight to NCBI/PMC). No person has checked the marks.

**Rule 4 (step out before grinding): could an import remove this? No.** These genes are already GO-placed on their steps
(the join's `basis` is a GO annotation); what is missing is not placement but two sound mechanistic quotes in the right
direction (D5). Open Targets associations, Monarch gene-disease edges and GO-CAM causal models give scores, edges and
PMIDs, not a directional quote read from paper text, so at best they supply candidate PMIDs as *seeds* — which is
exactly what the hand seeds do here. The lever is a better literature search, so that is what this task used.

**The recovery is from new papers, not re-judging old ones more leniently.** Each gene kept the one supporting paper
G3.17e-a had and gained a second (or more) that the narrower Haiku-at-12-papers search had not surfaced; the Opus
searcher's queries and the 24-paper depth found them, and PIK3CA's hand seed 15930273 became one of its supports. So
the gain is additional real papers, not the same papers flipped sound. Distinct-paper / preprint audit (G3.22): the
qualifying supporting PMIDs below are distinct papers, none a preprint/published pair.

| gene | step | sound support papers | verdict | read |
|---|---|---|---|---|
| **AXIN2** | 6 EMT invasion (raises) | 4 (17072303, 22745173, 41873832, 42374479) | clean | in-CRC. 22745173: "Silencing Axin2 ... reverses EMT, and inhibits CRC invasive and metastatic activities". 17072303 (the GO seed): Wnt engages invasion "through an Axin2-dependent pathway that stabilizes the Snail1" effector. Sign "raises EMT" is right after all. |
| **PIK3CA** | 11 PI3K/AKT (raises) | 8 (incl. 15930273 hand seed, 18755892) | mostly supporting | in-CRC. 15930273: activating mutants "strongly activated Akt". 18755892: PIK3CA knockdown in CRC cells "inhibited downstream PI3K signaling" — but this same paper also carries a refuting sentence, so it is a same-paper contested source. Still clears on 7 other distinct supports. |
| **ERBB2** | 11 PI3K/AKT (raises) | 5 (26690310, 32773196, 34663410, 38875362, 42515723) | direction right, evidence class-level | both top quotes are review / general statements ("HER2 ... activates the MEK-ERK and PI3K-AKT pathways"), not CRC-specific experiments. Counts under the off-tissue rule (direction + mechanism), but weaker than AXIN2/PIK3CA. |
| **BMP2** | 6 EMT invasion (raises) | 7 support / **4 refute** | **genuinely contested** | crosses the 2-paper bar but is heavily contested within CRC. Top supports are off-tissue developmental EMT (15110716 cardiac-cushion EndMT, debated in PR 229; 18184661 TbetaRIII-mediated EMT). Verdict logic marks it contested, not established. |
| **TGFBR2** | 8 angiogenesis (raises) | **1** (27080303) | not recovered | stays below the bar. Its sign ("raises angiogenesis", GO ISS branching blood-vessel morphogenesis) is also the dubious one — TGFBR2 is commonly *inactivated* in MSI colorectal cancer — so a single support is the honest floor and it is left out. |

**Verdicts (g3.py readout):** colorectal now 40 links, 29 meeting the 2-quote bar (was 39 / 25), established 18
(was 16), contested 3, refuted 0; links with a sound quote against 5/40; human evidence 33/141. Of the 4 recovered,
AXIN2 and ERBB2 are clean supports, PIK3CA is strong with one same-paper contested source, and BMP2 is contested.

**Caveat on method.** This run is Opus-searches-and-checks-its-own-quotes (the G3.17n-b lever), which is a softer
filter than G3.17e-a's Haiku-harsh-first + Opus-recheck two stages. The second supporting papers are new and
directionally sound on reread, but a person auditing the marks should weigh ERBB2's class-level quotes and BMP2's
off-tissue, contested support. `scripts/dev/lake.sh build Diseases` (3312 jobs) and `uv run pytest -q` (558 passed,
4 skipped) green. Also fixed here: the two duplicate pi3k drug links were removed from
`colorectal_cancer_join_links.json` (the "Bugs to fix" item), so a plain full render no longer emits duplicate
`drug_*_pi3k` defs; treatments stay 7 of 16, byte-identical.

Rerun (cached from here), `D=data/evidence/colorectal_cancer/joins`:

    GENE_IDS=G-AXIN2,G-BMP2,G-ERBB2,G-PIK3CA,G-TGFBR2
    BIOLEAN_EPMC_DOWN=1 uv run python scripts/evidence/link_evidence.py run --ids "$GENE_IDS" \
        --links data/evidence/colorectal_cancer_join_links.json --out $D --searcher-model opus --checker-model opus \
        --max-papers 24 --keep-earlier --search-anyway --rejected $D/rejected.tsv \
        --lean BioLean/Lib/Diseases/ColorectalCancer/JoinStatements.lean
    uv run python scripts/evidence/link_evidence.py review --links data/evidence/colorectal_cancer_join_links.json \
        --out $D --rejected $D/rejected.tsv --lean BioLean/Lib/Diseases/ColorectalCancer/JoinStatements.lean
    uv run python scripts/diseases/render_joins.py data/evidence/colorectal_cancer_join_links.json \
        BioLean/Lib/Diseases/ColorectalCancer/JoinStatements.lean BioLean/Lib/Diseases/ColorectalCancer/Joins.lean

## G3.21a: coronary artery disease, signed and searched, two drugs joined

**CAD lowest share 0 to 2.6 percent; genes (4 of 154) now set it.** The last of the three G3.21 skeletons searched
(colorectal and Alzheimer's were its siblings). Unlike colorectal, CAD's DisMech skeleton carries its own
step-to-symptom links (3 of them: angina, dyspnoea, myocardial infarction), as cystic fibrosis's did, so one symptom
joins and the 0 floor on symptoms, steps and treatments lifts at once. Now symptoms 1 of 13 (7.7), steps 1 of 7
(14.3), treatments 1 of 2 (50), genes 4 of 154 (2.6, from G3.17b/b-a); lowest 2.6, set by genes.

**Route (as G3.19-a / the colorectal sibling): the 8 DisMech links signed by `skeleton_links.py`, searched by the G3.5
route — Opus queries and extraction, Haiku check, 12 papers a link, then an Opus recheck of every quote
(`check --checker-model opus` on `all-quotes.tsv`), then `review --recheck`.** Europe PMC was reachable but its
full-text service timed out repeatedly; the search fallback read PMC's copies, and the Opus rechecks were run with
`BIOLEAN_EPMC_DOWN=1` to go straight to NCBI. Haiku was harsh (3 sound across 8 links); the Opus recheck lifted 4
links to a sound quote, 3 of them to the 2-paper bar.

| step link | sound papers (Opus) | at bar |
|---|---|---|
| coronary endothelial injury / LDL retention → monocyte recruitment & foam cell formation | 4 | yes |
| monocyte recruitment & foam cell formation → atherosclerotic plaque formation | 2 | yes |
| plaque rupture & thrombosis → **myocardial infarction** (symptom) | 2 | yes |
| advanced atheroma → plaque rupture & thrombosis | 1 | no |
| endothelial dysfunction → coronary endothelial injury; atherosclerotic plaque → advanced atheroma; advanced atheroma → angina; advanced atheroma → dyspnoea | 0 | no |

- **One symptom, one step counted: myocardial infarction, via plaque rupture and thrombosis.** `g3.py` counts a step
  only on a derivation whose every link is at the bar and that reaches a joined symptom. The only such chain is the
  single link plaque rupture → MI (2 papers: 43163701, 42934820). Its upstream link (advanced atheroma → plaque
  rupture) has one sound paper, below the bar, so `skeleton_chains.py` writes both the structural chain and the
  bar-aware run rooted at plaque rupture; only the latter counts. The at-bar pair
  coronary-injury → monocyte → plaque formation is a dead-end (the link out of plaque formation scored 0), so those
  steps reach no symptom and do not count. The angina and dyspnoea links found no sound quote (dyspnoea found no quote
  at all), so neither joins.
- **One drug joined, one turned down. Treatments 0 to 1 of 2.** Rivaroxaban (factor Xa inhibitor,
  `chembl_target_steps.tsv`) joins on the plaque-rupture / thrombosis step (GO blood coagulation): 2 papers
  (43170065 a STEMI pilot-trial sentence, 42177743 a factor-Xa-mechanism review). **Bempedoic acid (ATP-citrate lyase
  inhibitor) was hand-placed on the subendothelial-LDL-retention step, as cystic fibrosis's mannitol was, but its 4
  retained quotes all report a fall in *circulating* LDL-C, not reduced LDL retention or lesion lipid in the artery
  wall** (CodeRabbit, PR 249). Because the step is subendothelial LDL retention and circulating level is an upstream
  node (levels are not wall accumulation), the 4 quotes are turned down (`joins/rejected.tsv`) and bempedoic acid is
  unjoined, as colorectal's panitumumab was for naming the wrong node. Lowering circulating LDL does lower retention by
  the response-to-retention mechanism, so whether an LDL-C-lowering drug should count on this step (directly, or via a
  separate LDL-C → retention link) is a policy question, left as a next step (G3.21a-i). The lowest share is unchanged
  either way: genes (2.6) sit below treatments.
- **Cautions.** No person has checked the marks. Rivaroxaban's two quotes are a STEMI pilot-trial sentence and a
  factor-Xa-mechanism review. Europe PMC full text was largely unavailable, so some papers were read from the abstract
  only. Costs: step search ~$2.6, step recheck ~$1.4, drug search ~$0.55, drug recheck ~$0.5.

Rerun (cached, so free except new NCBI fetches), `S=coronary_artery_disease`, `D=data/evidence/$S`:

    # step links
    uv run python scripts/evidence/link_evidence.py run --links ${D}_links.json --out $D/links \
        --searcher-model opus --extractor-model opus --checker-model haiku --rejected $D/rejected.tsv \
        --link-workers 3 --max-papers 12
    cp $D/links/marks.tsv $D/all-quotes.tsv
    BIOLEAN_EPMC_DOWN=1 uv run python scripts/evidence/link_evidence.py check --links ${D}_links.json \
        --quotes $D/all-quotes.tsv --out $D/opus --checker-model opus
    uv run python scripts/evidence/link_evidence.py review --links ${D}_links.json --out $D/links --recheck $D/opus \
        --rejected $D/rejected.tsv --lean BioLean/Lib/Diseases/CoronaryArteryDisease/Statements.lean
    uv run python scripts/diseases/skeleton_chains.py ${D}_links.json \
        BioLean/Lib/Diseases/CoronaryArteryDisease/Statements.lean BioLean/Lib/Diseases/CoronaryArteryDisease/Chains.lean
    # drug joins (--ids T-rivaroxaban,T-bempedoicAcid), then check/review over $D/joins, then render_joins

## G3.21a: colorectal cancer, the step links signed and two drugs joined (PubMed fallback)

**Colorectal cancer treatments 0 to 2 of 16 (12.5 percent). Steps stay 0 of 13 and symptoms 0 of 54, so the lowest
share stays 0.** The DisMech skeleton for colon adenocarcinoma is a metastasis/chemoresistance model with only 10
step-to-step links and no step-to-symptom link, so signing the step links alone moves no measured share: `g3.py`
counts a step only when it lies on a stated chain **to a symptom**, and no symptom is joined yet (unlike cystic
fibrosis, whose skeleton carried its own symptom links, G3.19-a). The step statements are the gating infrastructure
("steps first"); the measured win this slice is the drugs.

**Europe PMC was down from this machine the whole run — not 503s this time but connection timeouts, which the
`link_evidence.py` fallback did not treat as "down" (it only flipped on a 5xx HTTP status).** `is_down` now also
treats a persistent non-HTTP network failure (timeout, dropped connection) as down, so searches switch to the NCBI
E-utilities fallback on a timeout as well as on a 5xx. Every paper this run therefore came from PubMed (relevance
order, not Europe PMC's most-cited order), so the yield is a floor: a rerun once Europe PMC is back may read other
papers (delete the `source: pubmed` cache records to prefer Europe PMC again).

**Step links (10 DisMech links signed by `skeleton_links.py`, searched by the G3.5 route: Opus queries and
extraction, Haiku check, Opus recheck of every quote; `BioLean/Lib/Diseases/ColorectalCancer/Statements.lean`).**
Three links reach the 2-paper bar, joining 3 steps:

| link | sound papers | note |
|---|---|---|
| APC loss → WNT and RAS pathway cooperation | 3 | APC loss drives constitutive WNT/β-catenin, the background KRAS acts on |
| GUCY2C silencing → adenoma-carcinoma sequence | 2 | GUCY2C loss accelerates tumorigenesis in APC-mutant mice |
| WNT and RAS cooperation → EMT-linked invasive dissemination | 2 | WNT-driven EMT raises invasion/metastasis |

Below the bar after the Opus recheck: EMT → anoikis escape (1), liver tropism → seed-and-soil (1), PI3K/Akt/mTOR →
sphingomyelin (1); anoikis → liver tropism (0), sphingomyelin → chemoresistant CSC (0), liver tropism → angiogenesis
(0, no quote found). The PDLIM4-after-chemotherapy → PI3K/Akt/mTOR link was left unsearched (its Europe PMC queries
hung on the outage; a chemoresistance side branch whose neighbours all scored 0, G3.21a-a). `Chains.lean` is empty: no
symptom link is stated, so there is no step-to-symptom chain, so no step counts yet. Cost: search ~$3.6, recheck ~$1.4.

**Drug joins (7 checklist drugs placed on a step by ChEMBL mechanism, `data/diseases/joins/chembl_target_steps.tsv`;
entities in `JoinEntities.lean`, links in `colorectal_cancer_join_links.json`).** Anti-angiogenics (VEGF/VEGFR) on the
angiogenesis step (lower it), anti-EGFR and BRAF inhibitors on the WNT/RAS step (lower it). Two reach the 2-paper bar:

| drug | step | sound papers | joined? |
|---|---|---|---|
| aflibercept | Angiogenic Remodeling | 3 | yes |
| fruquintinib | Angiogenic Remodeling | 3 | yes |
| panitumumab | WNT and RAS Pathway Cooperation | 1 | no (see below) |
| bevacizumab | Angiogenic Remodeling | 1 | no (search miss) |
| regorafenib | Angiogenic Remodeling | 1 | no |
| cetuximab | WNT and RAS Pathway Cooperation | 1 | no |
| encorafenib | WNT and RAS Pathway Cooperation | 0 supporting (1 refuting) | no |

- **Panitumumab: one sound paper after a review finding, so unjoined.** Its second quote (PMID 34916492) named only
  PI3K/Akt inhibition. The skeleton models PI3K/Akt/mTOR as a *separate* step (11), so a PI3K-only quote is not
  evidence for the WNT/RAS step (4) this claim targets (Codex P2, PR 239). The quote is turned down in
  `joins/rejected.tsv` and the three WNT/RAS drug meanings now require a RAS-RAF-MEK-ERK (not PI3K-only) statement,
  leaving panitumumab with one sound paper (43091971); joining it on the PI3K/Akt step instead is a Next step (G3.21a-b).
- **Bevacizumab unjoined, a search miss, not a modelling gap.** PubMed's relevance order returned mostly
  clinical-outcome papers (survival, response rate), which the meaning excludes; the one mechanistic anti-angiogenic
  quote is below the bar. The standard first-line anti-VEGF drug in colorectal cancer; a rerun on Europe PMC's
  most-cited order should reach it. Same for cetuximab and regorafenib (one sound each). Encorafenib's one quote is a
  *refutation* (single-agent BRAF inhibition reactivates EGFR-driven RAS/MAPK in mCRC), not a supporting paper, so it
  has zero supporting papers and needs two to qualify.
- **Weak passes, kept, for a person to check.** Aflibercept's 2 of 3 papers are intravitreal/retinal (AMD, DME), not
  colorectal; the meaning allowed the general anti-VEGF mechanism ("in colorectal cancer or in general"), and one
  paper (42511923) is colorectal-specific. Panitumumab and fruquintinib are solid (CRC and endothelial-assay quotes).
- **Cautions.** No person has checked the marks. Many kept quotes are reviews. PubMed relevance order, not Europe PMC's.

Rerun (cached, so free except new NCBI fetches), `S=colorectal_cancer`, `D=data/evidence/$S`:

    # step links
    uv run python scripts/evidence/link_evidence.py run --links ${D}_links.json --out $D/links \
        --searcher-model opus --extractor-model opus --checker-model haiku --rejected $D/rejected.tsv \
        --link-workers 3 --max-papers 12
    cp $D/links/marks.tsv $D/all-quotes.tsv
    uv run python scripts/evidence/link_evidence.py check --links ${D}_links.json --quotes $D/all-quotes.tsv \
        --out $D/opus --checker-model opus
    uv run python scripts/evidence/link_evidence.py review --links ${D}_links.json --out $D/links --recheck $D/opus \
        --rejected $D/rejected.tsv --lean BioLean/Lib/Diseases/ColorectalCancer/Statements.lean
    uv run python scripts/diseases/skeleton_chains.py ${D}_links.json \
        BioLean/Lib/Diseases/ColorectalCancer/Statements.lean BioLean/Lib/Diseases/ColorectalCancer/Chains.lean
    # drug joins: --ids the 7 drugs, then check/review over $D/joins with the recheck, then render_joins (as G3.17e)

## G3.21a-e: colorectal cancer, step-to-symptom links so steps and symptoms leave 0

**Colorectal cancer lowest share 0 -> 1.9 percent: steps 0 -> 2 of 13, symptoms 0 -> 1 of 54.** The DisMech
skeleton has no step-to-symptom link, so its signed step links counted nothing (`g3.py` counts a step only on a
stated chain **to a counted symptom**, G3.21a). This slice hand-writes one step-to-symptom link per DisMech skeleton
symptom (6; added to `data/evidence/colorectal_cancer_links.json`, not a separate symptom-links file, as asthma and
type 2 diabetes carry their symptom links in the skeleton links file), searched by the same G3.5 route (Opus queries
and extraction, Haiku check, Opus recheck) and chained by `skeleton_chains.py`.

**Placement.** The DisMech model is a metastasis/chemoresistance skeleton with no "primary tumour" node, so the
local/systemic symptoms hang off step 1, **Adenoma-Carcinoma Sequence** (the development of the invasive carcinoma),
and jaundice off step 5, **Liver Tropism and Hepatic Colonization** (liver metastasis). The meanings make the agent
the colorectal carcinoma itself and accept a quote naming a colorectal tumour (CRC, carcinoma, adenocarcinoma, colon
or rectal cancer) and the symptom with a causal or presenting tie (not a bare association or a side-by-side list).

| link | agent (step) | sound papers | counted? |
|---|---|---|---|
| Adenoma-Carcinoma Sequence -> hematochezia | #1 | 4 | yes (checklist symptom; lights steps #1 and #3) |
| Adenoma-Carcinoma Sequence -> anaemia | #1 | 2 | no (HP:0001903 not frequent-or-more in the checklist; read-out) |
| Liver Tropism -> jaundice | #5 | 2 quotes, 1 paper | no (one paper; jaundice also not a checklist symptom) |
| Adenoma-Carcinoma Sequence -> weight loss | #1 | 1 | no (one paper; the others were cachexia-definition, murine-only or association) |
| Adenoma-Carcinoma Sequence -> abdominal pain | #1 | 0 | no |
| Adenoma-Carcinoma Sequence -> fatigue | #1 | 0 | no |

**What counts.** Hematochezia (HP:0002573) reaches the bar with 4 distinct papers, so its chain
(`GUCY2C silencing -> adenoma-carcinoma sequence -> hematochezia`, both links at the bar) counts, lighting steps #1
(Adenoma-Carcinoma Sequence) and #3 (GUCY2C). Symptoms 0 -> 1 of 54, steps 0 -> 2 of 13. The signed
`APC -> WNT/RAS -> EMT` chain (steps 2, 4, 6) still counts nothing: no checklist symptom hangs off EMT with a sound
quote (abdominal pain, placed there first, found 0 sound quotes, so it was re-anchored to the carcinoma).

**First pass vs. softened meaning.** An earlier meaning demanded the quote name "the adenoma-carcinoma sequence"; the
Haiku checker rightly rejected every carcinoma quote because the papers name "colorectal cancer", not that phrase.
Re-wording the agent as the colorectal carcinoma itself (step 1 is its development) let the same quotes pass.

**Cautions.** No person has checked the marks. PubMed relevance order (Europe PMC down, so a floor, G3.24): a rerun on
Europe PMC's most-cited order (G3.21a-f) may lift weight loss, abdominal pain and fatigue, and jaundice and anaemia
would count if a counted checklist symptom were added for them. Cost: search ~$1.3, recheck (Opus) run with
`BIOLEAN_EPMC_DOWN=1` to skip the Europe PMC backoff.

Rerun (cached), `S=colorectal_cancer`, `D=data/evidence/$S`, symptom link ids only:

    IDS=liverTropismAndHepaticColonization__jaundice,adenomaCarcinomaSequence__abdominalPain,adenomaCarcinomaSequence__hematochezia,adenomaCarcinomaSequence__anemia,adenomaCarcinomaSequence__weightLoss,adenomaCarcinomaSequence__fatigue
    uv run python scripts/evidence/link_evidence.py run --links ${D}_links.json --ids "$IDS" --out $D/links \
        --searcher-model opus --extractor-model opus --checker-model haiku --rejected $D/rejected.tsv \
        --link-workers 3 --max-papers 12
    cp $D/links/marks.tsv $D/all-quotes.tsv
    BIOLEAN_EPMC_DOWN=1 uv run python scripts/evidence/link_evidence.py check --links ${D}_links.json \
        --quotes $D/all-quotes.tsv --out $D/opus --checker-model opus
    uv run python scripts/evidence/link_evidence.py review --links ${D}_links.json --out $D/links --recheck $D/opus \
        --rejected $D/rejected.tsv --lean BioLean/Lib/Diseases/ColorectalCancer/Statements.lean
    uv run python scripts/diseases/skeleton_chains.py ${D}_links.json \
        BioLean/Lib/Diseases/ColorectalCancer/Statements.lean BioLean/Lib/Diseases/ColorectalCancer/Chains.lean

## G3.21a-h: colorectal cancer, light the APC->WNT/RAS->EMT chain and rerun three symptoms on Europe PMC

**Colorectal cancer lowest share 1.9 -> 5.6 percent: symptoms 1 -> 3 of 54, steps 2 -> 5 of 13.** G3.21a-e joined
only hematochezia, off step 1 (Adenoma-Carcinoma Sequence), so the signed `APC -> WNT/RAS -> EMT` chain (steps 2, 4,
6) counted nothing: no *checklist* symptom hung off EMT-Linked Invasive Dissemination, and weight loss, abdominal pain
and fatigue fell short on the PubMed fallback (Europe PMC was down, G3.24). This slice reruns on Europe PMC (back up
from this machine) and adds one symptom to light the EMT chain.

**A checklist symptom off the EMT step.** EMT-linked invasive dissemination spreads the tumour to the regional lymph
nodes, so **lymphadenopathy** (HP:0002716, *very frequent* in the checklist) is the clinical read-out of step 6. The
DisMech skeleton lacks it, so it is defined by hand in `BioLean/Lib/Diseases/ColorectalCancer/SymptomEntities.lean`
(a module the skeleton links file now imports, so the rendered `Statements.lean` can reference it) and the link
`EMT-Linked Invasive Dissemination -> Lymphadenopathy` is added to `colorectal_cancer_links.json`. Its meaning accepts
a quote that names a colorectal tumour and lymph node metastasis/involvement with a causal or spreading tie (the
tumour, or its EMT/invasion/motility/lymphovascular invasion, metastasises/spreads/disseminates to, or drives
metastasis of, the regional nodes), not a bare staging or prognostic correlation.

| link | agent (step) | sound papers | counted? |
|---|---|---|---|
| EMT-Linked Invasive Dissemination -> lymphadenopathy | #6 | 4 | yes (checklist symptom; lights steps #2, #4, #6 via the APC->WNT/RAS->EMT chain) |
| Adenoma-Carcinoma Sequence -> weight loss | #1 | 3 | yes (cachexia/wasting; lights nothing new, step #1 and #3 already lit) |
| Adenoma-Carcinoma Sequence -> abdominal pain | #1 | 0 | no (every quote is a presenting-symptom list, not a stated cause) |
| Adenoma-Carcinoma Sequence -> fatigue | #1 | 0 | no (same: listed among presenting symptoms, not attributed to the tumour) |

**What counts.** Lymphadenopathy reaches the bar with 4 distinct papers (42421082, 42898045, 42997740, 43031697), so
its chain `APC loss -> WNT/RAS cooperation -> EMT-linked invasive dissemination -> lymphadenopathy` (every link at the
2-paper bar) runs and `g3.py` counts the symptom and steps #2 (APC Loss), #4 (WNT and RAS Pathway Cooperation) and #6
(EMT-Linked Invasive Dissemination). Weight loss reaches the bar off step 1 (two CRC-cachexia papers, 42588607 a
review and 42193331 a Colon-26 mouse model; a third, 42958135, is a paediatric-CRC presenting-symptom count). Abdominal
pain and fatigue still find no sound quote: the literature lists them among presenting symptoms (side-by-side counts),
never stating that the colorectal cancer causes them.

**Cautions.** No person has checked the marks. The Europe PMC rerun used Opus queries, Opus extraction and the Haiku
checker, then an Opus recheck of every quote (G3.5 route); the Haiku first pass was harsh (lymphadenopathy 1 sound, it
lifted to 4; weight loss 2, lifted to 3). One weight-loss mark (42958135) is a presenting-symptom frequency list that
the same checker rejected for abdominal pain, so weight loss rests on the two cachexia papers. Full texts fell back to
PMC for the papers Europe PMC's full-text service 500'd on (G3.24). Cost: search ~$3.9, recheck (Opus) ~$6.5.

Rerun (cached), `S=colorectal_cancer`, `D=data/evidence/$S`:

    IDS=emtLinkedInvasiveDissemination__lymphadenopathy,adenomaCarcinomaSequence__weightLoss,adenomaCarcinomaSequence__abdominalPain,adenomaCarcinomaSequence__fatigue
    uv run python scripts/evidence/link_evidence.py run --refetch-pubmed --links ${D}_links.json --ids "$IDS" --out $D/links \
        --searcher-model opus --extractor-model opus --checker-model haiku --rejected $D/rejected.tsv \
        --link-workers 2 --max-papers 24
    cp $D/links/marks.tsv $D/all-quotes.tsv
    uv run python scripts/evidence/link_evidence.py check --links ${D}_links.json \
        --quotes $D/all-quotes.tsv --out $D/opus --checker-model opus
    uv run python scripts/evidence/link_evidence.py review --links ${D}_links.json --out $D/links --recheck $D/opus \
        --rejected $D/rejected.tsv --lean BioLean/Lib/Diseases/ColorectalCancer/Statements.lean
    uv run python scripts/diseases/skeleton_chains.py ${D}_links.json \
        BioLean/Lib/Diseases/ColorectalCancer/Statements.lean BioLean/Lib/Diseases/ColorectalCancer/Chains.lean

## G3.21a-f: colorectal cancer, the drug and step searches rerun on Europe PMC

**Colorectal cancer treatments 2 -> 6 of 16 (12.5 -> 37.5 percent); genes 5 -> 7 of 55 (a stale-render fix,
below); steps 5 of 13 and symptoms 3 of 54 unchanged, so the lowest share stays 5.6 percent (symptoms).** PR 239's
drug and step searches (G3.21a) and PR 229's gene searches (G3.17e) all ran on the PubMed fallback with Europe PMC
down, so their yield was a floor in PubMed's relevance order, not Europe PMC's most-cited order. This slice reran them
with `run --refetch-pubmed` (G3.24), which asks Europe PMC again for each search whose cached answer came from the
PubMed fallback. Europe PMC's search answered fast throughout; its full-text service 500'd for most papers, so the
rest of the run read PMC's copy or the abstract (G3.24). Same G3.5 route: Opus queries and extraction, Haiku check,
then an Opus recheck of every quote. Another agent's Alzheimer's search ran against Europe PMC at the same time, which
is why the full-text service struggled.

**Drug joins: all four likely crossers reach the 2-paper bar now (`JoinStatements.lean`, `Joins.lean`).** On PubMed
each had one sound paper (bevacizumab, cetuximab, regorafenib) or a lone refutation (encorafenib); on Europe PMC's
most-cited order, after the Opus recheck:

| drug | step | sound papers (PubMed, G3.21a) | sound papers (Europe PMC) | joined? |
|---|---|---|---|---|
| bevacizumab | Angiogenic Remodeling | 1 | 8 | yes |
| regorafenib | Angiogenic Remodeling | 1 | 6 | yes |
| cetuximab | WNT and RAS Pathway Cooperation | 1 | 4 | yes |
| encorafenib | WNT and RAS Pathway Cooperation | 0 (1 refuting) | 2 | yes |

Treatments 2 -> 6 of 16 (aflibercept and fruquintinib already joined, G3.21a). Encorafenib's two sound papers are
BRAF-inhibitor-in-BRAF-mutant-mCRC mechanism quotes, both supporting (0 refuting). The PubMed-order refutation that
sank it in G3.21a (43091971, single-agent BRAF inhibition reactivates EGFR-driven RAS/MAPK) is now read as *irrelevant*
to this encorafenib link (a general BRAF-inhibitor sentence, not an encorafenib-specific effect on the step) and
instead supports **cetuximab** (anti-EGFR blockade prevents that reactivation). So the encorafenib derivation shows no
opposition, which understates the well-documented failure of single-agent BRAF inhibition in mCRC (the BEACON
rationale for the encorafenib + cetuximab combination); a person checking the marks should weigh restoring a refuting
entry for the monotherapy-resistance finding. No person has checked the marks.

**Step links: the signed chain deepened, but no new step counts, and the PDLIM4 branch is confirmed weak.** After the
Opus recheck the chain links are far above the bar (distinct sound papers): APC loss -> WNT/RAS 7 (was 3), WNT/RAS ->
EMT 6 (was 2), GUCY2C -> adenoma-carcinoma 3 (was 2). EMT -> anoikis escape lifted 1 -> 4, crossing the bar, but its
next link anoikis -> liver tropism stays at 1 and no checklist symptom hangs off anoikis, so the chain dead-ends and
lights no new step. The **PDLIM4-after-chemotherapy -> PI3K/Akt/mTOR** link, left unsearched on the outage (its
queries had hung, G3.21a), now searched 24 Europe PMC papers and found **0 sound quotes**; its neighbours
PI3K/Akt/mTOR -> sphingomyelin and sphingomyelin -> chemoresistant CSC also stay at 1. The chemoresistance side branch
is genuinely unsupported, not merely unsearched. `Chains.lean` holds the same 5 derivations as before (the
GUCY2C -> adenoma -> hematochezia and APC -> WNT/RAS -> EMT -> lymphadenopathy chains), so steps stay 5 of 13.

**Genes 5 -> 7 of 55 is a stale-render correction, not new evidence.** The gene marks are byte-for-byte the same as
PR 229's; `run --refetch-pubmed` was not run for them this slice (the gene searches should still be rerun on Europe PMC
full text, G3.17e-a). Re-rendering `JoinStatements.lean` from the committed marks exposed that the committed Lean was
stale: PR 239's CodeRabbit-review commit (2abded28) edited `joins/marks.tsv` (the named-drug rejection rule) but left
`JoinStatements.lean` not regenerated, so `gene_AXIN2`, `gene_BRCA1` and `gene_FGFR2` were written as "no sound quote,
no statement" although the marks held sound quotes. Rendering from the committed marks alone reproduces the three
statements, confirming the artifact was stale. AXIN2 reaches the 2-paper bar (2 papers); BRCA1 and FGFR2 have one
sound paper each, so they get a statement but do not count. g3.py now reads genes 7 of 55 (AXIN2, BMP2, ERBB2, FBXO11,
PIK3CA, SH2B3, SMAD4, TGFBR2 at the bar; one contested), the true state of PR 229's evidence.

**Cautions.** No person has checked the marks. Europe PMC full text was down for most papers, so many quotes were read
from PMC or the abstract. The gene full-text rerun (G3.17e-a) is still open. Cost: drug search ~$1.3, drug recheck
~$2.8; step search ~$3.0, step recheck ~$5. The lowest share (symptoms, 5.6 percent) did not move — the drug and gene
gains are above the floor.

Rerun (cached), `S=colorectal_cancer`, `D=data/evidence/$S`:

    # drug joins
    DRUGS=T-bevacizumab,T-cetuximab,T-encorafenib,T-regorafenib
    uv run python scripts/evidence/link_evidence.py run --refetch-pubmed --links ${D}_join_links.json --ids "$DRUGS" \
        --out $D/joins --searcher-model opus --extractor-model opus --checker-model haiku \
        --rejected $D/joins/rejected.tsv --link-workers 2 --max-papers 24
    uv run python scripts/evidence/link_evidence.py check --links ${D}_join_links.json --ids "$DRUGS" \
        --quotes $D/joins/marks.tsv --out $D/joins-opus --checker-model opus
    uv run python scripts/evidence/link_evidence.py review --links ${D}_join_links.json --out $D/joins \
        --recheck $D/joins-opus --rejected $D/joins/rejected.tsv \
        --lean BioLean/Lib/Diseases/ColorectalCancer/JoinStatements.lean
    uv run python scripts/diseases/render_joins.py ${D}_join_links.json \
        BioLean/Lib/Diseases/ColorectalCancer/JoinStatements.lean BioLean/Lib/Diseases/ColorectalCancer/Joins.lean
    # step links (10 DisMech step-to-step links)
    STEPS=apcLossInIntestinalStemCells__wntAndRASPathwayCooperation,gucy2cTumorSuppressiveAxisSilencing__adenomaCarcinomaSequence,wntAndRASPathwayCooperation__emtLinkedInvasiveDissemination,liverTropismAndHepaticColonization__seedAndSoilMicroenvironmentSupport,liverTropismAndHepaticColonization__angiogenicRemodeling,emtLinkedInvasiveDissemination__anoikisEscape,anoikisEscape__liverTropismAndHepaticColonization,pdlim4UpregulationAfterChemotherapy__pi3kAktMTORActivationUnderChemotherapeuticStress,pi3kAktMTORActivationUnderChemotherapeuticStress__sphingomyelinAccumulation,sphingomyelinAccumulation__chemoresistantCancerStemCellPhenotype
    uv run python scripts/evidence/link_evidence.py run --refetch-pubmed --links ${D}_links.json --ids "$STEPS" \
        --out $D/links --searcher-model opus --extractor-model opus --checker-model haiku \
        --rejected $D/rejected.tsv --link-workers 2 --max-papers 24
    uv run python scripts/evidence/link_evidence.py check --links ${D}_links.json --ids "$STEPS" \
        --quotes $D/links/marks.tsv --out $D/opus --checker-model opus
    uv run python scripts/evidence/link_evidence.py review --links ${D}_links.json --out $D/links --recheck $D/opus \
        --rejected $D/rejected.tsv --lean BioLean/Lib/Diseases/ColorectalCancer/Statements.lean
    uv run python scripts/diseases/skeleton_chains.py ${D}_links.json \
        BioLean/Lib/Diseases/ColorectalCancer/Statements.lean BioLean/Lib/Diseases/ColorectalCancer/Chains.lean

## G3.21a-g: colorectal cancer, anti-EGFR drugs joined on the PI3K/Akt step (11)

**Colorectal cancer treatments 6 -> 7 of 16 (37.5 -> 43.8 percent); panitumumab newly covered. Lowest share stays
11.1 percent (symptoms, unchanged).** Anti-EGFR antibodies block EGFR activation of *both* downstream cascades, so a
quote that names only PI3K/Akt is evidence for the drug on the PI3K/Akt step (11), not the RAS/MAPK step (4). G3.21a
turned down panitumumab's second quote (PMID 34916492) on the step-4 link for exactly this reason and left "join it on
step 11" as the Next step. This slice adds a step-11 join link for panitumumab and cetuximab (`drug_<name>_pi3kAkt...`
in `JoinStatements.lean`, direct joins in `Joins.lean`) and reruns the drug search for just those two ids on the same
G3.5 route (`run --refetch-pubmed`: Opus queries and extraction, Haiku check, 24 papers a link, then an Opus recheck
of every quote). The new link's meaning requires a PI3K/Akt (PI3K-AKT-mTOR) quote and excludes RAS/MAPK-only, the
mirror of the step-4 exclusion.

| drug | step | sound supporting | sound refuting | joins? |
|---|---|---|---|---|
| panitumumab | PI3K/Akt/mTOR (11) | 2 | 0 | yes (newly covered) |
| cetuximab | PI3K/Akt/mTOR (11) | 1 | 1 | statement, below bar |

- **Panitumumab reaches the 2-paper bar (2 supports, 0 refutes), so it is now a covered treatment.** Both are
  class-level review statements that name panitumumab and PI3K/Akt in their own words: PMID 34916492 ("EGFR antibodies,
  such as cetuximab and panitumumab, inhibit PI3K/Akt signal transduction by competitively binding to EGFRs") — the
  very quote rejected on step 4 in G3.21a — and PMID 43091971 ("these agents ... prevent ... downstream signaling
  through the RAS-RAF-MEK-ERK and PI3K-AKT-mTOR pathways"). A combination-only imatinib+panitumumab quote was rejected
  (agent test: the AKT/mTOR effect was credited to the combination, and went the wrong way).
- **Cetuximab gets a statement but stays below the bar: 1 support, 1 refute.** The one support is the shared PMID
  43091971 review sentence; the refute is PMID 16106023 (gefitinib lowered Akt phosphorylation "whereas cetuximab had
  relatively little effect" in EGFR-mutant NSCLC lines). Two combination-only quotes (gefitinib+cetuximab, KRAS-G12C
  inhibitor+cetuximab) were rejected because the Akt effect was not attributed to cetuximab alone. Cetuximab was
  already a covered treatment via its step-4 WNT/RAS join (G3.21a-f), so the treatment count moves only for
  panitumumab.
- **Cautions.** No person has checked the marks. Both supporting quotes are class-level review statements ("EGFR
  antibodies such as ...") rather than panitumumab-specific experiments; a person may want a drug-specific mechanistic
  paper. Europe PMC full text 500'd for several papers, so some quotes were read from PMC's copy or the abstract.
  Cost: drug search ~$1.5, drug recheck ~$0.2.

Rerun (cached), `S=colorectal_cancer`, `D=data/evidence/$S`:

    IDS=T-panitumumab-pi3k,T-cetuximab-pi3k
    uv run python scripts/evidence/link_evidence.py run --refetch-pubmed --links ${D}_join_links.json --ids "$IDS" \
        --out $D/joins --searcher-model opus --extractor-model opus --checker-model haiku \
        --rejected $D/joins/rejected.tsv --link-workers 2 --max-papers 24
    uv run python scripts/evidence/link_evidence.py check --links ${D}_join_links.json --ids "$IDS" \
        --quotes $D/joins/marks.tsv --out $D/joins-opus --checker-model opus
    uv run python scripts/evidence/link_evidence.py review --links ${D}_join_links.json --out $D/joins \
        --recheck $D/joins-opus --rejected $D/joins/rejected.tsv \
        --lean BioLean/Lib/Diseases/ColorectalCancer/JoinStatements.lean
    uv run python scripts/diseases/render_joins.py ${D}_join_links.json \
        BioLean/Lib/Diseases/ColorectalCancer/JoinStatements.lean BioLean/Lib/Diseases/ColorectalCancer/Joins.lean

## G3.21a-j: colorectal cancer, abdominal pain and fatigue re-anchored mechanistically

**Colorectal cancer lowest share 5.6 -> 11.1 percent: symptoms 3 -> 6 of 54.** G3.21a-e and -h hung abdominal pain
and fatigue straight off step 1 (the carcinoma itself), and both found 0 sound quotes through two Europe PMC reruns:
every quote merely listed them among CRC's presenting symptoms (a side-by-side count), never stating that the tumour
causes them, so the D5/causal meaning rejected all. The fix is to re-anchor them on the mechanism that actually
produces them, which the literature *does* state causally.

**A mechanistic intermediate node.** Abdominal pain in CRC comes from the bowel obstruction the tumour causes, not
from the tumour directly; fatigue comes from the tumour's anaemia (chronic occult blood loss -> iron deficiency), which
the model already joins off step 1. So:

- **abdominal pain:** add an intermediate phenotype **intestinal (bowel) obstruction** (HP:0005214, in
  `SymptomEntities.lean`) and two links, `Adenoma-Carcinoma Sequence -> Intestinal obstruction` (the tumour causes the
  obstruction) and `Intestinal obstruction -> Abdominal pain` (the obstruction causes the pain). Chain:
  `GUCY2C silencing -> adenoma-carcinoma sequence -> intestinal obstruction -> abdominal pain`.
- **fatigue:** add `Anemia -> Fatigue` (the anaemia causes the fatigue), chained onto the anaemia link already at the
  bar. Chain: `GUCY2C silencing -> adenoma-carcinoma sequence -> anaemia -> fatigue`.
- **change in bowel habit (constipation):** add `Intestinal obstruction -> Constipation` off the same obstruction node,
  since the task asked whether the other frequent-or-more symptoms reach the same way.

Intestinal obstruction is *occasional* in the checklist (HP:0005214 only under Pseudomyxoma peritonei), so it is a
chaining intermediate, counted as neither a symptom nor a step. Abdominal pain, fatigue and constipation are all
frequent-or-more (HP:0040281/282), so each counts. The links start at a skeleton symptom / intermediate node;
`skeleton_chains.py` chains them by `viaPhenotype`, as G3.10e's neutropenia-to-infection links and G3.12m's sickle-cell
symptom-to-symptom links do. No core or script change; the old direct `Adenoma-Carcinoma Sequence -> abdominal pain`
and `-> fatigue` links are removed and replaced.

| link | agent | sound papers (Opus-rechecked) | counted? |
|---|---|---|---|
| Adenoma-Carcinoma Sequence -> intestinal obstruction | tumour (step #1) | 10 | intermediate (not a checklist symptom) |
| Intestinal obstruction -> abdominal pain | obstruction | 2 | yes (lights abdominal pain) |
| Intestinal obstruction -> constipation | obstruction | 3 | yes (lights constipation) |
| Anaemia -> fatigue | anaemia (joined off step #1) | 3 | yes (lights fatigue) |

**What counts.** All four reach the 2-paper bar (0 refuting). Abdominal pain's chain runs
`GUCY2C -> adenoma-carcinoma sequence -> intestinal obstruction -> abdominal pain` (every link at the bar: 3, 10, 2);
constipation's runs through the same obstruction node (10, 3); fatigue's runs
`GUCY2C -> adenoma-carcinoma sequence -> anaemia -> fatigue` (3, 2, 3). Symptoms 3 -> 6 of 54 (weight loss,
hematochezia, lymphadenopathy, **abdominal pain, fatigue, constipation**). Steps stay 5 of 13: the new chains run
through steps already lit (adenoma-carcinoma sequence #1, GUCY2C #3), and the intermediate node and anaemia are not
steps. Genes (7 of 55) and treatments (6 of 16) unchanged, so symptoms still set the lowest share, now 11.1 percent.

**The quotes are causal, not presenting-symptom lists.** The obstruction quotes attribute the obstruction to the
tumour ("obstructing CRC", "intestinal obstruction attributable to colorectal cancer", "malignant large bowel
obstruction"); the pain/constipation quotes attribute the symptom to the obstruction ("recognize LBO ... as a cause of
abdominal pain", "SBO is a common cause of abdominal pain ... and obstipation", "typical clinical manifestations of
large-bowel obstruction, such as abdominal distension and constipation"); the fatigue quotes attribute the fatigue to
the anaemia ("anemia contributes significantly to fatigue", "anemia-related fatigue"). As with G3.10e, the
obstruction-to-pain, obstruction-to-constipation and anaemia-to-fatigue meanings allow the mechanism of any cause
(the biology is the same); the chain's earlier CRC-specific links anchor it to colorectal cancer.

**Cautions.** No person has checked the marks. Haiku's first pass was harsh on fatigue (1 sound, the Opus recheck
lifted it to 3) and abdominal pain (2); the obstruction link was strong from the start (10). Europe PMC's full-text
service 500'd for most papers, so many quotes were read from PMC's copy or the abstract (G3.24). Cost: search ~$2.0,
Opus recheck ~$0.7. Jaundice (2 quotes, 1 paper) and anaemia (2 papers) still join in the model but count for nothing,
since neither is a frequent-or-more checklist symptom. A disease-level "presents with" rule would let the straight
presenting-symptom lists count, but that is a pending Dan decision (Blocked on Dan, hemophilia item); not implemented.

Rerun (cached), `S=colorectal_cancer`, `D=data/evidence/$S`:

    IDS=adenomaCarcinomaSequence__intestinalObstruction,intestinalObstruction__abdominalPain,intestinalObstruction__constipation,anemia__fatigue
    uv run python scripts/evidence/link_evidence.py run --refetch-pubmed --links ${D}_links.json --ids "$IDS" --out $D/links \
        --searcher-model opus --extractor-model opus --checker-model haiku --rejected $D/rejected.tsv \
        --link-workers 2 --max-papers 24
    cp $D/links/marks.tsv $D/all-quotes.tsv
    uv run python scripts/evidence/link_evidence.py check --links ${D}_links.json --ids "$IDS" \
        --quotes $D/links/marks.tsv --out $D/opus --checker-model opus
    uv run python scripts/evidence/link_evidence.py review --links ${D}_links.json --out $D/links --recheck $D/opus \
        --rejected $D/rejected.tsv --lean BioLean/Lib/Diseases/ColorectalCancer/Statements.lean
    uv run python scripts/diseases/skeleton_chains.py ${D}_links.json \
        BioLean/Lib/Diseases/ColorectalCancer/Statements.lean BioLean/Lib/Diseases/ColorectalCancer/Chains.lean

## G3.21a-l: colorectal cancer, the next symptoms off the obstruction and peritoneal-spread intermediates

**Colorectal cancer lowest share 11.1 -> 12.7 percent: symptoms 6 -> 8 of 54, and the lowest share moves off symptoms
to genes.** G3.21a-j showed the honest route for CRC symptoms the direct step-1 link cannot reach: hang the symptom
off the mechanistic intermediate that actually produces it (the bowel obstruction the tumour causes, or the tumour's
anaemia), not off the tumour directly, because the direct quotes are only presenting-symptom lists (D5 rejects them).
G3.21a-l applies the same route to the next frequent-or-more checklist symptoms off the same intermediates.

**The three symptoms tried.** All three are frequent-or-more in the checklist (so each counts if lit):

- **nausea and vomiting (HP:0002017):** off the existing intestinal obstruction node — the obstructed, distended
  bowel causes nausea and vomiting. Chain: `GUCY2C -> adenoma-carcinoma sequence -> intestinal obstruction ->
  nausea and vomiting`.
- **anorexia (HP:0002039):** off the same intestinal obstruction node.
- **ascites (HP:0001541):** off a new intermediate node **peritoneal metastasis** (a local id,
  `BIOLEAN:colorectal_cancer.peritoneal_metastasis`), itself off the EMT-linked invasive dissemination step (step 6):
  the invasive tumour spreads to the peritoneum, and peritoneal carcinomatosis causes malignant ascites. Chain:
  `APC -> WNT/RAS -> EMT -> peritoneal metastasis -> ascites`.

Peritoneal metastasis is not a frequent-or-more checklist symptom, so (like intestinal obstruction in G3.21a-j) it is
a chaining intermediate, counted as neither a symptom nor a step.

| link | agent | sound papers (Opus-rechecked) | counted? |
|---|---|---|---|
| Intestinal obstruction -> nausea and vomiting | obstruction (G3.21a-j) | 5 | yes (lights nausea and vomiting) |
| Intestinal obstruction -> anorexia | obstruction | 0 | no |
| EMT-Linked Invasive Dissemination -> peritoneal metastasis | tumour EMT (step #6) | 4 | intermediate (not a checklist symptom) |
| Peritoneal metastasis -> ascites | peritoneal metastasis | 5 | yes (lights ascites) |

**What counts.** Nausea and vomiting and ascites each reach the 2-paper bar (0 refuting) and their whole chains run
through links already at the bar, so both light. Anorexia found **0 sound quotes** through the Opus recheck: the
obstruction-to-anorexia quotes were all presenting-symptom lists of the kind D5 rejects (the symptom named among a
bowel-obstruction symptom list, never a stated causal link), so anorexia is modelled but counts for nothing. Symptoms
6 -> 8 of 54 (adds **nausea and vomiting, ascites**; anorexia modelled, uncounted). Steps stay 5 of 13 (the new chains
run through steps already lit — adenoma-carcinoma #1, APC #2, GUCY2C #3, WNT/RAS #4, EMT #6 — and the intermediate
nodes are not steps). Genes (7 of 55) and treatments (6 of 16) unchanged. With symptoms now 14.8 percent, the lowest
of the four is **genes, 12.7 percent**, so the colorectal measure rises 11.1 -> 12.7 percent and is no longer set by
symptoms.

**The quotes are causal, not presenting-symptom lists.** The nausea/vomiting quotes attribute the symptom to the
obstruction ("the main symptoms of bowel obstruction are abdominal pain, colic, nausea and vomiting", "worsening
nausea and vomiting due to a mechanical obstruction of the small bowel"); the ascites quotes attribute the ascites to
the peritoneal carcinomatosis ("findings of peritoneal carcinomatosis ... include ascites", "malignant ascites may be
the body's response to intraperitoneal metastases"), and the EMT-to-peritoneum quotes attribute the peritoneal spread
to the disseminating tumour. As in G3.21a-j / G3.10e, the obstruction-to-vomiting and carcinomatosis-to-ascites
meanings allow the mechanism of any cause (the biology is the same); the chain's earlier CRC-specific links anchor it
to colorectal cancer.

**Cautions.** No person has checked the marks. Europe PMC's full-text service 500'd for most papers through the whole
run, so many quotes were read from PMC's copy or the abstract (G3.24). Haiku and the Opus recheck agreed that anorexia
has no sound quote. Cost: search ~$3.4, Opus recheck ~$0.9. A disease-level "presents with" rule would let the
straight presenting-symptom lists (anorexia among them) count, but that is a pending Dan decision (Blocked on Dan,
hemophilia item; G3.21a-m); not implemented.

Rerun (cached), `S=colorectal_cancer`, `D=data/evidence/$S`:

    IDS=intestinalObstruction__nauseaVomiting,intestinalObstruction__anorexia,emtLinkedInvasiveDissemination__peritonealMetastasis,peritonealMetastasis__ascites
    uv run python scripts/evidence/link_evidence.py run --refetch-pubmed --links ${D}_links.json --ids "$IDS" --out $D/links \
        --searcher-model opus --extractor-model opus --checker-model haiku --rejected $D/rejected.tsv \
        --link-workers 2 --max-papers 24
    cp $D/links/marks.tsv $D/all-quotes.tsv
    uv run python scripts/evidence/link_evidence.py check --links ${D}_links.json --ids "$IDS" \
        --quotes $D/links/marks.tsv --out $D/opus --checker-model opus
    uv run python scripts/evidence/link_evidence.py review --links ${D}_links.json --out $D/links --recheck $D/opus \
        --rejected $D/rejected.tsv --lean BioLean/Lib/Diseases/ColorectalCancer/Statements.lean
    uv run python scripts/diseases/skeleton_chains.py ${D}_links.json \
        BioLean/Lib/Diseases/ColorectalCancer/Statements.lean BioLean/Lib/Diseases/ColorectalCancer/Chains.lean

## G3.20: does the ChEMBL target route pick the step a person picked?

**Step out before more hand joins (rule 4).** Each disease's treatments are joined to a step by a person reading the
drug's mechanism. G3.12 already imports ChEMBL's mechanism of action (target and action) and joins a human target
protein to the steps whose GO process it works in (`chembl_target_steps.tsv`); G3.17 places checklist genes the same
way (`gene_steps.tsv`). G3.20 asks whether that route could replace the hand pick, leaving the evidence search only to
confirm. **It cannot: 2 of the 10 sampled treatments agree, against the bar of 8.**

**The test.** `scripts/diseases/treatment_step_check.py` reads every treatment link in the join link files, takes the
step the person chose, and compares it with the route's first pick: the step reached by `part` before `regulates`,
curated annotation before IEA-only, then the narrowest step process (G3.12's proposed first guess). It writes one row
per link to `data/diseases/joins/treatment_step_check.tsv`.

**The sample of 10** (the two drugs the board named, the three kinds of cystic fibrosis drug, two malaria drugs with
different targets, and one each from three other diseases):

| disease | drug | ChEMBL target, action | hand step | route's first pick (all steps reached) | result |
|---|---|---|---|---|---|
| Cystinosis | cysteamine | cystine (a small molecule), reducing agent | 2 | none | fails: the target is not a protein |
| Rett syndrome | trofinetide | none ("Unknown") | 6 | none | fails: no mechanism in ChEMBL |
| Cystic fibrosis | ivacaftor | CFTR, positive modulator | 1 | 1 (1, 4, 16, 25) | **agrees** |
| Cystic fibrosis | tobramycin | bacterial ribosome (*Pseudomonas*), inhibitor | 8 | none | fails: the target is in a bacterium |
| Cystic fibrosis | dornase alfa | DNA, hydrolytic enzyme | 6 | none | fails: the target is not a protein |
| Malaria | chloroquine | ferriprotoporphyrin IX (*Plasmodium*), inhibitor | 3 | none | fails: the target is in the parasite |
| Malaria | atovaquone | cytochrome b (*Plasmodium*), inhibitor | 3 | none | fails: the target is in the parasite |
| Atypical HUS | eculizumab | C5, inhibitor | 5 | 2 (2, 4) | fails: another step |
| Fabry disease | migalastat | GLA, stabiliser | 1 | 1 (1, 2) | **agrees** |
| Parkinson's | levodopa | DRD3, agonist | 2 | 26 (2, 21, 26) | fails: the hand step is reached but is not the first pick |

Counting a hit whenever the hand step is anywhere among the steps reached gives 3 of 10. The malaria and Rett links
are read from their open pull requests (225 and 222); the other seven diseases are on main.

**All hand-joined treatments, to check the sample is fair.** 194 links in 15 diseases on main; 213 with malaria (18)
and Rett (1):

| result | meaning | on main (194) | with malaria and Rett (213) |
|---|---|---:|---:|
| `agree` | the first pick is the hand step | 36 | 36 |
| `in_set` | the hand step is reached, but is not the first pick | 21 | 21 |
| `other_step` | steps are reached, none of them the hand step | 39 | 39 |
| `no_go_route` | a human protein target, and no GO or Reactome line puts it in a step's process | 55 | 57 |
| `pathogen_target` | every target is in a parasite or bacterium | 5 | 16 |
| `non_protein_target` | the target is a substrate, DNA or a gene | 12 | 12 |
| `no_mechanism` | ChEMBL has no mechanism with a target | 7 | 13 |
| `hand_not_a_step` | the hand link is on a symptom (19 rheumatoid arthritis drugs), nothing to compare | 19 | 19 |

Of the 175 links on main that name a step, the first pick agrees for 36 (20.6 percent), and the hand step is somewhere
among the steps reached for 57 (32.6 percent). Even those 36 overstate the route: 15 are factor VIII and similar products for
hemophilia A (one drug class, one step), and 13 are asthma drugs whose hand picks were made from the
same ChEMBL mechanisms (G3.8c), so they are not an independent check.

**Why it fails, in order of size.**

1. **GO does not put the target in the step (57 drugs, plus 39 on another step).** The step is a disease event and
   the target is where the drug binds; GO annotates the protein's own process. Rasagiline's target MAO-B is annotated to
   dopamine catabolism, which is not under the dopamine transmission step. Eculizumab's C5 is annotated to complement
   activation (steps 2 and 4), and the person chose the membrane attack complex step that C5 cleavage leads to.
   Metformin's targets are respiratory chain subunits, and the person chose hepatic glucose output.
2. **A target reaches several steps and nothing ranks them (21 drugs).** A drug with a route reaches a median of 4
   steps. The narrowest process is right for 36 and wrong for 21 where the hand step was available.
3. **The target is not a human protein (28 drugs).** Antimalarials and antibiotics act on the pathogen; enzyme
   replacement drugs are listed with their substrate as the target (agalsidase: globotriaosylceramide); cysteamine
   acts on cystine. No GO line for a human protein can place these.
4. **ChEMBL has no mechanism (13 drugs)**: trofinetide, the artemisinins, primaquine, mannitol, acetylcysteine.
5. **The action gives the sign on the target, not on the step.** Ivacaftor is a positive modulator of CFTR and the hand
   link says it lowers "CFTR Dysfunction"; turning one into the other needs the step read as a loss or a gain, which is
   the same hand reading `gene_link_steps.tsv` already records for genes.

**Where the route does work.** When the target is the disease's own GO-placed checklist gene (31 drugs: CFTR
modulators, migalastat, factor VIII products, anti-IL-5 and anti-IL-4R antibodies, sulfonylureas), the hand step is among
the gene's placed steps for 24. That is the case a person also finds easiest, so it saves little.

**Decision.** Do not build the route as a replacement for the hand pick. The step pick is a minute of reading per drug
class; the cost of a treatment join is the quote search, which this route does not shorten. `treatment_step_check.tsv`
stays as a hint for the next disease: read its `route_steps` column before choosing a step, and expect it to be empty or
on another step for four drugs in five.

Rerun (after `chembl_mechanisms.py`, `target_steps.py` and `gene_steps.py`):

    uv run python scripts/diseases/treatment_step_check.py
## G3.17d: Alzheimer's disease, the 28 curated GO-placed genes searched

**Genes 10 of 51 at the 2-paper bar.** Open Europe PMC/PubMed search (not Reactome-seeded, per G3.17v/PR 218),
Haiku searcher and checker at 12 papers a link, then an Opus recheck of every Haiku-sound quote. PR for G3.17d.

**Sign curation (read every basis, G3.17l).** 9 step rows (`gene_link_steps.tsv`) say how each step's GO term reads
on its Lean entity: amyloid plaque formation (1), neurofibrillary tangle formation (2), neuroinflammation (5),
intercellular tau transmission (12) and the adaptive T-cell response (14) read *normal* (the GO term is the
pathological process itself, so the GO sign carries); vascular dysfunction (8), neuronal acidification failure (19)
and oligodendrocyte/myelin dysfunction (23) read *dysfunction* (the gene's normal clearance/support process opposes
the step, so the sign flips). 4 decision rows (`gene_link_decisions.tsv`): ABCA7 flipped to *lowers* (GO's bare
"amyloid-beta formation" part would read raises, but ABCA7 loss raises Aβ and its product promotes clearance); PLCG2
moved from step 1 to step 5 (its microglial neuroinflammation role, not amyloid); ACE (*raises*) and TSPOAP1
(*lowers*) signed on step 3, where GO gives only bare "regulation of".

**Caveat: PubMed abstracts only.** Europe PMC answered 503 for the whole run, so the search fell back to NCBI
E-utilities and read abstracts with no full-text paragraphs. Yield is a floor; the cached rerun on Europe PMC full
text is G3.17d-a.

**Result.** 300 papers read, 44 sound quotes after the Opus recheck and one turn-down (40 supporting, 4 refuting:
CD33 39088031, PICALM 36552756 and 39596030, PLCG2 34607960). 10 genes reach the 2-paper bar; CD33, GRN and PSEN2 have one supporting paper each; the other 15 searched genes have no
sound quote.

**Correction (Codex review of PR 228): 10, not 12.** The first write-up counted CD33 and GRN by hand. CD33's two
sound quotes are one supporting (33539598, knockout raises IL1B/IL8) and one refuting (39088031, knockdown suppresses
pro-inflammatory cytokines): one paper each way, so it is contested, not joined, and `summary.json` never marked it
as meeting the bar. GRN's two supporting papers are one paper: 36865171 is the bioRxiv preprint of 37974165 (same
title, authors and result). The preprint is turned down in `joins/rejected.tsv` (counted once, as the published
article), so GRN has 1 paper. No general preprint rule was added: a title-match rule over every `marks.tsv` finds
only this pair, a 2015/2017 pair of versions of one Cochrane review (cystic fibrosis vitamin K, 25879106 and
28829533) and a false match (two different conference abstracts titled "Abstract supplement").

| | genes |
|---|---|
| **Joined, 2+ supporting papers (10):** | ADAM10 (7, α-secretase precludes amyloidogenic processing), ABCA7 (6, loss raises BACE1/Aβ), BIN1 (5), SORL1 (5, SORLA retains APP, lowers Aβ), PICALM (4), ABI3 (3, raises cellular senescence), APH1B (3, γ-secretase subunit), PLCG2 (3, microglial inflammation), MME (2, neprilysin clears vascular Aβ), PSEN1 (2, γ-secretase) |
| **One supporting paper:** | PSEN2 (γ-secretase), GRN (supports lysosomal acidification; its second paper is the first's preprint) |
| **Contested, one paper each way:** | CD33 (knockout raises cytokines, 33539598; knockdown lowers them, 39088031) |
| **No sound quote (the rest):** | ABCA1, ACE, APOE, APP, CASS4, CD2AP, CLU, CR1, CTSH, HFE, IL34, NECTIN2, PTK2B, TREM2, TSPOAP1 |

No person has checked the marks. The dysfunction-flip signs read correctly in the quotes (ABCA7 loss raises Aβ; PGRN
loss leaves lysosomes less acidic; neprilysin reduces vascular Aβ accumulation; PLCG2 loss impairs the microglial
response).

    uv run python scripts/diseases/gene_steps.py links alzheimers   # writes links file + JoinEntities.lean
    D=data/evidence/alzheimers/joins
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/alzheimers_join_links.json \
        --out $D --searcher-model haiku --checker-model haiku --max-papers 12 --link-workers 2 \
        --rejected $D/rejected.tsv --lean BioLean/Lib/Diseases/Alzheimers/JoinStatements.lean
    awk -F'\t' 'NR==1{for(i=1;i<=NF;i++) if($i=="sound") c=i; print; next} $c=="yes"' $D/marks.tsv > ${D}-opus/haiku-sound.tsv
    uv run python scripts/evidence/link_evidence.py check --links data/evidence/alzheimers_join_links.json \
        --quotes ${D}-opus/haiku-sound.tsv --out ${D}-opus --checker-model opus
    uv run python scripts/evidence/link_evidence.py review --links data/evidence/alzheimers_join_links.json \
        --out $D --recheck ${D}-opus --rejected $D/rejected.tsv \
        --lean BioLean/Lib/Diseases/Alzheimers/JoinStatements.lean
    uv run python scripts/diseases/render_joins.py data/evidence/alzheimers_join_links.json \
        BioLean/Lib/Diseases/Alzheimers/JoinStatements.lean BioLean/Lib/Diseases/Alzheimers/Joins.lean

## G3.17d-a: Alzheimer's rerun on Europe PMC full text

**Genes 10 -> 7 at the 2-paper bar.** Europe PMC answered 200 again (down the whole G3.17d run, PubMed abstracts
only), so the `source: pubmed` cache records for the 28 links were deleted and the same pipeline rerun from cache,
reading full-text paragraphs. 27 of 28 links read 12-19 Europe PMC papers with full text; the Opus recheck and review
ran as in G3.17d. The full-text read did **not** lift the floor: it lowered the joined count, because full text gave
Opus the variant-direction context the abstracts hid, and because Europe PMC's search ranking returned a different
paper set from PubMed's esearch (so this is not a same-papers comparison).

| | genes |
|---|---|
| **Joined, 2+ supporting papers (7):** | SORL1 (5), ABCA7 (4), ADAM10 (4), PSEN1 (4), BIN1 (3), PICALM (2), PSEN2 (2) |
| **One supporting paper:** | ABI3 (1), APH1B (1), GRN (2 quotes, both PMID 37974165 = one paper) |
| **Sound refute(s), no support:** | CD33 (1 refute), TREM2 (2 refutes) |
| **No sound quote (the rest):** | ABCA1, ACE, APOE, APP, CASS4, CD2AP, CLU, CR1, CTSH, HFE, IL34, MME, NECTIN2, PLCG2, PTK2B, TSPOAP1 |

**Moves from G3.17d (abstracts).** Newly joined: PSEN2 (1 -> 2 papers, γ-secretase). Dropped below the bar: MME
(2 -> 0; 17 full-text papers read, no sound quote), PLCG2 (3 -> 0; its P522R/S707Y/M28L quotes name variants whose
gain/loss direction the abstracts omitted, so Opus rejected them: S707Y is a gain-of-function that *lowers* cytokines,
the opposite of the link), ABI3 (3 -> 1), APH1B (3 -> 1). GRN still 1 paper (both sound quotes on the published
article 37974165, the preprint 36865171 rejected as before). CD33 is no longer "contested": its one sound quote is a
refute. 28 sound supporting + 5 refuting quotes after the Opus recheck (40 + 4 in G3.17d). No person has checked the
marks. Like CAD, the Alzheimer's model is not wired into `g3.py`'s `lean_models.json` yet (G3.21).

**ACE and TSPOAP1 reread (the two signs resting on a bare step-3 GO term + a decision).** ACE: 12 full-text papers
read, the one quote found is about ACE *inhibitors* (pharmacology, neuroprotective by attenuating Ang II), not the
gene's own product, so it is not sound; no literature quote confirms or flips the sign, which stays the reasoned
decision (ACE raises synaptic dysfunction via angiotensin II; contested as ACE also degrades Aβ). TSPOAP1: its
full-text refetch could **not** be completed — Europe PMC returned HTTP 500/503 for the TSPOAP1 search throughout the
rerun and the targeted refetch timed out, so TSPOAP1 stayed on its one seed abstract (0 sound quotes). Its sign is
unchanged and its full-text reread is still open (a cached rerun when Europe PMC is healthy would finish it).

**Europe PMC was intermittently up.** It flapped 200/503 under load (a concurrent immunology search shared the IP) and
gave occasional hard 500s on search. Two 500s tripped the pipeline's "down" fallback mid-run, so the rerun was
repeated until every link but TSPOAP1 had read full text; the `source: pubmed` records a fallback re-wrote were purged
again on the next pass (a one-line `Cache.get` patch deletes a `source: pubmed` http record on read, which also scopes
the deletion to exactly the URLs the Alzheimer's rerun requests). Cost ~$2.0 (haiku search + Opus recheck).

## G3.17d-b: TSPOAP1's full-text reread

**TSPOAP1 still has no sound quote, so Alzheimer's genes stay 7 of 51; its step-3 sign (lowers synaptic
dysfunction) stands.** G3.17d-a could not refetch TSPOAP1 (Europe PMC 500/503 on its search). This run used the G3.24
fallback instead of waiting: searches on Europe PMC, full texts from PMC when Europe PMC's full text times out, and
`run --refetch-pubmed` so no cache record needed deleting. Haiku searcher and checker at 12 papers. PR (G3.17d-b).

**What was read.** 13 papers (the seed abstract plus 12 from the search, up from 1); 10 of them in full text. The
other 3 (the seed 33539324, a 2012 active-zone review and a GWAS meta-analysis) are not open access, so abstracts
only. Most search hits are Alzheimer's GWAS and risk-locus reviews that name TSPOAP1 as a locus, which the link's
meaning rules out (genetic association alone is not the link).

**Quotes.** Haiku proposed 2 and turned both down, so the Opus recheck had nothing to check:

- 33539324 (seed, abstract): complete loss of RIMBP1 (TSPOAP1's product) in mice reduces neurotransmission and
  cerebellar synapse numbers. Right direction, but it reports synapse numbers, not synaptic dysfunction, and the
  neurotransmission claim is prior knowledge, not a finding.
- 41745588 (zebrafish, full text): TSPOAP1 "facilitates vesicle priming". Background citing others, not a result.

**Sign reread.** Both quotes point the same way as the decision (the normal product supports transmitter release, so
it lowers synaptic dysfunction); neither is sound, and no quote points the other way. The sign stays the reasoned
decision from G3.17d. As the full-text lesson says, the abstract floor was provisional: here full text neither raised
nor lowered it. No person has checked the marks. Cost $0.02.

    D=data/evidence/alzheimers/joins
    uv run python scripts/evidence/link_evidence.py run --refetch-pubmed --searcher-model haiku --checker-model haiku \
        --max-papers 12 --links data/evidence/alzheimers_join_links.json --out $D --rejected $D/rejected.tsv \
        --ids G-TSPOAP1 --lean BioLean/Lib/Diseases/Alzheimers/JoinStatements.lean
    # no Haiku-sound quote, so no Opus check; review and render as G3.17d leave the Lean files unchanged

## G3.22: the join bar counts distinct supporting papers, once per paper

PR 228's Codex review found two ways a gene passed the 2-paper bar wrongly: a bioRxiv preprint and its published
article counted as two papers (GRN, PMIDs 36865171 and 37974165), and one supporting plus one refuting paper counted
as two supports (CD33, a hand count in the write-up).

- **Refutes.** `g3.py` (`sound_support_pmids`) and `link_evidence.py` (`sound_pmids`, `papers_with_sound_support`)
  already counted only supporting quotes; the CD33 error was in prose. Tests now pin this
  (`tests/test_paper_versions.py`). When you state a count, take `papers_with_sound_support` or `meets_g3_large_bar`
  from `summary.json`, never `sound_supports` (quotes) or supports plus refutes.
- **Versions of one paper.** `data/evidence/paper_versions.tsv` maps a preprint to its article (verdict `same`) or
  records a same-title pair as two papers (`different`). Both counters map PMIDs through it, and the Lean renderer
  keeps one quote per paper. `scripts/evidence/paper_versions.py` refills the `same` rows from PubMed (publication type
  Preprint, `UpdateIn` link) for every PMID in sound marks rows and Lean sources (3,783), and a test fails while two
  PMIDs with one title sit undecided among a link's sound supports.

Audit of the merged gene searches (gene join statements in Lean; bar 2):

| disease | gene statements | at bar | at bar if refutes counted | preprint pairs |
|---|---|---|---|---|
| Parkinson's | 27 | 27 | 27 | 0 |
| rheumatoid arthritis | 50 | 42 | 45 (BLK, CCR6, IL12B's cytokine link) | 0 |
| type 2 diabetes | 22 | 14 | 15 (INHBB) | 0 |
| asthma | 19 | 10 | 11 (APOE) | 0 |
| coronary artery disease | 7 | 1 (SH2B3) | 3 (CDH13, FTO) | 0 |

No merged count changes: none of the would-be joins is claimed joined (IL12B joins RA by its autoimmune-response
link). Only 6 preprints are in the evidence at all; one has a published version (39314969 to 40095061, type 1
diabetes; the article is not in our evidence) and CAD's CDH13 refute 40894025 has none. The only `g3.py` change is
cystic fibrosis's evidence count (174 to 173): two versions of the Cochrane review CD008482 (25879106, 28829533) on
one link now count once; no share moves.

    uv run python scripts/evidence/paper_versions.py           # refresh from PubMed, list undecided title twins
    uv run python scripts/evidence/paper_versions.py --check   # no network

## G3.23: text-mined gene-disease sentences as seeds for the gene searches (closed, not adopted)

**Question (rule 4).** The gene searches query papers one gene at a time. Could a bulk pull of text-mined sentences
that name a gene and the disease together hand each search its seed sentences? Bar set beforehand: adopt only if the
import finds at least half of the quotes already judged sound by hand.

**Answer (2026-12-17): no. Europe PMC's sentences find 0 of 35 kept quotes for the 10 sampled genes and 1 of 337 for
all genes; JensenLab gives papers only, and finds the paper for 16 of 35 (132 of 337).**

**Ground truth.** Every supporting quote kept in Lean on a gene statement: Parkinson's 106 quotes on 27 gene links
(`BioLean/Stress/Parkinsons/JoinStatements.lean`), rheumatoid arthritis 231 quotes on 48 gene links (45 genes;
`BioLean/Lib/Diseases/RheumatoidArthritis/JoinStatements.lean`); 337 quotes from 327 papers. The sample of 10 is
the first 5 genes of each join links file: SNCA, GBA1, LRRK2, PINK1, PRKN and PTPN22, CTLA4, ETS1, BACH2, STAT4
(35 quotes, 33 papers). All genes were also run, since it costs one call per 8 papers.

**Europe PMC Annotations API** (`annotations_api/annotationsByRelationship?firstEntity=GENE&secondEntity=DISEASE`,
type "Gene Disease Relationship", from Open Targets and DisGeNET; whole sentences with the PMID). Each kept
quote's paper was asked for its gene-disease sentences (`annotationsByArticleIds`), which reads the same index as
paging the whole pull. "Paper found" means the paper has a sentence tagged with the gene (HGNC symbol, alias,
Ensembl, UniProt or NCBI id) and the disease. "Quote found" means such a sentence lies in the kept quote, or the
quote in it.

| | kept quotes | paper found | quote found |
|---|---|---|---|
| 10 sampled genes | 35 | 4 | **0** |
| Parkinson's, all 27 genes | 106 | 16 | 1 (RAB29, PMID 29125462) |
| rheumatoid arthritis, all 45 genes | 231 | 3 | 0 |
| both | 337 | 19 | **1** |

Why it fails:

1. **The sentences stop at 2024.** Not one of the 250 kept quotes from a paper dated 2025 or later has any
   gene-disease sentence in Europe PMC (the papers do carry plain gene and disease name tags). That is 74 percent
   of the kept quotes; the searches favour recent open-access reviews.
2. **It is the wrong sentence.** A join quote must name the gene and the *step* and say one changes the other.
   Only 24 of the 337 kept quotes name the disease at all. Among the 87 quotes from papers up to 2024, 69 sit in a
   paper with some gene-disease sentence, 48 with one naming the right gene, 19 with the right gene and disease,
   and still only 1 sentence is the quote (10 if any disease counts). A typical mined sentence says the gene is
   associated with the disease, which the link's meaning rules out.
3. **The bulk pull is not bulk.** The endpoint gives at most 8 papers a page (20 answers HTTP 400) and matches the
   words as written: "Parkinson disease" and "Parkinson's disease" return different papers, "PD" and ontology ids
   return none.

**JensenLab DISEASES** (files dated 2026-12-14). The flat download (`human_disease_textmining_filtered.tsv`) has
gene, disease, two scores and a web link: no PMIDs and no sentences. It lists 20 of Parkinson's 28 checklist genes
and 2 of rheumatoid arthritis's 49. PMIDs are in the mention files (`human_textmining_mentions.tsv`, 0.55 GB, by
STRING protein id; `disease_textmining_mentions.tsv`, 4.2 GB, by Disease Ontology id). Intersecting a gene's papers
with the disease's (DOID:14330, DOID:7148) gives papers that name both somewhere, with no sentence and no order:

| | kept quotes | paper names gene and disease |
|---|---|---|
| 10 sampled genes | 35 | 16 (46 percent) |
| Parkinson's | 106 | 66 |
| rheumatoid arthritis | 231 | 66 |
| both | 337 | 132 (39 percent) |

Below the bar, and what it returns cannot seed a search: the median gene shares 876 papers with Parkinson's (112 to
36,634 for SNCA) and 824 with rheumatoid arthritis (12 to 8,961 for CTLA4). Rheumatoid arthritis is the telling
case: only 82 of its 231 kept quotes come from a paper that names rheumatoid arthritis anywhere, because the
quotes are about what the gene does in T cells, B cells or cytokine signalling, in any disease or none.

**Decision.** Not adopted, no importer written. Gene-disease co-mention is the checklist's relation (already
imported from Open Targets), not the join's. The join is gene to step, and the per-gene search already asks for
that. The measuring scripts were throwaway (not committed); the method above is enough to repeat them.

## G3.21a: Alzheimer's disease, signed and searched (PubMed fallback)

**Alzheimer's steps 0 to 1 of 31 (3.2 percent), symptoms 0 to 1 of 43 (2.3 percent); genes stay 7 of 51 and
treatments 0 of 7, so the lowest share stays 0.** First of the three G3.21 skeletons searched (CAD and colorectal are
siblings; genes were already joined for Alzheimer's by G3.17d, PR 228). The DisMech links of
`BioLean/Lib/Diseases/Alzheimers.lean` were signed (`skeleton_links.py`, 57 links, 10 flipped to `lowers`), the G3.5
search run on them, and `skeleton_chains.py` chained the stated links to each symptom.

**Europe PMC was down from this machine the whole run** — but it timed out (connection refused), it did not answer
5xx, so the automatic 5xx fallback never fired and the run crashed on the first query. Added
`BIOLEAN_EPMC_DOWN=1` (an env var that starts `EuropePMC.down` true) so a timeout-only outage can be forced onto the
NCBI E-utilities fallback. Every paper this run came from PubMed, so the yield is a floor, not a lower bound
(`## When Europe PMC is down (G3.19)`; PubMed's relevance order is not Europe PMC's most-cited order, and full text was
read only where PMC served it).

Route (as G3.19-a): Opus 5.5 queries and extraction, Haiku 5.5 checker, 12 papers a link beyond seeds, then an Opus
recheck of every quote (`check --checker-model opus` on `all-quotes.tsv`), then `review --recheck`. The run was killed
twice mid-search by a network storm (the colorectal sibling was hammering the same per-IP NCBI limit in parallel);
each rerun resumed free from the HTTP + model cache, and `--link-workers 1 --workers 2` (single-link) finished it.

| | links meeting the 2-paper bar | links with a sound supporting quote |
|---|---|---|
| Haiku | 14 of 57 | 25 of 57 |
| Opus recheck of all 370 quotes | 19 of 57 | 40 of 57 |

93 sound quotes kept, 41 links stated. Cost: search $21.85, recheck $10.26. No person has checked the marks; many
kept quotes are reviews.

- **One symptom joined: memory loss (HP:0002354).** Two links to it hold the bar: synaptic dysfunction to memory loss
  (PMID 27662312 review, 26982728 mouse) and interneuron dysfunction / network hypersynchrony to memory loss (22541439
  mouse, 38791587 review). The other four modelled last-links to memory loss (from cortical connectivity degeneration,
  basal-forebrain cholinergic degeneration, cortical/entorhinal neuronal loss, mitochondrial QC failure) hold one sound
  paper each. No other checklist symptom's last-link reached two sound papers (agnosia, aphasia and seizures each got
  one).
- **One step counted: interneuron dysfunction and network hypersynchrony.** `scripts/coverage/g3.py` counts a step only
  when it lies on a *qualifying* derivation (every link at the bar) that reaches a joined symptom. The only such chain
  emitted is the single-link `interneuron dysfunction → memory loss`.
- **The step count undercounts the evidence (skeleton_chains.py limitation, next step).** Every link of the cascade
  amyloid plaque formation → neuroinflammation → vascular dysfunction → synaptic dysfunction → memory loss holds two
  sound papers, so that 4-step chain *should* count four steps. But `skeleton_chains.py` emits only the **longest**
  structural path per root, and it is not quote-aware: on Alzheimer's dense, cyclic skeleton the longest paths wind
  through 1-paper links (e.g. `neuroinflammation → senescent cell accumulation`) and so fail the bar whole, while the
  shorter all-at-the-bar sub-path is never emitted. Linear small-disease skeletons (cystic fibrosis, cystinosis) did
  not hit this. A quote-aware path choice (prefer the longest run whose every link is at the bar) would raise
  Alzheimer's steps from 1 to about 4 and matters for every dense large skeleton (asthma, type 2 diabetes, CAD,
  colorectal). Left as a Ready item; it does not change the lowest share this hour (treatments set it at 0).
- **Six contested step links** carry a sound refuting quote beside their support (kept and labelled, as G3.17q/G3.8s):
  among them vascular dysfunction → amyloid plaque formation, autophagy-lysosomal dysfunction → amyloid plaque
  formation, and endosomal-lysosomal acidification failure → autophagy-lysosomal dysfunction. None lies on the memory
  loss branch.
- **Treatments and the lowest share.** The 7 checklist drugs (3 anti-amyloid antibodies, 3 cholinesterase inhibitors,
  memantine) are not yet joined, so the lowest share stays 0, exactly as cystic fibrosis and malaria stood after
  G3.19-a until G3.12r-a joined their drugs. That drug join (a `JoinEntities`/`JoinStatements` search on the step each
  drug acts on) is the next step.

Rerun (cached, so free except new NCBI fetches; `BIOLEAN_EPMC_DOWN=1` while Europe PMC times out from this machine):

    BIOLEAN_EPMC_DOWN=1 uv run python scripts/evidence/link_evidence.py run \
        --links data/evidence/alzheimers_links.json --out data/evidence/alzheimers/links \
        --lean BioLean/Lib/Diseases/Alzheimers/Statements.lean --searcher-model opus --checker-model haiku \
        --rejected data/evidence/alzheimers/rejected.tsv --max-papers 12 --link-workers 1 --workers 2
    cp data/evidence/alzheimers/links/marks.tsv data/evidence/alzheimers/all-quotes.tsv
    BIOLEAN_EPMC_DOWN=1 uv run python scripts/evidence/link_evidence.py check \
        --links data/evidence/alzheimers_links.json --quotes data/evidence/alzheimers/all-quotes.tsv \
        --out data/evidence/alzheimers/opus --checker-model opus --workers 3
    uv run python scripts/evidence/link_evidence.py review --links data/evidence/alzheimers_links.json \
        --out data/evidence/alzheimers/links --recheck data/evidence/alzheimers/opus \
        --rejected data/evidence/alzheimers/rejected.tsv --lean BioLean/Lib/Diseases/Alzheimers/Statements.lean
    uv run python scripts/diseases/skeleton_chains.py data/evidence/alzheimers_links.json \
        BioLean/Lib/Diseases/Alzheimers/Statements.lean BioLean/Lib/Diseases/Alzheimers/Chains.lean

## G3.21a-b: Alzheimer's disease, the 7 checklist treatments joined

**Alzheimer's lowest share 0 to 2.3 percent; symptoms (1 of 43) now set it.** All 7 checklist drugs join (treatments
0 to 7 of 7, 100 percent), each on the step its ChEMBL mechanism acts on, as G3.12r-a joined the antimalarials. Genes
stay 7 of 51, steps 1 of 31 (3.2; undercounts until `skeleton_chains.py` is quote-aware, G3.21a-c) and symptoms 1 of
43 (2.3), so symptoms are the floor. The drug links live in `data/evidence/alzheimers_join_links.json` beside the
gene links; `JoinEntities.lean` declares the 7 drugs by ChEMBL compound id. Each treatment is stated directly on its
target step, so the statement is the join (no derivation, as for malaria's drugs).

| drug(s) | step | effect | basis (ChEMBL) |
|---|---|---|---|
| aducanumab, donanemab, lecanemab | 1, amyloid plaque formation | lowers | anti-amyloid-beta monoclonal antibodies (target amyloid-beta A4, CHEMBL2487); clear brain Aβ plaque |
| donepezil, galantamine, rivastigmine | 16, basal forebrain cholinergic neuron degeneration (stated as cholinergic synaptic transmission) | raises | cholinesterase inhibitors (ACHE, CHEMBL220; + BCHE for rivastigmine); raise synaptic acetylcholine |
| memantine | 3, synaptic dysfunction | lowers | NMDA receptor negative allosteric modulator (CHEMBL2094124); blocks excitotoxic NMDA activity |

**Search (2026-12-17), Europe PMC forced down (`BIOLEAN_EPMC_DOWN=1`), so every search and fetch went through the
NCBI PubMed fallback (G3.19); the yield is a floor.** Opus 5.5 queries and extraction, Haiku 5.5 checker, 12 papers a
link beyond seeds, `"need": 2` (large disease), then an Opus recheck of every Haiku-sound quote
(`check --checker-model opus`), then `review --recheck`. Search $2.43, Opus recheck $1.87. After the recheck, distinct
supporting papers per drug: donanemab 9, galantamine 8, aducanumab and rivastigmine 7, donepezil and lecanemab 6,
memantine 3. No sound refuting quote for any drug. All 7 clear the 2-paper bar comfortably.

- **Anti-amyloid antibodies (step 1):** e.g. "the antibodies that yielded the greatest removal of Aβ deposition
  (>60% after 18 months of treatment) - lecanemab, donanemab and aducanumab" (37729908); "donanemab induced a robust
  amyloid plaque reduction in essentially all participants at 24 weeks" (36094645).
- **Cholinesterase inhibitors (step 16):** quotes name the drug inhibiting acetylcholinesterase (rivastigmine also
  butyrylcholinesterase) and raising synaptic acetylcholine / cholinergic transmission.
- **Memantine (step 3):** quotes name it protecting synapses / plasticity by blocking excess (extrasynaptic) NMDA
  receptor activation, sparing normal synaptic signalling.
- **Cautions.** No person has checked the marks. Many kept quotes are from reviews. PubMed's relevance order is not
  Europe PMC's most-cited order, so a rerun once Europe PMC is back may read other papers (to prefer Europe PMC again,
  delete the cache records whose `source` is `pubmed`). The 5 ChEMBL diagnostic agents (florbetaben, florbetapir,
  flortaucipir, flutemetamol, ioflupane) are not on the treatment checklist, so they are not joined.

Rerun (cached, so free except new NCBI fetches), then the Opus recheck and review (drug ids only):

    D=data/evidence/alzheimers/joins
    BIOLEAN_EPMC_DOWN=1 uv run python scripts/evidence/link_evidence.py run \
        --links data/evidence/alzheimers_join_links.json \
        --ids T-aducanumab,T-donanemab,T-lecanemab,T-donepezil,T-galantamine,T-rivastigmine,T-memantine \
        --out $D --searcher-model opus --checker-model haiku --max-papers 12 --link-workers 3 \
        --rejected $D/rejected.tsv --lean BioLean/Lib/Diseases/Alzheimers/JoinStatements.lean
    # recheck the drug Haiku-sound quotes with Opus (joins-opus-drugs), combine with the genes'
    # earlier Opus recheck (joins-opus) into joins-opus-combined, then review from the combined dir:
    uv run python scripts/evidence/link_evidence.py review --links data/evidence/alzheimers_join_links.json \
        --out $D --recheck data/evidence/alzheimers/joins-opus-combined --rejected $D/rejected.tsv \
        --lean BioLean/Lib/Diseases/Alzheimers/JoinStatements.lean
    uv run python scripts/diseases/render_joins.py data/evidence/alzheimers_join_links.json \
        BioLean/Lib/Diseases/Alzheimers/JoinStatements.lean BioLean/Lib/Diseases/Alzheimers/Joins.lean

## G3.21a-d: Alzheimer's disease, placed symptoms searched (PubMed fallback)

**Alzheimer's symptoms 1 to 5 of 43 (2.3 to 11.6 percent), which is still its lowest share.** Four of the 43
checklist symptoms DisMech does not name now join: cerebral amyloid angiopathy, cognitive impairment, deposits
immunoreactive to beta-amyloid protein, and senile plaques. Genes stay 7 of 51, treatments 7 of 7, steps 15 of 31,
so symptoms remain the floor (11.6 percent). The highest-yield batch, as the hour allowed; 28 checklist symptoms
have no link at all and the rest were not reached.

**Placing the unjoined symptoms (`symptom_placement.py`, as G3.15c did for Fabry).** Of the 43 checklist symptoms, 6
are in the skeleton; the import places 8 of the other 37 (is_a 4, anatomy 4), and a person (`symptom_placement.HAND`)
placed 7 more where neither import does — the pathology the skeleton's clearance and spread steps produce (senile
plaques, beta-amyloid deposits, cerebral amyloid angiopathy, neurofibrillary tangles) and signs of synaptic and
network failure (dementia, myoclonus, FDG parietal hypometabolism). 29 links for 15 symptoms, one link per placing
step; the import only says where to look, so each link is its own claim and needs its own quote naming the symptom
(D5).

**Search (2026-12-17), Europe PMC forced down (`BIOLEAN_EPMC_DOWN=1`), so every search and fetch went through the
NCBI PubMed fallback (G3.19); the yield is a floor.** Opus 5.5 queries and extraction, Haiku 5.5 checker, 12 papers a
link beyond seeds, `"need": 2` (large disease), then an Opus recheck of every quote (`check --checker-model opus` on
all 104 quotes), then `review --recheck`. Search $11.24, Opus recheck $2.96.

| | quotes | links with a sound supporting quote | links at the 2-paper bar |
|---|---|---|---|
| Haiku | 15 of 104 sound | — | — |
| Opus recheck of all 104 | 29 sound | 11 of 29 | 7 of 29 |

- **Joined (4 symptoms, 7 links at the bar):**
  - **Cerebral amyloid angiopathy** (HP:0011970) ← Glymphatic Clearance Failure, 5 distinct supporting papers
    (e.g. "Failure of perivascular drainage of Aβ and increased Aβ deposition in arterial walls ... namely cerebral
    amyloid angiopathy", 34456336). No refuting quote.
  - **Cognitive impairment** (HP:0100543, placed by is_a: it is the parent of memory impairment, the skeleton's
    symptom) ← Synaptic Dysfunction (4 papers), Interneuron Dysfunction and Network Hypersynchrony (5), and autophagy
    of mitochondrion / Mitochondrial Quality-Control Failure (2, a `lowers` link: impaired mitophagy → cognitive
    deficits). Basal Forebrain Cholinergic Neuron Degeneration (1 support, 1 refute) and Brain N-Glycan
    Hyperglycosylation (1) are stated but short of the bar.
  - **Deposits immunoreactive to beta-amyloid protein** (HP:0003791) ← Glymphatic Clearance Failure, 2 papers
    (34229722, 38501315).
  - **Senile plaques** (HP:0100256) ← Glymphatic Clearance Failure, 2 supporting papers (23434588, 33432186) and
    **1 refuting** (33008458, AQP4 deletion did not raise plaque load), so the link is contested. Both supporting
    quotes name "amyloid plaque" / "plaque", which is senile plaques by HPO's definition (extracellular amyloid-β
    deposits), as Fabry's "progressive renal dysfunction" counted for renal insufficiency (G3.15q). The
    Autophagy-Lysosomal Dysfunction link to the same symptom names "senile plaques" word for word (39259382) but
    holds only 1 paper, so does not reach the bar alone.
- **Stated, short of the bar (3 links, 1 paper each):** Synaptic Dysfunction → dementia; Interneuron Dysfunction →
  generalized-onset seizure; Autophagy-Lysosomal Dysfunction → senile plaques.
- **No sound quote (18 links):** cerebral/temporal cortical atrophy (anatomy-placed under the cortical steps), the
  cerebral-cortex-spongiform-changes links (a prion hallmark, from a familial-AD OMIM subtype), Babinski sign,
  abnormal speech pattern / anomic aphasia (placed under tangle formation), neurofibrillary tangles (tau transmission),
  myoclonus, and FDG parietal hypometabolism. Papers report these as findings and rarely say the step causes them.
- **Cautions.** No person has checked the marks. Many kept quotes are reviews, some hedged ("likely contributes",
  "potential mechanisms"). PubMed's relevance order is not Europe PMC's most-cited order, so a rerun once Europe PMC
  is back may read other papers (delete the `source: pubmed` cache records). Cognitive impairment is the parent of the
  already-joined memory loss; both are separate checklist terms.

Rerun (cached, so free except new NCBI fetches):

    uv run python scripts/diseases/symptom_placement.py links alzheimers   # then read every meaning
    mkdir -p data/evidence/alzheimers/symptoms
    printf 'link\tpmid\treason\tby\n' > data/evidence/alzheimers/symptoms-rejected.tsv
    BIOLEAN_EPMC_DOWN=1 uv run python scripts/evidence/link_evidence.py run \
        --links data/evidence/alzheimers_symptom_links.json --out data/evidence/alzheimers/symptoms \
        --lean BioLean/Lib/Diseases/Alzheimers/SymptomStatements.lean --searcher-model opus --extractor-model opus \
        --checker-model haiku --rejected data/evidence/alzheimers/symptoms-rejected.tsv --max-papers 12 \
        --link-workers 2 --workers 2
    cp data/evidence/alzheimers/symptoms/marks.tsv data/evidence/alzheimers/symptoms-all-quotes.tsv
    BIOLEAN_EPMC_DOWN=1 uv run python scripts/evidence/link_evidence.py check \
        --links data/evidence/alzheimers_symptom_links.json --quotes data/evidence/alzheimers/symptoms-all-quotes.tsv \
        --out data/evidence/alzheimers/symptoms-opus --checker-model opus --workers 3
    uv run python scripts/evidence/link_evidence.py review --links data/evidence/alzheimers_symptom_links.json \
        --out data/evidence/alzheimers/symptoms --recheck data/evidence/alzheimers/symptoms-opus \
        --rejected data/evidence/alzheimers/symptoms-rejected.tsv \
        --lean BioLean/Lib/Diseases/Alzheimers/SymptomStatements.lean
    uv run python scripts/diseases/skeleton_chains.py data/evidence/alzheimers_links.json \
        BioLean/Lib/Diseases/Alzheimers/Statements.lean BioLean/Lib/Diseases/Alzheimers/Chains.lean \
        data/evidence/alzheimers_symptom_links.json BioLean/Lib/Diseases/Alzheimers/SymptomStatements.lean

## G3.17n-a: type 2 diabetes, HNF1B rerun (no change; the floor premise was wrong)

**Genes stay 16 of 243; HNF1B stays one paper short (1 supporting, needs 2).** G3.17n (PR 236) was logged as a PubMed
fallback run, so HNF1B's single paper was read as a floor. The cache says otherwise: every search for the three G3.17n
links is a Europe PMC answer (no record carries `source: pubmed`), and their sound quotes come from full-text
paragraphs (HNF1B's one, PMID 42934248, is full text). So `run --refetch-pubmed` had nothing to refetch and reproduced
every mark from cache: HNF1B 1, SLC2A2 5 for / 1 against, GLP1R 3. After the Opus recheck is reapplied (`review
--recheck`), `marks.tsv` and `JoinStatements.lean` are byte-identical to main, so nothing is committed but this note.
HNF1B's one paper is a real full-text count at 12 papers a link, not a floor. Lifting it would take a wider search
(`--max-papers` above 12) or hand seeds (the Hnf1b beta-cell knockout literature), a method change, not a rerun.

    D=data/evidence/type_2_diabetes/joins
    uv run python scripts/evidence/link_evidence.py run --refetch-pubmed --ids G-HNF1B,G-SLC2A2,G-GLP1R \
        --links data/evidence/type_2_diabetes_join_links.json --out $D --searcher-model haiku --checker-model haiku \
        --max-papers 12 --link-workers 3 --rejected $D/rejected.tsv --lean BioLean/Lib/Diseases/Type2Diabetes/JoinStatements.lean
    uv run python scripts/evidence/link_evidence.py review --links data/evidence/type_2_diabetes_join_links.json \
        --out $D --recheck ${D}-opus --rejected $D/rejected.tsv --lean BioLean/Lib/Diseases/Type2Diabetes/JoinStatements.lean

## G3.17n-b: type 2 diabetes, HNF1B joined by hand seeds (genes 16 to 17 of 243)

**Type 2 diabetes genes 16 to 17 of 243 (6.6 to 7.0 percent); HNF1B reaches the 2-paper bar as a contested join.**
The lowest share rises with it, 6.6 to 7.0 percent. G3.17n-a showed a wider search alone would not lift HNF1B (Opus
over 24 papers a link still returned 1 supporting paper), so this round added hand seeds from the Hnf1b beta-cell
literature, then ran Opus as searcher, extractor and checker, then a separate Opus review.

**The four sound papers (2 for, 2 against), after review.** Supporting: PMID 15142986 (2004), a selective Hnf1b
knockout in beta-cells whose islets showed reduced glucose-stimulated insulin release and named Hnf1b as necessary
for glucose sensing; and PMID 42934248 (2026), a review stating HNF1B loss of function impairs beta-cell
differentiation and insulin secretion. Against: PMID 33527355 (2021), a MODY5 mouse whose isolated islets secreted
insulin normally and which reports Hnf1b is not expressed in beta-cells (it attributes the defect to developmental
loss of islet mass through Neurog3); and PMID 16837621 (2006), where forcing extra wild-type HNF1B into a beta-cell
line cut insulin secretion. The join rests on one strong primary paper (15142986) plus a review, so it clears the
bar but is genuinely contested.

**Rejected in review.** PMID 16837621's abstract also carries a background sentence restating MODY5 as caused by
"impairing insulin secretory responses". The Opus review declined to count it as an independent third supporting
paper: it is background in the introduction of an overexpression paper whose own result points the other way (row
09: inducing WT HNF1beta inhibited insulin secretion in INS-1 cells). Recorded in
`data/evidence/type_2_diabetes/joins/rejected.tsv`. The two opposing papers were left counting against (a mild
partial-loss mouse and a toxic-overexpression cell line), so HNF1B is marked contested, not established.

    D=data/evidence/type_2_diabetes/joins
    uv run python scripts/evidence/link_evidence.py run --ids G-HNF1B \
        --links data/evidence/type_2_diabetes_join_links.json --out $D --searcher-model opus --checker-model opus \
        --max-papers 24 --keep-earlier --rejected $D/rejected.tsv --lean BioLean/Lib/Diseases/Type2Diabetes/JoinStatements.lean
    uv run python scripts/evidence/link_evidence.py review --links data/evidence/type_2_diabetes_join_links.json \
        --out $D --recheck ${D}-opus --rejected $D/rejected.tsv --lean BioLean/Lib/Diseases/Type2Diabetes/JoinStatements.lean

## G3.21a-d-c: Alzheimer's disease, the behavioural and psychiatric signs under three shared steps

**Alzheimer's symptoms 5 to 6 of 43 (11.6 to 14.0 percent): apathy joins. The lowest share moves 11.6 to 13.7 percent
and is now set by genes (7 of 51).** Steps 15 to 16 of 31. 32 links were placed and searched for 11 symptoms; 2
reach the 2-paper bar, both to apathy. The other 10 symptoms stay unjoined: the papers report these signs as
correlates of regional pathology ("associated with") and rarely say the step causes them.

**Step out (TODO rule 4): can HPO anatomy place them under a regional step? No.** HPO defines every one of these
signs on the whole nervous system (UBERON:0001016), and no DisMech step of this skeleton has a limbic, frontal,
basal ganglia or corticospinal location, so the anatomy route has nothing to match. HPO's is_a branches do not
group them cleanly either (agitation is not under atypical behaviour; dystonia is not under extrapyramidal
function). One branch does carry most of the group: **abnormality of mental function (HP:0011446)**.

**What was built instead (`symptom_placement.HAND_BRANCH`).** One row places every checklist term under an HPO
root on one step, where no import and no per-term `HAND` entry already places it. Three rows stand in for 10 hand
entries: HP:0011446 under Neurofibrillary Tangle Formation, Cortical and Entorhinal Neuronal Loss, and Basal
Forebrain Cholinergic Neuron Degeneration. A term's own `HAND` entry wins (dysarthria, which HPO files under mental
function but is a motor sign, is kept out with an empty entry). Apraxia has its own entry (tangles, cortical neuron
loss), beside DisMech's tangle links to aphasia and agnosia.

**A gap found and closed.** Four checklist symptoms are named in the DisMech skeleton with no link into them
(apathy, hallucinations, aggressive behaviour, apraxia), so no search could reach them and the placement script
skipped them as "in the model". `placements` now treats a skeleton symptom no link reaches as unplaced and puts the
new link on its existing entity. Other diseases have the same gap (achondroplasia 9 checklist symptoms,
adrenoleukodystrophy 5, Gaucher 3, cystic fibrosis 3, malaria 3, Fabry 1, cystinosis 1); their files were not rerun.

**Meanings.** Each new link's meaning says what names the step, since the papers name regions: tangles are "tangle
(tau) pathology, burden or density, in any brain region"; cortical neuron loss is "loss or degeneration of neurons,
or atrophy, of the entorhinal cortex or any other named cortical region"; cholinergic degeneration is "loss of basal
forebrain (nucleus basalis) cholinergic neurons, or the loss of cholinergic innervation". The symptom must still be
named itself (D5).

**Search (2026-12-17), Europe PMC up.** Opus 5.5 queries and extraction, Haiku 5.5 checker, 12 papers a link
beyond seeds, `"need": 2`; then 12 more papers (`--max-papers 24 --keep-earlier --search-anyway`) for the six links
one paper short; then an Opus recheck of every new quote (`symptoms-opus-neuropsych`, joined to PR 246's
`symptoms-opus` in `symptoms-opus-combined`); then `review`. Search $11.83 + $3.86, Opus recheck of the new quotes $0.94, plus $3.53 for a discarded recheck: a
first recheck of all 124 quotes was not cached for PR 246's quotes and changed 5 of their verdicts (one would have
unjoined senile plaques), so PR 246's recheck folder is kept as committed and only the new quotes were rechecked.

| | quotes | sound | links with a sound supporting quote | links at the 2-paper bar |
|---|---|---|---|---|
| 32 new links | 33 | 11 | 7 | 2 |

- **Joined: apathy (HP:0000741), 2 links at the bar.**
  - Neurofibrillary Tangle Formation → apathy: 42404296 (review: "accumulation of amyloid-beta and Tau proteins in
    the motivational circuit collectively constitute the neurobiological basis of apathy") and 43140365 ("amyloid
    and tau deposition in these regions may ... contribute to the onset of apathy").
  - Basal Forebrain Cholinergic Neuron Degeneration → apathy: 42404296 ("structural impairment of the basal
    forebrain cholinergic projection system ... neuroanatomical basis for cognitive apathy") and 40117894 ("BF
    cholinergic degeneration driven by Ch4 atrophy may be involved in the pathogenesis of apathy", in Parkinson's
    disease patients).
- **Stated, one paper short (5 links):** cortical neuron loss → apathy (42952837); tangles → confusion (30605407),
  → apraxia (17028557), → language impairment (43079857), → sleep-wake cycle disturbance (42694129, two quotes).
- **Refuted, 1 paper:** tangles → hallucinations (41696647: hallucinations "were not associated with tau PET burden"
  after adjusting for severity).
- **No sound quote (24 links):** every link to agitation, aggressive behaviour, disinhibition, personality changes
  and abnormal social behaviour, and the rest.
- **Cautions.** No person has checked the marks. Both apathy links are weak: three of the four quotes are hedged
  ("may contribute", "may be involved") or from one review, one is from Parkinson's disease, and the tangle quotes
  name tau deposition together with amyloid. Apathy holds only while such quotes count.
- **Not done.** The motor signs (parkinsonism, dystonia, extrapyramidal function, hypertonia, spastic tetraparesis,
  lower limb hyperreflexia, long-tract sign, dysarthria, dysphagia, gait disturbance) and optic ataxia, impairment
  of activities of daily living are still unplaced. Three checklist terms are not symptoms a step can cause
  (Alzheimer disease itself, neurodevelopmental abnormality, decreased circulating GABA).

Rerun (cached):

    uv run python scripts/diseases/symptom_placement.py links alzheimers   # rewrites every link's seeds; the 29
        # links of G3.21a-d were kept as committed, and the new meanings carry a hand-written note on each step
    D=data/evidence/alzheimers; NEW=<the 32 link ids placed by "hand, HPO branch" or to apraxia>
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/alzheimers_symptom_links.json \
        --ids $NEW --out $D/symptoms --lean BioLean/Lib/Diseases/Alzheimers/SymptomStatements.lean \
        --searcher-model opus --extractor-model opus --checker-model haiku --rejected $D/symptoms-rejected.tsv \
        --max-papers 12 --link-workers 4 --workers 2
    # $D/symptoms-opus-neuropsych/all-quotes.tsv: the new links' rows of $D/symptoms/marks.tsv
    uv run python scripts/evidence/link_evidence.py check --links data/evidence/alzheimers_symptom_links.json \
        --ids $NEW --quotes $D/symptoms-opus-neuropsych/all-quotes.tsv --out $D/symptoms-opus-neuropsych \
        --checker-model opus --workers 4
    (cat $D/symptoms-opus/marks.tsv; tail -n +2 $D/symptoms-opus-neuropsych/marks.tsv) \
        > $D/symptoms-opus-combined/marks.tsv
    uv run python scripts/evidence/link_evidence.py review --links data/evidence/alzheimers_symptom_links.json \
        --out $D/symptoms --recheck $D/symptoms-opus-combined --rejected $D/symptoms-rejected.tsv \
        --lean BioLean/Lib/Diseases/Alzheimers/SymptomStatements.lean
    uv run python scripts/diseases/skeleton_chains.py data/evidence/alzheimers_links.json \
        BioLean/Lib/Diseases/Alzheimers/Statements.lean BioLean/Lib/Diseases/Alzheimers/Chains.lean \
        data/evidence/alzheimers_symptom_links.json BioLean/Lib/Diseases/Alzheimers/SymptomStatements.lean

## G3.15ad: skeleton symptoms with no link in, placed by hand (adrenoleukodystrophy, Gaucher disease)

**Adrenoleukodystrophy symptoms 3 to 5 of 92 (3.3 to 5.4 percent) and steps 5 to 9 of 10; Gaucher disease symptoms
11 to 12 of 147 (7.5 to 8.2 percent).** Both lowest shares are still set by symptoms. Atypical behavior and peripheral
neuropathy join adrenoleukodystrophy; ichthyosis joins Gaucher disease. The four cerebral steps of adrenoleukodystrophy
(astrocyte dysfunction, blood-brain barrier, microglia, inflammatory cerebral demyelination) now lie on a derivation to
a symptom, so its steps rise with it.

**The list was smaller than the board said.** G3.21a-d-c counted skeleton symptoms no DisMech link reaches. It did not
see hand links in `<slug>_links.json`, so achondroplasia's 7 hand links of G3.15n (macrocephaly, frontal and parietal
bossing, kyphosis, hyperlordosis, anteverted nares, floppy infant) were counted again. `placements` now counts a hand
link as reaching its symptom (`hand_reached`; `hand_symptom_links` moved here from `symptom_seed_papers.py`). The
corrected counts: achondroplasia 2 (knee and hip joint hypermobility, which G3.15n left because no step explains joint
laxity), adrenoleukodystrophy 5, Gaucher 3, cystic fibrosis 3, malaria 3, Fabry 1, cystinosis 1.

**Step out (TODO rule 4): can an import place them? No.** Neither HPO's is_a hierarchy nor anatomy places any of the 8
(adrenoleukodystrophy and Gaucher), since the skeleton links no relative of theirs and their steps carry few UBERON
locations. HPO's annotations cite no paper that says a mechanism. So a person placed them (`symptom_placement.HAND`):

| symptom | placed under |
|---|---|
| visual loss, atypical behavior, cognitive impairment (ALD) | inflammatory cerebral demyelination |
| myelopathy (ALD) | adrenomyeloneuropathy spinal cord axonopathy |
| peripheral neuropathy (ALD) | the same, and very long-chain fatty acid accumulation |
| nonimmune hydrops fetalis (Gaucher) | visceral reticuloendothelial infiltration, and glucocerebrosidase deficiency |
| corneal opacity (Gaucher) | glucocerebrosidase deficiency |
| ichthyosis (Gaucher) | glucocerebrosidase deficiency, and impaired sphingolipid catabolism |

`symptom_placement.py links` also wrote the HPO-import placements of both diseases into the same files (ALD 11
symptoms, Gaucher 17). They were not searched here; they are G3.15p's.

**Search (2026-12-17), Europe PMC up.** Only the 11 hand links: Opus queries and extraction, Haiku checker, 12
papers a link beyond seeds, then an Opus recheck of every quote (`symptoms-opus`), then `review --recheck`. The
Opus recheck turned down the catabolism link's one quote because it names glucocerebrosidase deficiency, the other
link's agent. So both ichthyosis links got hand seeds (`HAND_SEEDS`: that review, 41399042, and the epidermal-barrier
papers 8163674, 8473508, 18245815, 8825398, 21982627) and were read again on seeds only (`--keep-earlier --max-papers
0`, Opus checker). Cost $2.24 + $1.77 search, $0.62 recheck, $0.64 seed reread.

| | links | quotes | Haiku sound | Opus sound | joined |
|---|---|---|---|---|---|
| adrenoleukodystrophy | 6 | 17 | 2 | 2 | 2 |
| Gaucher disease | 5 | 9 (first round 5) | 1 | 1 | 1 |

- **Joined.**
  - Atypical behavior ← inflammatory cerebral demyelination: "lesions in the frontal white matter can produce severe
    symptoms (especially behavioral), while the Loes score is still low" (22889154, X-ALD guidelines).
  - Peripheral neuropathy ← very long-chain fatty acid accumulation: "increased VLCFA in gangliosides of lipid rafts
    causing altered axonal Kv1 channels in Schwann cells leading to peripheral neuropathy" (31909500, a review of the
    Abcd1 mouse work).
  - Ichthyosis ← glucocerebrosidase deficiency: "deficiency or severely diminished activity of glucocerebrosidase
    abolishes ceramide generation in the stratum corneum, leading to ichthyosiform skin changes" (41399042, an atopic
    dermatitis review citing Gaucher type 2).
- **No sound quote.** Visual loss, cognitive impairment, myelopathy, AMN → peripheral neuropathy, hydrops, corneal
  opacity, catabolism → ichthyosis. The papers list these as features of the disease form ("CALD presents with ...
  vision loss"), never as caused by the step. Holleran's 1994 abstract (8163674) puts the enzyme's job and the
  ichthyosis side by side without saying one causes the other.
- **D5 read (lead, Opus 5.5).** All 3 sound quotes name the symptom or an exact HPO synonym ("behavioral" symptoms;
  "ichthyosiform skin changes", HPO's "Ichthyosiform abnormality of the skin"). All kept.
- **Cautions.** No person has checked the marks. Each join rests on one review; the neuropathy one is mouse work.
- **Not done.** Cystic fibrosis's 3 (bronchiectasis, exocrine pancreatic insufficiency, malabsorption) are skeleton
  steps as well as checklist symptoms: a placed link from the step leading into them would repeat a step link. The
  better shape may be to count a step whose term is the checklist symptom as that symptom (a `g3.py` mapping), not a
  new link. Malaria (thrombocytopenia, headache, myalgia), Fabry (decreased alpha-galactosidase A activity, a lab
  value) and cystinosis (raised alkaline phosphatase) were not reached.

Rerun (cached):

    uv run python scripts/diseases/symptom_placement.py links adrenoleukodystrophy   # and gaucher_disease
    D=data/evidence/<slug>; NEW=<the link ids whose placed_by starts "hand">
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/<slug>_symptom_links.json --ids $NEW \
        --out $D/symptoms --lean BioLean/Lib/Diseases/<Module>/SymptomStatements.lean --searcher-model opus \
        --extractor-model opus --checker-model haiku --rejected $D/symptoms-rejected.tsv --max-papers 12 \
        --link-workers 3 --workers 2
    cp $D/symptoms/marks.tsv $D/symptoms-opus/all-quotes.tsv
    uv run python scripts/evidence/link_evidence.py check --links data/evidence/<slug>_symptom_links.json --ids $NEW \
        --quotes $D/symptoms-opus/all-quotes.tsv --out $D/symptoms-opus --checker-model opus --workers 4
    # Gaucher only: the two ichthyosis links again on their hand seeds
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/gaucher_disease_symptom_links.json \
        --ids glucocerebrosidaseDeficiency__ichthyosis,impairedSphingolipidCatabolism__ichthyosis --keep-earlier \
        --max-papers 0 --out $D/symptoms --searcher-model opus --extractor-model opus --checker-model opus \
        --rejected $D/symptoms-rejected.tsv --lean BioLean/Lib/Diseases/GaucherDisease/SymptomStatements.lean
    uv run python scripts/evidence/link_evidence.py review --links data/evidence/<slug>_symptom_links.json \
        --out $D/symptoms --recheck $D/symptoms-opus --rejected $D/symptoms-rejected.tsv \
        --lean BioLean/Lib/Diseases/<Module>/SymptomStatements.lean
    uv run python scripts/diseases/skeleton_chains.py data/evidence/<slug>_links.json \
        BioLean/Lib/Diseases/<Module>/Statements.lean BioLean/Lib/Diseases/<Module>/Chains.lean \
        data/evidence/<slug>_symptom_links.json BioLean/Lib/Diseases/<Module>/SymptomStatements.lean

## G3.15ad-a: the last skeleton symptoms with no link in (malaria, Fabry, cystinosis)

**Cystinosis symptoms 29 to 30 of 92 (31.5 to 32.6 percent), still the lowest: raised circulating alkaline
phosphatase joins. Malaria unchanged (symptoms 2 of 15): its three found no sound quote. Fabry skipped.** G3.15ad
placed and searched the skeleton symptoms with no link in for adrenoleukodystrophy and Gaucher; these three diseases
were its leftovers. Each symptom was placed by hand (`symptom_placement.HAND`) under the step whose mechanism reaches
it, `symptom_placement.py links` wrote the links file, and only the ids whose `placed_by` starts "hand" were searched
(Opus queries and extraction, Haiku checker, 12 papers a link, then an Opus recheck of every quote, then
`review --recheck`, as G3.15ad). Small-disease bar: 1 sound paper.

| disease | symptom (HPO) | placed under | result |
|---|---|---|---|
| cystinosis | elevated circulating alkaline phosphatase (HP:0003155) | Electrolyte wasting, rickets, and growth failure | **joined** (1 paper, 2 sound quotes) |
| malaria | headache (HP:0002315) | Erythrocytic schizont rupture and malaria paroxysm | 0 quotes proposed |
| malaria | myalgia (HP:0003326) | Erythrocytic schizont rupture and malaria paroxysm | 0 quotes proposed |
| malaria | thrombocytopenia (HP:0001873) | Erythrocytic schizont rupture and malaria paroxysm | 1 quote, unsound (Haiku and Opus) |
| Fabry | reduced alpha-galactosidase A enzymatic activity (HP:0034864) | — | **skipped** (no sensible step) |

- **Cystinosis joined.** Raised circulating alkaline phosphatase ← the electrolyte-wasting/rickets step. Both sound
  quotes are PMID 42647288 (a 2026 cystinosis case report): "The extensive skeletal remodeling driven by chronic
  phosphate wasting triggers a robust osteoblast response, which explains the isolated elevation of serum alkaline
  phosphatase", and the same paper's phosphate wasting "precipitated secondary osteomalacia, evidenced ... by an
  isolated ALP elevation (265 U/L)". Both name the step (phosphate wasting) and the symptom (ALP elevation) and say
  the first raises the second. D5 read: the quotes name elevated serum alkaline phosphatase itself; kept.
- **Malaria, no join.** Headache and myalgia proposed no quote at all from 18 and 12 papers; the one thrombocytopenia
  quote was unsound to both the Haiku pass and the Opus recheck. The paroxysm (fever/cytokine burst) is the clinical
  setting of these symptoms, but the papers read report them as features of malaria, not as caused by schizont
  rupture. The import placements the `links` run also wrote for malaria (anaemia, reduced consciousness) and
  cystinosis (34 more) were not searched; they are G3.15p's.
- **Fabry skipped (judgement).** Its one symptom with no link in, reduced alpha-galactosidase A enzymatic activity, is
  the disease's primary biochemical defect — literally the first skeleton step, "Alpha-galactosidase A deficiency",
  driven by the GLA gene (already joined, 1 of 1). No downstream step *produces* it; a placed link from that step to
  this symptom would restate the step (the same shape as cystic fibrosis's G3.15ad-b, where a checklist symptom is a
  skeleton step). So no `HAND` row and no search. A gene-level link (GLA to the enzyme deficiency) is the only sensible
  shape, and the `HAND` mechanism places under steps, not genes; left for a future gene-level placement if wanted.
- **Cautions.** No person has checked the marks. The cystinosis join rests on a single 2026 case report.
- **Cost.** Malaria search $1.07, recheck $0.02; cystinosis search $0.44, recheck $0.07. About $1.60 in all.
- **Not placed.** Achondroplasia's knee and hip joint hypermobility stay unplaced (no step explains joint laxity,
  G3.15n).

Rerun (cached), per disease (`<slug>` malaria or cystinosis, `<Module>` Malaria or Cystinosis):

    uv run python scripts/diseases/symptom_placement.py links <slug>
    D=data/evidence/<slug>; NEW=<the link ids whose placed_by starts "hand">
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/<slug>_symptom_links.json --ids $NEW \
        --out $D/symptoms --lean BioLean/Lib/Diseases/<Module>/SymptomStatements.lean --searcher-model opus \
        --extractor-model opus --checker-model haiku --rejected $D/symptoms-rejected.tsv --max-papers 12 \
        --link-workers 3 --workers 2
    mkdir -p $D/symptoms-opus; cp $D/symptoms/marks.tsv $D/symptoms-opus/all-quotes.tsv
    uv run python scripts/evidence/link_evidence.py check --links data/evidence/<slug>_symptom_links.json --ids $NEW \
        --quotes $D/symptoms-opus/all-quotes.tsv --out $D/symptoms-opus --checker-model opus --workers 4
    uv run python scripts/evidence/link_evidence.py review --links data/evidence/<slug>_symptom_links.json \
        --out $D/symptoms --recheck $D/symptoms-opus --rejected $D/symptoms-rejected.tsv \
        --lean BioLean/Lib/Diseases/<Module>/SymptomStatements.lean
    uv run python scripts/diseases/skeleton_chains.py data/evidence/<slug>_links.json \
        BioLean/Lib/Diseases/<Module>/Statements.lean BioLean/Lib/Diseases/<Module>/Chains.lean \
        data/evidence/<slug>_symptom_links.json BioLean/Lib/Diseases/<Module>/SymptomStatements.lean

## G3.21a-d-b: Alzheimer's symptom search rerun on Europe PMC

**No change in coverage: symptoms stay 6 of 43 (14.0 percent, after G3.21a-d-c joined apathy), steps 16 of 31, and
the lowest share stays genes (7 of 51, 13.7 percent).** Europe PMC answered again (search about 10 s; its full text still timed out mid-run, so the G3.24 fallback
read PMC's copies), so the 29 symptom links of G3.21a-d were searched again with `run --refetch-pubmed`: Europe PMC's
relevance and most-cited orders in place of PubMed's relevance order. Europe PMC deepened the links that had already
joined but brought no new symptom to the bar.

**Kept, not replaced.** Europe PMC's search returned a mostly different paper set from PubMed's. Taken alone it would
have lowered symptoms to 3 of 43 (beta-amyloid deposits 2 to 0 papers, senile plaques 2 to 1), because PR 246's papers
were not read again, not because anything refuted them. So the run used `--keep-earlier --search-anyway`: PR 246's
quotes stay and the Europe PMC papers add to them (160 quotes), then the Opus recheck of every quote (`check` without
`BIOLEAN_EPMC_DOWN`) and `review` as in G3.21a-d. 45 quotes count after the review (29 before).

| link | papers with a sound supporting quote, PR 246 | now |
|---|---|---|
| Synaptic Dysfunction -> dementia | 1 | 1 (a second, 7566338, rejected: below) |
| Interneuron Dysfunction -> generalized-onset seizure | 1 | 1 (its quote is about childhood absence epilepsy) |
| Autophagy-Lysosomal Dysfunction -> senile plaques | 1 | 1, and 1 refuting (42745943: Atg7 deletion lowered plaque burden) |
| Brain N-Glycan Hyperglycosylation -> cognitive impairment | 1 | 1 (a second, 42680959, rejected: below) |
| Glymphatic Clearance Failure -> cerebral amyloid angiopathy | 5 | 7 |
| Glymphatic Clearance Failure -> senile plaques | 2 | 2 (33432186 now unsound on Europe PMC's text; 42683218 new), 1 refuting |
| Synaptic Dysfunction -> cognitive impairment | 4 | 7 |
| Interneuron Dysfunction -> cognitive impairment | 5 | 7 |
| Mitochondrial Quality-Control Failure -> cognitive impairment | 2 | 3 |

None of the three links the board watched crossed the bar. Opus marked two quotes sound that would have lifted two
links to 2 papers; the Gemini Carbon review read them against their papers, and both are rejected in
`symptoms-rejected.tsv`, with a third the Sol review caught:

- **7566338** (dementia): "It has been suggested that the physical basis for dementia is structural or functional
  loss of synapses" is the background hypothesis the paper sets out to test; the study found stronger correlates
  ("synaptic markers may not be the best structural correlate of dementia"), so the sentence is not its finding.
- **42329679** (refuting cortical neuron loss -> cerebral cortical atrophy; Sol review): it is about temporal lobe
  epilepsy, where atrophy may arise without neuron loss; that does not refute that neuron loss causes atrophy.
- **42680959** (cognitive impairment): the Alzheimer's hyperglycosylation clause only cites Hawkinson 2026
  (42265388, already the link's one paper), and "result in cognitive dysfunction" cites papers on congenital
  *hypo*glycosylation; the quote names neither brain nor N-glycan.

Lesson: Opus marks a hedged background sentence or a citation of another paper as sound; a lead reading the
abstract around the quote catches it. **Cautions.** No person has checked the marks. Cost: search $11.0 (Opus);
Opus recheck $4.60 in all, about $1.7 for the new quotes and $0.9 for 30 kept quotes whose Europe PMC text differed
from PubMed's, so their cached check missed (C17). This recheck of all 160 quotes replaces PR 246's `symptoms-opus`
folder, so `symptoms-opus-combined` is rebuilt from it and G3.21a-d-c's `symptoms-opus-neuropsych`.

    D=data/evidence/alzheimers/symptoms
    IDS=$(jq -r '[.links[].link]|join(",")' data/evidence/alzheimers/symptoms-opus/summary.json)  # the 29 links
    uv run python scripts/evidence/link_evidence.py run --refetch-pubmed --keep-earlier --search-anyway --ids $IDS \
        --links data/evidence/alzheimers_symptom_links.json --out $D \
        --lean BioLean/Lib/Diseases/Alzheimers/SymptomStatements.lean --searcher-model opus --extractor-model opus \
        --checker-model haiku --rejected data/evidence/alzheimers/symptoms-rejected.tsv --max-papers 12 \
        --link-workers 2 --workers 2
    # symptoms-all-quotes.tsv: the 29 links' rows of $D/marks.tsv (the run was made before G3.21a-d-c's 32 links)
    uv run python scripts/evidence/link_evidence.py check --links data/evidence/alzheimers_symptom_links.json \
        --ids $IDS --quotes data/evidence/alzheimers/symptoms-all-quotes.tsv \
        --out data/evidence/alzheimers/symptoms-opus --checker-model opus --workers 3
    # then the combined folder, review and skeleton_chains.py exactly as in G3.21a-d-c

## G3.21a-d-d: Alzheimer's disease, the motor signs placed and searched

**Alzheimer's symptoms 6 to 7 of 43 (14.0 to 16.3 percent): gait disturbance joins. Steps 16 to 17 of 31 (Vascular
Dysfunction now lights). The lowest share stays genes, 7 of 51 (13.7 percent).** 14 links were placed by hand for the
10 motor signs and searched on Europe PMC; 2 reach the 2-paper bar, both to gait disturbance. The extrapyramidal and
pyramidal signs found no quote at all: 0 quotes proposed from 12 to 18 papers a link.

**Placing (`symptom_placement.HAND`, one entry a term).** No skeleton step is in the basal ganglia or corticospinal
tract, and HPO's motor branches do not hold the group (dystonia is not under extrapyramidal function, hypertonia is
under neither HP:0011442 nor HP:0100022), so a `HAND_BRANCH` row would have caught optic ataxia and missed hypertonia.
Each term has its own entry instead:

| symptom | placed under | why |
|---|---|---|
| parkinsonism, extrapyramidal motor function, dystonia, hypertonia | Neurofibrillary Tangle Formation | nigral, striatal and brainstem tau |
| spastic tetraparesis, lower limb hyperreflexia | Amyloid Plaque Formation; Cortical Structural Connectivity Degeneration | cotton-wool plaques (PSEN1); corticospinal tract degeneration |
| long-tract sign | Cortical Structural Connectivity Degeneration | corticospinal tract |
| dysarthria | Cortical Structural Connectivity Degeneration; Neurofibrillary Tangle Formation | corticobulbar tract; brainstem and motor cortex tau |
| dysphagia | Cortical and Entorhinal Neuronal Loss | cortical swallowing network |
| gait disturbance | Cortical Structural Connectivity Degeneration; Vascular Dysfunction | white matter tracts; small vessel disease |

Each meaning carries a note on what names the step: white matter tract damage (corticospinal, corticobulbar, long
tracts) for connectivity degeneration; cerebral small vessel disease, hypoperfusion or vascular white matter
hyperintensities for vascular dysfunction; cotton-wool plaques for plaque formation. The symptom must still be named
itself (D5). `symptom_placement.py links` rewrites every link's seeds, so the 61 committed links were restored as
committed and only the 14 new ones added.

**Search (2026-12-17), Europe PMC up.** Opus 5.5 queries and extraction, Haiku 5.5 checker, 12 papers a link,
`"need": 2`; then 12 more papers (`--max-papers 24 --keep-earlier --search-anyway`) for the two links one paper short;
then an Opus recheck of every new quote (`symptoms-opus-motor`, appended to `symptoms-opus-combined`); then `review`.
Search $3.97 + $1.24, Opus recheck about $1.

| | quotes | sound (Opus) | links with a sound supporting quote | links at the 2-paper bar |
|---|---|---|---|---|
| 14 new links | 18 | 9 | 3 | 2 |

- **Joined: gait disturbance (HP:0001288), 2 links at the bar.**
  - Vascular Dysfunction → gait disturbance, 4 papers: 21156660 ("Cerebral small vessel disease ... is thought to
    disrupt white matter tracts that connect important motor regions, hence resulting in gait disturbances"; the
    paper's own finding, in the same abstract, is that white matter disruption "is involved in gait disturbances"),
    42543199 (white matter hyperintensities and lacunar infarcts "impair neural connectivity in motor and executive
    control circuits ... Such disruptions manifest clinically as slower gait"), 42999661 ("Gait disturbance is a
    prominent motor manifestation of CSVD") and 34566627 (gait disturbance among cSVD's "most common symptoms").
  - Cortical Structural Connectivity Degeneration → gait disturbance, 2 papers: 42999661 (the CSVD gait pattern's
    "underlying pathology involves vascular damage to subcortical white matter") and 42568133 ("Disruption of these
    tracts produces domain-specific syndromes: ... anterior limb of the internal capsule contributes to dysexecutive
    symptoms and gait impairment").
- **Stated, one paper short:** Cortical Structural Connectivity Degeneration → dysarthria (42471326, two quotes:
  corticobulbar tract damage "causing chronic dysarthria", lesions from stroke, injury or neurodegenerative disorders).
  24 papers read.
- **No quote (11 links):** every link to parkinsonism, extrapyramidal motor function, dystonia, hypertonia, spastic
  tetraparesis, lower limb hyperreflexia, long-tract sign and dysphagia, and tangles → dysarthria. As PR 250 found
  for the behavioural signs, papers report these as correlates ("associated with nigral tangles") or as clinical
  features of PSEN1 families, not as effects of a step; and the PSEN1 papers say spastic *paraparesis*, which D5 does
  not count for tetraparesis.
- **Cautions.** No person has checked the marks. The gait quotes are about cerebral small vessel disease in older
  people in general, not Alzheimer's: the meaning allows that ("in this disease or in general"), and small vessel
  disease is the common vascular co-pathology of Alzheimer's, but it is not the amyloid-driven vascular dysfunction
  the skeleton's chain into this step describes. Two of the four vascular papers (34566627, 42999661) list gait
  disturbance as a manifestation of the vessel disease rather than state a mechanism; the other two state one.
  42999661 counts for both links.
- **Not done.** Optic ataxia and impairment of activities of daily living are still unplaced. Three checklist terms
  are not symptoms a step can cause (Alzheimer disease itself, neurodevelopmental abnormality, decreased circulating
  GABA).

Rerun (cached):

    uv run python scripts/diseases/symptom_placement.py links alzheimers   # then restore the 61 earlier links
    D=data/evidence/alzheimers; NEW=<the 14 link ids whose item_id is one of the 10 motor signs>
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/alzheimers_symptom_links.json \
        --ids $NEW --out $D/symptoms --lean BioLean/Lib/Diseases/Alzheimers/SymptomStatements.lean \
        --searcher-model opus --extractor-model opus --checker-model haiku --rejected $D/symptoms-rejected.tsv \
        --max-papers 12 --link-workers 4 --workers 2
    uv run python scripts/evidence/link_evidence.py run --ids corticalStructuralConnectivityDegeneration__dysarthria,corticalStructuralConnectivityDegeneration__gaitDisturbance \
        --max-papers 24 --keep-earlier --search-anyway ...   # the rest as above
    # $D/symptoms-opus-motor/all-quotes.tsv: the new links' rows of $D/symptoms/marks.tsv
    uv run python scripts/evidence/link_evidence.py check --links data/evidence/alzheimers_symptom_links.json \
        --ids $NEW --quotes $D/symptoms-opus-motor/all-quotes.tsv --out $D/symptoms-opus-motor \
        --checker-model opus --workers 4
    (cat $D/symptoms-opus/marks.tsv; tail -n +2 $D/symptoms-opus-neuropsych/marks.tsv; \
        tail -n +2 $D/symptoms-opus-motor/marks.tsv) > $D/symptoms-opus-combined/marks.tsv
    # then review and skeleton_chains.py exactly as in G3.21a-d-c

## G3.21a-d-e: Alzheimer's disease, four links one paper short read again on hand seeds

**Alzheimer's symptoms 7 to 9 of 43 (16.3 to 20.9 percent): apraxia and sleep-wake cycle disturbance join. Steps 17
to 18 of 31 (Cortical and Entorhinal Neuronal Loss now lights, through apathy). The lowest share stays genes, 7 of 51
(13.7 percent).** G3.21a-d-c left five links one paper short after 12 to 29 papers each. A person found candidate
papers by Europe PMC title search (clinicopathological, stereology and tau PET papers), added them as hand seeds
(`symptom_placement.HAND_SEEDS["alzheimers"]`, and in the links file's `seed_pmids`), and the links were read again
on the seeds only. 3 of 4 reach the 2-paper bar. Confusion was not reseeded: no paper found by title search says
tangles cause confusion (the hits are about delirium, which the meaning does not count).

**Step out (TODO rule 4).** No import carries these: HPO's annotations cite no mechanism paper, and the papers that
say it are clinicopathological, so hand seeds were the route, as the board proposed.

**Search (2026-12-17).** Europe PMC search up, its full text down (503 and time-outs), so the G3.24 fallback read
PMC's copies. `run --keep-earlier --max-papers 0` (seeds only, no new search), Opus 5.5 extraction, Haiku 5.5
checker; then an Opus recheck of the 12 new quotes (`symptoms-opus-hand`, appended to `symptoms-opus-combined`);
then `review`. Search $0.70, recheck $0.32.

| link | new seeds | new quotes | Opus sound (new) | papers with a sound quote |
|---|---|---|---|---|
| Cortical and Entorhinal Neuronal Loss → apathy | 5 | 4 | 1 | 1 → 2 |
| Neurofibrillary Tangle Formation → apraxia | 3 | 2 | 1 | 1 → 2 |
| Neurofibrillary Tangle Formation → language impairment | 5 | 1 | 0 | 1 |
| Neurofibrillary Tangle Formation → sleep-wake cycle disturbance | 4 | 4 | 3 | 1 → 4 |

- **Joined: apraxia (HP:0002186).** 17028557 (review: "progression of tauopathy in neocortical areas fully explains
  the progressive clinical deficits of AD, from memory loss to aphasia, apraxia, agnosia") and 39626130 (tau PET in
  33 patients: "tau pathology in praxis-related brain motor networks may contribute to apraxic deficits in AD").
- **Joined: sleep-wake cycle disturbance (HP:0006979).** 42694129 (earlier), 31416793 (stereology of the
  wake-promoting nuclei: "AD-tau driven degeneration of the arousal system should be included in the models
  explaining sleep-wake disturbances in AD"), 34500400 (review: "sleep disruption caused by early tau-driven
  degeneration ... AD-tau-related sleep cycle disturbances") and 42565246 (mouse, tau in the dorsal raphe: "5-HT Tau
  and non5HT Tau further disrupt sleep-wake orchestration"). Later rejected (G3.21a-d-h): the quote names only the experimental groups, not tau
  pathology; the link keeps its other 3 papers.
- **Now at the bar, no new symptom: Cortical and Entorhinal Neuronal Loss → apathy** (apathy joined in G3.21a-d-c).
  42952837 (earlier) and 23890751 ("Localized cortical neurodegeneration may contribute to the pathophysiology of
  apathy", after baseline temporal and parietal atrophy predicted worsening apathy). It lights the cortical neuron
  loss step.
- **Turned down (association only), Opus:** 20872914 and 23793818 (apathy "associated with" regional atrophy), the
  correlation sentence of 39626130, 24574501 (tangles "more intense in the language-dominant hemisphere" names no
  language impairment), the timing sentence of 34500400.
- **D5 read (lead, Opus 5.5).** Every sound quote names the symptom itself or an exact synonym: "apraxia", "apraxic
  deficits", "sleep-wake disturbances", "sleep cycle disturbances", "sleep-wake orchestration" (disrupted). The last
  is the loosest wording; the joined link holds without it (3 other papers).
- **Cautions.** No person has checked the marks. Two of the joins rest on hedged quotes ("may contribute"), counted as
  G3.21a-d-c counted them for apathy; apraxia's other paper is a 2006 review. One sleep paper is mouse work. The
  Haiku pass marked 42694129's and 43079857's earlier quotes unsound this time (both Opus-sound in
  `symptoms-opus-combined`, which wins), so a Haiku re-read is not stable on these links. `summary.json`'s
  `papers_read` for the four links now counts only this seed run (it replaces the earlier count).
- **Not done.** Language impairment and confusion stay one paper short. The four other one-paper-short links of
  G3.21a-d-b (synaptic dysfunction → dementia, interneuron dysfunction → generalized-onset seizure,
  autophagy-lysosomal dysfunction → senile plaques, N-glycan hyperglycosylation → cognitive impairment) were not
  reached.

Rerun (cached):

    D=data/evidence/alzheimers
    IDS=corticalAndEntorhinalNeuronalLoss__apathy,neurofibrillaryTangleFormation__apraxia,neurofibrillaryTangleFormation__languageImpairment,neurofibrillaryTangleFormation__sleepWakeCycleDisturbance
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/alzheimers_symptom_links.json \
        --ids $IDS --out $D/symptoms --lean BioLean/Lib/Diseases/Alzheimers/SymptomStatements.lean \
        --searcher-model opus --extractor-model opus --checker-model haiku --rejected $D/symptoms-rejected.tsv \
        --keep-earlier --max-papers 0 --link-workers 4 --workers 2
    # $D/symptoms-opus-hand/all-quotes.tsv: the rows of $D/symptoms/marks.tsv that the run added
    uv run python scripts/evidence/link_evidence.py check --links data/evidence/alzheimers_symptom_links.json \
        --ids $IDS --quotes $D/symptoms-opus-hand/all-quotes.tsv --out $D/symptoms-opus-hand \
        --checker-model opus --workers 4
    # append $D/symptoms-opus-hand/marks.tsv (no header) to $D/symptoms-opus-combined/marks.tsv
    # then review and skeleton_chains.py exactly as in G3.21a-d-c

## G3.21a-d-g: Alzheimer's disease, links one paper short read on Europe PMC sentence-search seeds

**Alzheimer's symptoms 9 to 12 of 43 (20.9 to 27.9 percent): dementia, confusion and generalized-onset seizure join.
Steps stay 18 of 31. The lowest share stays genes, 7 of 51 (13.7 percent).** Six links were one paper short (G3.21a-d-b,
G3.21a-d-e). Europe PMC's search answered on 2026-12-17 (its full text still gave 500s and time-outs, so the G3.24
fallback read PMC's copies), and its full-text index takes proximity queries (`"tangles confusion"~10`), which match
words within a few places of each other anywhere in an open-access body. That is close to a sentence search.

**Method (a person, with a throwaway script; G3.28: now `scripts/evidence/sentence_search.py`, see "G3.28").** For each link, 4 to 6 proximity queries; for each hit, the abstract and
PMC's full text split into sentences; kept a sentence that names both ends (a regex for each) and a causal word
(causes, leads to, underlies, contributes, drives ...). A person read the kept sentences and picked papers whose
sentence states the link, not an association. 19 papers became hand seeds (`HAND_SEEDS["alzheimers"]` and the links
file's `seed_pmids`); the links were read on the seeds only.

**Step out (TODO rule 4).** No import carries these: the sentences are review background and mouse findings that no
curated source records as phenotype causes.

**Search.** `run --keep-earlier --max-papers 0`, Opus 5.5 extraction, Haiku 5.5 checker; Opus recheck of the 18 new
quotes (`symptoms-opus-sentence`, appended to `symptoms-opus-combined`); a lead read; `review`; `skeleton_chains.py`.
Search $1.51, recheck $0.48.

| link | new seeds | new quotes | Opus sound (new) | papers with a sound quote |
|---|---|---|---|---|
| Synaptic Dysfunction → dementia | 6 | 5 | 5 (1 rejected at lead read) | 1 → 5 |
| Neurofibrillary Tangle Formation → confusion | 2 | 2 | 1 | 1 → 2 |
| Interneuron Dysfunction and Network Hypersynchrony → generalized-onset seizure | 2 | 2 | 1 | 1 → 2 |
| Autophagy-Lysosomal Dysfunction → senile plaques | 5 | 5 | 3 | 1 → 4 (1 refuting) |
| Neurofibrillary Tangle Formation → language impairment | 4 | 4 | 0 | 1 |
| Brain N-Glycan Hyperglycosylation → cognitive impairment | 0 | – | – | 1 |

- **Joined: dementia (HP:0000726).** 40164724 (earlier) and 20533377 (mini-review abstract: synaptic transmission's
  "dysfunction is a known major contributing factor to Alzheimer's-type dementia"), 39688618 ("synaptic dysfunction
  underlying dementia in AD"), 26365177 (Aβ and tau "believed to lead to the synaptic dysfunction and
  neurodegeneration underlying the dementia") and 42351821 (synaptic toxicity "promoting the dendritic spine loss and
  excitatory/inhibitory (E/I) imbalance that drives the clinical transition towards dementia"; Parkinson's and Lewy
  body dementia, hedged "likely").
- **Joined: confusion (HP:0001289).** 30605407 (earlier) and 39474414 (a review of amniotic epithelial cells: plaques
  "concomitant with the intracellular deposition of misfolded tau protein in neurofibrillary tangles cause memory loss
  and confusion").
- **Joined: generalized-onset seizure (HP:0002197).** 38791587 (earlier) and 42690681 (citing Rossignol: ablating Cav2.1
  in cortical PV+ interneurons "impaired GABA release and disinhibited pyramidal neurons, leading to absence and other
  generalized seizures").
- **Now at the bar, no new symptom: Autophagy-Lysosomal Dysfunction → senile plaques** (senile plaques already joined
  through glymphatic failure). 36618946 (review abstract: "a faulty autophagy process resulting in senile plaques due
  to defective lysosomal acidification"), 36681681 ("dysfunction of autophagy may be an essential pathological
  mechanism ... further causing neuronal damage and the formation of senile plaques"), 39030577 (citing Lee 2022:
  "faulty autolysosome acidification induces the autophagic accumulation of Aβ in neurons and the formation of senile
  plaques"). 42745943 (Atg7 deletion lowered plaque burden) still refutes; 4 for, 1 against.
- **Turned down, Opus:** 20721342 (tangle number "proportionally related" to confusion's severity), 37132525
  ("precursors to senile plaques", not plaques), 40164781 (autophagy degrades plaques, not that its failure raises
  them), the second 42690681 sentence (a genetic ablation never called interneuron dysfunction), and every language
  quote: 38710339, 42719511, 41816928 say left temporal tau is "associated with" or "correlates with" worse language,
  or give a Braak-stage time order. 40423231 gave no quote.
- **Rejected at the lead read: 38542104** ("the loss of synapses is a known major contributor to dementia"). Opus marked
  it sound, but on this same link it turned down 27025652 and 22206847 because synapse loss is a structural neighbour
  of synaptic dysfunction; the rejection keeps the line consistent (`symptoms-rejected.tsv`). Dementia joins without it.
- **D5 read (lead).** Each sound quote names the symptom itself: "dementia", "confusion", "generalized seizures".
- **Cautions.** No person has checked the marks. Most new sound quotes are background sentences of reviews or of
  papers on another subject, several citing another paper (39688618, 42690681, 39030577), and several are hedged
  ("may", "likely", "believed to"). Confusion's second paper is an off-topic review whose sentence names plaques and
  tangles together as the cause. The seizure quote is mouse genetics in general, not Alzheimer's; the meaning allows
  that ("in this disease or in general"). 42351821 is about Lewy body disease. Proximity search ranks by Europe PMC
  relevance and reads only open-access bodies, so papers whose causal sentence is behind a paywall are missed.
- **Not done.** Language impairment stays one paper short: every proximity hit reports tau and language as an
  association. N-glycan hyperglycosylation → cognitive impairment stays short: the only paper is Hawkinson 2026
  (42265388); proximity search found blood N-glycan association studies only.

Rerun (cached):

    D=data/evidence/alzheimers
    IDS=neurofibrillaryTangleFormation__languageImpairment,neurofibrillaryTangleFormation__confusion,synapticDysfunction__dementia,interneuronDysfunctionAndNetworkHypersynchrony__generalizedOnsetSeizure,autophagyLysosomalDysfunction__senilePlaques
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/alzheimers_symptom_links.json \
        --ids $IDS --out $D/symptoms --lean BioLean/Lib/Diseases/Alzheimers/SymptomStatements.lean \
        --searcher-model opus --extractor-model opus --checker-model haiku --rejected $D/symptoms-rejected.tsv \
        --keep-earlier --max-papers 0 --link-workers 5 --workers 2
    # $D/symptoms-opus-sentence/all-quotes.tsv: the rows of $D/symptoms/marks.tsv that the run added
    uv run python scripts/evidence/link_evidence.py check --links data/evidence/alzheimers_symptom_links.json \
        --ids $IDS --quotes $D/symptoms-opus-sentence/all-quotes.tsv --out $D/symptoms-opus-sentence \
        --checker-model opus --workers 4
    # append $D/symptoms-opus-sentence/marks.tsv (no header) to $D/symptoms-opus-combined/marks.tsv
    # then review and skeleton_chains.py exactly as in G3.21a-d-c
## G3.21a-d-h: the sleep-wake tangle quote rejected (Alzheimer's)

**No coverage change.** Neurofibrillary tangle formation -> sleep-wake cycle disturbance falls from 4 papers to 3
(31416793, 34500400, 42694129) and still meets the 2-paper bar; Alzheimer's symptoms stay 9 of 43 and steps 18 of 31.
`g3.py` changes only the human-evidence count (29 of 210 -> 29 of 209).

- **Why.** 42565246's quote, "5-HT Tau and non5HT Tau further disrupt sleep-wake orchestration ...", names only the
  experimental groups; that they mean tau in the dorsal raphe is said elsewhere in the abstract (CodeRabbit, PR 262).
  A quote must name the agent itself. Rejected, not lengthened: the sentence before it ("DRN Tau, 5-HT Tau, and
  non5HT Tau disrupt sleep architecture") uses the same labels. The Discussion's "Tau-mediated sleep dysfunction may be
  driven by various cellular subtypes of the DRN" names tau, but takes the sleep effect as given and is hedged; it was
  not proposed by the extractor and is not added by hand. The link does not need it.
- **How.** One row in `symptoms-rejected.tsv`, then `review` and `skeleton_chains.py` (Chains.lean unchanged):

      D=data/evidence/alzheimers
      uv run python scripts/evidence/link_evidence.py review --links data/evidence/alzheimers_symptom_links.json \
          --out $D/symptoms --recheck $D/symptoms-opus-combined --rejected $D/symptoms-rejected.tsv \
          --lean BioLean/Lib/Diseases/Alzheimers/SymptomStatements.lean
      uv run python scripts/diseases/skeleton_chains.py data/evidence/alzheimers_links.json \
          BioLean/Lib/Diseases/Alzheimers/Statements.lean BioLean/Lib/Diseases/Alzheimers/Chains.lean \
          data/evidence/alzheimers_symptom_links.json BioLean/Lib/Diseases/Alzheimers/SymptomStatements.lean

## G3.21a-d-f: Alzheimer's disease, the motor signs read again on hand seeds

**Alzheimer's symptoms 12 to 13 of 43 (27.9 to 30.2 percent): dysarthria joins. Steps stay 18 of 31 (its step,
Cortical Structural Connectivity Degeneration, was already lit through gait disturbance). The lowest share stays genes,
7 of 51 (13.7 percent).** G3.21a-d-d left dysarthria one paper short and the extrapyramidal and pyramidal signs at 0
quotes. A person found candidate papers by Europe PMC title, abstract and full-text proximity search (the G3.21a-d-g
method), added 12 as hand seeds on 4 links (`HAND_SEEDS["alzheimers"]` and the links file's `seed_pmids`), and the
links were read on the seeds only.

**Step out (TODO rule 4).** No import removes this. HPO's annotations for Alzheimer disease cite no mechanism paper,
and DisMech has no basal ganglia or corticospinal step. The papers that say it are clinicopathological (nigral
pathology and extrapyramidal signs) or about tract lesions in other diseases (stroke, osmotic demyelination). One model
change would fit the literature better than more seeds: the nigral papers name **substantia nigra neuron loss** as the
substrate of extrapyramidal signs, "partly related to tau lesions" (17031655), so a nigral neuron loss step between
tangles and the extrapyramidal signs would match how they are written.

**Search (2026-12-18).** Europe PMC search up, its full text gave 500s then 503, so the G3.24 fallback read PMC's
copies. `run --keep-earlier --max-papers 0` (seeds only), Opus 5.5 extraction, Haiku 5.5 checker; Opus recheck of the
13 new quotes (`symptoms-opus-motor2`, appended to `symptoms-opus-combined`); a lead read; `review`;
`skeleton_chains.py`. Search $0.57, recheck $0.37.

| link | new seeds | new quotes | Opus sound (new) | papers with a sound quote |
|---|---|---|---|---|
| Cortical Structural Connectivity Degeneration → dysarthria | 5 | 6 | 5 (1 rejected at lead read) | 1 → 4 |
| Neurofibrillary Tangle Formation → extrapyramidal motor function | 2 | 4 | 1 for, 1 against | 0 → 1 for, 1 against |
| Neurofibrillary Tangle Formation → parkinsonism | 2 | 1 | 1 | 0 → 1 |
| Cortical and Entorhinal Neuronal Loss → dysphagia | 3 | 2 | 1 (rejected at review) | 0 |

- **Joined: dysarthria (HP:0001260).** 42471326 (earlier) and 8909418 (lacunar stroke: "interruption of the
  corticolingual pathways to the tongue is crucial in the pathogenesis of dysarthria"), 24053325 (progressive spastic
  dysarthria "due to involvement of the motor and premotor cortex and descending corticospinal and corticobulbar
  pathways"; and, citing Darley, Aronson and Brown, dysarthria of pseudobulbar palsy "requires damage to bilateral
  corticobulbar pathways"), 33107776 (central pontine myelinolysis: "symptoms secondary to corticobulbar fiber
  involvement (dysarthria and dysphagia)").
- **Contested, not at the bar: tangles → extrapyramidal signs.** For: 15851730 (extrapyramidal signs in Alzheimer's
  "are associated with substantia nigra pathology including alpha-synuclein aggregation, hyperphosphorylated tau
  accumulation, and neuron loss that may account for" their rising prevalence; Haiku called it association, Opus
  sound). Against: 17031655 (160 autopsy cases: "nigral tau lesions ... did not correlate with EPS"; Haiku and Opus
  both sound). The same paper's conclusion, that nigral neuron loss "partly related to tau lesions" is the substrate,
  was turned down by both: tau sits a step upstream of the named cause.
- **One paper short: tangles → parkinsonism.** 39367741 (case report, autopsy-proven Alzheimer's presenting as
  Parkinson's: "neuronal loss with neurofibrillary tangles and amyloid plaques in the brainstem, substantia nigra, and
  locus coeruleus likely contributed to Parkinsonism features"). 24217279 (a similar case) gave no quote.
- **No sound quote: cortical neuron loss → dysphagia.** 23204841 (elderly cohort, "severe cortical brain atrophy ...
  which might increase the risk of dysphagia") was Opus-sound, Haiku not: it names no cortical region, which the
  meaning asks for. Rejected in `symptoms-rejected.tsv` (CodeRabbit, PR 303). Its frontal-lobe sentence routes the
  effect through anterior opercular syndrome, turned down by Opus. 39012305 (atrophy correlates in primary progressive
  aphasia) and 26924307 gave no quote.
- **Rejected at the lead read: 40606583** ("the clinical presentation includes dysarthria, dysphagia due to the
  involvement of the corticobulbar tracts, ..."). Opus marked it sound; Haiku read the "due to" clause as attached to
  dysphagia only, and the sentence does not settle it. Dysarthria joins without it.
- **Turned down, both checkers:** 23390172 (corticobulbar diffusivity "was the best predictor of" dysarthria).
- **D5 read (lead).** Each sound quote names the symptom itself: "dysarthria", "EPS"/"extrapyramidal signs",
  "Parkinsonism features", "dysphagia".
- **Cautions.** No person has checked the marks. Every dysarthria paper is about another disease (stroke, a focal
  neurodegenerative syndrome, osmotic demyelination); the meaning allows that ("in this disease or in general"), and the
  step is any white matter tract damage, but none is about Alzheimer's. One dysarthria quote is a cited hypothesis
  (Darley, Aronson and Brown). Haiku marked 42471326 unsound on this run (Opus-sound in `symptoms-opus-combined`, which
  wins), as G3.21a-d-e saw for other links. Opus was looser than Haiku on 3 quotes here (15851730, 24053325's first
  sentence, 23204841; the last rejected).
- **Not done.** Dystonia, hypertonia, spastic tetraparesis, lower limb hyperreflexia and long-tract sign got no seeds:
  title and proximity search found only PSEN1 family reports (spastic paraparesis, which D5 does not count for
  tetraparesis) and correlations. Tangles → dysarthria not reseeded. Optic ataxia and impairment of activities of daily
  living are still unplaced.

Rerun (cached):

    D=data/evidence/alzheimers
    IDS=corticalStructuralConnectivityDegeneration__dysarthria,neurofibrillaryTangleFormation__abnormalityOfExtrapyramidalMotorFunction,neurofibrillaryTangleFormation__parkinsonism,corticalAndEntorhinalNeuronalLoss__dysphagia
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/alzheimers_symptom_links.json \
        --ids $IDS --out $D/symptoms --lean BioLean/Lib/Diseases/Alzheimers/SymptomStatements.lean \
        --searcher-model opus --extractor-model opus --checker-model haiku --rejected $D/symptoms-rejected.tsv \
        --keep-earlier --max-papers 0 --link-workers 4 --workers 2
    # $D/symptoms-opus-motor2/all-quotes.tsv: the rows of $D/symptoms/marks.tsv that the run added
    uv run python scripts/evidence/link_evidence.py check --links data/evidence/alzheimers_symptom_links.json \
        --ids $IDS --quotes $D/symptoms-opus-motor2/all-quotes.tsv --out $D/symptoms-opus-motor2 \
        --checker-model opus --workers 4
    # append $D/symptoms-opus-motor2/marks.tsv (no header) to $D/symptoms-opus-combined/marks.tsv
    # then review and skeleton_chains.py exactly as in G3.21a-d-c

## G3.21a-d-i-a: Alzheimer's ABI3 turned down (off-brain), APH1B joins on the Serneels primary

**Alzheimer's genes stay 9 of 51 (17.6 percent), genes still the lowest share, so the lowest share is
unchanged — but the gene set is now in-brain-defensible.** ABI3 is turned down and APH1B joins in its place.
Opus was searcher, extractor and checker throughout (Haiku refuses the biomedical prompt; Codex out of credits).
Cost: ABI3 recheck ~$0 (PubMed title scan, no model calls) + APH1B search $1.42 + Serneels seed read $0.11 = ~$1.53.

**ABI3 turned down: its senescence link does not hold in brain.** PR 311 (G3.21a-d-i) joined ABI3 ->
step #22 Senescent Cell Accumulation on two quotes, both off-tissue: 21223585 (ABI3 induces senescence in
thyroid/colon carcinoma cell lines) and 38062164 (ABI3 knockdown abolishes senescence in homocysteine-induced
THP-1 macrophages, atherosclerosis). The in-brain recheck:
- Both quotes are the correct gene ABI3 (HGNC:29859, "ABI family member 3"), **not** the distinct ABI3BP/TARSH
  (the third ABI3-senescence paper, 18559958, is ABI3BP and never counted). So no wrong-gene error — the issue is
  tissue.
- PubMed has **0** papers linking ABI3 to senescence in brain/microglia/neuro/AD: `ABI3[tiab] AND senescen*[tiab]
  AND (brain OR microglia* OR neuro* OR Alzheimer*)` = 0; `(ABI3 OR NESH) AND microglia* AND senescen*` = 0;
  `ABI3 AND "cellular senescence"[tiab]` returns only 38062164, 21223585, 18560958. A scan of 19 in-brain/microglia
  ABI3 papers (29259854 "Microglia express ABI3 in the brains of Alzheimer's disease", 34731000/36895556/35897046
  Abi3-locus deletion in Aβ-amyloidosis mice, 42781759/42092345 the S212F microglial variant, 35275543 biomarker,
  etc.) finds **none** that mention senescence: ABI3's brain role is microglial phagocytosis/motility and plaque
  compaction (DisMech step #14-ish), a different step from senescent-cell accumulation. GO's "positive regulation
  of cellular senescence" (GO:2000774, IMP) annotation that placed ABI3 on step #22 traces to the thyroid-carcinoma
  work.
- Verdict: for an Alzheimer's model, a generic-senescence step reached only by carcinoma and atherosclerotic-
  macrophage mechanisms is not sound evidence that ABI3 drives senescent-cell accumulation in the AD brain. The link's
  `meaning` permits off-tissue mechanism in the letter, but the brain recheck (the coordinator's decision for
  G3.21a-d-i-a) is the disease-appropriate bar. **Both PMIDs recorded in `joins/rejected.tsv`**, so the statement
  drops and g3.py no longer counts ABI3.

**APH1B joins (2 brain papers): the Serneels 2009 primary.** APH1B -> step #1 Amyloid Plaque Formation had one
sound quote after PR 311's 26-paper read (34732252, a mouse-AD-model background citation). A wider Opus search
(48 papers, full text) surfaced a review (20232515) with two sound quotes, but both merely restate one primary
study (Serneels et al. 2009) — weak for a "2 distinct papers" bar. So the primary itself, **19299585** (Serneels
et al., *Science* 2009, "γ-secretase heterogeneity in the Aph1 subunit"), was read directly (seeds-only, full text):
two in-brain sound quotes —
- "a significant reduction in total Aβ peptide production in brain extracts from Aph1BC−/− mice, demonstrating the
  important contribution of the Aph1B complex to total γ-secretase activity in the mouse brain";
- "a massive amyloid burden, which was significantly lowered in APPPS1+/0;Aph1BC−/− mice ... a significant decrease
  in Aβx–40 and Aβx–42 accumulation in Aph1BC−/− mice" (hippocampal extracts).

  APH1B now joins on 19299585 + 34732252, both in mouse brain / a mouse AD model. **Caveat (honest):** both Serneels
  quotes are the Aph1BC−/− double knockout (mouse Aph1c is a rodent-only paralog of human APH1B), so the loss is not
  shown for Aph1b alone, though the paper's abstract attributes the effect specifically to the Aph1B complex and states
  it "contributes to total γ-secretase activity in the human brain". 19299585 added to `G-APH1B` `seed_pmids` for
  reproducibility; 20232515 (the review) is left unused.

**Net effect.** ABI3 out (−1), APH1B in (+1): genes 9 of 51 (17.6 percent) unchanged, still Alzheimer's lowest share.
The ~20 no-quote genes (APOE, APP, CLU, TREM2, CD33, PLCG2, ...) remain the real gene ceiling; several were refuted or
contested on full text (G3.17d-a), so the next gene gains are scarce. No person has checked the marks.

Rerun (cached):

    D=data/evidence/alzheimers/joins
    # ABI3's two PMIDs are in $D/rejected.tsv; 19299585 is a G-APH1B seed and its two sound rows
    # (G-APH1B-07, -08) are appended to $D/marks.tsv.
    uv run python scripts/evidence/link_evidence.py review --links data/evidence/alzheimers_join_links.json \
        --out $D --recheck data/evidence/alzheimers/joins-opus-combined/marks.tsv --rejected $D/rejected.tsv \
        --lean BioLean/Lib/Diseases/Alzheimers/JoinStatements.lean
    uv run python scripts/diseases/render_joins.py data/evidence/alzheimers_join_links.json \
        BioLean/Lib/Diseases/Alzheimers/JoinStatements.lean BioLean/Lib/Diseases/Alzheimers/Joins.lean

## G3.21a-d-i: Alzheimer's cheapest gene gains on PMC full text (ABI3, GRN join)

**Alzheimer's genes 7 -> 9 of 51 (13.7 -> 17.6 percent); genes still the lowest share, so this lifts Alzheimer's
lowest from 13.7 to 17.6 percent.** The three one-paper-short genes (ABI3, GRN, APH1B) were reread with PMC full text
(`--full-text pmc`, NCBI efetch), 24 papers a link beyond the seeds. ABI3 and GRN reach the 2-paper bar; APH1B stays
one short.

**Symptom shorts first (TODO item, then step-out).** The task began on the two symptom links left short by G3.21a-d-g:
tangles -> language impairment (every proximity hit reports tau and language as an *association*, never causation) and
brain N-glycan hyperglycosylation -> cognitive impairment (the only paper is Hawkinson 2026, 42265388; proximity search
found blood-N-glycan association studies only). Both were read hard on Europe PMC sentence-search seeds in G3.21a-d-g
and are **recorded exhausted here** — and, since genes (not symptoms) set Alzheimer's lowest share, a symptom join would
not move the share. So the hour went to the cheapest gene gains, as the coordinator directed.

**Model choice.** Haiku refused the biomedical checker prompt (`API Error: Haiku 5.5 can't help with this ... [bio]`,
a false-positive content block) on the first run; Codex models (Sol/Astra/Terra) are out of credits. So Opus was the
searcher, extractor and checker for all three links — Opus-checked throughout, which is the Opus recheck the board asks
for. Search $2.21 + check $0.56 = $2.77.

| gene | step / sign | papers read | sound support (distinct papers) | verdict |
|---|---|---|---|---|
| ABI3 | #22 Senescent Cell Accumulation, *raises* senescence | 25 | 21223585 (2011) + 38062164 (2024) | **joins (2)** |
| GRN | #19 Neuronal Endosomal-Lysosomal Acidification Failure, *lowers* | 25 | 28073925 (2017) + 37974165 (2023) + 42992881 (2026) | **joins (3)** |
| APH1B | #1 Amyloid Plaque Formation, *raises* Aβ | 26 | 34732252 (2021) | one short |

- **Joined: ABI3 (HGNC:29859), 2 papers.** 21223585 (seed, "ABI3 expression induces senescence", SA-β-gal; a
  gain-of-function in the stated direction) and 38062164 (new, "ABI3 knockdown abolished macrophage senescence";
  loss-of-function the other way, so the normal product raises senescence). **Caveat (honest): both are off-tissue** —
  thyroid/colon carcinoma lines and homocysteine-induced THP-1 macrophages, not brain or an AD model. The link's
  `meaning` forbids genetic association with AD alone, not off-tissue mechanism, and the step is generic cellular
  senescence; but a strict reviewer may prefer an in-brain quote. No person has checked the marks.
- **Joined: GRN (HGNC:4601), 3 papers.** 42992881 (new, 2026) is neuron-specific and causal: "progranulin deficiency
  causes accumulation of lysosomal hydrolases within neuronal lysosomes together with ... elevated lysosome pH" — a loss
  of the product raises acidification failure, so the normal product lowers it. 37974165 (counted before; its preprint
  36865171 stays rejected in `joins/rejected.tsv`). 28073925 (seed) is now Opus-sound too ("acidification of lysosomes
  was facilitated in cells transfected with PGRN"), though it says "cells", not neurons; GRN clears the bar on 37974165
  + 42992881 alone.
- **One short: APH1B (HGNC:24080).** Its one sound quote (34732252) is cited background from a mouse AD model comparing
  Aph-1b with Aph-1a; the full-text read found no second causal statement.
- **Cautions.** Most new sound quotes are background or review sentences, several hedged; ABI3's both rest off-tissue.
  This is Opus-searches-and-checks-its-own-quotes (no Haiku first pass, which Haiku refused), softer than a
  Haiku-sound + Opus-recheck pair. No person has checked the marks.

Rerun (cached):

    D=data/evidence/alzheimers/joins
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/alzheimers_join_links.json \
        --ids G-GRN,G-ABI3,G-APH1B --out $D --full-text pmc --keep-earlier --max-papers 24 \
        --searcher-model opus --extractor-model opus --checker-model opus --link-workers 3 --workers 3 \
        --rejected $D/rejected.tsv
    # append the new PMID rows for these 3 links from $D/marks.tsv to joins-opus-combined/marks.tsv, then:
    uv run python scripts/evidence/link_evidence.py review --links data/evidence/alzheimers_join_links.json \
        --out $D --recheck data/evidence/alzheimers/joins-opus-combined/marks.tsv --rejected $D/rejected.tsv \
        --lean BioLean/Lib/Diseases/Alzheimers/JoinStatements.lean
    uv run python scripts/diseases/render_joins.py data/evidence/alzheimers_join_links.json \
        BioLean/Lib/Diseases/Alzheimers/JoinStatements.lean BioLean/Lib/Diseases/Alzheimers/Joins.lean

## G3.15y: achondroplasia, symptom-to-symptom links (and G3.15ad-c, phenylketonuria's step-symptom row)

**Achondroplasia's lowest share 30.2 to 31.7 percent (symptoms 19 to 20 of 63).** Floppy infant joins. Gene 1 of 1,
treatment 1 of 1 and steps 10 of 11 as before.

- **Step out (TODO rule 4): can an import supply these? No.** HPO's `phenotype.hpoa` and Orphanet give the
  disease-symptom pairs and a few cited papers (already seeded, G3.15k), but no mechanism; Monarch serves the same HPO
  annotations; DisMech is the skeleton itself and has no edge into these 9 symptoms beyond the ones already searched;
  MONDO holds no phenotype links. So the links stay hand-written.
- **May a link start at a symptom the model holds? Yes, by precedent.** Rheumatoid arthritis's Felty infections
  (G3.10e) are symptom-to-symptom links, and `skeleton_chains.py` chains a link whose agent is a `p_` entity by
  `viaPhenotype` onto the derivation that reaches that symptom. No new rule; no decision for Dan.
- **Two hand links in `achondroplasia_links.json`**, Opus searcher and checker, `run --keep-earlier`, 24 papers beyond
  the seeds:

| link | papers | sound | kept quote (D5: names both ends) |
|---|---|---|---|
| small foramen magnum to floppy infant | 7 (seeds settled it) | 2 | "Possible signs of FMS include severe hypotonia, motor delays ..." (39590755, a paragraph about babies); "In infancy, the major concern is foramen magnum stenosis with cervicomedullary compression. This may present with central apnea, generalized hypotonia ..." (42651392) |
| dislocated radial head to limited elbow extension | 30 | 0 | one quote (41716701, congenital radial head dislocation: children "experience ... limited flexion and extension"), turned down by the checker as a presentation, not a cause; the lead agrees |

- **D5 read (lead, Opus 5.5):** both floppy-infant quotes name the stenosis and hypotonia in infancy and say the first
  shows itself as the second; kept. Both name achondroplasia by text (`other_disease_quotes.tsv`, 2 rows added; the
  other diseases' rows `--write` would add are left for their own tasks, as G3.15n did).
- **Still short (9):** parietal bossing, lumbar hyperlordosis, cervical spinal canal stenosis, limited elbow extension,
  thoracic hypoplasia, short middle and proximal phalanges (G3.15n: 24 to 30 papers each, no sound quote), knee and hip
  hypermobility (no step explains joint laxity). Step 6 already lies on a chain to a symptom (G3.15x), so the board's
  "step 6 needs a link" was stale.
- **Phenylketonuria (G3.15ad-c).** `data/diseases/mappings/phenylketonuria.tsv` sends the checklist symptom
  HP:0004923 (hyperphenylalaninemia) to DisMech step 5, which has a local id, so `step_symptom_reached` joins it once a
  sound link reaches the step. PKU has no statements yet, so its lowest share stays 0 percent.

      uv run python scripts/evidence/link_evidence.py run --links data/evidence/achondroplasia_links.json \
          --ids foramenMagnumStenosis__floppyInfant,radialHeadDislocation__limitedElbowExtension \
          --out data/evidence/achondroplasia/links --searcher-model opus --checker-model opus --keep-earlier \
          --rejected data/evidence/achondroplasia/rejected.tsv --recheck data/evidence/achondroplasia/opus \
          --link-workers 2 --lean BioLean/Lib/Diseases/Achondroplasia/Statements.lean
      uv run python scripts/diseases/skeleton_chains.py data/evidence/achondroplasia_links.json \
          BioLean/Lib/Diseases/Achondroplasia/Statements.lean BioLean/Lib/Diseases/Achondroplasia/Chains.lean

## G3.15y-a: achondroplasia, genu varum by its quote; the elbow and joint-laxity routes weighed

**Achondroplasia's lowest share 31.7 to 33.3 percent (symptoms 20 to 21 of 63).** Genu varum joins. Gene 1 of 1,
treatment 1 of 1 and steps 10 of 11 as before. No Lean file changed; no model call was made.

- **Genu varum (HP:0002970), a mapping row.** The checklist term is not a skeleton symptom, but the one sound quote on
  impaired endochondral ossification to bowing of the legs (HP:0002979) names it: "Abnormal endochondral ossification
  leads to shortened proximal long bones and characteristic genu varum" (PMID 41140768, an achondroplasia case report,
  sorted as this disease in `other_disease_quotes.tsv`). G3.15x's rule (the sound quote names the checklist term in
  its own words) gives the row in `data/diseases/mappings/achondroplasia.tsv`. Genu varum is an HPO child of bowing
  of the legs (`data/ontology/isa.json`), and the quote names the child itself. The G3.15x scan missed the pair
  because it looked only at skeleton symptoms whose own term is not on the checklist, and bowing of the legs is.
- **Limited elbow extension: no new link.** The board's route (into elbow flexion contracture, then on to limited
  elbow extension) needs a sound link into elbow contracture first; ossification to elbow contracture read 25 papers
  with 0 quotes (G3.15b). With ossification to limited elbow extension (28 papers, 0, G3.15n) and dislocated radial head to
  limited elbow extension (30 papers, 0 sound, G3.15y), three searches have read 83 papers. A direct Europe PMC probe
  (`achondroplasia "elbow contracture"`, 4 hits) found only contractures after humeral lengthening (PMID 23506166),
  a surgical complication, not the disease's sign. Not searched again.
- **Knee and hip hypermobility: no joint-laxity step.** The one study on it (PMID 38428804, 33 children: 55 percent
  meet hypermobility criteria, knees 67 percent) gives prevalence and no cause. No sound quote ties ligamentous
  laxity to FGFR3 or to any step, so a step would have nothing to stand on. Generalized joint hypermobility
  (HP:0002761) is on the checklist too and would join with them if a cause sentence turns up.
- **Not tried, for later (the 33 checklist terms the model does not hold).** Acanthosis nigricans, obesity and wide
  anterior fontanel are skeleton symptoms with no link, but HPO marks them occasional, so they are not among the 63.
  Upper airway obstruction (HP:0002781): a quote already read says craniofacial anatomy, midface hypoplasia first,
  "predispose[s] to middle ear dysfunction and upper airway obstruction" (42651392), but it sits on the middle-ear
  link; the term needs a new entity and a hand link from step 9 (28224446, which says the airways are smaller, is a
  second seed). Short long bone
  (HP:0003026): 42306228 says impaired ossification gives "shortened long bones", on other links (41140768 says
  "shortened proximal long bones", which is rhizomelia); step 6 covers all endochondral bones, so mapping the term to
  it would overreach. It needs a new entity and a hand link from step 5, seeded with 42306228.
  Hearing impairment and kyphosis wait on the G3.15x question (option b); recurrent otitis media is G3.15ab.

## G3.15y-b: achondroplasia, upper airway obstruction and short long bone placed by hand

**Achondroplasia's lowest share 33.3 to 36.5 percent (symptoms 21 to 23 of 63).** Upper airway obstruction and short
long bone join. Gene 1 of 1, treatment 1 of 1 and steps 10 of 11 as before.

- **Step out (TODO rule 4): can an import place them? No.** Neither HPO's is_a hierarchy nor anatomy places either
  term (`symptom_placement.tsv`: no is_a relative the skeleton links, and no step carries the upper respiratory tract
  or long bone as a location). So a person placed them (`symptom_placement.HAND`), the G3.15ad route, which gives the
  new entities a home (`Achondroplasia/SymptomEntities.lean`) and the links a file
  (`data/evidence/achondroplasia_symptom_links.json`).

| symptom (HPO) | placed under | hand seeds | papers read | sound |
|---|---|---|---|---|
| upper airway obstruction (HP:0002781) | craniofacial and upper-airway restriction (step 9) | 42651392, 28224446 | 5 | 2 papers |
| short long bone (HP:0003026) | impaired endochondral ossification and chondrodysplasia (step 5) | 42306228 | 1 | 1 paper |

- **Joined.**
  - Upper airway obstruction ← craniofacial and upper-airway restriction: "craniofacial anatomy, including midface
    hypoplasia, short and narrow Eustachian tubes, and relative adenotonsillar hypertrophy, which predispose to middle
    ear dysfunction and upper airway obstruction" (42651392, a review); "These complications arise from the unique
    craniofacial morphology ... short cranial base, midface hypoplasia, and narrow nasopharyngeal space" (41516936,
    the complications named before it include upper airway obstruction). 42651392's OSA sentence was turned down: it
    names OSA, a narrower sign. 41565440 ("sleep-disordered breathing (eg, central apnoea, upper airway obstruction and
    laryngomalacia) which can arise from structural changes such as midface hypoplasia ... or central causes such as
    FMS") was marked sound but rejected in review (`symptoms-rejected.tsv`; Carbon's review): the hedged cause is
    given for the group, not for upper airway obstruction itself.
  - Short long bone ← impaired endochondral ossification: "Hyperactivation of MAPK/ERK signaling ... thereby impairing
    endochondral ossification ... Clinically, this manifests as shortened long bones with rhizomelic limb
    disproportion" (42306228, a meta-analysis).
- **D5 read (lead, Opus 5.5).** The airway quotes name "upper airway obstruction" itself; the bone quote says
  "shortened long bones", the checklist term in plain words. All name achondroplasia by text
  (`other_disease_quotes.tsv`, 3 rows added; the other diseases' rows `--write` would add are left for their own
  tasks, as G3.15y did). Kept.
- **Not step 6.** Reduced longitudinal growth of endochondral bones covers every endochondral bone (G3.15y-a); the
  quote ties the shortening to ossification, so the link starts at step 5.
- **Cautions.** No person has checked the marks. Short long bone rests on one paper.
- **Cost.** $0.37 (seeds only, `--max-papers 0`, Opus searcher, extractor and checker).
- **Not searched.** `links` also wrote the 9 HPO-import placements of achondroplasia (midface, hearing impairment,
  motor delay, genu varum, femoral bowing, disproportionate short stature, spinal stenosis, interpedicular distance,
  neonatal short-limb short stature) into the same file; they are G3.15p's. Genu varum and disproportionate short
  stature already join by mapping rows.

Rerun (cached):

    uv run python scripts/diseases/symptom_placement.py links achondroplasia
    D=data/evidence/achondroplasia
    NEW=craniofacialAndUpperAirwayRestriction__upperAirwayObstruction,impairedEndochondralOssificationAndChondrodysplasia__shortLongBone
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/achondroplasia_symptom_links.json \
        --ids $NEW --out $D/symptoms --lean BioLean/Lib/Diseases/Achondroplasia/SymptomStatements.lean \
        --searcher-model opus --extractor-model opus --checker-model opus --rejected $D/symptoms-rejected.tsv \
        --max-papers 0 --link-workers 2 --workers 2
    uv run python scripts/evidence/link_evidence.py review --links data/evidence/achondroplasia_symptom_links.json \
        --out $D/symptoms --rejected $D/symptoms-rejected.tsv \
        --lean BioLean/Lib/Diseases/Achondroplasia/SymptomStatements.lean
    uv run python scripts/diseases/skeleton_chains.py data/evidence/achondroplasia_links.json \
        BioLean/Lib/Diseases/Achondroplasia/Statements.lean BioLean/Lib/Diseases/Achondroplasia/Chains.lean \
        data/evidence/achondroplasia_symptom_links.json BioLean/Lib/Diseases/Achondroplasia/SymptomStatements.lean

## G3.17c: asthma, the last two GO-placed genes (TNFRSF11A, RUNX1)

**Both are now linked on airway remodeling; neither reaches the 2-paper bar, so asthma genes stay 10 of 124.** G3.8c
had linked 29 of the 31 curated GO-placed genes. `gene_steps.py links asthma` wrote the last two after a decision row
gave RUNX1 a sign (GO had only bare "regulation of connective tissue replacement", GO:1905203; signed raises as a
pro-fibrotic transcription factor). TNFRSF11A kept the GO sign (raises) although GO places it by positive regulation
of bone resorption (GO:0045780, off-tissue). Open Europe PMC/PubMed search, Haiku searcher and checker at 12 papers a
link, Opus recheck of every found quote.

- **TNFRSF11A: 1 sound supporting paper, one short.** PMID 39155739 (2024): Tnfrsf11a +/- mice attenuate HDM-induced
  airway-remodeling protein expression — a direct asthma airway-remodeling result, so the fit is good despite the
  bone-resorption GO basis. The axis-summary quote from the same paper and a COPD/emphysema paper (42375605) were
  rejected (names the ligand+receptor axis, not the gene; wrong disease step). Linked, unsupported.
- **RUNX1: 0 sound.** Its one quote (silencing RUNX1 inhibited EMT in bronchial epithelial cells, 41152768) names EMT,
  a neighbouring process, not the remodeling step. Linked, unsupported.

**Next step (G3.17c-next):** a 2nd independent RANKL/RANK -> asthma-remodeling paper would join TNFRSF11A.

## G3.17o: coronary artery disease, the 17 genes the other routes newly place

**One of the 17 is kept (PROCR); CAD genes 4 -> 5 of 154 (2.6 -> 3.2 percent), the lowest CAD share.** The 17 (G3.17k)
are placed only through Reactome's top-level "Extracellular matrix organization" (plaque/atheroma, steps 4-5) or
"Hemostasis" (thrombosis, step 6), or IEA GO (ANGPTL4). The three with a real mechanism and a clear step-6 sign were
hand-linked and searched (same Haiku-then-Opus route, 12 papers): PROCR (EPCR, lowers coagulation), GUCY1A1 (soluble
guanylate cyclase, lowers), PDE5A (raises).

- **PROCR joins (2 papers).** PMIDs 41892356 and 21845431 state EPCR's normal product lowers coagulation by driving
  protein C activation. Added as a hand link beside G3.17b's 36.
- **GUCY1A1 and PDE5A dropped.** 12 papers each, 0 quotable "gene changes coagulation" sentences (their CAD evidence
  is vascular tone, platelet function and GWAS); no hand link kept.
- **The other 14 not searched:** digestive-enzyme (CTRB1, CTRB2), ion-pump (ATP1B1, ATP2B1) and structural
  collagen/ECM genes (COL6A3, FBN2, ITGB5, ADAM19, HTRA1, SERPINA1, PRKCE, DOCK5, PECAM1, ANGPTL4) reach a step only
  through a top-level Reactome pathway more than 1 percent of proteins share — the placements the breadth cut exists
  to stop. No Reactome gene route was built, per G3.17k.

## G3.17g-a: multiple sclerosis, the 9 curated-GO-placed gene join links searched

**MS registered as a large disease; genes 1 of 15 (6.7 percent), lowest share 0.0 percent** (symptoms, treatments
and steps not searched yet, so each is 0). Same G3.17d route: open Europe PMC/PubMed search (not Reactome-seeded),
Haiku searcher and checker at 12 papers a link, then an Opus recheck. The 9 links are on step 1 (Demyelination, 8)
and step 3 (EBNA1-GlialCAM molecular mimicry, CD40). Links in `data/evidence/multiple_sclerosis_join_links.json`;
model `BioLean.Lib.Diseases.MultipleSclerosis.Joins` (imports JoinEntities and JoinStatements), registered in
`lean_models.json` and `lakefile.toml`.

**Europe PMC was down the whole run.** It answered 503 from this machine (a concurrent immunology search shared the
IP), so the search fell back to NCBI E-utilities and read abstracts, not full-text paragraphs. The yield is a floor;
a cached full-text rerun when Europe PMC is healthy is the follow-up (as G3.17d-a was for Alzheimer's).

**Opus rechecked every found quote, not only the Haiku-sound ones (G3.15o route).** The Haiku checker marked all 31
found quotes `partly` or `irrelevant` and 0 sound: it demanded the literal step word "demyelination" and treated
"EAE" (the autoimmune demyelinating model) and "pathogenic/autoreactive T cell activation" (the step's own meaning)
as a neighbouring target. With 0 Haiku-sound quotes the usual Opus recheck would have had nothing to read, so Opus
rechecked all 31 (as Gaucher/Friedreich did in G3.15o). Opus called 8 sound.

| | genes |
|---|---|
| **Joined, 2+ supporting papers (1):** | IL7R (2 supporting: 23530149 IL7R-/- mice show reduced myelin damage; 26319414 IL-7Rα blockade inhibits autoantigen-specific CD4 T-cell activation and ameliorates EAE) |
| **One supporting paper:** | CBLB (36185364, macrophage Cbl-b restrains pathogenic Th17/EAE), GATA3 (37449212, Gata3 deletion limits Th17 pathogenicity in EAE), TNFSF14 (23720813, LIGHT-deficient MOG-specific T cells make less IFN-γ/IL-17) |
| **Refuted (sound quotes against, 0 for):** | IL12A (12471147 IL-12p35-/- develop normal EAE; 29051763 IL-12p35 protects by inhibiting Th17/Th1) |
| **No sound quote:** | CD5, CD86, IL2RA (searched, abstracts only); CD40 (searcher found no candidate quote) |

**Contested link counts.** IL7R has 2 supporting and 1 refuting sound quote (26223651, a null result in an IL-23R-/-
background), so its verdict reads *contested*, but `g3.py`'s bar is ≥2 sound supporting papers regardless of refutes,
so IL7R is covered. **Signs the task flagged as contested:** GATA3 (raises) is confirmed by its one quote (Gata3
*promotes* Th17 pathogenicity; its deletion limits EAE). CD5 (raises) found no sound quote either way, so its sign
stays the reasoned GO decision. No person has checked the marks.

**Next steps.** Full-text rerun when Europe PMC is up (G3.17g-a-next, as G3.17d-a). CBLB, GATA3 and TNFSF14 are each
one supporting paper short of the bar; a rerun at `--max-papers 24/48` (as G3.17i did) may find the second.

    D=data/evidence/multiple_sclerosis/joins
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/multiple_sclerosis_join_links.json \
        --out $D --rejected $D/rejected.tsv --searcher-model haiku --checker-model haiku --max-papers 12 --link-workers 2 \
        --lean BioLean/Lib/Diseases/MultipleSclerosis/JoinStatements.lean
    uv run python scripts/evidence/link_evidence.py check --links data/evidence/multiple_sclerosis_join_links.json \
        --quotes $D/marks.tsv --out ${D}-opus --checker-model opus     # Opus reads every found quote (G3.15o)
    uv run python scripts/evidence/link_evidence.py review --links data/evidence/multiple_sclerosis_join_links.json \
        --out $D --recheck ${D}-opus --rejected $D/rejected.tsv \
        --lean BioLean/Lib/Diseases/MultipleSclerosis/JoinStatements.lean
    uv run python scripts/diseases/render_joins.py data/evidence/multiple_sclerosis_join_links.json \
        BioLean/Lib/Diseases/MultipleSclerosis/JoinStatements.lean BioLean/Lib/Diseases/MultipleSclerosis/Joins.lean

## G3.17h-a: type 1 diabetes, the 5 curated-GO-placed gene join links searched

**T1D registered as a large disease; genes 0 of 31 (0.0 percent), lowest share 0.0 percent.** Same route as G3.17g-a
(Europe PMC down, PubMed fallback, abstracts, Opus rechecks every found quote). The 5 links are on step 5
(interferon-driven beta cell response: IFIH1, PTPN2, TYK2) and step 6 (autoimmune destruction of beta cells: CTSH,
IL10). Links in `data/evidence/type_1_diabetes_join_links.json`; model `BioLean.Lib.Diseases.Type1Diabetes.Joins`.

**Opus is stricter on the step boundary than Haiku here.** Haiku called 4 sound (CTSH 2, IFIH1 1, PTPN2 1); Opus,
reading the same quotes, called only 1 sound. It rejected the others because the quote named a neighbouring node,
not the step: CTSH's quotes report *cytokine-induced beta-cell apoptosis* (often in a cell line), not autoimmune
destruction; PTPN2's report *type II* IFN (IFN-γ) signalling or IFN signalling in non-beta cells, not the type I
interferon response in beta cells; IFIH1's rejected quotes report IFN-β promoter activity in reporter assays or
genetic association.

| | genes |
|---|---|
| **One supporting paper:** | IFIH1 (30567413, high Mda5 expression induces a chronic type-1 interferon signature that accelerates autoimmunity) |
| **No sound quote:** | CTSH, IL10, PTPN2 (searched, abstracts only); TYK2 (search found only 1 paper under the flapping network — starved, not searched) |

**Next steps.** Full-text rerun when Europe PMC is up; a TYK2 re-search (`--ids G-TYK2 --max-papers 24`) once the
network is healthy, since its search returned only 1 paper; IFIH1 is one supporting paper short of the bar. Commands
as G3.17g-a with the type_1_diabetes paths.

## G3.8q-a: asthma, the beta2-agonist step link (steps 10 of 10)

**Steps 9 to 10 of 10 (100.0 percent). Symptoms 4 of 8, treatments 17 of 35 and genes 10 of 124
(8.1 percent) are unchanged, so genes still set asthma's lowest share and the G3 headline is
unchanged.** This finishes G3.8q's open step: DisMech step #10, beta2 agonist occupancy, was the
last step with no symptom link.

**Hand step link** (`data/evidence/asthma_hand_step_links.json`, beside the G3.8q airway-remodelling
link; statement in `Asthma/HandStepStatements.lean`, rendered as a second `--steps` file by
`render_step_chains.py`). **Beta2 agonist occupancy of airway smooth muscle receptors lowers
bronchoconstriction.** Step #10 reaches no symptom through DisMech's own links, so the hand link
carries it to bronchoconstriction (step #3) and so to the wheeze and chest-tightness symptoms. The
link's meaning asks for a beta2 agonist (or beta2-adrenoceptor activation, or a named beta2 agonist
drug) and airway smooth muscle relaxation, bronchodilation or reduced bronchoconstriction, with the
first stated to cause the second; it rejects lung-function-only outcomes (FEV1, peak flow),
tolerance/desensitisation, and drug-class lists without the effect.

It holds on **13 distinct supporting papers** (Haiku search at 48 papers, 17 sound; Opus rechecked
every Haiku-sound quote, kept 13: 11253864, 11534891, 11802253, 24441871, 25799096, 29987243,
33273813, 33364854, 37432742, 37490535, 41340126, 7912202, 9817738). Opus dropped two: 11956046
(regular beta-agonist treatment *raises* exercise-induced bronchoconstriction, a tolerance result,
wrong direction) and one of two 41340126 quotes. Many surviving quotes are general airway-physiology
or COPD reviews (the link admits airway physiology in general, as the G3.8q links do): beta2-receptor
activation to cAMP to airway smooth muscle relaxation (9817738, 25799096, 33364854), named-drug
bronchodilation or bronchoprotection (formoterol 7912202/33273813/24441871, levalbuterol
11253864/11802253, formoterol vs methacholine/histamine 37432742/33273813), and human precision-cut
lung slice relaxation to vilanterol (41340126).

**Caution.** No person has checked the marks. Two of the 13 papers (11956046's refuting quote aside)
are tolerance-adjacent, but the sound quotes used state acute bronchodilation, not the tolerance
finding.

Rerun (cached, so free):

    L=data/evidence/asthma; M=BioLean/Lib/Diseases/Asthma
    uv run python scripts/evidence/link_evidence.py run --links ${L}_hand_step_links.json --out $L/hand-steps \
        --ids beta2AgonistOccupancyOfAirwaySmoothMuscleReceptors__bronchoconstriction \
        --searcher-model haiku --checker-model haiku --batch 2 --max-papers 48 --link-workers 1 --keep-earlier \
        --rejected $L/hand-steps/rejected.tsv --lean $M/HandStepStatements.lean
    # $L/hand-steps-opus/haiku-sound.tsv = the sound rows of $L/hand-steps/marks.tsv
    uv run python scripts/evidence/link_evidence.py check --links ${L}_hand_step_links.json \
        --quotes $L/hand-steps-opus/haiku-sound.tsv --out $L/hand-steps-opus --checker-model opus
    uv run python scripts/evidence/link_evidence.py review --links ${L}_hand_step_links.json --out $L/hand-steps \
        --lean $M/HandStepStatements.lean --recheck $L/hand-steps-opus --rejected $L/hand-steps/rejected.tsv
    uv run python scripts/diseases/render_step_chains.py \
        --steps ${L}_links.json $M/Statements.lean \
        --steps ${L}_hand_step_links.json $M/HandStepStatements.lean \
        --symptoms ${L}_symptom_links.json $M/SymptomStatements.lean \
        --joins ${L}_join_links.json $M/JoinStatements.lean --out $M/Chains.lean --treatments
    uv run python scripts/coverage/g3.py --disease asthma

## G3.17g-a-next: MS and T1D gene links reread, TYK2 unstarved by a query-translation fix

**Type 1 diabetes genes 0 to 2 of 31 (0.0 to 6.5 percent); MS genes unchanged at 1 of 15 (6.7 percent).** Europe
PMC still 503 from this machine, so the G3.24 PubMed fallback again (abstracts; Opus rechecks every found quote,
G3.15o). Both diseases' lowest share stays 0.0 percent: symptoms, treatments and steps are still unsearched.

**T1D: IFIH1 and TYK2 both reach the bar.**

| | genes |
|---|---|
| **Joined, 2+ supporting papers (2):** | IFIH1 (30567413 + 32635205, a review: loss-of-function MDA5 lowers basal and virus-induced IFN-α/β), TYK2 (6: 28062922, 32476252, 36289205, 37854597, 40335415, 41480350 — human and stem-cell beta cells, TYK2 knockdown or inhibition cuts IFNα-induced HLA class I, ER stress, STAT1/2 phosphorylation and CXCL10) |
| **No sound quote:** | CTSH, IL10, PTPN2 (abstracts only, unchanged) |

**TYK2's earlier "starved to 1 paper" was a query-translation bug, not the flapping network.** The Haiku searcher
wrote `TITLE/ABSTRACT:(TYK2 AND (interferon OR IFN) AND (...))`. `pubmed_query` could not read it: its field regex
`_EPMC_FIELD` matched only one level of parentheses, and `TITLE/ABSTRACT:` is not a field it knows, so the raw string
passed through to PubMed unchanged and matched nothing. Fix (`scripts/evidence/link_evidence.py`): the value regex now
allows one level of nesting, and `TITLE/ABSTRACT:`/`TITLE/ABS:` is normalised to Europe PMC's `TITLE_ABS:` before
translation; a bracketed group then loses its prefix and searches all fields (the documented behaviour). After
deleting the 8 stale empty search records (`source: pubmed`, `TITLE%2FABSTRACT`, TYK2) from the HTTP cache, TYK2's
re-search read 16 papers and Opus kept 6 supports. Test in `tests/test_pubmed_fallback.py`.

**MS: all three one-short genes stay one short even at 48 papers.** CBLB, GATA3 and TNFSF14 were reread at
`--max-papers 24` then `48`; the PubMed searches were exhausted at ~18-26 papers and proposed no second supporting
quote. GATA3 gained one sound *refuting* quote (24463292: GATA3-transgenic mice had less meningitis and spinal-cord
demyelination), so its link now reads **contested** (1 support, 1 refute). CBLB (36185364) and TNFSF14 (23720813)
remain at one support each. So MS genes are still 1 of 15 (IL7R only).

**Next steps.** A full-text rerun once Europe PMC is healthy may still move MS's three (the abstract-only PubMed
floor is the ceiling here); T1D's three no-quote genes (CTSH, IL10, PTPN2) likewise. MS symptoms, treatments and
steps and T1D symptoms, treatments and steps are the untouched checklists holding both lowest shares at 0.

    # MS: the three one-short genes at 24, then 48 (as G3.17i); then Opus rechecks every quote, review, render.
    D=data/evidence/multiple_sclerosis/joins
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/multiple_sclerosis_join_links.json \
        --out $D --rejected $D/rejected.tsv --searcher-model haiku --checker-model haiku --max-papers 24 --keep-earlier \
        --ids G-CBLB,G-GATA3,G-TNFSF14 --link-workers 2 --refetch-pubmed \
        --lean BioLean/Lib/Diseases/MultipleSclerosis/JoinStatements.lean   # repeat with --max-papers 48
    uv run python scripts/evidence/link_evidence.py check --links data/evidence/multiple_sclerosis_join_links.json \
        --quotes $D/marks.tsv --out ${D}-opus --checker-model opus
    uv run python scripts/evidence/link_evidence.py review --links data/evidence/multiple_sclerosis_join_links.json \
        --out $D --recheck ${D}-opus --rejected $D/rejected.tsv \
        --lean BioLean/Lib/Diseases/MultipleSclerosis/JoinStatements.lean
    uv run python scripts/diseases/render_joins.py data/evidence/multiple_sclerosis_join_links.json \
        BioLean/Lib/Diseases/MultipleSclerosis/JoinStatements.lean BioLean/Lib/Diseases/MultipleSclerosis/Joins.lean
    # T1D: IFIH1 reread + TYK2 re-search (the fix lets TYK2's queries return papers); same check/review/render.
    D=data/evidence/type_1_diabetes/joins
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/type_1_diabetes_join_links.json \
        --out $D --rejected $D/rejected.tsv --searcher-model haiku --checker-model haiku --max-papers 24 --keep-earlier \
        --ids G-IFIH1,G-TYK2 --link-workers 2 --refetch-pubmed \
        --lean BioLean/Lib/Diseases/Type1Diabetes/JoinStatements.lean

## G3.17g-a-next-2-ms-steps: multiple sclerosis step chains searched (lowest share off 0)

**Multiple sclerosis lowest share 0.0 -> 6.7 percent, now set by genes (1 of 15, unchanged: IL7R).** The gene links
(G3.17g-a) and the 25 treatment placements (MS half, PR 298) had been searched; symptoms 0 of 22 and steps 0 of 13
held the floor at 0. Signing and searching the 37 DisMech step links lifts both: symptoms 0 -> 3 of 22 (13.6),
steps 0 -> 1 of 13 (7.7), treatments unchanged 13 of 27 (48.1).

**Steps** (`multiple_sclerosis_links.json`, written by `skeleton_links.py`; statements in `StepStatements.lean`).
All 37 links read "raises". 6 reach the 2-paper bar:

| link | target kind | sound papers |
|---|---|---|
| demyelination -> internuclear ophthalmoplegia | symptom (HP:0030773) | 3 |
| demyelination -> optic neuritis | symptom (HP:0100653) | 2 |
| demyelination -> paresthesia | symptom (HP:0003401) | 2 |
| demyelination -> vision problems | local symptom (not an HPO checklist term) | 2 |
| CNS mitochondrial respiratory deficiency -> axonal damage | step #2 | 3 |
| clonally-expanded neuronal mtDNA deletions -> CNS mitochondrial respiratory deficiency | step #13 -> #12 | 3 |

Only step **#1 Demyelination** is covered (it lies on the compiled demyelination -> symptom derivations). The sound
two-link mtDNA chain lights no step: its terminus, axonal damage (#2), reaches no symptom, so no cause-to-symptom
derivation passes through it (`render_step_chains.py` reports `step_chains` 0). Three checklist symptoms counted;
vision problems is a local BIOLEAN term, not one of the 22 HPO checklist symptoms. Next lever for steps: an
axonal-damage -> symptom link (axonal damage drives the progressive disability the symptom list names), or signing
the inflammatory-lesion / neuroinflammation branch to a symptom.

**Rule 4.** DisMech imports the step links, names and directions (`skeleton_links.py`); the 2-sound-paper quotes
still need the search (DisMech's own PMIDs are mostly unsound, G3.11: 3 of 61). No new importable join source.

**Network note.** Europe PMC's `fullTextXML` endpoint hangs this machine (connect timeout a paper); NCBI's PMC
efetch answers the same ids in ~0.4 s. Full text was read from NCBI through a scratchpad monkeypatch of
`EuropePMC.full_text` (no committed-code change; cached under the Europe PMC URL as the unpatched PMC fallback
would). Same approach as PR 301 for T1D; if a committed option lands, use it instead.

    L=data/evidence/multiple_sclerosis; M=BioLean/Lib/Diseases/MultipleSclerosis
    uv run python scripts/diseases/skeleton_links.py multiple_sclerosis            # writes ${L}_links.json (37 links)
    # search (Haiku) + Opus recheck, both via the NCBI-fulltext wrapper (see Network note); then render:
    uv run python scripts/evidence/link_evidence.py run --links ${L}_links.json --out $L/steps --searcher-model haiku --checker-model haiku --max-papers 24 --link-workers 4 --keep-earlier --rejected $L/steps/rejected.tsv --lean $M/StepStatements.lean
    # $L/steps-opus/haiku-sound.tsv = the Haiku-sound rows of $L/steps/marks.tsv
    uv run python scripts/evidence/link_evidence.py check --links ${L}_links.json --quotes $L/steps-opus/haiku-sound.tsv --out $L/steps-opus --checker-model opus
    uv run python scripts/evidence/link_evidence.py review --links ${L}_links.json --out $L/steps --recheck $L/steps-opus --rejected $L/steps/rejected.tsv --lean $M/StepStatements.lean
    uv run python scripts/diseases/render_step_chains.py --steps ${L}_links.json $M/StepStatements.lean --joins ${L}_join_links.json $M/JoinStatements.lean --out $M/Chains.lean --treatments
    scripts/dev/lake.sh build BioLean.Lib.Diseases.MultipleSclerosis.Chains
    uv run python scripts/coverage/g3.py --disease multiple_sclerosis

## G3.17h-a-next-2: type 1 diabetes, treatments and step chains searched (lowest share off 0)

**Type 1 diabetes lowest share 0.0 -> 6.5 percent, now set by genes (2 of 31, unchanged: IFIH1, TYK2).** Only the
5 gene links had ever been searched; the three untouched checklists held the floor at 0. Treatments 0 -> 4 of 6
(66.7), steps 0 -> 4 of 13 (30.8), symptoms 0 -> 1 of 8 (12.5). (The MS half of the Ready item is a separate agent.)

**Treatments** (`_join_links.json`, checklist "treatments"; drugs in `JoinEntities.lean` by CHEMBL.COMPOUND id).
Step and sign from ChEMBL mechanism of action (`data/diseases/joins/type_1_diabetes_treatment_mechanisms.tsv`):

| drug | ChEMBL mechanism | step | sign | papers |
|---|---|---|---|---|
| insulin glargine | insulin receptor agonist | #7 insulin deficiency | lowers (supplies insulin) | 3 |
| insulin icodec | insulin receptor agonist | #7 insulin deficiency | lowers | 2 |
| insulin detemir | insulin receptor agonist | #7 insulin deficiency | lowers | 1 (short) |
| teplizumab | anti-CD3 (CD3 epsilon) | #6 autoimmune destruction of beta cells | lowers | 6 |
| sotagliflozin | SGLT2/SGLT1 inhibitor | #8 hyperglycemia | lowers | 8 |
| dasiglucagon | glucagon receptor agonist | #8 hyperglycemia | raises (rescues hypoglycaemia) | 1 (short) |

**Steps.** The 25 DisMech step-to-step links signed by `skeleton_links.py` (all "raises") and searched; 7 reach the
2-paper bar. The lit chain autoimmune destruction -> insulin deficiency -> hyperglycemia -> polyuria (13 / 3 / 3)
covers steps #6, #7, #8 and the Polyuria symptom; ER stress -> autoimmune destruction (2) adds step #10. Also at the
bar but not covering a checklist item: hyperglycemia -> glycosuria (3), insulin deficiency -> increased lipolysis
(6), increased lipolysis -> diabetic ketoacidosis (3; its HP id HP:0001953 is not the checklist's HP:0001993).
Not reached in abstracts + full text: the four environmental-trigger links, the five chronic-complication links,
hyperglycemia -> polydipsia (2 quotes, 1 distinct paper) and -> DKA.

**Rule 4.** ChEMBL (drug step and sign) and DisMech (step links, names, directions) import the *structure*; the
2-sound-paper *quotes* still need the search, since DisMech's own PMIDs are mostly unsound (G3.11: 3 of 61). No new
importable join source.

**Network note.** Europe PMC's `fullTextXML` endpoint hangs this machine (60 s connect timeout a paper), which
stalled the step run; NCBI's PMC efetch answers the same ids in ~0.4 s. Full text was read from NCBI through a
scratchpad monkeypatch of `EuropePMC.full_text` (no committed-code change; cached under the Europe PMC URL as the
unpatched fallback would). If this recurs, a committed option to prefer NCBI efetch for full text is worth adding
(see the Ready item's next steps).

    L=data/evidence/type_1_diabetes; M=BioLean/Lib/Diseases/Type1Diabetes
    uv run python scripts/diseases/skeleton_links.py type_1_diabetes            # writes ${L}_links.json (25 links)
    # treatment links added to ${L}_join_links.json by hand (ChEMBL step+sign); entities in JoinEntities.lean
    # search (Haiku) + Opus recheck, both via the NCBI-fulltext wrapper (see Network note); then render:
    uv run python scripts/evidence/link_evidence.py run  --links ${L}_join_links.json --out $L/joins  --searcher-model haiku --checker-model haiku --max-papers 24 --link-workers 4 --rejected $L/joins/rejected.tsv  --lean $M/JoinStatements.lean
    uv run python scripts/evidence/link_evidence.py run  --links ${L}_links.json      --out $L/steps  --searcher-model haiku --checker-model haiku --max-papers 24 --link-workers 4 --rejected $L/steps/rejected.tsv  --lean $M/StepStatements.lean
    # Opus recheck (haiku-sound.tsv = the Haiku-sound rows of each marks.tsv), review into the same dir, then:
    uv run python scripts/diseases/render_joins.py ${L}_join_links.json $M/JoinStatements.lean $M/Joins.lean
    uv run python scripts/diseases/render_step_chains.py --steps ${L}_links.json $M/StepStatements.lean \
        --joins ${L}_join_links.json $M/JoinStatements.lean --out $M/Chains.lean --treatments
    scripts/dev/lake.sh build BioLean.Lib.Diseases.Type1Diabetes.Chains
    uv run python scripts/coverage/g3.py --disease type_1_diabetes
## G3.17g-a-next-2 (MS half): multiple sclerosis treatments, 0 to 13 of 27

**MS treatments 0 of 27 to 13 of 27 (48.1 percent); MS's overall lowest share stays 0.0 percent** (symptoms 0 of 22
and steps 0 of 13 are still unsearched; genes 1 of 15). The treatments checklist is the first of MS's three untouched
checklists to leave 0. (The same Ready item's T1D half ran in parallel; untouched here.)

**Step out (rule 4).** The G3.12 drug-to-step import (ChEMBL mechanism to a GO/Reactome step process) places only
4 of 27 MS drugs on a step and never gives a quote that the drug acts on the disease step: MS drugs act on immune
receptors/transporters (S1P receptors, α4 integrin, CD52, CD20) whose GO processes are not MS's specific step
processes (G3.12 "Why some diseases join few drugs"). So the quote search is still needed. The 25 disease-modifying
and relapse drugs were placed by hand on **step 1 (Demyelination)** — the autoreactive-immune step the MS gene links
sit on (G3.17g-a) — each with a mechanism-specific meaning (S1P modulators sequester lymphocytes; natalizumab blocks
α4-integrin CNS entry; anti-CD20 deplete B cells; alemtuzumab/cladribine/mitoxantrone deplete lymphocytes; fumarates
activate Nrf2; interferon-β and glatiramer immunomodulate; teriflunomide blocks DHODH; glucocorticoids/ACTH suppress
CNS inflammation). The 2 purely symptomatic drugs (baclofen for spasticity, dalfampridine for conduction) act on no
disease step and were left unlinked (still in the 27 denominator).

**Search route (as G3.17g-a).** Europe PMC search was up this run (full text flaky, G3.24 PMC fallback), 12 papers a
link, Haiku searcher + checker, then **Opus rechecks every found quote (G3.15o route)**, then review and render. The
meaning asks for the drug named + a reduction of demyelination, myelin loss/damage, inflammatory/demyelinating CNS
lesions, or the autoreactive-lymphocyte activity/CNS infiltration that drives demyelination (EAE evidence counts); it
rejects relapse-rate/EDSS endpoints, pharmacokinetics, and class-only mentions.

- **Joined, 2+ supporting papers (13):** cladribine, corticotropin, daclizumab, dimethyl fumarate, diroximel
  fumarate, fingolimod, glatiramer acetate, methylprednisolone hemisuccinate, mitoxantrone, natalizumab, ozanimod,
  siponimod, teriflunomide.
- **One supporting paper short (4):** alemtuzumab, monomethyl fumarate, ponesimod, prednisone.
- **No sound supporting quote (10):** dexamethasone, interferon beta-1a, interferon beta-1b, methylprednisolone,
  ocrelizumab, ofatumumab, peginterferon beta-1a, prednisolone. Both anti-CD20 antibodies failed: ofatumumab found no
  candidate quote, and ocrelizumab's one sound quote refutes (recurrent demyelinating lesions despite the drug).
- **Refuting sound quote on a joined link (bar is ≥2 supporting, so no effect on the count):** fingolimod (1),
  natalizumab (1).

**Caution.** No person has checked the marks; many kept quotes rest on the EAE model (admitted by the meaning).

Rerun (cached, so free):

    D=data/evidence/multiple_sclerosis/joins
    IDS=$(python3 -c "import json;print(','.join(l['id'] for l in json.load(open('data/evidence/multiple_sclerosis_join_links.json'))['links'] if l['checklist']=='treatments'))")
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/multiple_sclerosis_join_links.json \
        --out $D --rejected $D/rejected.tsv --searcher-model haiku --checker-model haiku --max-papers 12 \
        --link-workers 3 --keep-earlier --ids "$IDS" \
        --lean BioLean/Lib/Diseases/MultipleSclerosis/JoinStatements.lean
    uv run python scripts/evidence/link_evidence.py check --links data/evidence/multiple_sclerosis_join_links.json \
        --quotes $D/marks.tsv --out ${D}-opus --checker-model opus
    uv run python scripts/evidence/link_evidence.py review --links data/evidence/multiple_sclerosis_join_links.json \
        --out $D --recheck ${D}-opus --rejected $D/rejected.tsv \
        --lean BioLean/Lib/Diseases/MultipleSclerosis/JoinStatements.lean
    uv run python scripts/diseases/render_joins.py data/evidence/multiple_sclerosis_join_links.json \
        BioLean/Lib/Diseases/MultipleSclerosis/JoinStatements.lean BioLean/Lib/Diseases/MultipleSclerosis/Joins.lean
    scripts/dev/lake.sh build BioLean.Lib.Diseases.MultipleSclerosis.Joins
    uv run python scripts/coverage/g3.py --disease multiple_sclerosis

## G3.15p-gaucher-next: Gaucher disease, the short placed symptom links searched

**Gaucher disease symptoms stay at 12 of 147 (8.2 percent), still its lowest share.** The ordinary search on the
placed links found one new Opus-sound quote, and it fails D5. Gene 1 of 1, treatments 4 of 5 and steps 16 of 21 as
before.

**Search (2026-12-18), Europe PMC up, full text from NCBI efetch (`--full-text pmc`).** The 16 short HPO-import
links (G3.15p's 21 less spasticity, already at the bar, and the four grouping terms: abnormality of the eye, of the
skeletal system, of movement, abnormal bone structure). Opus queries and extraction, 12 papers a link beyond seeds,
`--keep-earlier`, Haiku checker, then an Opus recheck of every quote, then `review --recheck`. Cost $4.74 search,
$0.31 recheck of the new quotes.

| | links | papers read | quotes (new) | Haiku sound | Opus sound (new) | kept after D5 |
|---|---|---|---|---|---|---|
| Gaucher disease, placed links | 16 | 12 to 18 each | 17 (10) | 1 | 2 (1) | 0 |

The 7 older quotes are G3.15p's, kept by `--keep-earlier`; the older Opus-sound one is G3.15p's hepatosplenomegaly
quote, already turned down under D5.

- **Opus-sound, turned down by hand (1), D5** (`symptoms-rejected.tsv`): bone remodeling imbalance -> increased
  susceptibility to fractures, on "mineralization defects caused by abnormal bone remodeling ... osteopenia, leading to
  bone pain and weakening. This can result in ... pathological fractures" (PMID 42990837, a type 1 case report, background citing Hughes et al. 2019). It names
  pathologic fracture, the HPO child of the checklist term, and bone "weakening", which is not an HPO synonym of
  increased susceptibility to fractures. Pathologic fracture is not on Gaucher's 147-symptom checklist, so nothing is
  lost there. If Dan reads "weakening" as bone fragility (an exact synonym), this link joins (13 of 147, 8.8 percent).
- **Haiku's one sound call** (hypersplenism, 43195554: "the enlarged spleen, infiltrated by Gaucher cells, retains
  ... platelets") was turned down by Opus: it explains how hypersplenism lowers platelets, not what causes it.
- **No quote at all on 9 links** (12 to 14 papers each): microcephaly (3 links), cerebral atrophy (2 of 3),
  esotropia, bilateral tonic-clonic seizure, generalized myoclonic seizure, decreased body weight.
- **Quotes, none sound (6 links):** supranuclear gaze palsy (3: the sign listed as GD3's "major neurological
  manifestation" or as "evidence of brainstem dysfunction"; a gaze-palsy series says "due to lesions", not neuronal
  loss), hypertonia (Niemann-Pick A, "reflecting" neuronal dysfunction), hepatosplenomegaly (2 new: listed after
  infiltration or after macrophage storage, without a cause), hypersplenism ("associated" with
  splenomegaly, "due to hepatosplenomegaly"), alpha-synuclein -> cerebral atrophy (PM2.5 in mice, no GBA1),
  immunoglobulin (1 new: "in the setting of lipid antigenic stimulation, polyclonal activation of B cells and polyclonal
  gammopathy occur", side by side, 36054609).
- **The pattern holds.** Gaucher's papers list its CNS and visceral signs as features of a type, not as caused by a
  step. More papers will not change that; G3.15p predicted few joins and got none.
- **Tool caution.** `link_evidence.py check --ids` rewrites the whole `--out` folder with only the named links, so
  the earlier Opus verdicts of the other links (spasticity, ichthyosis) dropped out of `symptoms-opus/marks.tsv`.
  Running `check` again without `--ids` restores them from the cache. G3.15ad's rerun recipe has the same `--ids`.

Rerun (cached):

    D=data/evidence/gaucher_disease
    IDS=<the 16 link ids above>
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/gaucher_disease_symptom_links.json \
        --ids $IDS --out $D/symptoms --lean BioLean/Lib/Diseases/GaucherDisease/SymptomStatements.lean \
        --searcher-model opus --extractor-model opus --checker-model haiku --rejected $D/symptoms-rejected.tsv \
        --max-papers 12 --keep-earlier --full-text pmc --link-workers 3 --workers 2
    cp $D/symptoms/marks.tsv $D/symptoms-opus/all-quotes.tsv
    uv run python scripts/evidence/link_evidence.py check --links data/evidence/gaucher_disease_symptom_links.json \
        --quotes $D/symptoms-opus/all-quotes.tsv --out $D/symptoms-opus --checker-model opus --workers 4   # no --ids
    uv run python scripts/evidence/link_evidence.py review --links data/evidence/gaucher_disease_symptom_links.json \
        --out $D/symptoms --recheck $D/symptoms-opus --rejected $D/symptoms-rejected.tsv \
        --lean BioLean/Lib/Diseases/GaucherDisease/SymptomStatements.lean
    uv run python scripts/diseases/skeleton_chains.py data/evidence/gaucher_disease_links.json \
        BioLean/Lib/Diseases/GaucherDisease/Statements.lean BioLean/Lib/Diseases/GaucherDisease/Chains.lean \
        data/evidence/gaucher_disease_symptom_links.json BioLean/Lib/Diseases/GaucherDisease/SymptomStatements.lean

## G3.15p-gaucher-next-a: Gaucher disease, a random 10 of the 110 unplaced symptoms

**Gaucher disease symptoms 12 to 17 of 147 (8.2 to 11.6 percent), still its lowest share.** Gingival bleeding,
decreased total leukocyte count and raised circulating angiotensin-converting enzyme join by hand placements and a
search; decreased beta-glucocerebrosidase level and raised circulating glucosylsphingosine join by mapping rows to
skeleton steps. Gene 1 of 1, treatments 4 of 5 and steps 16 of 21 as before.

**Step out (TODO rule 4).** HPO's is_a and anatomy placements were already imported (`symptom_placement.py`, G3.15c);
they place none of the 110. MONDO carries no symptom mechanism. DisMech gives the skeleton, and two of the 110 are
skeleton steps themselves: decreased beta-glucocerebrosidase level (HP:0003656) is step 2, Glucocerebrosidase
Deficiency, and raised circulating glucosylsphingosine (HP:6001185) is step 9, Glucosylsphingosine Accumulation,
measured in plasma. Both steps are reached by sound links, so a mapping row joins each, as Fabry's HP:0034864
(`data/diseases/mappings/gaucher_disease.tsv`, `g3.step_symptom_reached`). The second is a judgement: the step does not
say where the lipid accumulates.

**Sample.** 10 of the 110 drawn at random (Python `random.seed(20261218)`). For each, a person wrote 1 to 5 Europe PMC
proximity queries restricted to Gaucher (`"leukopenia hypersplenism"~8` and the like, the G3.21a-d-g method), read the
abstract and PMC full text (NCBI efetch) of up to 40 hits, and kept sentences that name the symptom, a Gaucher
mechanism (a step or a joined symptom) and a causal word.

| symptom (HPO) | hits | papers with a kept sentence | reachable? |
|---|---|---|---|
| decreased total leukocyte count (HP:0001882) | 44 | 12 | yes: marrow infiltration, hypersplenism, cytokines |
| open mouth (HP:0000194) | 25 | 0 | no (a perinatal-lethal dysmorphic sign) |
| raised circulating ACE (HP:6000213) | 16 | 5 | yes: Gaucher cells make the enzyme |
| abnormal pattern of respiration (HP:0002793) | 28 | 3 | no (sentences are on other storage diseases) |
| gait disturbance (HP:0001288) | 71 | 2 | no (other diseases) |
| encephalopathy (HP:0001298) | 45 | 5 | no (other diseases) |
| gingival bleeding (HP:0000225) | 55 | 2 | yes: off thrombocytopenia, a joined symptom |
| double aortic arch (HP:0011590) | 13 | 0 | no |
| dystonia (HP:0001332) | 59 | 4 | no (disease-level only: "lysosomal storage disorders ... cause ... dystonia") |
| pulmonary hypoplasia (HP:0002089) | 43 | 2 | no (other causes of hydrops) |

3 of 10 looked reachable, above the task's bar of 2, so they were placed and searched.

**Placements** (`symptom_placement.HAND`, seeds in `HAND_SEEDS`): leukopenia under Bone Marrow Infiltration, Splenic
Sequestration and Macrophage Inflammatory Mediator Release; raised ACE under Gaucher Cell Formation; gingival bleeding
under Thrombocytopenia (a symptom-to-symptom link, chained by `viaPhenotype`, as G3.10e).

**Search.** Opus queries and extraction, Haiku checker, 12 papers a link, `--keep-earlier`, PMC full text from NCBI
(`--full-text pmc`; Europe PMC full text returned 503); then an Opus recheck of every quote (`check` without `--ids`,
so no earlier verdict dropped; none changed); a lead read; `review`; `skeleton_chains.py` (39 derivations). Cost $1.10
search, $0.98 recheck.

| link | quotes | Haiku sound | Opus sound | papers kept |
|---|---|---|---|---|
| Thrombocytopenia -> gingival bleeding | 3 | 2 | 2 | 2: 41226098, 27182231 |
| Bone Marrow Infiltration -> leukopenia | 3 | 1 | 3 | 2: 42291732, 28218669 (32293205 turned down) |
| Splenic Sequestration -> leukopenia | 3 | 1 | 3 | 3: 28218669, 32293205, 42558364 |
| Macrophage Inflammatory Mediator Release -> leukopenia | 2 | 1 | 1 | 1: 26345314 |
| Gaucher Cell Formation -> raised circulating ACE | 4 | 0 | 3 | 2: 6251722, 29478818 |

- **Gingival bleeding.** 41226098 (a review's Gaucher paragraph: "Nosebleeds, gingival bleeding ... are a consequence
  of thrombocytopenia") and 27182231 (Gaucher in Iraqi children: "gum bleeding due to decreased platelets").
- **Leukopenia.** 42291732: "The infiltration of Gaucher cells in the bone marrow ... leading to impaired
  hematopoiesis and clinically manifesting as anemia, thrombocytopenia, and leukopenia". 26345314: Gaucher cells
  "enhance production of inflammatory cytokines, which cause ... leukopenia". The splenic links rest on general
  sentences (sarcoidosis 32293205, Wiskott-Aldrich 42558364) and 28218669's "these cytopenias are attributed to
  splenic sequestration and bone marrow infiltration", which Haiku turned down and Opus kept.
- **Raised ACE.** 29478818: "the dramatically increased levels of ACE originate from activated splenic and/or hepatic
  macrophages (Gaucher cells)"; 6251722 (1980) is hedged ("may be responsible"). Haiku turned all down; Opus kept 3.
  188566 names the genetic defect, not Gaucher cells, as the cause (Opus unsound).
- **Turned down by hand (1):** 32293205 on Bone Marrow Infiltration -> leukopenia: granulomatous marrow infiltration in
  sarcoidosis, not infiltration by Gaucher cells (`symptoms-rejected.tsv`).
- **Cautions.** No person has checked the marks. Haiku alone would have joined gingival bleeding and leukopenia but
  not ACE (rule 5: Haiku is not enough here). Earlier tasks searched placed CNS and visceral signs and found papers
  that list them; the blood counts, bleeding signs and biomarkers sampled here have stated mechanisms.

**Ceiling.** 3 of a random 10 joined, so roughly 30 of the 110 may be reachable. The likeliest, by the same shapes:
bleeding signs off thrombocytopenia (epistaxis, petechiae, purpura, bruising susceptibility), pancytopenia off marrow
infiltration and sequestration, biomarkers made by Gaucher cells (CCL18, ferritin), and bone signs off the bone steps
(osteoporosis, osteolysis, recurrent fractures). The dysmorphic, fetal and many CNS signs look out of reach.

Rerun (cached):

    uv run python scripts/diseases/symptom_placement.py links gaucher_disease
    D=data/evidence/gaucher_disease; L=data/evidence/gaucher_disease_symptom_links.json
    NEW=thrombocytopenia__gingivalBleeding,boneMarrowInfiltration__decreasedTotalLeukocyteCount,\
    splenicSequestration__decreasedTotalLeukocyteCount,macrophageInflammatoryMediatorRelease__decreasedTotalLeukocyteCount,\
    gaucherCellFormation__elevatedCirculatingAngiotensinConvertingEnzymeConcentration
    uv run python scripts/evidence/link_evidence.py run --links $L --ids $NEW --out $D/symptoms \
        --lean BioLean/Lib/Diseases/GaucherDisease/SymptomStatements.lean --searcher-model opus --extractor-model opus \
        --checker-model haiku --rejected $D/symptoms-rejected.tsv --max-papers 12 --link-workers 3 --workers 2 \
        --full-text pmc --keep-earlier
    cp $D/symptoms/marks.tsv $D/symptoms-opus/all-quotes.tsv
    uv run python scripts/evidence/link_evidence.py check --links $L --quotes $D/symptoms-opus/all-quotes.tsv \
        --out $D/symptoms-opus --checker-model opus --workers 4 --full-text pmc   # no --ids
    uv run python scripts/evidence/link_evidence.py review --links $L --out $D/symptoms --recheck $D/symptoms-opus \
        --rejected $D/symptoms-rejected.tsv --lean BioLean/Lib/Diseases/GaucherDisease/SymptomStatements.lean
    uv run python scripts/diseases/skeleton_chains.py data/evidence/gaucher_disease_links.json \
        BioLean/Lib/Diseases/GaucherDisease/Statements.lean BioLean/Lib/Diseases/GaucherDisease/Chains.lean \
        $L BioLean/Lib/Diseases/GaucherDisease/SymptomStatements.lean

## G3.15p-gaucher-next-b: Gaucher disease, the likely-reachable unplaced symptoms

**Gaucher disease symptoms 17 to 26 of 147 (11.6 to 17.7 percent), still its lowest share.** The nine symptoms
G3.15p-gaucher-next-a predicted were reachable were placed by hand and searched; nine joined: epistaxis, petechiae and
bruising susceptibility off thrombocytopenia; pancytopenia off marrow infiltration and splenic sequestration; raised
CCL18 and raised ferritin off Gaucher cell formation; osteoporosis, osteolysis and increased susceptibility to
fractures off the bone-remodelling step. Gene 1 of 1, treatments 4 of 5 and steps 16 of 21 as before.

**Step out (TODO rule 4).** No import places any of these (HPO's is_a reaches only the two bone terms it already had;
MONDO and DisMech add nothing), so each is a hand placement under a step or a joined symptom, the shapes that worked in
-a. Thrombocytopenia is itself a joined symptom, so the bleeding signs chain through it by `viaPhenotype`, as -a's
gingival bleeding and G3.10e's neutropenia do.

**Placements** (`symptom_placement.HAND`, seeds in `HAND_SEEDS`): epistaxis, petechiae, purpura, bruising
susceptibility under Thrombocytopenia; pancytopenia under both Bone Marrow Infiltration and Splenic Sequestration;
raised CCL18 and raised ferritin under Gaucher Cell Formation; osteoporosis, osteolysis and recurrent fractures under
Bone Remodeling Imbalance. Increased susceptibility to fractures (HP:0002659) and abnormal bone structure (HP:0003330)
already had an is_a link to Bone Remodeling Imbalance from -a; the first was searched for free here and joins.

**Search.** Same recipe as -a: Opus queries and extraction, Haiku checker, 12 papers a link, `--keep-earlier`, PMC full
text from NCBI; then an Opus recheck of every quote (`check` without `--ids`); `review`; `skeleton_chains.py` (58
derivations). Cost $2.98 search, $1.99 recheck, ~$4.97 total. Gaucher is a small disease, so a link needs 1 sound
paper (G3's bar).

| link | Haiku sound | Opus sound | papers kept |
|---|---|---|---|
| Thrombocytopenia -> epistaxis | 5 | 4 | 4: 38274703, 29696051, 17655728, 42195297 |
| Thrombocytopenia -> petechiae | 2 | 2 | 2: 30058864, 37628828 |
| Thrombocytopenia -> bruising susceptibility | 2 | 3 | 3: 30201003, 37626429, 25345088 |
| Bone Marrow Infiltration -> pancytopenia | 2 | 3 | 3: 39525705, 29396296, 39358794 |
| Splenic Sequestration -> pancytopenia | 3 | 3 | 3: 42290801, 39525705, 29396296 |
| Gaucher Cell Formation -> raised CCL18 | 2 | 3 | 3: 28218669, 30586924, 28427477 |
| Gaucher Cell Formation -> raised ferritin | 2 | 1 | 1: 29305416 |
| Bone Remodeling Imbalance -> osteoporosis | 2 | 3 | 3: 31233632, 40671914, 42458565 |
| Bone Remodeling Imbalance -> osteolysis | 1 | 1 | 1: 42805952 |
| Bone Remodeling Imbalance -> increased susceptibility to fractures | 0 | 1 | 1: 21935720 |
| Thrombocytopenia -> purpura | 0 | 0 | none joins |
| Bone Remodeling Imbalance -> recurrent fractures | 0 | 0 | none joins |

- **Bleeding signs.** All GD-specific and causal: 38274703 "epistaxis at presentation which is attributed to
  thrombocytopenia"; 30058864 petechiae "secondary to thrombocytopenia"; 30201003 "thrombocytopenia leading to easy
  bruising and bleeding episodes". The bleeding chains through the already-joined Thrombocytopenia node.
- **Pancytopenia.** 39525705: "pancytopenia could be due to splenic sequestration or bone marrow infiltration by
  Gaucher cells, leading to bone marrow failure" — one sentence for both placements. 29396296, 39358794, 42290801
  repeat the two mechanisms.
- **Biomarkers.** CCL18: 28218669 "Gaucher cells produce CCL18 and it is found at high levels in plasma"; 30586924
  "massively produced and secreted by Gaucher cells, resulting in twenty to forty-fold elevated plasma levels".
  Ferritin: 29305416 "the involvement of Gaucher cells in abnormal iron sequestration, which may explain the mechanism
  of hyperferritinemia in GD" (one sound paper; the bar is 1).
- **Bone signs.** Osteoporosis is the strongest: 31233632 (GD-specific) "modeling and remodeling abnormalities of
  bones, resulting in ... loss of bone mineral (osteopenia/osteoporosis)". Increased susceptibility to fractures:
  21935720 (GD) "abnormal bone remodeling resulting in ... an increased frequency of fractures". Osteolysis rests on
  one **general** sentence, 42805952: osteoclast/osteoblast imbalance "leading to increased bone resorption" ("increased
  bone resorption" is an exact HPO synonym of osteolysis); it names other diseases, not Gaucher, so it is the weakest
  join here, kept under the meaning's "in this disease or in general" clause.
- **Did not join (2):** **purpura** — its one quote (24991422) is general thrombocytopenia management, not Gaucher, and
  Opus turned it down. **recurrent fractures** (HP:0002757, synonym "frequent fractures") — no quote extracted; Gaucher
  papers say "pathological" or "fragility" fractures, which map to increased susceptibility to fractures, not to this
  term (D5). The task listed recurrent fractures; increased susceptibility to fractures joined in its place.
- **Cautions.** No person has checked the marks. Opus rescued increased susceptibility to fractures (Haiku 0) and
  strengthened bruising, pancytopenia, CCL18 and osteoporosis, confirming -a's finding that Haiku alone is not enough
  here. The osteolysis join is weak (a general sentence).

**Ceiling.** -a predicted ~30 of 147 reachable; this task took 9 of its 10 predictions (plus one free is_a term), so
26 of 147 are now placed. The remaining unplaced are mostly dysmorphic, fetal, ocular and CNS signs that -a judged out
of reach.

Rerun (cached): as -a's recipe, with
`NEW=thrombocytopenia__epistaxis,thrombocytopenia__petechiae,thrombocytopenia__purpura,thrombocytopenia__bruisingSusceptibility,boneMarrowInfiltration__pancytopenia,splenicSequestration__pancytopenia,gaucherCellFormation__elevatedCirculatingCCL18Concentration,gaucherCellFormation__increasedCirculatingFerritinConcentration,boneRemodelingImbalance__osteoporosis,boneRemodelingImbalance__osteolysis,boneRemodelingImbalance__recurrentFractures,boneRemodelingImbalance__increasedSusceptibilityToFractures`.

## G3.15p-gaucher-next-h and G3.23-c: Gaucher disease, fever through a Bone Crisis node, and the neuronal shortlist

**Gaucher disease symptoms 35 to 38 of 147 (23.8 to 25.9 percent), still its lowest share.** Fever joins through a new
Bone Crisis node under Bone Infarction; depression and spastic paraparesis join off Neuronal Dysfunction and Loss;
trismus does not. Gene 1 of 1, treatments 4 of 5 and steps 17 of 21 as before. 75 chains (67).

**Step out (TODO rule 4).** HPO has no bone-crisis term (its nearest, bone pain and avascular necrosis, are the
neighbours the -f quotes failed on), so the node is a local `HAND_NODE`, `BIOLEAN:gaucher_disease.bone_crisis`, "Bone
crisis" (synonyms: bone crises, acute bone crisis, painful bone crisis, Gaucher crisis), as G3.15ah-d's Rett
dopaminergic deficit. Off the checklist, it counts as neither symptom nor step. Bone Infarction -> fever stays, with
its -f marks. For G3.23-c, no import places trismus, spastic paraparesis or depression (anatomy only says nervous
system or mandible); the proposer's top-3 step was taken for each, by hand.

**Route.** Sentence search (the G3.15ag recipe, by a throwaway script; G3.28's `sentence_search.py` landed on main after the run): Europe PMC, open access, PMC full text
from NCBI `efetch`, sentences naming both ends. "bone crisis" with fever (68 papers, 16 sentences), "bone crisis" with
an infarct, osteonecrosis or ischaemia term (176 papers, 132 sentences), Gaucher with trismus or opisthotonus,
spastic paraparesis with Gaucher or GBA, and depression with GBA or neurodegeneration. The agent read the sentences and
put 3 to 8 per link in `HAND_SEEDS`. Then seeds only (`--max-papers 0`): Opus extraction, Haiku checker, PMC full text,
`--keep-earlier`; an Opus recheck of every quote of the symptom links file (no earlier verdict moved), `review`,
`skeleton_chains.py`. Cost $1.44 extraction and Haiku, $0.63 Opus recheck of the 24 new quotes (the file's summary
reads $3.09, cumulative since -a).

| link | quotes | Haiku sound | Opus sound | papers kept |
|---|---|---|---|---|
| Bone Infarction -> bone crisis | 6 | 5 | 6 | 6: 41146229, 25995815, 34527914, 39525705, 20696071, 34649574 |
| bone crisis -> fever | 10 | 0 | 1 | 1: 42119458 |
| Neuronal Dysfunction and Loss -> depression | 6 | 1 | 3 | 3: 42227981, 41511326, 41958677 |
| Neuronal Dysfunction and Loss -> spastic paraparesis | 1 | 1 | 1 | 1: 24999486 |
| Neuronal Dysfunction and Loss -> trismus | 1 | 0 | 0 | none |
| alpha-synuclein proteostasis -> depression | 0 | | | none |

- **Infarct to crisis.** Gaucher sentences: "Painful bone crises result from episodes of bone infarction" (25995815);
  "Bone crisis ... is the consequence of limited bone infarctions" (34527914; the sentence -e's paragraph picker
  missed, sent here because the target is "bone crisis", not "bone pain"); "Osteonecrosis caused ... classical acute
  bone crisis in 30 cases" (34649574, a cohort).
- **Crisis to fever.** 42119458 (a review of recurrent unexplained fever): bone crises "represent one of the main causes
  of fever in type 1 Gaucher disease". The other nine Gaucher sentences say crises are "associated with",
  "accompanied by" or defined by fever, and fall on the causal bar, as the TODO expected. **Hand fix:** Opus's first
  extraction of 42119458 spanned two sentences with a citation marker between them ("changes.66 These"), dropped the
  marker and failed the word-for-word match. The lead put the marker back in the quote in `marks.tsv`; `check` matched
  it again against the PMC text before Opus read it.
- **Depression.** All three are Parkinson's sentences, admitted by "in general": "depressive-like symptoms ... can be
  attributed to neurodegenerative changes" in monoaminergic nuclei (42227981); "depression in PD arises from
  degeneration of the mesocortical and mesolimbic dopaminergic neurons" (41511326, introduced by "It has been
  hypothesized"); a PANoptosome "cause[s] neuronal damage, thereby inducing depression-like behaviors" (41958677, mice).
  Hedged or animal: a person may turn two of three down; one is enough at the small-disease bar.
- **Spastic paraparesis.** One general mouse sentence: Zfyve26-null (SPG15) mice "develop late-onset spastic
  paraparesis ... resulting from axonal degeneration and progressive loss of both cortical upper motor neurons"
  (24999486). No Gaucher sentence links the two.
- **Trismus.** Gaucher type 2 sentences list trismus among the "manifestations" of "brainstem dysfunction" or among
  "pyramidal signs"; Opus read them as description, not cause. Opisthotonus has the same list sentences only.
- **Cautions.** No person has checked the marks. Fever rests on one sentence of one review; depression and spastic
  paraparesis on Parkinson's and mouse sentences, none about Gaucher disease. `paper_versions.py --check`: clean.

Rerun (cached):

    IDS=boneInfarction__boneCrisis,boneCrisis__fever,neuronalDysfunctionAndLoss__trismus,\
neuronalDysfunctionAndLoss__depression,gba1AssociatedAlphaSynucleinProteostasis__depression,\
neuronalDysfunctionAndLoss__spasticParaparesis
    uv run python scripts/diseases/symptom_placement.py links gaucher_disease --ids $IDS
    D=data/evidence/gaucher_disease; L=data/evidence/gaucher_disease_symptom_links.json
    uv run python scripts/evidence/link_evidence.py run --links $L --ids $IDS --out $D/symptoms \
        --lean BioLean/Lib/Diseases/GaucherDisease/SymptomStatements.lean --searcher-model opus --extractor-model opus \
        --checker-model haiku --rejected $D/symptoms-rejected.tsv --max-papers 0 --link-workers 2 --workers 2 \
        --full-text pmc --keep-earlier
    # `run` rewrites boneCrisis__fever-05 from the extractor cache without the citation marker: put ".66 These"
    # back in its quote in $D/symptoms/marks.tsv before -f's `cp` and `check` (no --ids), or fever drops (38 -> 37).
    # Then `review`, -e's `skeleton_chains.py` and `g3.py --disease gaucher_disease`.

## G3.15p-gaucher-next-f: Gaucher disease, fever off Bone Infarction (no join)

**Gaucher disease symptoms stay 35 of 147 (23.8 percent), still its lowest share.** The hand link Bone Infarction ->
fever (HP:0001945), 0 sound in -c, was searched again on six seeds from a full-text sentence search over any disease.
Opus kept two quotes; both name a narrower HPO child of fever ("persistent fever", "low-grade fever"), so D5 turns them
down, as G3.15p-gaucher-next turned down "pathological fractures" for increased susceptibility to fractures. Gene 1 of
1, treatments 4 of 5 and steps 17 of 21 as before. 67 chains, as before.

**Step out (TODO rule 4).** Nothing to import: HPO, MONDO and Monarch give the placement (fever is on Gaucher's HPO
list) but no causal sentence, and the gap was the quote. HPO does give the synonyms: avascular necrosis (HP:0010885)
lists "Bone infarction" and "Osteonecrosis" as exact synonyms, so the link's `meaning` now says "bone infarction (or:
avascular necrosis, osteonecrosis; HPO exact synonyms)", written by hand in `gaucher_disease_symptom_links.json` (kept
by `links` on rerun). Only this link's meaning changed; the other Bone Infarction links were not rerun.

**Route.** (G3.28: now one command, `scripts/evidence/sentence_search.py`; see "G3.28" at the end.) G3.15ag's sentence search: Europe PMC (bone infarct, osteonecrosis, avascular necrosis or bone crisis, and
fever, pyrexia or febrile, open access with full text, top 500; bone crisis or pseudo-osteomyelitis and fever, top 300),
539 papers with a PMC id, each full text fetched by NCBI PMC `efetch`, keeping sentences that name both an infarct,
necrosis or bone-crisis term and a fever term (79 sentences in 64 papers; most are adverse-event lists, case histories
or "fever argues for osteomyelitis" differentials). The agent read them and added the 5 closest to a causal statement
to `HAND_SEEDS["gaucher_disease"]["boneInfarction__fever"]` in `symptom_placement.py`, spliced into the link's
`seed_pmids` by hand (a full `links` rerun also changes five other links' cached seeds and this link's own cached list,
drift from -e's new quotes, as in G3.21a-d-i-g). Then -d's recipe with `--max-papers 0` (seeds only): Opus extraction,
Haiku checker, PMC full text, `--keep-earlier`; an Opus recheck of every quote of the symptom links file (`check`
without `--ids`; no other verdict moved), the lead's D5 read (two rows in `symptoms-rejected.tsv`), `review`,
`skeleton_chains.py`. Cost $0.42 extraction and Haiku, $0.16 Opus recheck of the six fever quotes (the file's summary
reads $2.46, cumulative over every symptom quote since -a).

| pmid | kind | disease | quote | Haiku | Opus | D5 |
|---|---|---|---|---|---|---|
| 26623213 | review (sickle cell musculoskeletal) | general | "The acute attack of bone infarction could present as persistent fever, swelling, bone tenderness, leucocytosis, and septicaemia." | no | sound | no: persistent fever (HP:0033399) |
| 39113817 | case (multiple bone infarctions) | general | "Typical clinical features of bone infarction are severe pain, mild localized erythema and warmth, and sometimes low-grade fever and leukocytosis" | no | sound | no: low-grade fever (HP:0011134) |
| 42159762 | review (Gaucher, hematologist's view) | Gaucher | "osteonecrotic lesions can precipitate acute bone crises, occasionally accompanied by fever and leukocytosis" | no | no: fever goes with the crisis | |
| 21490766 | review (sickle cell imaging) | general | "pain, fever, and raised inflammatory markers can also be seen in infarction" | no | no: co-occurrence; "infarction" only | |
| 41146229, 43175178 | earlier (-c) | | side-by-side lists | no | no | |
| 42119458, 41002771 | review (fever of unknown origin; sickle cell fat embolism) | | no quote extracted | | | |

- **Why the two Opus keeps fall.** Opus read "low-grade fever is still fever", which is HPO's is_a true path; D5
  asks for the symptom itself or an exact synonym, not a narrower sign. Both are also presentation sentences ("could
  present as", "typical clinical features"), and 26623213's list ends in septicaemia, so it reads as the osteomyelitis
  mimic list rather than what an infarct produces. The Carbon review raised both points; the lead agreed.
- **The Gaucher sentences name bone crises, not infarcts.** The best Gaucher sentences (42119458: crises "represent
  one of the main causes of fever in type 1 Gaucher disease"; 31233632, 39841233: crises "often associated with fever")
  make fever a feature of the bone crisis, a clinical event the skeleton has no step for. A Bone Crisis node between
  Bone Infarction and fever and bone pain would fit those sentences better; not added (TODO, G3.15p-gaucher-next-h).
- **Ceiling.** Bone Infarction -> fever looks unreachable under D5 by sentence search: across 539 full texts, no
  sentence says an infarct or osteonecrosis causes plain fever.

Rerun (cached):

    D=data/evidence/gaucher_disease; L=data/evidence/gaucher_disease_symptom_links.json
    uv run python scripts/evidence/link_evidence.py run --links $L --ids boneInfarction__fever --out $D/symptoms \
        --lean BioLean/Lib/Diseases/GaucherDisease/SymptomStatements.lean --searcher-model opus --extractor-model opus \
        --checker-model haiku --rejected $D/symptoms-rejected.tsv --max-papers 0 --link-workers 1 --workers 2 \
        --full-text pmc --keep-earlier
    cp $D/symptoms/marks.tsv $D/symptoms-opus/all-quotes.tsv
    uv run python scripts/evidence/link_evidence.py check --links $L --quotes $D/symptoms-opus/all-quotes.tsv \
        --out $D/symptoms-opus --checker-model opus --workers 4 --full-text pmc   # no --ids
    uv run python scripts/evidence/link_evidence.py review --links $L --out $D/symptoms --recheck $D/symptoms-opus \
        --rejected $D/symptoms-rejected.tsv --lean BioLean/Lib/Diseases/GaucherDisease/SymptomStatements.lean
    # then -e's `skeleton_chains.py` and `g3.py --disease gaucher_disease`

## G3.15p-gaucher-next-e: Gaucher disease, bone pain off Bone Infarction

**Gaucher disease symptoms 34 to 35 of 147 (23.1 to 23.8 percent), still its lowest share.** The skeleton link Bone
Infarction -> bone pain (HP:0002653), 0 sound at 24 Gaucher papers in -c, joins on five papers found by a full-text
sentence search over any disease. Gene 1 of 1, treatments 4 of 5 and steps 17 of 21 as before. 67 chains (66).

**Step out (TODO rule 4).** Nothing to import: the link is DisMech's own (a skeleton link), and DisMech gives no quote
that a checker kept. The gap was the quote, so the route was a wider search, not a new placement.

**Route.** (G3.28: now one command, `scripts/evidence/sentence_search.py`; see "G3.28" at the end.) G3.15ag's sentence search: Europe PMC (osteonecrosis, avascular necrosis or bone infarct and "bone pain",
top 400; bone or medullary infarct and pain, top 300; open access with full text), 639 papers with a PMC id, each full
text fetched by NCBI PMC `efetch`, keeping sentences that name both an infarct or necrosis term and a bone-pain term
(134 sentences in 95 papers; many were adverse-event lists or side-by-side lists). The agent read them and added 6 to
`HAND_SEEDS["gaucher_disease"]` in `skeleton_links.py`, read with `--max-papers 0 --keep-earlier`: Opus extraction,
Haiku checker, then `check --checker-model opus` over every quote of the links file (no other verdict moved), the
agent's D5 read, `review`, `skeleton_chains.py`. Cost $0.29 extraction and Haiku, $0.13 Opus recheck.

| pmid | kind | disease | Haiku | Opus | kept |
|---|---|---|---|---|---|
| 38929247 | review (lung disease in lysosomal disorders) | Gaucher | sound | sound | yes |
| 40590912 | case (sickle cell beta-thalassemia) | general | sound | sound | yes |
| 40951170 | review (imaging bone infarct and osteomyelitis) | sickle cell | sound | sound | yes |
| 34805213 | review (sickle cell disease in India) | sickle cell | no | sound | yes |
| 37223189 | case (neurofibromatosis with hemoglobin SC disease) | sickle cell | no | sound | yes |
| 34527914 | review (Gaucher bone involvement) | Gaucher | no quote extracted | | no |

- **Kept:** "bone pain caused by infarction" among Gaucher's typical manifestations (38929247); "bone pain, which can be
  attributed to marrow expansion or bone infarcts" (40590912); "acute severe bone pain that could be a result of acute
  bone infarction" (40951170); "Avascular necrosis of the bone marrow results in ... bone pain crisis" (34805213); "Bone
  pain is usually attributed to vaso-occlusive crises and avascular necrosis" (37223189).
- **Not extracted:** 34527914, "Bone crisis, characterized as severe bone pains, is the consequence of limited bone
  infarctions", the best Gaucher sentence the search found; the paragraph picker did not send it to the extractor ("bone" is in both ends, so many paragraphs tie; TODO Bugs).
- **Cautions.** No person has checked the marks. Only one kept quote is about Gaucher disease (38929247, a list item);
  four are about sickle cell disease or a general differential, allowed by "in this disease or in general". Two read
  avascular necrosis as bone infarction (HPO's exact synonym), while the same Opus checker turned down 42159762 for
  naming osteonecrosis, not infarction: the synonym is not read the same way every time. If the three infarct-naming
  quotes stand, the link holds without the two.

Rerun (cached):

    uv run python scripts/diseases/skeleton_links.py gaucher_disease
    D=data/evidence/gaucher_disease; L=data/evidence/gaucher_disease_symptom_links.json
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/gaucher_disease_links.json \
        --ids boneInfarction__bonePain --out $D/links --rejected $D/rejected.tsv \
        --lean BioLean/Lib/Diseases/GaucherDisease/Statements.lean --searcher-model opus --extractor-model opus \
        --checker-model haiku --max-papers 0 --link-workers 1 --workers 2 --full-text pmc --keep-earlier
    uv run python scripts/evidence/link_evidence.py check --links data/evidence/gaucher_disease_links.json \
        --quotes $D/links/marks.tsv --out $D/opus --checker-model opus --workers 4 --full-text pmc
    uv run python scripts/evidence/link_evidence.py review --links data/evidence/gaucher_disease_links.json \
        --out $D/links --recheck $D/opus --rejected $D/rejected.tsv \
        --lean BioLean/Lib/Diseases/GaucherDisease/Statements.lean
    uv run python scripts/diseases/skeleton_chains.py data/evidence/gaucher_disease_links.json \
        BioLean/Lib/Diseases/GaucherDisease/Statements.lean BioLean/Lib/Diseases/GaucherDisease/Chains.lean \
        $L BioLean/Lib/Diseases/GaucherDisease/SymptomStatements.lean
    uv run python scripts/coverage/g3.py --disease gaucher_disease

## G3.15p-gaucher-next-d: Gaucher disease, a sound link out of Bone Infarction

**Gaucher disease symptoms 31 to 34 of 147 (21.1 to 23.1 percent), still its lowest share; steps 16 to 17 of 21.**
Two sequelae of bone infarcts were placed by hand under step 19, Bone Infarction, and both joined: arthralgia
(HP:0002829) and increased bone mineral density (HP:0011001). With sound links now leaving the step, the avascular
necrosis mapping row counts too (HPO gives "Bone infarction" as its exact synonym; the step is reached from Gaucher cell
formation, 41035386), and Bone Infarction joins the steps. Gene 1 of 1 and treatments 4 of 5 as before. 66 chains (64).

**Step out (TODO rule 4).** No import places either term (arthralgia has no is_a or anatomy step; increased bone
mineral density has anatomy "bone element" but no step there), so both are `HAND` entries. Osteoarthritis (HP:0002758)
fits infarcts better ("osteoarthritis secondary to osteonecrosis", 41146229), but HPO marks it occasional in Gaucher, so
it is off the 147 and cannot be placed.

**Route.** (G3.28: now one command, `scripts/evidence/sentence_search.py`; see "G3.28" at the end.) G3.15ag's sentence search: Europe PMC (Gaucher and infarct, osteonecrosis or avascular necrosis, and a
joint term, top 300 with a PMC id; or a sclerosis or density term, top 250), each full text fetched by NCBI PMC
`efetch`, keeping sentences that name both ends; the agent read them and put 4 per link in `HAND_SEEDS`. HPO's exact
synonyms let a quote say "joint pain" (layperson synonym, added to the link's `meaning` by hand) and "osteosclerosis".
Then -c's recipe: Opus queries and extraction, Haiku checker, 12 papers a link, `--keep-earlier`, PMC full text; an
Opus recheck of every quote (`check` without `--ids`; no other verdict moved), `review`, `skeleton_chains.py`. Cost
$0.70 search, $2.35 recheck.

| link | quotes | Haiku sound | Opus sound | papers kept |
|---|---|---|---|---|
| Bone Infarction -> arthralgia | 2 | 2 | 2 | 2: 22919470, 39911682 |
| Bone Infarction -> increased bone mineral density | 1 | 0 | 1 | 1: 31233632 |

- **Arthralgia** rests on two **general** osteonecrosis sentences, not Gaucher ones: 22919470 (lupus review)
  "osteonecrosis may cause a sudden onset deep joint pain that initially is elicited by movement and later is present
  also at rest"; 39911682 (Cushing syndrome) avascular necrosis "can present with pain or point tenderness of the hip or
  other joints". Both read osteonecrosis as bone infarction, as HPO does.
- **Increased bone mineral density** rests on one Gaucher paper (31233632, a bone review with a case): "The increased
  density at L4 and L5 is therefore a result of osteosclerosis, consequent upon osteonecrosis". Haiku turned it down
  (osteonecrosis, not bone infarction; a density on one scan); Opus kept it. The same paper says small necrotic areas
  "undergo necrosis and sclerosis, giving rise to a step-change increase in BMD", not extracted.
- **Cautions.** No person has checked the marks. Arthralgia's quotes are about other diseases (allowed by "in this
  disease or in general"); bone mineral density rests on one paper that Haiku turned down. Both treat osteonecrosis as
  bone infarction. If either link falls, the avascular necrosis row still counts while the other holds.

Rerun (cached):

    uv run python scripts/diseases/symptom_placement.py links gaucher_disease
    D=data/evidence/gaucher_disease; L=data/evidence/gaucher_disease_symptom_links.json
    uv run python scripts/evidence/link_evidence.py run --links $L \
        --ids boneInfarction__arthralgia,boneInfarction__increasedBoneMineralDensity --out $D/symptoms \
        --lean BioLean/Lib/Diseases/GaucherDisease/SymptomStatements.lean --searcher-model opus --extractor-model opus \
        --checker-model haiku --rejected $D/symptoms-rejected.tsv --max-papers 12 --link-workers 2 --workers 2 \
        --full-text pmc --keep-earlier
    cp $D/symptoms/marks.tsv $D/symptoms-opus/all-quotes.tsv
    uv run python scripts/evidence/link_evidence.py check --links $L --quotes $D/symptoms-opus/all-quotes.tsv \
        --out $D/symptoms-opus --checker-model opus --workers 4 --full-text pmc   # no --ids
    # then -c's symptom `review` and `skeleton_chains.py` commands, and `g3.py --disease gaucher_disease`

## G3.15p-gaucher-next-c: Gaucher disease, the last reachable visceral and blood signs

**Gaucher disease symptoms 26 to 31 of 147 (17.7 to 21.1 percent), still its lowest share.** Ten more symptoms were
placed by hand and searched; five joined: hypersplenism and abdominal pain off splenomegaly, protuberant abdomen off
hepatomegaly, interstitial lung disease (HPO's abnormal pulmonary interstitial morphology) off visceral infiltration,
and fatigue off anemia. Gene 1 of 1, treatments 4 of 5 and steps 16 of 21 as before.

**Step out (TODO rule 4).** No import places any of these under a step that a sound quote could name (HPO's anatomy
puts hypersplenism under visceral infiltration, searched in G3.15p with no sound quote; its is_a puts raised
immunoglobulin under the B-cell step, the same). So each is a hand placement, mostly under an already-joined symptom
(splenomegaly, hepatomegaly, anemia), the `viaPhenotype` shape that took the bleeding signs in -b.

**Code.** `symptom_placement.py` used a term's `HAND` entry only when no import placed it. A term's own `HAND` entry
now adds to the import's steps (a `HAND_BRANCH` still places only what no import places), so hypersplenism and raised
immunoglobulin could take a second placement. Rerunning `links` for the six other diseases with `HAND` entries
adds or drops no link (only their seed lists drift with the cache, not committed). Fatigue and bone pain
are skeleton symptoms (DisMech names them), so they took hand links in `gaucher_disease_links.json` (G3.15m's shape):
a new `anemia__fatigue`, and `boneInfarction__bonePain` searched again wider (24 papers, `--search-anyway`).

**Search.** -b's recipe: Opus queries and extraction, Haiku checker, 12 papers a link (24 for the two skeleton links),
`--keep-earlier`, PMC full text (`--full-text pmc`; Europe PMC full text returned 503). Seeds are the top Europe PMC
hits of one proximity query a link (`HAND_SEEDS`; not read by a person). Then an Opus recheck of every quote in both
files (`check` without `--ids`), `review`, `skeleton_chains.py` (64 derivations). Cost $3.90 search, $2.40 recheck,
~$6.30 total. Gaucher is a small disease: a link needs 1 sound paper.

| link | quotes | Haiku sound | Opus sound | papers kept |
|---|---|---|---|---|
| Splenomegaly -> hypersplenism | 2 | 1 | 1 | 1: 40919116 |
| Splenomegaly -> abdominal pain | 1 | 1 | 1 | 1: 28218669 |
| Hepatomegaly -> protuberant abdomen | 2 | 1 | 2 | 1: 18038146 |
| Visceral Reticuloendothelial Infiltration -> interstitial lung disease | 1 | 1 | 1 | 1: 40567527 |
| Anemia -> fatigue | 4 | 0 | 1 | 1: 43005340 |
| Splenomegaly -> protuberant abdomen | 0 | 0 | 0 | none |
| Visceral Reticuloendothelial Infiltration -> raised AST | 0 | 0 | 0 | none |
| Visceral Reticuloendothelial Infiltration -> abnormality of coagulation | 0 | 0 | 0 | none |
| Macrophage Inflammatory Mediator Release -> raised immunoglobulin | 2 | 0 | 0 | none |
| Lysolipid-Reactive B-Cell Stimulation -> raised immunoglobulin (again) | 2 | 0 | 0 | none |
| Bone Infarction -> fever | 2 | 0 | 0 | none |
| Bone Infarction -> bone pain (again, 24 papers) | 6 | 0 | 0 | none |

- **Joined.** 40919116: "GD patients develop secondary hypersplenism due to hepatosplenomegaly". 28218669: splenomegaly
  "sometimes massive, with a spleen weighing up to several kilograms and causing abdominal pain or distension".
  18038146: "Protuberance of the abdomen and hernias caused by progressive hepatosplenomegaly are common" and
  "hepatomegaly and lax abdominal muscles leads to abdominal prominence". 40567527: "interstitial lung diseases ... is
  caused by Gaucher cells infiltrating the perivascular, peribronchial, septal regions, and alveolar air spaces".
  Fatigue rests on one **general** sentence (43005340, anaemia in pregnancy): "Anemia is also often characterized by
  clinical manifestations such as breathlessness and fatigue"; Haiku turned it down, Opus kept it under the "in this
  disease or in general" clause. It is the weakest join here.
- **Did not join (5 symptoms).** Raised AST and coagulation abnormality: no quote extracted (papers list them, never
  with a cause). Raised immunoglobulin: both quotes on each route are hedged ("It has been proposed ... may account
  for") or name an upstream agent (injected lipids acting through NKT cells). Fever and bone pain off bone infarction:
  papers put infarcts, pain and fever side by side ("may be associated with", "may present with"), never as cause.
- **Avascular necrosis is one step away.** HPO gives "Bone infarction" as an exact synonym of avascular necrosis
  (HP:0010885), and step 19 is Bone Infarction, reached by one sound link from Gaucher cell formation (41035386). A
  mapping row (as -a's for steps 2 and 9) does not count it yet: `step_symptom_reached` reads only chains that end at a
  symptom, and no sound link leaves step 19. The row was tried and removed; it joins as soon as any link out of Bone
  Infarction does.
- **Cautions.** No person has checked the marks. Each join rests on one paper. Opus rescued fatigue (Haiku 0) and
  strengthened protuberant abdomen; it agreed with Haiku elsewhere.

**Ceiling.** -a's random sample put the reachable share near 30 of 110 unplaced; -b and -c together placed and searched
21 and joined 14. What is left is mostly CNS, ocular, dysmorphic and fetal signs, plus a few with no stated mechanism
(raised AST, coagulation, gallstones, growth delay). The blood and visceral branch looks spent.

Rerun (cached):

    uv run python scripts/diseases/symptom_placement.py links gaucher_disease
    uv run python scripts/diseases/skeleton_links.py gaucher_disease
    D=data/evidence/gaucher_disease; L=data/evidence/gaucher_disease_symptom_links.json
    NEW=splenomegaly__hypersplenism,splenomegaly__protuberantAbdomen,hepatomegaly__protuberantAbdomen,\
    splenomegaly__abdominalPain,visceralReticuloendothelialInfiltration__elevatedCirculatingAspartateAminotransferaseConcentration,\
    visceralReticuloendothelialInfiltration__abnormalityOfCoagulation,\
    visceralReticuloendothelialInfiltration__abnormalPulmonaryInterstitialMorphology,\
    macrophageInflammatoryMediatorRelease__increasedCirculatingImmunoglobulinConcentration,\
    lysolipidReactiveBCellStimulation__increasedCirculatingImmunoglobulinConcentration,boneInfarction__fever
    uv run python scripts/evidence/link_evidence.py run --links $L --ids $NEW --out $D/symptoms \
        --lean BioLean/Lib/Diseases/GaucherDisease/SymptomStatements.lean --searcher-model opus --extractor-model opus \
        --checker-model haiku --rejected $D/symptoms-rejected.tsv --max-papers 12 --link-workers 3 --workers 2 \
        --full-text pmc --keep-earlier
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/gaucher_disease_links.json \
        --ids anemia__fatigue,boneInfarction__bonePain --out $D/links --rejected $D/rejected.tsv \
        --lean BioLean/Lib/Diseases/GaucherDisease/Statements.lean --searcher-model opus --extractor-model opus \
        --checker-model haiku --max-papers 24 --link-workers 2 --workers 2 --full-text pmc --keep-earlier --search-anyway
    cp $D/symptoms/marks.tsv $D/symptoms-opus/all-quotes.tsv
    uv run python scripts/evidence/link_evidence.py check --links $L --quotes $D/symptoms-opus/all-quotes.tsv \
        --out $D/symptoms-opus --checker-model opus --workers 4 --full-text pmc   # no --ids
    uv run python scripts/evidence/link_evidence.py check --links data/evidence/gaucher_disease_links.json \
        --quotes $D/links/marks.tsv --out $D/opus --checker-model opus --workers 4 --full-text pmc
    uv run python scripts/evidence/link_evidence.py review --links $L --out $D/symptoms --recheck $D/symptoms-opus \
        --rejected $D/symptoms-rejected.tsv --lean BioLean/Lib/Diseases/GaucherDisease/SymptomStatements.lean
    uv run python scripts/evidence/link_evidence.py review --links data/evidence/gaucher_disease_links.json \
        --out $D/links --recheck $D/opus --rejected $D/rejected.tsv \
        --lean BioLean/Lib/Diseases/GaucherDisease/Statements.lean
    uv run python scripts/diseases/skeleton_chains.py data/evidence/gaucher_disease_links.json \
        BioLean/Lib/Diseases/GaucherDisease/Statements.lean BioLean/Lib/Diseases/GaucherDisease/Chains.lean \
        $L BioLean/Lib/Diseases/GaucherDisease/SymptomStatements.lean

## G3.15k: alpha-mannosidosis, the unjoined symptoms (rule 4, then a random 10)

**Alpha-mannosidosis symptoms 18 to 20 of 92 (19.6 to 21.7 percent), still its lowest share.** Two enzyme-activity
symptoms join by mapping rows to step 1. A random 10 of the 72 still unjoined found no sentence that names an
alpha-mannosidosis mechanism, below the bar of 2, so nothing was placed and the ceiling is recorded. Gene 1 of 1,
treatment 1 of 1 and steps 5 of 5 as before.

**Step out (TODO rule 4).** HPO's is_a and anatomy placements were imported in G3.15p (`symptom_placement.py`); they
leave 22 of the 92 unplaced. MONDO carries no symptom mechanism. DisMech gives the skeleton, and two checklist
symptoms are its step 1, MAN2B1 lysosomal alpha-mannosidase deficiency (alpha-mannosidase activity, DECREASED),
measured in blood: decreased circulating alpha-mannosidase activity (HP:0034712) and reduced leukocyte
alpha-mannosidase activity (HP:4000190, the diagnostic assay). As Fabry's HP:0034864, a mapping row makes each one the
step (`data/diseases/mappings/alpha_mannosidosis.tsv`, new, registered in `lean_models.json`), and
`g3.step_symptom_reached` counts it once an effect link from the gene reaches the step. G3.15i put MAN2B1 on step 2
(glycoprotein catabolism, from GO), so nothing reached step 1. A second gene join, `G-MAN2B1-deficiency` (MAN2B1 lowers
the deficiency; `alpha_mannosidosis_join_links.json`), read its 2 seed papers and settled without a search: 3 quotes,
Haiku and Opus both sound on all 3, 2 papers (40774949: "caused by pathogenic sequence variants in MAN2B1, resulting in
loss of lysosomal alpha-mannosidase activity"; 42482083: "a genetic mutation in the MAN2B1 gene ... results in a
deficiency of lysosomal alpha-mannosidase"). A judgement: the step names the lysosomal enzyme, the two terms its
activity in blood or leukocytes, where it is measured. The parent grouping, abnormal circulating enzyme concentration
or activity (HP:0012379), was left unmapped; no quote names it.

**Sample.** 10 of the 72 unjoined drawn at random (Python `random.seed(20261218)`; 51 of them are on a skeleton or
placed link with no sound quote, 21 have no link). For each, 1 to 3 Europe PMC queries restricted to mannosidosis,
with a proximity query on storage or accumulation where it fit (`"storage hepatosplenomegaly"~8 AND (oligosaccharide
OR glycoprotein OR mannosidosis)` and the like); the abstract and PMC full text (NCBI efetch) of up to 40 hits read by
a script that kept sentences naming the symptom and a causal word, then read by the agent.

| symptom (HPO) | papers read | causal sentences | reachable? |
|---|---|---|---|
| myopathy (HP:0003198) | 40 | 52 | no (Pompe and other myopathies) |
| narrow palate (HP:0000189) | 40 | 7 | no (cleft palate in MAN2B2-CDG) |
| hyperreflexia (HP:0001347) | 40 | 1 | no |
| hepatosplenomegaly (HP:0001433) | 40 | 14 | only on other diseases: storage "leads to hepatosplenomegaly" in Gaucher (38928715), Niemann-Pick, fucosidosis (39796208) |
| coarse facial features (HP:0000280) | 40 | 7 | only on another disease: fucosidosis "leads to coarse facial features ... caused by the accumulation of substrates" (39796208) |
| growth delay (HP:0001510) | 40 | 16 | no (mucolipidosis II, LAL deficiency) |
| bowing of the long bones (HP:0006487) | 40 | 3 | no (rickets) |
| abnormal pyramidal sign (HP:0007256) | 40 | 11 | no (general white-matter sentence, 38248465, names spasticity, not a pyramidal sign) |
| myopia (HP:0000545) | 40 | 7 | no |
| strabismus (HP:0000486) | 40 | 10 | no (listed for cats with alpha-mannosidosis, 37761886, no cause) |

0 of 10 reached an alpha-mannosidosis sentence with a cause; 2 of 10 reached only sentences about another named storage
disease, the kind G3.15s and G3.15v question. Below the task's bar of 2, so nothing was placed or searched. Cost:
Europe PMC and NCBI only, plus $0.17 for the join link (Haiku check and Opus recheck of its 3 quotes).

**Ceiling.** Alpha-mannosidosis's papers list its signs without a cause (G3.15u found the same at 221 papers), so a
random unjoined symptom almost never has its own sentence (0 of 10 sampled; few of the 72, likely under 7). If Dan's D5 ruling (G3.15v)
accepts a general storage sentence that names another disease, about 2 in 10 more look reachable (hepatosplenomegaly,
coarse facial features, both already on skeleton links). Outside the sample, a targeted query found two
alpha-mannosidosis sentences for decreased circulating immunoglobulin (HP:0004313), unplaced: 36873087, "In patients
with AM, decreased alpha-mannosidase activity results in ... an impaired immune response with decreased serum IgG
levels", and 29725868, "the accumulation of mannose-rich oligosaccharides is considered the causative mechanism of
cellular dysfunction and hypogammaglobulinaemia in AM". It is the one clear next placement (Ready, G3.15k-a).
Vacuolated lymphocytes (HP:0001922) found only diagnostic sentences ("Because of the blood smear findings (vacuolated
lymphocytes) ... a lysosomal storage disease was suspected").

Rerun (cached):

    S=alpha_mannosidosis; M=AlphaMannosidosis; L=data/evidence/${S}_join_links.json; D=data/evidence/$S/joins
    uv run python scripts/evidence/link_evidence.py run --links $L --ids G-MAN2B1-deficiency --out $D \
        --searcher-model opus --extractor-model opus --checker-model haiku --max-papers 12 \
        --rejected $D/rejected.tsv --keep-earlier --full-text pmc
    cp $D/marks.tsv $D-opus/all-quotes.tsv
    uv run python scripts/evidence/link_evidence.py check --links $L --quotes $D-opus/all-quotes.tsv --out $D-opus \
        --checker-model opus --workers 4 --full-text pmc   # no --ids
    uv run python scripts/evidence/link_evidence.py review --links $L --out $D --recheck $D-opus \
        --rejected $D/rejected.tsv --lean BioLean/Lib/Diseases/$M/JoinStatements.lean
    uv run python scripts/diseases/render_joins.py $L BioLean/Lib/Diseases/$M/JoinStatements.lean \
        BioLean/Lib/Diseases/$M/Joins.lean
    uv run python scripts/coverage/g3.py --disease $S

## G3.15k-a: alpha-mannosidosis, decreased circulating immunoglobulin

**Alpha-mannosidosis symptoms 20 to 21 of 92 (21.7 to 22.8 percent), still its lowest share.** Decreased circulating
immunoglobulin concentration (HP:0004313) joins by a hand placement under step 2, mannose-rich oligosaccharide
lysosomal storage, on one paper (the small-disease bar). Gene 1 of 1, treatment 1 of 1 and steps 5 of 5 as before.

**Step out (TODO rule 4).** Neither import places the term (G3.15k); no HPO, MONDO or DisMech record gives its cause.
The two sentences G3.15k's targeted query found are the seeds.

**Placements** (`symptom_placement.HAND`, both papers in `HAND_SEEDS`): under MAN2B1 lysosomal alpha-mannosidase
deficiency (step 1) and under mannose-rich oligosaccharide lysosomal storage (step 2). The storage step is grounded as
the glycoprotein catabolic process, so its link reads "lowers" in Lean, as the skeleton's own storage links do.

**Search.** Opus queries and extraction, Haiku checker, 12 papers a link, `--keep-earlier`, PMC full text from NCBI;
then an Opus recheck of every quote (`check` without `--ids`; no earlier verdict changed). Cost $0.88 search, $0.14
recheck.

| link | papers read | quotes | Haiku sound | Opus sound | papers kept |
|---|---|---|---|---|---|
| storage -> decreased immunoglobulin | 8 | 1 | 1 | 1 | 1: 29725868 |
| MAN2B1 deficiency -> decreased immunoglobulin | 20 | 4 | 0 | 0 | 0 |

- **Joined.** 29725868 (velmanase alfa long-term study, full text): "the accumulation of mannose-rich oligosaccharides
  is considered the causative mechanism of cellular dysfunction and hypogammaglobulinaemia in AM". Hedged and
  background (citing Malm et al 2000), but hypogammaglobulinaemia is an HPO exact synonym. Chain in `Chains.lean`:
  MAN2B1 deficiency -> storage -> decreased immunoglobulin.
- **Not joined.** 36873087 (full text): "decreased alpha-mannosidase activity results in increased serum oligosaccharide
  levels, and an impaired immune response with decreased serum IgG levels". Both checkers: IgG alone is narrower than
  the term (HPO has decreased circulating IgG, HP:0004315, as a child), D5. HP:0004315 is not on the checklist. 35242565
  reports normal IgG, IgA and IgM in all but one patient, against but naming no cause (unsound either way).
- **A miss in the paragraph picker.** The first run never extracted 36873087's sentence: `pick_paragraphs` keeps the 6
  paragraphs sharing the most words with the link's two names, and this one ranked 15th, because the paper spells
  "alpha‐mannosidase" with a Unicode hyphen (U+2010), which `words` splits, so the agent name did not match. The
  deficiency link was rerun with `--paragraphs 16` (the storage link was not). Fixed in G3.15k-b:
  `words` now reads text in `norm`'s form and spells Greek letters out.

Rerun (cached):

    S=alpha_mannosidosis; M=AlphaMannosidosis; D=data/evidence/$S; L=data/evidence/${S}_symptom_links.json
    uv run python scripts/diseases/symptom_placement.py links $S   # then restore the file's 2-space indent
    uv run python scripts/evidence/link_evidence.py run --links $L \
        --ids mannoseRichOligosaccharideLysosomalStorage__decreasedCirculatingImmunoglobulinConcentration --out $D/symptoms \
        --lean BioLean/Lib/Diseases/$M/SymptomStatements.lean --searcher-model opus --extractor-model opus \
        --checker-model haiku --rejected $D/symptoms-rejected.tsv --max-papers 12 --workers 2 --full-text pmc --keep-earlier
    uv run python scripts/evidence/link_evidence.py run --links $L \
        --ids man2b1LysosomalAlphaMannosidaseDeficiency__decreasedCirculatingImmunoglobulinConcentration --out $D/symptoms \
        --lean BioLean/Lib/Diseases/$M/SymptomStatements.lean --searcher-model opus --extractor-model opus \
        --checker-model haiku --rejected $D/symptoms-rejected.tsv --max-papers 12 --workers 2 --paragraphs 16 \
        --full-text pmc --keep-earlier
    cp $D/symptoms/marks.tsv $D/symptoms-opus/all-quotes.tsv
    uv run python scripts/evidence/link_evidence.py check --links $L --quotes $D/symptoms-opus/all-quotes.tsv \
        --out $D/symptoms-opus --checker-model opus --workers 4 --full-text pmc   # no --ids
    uv run python scripts/evidence/link_evidence.py review --links $L --out $D/symptoms --recheck $D/symptoms-opus \
        --rejected $D/symptoms-rejected.tsv --lean BioLean/Lib/Diseases/$M/SymptomStatements.lean
    uv run python scripts/diseases/skeleton_chains.py data/evidence/${S}_links.json BioLean/Lib/Diseases/$M/Statements.lean \
        BioLean/Lib/Diseases/$M/Chains.lean $L BioLean/Lib/Diseases/$M/SymptomStatements.lean
    uv run python scripts/coverage/g3.py --disease $S

## G3.15k-c: the Unicode dash fix, measured on 20 below-bar links; it changes no outcome

**No lowest share moved. The fix found no new sound quote in a 20-link sample, so the other ~80 below-bar links
were not rerun.** G3.15k-b made the full-text paragraph picker read "alpha‐mannosidase" (U+2010) and "α" as their
plain forms. G3.15k-c reran the links that it might help: links in `data/evidence/g3-15k-b-dash-links.tsv` that
are below the bar and that, if they joined, would add an uncovered item to their disease's lowest checklist. There
are 99 such links in 14 diseases. Not counted: cerebrotendinous xanthomatosis's 18, which have never been searched.
The sample took every such link for alpha-mannosidosis (7), Parkinson's (4) and rheumatoid arthritis (5), plus 4 of
Alzheimer's 15 genes (EPHA1 and PILRA, each one paper short, then PLCG2 and CR1). Results per link are in
`data/evidence/g3-15k-c-sample.tsv`.

**How the effect was measured.** The fix can add a quote only from a paragraph that the new splitter picks and the
old one did not. For every paper each link reads (its seeds plus its cached search), the paragraph picks were
computed with both splitters. The old splitter is `words` as it was before pull request 338.

| | count |
|---|---|
| papers read with full text | 592 |
| papers whose 6 picked paragraphs changed | 89 (15 percent; 65 of them on Parkinson's alpha-synuclein links) |
| new quotes from a newly picked paragraph | 1 (42418450, cortical atrophy; marked irrelevant) |
| new sound quotes due to the fix | 0 |

**Other changes in the rerun did not come from the fix.** The searches found papers the earlier runs had not read,
many published in 2026, and some extraction batches were new. This gave Haiku-sound support on 5 links. After an
Opus recheck of each new sound quote:
- Pill-rolling tremor gains one paper (42506700: "PD rest tremor is generated by pathological oscillations within
  the basal ganglia–thalamo-cortical circuit"). It is still one paper short.
- CLNK gains one supporting paper (10562326, Jurkat cells) and one refuting paper (15199160: "Clnk is dispensable for
  normal differentiation and function of T cells"). It is still short.
- CCR6, BLK and IL13 gain nothing; Opus turned down their new quotes.
- For PLCG2, Opus now marks 3 quotes sound (32514138, 32917267, 41066163). An earlier Opus recheck had turned down
  the same 3 quotes: "inflammatory responses" was broader than the step, and the variant's direction was not named
  (G3.17d-a). Same model, opposite verdicts, so these were not landed (Ready, G3.21a-d-i-d).

None of these gains was written back, because none adds a join. The run used `--keep-earlier`. Without its
original recheck folder, cortical atrophy's one sound paper (41484352) went to Haiku "no". Applying that file's
usual `--recheck` restores it, so this is not a loss.

**Cost.** $19.04 search and extraction (Opus) plus $1.28 checking (Haiku, and Opus for Alzheimer's and the
rechecks): $20.32 in all. That is about $1 a link for 0 joins. Most of it went on extraction batches that were new
for reasons other than the fix.

Rerun (scratch copies of each `--out` folder, so the repo's marks stay as they were):

    # FILE OUT MAX CHECKER: alpha_mannosidosis_links.json alpha_mannosidosis/links 24 haiku;
    # parkinsons_symptom_links.json parkinsons/symptoms 48 haiku; parkinsons_step_links.json parkinsons/steps 48 haiku;
    # rheumatoid_arthritis_join_links.json rheumatoid_arthritis/joins 48 haiku; alzheimers_join_links.json alzheimers/joins 24 opus
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/$FILE --ids $IDS --out $SCRATCH/$OUT \
        --max-papers $MAX --searcher-model opus --extractor-model opus --checker-model $CHECKER \
        --rejected data/evidence/$OUT/rejected.tsv --keep-earlier --full-text pmc --link-workers 3 --workers 3 \
        --lean $SCRATCH/x.lean
    # new Haiku-sound quotes only:
    uv run python scripts/evidence/link_evidence.py check --links data/evidence/$FILE --ids $IDS --quotes NEW.tsv \
        --out $SCRATCH/recheck --checker-model opus --full-text pmc
    # (alpha-mannosidosis's rejected.tsv sits at data/evidence/alpha_mannosidosis/rejected.tsv)

## G3.21a-n: colorectal, the 4 one-support genes chased; SMAD7 joins, gene floor 12.7 -> 14.5 percent

**Genes 7 -> 8 of 55 (12.7 -> 14.5 percent): SMAD7 joined; the colorectal measure rises 12.7 -> 14.5, genes still the
floor-setter, now one gene short of symptoms (14.8, 8 of 54).** Before this, genes set the lowest share and symptoms
sat just above (G3.21a-l). Because the measure is the minimum of the four shares, only raising genes above 14.8 (9 of
55) moves it off genes — placing more symptoms cannot. The four genes at exactly 1 sound support (APC, SMAD4, SMAD7,
TGFBR2) were the only gene lever, so all four were chased with the wider Opus search G3.17e-a-next used (G3.17n-b
lever: Opus searcher *and* checker, 24 papers a link, `--keep-earlier --search-anyway`). Europe PMC full text timed
out, so PMC copies were read for the rest.

**Rule 4 (step out before grinding): could an import remove this? No** — same answer as G3.17e-a-next. These genes are
already GO-placed on their steps; what is missing is two sound directional quotes (D5), and Open Targets / Monarch /
GO-CAM supply scores, edges and PMIDs, not a directional quote read from text, so at best candidate seeds.

| gene | step (sign) | sound support | sound refute | result |
|---|---|---|---|---|
| **SMAD7** | seed-and-soil (lowers negative regulation of immune response) | 5 (42478557, 42204565, 43084099, 41956539, 43155490*) | 3 (43155490*, 42650029, 42920913) | **joins**, contested |
| **APC** | WNT/RAS cooperation (lowers) | 1 (30459318) | 0 | stays out |
| **SMAD4** | EMT invasion (lowers) | 1 (42014683, in-CRC) | 2 (29483830 mammary, 30741461 ESCC) | stays out, dual role |
| **TGFBR2** | angiogenesis (raises) | 1 (27080303) | 0 | stays out, sign confirmed |

\* 43155490 carries both a supporting and a refuting sentence — a same-paper contested source. Excluding it SMAD7 has
4 clean distinct supporting papers, still at the bar.

**SMAD7 joins but is genuinely contested.** Its supports say SMAD7 inhibits TGF-β's immunosuppressive effect on T and
NK cells (so SMAD7 lowers the immunosuppressive seed-and-soil step); its refutes say SMAD7 knockdown triggers
anti-cancer immunity (so SMAD7 is immunosuppressive). SMAD7's immune-microenvironment role is bidirectional in the
literature. It crosses the 2-paper bar (5 distinct supports), so g3.py counts it, but the verdict layer keeps it
unsupported/contested, not established.

**TGFBR2's sign decided (G3.17e-a-next-tgfbr2 resolved): "raises angiogenesis" stands.** The one CRC in-vivo sound
quote (27080303) groups TGFBR2 with VEGFA and HIF1α as "tumor angiogenesis-inducing genes", corroborating the GO ISS
sign. The MSI-inactivation worry is TGFBR2's separate tumour-suppressor role (frameshift), a different axis; no sound
quote ties TGFBR2 loss to reduced angiogenesis. TGFBR2 waits only on a second paper, not on a sign flip.

**Audit of G3.17e-a-next's 4 recovered marks (G3.17e-a-next-audit resolved).** Opus reread: AXIN2 and PIK3CA clean
(in-CRC); ERBB2 direction-sound but all 5 supports class-level / off-tissue pathway statements (weakest join, counts
under the off-tissue rule); BMP2 split even within CRC (7 support / 4 refute), crosses the bar but flagged contested by
the verdict layer. All four kept.

**Verdicts (g3.py readout):** colorectal 40 links, 30 meeting the 2-quote bar (was 29), established 18, contested 3,
refuted 0; links with a sound quote against 6/40 (was 5); human evidence 33/149. Only `JoinStatements.lean` evidence
lists changed; `Joins.lean` unchanged (one derivation per gene with any statement; the bar is applied by g3.py).
`scripts/dev/lake.sh build Diseases` (3316 jobs) and `uv run pytest -q` (561 passed, 4 skipped) green. Cost: Opus
search ~$3.75, Opus check ~$1.88, ~$5.64 total. No person other than this Opus pass has checked the marks. Next lever:
APC is the last gene that could flip the floor to symptoms (G3.21a-n-a); otherwise the gene ceiling is 8 of 55 and the
next move is symptoms (the "presents with" decision, G3.21a-m, Blocked on Dan).

Rerun (cached), `D=data/evidence/colorectal_cancer/joins`:

    uv run python scripts/evidence/link_evidence.py run --ids "G-APC,G-SMAD4,G-SMAD7,G-TGFBR2" \
        --links data/evidence/colorectal_cancer_join_links.json --out $D \
        --searcher-model opus --checker-model opus --max-papers 24 --keep-earlier --search-anyway \
        --link-workers 2 --rejected $D/rejected.tsv \
        --lean BioLean/Lib/Diseases/ColorectalCancer/JoinStatements.lean
    uv run python scripts/diseases/render_joins.py data/evidence/colorectal_cancer_join_links.json \
        BioLean/Lib/Diseases/ColorectalCancer/JoinStatements.lean BioLean/Lib/Diseases/ColorectalCancer/Joins.lean

## G3.21a-n-a: colorectal, APC joins; the gene floor flips to symptoms (14.5 -> 14.8 percent)

**Genes 8 -> 9 of 55 (14.5 -> 16.4 percent): APC joins. The colorectal lowest share now reads symptoms 14.8 (8 of
54), not genes.** G3.21a-n left APC the last gene that could lift genes above symptoms (9 of 55 needed), one sound
support short. This task resolved it.

**The framing re-examination first (the "lowers cooperation" sign).** The TODO asked whether the step link should read
"APC loss raises ..." instead of "APC lowers cooperation", the sign said to make quotes hard. The answer is **no, keep
the sign.** The Lean statement is, by the project-wide convention, about the gene's *normal product*: APC's product
lowers cooperative WNT and RAS/MAPK pathway activation (step 4). Loss-of-function quotes already count under that
convention (the meaning text spells it out), and the committed Opus marks show the checker crediting APC-loss quotes
with `right_direction=yes` — so the sign is **not** the blocker. The real blocker is the step itself: step 4 is the
*cooperation of two pathways* (GO:0016055 Wnt signaling + GO:0000165 MAPK cascade), so a sound quote must name both
pathway ends plus the cooperation, not just "APC loss raises WNT". Flipping the stated effect to "raises" would assert
a falsehood (APC's normal product does not raise cooperation) and would not relax the both-ends test, which comes from
the node's shape, not the sign. So no edit to the sign or the step; the lever is finding a 2nd quote that names the
whole cooperation.

**The 2nd quote was already in hand, missed by the search, not by the science.** APC's one committed sound paper
(30459318, in vitro) names the full cooperation. A second paper, **29872723** (Lee et al. 2018 review, "Interaction
between Wnt/β-catenin and RAS-ERK pathways ..."), says *"A key event in the synergistic cooperation between
Wnt/β-catenin and RAS-ERK pathways is a stabilization of both β-catenin and RAS especially mutant KRAS by APC loss"* —
both pathways, the cooperation, and APC loss, all named. It had surfaced in an earlier Haiku pass's `all-quotes.tsv`
but never reached `marks.tsv`, and the Opus searcher's queries did not re-find it. An Opus `check` on it marked it
**sound** ("names APC and the step ... losing APC drives the cooperative activation, so the normal protein lowers it").
It was added to `G-APC` `seed_pmids` (seeds are always read) so the pipeline reads and checks it on every run; the Opus
`run --keep-earlier` then marks it sound (G-APC now 3 sound rows across 2 distinct papers: 30459318, 29872723).

| gene | step (sign) | sound support (distinct papers) | sound refute | result |
|---|---|---|---|---|
| **APC** | WNT/RAS cooperation (lowers) | 2 (30459318 in vitro, 29872723 review) | 0 | **joins** |

**Rule 4 (step out before grinding): could an import remove this? No** — same as G3.21a-n/G3.17e-a-next. APC is already
GO-placed on step 4; what was missing was one directional quote naming the cooperation, which Open Targets / Monarch /
GO-CAM do not supply as read text.

**Coverage (`g3.py`, colorectal_cancer):** genes 9 of 55 (16.4 percent), symptoms 8 of 54 (14.8), treatments 7 of 16
(43.8), steps 5 of 13 (38.5); **lowest = symptoms 14.8**. The measure is the minimum of the four shares, so with genes
lifted above symptoms the floor is symptoms, and placing more symptoms is the next lever — but that lever is the
pending disease-level "presents with" decision (G3.21a-m, Blocked on Dan): CRC's remaining frequent symptoms are
straight presenting-symptom lists D5 rejects. Verdict layer keeps APC `established` (2 supports, 0 refutes).

**Verdicts (g3.py readout):** colorectal 40 links, 31 meeting the 2-quote bar (was 30), established 18, contested 3,
refuted 0; links with a sound quote against 6/40; human evidence 33/150. Cost: Opus check ~$0.13, Opus run ~$1.63.
No person other than this Opus pass has checked the marks. **Next lever: symptoms, gated on the "presents with"
decision (G3.21a-m, Blocked on Dan); the gene ceiling under D12 stays ~9 of 55.**

Rerun (cached), `D=data/evidence/colorectal_cancer/joins`:

    uv run python scripts/evidence/link_evidence.py run --ids "G-APC" \
        --links data/evidence/colorectal_cancer_join_links.json --out $D \
        --searcher-model opus --checker-model opus --max-papers 24 --keep-earlier --search-anyway \
        --link-workers 1 --rejected $D/rejected.tsv \
        --lean BioLean/Lib/Diseases/ColorectalCancer/JoinStatements.lean
    uv run python scripts/diseases/render_joins.py data/evidence/colorectal_cancer_join_links.json \
        BioLean/Lib/Diseases/ColorectalCancer/JoinStatements.lean BioLean/Lib/Diseases/ColorectalCancer/Joins.lean

## G3.25: Open Targets' europepmc papers as gene-link seeds (closed, not adopted)

**Question (rule 4).** The gene-link searches query PubMed one gene at a time and often run dry at 18 to 26 papers.
Open Targets' `europepmc` datasource already lists, per gene and disease, the text-mined papers that co-mention them
(with the sentences). Do those papers give sound quotes the PubMed searches missed? If so, make it the default seed
source for gene links. Sample: type 2 diabetes INHBB, PIM3 and WIPI1, the three genes G3.17i-a had just left one
sound paper short after exhausting PubMed (33 to 40 papers) at `--full-text pmc`.

**Answer (2026-12-18): no. Open Targets returns 9 papers across the three genes, all new to our searches, and all
genetic-association / eQTL / "downregulated in T2D" co-mentions. The extractor finds 0 candidate quotes in any of
them — 0 with Haiku, and 0 with Opus reading the PMC full text. Worse, Open Targets returns none of the three
mechanistic papers that already carry each gene's one sound support.**

**Pull** (Open Targets GraphQL v4, `disease(efoId:"MONDO_0005148").evidences(datasourceIds:["europepmc"])`, Ensembl
id per gene from `search`): INHBB 2 papers (37652020, 40992379), PIM3 2 (38364871, 38662188), WIPI1 5 (28252104,
35992146, 36693378, 37223013, 37876013). None is in `data/evidence/type_2_diabetes/joins/marks.tsv`, so all 9 are
papers the PubMed searches never surfaced — the fair test.

**Run.** The 9 PMIDs were fed as `seed_pmids` for G-INHBB, G-PIM3, G-WIPI1 and read with the existing pipeline
(`link_evidence.py run --max-papers 0 --full-text pmc`, seeds only, no query), once with Haiku as extractor and once
with Opus. Both returned 0 candidate quotes for all three links, so nothing reached the Opus recheck. The sentences
Open Targets attaches are the reason: they are the checklist's gene-disease association relation —
"a T2D signal ... colocalized with the primary eQTL signal for INHBB", "PIM3 was reported to be associated with T2D
by aggregating ... GWASs", "WIPI1 ... skeletal muscle from severely insulin-resistant individuals with T2D displayed
decreased expression of autophagy-related genes, including WIPI1" — not the gene-to-step causal claim the join
requires. Each gene's `meaning` already rules out genetic association alone.

**The miss is total.** The sound support for each gene in Lean today (INHBB 19273500, WIPI1 39961409, PIM3 21099329;
G3.17i, G3.17i-a) is a mechanistic beta-cell or autophagy paper. Open Targets' europepmc list contains none of them.
It does not merely add weak papers; it misses the mechanistic ones.

**Decision.** Not adopted, no importer written. Same conclusion as G3.23 (text-mined gene-disease sentences) from the
Open Targets side: gene-disease co-mention is the checklist's relation, which BioLean already imports from Open
Targets, not the join's gene-to-step relation. The per-gene PubMed search remains the seed source. Scripts were
throwaway (the GraphQL pull and the seeded-links run above are enough to repeat it); nothing committed.

## G3.21a-d-i-b: Alzheimer's, the 23 never-placed genes audited; 10 placed and 4 join (genes 9 -> 13 of 51)

**Alzheimer's genes 9 -> 13 of 51 (17.6 -> 25.5 percent); genes stay Alzheimer's lowest share, lifting the disease's
lowest share from 17.6 to 25.5 percent** (symptoms 13 of 43, 30.2 percent, now 3 genes ahead; steps 18 of 31, 58.1;
treatments 7 of 7, 100.0).

**Audit of the 51 checklist genes before searching.** Prior runs (`G3.17d`, `G3.17d-a`, `G3.17d-b`, `G3.21a-d-i`,
`G3.21a-d-i-a`) placed only the 28 checklist genes whose curated human GO process annotations reached a step within
`gene_steps.py`'s 1 percent breadth cut (9 joined: ABCA7, ADAM10, APH1B, BIN1, GRN, PICALM, PSEN1, PSEN2, SORL1; 3
refuted or turned down: CD33, TREM2, ABI3; 16 with 0 sound quotes on full text). The other **23 checklist genes** had no
row in `alzheimers_join_links.json` and had never been placed or searched.

**Step out (rule 4): can an import place the 23?** No.
- `gene_steps.tsv` has 0 rows (curated or IEA) for any of the 23 within the 1 percent GO breadth cut.
- `gene_routes.tsv` (`G3.17k`) gives 0 GO-CAM hits and 1 Reactome hit (`TSPAN14` -> steps 1, 12, 20 via ADAM10
  maturation, 0 seed PMIDs); 7 genes hit only broad GO terms (`APOC1`, `NCK2`, `SHARPIN`, `CTSB`, `MPO`, `RBCK1`,
  `RIN3`).
- `SIGNOR-AD` (115 signed relations, fetched 2026-12-18) names 0 of the 23.
- DisMech's `Alzheimers.lean` declares `g_ms4a6a` and `g_epha1` as gene entities without attaching either to a step.

**All 23 never-placed genes, classified before searching (`gene_link_decisions.tsv` holds the 10 placed rows):**

| gene | score | status | mechanism on a step, or why left unplaced |
|---|---:|---|---|
| APOC1 | 0.90 | placed, step 5 (*lowers*) | astrocyte/microglial apoC-I modulates TLR-dependent glial cytokine production (contested at the *APOE* locus) |
| MS4A6A | 0.89 | placed, step 5 (*lowers*) | microglia-specific 4-transmembrane protein; murine *Ms4a6d* restrains NF-κB and glial neuroinflammation |
| NCK2 | 0.86 | unplaced | cytoplasmic SH2/SH3 adaptor; AD GWAS locus only, no CNS step mechanism |
| SHARPIN | 0.86 | placed, step 5 (*raises*) | LUBAC linear polyubiquitination subunit activating canonical NF-κB (step 5's pathway) and NLRP3 inflammasome |
| LIPC | 0.86 | unplaced | hepatic triacylglycerol lipase; liver lipoprotein enzyme, off-tissue |
| ATP8B4 | 0.86 | unplaced | P4-ATPase phospholipid flippase; exome rare-variant burden in AD/CAA (36411364), no functional step study yet |
| EPHA1 | 0.85 | placed, step 8 (*raises*) | EphA1 signalling on brain endothelial cells lowers BBB tight-junction integrity and primes leukocyte recruitment |
| CTSB | 0.84 | placed, step 1 (*raises*) | cathepsin B β-secretase activity in secretory vesicles; *Ctsb* KO lowers brain Aβ in hAPPwt mice (contested vs lysosomal Aβ42 degradation) |
| H2BC4 | 0.83 | unplaced | core nucleosome histone H2B (*HIST1H2BC*); no GAF process, no CNS mechanism |
| RASGEF1C | 0.82 | unplaced | uncharacterised Ras-GEF; GWAS/methylation locus only (41388821) |
| PILRA | 0.80 | placed, step 1 (*raises*) | inhibitory ITIM microglial receptor; *PILRA* KO in human iPSC-microglia in AD mice reduces amyloid pathology |
| MPO | 0.80 | placed, step 6 (*raises*) | myeloperoxidase released in AD brain produces HOCl and reactive oxidants driving oxidative damage |
| RBCK1 | 0.79 | unplaced | HOIL-1 LUBAC subunit; brain loss causes polyglucosan body storage (35274759), NF-κB curation peripheral |
| LRRC25 | 0.79 | unplaced | negative regulator of microglial IFN-γ in *M. tuberculosis* infection (37894158); AD paper (38476461) expression-only |
| RIN3 | 0.76 | placed, step 19 (*raises*) | neuronal Rab5 GEF binding BIN1; hyperactivates Rab5 and drives neuronal early endosomal enlargement |
| USP6NL | 0.75 | unplaced | RN-tre Rab5/Rab43 GAP; cancer/Golgi trafficking papers only, AD hits TWAS/single-cell (42227173) |
| DOCK4 | 0.75 | placed, step 3 (*lowers*) | dendritic-spine Rac1 GEF promoting spine morphogenesis, excitatory NMDAR/AMPAR synaptic transmission and hippocampal LTP |
| JAZF1 | 0.75 | unplaced | metabolic transcriptional corepressor; Mendelian randomisation / eQTL only in AD (39455528) |
| SLC26A1 | 0.75 | unplaced | kidney/liver sulfate transporter (*SAT1*, next to *IDUA* at 4p16.3); 0 AD/brain hits |
| TSPAN14 | 0.74 | placed, step 5 (*raises*) | microglial TspanC8 tetraspanin regulated by an AD-risk enhancer linked to IL-6/IL-8 secretion (42190655) |
| SIGLEC9 | 0.72 | unplaced | myeloid immune-checkpoint lectin; mostly tumour-macrophage and peripheral inflammation work, MR in AD (41138838) |
| RHOH | 0.71 | unplaced | lymphocyte-specific atypical GTPase in TCR ZAP-70 signalling; no CNS role |
| ANO5 | 0.71 | unplaced | skeletal-muscle scramblase mutated in limb-girdle muscular dystrophy (36292621); off-tissue |

**Search and quote audit (`--full-text pmc`, Opus throughout).** Europe PMC's `fullTextXML` failed immediately with HTTP
503 (0.06 s) while NCBI PMC `efetch` answered in 0.42 s (noted under `G3.24-c`), so `--full-text pmc` ran from the
start. Opus 5.5 searched, extracted and checked up to 24 papers per link; for the three links where reviews cited key
brain/neuronal primaries (`19501042` Hook 2009 on `G-CTSB`, `32552912` Shen 2020 — RIN3's own human GAF IDA paper — on
`G-RIN3`, and `31388105`/`32009906` on `G-DOCK4`), those primaries were added to `seed_pmids` and read directly (as
`G3.21a-d-i-a` did for Serneels 2009). Five quotes were turned down in `joins/rejected.tsv` on the in-brain/step audit:
`G-SHARPIN` `41446873` (peripheral BMDMs, off-tissue), `G-CTSB` `41047763` and `42038255` (skeletal-muscle CTSB,
off-tissue), `G-CTSB` `26121197` (chemical cathepsin B inhibitors, pharmacology only), and `G-RIN3` `41877246` (names
axonal APP trafficking rather than endosomal enlargement). `paper_versions.py` checked all 27 new sound PMIDs: 0
preprints, 0 title twins. Cost ~$12.53 total.

| gene | step / sign | papers | sound for (distinct papers) | sound against | result |
|---|---|---:|---:|---:|---|
| **MS4A6A** | #5 Neuroinflammation, *lowers* | 24 | 5 (`40877951`, `41340152`, `42826647`, `43074019`, `43135088`) | 0 | **joins (established)** |
| **DOCK4** | #3 Synaptic Dysfunction, *lowers* | 26 | 5 (`31388105`, `32009906`, `36882763`, `38526744`, `39282658`) | 0 | **joins (established)** |
| **CTSB** | #1 Amyloid Plaque Formation, *raises* | 25 | 5 (`19501042`, `20232515`, `40092638`, `41463031`, `42668108`) | 8 (`16982417`, `18957217`, `19501042`, `20232515`, `23293836`, `37386015`, `41463031`, `43116159`) | **joins (contested)** |
| **RIN3** | #19 Neuronal Endosomal-Lysosomal Acidification Failure, *raises* | 25 | 2 (`41604486`, `32552912`) | 0 | **joins (unsupported)** |
| PILRA | #1 Amyloid Plaque Formation, *raises* | 24 | 1 (`41337541`, human *PILRA* KO microglia in AD mice) | 0 | one short |
| MPO | #6 Oxidative Stress, *raises* | 24 | 1 (`42677254`) | 0 | one short |
| EPHA1 | #8 Vascular Dysfunction, *raises* | 24 | 1 (`41998081`) | 1 (`42233030`) | one short, contested (both cite `38184788`) |
| APOC1 | #5 Neuroinflammation, *lowers* | 24 | 0 | 1 (`42979069`) | refuted (1 against) |
| SHARPIN | #5 Neuroinflammation, *raises* | 24 | 0 (1 BMDM off-tissue turned down) | 0 | no in-brain quote |
| TSPAN14 | #5 Neuroinflammation, *raises* | 24 | 0 (`42190655` deletes enhancer upstream of TSPAN14) | 0 | no sound quote |

**Cautions.**
- **CTSB is genuinely dual-role / contested (5 supporting papers vs 8 refuting):** *Ctsb* knockout reduces brain Aβ40/42
  by 67 percent in wild-type hAPP mice (`19501042`, Hook 2009) and abolishes neuronal β-amyloid aggregates in MPS IIIC
  cortex (`40092638`), whereas in familial Swe/Ind mutant hAPP mice *Ctsb* ablation increases Aβ1–42 and plaque load via
  lost lysosomal degradation (`16982417`, Mueller-Steiner 2006; `18957217`, Sun 2008). Signed either way it passes the
  2-paper bar (`G3.17q`).
- **DOCK4's hippocampal synaptic evidence is in brain tissue (`31388105` *Dock4* KO mouse hippocampus, `32009906`
  cultured hippocampal neurons) rather than an Alzheimer's model** (neurodevelopmental/ASD context, as Parkinson's
  `CD38` in `G3.17s`).
- **RIN3's second primary (`32552912`, Shen 2020) uses `"likely contributes"` in the extracted BFCN sentence**, although
  the same paper also directly transfects RIN3-GFP into mouse E18 primary neurons and observes enlarged vesicles; `41604486`
  (*Rin3-CKO* mouse brain and human iPSC neurons) is unhedged.
- **MS4A6A** joins on two independent microglial primaries (`40877951` APP/PS1 *Ms4a6d* KO + human microglia OE;
  `41340152` human iPSC-microglia CROP-seq individual *MS4A6A* KD) plus three secondary/review papers; separate MS4A4A/MS4A6A
  TREM2-restraint papers (`41435829`, `41785844`) name TREM2 rather than neuroinflammation. No person has checked the marks.

**Realised gene ceiling under D12 (`G3.17k`).** 13 of 51 genes now join, and the remaining 13 never-placed genes have no
CNS step mechanism. One structural lever remains before genes top out near **16–19 of 51 (31–37 percent)**: in `G3.17d`,
`gene_links.py` rule 3 preferred `.process` steps over `.phenotype` steps (`s_amyloidPlaqueFormation` and
`s_neuroinflammation` are `.phenotype`), landing several canonical AD genes on secondary steps where they found 0 quotes
or refuted — `APP` and `APOE` on step 16 (cholinergic transmission) instead of step 1 (Amyloid Plaque Formation), `TREM2`
on step 8 (vascular Aβ, where it refutes) instead of step 5 (Neuroinflammation), `CR1` on step 14 (T-cell response)
instead of step 18 (Complement-Mediated Microglial Synapse Elimination), and `CLU` on step 2 (tangles) instead of step 1.
Re-anchoring just 3 of those lifts genes (16 of 51, 31.4 percent) above symptoms (13 of 43, 30.2 percent), making
symptoms Alzheimer's lowest share again (`G3.21a-d-i-c`).

Rerun (cached):

    D=data/evidence/alzheimers/joins
    IDS=G-APOC1,G-MS4A6A,G-SHARPIN,G-EPHA1,G-CTSB,G-PILRA,G-MPO,G-RIN3,G-DOCK4,G-TSPAN14
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/alzheimers_join_links.json \
        --ids $IDS --out $D --full-text pmc --keep-earlier --max-papers 24 \
        --searcher-model opus --extractor-model opus --checker-model opus --link-workers 3 --workers 3 \
        --rejected $D/rejected.tsv --lean BioLean/Lib/Diseases/Alzheimers/JoinStatements.lean
    uv run python scripts/evidence/link_evidence.py review --links data/evidence/alzheimers_join_links.json \
        --out $D --recheck data/evidence/alzheimers/joins-opus-combined/marks.tsv --rejected $D/rejected.tsv \
        --lean BioLean/Lib/Diseases/Alzheimers/JoinStatements.lean
    uv run python scripts/diseases/render_joins.py data/evidence/alzheimers_join_links.json \
        BioLean/Lib/Diseases/Alzheimers/JoinStatements.lean BioLean/Lib/Diseases/Alzheimers/Joins.lean

## G3.21a-d-i-c: Alzheimer's canonical genes re-anchored (APP, APOE, CLU, TREM2 join; genes 13 -> 17 of 51, floor back to symptoms)

**Alzheimer's genes 13 -> 17 of 51 (25.5 -> 33.3 percent); genes now sit above symptoms (13/43, 30.2 percent), so the
disease's lowest share flips back to symptoms at 30.2 percent** (`g3.py --disease alzheimers`: symptoms 30.2, genes 33.3,
steps 58.1, treatments 100.0). Four of the five re-anchored genes join; `CR1` does not.

**The five mis-placements, and why (rule 3 audit).** G3.17d's automatic step pick (`gene_links.py` rule 3) put five
canonical AD genes on secondary steps where they found 0 sound quotes or refuted. Only steps #16 (Basal Forebrain
Cholinergic Neuron Degeneration) and #22 are `.process` steps; every other step is `.phenotype`. So the cause splits:
- `APP`, `APOE` -> step #16 (cholinergic transmission): rule 3's **first key prefers a `.process` step over a
  `.phenotype` step**, and #16 was the only `.process` step they touched. (The doc's original diagnosis is exact here.)
- `CLU` -> step #2 (tangles), `TREM2` -> step #8 (vascular Aβ, a dysfunction-flip step where it refuted), `CR1` -> step
  #14 (T-cell response, on a GO term with 0 annotated proteins): these three were picked by rule 3's
  **fewest-annotated-proteins specificity tiebreak**, not the process/phenotype rule. The G3.21a-d-i-b write-up framed
  all five as the process-over-phenotype rule; that is only literally true for `APP`/`APOE`.

**Not a special case.** The re-placement uses `gene_link_decisions.tsv` (one row per gene, each with a reason) — the
same sanctioned override G3.17d used to move `PLCG2` from step 1 to step 5. Rule 3 is explicitly a proposal; decisions
are its documented escape hatch, so re-anchoring does not break the rule's intent.

**Search (`--full-text pmc`, Opus searcher/extractor/checker throughout, max 24 papers/link, ~$10.3 total over two
passes).** Europe PMC `fullTextXML` 503'd again while NCBI PMC `efetch` answered, so PMC full text was used from the
start (`G3.24-c`). Every quote got an Opus check; contested and refuting quotes stay in `marks.tsv`.

| gene | step / sign | support papers | against | result |
|---|---|---:|---:|---|
| **APP** | #1 Amyloid Plaque Formation, *raises* | 10 | 0 | **joins (established)** |
| **APOE** | #1 Amyloid Plaque Formation, *raises* | 6 | 1 | **joins (established)** |
| **CLU** | #1 Amyloid Plaque Formation, ***lowers*** | 9 | 4 | **joins (contested)** |
| **TREM2** | #5 Neuroinflammation, ***lowers*** | 10 | 4 | **joins (contested)** |
| CR1 | #18 Complement-Mediated Microglial Synapse Elimination, *raises* | 0 | 0 | does not join |

**Two sign corrections after the quote audit.** My first-pass decision signed `CLU` and `TREM2` *raises*; the weight of
sound quotes showed both backwards, so both were re-signed *lowers* and re-searched against the corrected meaning (this
is the sign error rule 3's docstring warns of, as G3.17a found for GCKR/GRB10/GRB14/VPS13C):
- **CLU lowers amyloid plaque formation:** clusterin inhibits Aβ fibrillization at substoichiometric levels and aids
  clearance (`22179788` and 8 others). The 4 against are `Clu`-knockout-reduces-Aβ papers in APP/PS1 models
  (`42836734`) — genuinely dual-role, kept visible.
- **TREM2 lowers neuroinflammation:** TREM2 loss-of-function variants raise AD risk and `Trem2` deletion exacerbates
  neuroinflammation (`41460571`), while TREM2 activation skews microglia to an anti-inflammatory state (`43088355`). The
  4 against are papers where TREM2 acutely drives microglial activation — kept visible.
  Under the stated *raises* sign these two barely passed (CLU 4, TREM2 2 support papers); corrected to *lowers* they pass
  robustly (CLU 9, TREM2 10).

**CR1 does not join.** Re-anchored from step #14 to step #18 (Complement-Mediated Microglial Synapse Elimination), its
canonical complement role — biologically the more correct placement — but the two full-text quotes found were turned
down (one compared CR1 risk variants without an on-gene causal statement; one stated a C3b-processing requirement
without naming synapse elimination). CR1 stays mapped-but-uncovered on step #18.

No person has checked the marks. The gene ceiling under D12 is now realised at 17 of 51; the remaining mapped-but-uncovered
genes are locus-only, off-tissue or one paper short (`G3.21a-d-i-b`: `PILRA`, `MPO`, `EPHA1`).

Rerun (cached):

    D=data/evidence/alzheimers/joins
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/alzheimers_join_links.json \
        --ids G-APP,G-APOE,G-CLU,G-TREM2,G-CR1 --out $D --full-text pmc --keep-earlier --max-papers 24 \
        --searcher-model opus --extractor-model opus --checker-model opus --link-workers 3 --workers 3 \
        --rejected $D/rejected.tsv --lean BioLean/Lib/Diseases/Alzheimers/JoinStatements.lean
    uv run python scripts/evidence/link_evidence.py review --links data/evidence/alzheimers_join_links.json \
        --out $D --rejected $D/rejected.tsv --lean BioLean/Lib/Diseases/Alzheimers/JoinStatements.lean
    uv run python scripts/diseases/render_joins.py data/evidence/alzheimers_join_links.json \
        BioLean/Lib/Diseases/Alzheimers/JoinStatements.lean BioLean/Lib/Diseases/Alzheimers/Joins.lean

## G3.21a-d-i-g: Alzheimer's, neurofibrillary tangles join on tau transmission (symptoms 15 -> 16, step 12 reached)

**Alzheimer's symptoms 15 -> 16 of 43 (34.9 -> 37.2 percent) and steps 18 -> 19 of 31 (58.1 -> 61.3 percent): the HPO
symptom neurofibrillary tangles (HP:0002185) joins on step 12 (Intercellular Tau Transmission via Extracellular
Vesicles), which was already reached from step 2 at the bar, so joining the step-to-symptom link completed the chain and
step 12 counts too.** On its own this round did not move the disease's lowest share, because genes were the floor (17 of
51, 33.3 percent) and symptoms only rose above them. But PLCG2 joined the same day (`G3.21a-d-i-d`, PR 343), lifting
genes to 18 of 51 (35.3 percent); with symptoms now above that at 37.2, the two rounds together lift Alzheimer's lowest
share **33.3 -> 35.3 percent** (`g3.py --disease alzheimers` on merged main: symptoms 37.2, genes 35.3, steps 61.3,
treatments 100.0). Had PLCG2 not joined, this symptom gain would have left the headline at 33.3 (genes); had this round
not run, PLCG2 alone would have left the floor at symptoms, 34.9.

**Route (G3.15ag's PMC full-text sentence search).** (G3.28: now one command, `scripts/evidence/sentence_search.py`; see "G3.28" at the end.) Europe PMC was up. A proximity sentence search (Europe PMC query,
NCBI `efetch` PMC full text, keep sentences naming an extracellular-vesicle term and a tangle term) over the tau-EV
literature surfaced 41974642 (a 2026 review: "neuronal exosomes mediate trans‐synaptic transmission of tau protein,
exacerbating neurofibrillary tangle formation", citing Wang 2017 = 28086931). It was added to `HAND_SEEDS["alzheimers"]`
in `symptom_placement.py` and spliced into the link's `seed_pmids` (not a full `links` regeneration, which drifts ~40
other links' seeds, G3.21a-d-f-a). The three one-short links (tau-EV -> neurofibrillary tangles; cortical/entorhinal
neuron loss -> cortical atrophy; cortical connectivity -> cortical atrophy) were rerun `--max-papers 0 --keep-earlier`
(seeds only), Opus searcher/extractor/checker, full text from PMC. Cost ~$1.09.

| link | sound supports (distinct papers) | result |
|---|---:|---|
| **Intercellular Tau Transmission via EVs -> neurofibrillary tangles** | 2 (`43101637`, `41974642`) | **joins** |
| Cortical and Entorhinal Neuronal Loss -> cerebral cortical atrophy | 0 | no sound quote |
| Cortical Structural Connectivity Degeneration -> cerebral cortical atrophy | 0 | no sound quote |

- **Neurofibrillary tangles joins on two 2026 reviews.** 43101637 (tau "seeding propagation ... through exosomes,
  extracellular vesicles ... culminating in the assembly of paired helical filaments (PHFs) and neurofibrillary tangles
  (NFTs)") and 41974642 (exosome-mediated trans-synaptic tau transmission "exacerbating neurofibrillary tangle
  formation"). Both name the EV route and tangle formation; both are reviews. The primary they rest on (Wang 2017,
  28086931) says "Tau aggregation", which Opus read as a neighbour of "neurofibrillary tangles", so it was not counted;
  the two reviews carry the link.
- **Cortical atrophy did not join (honest negative).** Opus turned down every atrophy quote: they state a time order
  ("may follow", "may precede"/"anticipate"), a correlation ("correlated to a similar extent", "a marker of
  neurodegeneration"), or ends broader than the link (20083042: "cerebral atrophy ... caused by dendritic pruning and
  loss of synapses and neurons" — cerebral not cortical, synapses+neurons not cortical neuron loss). The AD literature
  frames atrophy as the *imaging read-out of* neuron loss, rarely as "cortical neuron loss causes cortical atrophy" in
  the strict direction, so the automatic and the sentence search both come up short.
- **CR1 (step 18) not attempted — wrong receptor.** The optional CR1 join was abandoned after a Europe PMC probe: the
  microglial complement-mediated synapse-pruning literature implicates C1q/C3 and complement receptor 3 (CR3,
  CD11b/CD18), not CR1 (the C3b/C4b receptor). Every CR1 + synapse-elimination hit was a review; no primary states CR1
  causally drives microglial synapse engulfment. CR1 stays mapped-but-uncovered on step 18 (`G3.21a-d-i-c`).
- **Cautions.** No person has checked the marks. The two counted quotes are both reviews, both 2026. `paper_versions.py`:
  41974642 is one new PMID, no preprint or title twin.
- **What moves the headline next.** After PLCG2 (`G3.21a-d-i-d`) genes are the floor at 18 of 51 (35.3 percent) and
  symptoms sit above at 37.2. A further gene join (PILRA, MPO or EPHA1, each one sound paper short, `G3.21a-d-i-b`) would
  take genes to 19 of 51 (37.3) and the floor to symptoms (37.2); past that, symptoms set the ceiling again.

Rerun (cached), `D=data/evidence/alzheimers`:

    IDS=intercellularTauTransmissionViaExtracellularVesicles__neurofibrillaryTangles,corticalAndEntorhinalNeuronalLoss__cerebralCorticalAtrophy,corticalStructuralConnectivityDegeneration__cerebralCorticalAtrophy
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/alzheimers_symptom_links.json \
        --ids $IDS --out $D/symptoms --lean BioLean/Lib/Diseases/Alzheimers/SymptomStatements.lean \
        --searcher-model opus --extractor-model opus --checker-model opus --rejected $D/symptoms-rejected.tsv \
        --recheck $D/symptoms-opus-combined --keep-earlier --max-papers 0 --full-text pmc --link-workers 3
    # merge the 3 links' fresh rows into $D/symptoms-opus-combined/marks.tsv, then:
    uv run python scripts/evidence/link_evidence.py review --links data/evidence/alzheimers_symptom_links.json \
        --out $D/symptoms --recheck $D/symptoms-opus-combined --rejected $D/symptoms-rejected.tsv \
        --lean BioLean/Lib/Diseases/Alzheimers/SymptomStatements.lean
    uv run python scripts/diseases/skeleton_chains.py data/evidence/alzheimers_links.json \
        BioLean/Lib/Diseases/Alzheimers/Statements.lean BioLean/Lib/Diseases/Alzheimers/Chains.lean \
        data/evidence/alzheimers_symptom_links.json BioLean/Lib/Diseases/Alzheimers/SymptomStatements.lean

## G3.21a-d-f-a: Alzheimer's, a substantia nigra neuron loss node for the extrapyramidal signs and parkinsonism

**Alzheimer's symptoms 13 to 15 of 43 (30.2 to 34.9 percent): parkinsonism and abnormality of extrapyramidal motor
function join. Steps stay 18 of 31 (58.1). The lowest share moves from symptoms (30.2) to genes, 17 of 51 (33.3
percent).** G3.21a-d-f found the nigral autopsy papers name substantia nigra neuron loss, not the tangles, as the
substrate of the extrapyramidal signs. So both signs now hang off a node for it: tangles -> substantia nigra
dopaminergic neuron loss -> extrapyramidal signs, parkinsonism. The old tangles -> parkinsonism link (1 paper, 39367741)
is gone; 39367741 is read again on the new link. Tangles -> extrapyramidal signs stays, contested, so its quote for
and its quote against stay visible.

**Step out (TODO rule 4).** HPO has the term: HP:0034694 *Substantia nigra dopaminergic neuron loss* (its definition
says "Degeneration and loss of neurons in the substantia nigra"). It is not on the Alzheimer's checklist, so the node
counts as neither a symptom nor a step; it is a chaining intermediate, as peritoneal metastasis is for colorectal
cancer (G3.21a-l). G3.21a-d-f's note that no import has it was wrong: no import *places* it, but HPO names it.

**Code.** `symptom_placement.HAND_NODE` (new): HPO terms off the checklist that a person adds as intermediates. Each
gets an entity in `SymptomEntities.lean` and its own `HAND` placement (here off Neurofibrillary Tangle Formation), and
other `HAND` entries name it as their agent by its HPO label, so their claims chain through it by `viaPhenotype`. Test:
`test_a_hand_node_stands_between_a_step_and_the_symptoms_placed_on_it`. The links file was spliced by hand (the 3 new
links in, the old parkinsonism link out), not rewritten by `symptom_placement.py links`. That command now also changes
about 40 other links' seed lists, because the cache of earlier quoted papers has grown since G3.21a-d-c. That drift is
left for a run that rereads those links.

**Search (2026-12-18).** Seeds from Europe PMC title and abstract search, for and against alike. `run --keep-earlier
--search-anyway --max-papers 24` on the 4 links (Opus search and extraction, Haiku checker, full text from PMC efetch),
then an Opus check of all 30 quotes (`symptoms-opus-nigra`, appended to `symptoms-opus-combined`). Tangles -> nigral
loss was 1 for and 2 against after that, so 6 more seeds (tau models, nigral tau in parkinsonism, by title search)
were read on the seeds only with Opus as checker. Cost $2.95 + $0.62 + $0.84 = $4.41.

| link | papers read | for (Opus-sound papers) | against (Opus-sound papers) | at the bar? |
|---|---|---|---|---|
| Neurofibrillary Tangle Formation -> substantia nigra neuron loss | 30 + 6 seeds | 2: 17031655, 31689387 (38006313 turned down, a hypothesis sentence) | 2: 40042515, 8766873 | yes, contested |
| substantia nigra neuron loss -> extrapyramidal signs | 29 | 2: 17031655, 15851730 | 1: 9066358 | yes, contested |
| substantia nigra neuron loss -> parkinsonism | 34 | 3: 39367741, 43080189, 42980247 | 0 | yes |
| Neurofibrillary Tangle Formation -> extrapyramidal signs (kept) | 26 | 1: 15851730 | 1: 17031655 | no, contested |

- **Joined: parkinsonism (HP:0001300) and abnormality of extrapyramidal motor function (HP:0002071).** Their chains run
  from Muscarinic M1 Receptor Signaling Loss and from Senescent Cell Accumulation through tangle formation and the
  nigral node, every link at the bar.
- **Tangles -> nigral neuron loss is the weak link, and it is contested.** The quotes for: 17031655 (160 Alzheimer's
  autopsies: "neuronal loss in SN, partly related to tau lesions, is a major pathological substrate of EPS in AD");
  31689387 (a tau-model paper's introduction: in tauopathies "a gradual deterioration of these cells causally related to
  tau abnormalities"). 38006313 ("phosphorylated tau accumulation ... may initiate nigral dopaminergic neurodegeneration")
  was turned down as a hypothesis sentence (CodeRabbit, PR 334), leaving the two above. The quotes against are both
  Alzheimer's autopsy series: 40042515 (635 cases without Lewy bodies: "Tau burden did not explain the nigral neuronal
  loss"; it ties the loss to TDP-43 instead) and 8766873 (nigral neuron loss without nigral Lewy bodies, "regardless of
  whether or not they also had nigral neurofibrillary tangles", was no greater than in controls). So the Alzheimer's
  papers lean against (2 to 1), and the link reaches the bar on 2 general tauopathy papers. A reader who wants only
  Alzheimer's evidence on this link would not count the two signs.
- **Nigral loss -> extrapyramidal signs.** For: 17031655 ("major pathological substrate of EPS in AD", Haiku and Opus)
  and 15851730 ("substantia nigra pathology including ... neuron loss that may account for" the rising prevalence of
  EPS; Opus sound, Haiku association). Against: 9066358 (AD patients "with or without extrapyramidal signs did not show
  neuronal loss in the nigra"; Opus sound, Haiku not).
- **Nigral loss -> parkinsonism.** 39367741 (an Alzheimer's case presenting as Parkinson's disease: nigral "neuronal loss
  ... likely contributed to Parkinsonism features"), 43080189 (argyrophilic grain disease: parkinsonism "induced by the
  loss of dopaminergic neurons in the substantia nigra", two quotes), 42980247 (preserved nigral neurons "may account
  for the absence of parkinsonism", the contrapositive; Opus sound, Haiku not). The strongest Alzheimer's papers,
  40042515 (parkinsonism "correlated with reduced nigral neuron density") and 22367997 (nigral neuronal loss "related
  to" global parkinsonism in 744 elders), were both turned down as association only.
- **Cautions.** No person has checked the marks. Opus was looser than Haiku on 4 of the counted quotes (15851730 twice,
  39367741, 42980247). Two of the three supports for tangles -> nigral loss are not about Alzheimer's.
- **Chain builder fix (G3.21a-d-f-b, folded in after CodeRabbit flagged it).** `skeleton_chains.chains` could root an
  at-the-bar run at a hand node when the link into it was below the bar (`..._bar_from_p_substantiaNigraDopaminergicNeuronLoss`),
  counting both signs with nothing at the bar tying the node to the disease. The bar pass now skips a root that is an
  intermediate phenotype (a `p_` entity with an incoming stated link), so the signs count only when the whole chain,
  the step -> node link included, holds. Test: `test_a_hand_intermediate_below_the_bar_is_never_a_bar_root`.
- **38006313 turned down (CodeRabbit, PR 334).** Its quote is the study's own hypothesis ("We hypothesized that ...
  may initiate nigral dopaminergic neurodegeneration"), not a supporting result, so it no longer carries observational
  weight. Tangles -> nigral loss keeps the bar on 17031655 (Alzheimer's) and 31689387 (a tauopathy review); the
  Alzheimer's autopsy evidence still leans against (40042515, 8766873).

Rerun (cached):

    D=data/evidence/alzheimers
    IDS=neurofibrillaryTangleFormation__substantiaNigraDopaminergicNeuronLoss,substantiaNigraDopaminergicNeuronLoss__abnormalityOfExtrapyramidalMotorFunction,substantiaNigraDopaminergicNeuronLoss__parkinsonism,neurofibrillaryTangleFormation__abnormalityOfExtrapyramidalMotorFunction
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/alzheimers_symptom_links.json \
        --ids $IDS --out $D/symptoms --lean BioLean/Lib/Diseases/Alzheimers/SymptomStatements.lean \
        --searcher-model opus --extractor-model opus --checker-model haiku --rejected $D/symptoms-rejected.tsv \
        --keep-earlier --search-anyway --max-papers 24 --link-workers 4 --workers 2
    # $D/symptoms-opus-nigra/all-quotes.tsv: the 4 links' rows of $D/symptoms/marks.tsv
    uv run python scripts/evidence/link_evidence.py check --links data/evidence/alzheimers_symptom_links.json \
        --ids $IDS --quotes $D/symptoms-opus-nigra/all-quotes.tsv --out $D/symptoms-opus-nigra \
        --checker-model opus --workers 4
    # append $D/symptoms-opus-nigra/marks.tsv (no header) to $D/symptoms-opus-combined/marks.tsv; then the 6 new seeds:
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/alzheimers_symptom_links.json \
        --ids neurofibrillaryTangleFormation__substantiaNigraDopaminergicNeuronLoss --out $D/symptoms \
        --lean BioLean/Lib/Diseases/Alzheimers/SymptomStatements.lean --searcher-model opus --extractor-model opus \
        --checker-model opus --rejected $D/symptoms-rejected.tsv --recheck $D/symptoms-opus-combined \
        --keep-earlier --max-papers 0 --workers 2
    # append its 5 new rows to symptoms-opus-nigra and symptoms-opus-combined; then review and skeleton_chains.py
    # exactly as in G3.21a-d-c

## G3.21a-d-i-d: PLCG2 tie-break; all 3 quotes stand, PLCG2 joins step 5 (genes 17 -> 18 of 51), with 2 refuting papers

**Alzheimer's genes 17 -> 18 of 51 (33.3 -> 35.3 percent). The lowest share is now symptoms, 15 of 43 (34.9 percent;
it was genes at 33.3).** PLCG2 joins step 5 (Neuroinflammation) on 3 supporting papers. The link is contested: 2 papers
also carry a sound quote against it.

**The tie-break (Fable 5.2).** Each quote was read against its paper's cached text (abstract only for 32514138, which
has no open full text) and the link's meaning, before reading either earlier verdict. The rule applied is the link's
own: the quote names the gene or protein and the step, and says that changing the gene changes the step. D5's test
(the quote names the item itself, not a broader term) was applied to the step.

| quote | paper | verdict | why |
|---|---|---|---|
| G-PLCG2-01 "Independent of TREM2, PLCγ2 also signals downstream of Toll-like receptors to mediate inflammatory responses." | 32514138 (human iPSC microglia, abstract) | sound | Names the protein and the direction. The paper's title calls PLCγ2 "required for ... the inflammatory response in human microglia". "Inflammatory responses" of microglia names the step Neuroinflammation; it does not say cytokine. Sound quotes on the same target text for TREM2 and CD33 name it the same way ("neuroinflammation", "TLR-mediated inflammatory responses"). |
| G-PLCG2-05 "Apart from Trem2-dependent signaling, Plcγ2 mediates inflammatory responses and cytokine production through Toll-like receptors [6, 18]." | 32917267 (full text) | sound, as a review sentence | Names the protein, cytokine production and the direction. It is a background sentence, and its reference 6 is 32514138, so it is not independent of that paper. Its own data agree: P522R "potentiates the primary function of Plcγ2" and the knock-in macrophages release more TNFα, IL-6 and IL-1β. Study type set to review (the rerun had it as animal). |
| G-PLCG2-09 "Taken together, these results show that the protective P522R variant sensitizes MGLs to LPS stimulation, resulting in an enhanced inflammatory response, while partial loss of function (PLCG2M28L) leads to a generally blunted immune response." | 41066163 (human iPSC microglia, full text) | sound | The quote itself names the direction of the change (partial loss of function lowers the response). The P522R half is the stronger one in context: the paper calls P522R mildly hypermorphic, and IL-6, IL-8, IL-12p40 and TNFα rise after LPS. The M28L fall is in IL-3, IL-9, IL-17A, IL-27 and TGF-α. |

**The two earlier verdicts did not disagree on the same reading.** The board said one Opus recheck turned down the
same 3 quotes that a later one accepted. The marks say otherwise. G-PLCG2-01 and -05 were turned down by Haiku in
G3.17d-a and never reached Opus, because Opus rechecked only Haiku-sound quotes. The 41066163 quote Opus turned down
then was a different sentence from the abstract (G-PLCG2-03, "PLCG2 P522R microglia showed elevated cytokine
secretion"), rejected because it does not say which way P522R changes the protein. That rejection stands. G-PLCG2-09
is a full-text sentence that names the direction, so accepting it is consistent with rejecting -03.

**Against the link (landed with it, each one Opus draw, read here in context and kept).**
- 41066163, G-PLCG2-10: "The response of PLCG2KO MGLs to LPS stimulation was more similar to PLCG2WT MGLs, with the
  exception of increased CCL2 secretion." The full knockout did not lower cytokine secretion. The same paper still
  concludes that loss of PLCG2 "leads to an attenuated inflammatory response", so it argues both ways.
- 41507916 (review, figure legend), G-PLCG2-11: "the loss-of-function variant (PLCG2 M28L) confers risk by causing
  impaired Aβ clearance and the release of pro-inflammatory cytokines (TNF − α), thereby inducing neuroinflammation."

Papers that count as independent primary support are 32514138 and 41066163, which is the bar of 2. No person has
checked the marks.

**How it was recorded.** `docs/g3-joins.md` had no earlier tie-break to copy, so this follows the hand-recheck
pattern (`symptoms-opus-hand`): the 3 verdicts are rows in `data/evidence/alzheimers/joins-tiebreak/marks.tsv`
(checker `claude-fable-5-2`), applied by `review --recheck`. The PLCG2 rows themselves come from the G3.15k-c rerun,
repeated here from the cache (0 new model calls, $0).

**Found on the way.** `joins-opus-combined/marks.tsv` still holds 2 refuting verdicts for G-TREM2 (39308178, on
vascular amyloid) from when TREM2 sat on step 8. A recheck is keyed by link, paper and quote, so
`review --recheck joins-opus-combined` now writes them onto the step 5 link as refutes of neuroinflammation, which
they are not. G3.21a-d-i-c's review left `--recheck` out; this one uses only the tie-break folder (Ready,
G3.21a-d-i-e).

Rerun (cached):

    D=data/evidence/alzheimers/joins
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/alzheimers_join_links.json \
        --ids G-PLCG2 --out $D --full-text pmc --keep-earlier --max-papers 24 \
        --searcher-model opus --extractor-model opus --checker-model opus --link-workers 3 --workers 3 \
        --rejected $D/rejected.tsv --lean BioLean/Lib/Diseases/Alzheimers/JoinStatements.lean
    uv run python scripts/evidence/link_evidence.py review --links data/evidence/alzheimers_join_links.json \
        --out $D --recheck data/evidence/alzheimers/joins-tiebreak --rejected $D/rejected.tsv \
        --lean BioLean/Lib/Diseases/Alzheimers/JoinStatements.lean
    uv run python scripts/diseases/render_joins.py data/evidence/alzheimers_join_links.json \
        BioLean/Lib/Diseases/Alzheimers/JoinStatements.lean BioLean/Lib/Diseases/Alzheimers/Joins.lean

## G3.21a-d-i-e: stale recheck verdicts; a recheck now records the statement it judged

**The 2 stale TREM2 rows are gone, and a recheck can no longer land on a link that has moved.** G3.21a-d-i-d found
that `joins-opus-combined/marks.tsv` held 2 Opus refutes for G-TREM2 (39308178, "Loss of Trem2 led to a dramatic
decrease in CAA") judged when TREM2 sat on step 8 (vascular amyloid). A recheck is keyed by link, paper and quote, so
`review --recheck joins-opus-combined` turned both rows of the step 5 (neuroinflammation) link from not sound to sound
refutes. Checked on a scratch copy: with the old file both rows flip; with the fix no verdict in `alzheimers/joins`
changes, for either `joins-opus-combined` or `joins-tiebreak`. Alzheimer's shares do not move (no review was rerun).

**Fix.** The 2 rows are taken out of `joins-opus/marks.tsv` (the check run they came from) and
`joins-opus-combined/marks.tsv`, as G3.17q did for GPNMB, HIP1R and RAB29. `joins-opus/summary.json` still lists the
run's TREM2 entry: it is that run's record of cost and counts.

**Guard.** `link_evidence.py` now writes a `statement` column on each marks row (agent, effect and target, as the
summary's `statement`), and `load_recheck` leaves out, and names on stderr, any recheck row whose statement is not its
link's statement now. Rows written before this have no statement and apply as before; the column is written only when
some row has one, so rewriting an older marks file does not change every line. Test:
`test_a_recheck_of_a_link_since_moved_is_not_applied`.

**Scan of every disease.** The rows carry no statement yet, so each folder's `summary.json` statement was compared with
the links files now, and every hit read by hand. `summary.json` is not a reliable record of each row: a later check
into the same folder adds rows without rewriting other links' entries.

| folder | link | summary says | now | rows (sound) | finding |
|---|---|---|---|---|---|
| alzheimers/joins-opus (and -combined) | G-TREM2 | lowers vascular amyloid | lowers neuroinflammation | 2 (2) | **stale; removed here** |
| parkinsons/joins-opus | G-GPNMB | raises MAPK | lowers MAPK | 15 (11) | rows already re-judged against the new sign (G3.17q); only the summary is old |
| parkinsons/joins-opus | G-RAB29 | raises mitochondrial function | raises autophagy-lysosome function | 7 (2) | as GPNMB: re-judged on the new step |
| rheumatoid_arthritis/joins-opus | G-EOMES | raises synovial heterogeneity | raises cytokine production | 5 (4) | judged on the old step; G3.4c reread the 3 sound supports by hand for the move and rejected the refute (`joins/rejected.tsv`); EOMES-17's recheck reason is the old step's |
| rheumatoid_arthritis/joins-opus-g3.8s | G-CLNK | raises synovial heterogeneity | raises autoimmune response | 1 (0) | old step, not sound; harmless |
| friedreich_ataxia/check | 3 step links | lowers | raises | 34 (11) | not applied to any marks; reasons read as the current sign |
| type_2_diabetes/steps-opus | adipose inflammation -> FATP1 uptake | raises | lowers | 2 (2) | not applied to any marks (`steps` has no row carrying it) |

No other folder's summary disagrees with its links. Not covered: the immune-cell folders (two votes, never passed to
`--recheck`, G2.20a), old experiment folders (`parkinsons/dismech`, `parkinsons/g3.6`) whose links are gone, and the 3
hand-built folders with no summary (`alzheimers/joins-tiebreak`, `joins-opus-combined`, `symptoms-opus-combined`),
whose rows match other folders' rows by link, paper and quote and so were read through them.

## G3.21a-d-i-h: Alzheimer's, MPO joins step 6 on seeded mechanism papers (genes 18 -> 19 of 51, floor to symptoms)

**Alzheimer's genes 18 -> 19 of 51 (35.3 -> 37.3 percent); genes were the floor, so the disease's lowest share rises
35.3 -> 37.2 percent, now set by symptoms (16 of 43, 37.2)** (`g3.py --disease alzheimers`: symptoms 37.2, genes 37.3,
steps 61.3, treatments 100.0). MPO (myeloperoxidase) was one sound paper short on step 6 (Oxidative Stress) after
`G3.21a-d-i-b` (1 sound, 42677254). It joins on three more sound mechanistic/review papers found by seeding, not by
relevance search.

**Step out (rule 4) — seed source.** The task advised testing ClinGen/GWAS/PubTator3 seeds or seeding known papers
(`G3.26`, `G3.27`; `G3.12r-c` found seeding beats relevance search) before grinding. PubTator3's relation bulk file is
not on this machine and its live relations API returned `[]` for MPO + Alzheimer's (MESH D000544), so neither import
was usable here. Instead a direct Europe PMC title search (G3.28: now `scripts/evidence/sentence_search.py search`; `TITLE:(myeloperoxidase) AND (brain OR neuron* OR astrocyte*
OR microglia* OR Alzheimer*)`, cited-count order, no model) surfaced the brain-MPO mechanism literature; the six most
on-target PMIDs were spliced into the link's `seed_pmids` and read seeds-only (`--max-papers 0 --keep-earlier`), Opus
searcher/extractor/checker, full text from NCBI PMC. Cost ~$0.43.

| gene | step / sign | papers read | sound for (distinct papers) | sound against | result |
|---|---|---:|---:|---:|---|
| **MPO** | #6 Oxidative Stress, *raises* | 6 seeds | 4 (`42677254`, `19059911`, `16014720`, `32508671`) | 0 | **joins (established)** |

- **The four supports.** `42677254` (kept, 2026: "Excessive MPO activity has been shown to enhance ROS generation and
  promote neuronal injury"); `19059911` (Maki 2009: "aberrant huMPO expression in astrocytes leads to a specific pattern
  of phospholipid peroxidation and neuronal dysfunction contributing to AD"); `16014720` (MPO ablation in the MPTP
  Parkinson's model: MPO-specific biomarkers 3-chlorotyrosine and HOCl-modified proteins increase in the brains of
  MPTP-injected mice — a brain neurological model, which the link's `meaning` admits); `32508671` (2020 review quoting
  Yu et al. 2016: the MPO inhibitor KYC "attenuated oxidative and nitrative damage in the cortex of ischemic core").
- **Three seeds gave no sound quote.** `15255951` (neuronal MPO increased in AD) is expression-only; `21880720` (MPO
  inactivators) and `35331340` (neutrophil-vascular MPO accumulation) name MPO and oxidative stress but hedge or state
  accumulation rather than a causal step.
- **Seeding worked where relevance search had stalled.** `G3.21a-d-i-b` read 24 relevance-ranked papers for MPO and
  found only one sound quote; one targeted title search plus a seeds-only run found three more for ~$0.43. Same lesson
  as `G3.12r-c`: when the mechanism is named in the title literature, seed the papers, do not re-rank by relevance.
- **Cautions.** No person has checked the marks. One support (`16014720`) is a Parkinson's/MPTP brain model, not an
  Alzheimer's model; one (`32508671`) is a review quoting a stroke-model primary. `paper_versions.py`: no preprint and
  no title twin among the new PMIDs.
- **What moves the headline next.** Symptoms are the floor again at 16 of 43 (37.2); the 22 mapped-but-uncovered HPO
  terms read as correlates of regional pathology (`G3.21a-d-i-h`, Ready), so they are low yield. The remaining
  one-short genes are PILRA (step 1) and EPHA1 (step 8, contested); the same seed-the-mechanism route could try them,
  but neither moves the headline now that symptoms set the floor.

Rerun (cached), `D=data/evidence/alzheimers/joins`:

    uv run python scripts/evidence/link_evidence.py run --links data/evidence/alzheimers_join_links.json \
        --ids G-MPO --out $D --full-text pmc --keep-earlier --max-papers 0 \
        --searcher-model opus --extractor-model opus --checker-model opus --workers 3 \
        --rejected $D/rejected.tsv --lean BioLean/Lib/Diseases/Alzheimers/JoinStatements.lean
    # append G-MPO rows of $D/marks.tsv to $D/../joins-opus-combined/marks.tsv, then:
    uv run python scripts/evidence/link_evidence.py review --links data/evidence/alzheimers_join_links.json \
        --out $D --recheck $D/../joins-opus-combined/marks.tsv --rejected $D/rejected.tsv \
        --lean BioLean/Lib/Diseases/Alzheimers/JoinStatements.lean
    uv run python scripts/diseases/render_joins.py data/evidence/alzheimers_join_links.json \
        BioLean/Lib/Diseases/Alzheimers/JoinStatements.lean BioLean/Lib/Diseases/Alzheimers/Joins.lean

## G3.17g-a-next-3: MS and T1D one-short genes, seed the mechanism (T1D IL10 joins, MS three do not)

**Type 1 diabetes genes 2 -> 3 of 31 (6.5 -> 9.7 percent); genes are T1D's floor, so its lowest share rises 6.5 ->
9.7 percent. Multiple sclerosis unchanged: genes 1 of 15 (6.7 percent), still its floor.** Each of the five one-short
genes (MS CBLB, GATA3, TNFSF14; T1D CTSH, IL10) had exactly one sound supporting paper after the PMC full-text rerun
(G3.17g-a-next-2 genes, PR 307). Applied the G3.21a-d-i-h / G3.15ah-e route: a Europe PMC title search for the gene's
mechanism on its step, the on-target PMIDs spliced into the link's `seed_pmids`, read seeds-only (`--max-papers 0
--keep-earlier`) with Opus searcher/extractor/checker, full text from NCBI PMC.

| gene | step / sign | seeds added | new sound support | result |
|---|---|---|---|---|
| **T1D IL10** | #6 Autoimmune Destruction of Beta Cells, *lowers* | 8181185, 8145050, 9463404 | 1 (`8181185`) | **joins (contested, counts)** |
| T1D CTSH | #6, *lowers* | 32814070 | 0 | stays one short (1: `39470488`) |
| MS CBLB | #1 Demyelination, *lowers* | 10646608, 20668237, 15308098, 18227156 | 0 | stays one short (1: `36185364`) |
| MS GATA3 | #1, *raises* | 21638273, 39080124 | 0 | stays one short (1: `37449212`) |
| MS TNFSF14 | #1, *raises* | 10754304, 12070288, 11748260, 19426226 | 0 | stays one short (1: `23720813`) |

- **IL10 joins.** `8181185` (1994, "Recombinant human IL-10 prevents the onset of diabetes in the nonobese diabetic
  mouse"): giving IL-10 to NOD mice "reduced the severity of insulitis, prevented cellular infiltration of islet cells,
  and promoted normal insulin production by beta cells" -- a NOD (T1D) model naming the step, so Opus kept it. With the
  earlier `25998958` that is 2 distinct supports; the one sound refute (`7696210`, transgenic islet IL-10 enhances
  insulitis) leaves IL10 contested, which counts as IL7R does. The seeded against-paper `8145050` (islet-produced IL-10
  accelerates destruction) was marked sound=no (its target is diabetes onset, not the autoimmune-destruction step).
- **Why the MS genes do not join.** Their link `meaning` is strict -- the quote must name "autoreactive T cell
  activation that drives demyelination" (or MS/EAE), with no "in general" admission (unlike Alzheimer's MPO or Rett
  bradykinesia, whose meanings admitted general brain/PD sentences). The seeded papers are all first-rate *general*
  T-cell / autoimmunity mechanism papers (Cbl-b restrains lymphocyte activation and autoimmunity; LIGHT costimulates
  T-cell proliferation; GATA3 drives Th2), and Opus rejected every one for not naming the MS/demyelination end. The
  field's MS/EAE-specific causal papers for these three genes are already the single sound support each had. CTSH is the
  same: `32814070` (cathepsin H protects insulin-secreting INS-1 cells from cytokine-induced apoptosis) was rejected
  full-text because its target is cultured cells, not the autoimmune-destruction step.
- **Lesson.** The seed-the-mechanism route lifts a gene only when the mechanism literature names the disease-specific
  step. For these four it does not: the strict step meaning blocks the general papers, and no second MS/EAE (or T1D
  beta-cell) causal paper exists in the open set. The next lever for the MS genes is a `meaning` that admits general
  T-cell-activation evidence (a rule decision, not a search), not more seeding.
- **Cautions.** No person has checked the marks. IL10's support is a 1994 NOD study; the link is genuinely dual
  (systemic IL-10 protective, local pancreatic IL-10 harmful), hence contested. The second support `8181185` is
  insulitis-framed ("reduced the severity of insulitis, prevented cellular infiltration of islet cells, and promoted
  normal insulin production by beta cells") and the Opus checker called it a borderline call, since the quote does not
  use the word "destruction"; it is kept because there is no separate insulitis step (insulitis is the immune
  infiltration that is step #6 Autoimmune Destruction of Beta Cells) and the already-accepted support `25998958` uses
  the same insulitis framing. Cost ~$0.77 (two seeds-only runs; the `review` step makes no model call).

Rerun (cached). For T1D (`L=data/evidence/type_1_diabetes`, `M=BioLean/Lib/Diseases/Type1Diabetes`) use
`--ids G-IL10,G-CTSH`; for MS (`L=data/evidence/multiple_sclerosis`, `M=BioLean/Lib/Diseases/MultipleSclerosis`) use
`--ids G-CBLB,G-GATA3,G-TNFSF14` and the MS `build`/`g3.py` targets:

    # seeds added to ${L}_join_links.json by hand from the Europe PMC title searches above
    uv run python scripts/evidence/link_evidence.py run --links ${L}_join_links.json \
        --ids G-IL10,G-CTSH --out $L/joins-seed3 --full-text pmc --keep-earlier --max-papers 0 \
        --searcher-model opus --extractor-model opus --checker-model opus --workers 3 \
        --rejected $L/joins/rejected.tsv --lean $M/JoinStatements.lean
    # the new rows of $L/joins-seed3/marks.tsv are merged (dedup by link,pmid,quote) into $L/joins-opus/marks.tsv, then:
    uv run python scripts/evidence/link_evidence.py review --links ${L}_join_links.json --out $L/joins-opus \
        --lean $M/JoinStatements.lean --rejected $L/joins/rejected.tsv
    uv run python scripts/diseases/render_joins.py ${L}_join_links.json $M/JoinStatements.lean $M/Joins.lean
    uv run python scripts/diseases/render_step_chains.py --steps ${L}_links.json $M/StepStatements.lean \
        --joins ${L}_join_links.json $M/JoinStatements.lean --out $M/Chains.lean --treatments
    scripts/dev/lake.sh build BioLean.Lib.Diseases.Type1Diabetes.Chains   # MultipleSclerosis.Chains for the MS run
    uv run python scripts/coverage/g3.py --disease type_1_diabetes        # multiple_sclerosis for the MS run
## G3.28: the PMC full-text sentence search as one script

G3.15ag, G3.15p-gaucher-next-d, -e, -f, G3.15ah-b, e and G3.21a-d-g, i-h each wrote a throwaway search: a Europe PMC
query (full-text co-mention, proximity, or `TITLE:`), each hit's full text from NCBI PMC `efetch`, keep sentences that
name both ends of a link. It is now `scripts/evidence/sentence_search.py`. Searches and full texts go through
`link_evidence.py`'s cache, so a rerun reads no network; full texts come one at a time (NCBI answers 429 above about 3
requests a second without `NCBI_API_KEY`).

    # 1. find: every --term (a regex, case ignored) must match a kept sentence; title, abstract and body are read
    uv run python scripts/evidence/sentence_search.py search \
        --query '("bone infarct" OR "bone infarction" OR "bone infarcts" OR osteonecrosis OR "avascular necrosis" OR "bone crisis") AND (fever OR pyrexia OR febrile) AND OPEN_ACCESS:y AND HAS_FT:y' --n 500 \
        --query '("bone crisis" OR "bone crises" OR "pseudo-osteomyelitis") AND fever AND OPEN_ACCESS:y AND HAS_FT:y' --n 300 \
        --term 'infarct\w*|osteonecros\w*|avascular necrosis|bone cris[ie]s|pseudo-?osteomyelitis' \
        --term 'fever|pyrexia|febrile' --out /tmp/fever.tsv
    # 2. read the TSV (pmid, pmcid, year, where, title, sentence); pick the papers closest to a causal statement
    # 3a. a symptom link: add them to HAND_SEEDS in symptom_placement.py, then rewrite that link alone
    uv run python scripts/diseases/symptom_placement.py links gaucher_disease --ids boneInfarction__fever
    # 3b. any other links file (skeleton, joins): splice them into the link's seed_pmids
    uv run python scripts/evidence/sentence_search.py seed --links data/evidence/X_links.json --id LINK 123 456
    # 4. the seeds-only run: link_evidence.py run ... --ids LINK --max-papers 0 --keep-earlier

`links --ids` (the QUALITY.md item from -f's Carbon review) rewrites only the named links; a rewritten link keeps its
seeds and gains only its new `HAND_SEEDS`, so the drift in other links' cached "earlier quoted papers" no longer forces
a hand splice. Rerun on Gaucher with `--ids boneInfarction__fever`, the committed file comes back byte for byte.

**Proof: -f's search, rerun.** The command above (step 1) gives 81 sentences in 66 papers of 531 (529 with full text),
against -f's 79 in 64 of 539; 7.4 minutes uncached, most of it the two 500- and 300-hit Europe PMC searches. It finds 4
of -f's 5 new seeds (39113817, 26623213, 42119458, 21490766). The fifth, 41002771 (sickle cell fat embolism, no quote
in -f), has no sentence naming an infarct term and fever together; -f's reader chose it on a crisis-and-fever sentence.
The Rett -e title query (above, G3.15ah-e) reruns as 40 papers, 6 with full text, 13 sentences in 6 papers with a causal
verb term; it finds 37847966's quoted sentence and 27196975 by title, but not 40966690, which -e must have found
another way.


## G3.15p-ald: adrenoleukodystrophy, placed symptoms read from earlier papers

**Adrenoleukodystrophy symptoms 5 to 10 of 92 (5.4 to 10.9 percent), still its lowest share.** Gene 1 of 1, treatment
1 of 1, steps 9 of 10 as before (gonadal dysfunction still reaches no symptom). The G3.15c route, plus a hand
placement round read against the G3.23 proposer, plus the G3.28 sentence search for one link.

**Placements.** The file held 11 HPO-import placements (G3.15ad wrote them, unread); 3 have seed papers (spasticity,
spastic paraplegia, primary adrenal insufficiency), 8 have none and were not read. `symptom_proposer.py
adrenoleukodystrophy` ranked steps for the 76 terms no import places. I placed the 9 most likely to have a causal
sentence by hand (`HAND`); the proposer's top step is mine for 8 of 9 (hemiparesis: it ranks the spinal cord step
first, I put it under inflammatory cerebral demyelination, which is not in its top 3). Its scores near 0 (visual
loss, the fatty-acid lab terms) mean no fit, as G3.23-a found. One meaning edited ("acth" to "ACTH").

**Seeds-only read** (Opus extraction, Haiku check, Opus recheck of every quote; 11 links with seeds):

| | quotes | links with a sound quote |
|---|---|---|
| Opus sound | 7 of 22 | 5 of 11 |
| kept after the lead's D5 audit | 4 | 3 (3 symptoms) |

- **Joined (3):** primary adrenal insufficiency, "involvement of the adrenal cortex may lead to the development of
  primary adrenal insufficiency" (43090903, leukodystrophies) and "primary AI (PAI), resulting from intrinsic adrenal
  dysfunction" (42996728); decreased circulating cortisol level, "adrenal cortex shrinkage, leading to markedly
  decreased cortisol production" (40428412; HPO exact synonym, hedged "is thought to"); bowel incontinence, "AMN is
  characterized by dying-back axonopathy, leading to ... bladder and bowel incontinence" (41373793).
- **Turned down by hand (3), D5** (`symptoms-rejected.tsv`): two paraparesis quotes (30050403, 41139997) and one spastic
  paraplegia quote (30050403) say "spastic paraparesis", a narrower term than paraparesis (HP:0002313 is_a HP:0002385)
  and not spastic paraplegia (G3.15x's line). Paraparesis counts beside the share, by inheritance.
- **No sound quote:** spasticity, spastic gait, dementia, hemiparesis, neurogenic bladder (lists of AMN or CALD
  features, "characterized by", never a cause). Atrophy of the spinal cord has no seed paper.

**Sentence search (G3.28)** for the two closest misses, raised ACTH and neurogenic bladder (both general physiology):

- **ACTH joins.** A full-text search for primary adrenal insufficiency with raised ACTH and feedback (150 papers, 31
  sentences) gave 3 seeds; read with `--paragraphs 20 --batch 3`, since the default 6 paragraphs missed the sentences.
  Kept: "primary adrenal insufficiency is characterised by elevated serum ACTH due to loss of negative feedback"
  (42898843), "PAI is characterized by adrenal failure, leading to insufficient cortisol secretion and increased ACTH
  levels" (34489864), and a drug study's "adrenocortical suppression, which triggers a feedback plasma ACTH increase"
  (42082491).
- **Neurogenic bladder does not.** The search found spinal cord injury and compression sentences (41732267: "arises
  from the disruption of descending neural pathways"; 42907954, Morquio compression myelopathy), but the extractor
  quoted none of them for the AMN axonopathy, even at 20 paragraphs a paper.

**Mapping row (free).** HP:0008167 "Very long chain fatty acid accumulation" is skeleton step 2 by name, reached by the
sound link from the ABCD1 transport defect (`g3.step_symptom_reached`, as alpha-mannosidosis HP:0034712). HP:0003455
(elevated circulating *long* chain fatty acid) is not mapped: a different class under D5.

**Cautions.** Every join rests on reviews or general sentences, two on one paper each (cortisol, bowel incontinence).
The ACTH and adrenal insufficiency quotes are general endocrinology, not adrenoleukodystrophy. No person has checked the
marks. Cost about $3.50 in model calls, no paid search.

    uv run python scripts/diseases/symptom_proposer.py adrenoleukodystrophy --out /tmp/ald_prop.tsv
    uv run python scripts/diseases/symptom_placement.py links adrenoleukodystrophy   # then read every meaning
    D=data/evidence/adrenoleukodystrophy; IDS=<the 11 seeded links: 9 G3.15p-ald hand, spasticity, spastic paraplegia, PAI>
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/adrenoleukodystrophy_symptom_links.json \
        --ids $IDS --out $D/symptoms --lean BioLean/Lib/Diseases/Adrenoleukodystrophy/SymptomStatements.lean \
        --searcher-model opus --extractor-model opus --checker-model haiku --rejected $D/symptoms-rejected.tsv \
        --max-papers 0 --link-workers 3 --workers 2
    # ACTH and neurogenic bladder, after their HAND_SEEDS (sentence_search.py) and `links --ids`:
    uv run python scripts/evidence/link_evidence.py run ... --ids <the two> --keep-earlier --max-papers 0 \
        --paragraphs 20 --batch 3 --checker-model opus
    cp $D/symptoms/marks.tsv $D/symptoms-opus/all-quotes.tsv
    uv run python scripts/evidence/link_evidence.py check --links data/evidence/adrenoleukodystrophy_symptom_links.json \
        --quotes $D/symptoms-opus/all-quotes.tsv --out $D/symptoms-opus --checker-model opus --workers 4   # no --ids
    uv run python scripts/evidence/link_evidence.py review --links data/evidence/adrenoleukodystrophy_symptom_links.json \
        --out $D/symptoms --recheck $D/symptoms-opus --rejected $D/symptoms-rejected.tsv \
        --lean BioLean/Lib/Diseases/Adrenoleukodystrophy/SymptomStatements.lean
    uv run python scripts/diseases/skeleton_chains.py data/evidence/adrenoleukodystrophy_links.json \
        BioLean/Lib/Diseases/Adrenoleukodystrophy/Statements.lean BioLean/Lib/Diseases/Adrenoleukodystrophy/Chains.lean \
        data/evidence/adrenoleukodystrophy_symptom_links.json \
        BioLean/Lib/Diseases/Adrenoleukodystrophy/SymptomStatements.lean
