import BioLean.Lib.Diseases.CerebrotendinousXanthomatosis.JoinStatements

/-! Rendered by `scripts/diseases/render_joins.py` from `data/evidence/cerebrotendinous_xanthomatosis_join_links.json`. Do not edit by hand.
One derivation per checklist gene, treatment or symptom whose link has a statement (tasks G3.8, G3.13). -/

namespace BioLean.Diseases.CerebrotendinousXanthomatosis
open Derivation

def join_gene_CYP27A1_cyp27a1Sterol27HydroxylaseDeficiency : Derivation (.effect g_cyp27a1 .neg (.phenotype s_cyp27a1Sterol27HydroxylaseDeficiency)) := lit gene_CYP27A1_cyp27a1Sterol27HydroxylaseDeficiency
-- drug_chenodiol_chenodeoxycholicAcidDeficiencyAndDisinhibitedBileAcidPrecursorSynthesis: a treatment stated directly on its target; the statement is the join.

end BioLean.Diseases.CerebrotendinousXanthomatosis
