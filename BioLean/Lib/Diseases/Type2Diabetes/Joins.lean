import BioLean.Lib.Diseases.Type2Diabetes.JoinStatements

/-! Rendered by `scripts/diseases/render_joins.py` from `data/evidence/type_2_diabetes_join_links.json`. Do not edit by hand.
One derivation per checklist gene, treatment or symptom whose link has a statement (tasks G3.8, G3.13). -/

namespace BioLean.Diseases.Type2Diabetes
open Derivation

-- drug_glipizide_insulinSecretion: a treatment stated directly on its target; the statement is the join.
-- drug_glimepiride_insulinSecretion: no statement, no join.
-- drug_glyburide_insulinSecretion: a treatment stated directly on its target; the statement is the join.
-- drug_repaglinide_insulinSecretion: a treatment stated directly on its target; the statement is the join.
-- drug_nateglinide_insulinSecretion: a treatment stated directly on its target; the statement is the join.
-- drug_albiglutide_glp1Receptor: a treatment stated directly on its target; the statement is the join.
-- drug_dulaglutide_glp1Receptor: a treatment stated directly on its target; the statement is the join.
-- drug_lixisenatide_glp1Receptor: a treatment stated directly on its target; the statement is the join.
-- drug_semaglutide_glp1Receptor: a treatment stated directly on its target; the statement is the join.
-- drug_liraglutide_glp1Receptor: a treatment stated directly on its target; the statement is the join.
-- drug_exenatide_glp1Receptor: a treatment stated directly on its target; the statement is the join.
-- drug_tirzepatide_glp1Receptor: a treatment stated directly on its target; the statement is the join.
-- drug_sitagliptin_incretinAxis: a treatment stated directly on its target; the statement is the join.
-- drug_vildagliptin_incretinAxis: a treatment stated directly on its target; the statement is the join.
-- drug_linagliptin_incretinAxis: a treatment stated directly on its target; the statement is the join.
-- drug_alogliptin_incretinAxis: a treatment stated directly on its target; the statement is the join.
-- drug_saxagliptin_incretinAxis: no statement, no join.
-- drug_ertugliflozin_glucoseHomeostasis: a treatment stated directly on its target; the statement is the join.
-- drug_bexagliflozin_glucoseHomeostasis: a treatment stated directly on its target; the statement is the join.
-- drug_canagliflozin_glucoseHomeostasis: a treatment stated directly on its target; the statement is the join.
-- drug_empagliflozin_glucoseHomeostasis: a treatment stated directly on its target; the statement is the join.
-- drug_dapagliflozin_glucoseHomeostasis: a treatment stated directly on its target; the statement is the join.
-- drug_sotagliflozin_glucoseHomeostasis: a treatment stated directly on its target; the statement is the join.
-- drug_acarbose_glucoseHomeostasis: a treatment stated directly on its target; the statement is the join.
-- drug_miglitol_glucoseHomeostasis: a treatment stated directly on its target; the statement is the join.
-- drug_insulinGlargine_insulinSignalling: no statement, no join.
-- drug_insulinHuman_insulinSignalling: no statement, no join.
-- drug_insulinDetemir_insulinSignalling: no statement, no join.
-- drug_insulinIcodec_insulinSignalling: a treatment stated directly on its target; the statement is the join.
-- drug_rosiglitazone_insulinSignalling: a treatment stated directly on its target; the statement is the join.
-- drug_pioglitazone_insulinSignalling: a treatment stated directly on its target; the statement is the join.
-- drug_metformin_gluconeogenesis: a treatment stated directly on its target; the statement is the join.
-- drug_bromocriptine_glucoseHomeostasis: a treatment stated directly on its target; the statement is the join.
-- drug_colesevelam_glucoseHomeostasis: a treatment stated directly on its target; the statement is the join.
def join_gene_GCK_insulinSecretion : Derivation (.effect g_gck .pos (.process s_betaCellDysfunction)) := lit gene_GCK_insulinSecretion

end BioLean.Diseases.Type2Diabetes
