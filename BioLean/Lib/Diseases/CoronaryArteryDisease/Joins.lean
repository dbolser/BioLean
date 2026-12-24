import BioLean.Lib.Diseases.CoronaryArteryDisease.JoinStatements
import BioLean.Lib.Diseases.CoronaryArteryDisease.Statements

/-! Rendered by `scripts/diseases/render_joins.py` from `data/evidence/coronary_artery_disease_join_links.json`. Do not edit by hand.
One derivation per checklist gene, treatment or symptom whose link has a statement (tasks G3.8, G3.13). -/

namespace BioLean.Diseases.CoronaryArteryDisease
open Derivation

-- gene_ABCA1_coronaryEndothelialInjuryAndSubendothelialLDLRetention: no statement, no join.
-- gene_ABCG5_coronaryEndothelialInjuryAndSubendothelialLDLRetention: no statement, no join.
-- gene_ABCG8_coronaryEndothelialInjuryAndSubendothelialLDLRetention: no statement, no join.
-- gene_ADAMTS7_advancedAtheromaWithNecroticCoreAndFibrousCap: no statement, no join.
-- gene_APOA5_coronaryEndothelialInjuryAndSubendothelialLDLRetention: no statement, no join.
-- gene_APOB_monocyteRecruitmentAndMacrophageFoamCellFormation: no statement, no join.
-- gene_APOC3_coronaryEndothelialInjuryAndSubendothelialLDLRetention: no statement, no join.
def join_gene_APOE_endothelialDysfunction : Derivation (.effect g_apoe .pos (.process s_endothelialDysfunction)) := lit gene_APOE_endothelialDysfunction
-- gene_CELA2A_plaqueRuptureAndThrombosis: no statement, no join.
-- gene_CETP_coronaryEndothelialInjuryAndSubendothelialLDLRetention: no statement, no join.
-- gene_COL4A1_advancedAtheromaWithNecroticCoreAndFibrousCap: no statement, no join.
-- gene_COL4A2_advancedAtheromaWithNecroticCoreAndFibrousCap: no statement, no join.
-- gene_DAB2IP_monocyteRecruitmentAndMacrophageFoamCellFormation: no statement, no join.
def join_gene_FN1_plaqueRuptureAndThrombosis : Derivation (.effect g_fn1 .pos (.process s_plaqueRuptureAndThrombosis)) := lit gene_FN1_plaqueRuptureAndThrombosis
-- gene_FURIN_advancedAtheromaWithNecroticCoreAndFibrousCap: no statement, no join.
-- gene_HGFAC_plaqueRuptureAndThrombosis: no statement, no join.
-- gene_IL6R_plaqueRuptureAndThrombosis: no statement, no join.
-- gene_LDLR_coronaryEndothelialInjuryAndSubendothelialLDLRetention: no statement, no join.
-- gene_LIPC_coronaryEndothelialInjuryAndSubendothelialLDLRetention: no statement, no join.
-- gene_LIPG_coronaryEndothelialInjuryAndSubendothelialLDLRetention: no statement, no join.
-- gene_LOXL4_advancedAtheromaWithNecroticCoreAndFibrousCap: no statement, no join.
def join_gene_LPL_monocyteRecruitmentAndMacrophageFoamCellFormation : Derivation (.effect g_lpl .pos (.phenotype s_monocyteRecruitmentAndMacrophageFoamCellFormation)) := lit gene_LPL_monocyteRecruitmentAndMacrophageFoamCellFormation
-- gene_PCSK9_coronaryEndothelialInjuryAndSubendothelialLDLRetention: no statement, no join.
-- gene_PHB1_atheroscleroticPlaqueFormation: no statement, no join.
-- gene_PLG_plaqueRuptureAndThrombosis: no statement, no join.
-- gene_PPARG_advancedAtheromaWithNecroticCoreAndFibrousCap: no statement, no join.
-- gene_SCARB1_monocyteRecruitmentAndMacrophageFoamCellFormation: no statement, no join.
-- gene_SERPINH1_advancedAtheromaWithNecroticCoreAndFibrousCap: no statement, no join.
def join_gene_SH2B3_plaqueRuptureAndThrombosis : Derivation (.effect g_sh2b3 .neg (.process s_plaqueRuptureAndThrombosis)) := lit gene_SH2B3_plaqueRuptureAndThrombosis
-- gene_SMAD3_endothelialDysfunction: no statement, no join.
-- gene_ST3GAL4_plaqueRuptureAndThrombosis: no statement, no join.
-- gene_SVEP1_plaqueRuptureAndThrombosis: no statement, no join.
-- gene_TGFB1_advancedAtheromaWithNecroticCoreAndFibrousCap: no statement, no join.
-- gene_UBASH3B_plaqueRuptureAndThrombosis: no statement, no join.
def join_gene_CDH13_atheroscleroticPlaqueFormation : Derivation (.effect g_cdh13 .neg (.phenotype s_atheroscleroticPlaqueFormation)) := lit gene_CDH13_atheroscleroticPlaqueFormation
def join_gene_FTO_monocyteRecruitmentAndMacrophageFoamCellFormation : Derivation (.effect g_fto .neg (.phenotype s_monocyteRecruitmentAndMacrophageFoamCellFormation)) := lit gene_FTO_monocyteRecruitmentAndMacrophageFoamCellFormation
-- drug_rivaroxaban_plaqueRuptureAndThrombosis: a treatment stated directly on its target; the statement is the join.
-- drug_bempedoicAcid_coronaryEndothelialInjuryAndSubendothelialLDLRetention: no statement, no join.
def join_gene_PROCR_plaqueRuptureAndThrombosis : Derivation (.effect g_procr .neg (.process s_plaqueRuptureAndThrombosis)) := lit gene_PROCR_plaqueRuptureAndThrombosis
def join_gene_LDLR_hypercholesterolemia : Derivation (.effect g_ldlr .neg (.phenotype p_hypercholesterolemia)) := lit gene_LDLR_hypercholesterolemia
def join_gene_LDLR_hypercholesterolemia_to_step :=
  viaPhenotype (lit gene_LDLR_hypercholesterolemia) (lit st_hypercholesterolemia_coronaryEndothelialInjuryAndSubendothelialLDLRetention)
