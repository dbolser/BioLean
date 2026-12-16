# Disease skeletons from DisMech (task G3.3)

Run 2026-12-12 on DisMech commit `6785e66` (the commit pinned by G3.1). Not checked by a person.

A skeleton is a DisMech disease file turned into Lean with nothing of ours added: one entity per
step, one link per DisMech link, with no sign and no belief. It is the starting point for the
signs (G3.4) and the evidence search (G3.5).

## Result

| | 20 diseases | 10 large | 10 small |
|---|---:|---:|---:|
| modules that compile | 20 of 20 | 10 of 10 | 10 of 10 |
| steps | 290 | 167 | 123 |
| steps with an ontology id | 106 (37 percent) | 58 | 48 |
| steps with a local id | **184 (63 percent)** | 109 | 75 |
| of those: DisMech gives no process, function or chemical term | 82 | 32 | 50 |
| of those: DisMech gives several and singles none out | 102 | 77 | 25 |
| links (all unsigned) | 536 | 274 | 262 |
| links to a step / to a symptom / to something else | 318 / 216 / 2 | 191 / 83 / 0 | 127 / 133 / 2 |
| links with no cited paper | 187 (35 percent) | 76 | 111 |
| cited papers kept as candidates (PMIDs) | 433 | 263 | 170 |
| symptoms; of those with no ontology id (local id) | 364; 5 | 149; 4 | 215; 1 |
| genes (HGNC) | 147 | 134 | 13 |
| `genetic` entries with no HGNC id, left out | 10 | 5 | 5 |

Per disease: `data/diseases/skeletons.tsv`. Each module pins its own row with `#guard`, so the
table cannot drift from the Lean.

