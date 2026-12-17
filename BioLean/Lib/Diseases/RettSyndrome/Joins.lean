import BioLean.Lib.Diseases.RettSyndrome.JoinStatements

/-! Rendered by `scripts/diseases/render_joins.py` from `data/evidence/rett_syndrome_join_links.json`. Do not edit by hand.
One derivation per checklist gene, treatment or symptom whose link has a statement (tasks G3.8, G3.13). -/

namespace BioLean.Diseases.RettSyndrome
open Derivation

-- drug_trofinetide_reducedSynapseAndDendriticSpineDensity: a treatment stated directly on its target; the statement is the join.
def join_gene_MECP2_lossOfMeCP2EpigeneticRegulation : Derivation (.effect g_mecp2 .neg (.phenotype s_lossOfMeCP2EpigeneticRegulation)) := lit gene_MECP2_lossOfMeCP2EpigeneticRegulation

end BioLean.Diseases.RettSyndrome
