import BioLean
import BioLean.Lib.Diseases.CoronaryArteryDisease.JoinEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/coronary_artery_disease/joins/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.CoronaryArteryDisease

-- gene_ABCA1_coronaryEndothelialInjuryAndSubendothelialLDLRetention: no sound quote, no statement.

-- gene_ABCG5_coronaryEndothelialInjuryAndSubendothelialLDLRetention: no sound quote, no statement.

-- gene_ABCG8_coronaryEndothelialInjuryAndSubendothelialLDLRetention: no sound quote, no statement.

-- gene_ADAMTS7_advancedAtheromaWithNecroticCoreAndFibrousCap: no sound quote, no statement.

-- gene_APOA5_coronaryEndothelialInjuryAndSubendothelialLDLRetention: no sound quote, no statement.

-- gene_APOB_monocyteRecruitmentAndMacrophageFoamCellFormation: no sound quote, no statement.

-- gene_APOC3_coronaryEndothelialInjuryAndSubendothelialLDLRetention: no sound quote, no statement.

def gene_APOE_endothelialDysfunction : Statement where
  id := "gene_APOE_endothelialDysfunction"
  text := "APOE raises nitric oxide biosynthetic process"
  claim := .effect g_apoe .pos (.process s_endothelialDysfunction)
  evidence := [
    { pmid := 8995232, year := 1997, kind := .inVitro, polarity := .supports, note := "Direct confirmation that apoE stimulates NO synthase was obtained by use of L-[3H]arginine; platelets pretreated with apoE x DMPC produced markedly more L-[3H]citrulline (0.71 +/- 0.1 pmol/h/10(9) platelets) than controls (0.18 +/- 0.03; p < 0.05)." }
  ]

def gene_CDH13_atheroscleroticPlaqueFormation : Statement where
  id := "gene_CDH13_atheroscleroticPlaqueFormation"
  text := "CDH13 raises atherosclerotic Plaque Formation"
  claim := .effect g_cdh13 .pos (.phenotype s_atheroscleroticPlaqueFormation)
  evidence := [
    { pmid := 28062540, year := 2017, kind := .mechanistic, polarity := .refutes, note := "Finally, on a high-cholesterol diet, Tcad/ApoE-DKO mice increased atherosclerotic plaque formation, despite a 5-fold increase in plasma adiponectin level compared with that in ApoE-KO mice." },
    { pmid := 40894025, year := 2025, kind := .mechanistic, polarity := .refutes, note := "Both our mouse and human data indicated that genetic loss of CDH13 is atherogenic, which aligned with the observation that lower CDH13 expression was found in arterial tissue from patients and mice with atherosclerosis." }
  ]

-- gene_CELA2A_plaqueRuptureAndThrombosis: no sound quote, no statement.

-- gene_CETP_coronaryEndothelialInjuryAndSubendothelialLDLRetention: no sound quote, no statement.

-- gene_COL4A1_advancedAtheromaWithNecroticCoreAndFibrousCap: no sound quote, no statement.

-- gene_COL4A2_advancedAtheromaWithNecroticCoreAndFibrousCap: no sound quote, no statement.

-- gene_DAB2IP_monocyteRecruitmentAndMacrophageFoamCellFormation: no sound quote, no statement.

def gene_FN1_plaqueRuptureAndThrombosis : Statement where
  id := "gene_FN1_plaqueRuptureAndThrombosis"
  text := "FN1 raises blood coagulation"
  claim := .effect g_fn1 .pos (.process s_plaqueRuptureAndThrombosis)
  evidence := [
    { pmid := 33680285, year := 2021, kind := .review, polarity := .supports, note := "Similar to HMGB1, FN-EDA−/− mice showed prolonged time for thrombosis and complete occlusion, and the thrombus growth rate was significantly reduced compared with FN-EDA+/+ mice." }
  ]

def gene_FTO_monocyteRecruitmentAndMacrophageFoamCellFormation : Statement where
  id := "gene_FTO_monocyteRecruitmentAndMacrophageFoamCellFormation"
  text := "FTO raises macrophage foam cell formation"
  claim := .effect g_fto .pos (.phenotype s_monocyteRecruitmentAndMacrophageFoamCellFormation)
  evidence := [
    { pmid := 28253220, year := 2017, kind := .inVitro, polarity := .refutes, note := "The upregulation of FTO markedly attenuated cholesterol ester accumulation in macrophages loaded with oxidized LDL, whereas the downregulation of FTO reversed this effect." },
    { pmid := 35005107, year := 2022, kind := .review, polarity := .refutes, note := "FTO-catalyzed m6A demethylation inhibits macrophage lipid influx by downregulating PPARγ, and accelerates cholesterol efflux through the phosphorylation of AMPK, thereby impeding foam cell formation and atherogenesis (Table 1)." },
    { pmid := 41917949, year := 2026, kind := .inVitro, polarity := .refutes, note := "These rescue experiments indicate that FTO mainly alleviates macrophage foaming through the downregulation of PACS2." },
    { pmid := 42277600, year := 2026, kind := .inVitro, polarity := .refutes, note := "In our study, FTO downregulated LUR1 expression and inhibited lipid metabolism in THP‐1 macrophages, substantially reduced the presence of intracellular LDL and suppressed the formation of foam cells." }
  ]

