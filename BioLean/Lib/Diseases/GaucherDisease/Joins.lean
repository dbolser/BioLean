import BioLean.Lib.Diseases.GaucherDisease.JoinStatements

/-! Rendered by `scripts/diseases/render_joins.py` from `data/evidence/gaucher_disease_join_links.json`. Do not edit by hand.
One derivation per checklist gene, treatment or symptom whose link has a statement (tasks G3.8, G3.13). -/

namespace BioLean.Diseases.GaucherDisease
open Derivation

-- drug_imiglucerase_glucosylceramidaseActivity: a treatment stated directly on its target; the statement is the join.
-- drug_velaglucerase_glucosylceramidaseActivity: a treatment stated directly on its target; the statement is the join.
-- drug_taliglucerase_glucosylceramidaseActivity: a treatment stated directly on its target; the statement is the join.
-- drug_eliglustat_increasedGlucosylceramideSynthesis: a treatment stated directly on its target; the statement is the join.
-- drug_miglustat_increasedGlucosylceramideSynthesis: a treatment stated directly on its target; the statement is the join.
def join_gene_GBA1_impairedSphingolipidCatabolism : Derivation (.effect g_gba .pos (.process s_impairedSphingolipidCatabolism)) := lit gene_GBA1_impairedSphingolipidCatabolism

end BioLean.Diseases.GaucherDisease
