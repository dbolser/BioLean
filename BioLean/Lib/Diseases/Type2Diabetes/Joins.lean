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
def join_gene_ABCC8_insulinSecretion : Derivation (.effect g_abcc8 .neg (.process s_betaCellDysfunction)) := lit gene_ABCC8_insulinSecretion
def join_gene_ACSL1_adipocyteFattyAcidUptake : Derivation (.effect g_acsl1 .pos (.phenotype s_insulinStimulatedAdipocyteFattyAcidUptakeViaFATP1)) := lit gene_ACSL1_adipocyteFattyAcidUptake
def join_gene_ADCY5_insulinSecretion : Derivation (.effect g_adcy5 .pos (.process s_betaCellDysfunction)) := lit gene_ADCY5_insulinSecretion
def join_gene_AKT2_insulinSignalling : Derivation (.effect g_akt2 .pos (.process s_insulinResistance)) := lit gene_AKT2_insulinSignalling
def join_gene_ENPP1_insulinSignalling : Derivation (.effect g_enpp1 .neg (.process s_insulinResistance)) := lit gene_ENPP1_insulinSignalling
def join_gene_FBXW7_mitochondrialDysfunction : Derivation (.effect g_fbxw7 .neg (.phenotype s_mitochondrialDysfunctionAndOxidativeStress)) := lit gene_FBXW7_mitochondrialDysfunction
def join_gene_FGFR4_glucoseHomeostasis : Derivation (.effect g_fgfr4 .neg (.phenotype s_chronicHyperglycemia)) := lit gene_FGFR4_glucoseHomeostasis
def join_gene_GCKR_glucoseHomeostasis : Derivation (.effect g_gckr .pos (.phenotype s_chronicHyperglycemia)) := lit gene_GCKR_glucoseHomeostasis
def join_gene_GRB10_insulinSignalling : Derivation (.effect g_grb10 .neg (.process s_insulinResistance)) := lit gene_GRB10_insulinSignalling
def join_gene_GRB14_insulinSignalling : Derivation (.effect g_grb14 .neg (.process s_insulinResistance)) := lit gene_GRB14_insulinSignalling
def join_gene_HNF1A_insulinSecretion : Derivation (.effect g_hnf1a .pos (.process s_betaCellDysfunction)) := lit gene_HNF1A_insulinSecretion
def join_gene_HNF4A_insulinSecretion : Derivation (.effect g_hnf4a .pos (.process s_betaCellDysfunction)) := lit gene_HNF4A_insulinSecretion
def join_gene_IGF1R_insulinSignalling : Derivation (.effect g_igf1r .neg (.process s_insulinResistance)) := lit gene_IGF1R_insulinSignalling
-- gene_IL12B_adiposeInflammation: no statement, no join.
def join_gene_INHBB_insulinSecretion : Derivation (.effect g_inhbb .neg (.process s_betaCellDysfunction)) := lit gene_INHBB_insulinSecretion
def join_gene_INS_insulinSignalling : Derivation (.effect g_ins .pos (.process s_insulinResistance)) := lit gene_INS_insulinSignalling
def join_gene_IRS1_insulinSignalling : Derivation (.effect g_irs1 .pos (.process s_insulinResistance)) := lit gene_IRS1_insulinSignalling
def join_gene_IRS2_insulinSignalling : Derivation (.effect g_irs2 .pos (.process s_insulinResistance)) := lit gene_IRS2_insulinSignalling
def join_gene_KCNJ11_insulinSecretion : Derivation (.effect g_kcnj11 .neg (.process s_betaCellDysfunction)) := lit gene_KCNJ11_insulinSecretion
def join_gene_LEPR_glucoseHomeostasis : Derivation (.effect g_lepr .neg (.phenotype s_chronicHyperglycemia)) := lit gene_LEPR_glucoseHomeostasis
-- gene_LPL_adiposeInflammation: no statement, no join.
def join_gene_MTNR1B_insulinSecretion : Derivation (.effect g_mtnr1b .neg (.process s_betaCellDysfunction)) := lit gene_MTNR1B_insulinSecretion
def join_gene_NKX61_glucoseHomeostasis : Derivation (.effect g_nkx61 .neg (.phenotype s_chronicHyperglycemia)) := lit gene_NKX61_glucoseHomeostasis
-- gene_PDE3A_incretinAxis: no statement, no join.
-- gene_PGM1_gluconeogenesis: no statement, no join.
def join_gene_PIM3_insulinSecretion : Derivation (.effect g_pim3 .neg (.process s_betaCellDysfunction)) := lit gene_PIM3_insulinSecretion
-- gene_PNPLA3_adiposeInflammation: no statement, no join.
def join_gene_PPARG_glucoseHomeostasis : Derivation (.effect g_pparg .neg (.phenotype s_chronicHyperglycemia)) := lit gene_PPARG_glucoseHomeostasis
-- gene_PTPN22_adiposeInflammation: no statement, no join.
def join_gene_RFX6_insulinSecretion : Derivation (.effect g_rfx6 .pos (.process s_betaCellDysfunction)) := lit gene_RFX6_insulinSecretion
def join_gene_SLC30A8_insulinSecretion : Derivation (.effect g_slc30a8 .pos (.process s_betaCellDysfunction)) := lit gene_SLC30A8_insulinSecretion
def join_gene_TCF7L2_insulinSecretion : Derivation (.effect g_tcf7l2 .pos (.process s_betaCellDysfunction)) := lit gene_TCF7L2_insulinSecretion
def join_gene_VPS13C_mitochondrialDysfunction : Derivation (.effect g_vps13c .neg (.phenotype s_mitochondrialDysfunctionAndOxidativeStress)) := lit gene_VPS13C_mitochondrialDysfunction
def join_gene_WFS1_glucoseHomeostasis : Derivation (.effect g_wfs1 .neg (.phenotype s_chronicHyperglycemia)) := lit gene_WFS1_glucoseHomeostasis
def join_gene_WIPI1_mitochondrialDysfunction : Derivation (.effect g_wipi1 .neg (.phenotype s_mitochondrialDysfunctionAndOxidativeStress)) := lit gene_WIPI1_mitochondrialDysfunction
def join_gene_SLC2A2_insulinSecretion : Derivation (.effect g_slc2a2 .pos (.process s_betaCellDysfunction)) := lit gene_SLC2A2_insulinSecretion
def join_gene_HNF1B_insulinSecretion : Derivation (.effect g_hnf1b .pos (.process s_betaCellDysfunction)) := lit gene_HNF1B_insulinSecretion
def join_gene_GLP1R_incretinAxis : Derivation (.effect g_glp1r .neg (.phenotype s_incretinAxisDysfunction)) := lit gene_GLP1R_incretinAxis
def join_gene_ACVR1C_insulinSecretion : Derivation (.effect g_acvr1c .neg (.process s_betaCellDysfunction)) := lit gene_ACVR1C_insulinSecretion
def join_gene_MC4R_insulinSignalling : Derivation (.effect g_mc4r .pos (.process s_insulinResistance)) := lit gene_MC4R_insulinSignalling

end BioLean.Diseases.Type2Diabetes