The 20: every large disease (all ten have a DisMech file; coronary artery disease and colorectal
cancer use a subtype's file, as G3.1 recorded) and ten small ones, the first in `small.tsv` of each
kind: four inborn errors of immunity, three A-level diseases, three single-gene diseases.

G3.12d (2026-12-12) added three small diseases by name (`SMALL_ADDED`), the nearest of G3.12b's complete
checklists: atypical hemolytic uremic syndrome (8 steps, 19 links, 12 to a symptom, 9 cited papers),
sickle cell disease (7 steps, 33 links, 22 to a symptom, no cited paper) and hemophilia A (6 steps, 19
links, 15 to a symptom, 10 cited papers). All 23 compile; the tables above are still G3.3's 20.

G3.15 (2026-12-13) added the 8 single-gene diseases Dan's D3 swapped onto the small list, also by name:
Gaucher disease, Fabry disease, alpha-mannosidosis, achondroplasia, Rett syndrome, adrenoleukodystrophy,
cystinosis and Friedreich ataxia (91 steps, 359 links; per disease in `skeletons.tsv`). All 31 compile.

## What the numbers mean

- **The compile rate measures the converter, not the biology.** The output is structured data, so
  100 percent is what it should be. Nothing was dropped to get there.
- **The local-id count is the finding.** DisMech's terms annotate a step ("this step involves
  these processes, in this cell"); they do not name it. A step gets an ontology id here only when
  DisMech gives exactly one process, function or chemical term. Taking the first of several would
  lower the local count from 184 to 82, but would call "Striatal Dopamine Deficiency" and
  "dopamine secretion" the same thing.
- **An ontology id is not yet a good id.** I read the 14 Parkinson's steps that got one: 7 name the
  normal process the step is about (norepinephrine secretion for "Deficient Norepinephrine Release
  on Standing"), 4 are the right process without the protein (inclusion body assembly for four
  alpha-synuclein steps), 3 do not name the step (dopamine biosynthetic process for "Dopaminergic
  Neuron Loss"). One reader, one disease. Choosing the normal term for each step is part of G3.4.
- **No two steps share an id.** In the first run four did (two in multiple sclerosis, two in Netherton
  syndrome), and by G3.15d eight (aHUS's renal and extrarenal thrombosis steps, both blood coagulation, and Gaucher's
  too): the one term and its context did not tell them apart. Since G3.15d, `step_terms.tsv` keeps the term on at
  most one of them and makes the rest local; `shared_ids` is 0 in every skeleton, and the tests hold it there.
  Nor does a step share its term with a biomarker (G3.4c): rule 4.

## The rules

1. **Step.** Exactly one term across `biological_processes`, `pathways`, `molecular_functions`
   and `chemical_entities`: the step is that term, placed in its cell type and site when DisMech
   gives exactly one of each (`Entity.inCtx`). Otherwise a local id, `BIOLEAN:<disease>.<step>`,
   of kind phenotype (as program 12 did for basal ganglia circuit dysfunction). A local id too when
   the one term is marked only `DYSREGULATED` or `ABNORMAL` (grounding `.undirectedTerm`): that says the
   process is disordered, not which way it moves, so the step is not the process ("Blood-brain barrier
   dysfunction" is not extracellular matrix organization; PR 132 review). A local id too (grounding
   `.relatedTerm`) when a person judged the one term a related process, not the step
   (`data/diseases/step_terms.tsv`, one row and reason per step, G3.4b): every step whose one term is
   unmarked has a row, and so does every step whose term another step also takes. Two steps never share
   a term: `convert` stops until the file says which one, if either, the term names (G3.15d). Every term DisMech gives, with
   its modifier (`DECREASED`, `INCREASED`, ...), stays on the step as an annotation. The modifiers are a
   hint for the signs.
   **A gain or a loss is a sign, not an entity (G3.12g).** A step whose one term DisMech marks `INCREASED`,
   `DECREASED` or `GAIN_OF_FUNCTION` is the normal process or activity, not a disease-only copy of it: C3 gain of
   function is alternative pathway complement activation, DGKE loss is diacylglycerol kinase activity in glomerular
   endothelium. The direction goes into the sign of each link (`skeleton_links.py`, `flipped`), as for genes
   (`docs/g3-joins.md`: the statement is about the gene's normal product). A separate entity would cut the step off
   from what acts on the normal process: a drug that blocks complement activation, a gene placed on the term by GO,
   the same process in another disease. The rule fails only for a gain that is a new function rather than more of
   the normal one (a toxic aggregate, a new enzyme activity); such a step does not name the normal term and gets a
   local id by a `step_terms.tsv` row. Of the 82 grounded steps so marked (43 `DECREASED`, 38 `INCREASED`, 1
   `GAIN_OF_FUNCTION`), none needed one for aHUS. G3.4d made 6 local, each a term that is a part, cause or
   consequence of the step rather than the step: alpha-mannosidosis's immune deficiency (innate immune response; its
   quotes cover T-cell and humoral immunity too), Alzheimer's RORB+ entorhinal vulnerability (amyloid fibril
   formation), type 2 diabetes's diacylglycerol accumulation (DAG-dependent kinase activity) and hIAPP toxic oligomers
   (protein homooligomerization, the new-function case), colorectal cancer's liver tropism (cell migration) and
   Chediak-Higashi's accelerated phase (phagocytosis).
2. **Link.** `UnsignedLink`: agent, target, DisMech's link type, candidates. `link.signed s` gives
   the claim once a sign is chosen; `link.statement s text evidence` gives a statement from checked
   evidence. Proved: with no evidence the opinion is vacuous, whatever DisMech cites.
3. **Candidates.** DisMech's PMIDs with DisMech's own "support" or "refute" and its quote. There is
   no function from a candidate to evidence. A citation marked anything other than `SUPPORT` or
   `REFUTE` (DisMech also uses `NO_EVIDENCE` elsewhere in its files) stops the run rather than
   becoming a supporting candidate; none occurs on a link in these 20. Four references that are not
   PMIDs (two DOIs, two URLs) are kept as text.
4. **Targets.** A link points at a step, else a symptom of that name, else any other named item
   in the file (2 links, to `biochemical` entries), else it is marked unresolved (none in these 20).
   Any ontology id DisMech gives a symptom or other target is kept: HP for all symptoms but one
   (a MONDO id in cystic fibrosis), ChEBI for the two biochemical targets, which become chemical
   amounts. A local id only where DisMech gives none, or where the target's term is a step's (G3.4c). DisMech
   marks such a biomarker a `READOUT_OF` the step: the same pool measured in a fluid (Smith-Lemli-Opitz's serum
   7-dehydrocholesterol, phenylketonuria's urinary phenylpyruvic acid, cerebrotendinous xanthomatosis's plasma and
   tissue cholestanol). On the term, the step's link to it would be the step raising itself (or, in
   cerebrotendinous xanthomatosis, a second node for the ocular deposition step's entity), so it takes
   `BIOLEAN:<disease>.biochemical.<name>`, of kind phenotype. These three are the only cases in the 33 skeletons.
5. **Genes.** DisMech's `genetic` entries with an HGNC id become gene entities. The 10 without
   one (haplotypes such as HLA-DQ2, loci such as 9p21, an MSI-high state) are counted and left out. No link uses them
   yet: DisMech does not link genes to steps as links.

## Run it

    uv run python scripts/diseases/dismech_skeleton.py --compile   # regenerate, compile each module
    LEAN_NUM_THREADS=2 lake build Diseases                          # 37 s for the 20, 2 threads

The modules are in `BioLean/Lib/Diseases/`, in their own library `Diseases`, outside the default
build: about 5 s per disease would be about 9 minutes at 110 diseases.

## Limits

- Parkinson's here has 38 steps and 69 links; program 12 counted 37 and 68 on an older commit.
- Ten step names across the 93 cached DisMech files are also symptom names; a link to such a name
  goes to the step.
- Local ids are per disease. "Neuroinflammation" in two diseases is two ids until C6 builds the
  local-term table.
- Steps with a local id are typed as phenotypes. That is a placeholder, not a judgment.