def join_gene_APOA5_hypertriglyceridemia : Derivation (.effect g_apoa5 .neg (.phenotype p_hypertriglyceridemia)) := lit gene_APOA5_hypertriglyceridemia
def join_gene_APOA5_hypertriglyceridemia_to_step :=
  viaPhenotype (lit gene_APOA5_hypertriglyceridemia) (lit st_hypertriglyceridemia_coronaryEndothelialInjuryAndSubendothelialLDLRetention)
def join_gene_IRS1_hypertension : Derivation (.effect g_irs1 .neg (.phenotype p_hypertension)) := lit gene_IRS1_hypertension
def join_gene_IRS1_hypertension_to_step :=
  viaPhenotype (lit gene_IRS1_hypertension) (lit st_hypertension_endothelialDysfunction)
def join_gene_IRS1_hypertriglyceridemia : Derivation (.effect g_irs1 .neg (.phenotype p_hypertriglyceridemia)) := lit gene_IRS1_hypertriglyceridemia
def join_gene_IRS1_hypertriglyceridemia_to_step :=
  viaPhenotype (lit gene_IRS1_hypertriglyceridemia) (lit st_hypertriglyceridemia_coronaryEndothelialInjuryAndSubendothelialLDLRetention)
def join_gene_IRS1_glucoseIntolerance : Derivation (.effect g_irs1 .neg (.phenotype p_glucoseIntolerance)) := lit gene_IRS1_glucoseIntolerance
def join_gene_IRS1_glucoseIntolerance_to_step :=
  viaPhenotype (lit gene_IRS1_glucoseIntolerance) (lit st_glucoseIntolerance_endothelialDysfunction)
def join_gene_IRS1_impairedGlucoseTolerance : Derivation (.effect g_irs1 .neg (.phenotype p_impairedGlucoseTolerance)) := lit gene_IRS1_impairedGlucoseTolerance
def join_gene_IRS1_impairedGlucoseTolerance_to_step :=
  viaPhenotype (lit gene_IRS1_impairedGlucoseTolerance) (lit st_impairedGlucoseTolerance_endothelialDysfunction)
def join_gene_SCARB1_hypercholesterolemia : Derivation (.effect g_scarb1 .neg (.phenotype p_hypercholesterolemia)) := lit gene_SCARB1_hypercholesterolemia
def join_gene_SCARB1_hypercholesterolemia_to_step :=
  viaPhenotype (lit gene_SCARB1_hypercholesterolemia) (lit st_hypercholesterolemia_coronaryEndothelialInjuryAndSubendothelialLDLRetention)
def join_gene_LIPC_hypercholesterolemia : Derivation (.effect g_lipc .neg (.phenotype p_hypercholesterolemia)) := lit gene_LIPC_hypercholesterolemia
def join_gene_LIPC_hypercholesterolemia_to_step :=
  viaPhenotype (lit gene_LIPC_hypercholesterolemia) (lit st_hypercholesterolemia_coronaryEndothelialInjuryAndSubendothelialLDLRetention)
def join_gene_LIPG_hypercholesterolemia : Derivation (.effect g_lipg .neg (.phenotype p_hypercholesterolemia)) := lit gene_LIPG_hypercholesterolemia
def join_gene_LIPG_hypercholesterolemia_to_step :=
  viaPhenotype (lit gene_LIPG_hypercholesterolemia) (lit st_hypercholesterolemia_coronaryEndothelialInjuryAndSubendothelialLDLRetention)
def join_gene_PPARG_impairedGlucoseTolerance : Derivation (.effect g_pparg .neg (.phenotype p_impairedGlucoseTolerance)) := lit gene_PPARG_impairedGlucoseTolerance
def join_gene_PPARG_impairedGlucoseTolerance_to_step :=
  viaPhenotype (lit gene_PPARG_impairedGlucoseTolerance) (lit st_impairedGlucoseTolerance_endothelialDysfunction)
