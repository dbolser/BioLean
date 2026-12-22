import BioLean.Lib.Diseases.NeurofibromatosisType1.JoinStatements

/-! Rendered by `scripts/diseases/render_joins.py` from `data/evidence/neurofibromatosis_type_1_join_links.json`. Do not edit by hand.
One derivation per checklist gene, treatment or symptom whose link has a statement (tasks G3.8, G3.13). -/

namespace BioLean.Diseases.NeurofibromatosisType1
open Derivation

def join_gene_NF1_rasMAPKHyperactivation : Derivation (.effect g_nf1 .neg (.phenotype s_rasMAPKPathwayHyperactivation)) := lit gene_NF1_rasMAPKHyperactivation
-- drug_selumetinib_rasMAPKHyperactivation: a treatment stated directly on its target; the statement is the join.

end BioLean.Diseases.NeurofibromatosisType1
