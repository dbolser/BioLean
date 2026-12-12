# G3.8: joining a disease's genes and treatments to its model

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

None states gene to step or drug to step with a quote, so the quotes come from the evidence search
(`scripts/evidence/link_evidence.py`, Sonnet searches and extracts, Haiku checks, prompt v2). Each
link's meaning tells the checker what counts: the quote itself must name the gene or drug and the
step, and say one changes the other. A quote that only says a drug improves symptoms, or only
names its class, is not the link.

## Result of the first run

RESULT_PLACEHOLDER

## How to rerun

    uv run python scripts/diseases/chembl_mechanisms.py parkinsons
    uv run python scripts/evidence/link_evidence.py run --links data/evidence/parkinsons_join_links.json \
        --out data/evidence/parkinsons/joins --lean BioLean/Stress/Parkinsons/JoinStatements.lean
    uv run python scripts/diseases/render_joins.py data/evidence/parkinsons_join_links.json \
        BioLean/Stress/Parkinsons/JoinStatements.lean BioLean/Stress/Parkinsons/Joins.lean
    scripts/dev/lake.sh build BioLean.Stress.Parkinsons.Joins
    uv run python scripts/coverage/g3.py --disease parkinsons

Model replies and Europe PMC responses are cached, so a rerun costs nothing and gives the same marks.