def join_gene_TCF7L2_impairedGlucoseTolerance : Derivation (.effect g_tcf7l2 .neg (.phenotype p_impairedGlucoseTolerance)) := lit gene_TCF7L2_impairedGlucoseTolerance
def join_gene_TCF7L2_impairedGlucoseTolerance_to_step :=
  viaPhenotype (lit gene_TCF7L2_impairedGlucoseTolerance) (lit st_impairedGlucoseTolerance_endothelialDysfunction)
def join_gene_HNF1A_hypercholesterolemia : Derivation (.effect g_hnf1a .neg (.phenotype p_hypercholesterolemia)) := lit gene_HNF1A_hypercholesterolemia
def join_gene_HNF1A_hypercholesterolemia_to_step :=
  viaPhenotype (lit gene_HNF1A_hypercholesterolemia) (lit st_hypercholesterolemia_coronaryEndothelialInjuryAndSubendothelialLDLRetention)
def join_gene_PCSK9_hypercholesterolemia : Derivation (.effect g_pcsk9 .pos (.phenotype p_hypercholesterolemia)) := lit gene_PCSK9_hypercholesterolemia
def join_gene_PCSK9_hypercholesterolemia_to_step :=
  viaPhenotype (lit gene_PCSK9_hypercholesterolemia) (lit st_hypercholesterolemia_coronaryEndothelialInjuryAndSubendothelialLDLRetention)
def join_gene_APOB_hypercholesterolemia : Derivation (.effect g_apob .pos (.phenotype p_hypercholesterolemia)) := lit gene_APOB_hypercholesterolemia
def join_gene_APOB_hypercholesterolemia_to_step :=
  viaPhenotype (lit gene_APOB_hypercholesterolemia) (lit st_hypercholesterolemia_coronaryEndothelialInjuryAndSubendothelialLDLRetention)
def join_gene_LIPA_hypercholesterolemia : Derivation (.effect g_lipa .neg (.phenotype p_hypercholesterolemia)) := lit gene_LIPA_hypercholesterolemia
def join_gene_LIPA_hypercholesterolemia_to_step :=
  viaPhenotype (lit gene_LIPA_hypercholesterolemia) (lit st_hypercholesterolemia_coronaryEndothelialInjuryAndSubendothelialLDLRetention)
def join_gene_ABCG5_hypercholesterolemia : Derivation (.effect g_abcg5 .neg (.phenotype p_hypercholesterolemia)) := lit gene_ABCG5_hypercholesterolemia
def join_gene_ABCG5_hypercholesterolemia_to_step :=
  viaPhenotype (lit gene_ABCG5_hypercholesterolemia) (lit st_hypercholesterolemia_coronaryEndothelialInjuryAndSubendothelialLDLRetention)
def join_gene_ABCG8_hypercholesterolemia : Derivation (.effect g_abcg8 .neg (.phenotype p_hypercholesterolemia)) := lit gene_ABCG8_hypercholesterolemia
def join_gene_ABCG8_hypercholesterolemia_to_step :=
  viaPhenotype (lit gene_ABCG8_hypercholesterolemia) (lit st_hypercholesterolemia_coronaryEndothelialInjuryAndSubendothelialLDLRetention)
def join_gene_TRIB1_hypertriglyceridemia : Derivation (.effect g_trib1 .neg (.phenotype p_hypertriglyceridemia)) := lit gene_TRIB1_hypertriglyceridemia
def join_gene_TRIB1_hypertriglyceridemia_to_step :=
  viaPhenotype (lit gene_TRIB1_hypertriglyceridemia) (lit st_hypertriglyceridemia_coronaryEndothelialInjuryAndSubendothelialLDLRetention)
def join_gene_COL6A3_glucoseIntolerance : Derivation (.effect g_col6a3 .pos (.phenotype p_glucoseIntolerance)) := lit gene_COL6A3_glucoseIntolerance
def join_gene_COL6A3_glucoseIntolerance_to_step :=
  viaPhenotype (lit gene_COL6A3_glucoseIntolerance) (lit st_glucoseIntolerance_endothelialDysfunction)
def join_gene_CDKN1A_hypercholesterolemia : Derivation (.effect g_cdkn1a .neg (.phenotype p_hypercholesterolemia)) := lit gene_CDKN1A_hypercholesterolemia
def join_gene_CDKN1A_hypercholesterolemia_to_step :=
  viaPhenotype (lit gene_CDKN1A_hypercholesterolemia) (lit st_hypercholesterolemia_coronaryEndothelialInjuryAndSubendothelialLDLRetention)
def join_gene_LDLR_elevatedLDLC : Derivation (.effect g_ldlr .neg (.phenotype p_elevatedCirculatingLDLCConcentration)) := lit gene_LDLR_elevatedLDLC
def join_gene_LIPA_monocyteRecruitmentAndMacrophageFoamCellFormation : Derivation (.effect g_lipa .neg (.phenotype s_monocyteRecruitmentAndMacrophageFoamCellFormation)) := lit gene_LIPA_monocyteRecruitmentAndMacrophageFoamCellFormation
-- gene_FOXC1_advancedAtheromaWithNecroticCoreAndFibrousCap: no statement, no join.

end BioLean.Diseases.CoronaryArteryDisease
