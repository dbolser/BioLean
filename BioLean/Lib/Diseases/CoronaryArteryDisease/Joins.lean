import BioLean.Lib.Diseases.CoronaryArteryDisease.JoinStatements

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
def join_gene_CDH13_atheroscleroticPlaqueFormation : Derivation (.effect g_cdh13 .pos (.phenotype s_atheroscleroticPlaqueFormation)) := lit gene_CDH13_atheroscleroticPlaqueFormation
-- gene_CELA2A_plaqueRuptureAndThrombosis: no statement, no join.
-- gene_CETP_coronaryEndothelialInjuryAndSubendothelialLDLRetention: no statement, no join.
-- gene_COL4A1_advancedAtheromaWithNecroticCoreAndFibrousCap: no statement, no join.
-- gene_COL4A2_advancedAtheromaWithNecroticCoreAndFibrousCap: no statement, no join.
-- gene_DAB2IP_monocyteRecruitmentAndMacrophageFoamCellFormation: no statement, no join.
def join_gene_FN1_plaqueRuptureAndThrombosis : Derivation (.effect g_fn1 .pos (.process s_plaqueRuptureAndThrombosis)) := lit gene_FN1_plaqueRuptureAndThrombosis
def join_gene_FTO_monocyteRecruitmentAndMacrophageFoamCellFormation : Derivation (.effect g_fto .pos (.phenotype s_monocyteRecruitmentAndMacrophageFoamCellFormation)) := lit gene_FTO_monocyteRecruitmentAndMacrophageFoamCellFormation
-- gene_FURIN_advancedAtheromaWithNecroticCoreAndFibrousCap: no statement, no join.
def join_gene_HGFAC_plaqueRuptureAndThrombosis : Derivation (.effect g_hgfac .pos (.process s_plaqueRuptureAndThrombosis)) := lit gene_HGFAC_plaqueRuptureAndThrombosis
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
def join_gene_SCARB1_monocyteRecruitmentAndMacrophageFoamCellFormation : Derivation (.effect g_scarb1 .neg (.phenotype s_monocyteRecruitmentAndMacrophageFoamCellFormation)) := lit gene_SCARB1_monocyteRecruitmentAndMacrophageFoamCellFormation
-- gene_SERPINH1_advancedAtheromaWithNecroticCoreAndFibrousCap: no statement, no join.
def join_gene_SH2B3_plaqueRuptureAndThrombosis : Derivation (.effect g_sh2b3 .neg (.process s_plaqueRuptureAndThrombosis)) := lit gene_SH2B3_plaqueRuptureAndThrombosis
-- gene_SMAD3_endothelialDysfunction: no statement, no join.
-- gene_ST3GAL4_plaqueRuptureAndThrombosis: no statement, no join.
-- gene_SVEP1_plaqueRuptureAndThrombosis: no statement, no join.
-- gene_TGFB1_advancedAtheromaWithNecroticCoreAndFibrousCap: no statement, no join.
-- gene_UBASH3B_plaqueRuptureAndThrombosis: no statement, no join.

end BioLean.Diseases.CoronaryArteryDisease