-- gene_FURIN_advancedAtheromaWithNecroticCoreAndFibrousCap: no sound quote, no statement.

def gene_HGFAC_plaqueRuptureAndThrombosis : Statement where
  id := "gene_HGFAC_plaqueRuptureAndThrombosis"
  text := "HGFAC raises blood coagulation"
  claim := .effect g_hgfac .pos (.process s_plaqueRuptureAndThrombosis)
  evidence := [
    { pmid := 34547768, year := 2021, kind := .mechanistic, polarity := .supports, note := "We then performed a knockdown of hgfac in zebrafish larvae and induced both arterial and venous thrombosis by laser injury. The results showed prolongation of TTO in both venous (Figure 6D) and arterial (Figure 6E) thrombosis assays." }
  ]

-- gene_IL6R_plaqueRuptureAndThrombosis: no sound quote, no statement.

-- gene_LDLR_coronaryEndothelialInjuryAndSubendothelialLDLRetention: no sound quote, no statement.

-- gene_LIPC_coronaryEndothelialInjuryAndSubendothelialLDLRetention: no sound quote, no statement.

-- gene_LIPG_coronaryEndothelialInjuryAndSubendothelialLDLRetention: no sound quote, no statement.

-- gene_LOXL4_advancedAtheromaWithNecroticCoreAndFibrousCap: no sound quote, no statement.

def gene_LPL_monocyteRecruitmentAndMacrophageFoamCellFormation : Statement where
  id := "gene_LPL_monocyteRecruitmentAndMacrophageFoamCellFormation"
  text := "LPL raises macrophage foam cell formation"
  claim := .effect g_lpl .pos (.phenotype s_monocyteRecruitmentAndMacrophageFoamCellFormation)
  evidence := [
    { pmid := 12573449, year := 2003, kind := .inVitro, polarity := .supports, note := "Lipoprotein lipase (LPL) is a key factor in mediating macrophage lipid accumulation and foam-cell formation from native VLDL particles." }
  ]

-- gene_PCSK9_coronaryEndothelialInjuryAndSubendothelialLDLRetention: no sound quote, no statement.

-- gene_PHB1_atheroscleroticPlaqueFormation: no sound quote, no statement.

-- gene_PLG_plaqueRuptureAndThrombosis: no sound quote, no statement.

-- gene_PPARG_advancedAtheromaWithNecroticCoreAndFibrousCap: no sound quote, no statement.

def gene_SCARB1_monocyteRecruitmentAndMacrophageFoamCellFormation : Statement where
  id := "gene_SCARB1_monocyteRecruitmentAndMacrophageFoamCellFormation"
  text := "SCARB1 lowers macrophage foam cell formation"
  claim := .effect g_scarb1 .neg (.phenotype s_monocyteRecruitmentAndMacrophageFoamCellFormation)
  evidence := [
    { pmid := 31019307, year := 2019, kind := .mechanistic, polarity := .refutes, note := "These collective observations indicate that endothelial SR-B1 mediates the transcellular transport of LDL from the circulation into the artery wall and the formation of foam cells, thereby promoting atherosclerosis." }
  ]

-- gene_SERPINH1_advancedAtheromaWithNecroticCoreAndFibrousCap: no sound quote, no statement.

def gene_SH2B3_plaqueRuptureAndThrombosis : Statement where
  id := "gene_SH2B3_plaqueRuptureAndThrombosis"
  text := "SH2B3 lowers blood coagulation"
  claim := .effect g_sh2b3 .neg (.process s_plaqueRuptureAndThrombosis)
  evidence := [
    { pmid := 27430239, year := 2016, kind := .mechanistic, polarity := .supports, note := "In mice, hematopoietic Lnk deficiency leads to accelerated arterial thrombosis and atherosclerosis, but only in the setting of hypercholesterolemia." },
    { pmid := 34846914, year := 2021, kind := .mechanistic, polarity := .supports, note := "Hematopoietic Lnk deficiency promotes NETosis and arterial thrombosis in an OxPL-dependent fashion." }
  ]

-- gene_SMAD3_endothelialDysfunction: no sound quote, no statement.

-- gene_ST3GAL4_plaqueRuptureAndThrombosis: no sound quote, no statement.

-- gene_SVEP1_plaqueRuptureAndThrombosis: no sound quote, no statement.

-- gene_TGFB1_advancedAtheromaWithNecroticCoreAndFibrousCap: no sound quote, no statement.

-- gene_UBASH3B_plaqueRuptureAndThrombosis: no sound quote, no statement.

end BioLean.Diseases.CoronaryArteryDisease
