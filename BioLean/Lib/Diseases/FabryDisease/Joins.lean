import BioLean.Lib.Diseases.FabryDisease.JoinStatements

/-! Rendered by `scripts/diseases/render_joins.py` from `data/evidence/fabry_disease_join_links.json`. Do not edit by hand.
One derivation per checklist gene, treatment or symptom whose link has a statement (tasks G3.8, G3.13). -/

namespace BioLean.Diseases.FabryDisease
open Derivation

-- drug_agalsidaseAlfa_alphaGalactosidaseADeficiency: a treatment stated directly on its target; the statement is the join.
-- drug_agalsidaseBeta_alphaGalactosidaseADeficiency: a treatment stated directly on its target; the statement is the join.
-- drug_pegunigalsidaseAlfa_alphaGalactosidaseADeficiency: a treatment stated directly on its target; the statement is the join.
-- drug_migalastat_alphaGalactosidaseADeficiency: a treatment stated directly on its target; the statement is the join.
def join_gene_GLA_alphaGalactosidaseADeficiency : Derivation (.effect g_gla .neg (.phenotype s_alphaGalactosidaseADeficiency)) := lit gene_GLA_alphaGalactosidaseADeficiency

end BioLean.Diseases.FabryDisease
