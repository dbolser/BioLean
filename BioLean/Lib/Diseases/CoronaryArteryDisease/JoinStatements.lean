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
    { pmid := 8995232, year := 1997, kind := .inVitro, polarity := .supports, note := "Direct confirmation that apoE stimulates NO synthase was obtained by use of L-[3H]arginine; platelets pretreated with apoE x DMPC produced markedly more L-[3H]citrulline (0.71 +/- 0.1 pmol/h/10(9) platelets) than controls (0.18 +/- 0.03; p < 0.05)." },
    { pmid := 11397713, year := 2001, kind := .mechanistic, polarity := .supports, note := "[(14)C]L-Citrulline assay showed a decrease of Ca(2+)-dependent NOS activity in aortas from apoE-deficient mice compared with C57BL/6J mice (P<0.05), whereas NO synthase protein expression was unchanged." },
    { pmid := 25197062, year := 2014, kind := .inVitro, polarity := .supports, note := "We now report that in endothelial cells apoE3 binding to ApoER2 stimulates endothelial NO synthase (eNOS) and endothelial cell migration, and it also attenuates monocyte-endothelial cell adhesion." },
    { pmid := 28129662, year := 2018, kind := .review, polarity := .supports, note := "We have shown that, upon binding of apoE3, a common apoE allele associated with cardioprotective phenotype in human, apoER2 stimulates eNOS and cell migration.41 Another study in endothelial cells showed that apoER2 is required for antiapoptotic actions of activated protein C (APC), a serine protease in the circulation, which is known to protect endothelial cell barrier disruption.39 In vivo, apoER2-deficient mice showed impaired endothelial cell repair and exaggerated neointima hyperplasia.41 On the other hand, hetero- or homozygous apoER2 knockout mice were less prone to thrombus formation.43 Furthermore, apoER2-deficient mice in the background of hypercholesterolemia developed atherosclerosis with more complex lesions and extensive lesion necrosis compared with the mice expressing apoER2.44 In humans, genome-wide association studies indicated that polymorphisms of apoER2 gene are linked to premature coronary artery diseases and myocardial infarction in humans.45–48 In sum, apoER2 in the vascular wall exerts pro- or antiatherogenic function depending on the ligand and the cell types." },
    { pmid := 42016206, year := 2026, kind := .mechanistic, polarity := .supports, note := "In ApoE knockout mice, endothelium-dependent vascular relaxation is impaired, NO synthesis is reduced, and vascular superoxide production is increased [31, 32]." }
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

-- gene_FURIN_advancedAtheromaWithNecroticCoreAndFibrousCap: no sound quote, no statement.

-- gene_HGFAC_plaqueRuptureAndThrombosis: no sound quote, no statement.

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
    { pmid := 10377176, year := 1999, kind := .mechanistic, polarity := .supports, note := "These data demonstrate in vivo that LPL expression by macrophages in the artery wall promotes foam cell formation and atherosclerosis." },
    { pmid := 12573449, year := 2003, kind := .inVitro, polarity := .supports, note := "Lipoprotein lipase (LPL) is a key factor in mediating macrophage lipid accumulation and foam-cell formation from native VLDL particles." }
  ]

-- gene_PCSK9_coronaryEndothelialInjuryAndSubendothelialLDLRetention: no sound quote, no statement.

-- gene_PHB1_atheroscleroticPlaqueFormation: no sound quote, no statement.

-- gene_PLG_plaqueRuptureAndThrombosis: no sound quote, no statement.

-- gene_PPARG_advancedAtheromaWithNecroticCoreAndFibrousCap: no sound quote, no statement.

-- gene_SCARB1_monocyteRecruitmentAndMacrophageFoamCellFormation: no sound quote, no statement.

-- gene_SERPINH1_advancedAtheromaWithNecroticCoreAndFibrousCap: no sound quote, no statement.

def gene_SH2B3_plaqueRuptureAndThrombosis : Statement where
  id := "gene_SH2B3_plaqueRuptureAndThrombosis"
  text := "SH2B3 lowers blood coagulation"
  claim := .effect g_sh2b3 .neg (.process s_plaqueRuptureAndThrombosis)
  evidence := [
    { pmid := 27430239, year := 2016, kind := .mechanistic, polarity := .supports, note := "In mice, hematopoietic Lnk deficiency leads to accelerated arterial thrombosis and atherosclerosis, but only in the setting of hypercholesterolemia." },
    { pmid := 34846914, year := 2021, kind := .mechanistic, polarity := .supports, note := "Hematopoietic Lnk deficiency promotes NETosis and arterial thrombosis in an OxPL-dependent fashion." },
    { pmid := 38096361, year := 2024, kind := .mechanistic, polarity := .supports, note := "These studies show a direct link between eosinophilia, EETosis, and atherothrombosis in hematopoietic Lnk deficiency and an essential role of eosinophil LNK in suppression of arterial thrombosis." },
    { pmid := 43195633, year := 2026, kind := .review, polarity := .supports, note := "Mechanistically, experimental data demonstrate that in the setting of hypercholesterolemia, SH2B3 LoF promotes atherosclerosis and arterial thrombosis in murine models through effects on white cells and platelets and that SH2B3 acts as a genetic determinant of cardiac inflammation and fibrosis [5, 16]." }
  ]

-- gene_SMAD3_endothelialDysfunction: no sound quote, no statement.

-- gene_ST3GAL4_plaqueRuptureAndThrombosis: no sound quote, no statement.

-- gene_SVEP1_plaqueRuptureAndThrombosis: no sound quote, no statement.

-- gene_TGFB1_advancedAtheromaWithNecroticCoreAndFibrousCap: no sound quote, no statement.

-- gene_UBASH3B_plaqueRuptureAndThrombosis: no sound quote, no statement.

def gene_CDH13_atheroscleroticPlaqueFormation : Statement where
  id := "gene_CDH13_atheroscleroticPlaqueFormation"
  text := "CDH13 lowers atherosclerotic Plaque Formation"
  claim := .effect g_cdh13 .neg (.phenotype s_atheroscleroticPlaqueFormation)
  evidence := [
    { pmid := 28062540, year := 2017, kind := .mechanistic, polarity := .supports, note := "Finally, on a high-cholesterol diet, Tcad/ApoE-DKO mice increased atherosclerotic plaque formation, despite a 5-fold increase in plasma adiponectin level compared with that in ApoE-KO mice." },
    { pmid := 41645736, year := 2026, kind := .review, polarity := .supports, note := "Furthermore, a study on T-cadherin/apolipoprotein E dual-knockout model mice demonstrated markedly elevated plasma lipocalin levels in T-cadherin-deficient mice reared on a high-cholesterol diet compared with T-cadherin-expressing mice, alongside a notable increase in atherosclerotic plaque area and neointimal thickness, indicating that T-cadherin is an important receptor for the protective function of adiponectin (47)." },
    { pmid := 41645736, year := 2026, kind := .review, polarity := .refutes, note := "Upon binding to LDL, T‑cadherin activates calcium signaling, thereby promoting cell proliferation and migration and contributing to the development of atherosclerotic plaques." },
    { pmid := 42871922, year := 2026, kind := .review, polarity := .supports, note := "In addition, either adiponectin KO or T-cad KO exacerbated the atherosclerotic pathology in apolipoprotein E-KO mice (Fujishima et al., 2017)." }
  ]

def gene_FTO_monocyteRecruitmentAndMacrophageFoamCellFormation : Statement where
  id := "gene_FTO_monocyteRecruitmentAndMacrophageFoamCellFormation"
  text := "FTO lowers macrophage foam cell formation"
  claim := .effect g_fto .neg (.phenotype s_monocyteRecruitmentAndMacrophageFoamCellFormation)
  evidence := [
    { pmid := 28253220, year := 2017, kind := .inVitro, polarity := .supports, note := "The upregulation of FTO markedly attenuated cholesterol ester accumulation in macrophages loaded with oxidized LDL, whereas the downregulation of FTO reversed this effect." },
    { pmid := 35005107, year := 2022, kind := .review, polarity := .supports, note := "m 6 A demethylation by FTO inhibits macrophage lipid influx by downregulating PPARγ protein expression and accelerates cholesterol efflux by phosphorylating AMPK, thereby impeding foam cell formation and atherosclerosis development." },
    { pmid := 42889010, year := 2026, kind := .review, polarity := .supports, note := "FTO-mediated demethylation inhibits lipid uptake by macrophages by reducing PPARγ protein expression and promotes cholesterol efflux through AMPK phosphorylation, thereby suppressing foam cell formation and the development of atherosclerosis (Yang Z. et al., 2022)." }
  ]

def drug_rivaroxaban_plaqueRuptureAndThrombosis : Statement where
  id := "drug_rivaroxaban_plaqueRuptureAndThrombosis"
  text := "rivaroxaban lowers blood coagulation (direct factor Xa inhibitor)"
  claim := .effect rivaroxaban .neg (.process s_plaqueRuptureAndThrombosis)
  evidence := [
    { pmid := 42177743, year := 2026, kind := .observational, polarity := .supports, note := "Direct oral anticoagulants, including factor Xa inhibitors such as rivaroxaban, selectively inhibit factor Xa activity, preventing thrombin generation and subsequent fibrin formation [16]." },
    { pmid := 43170065, year := 2026, kind := .observational, polarity := .supports, note := "Beyond secondary prevention, a recent randomized pilot trial in patients with STEMI and a large coronary thrombus burden managed with deferred stenting showed that adding low-dose rivaroxaban to dual antiplatelet therapy for five to seven days significantly reduced the thrombus burden assessed by optical coherence tomography [13]." }
  ]

-- drug_bempedoicAcid_coronaryEndothelialInjuryAndSubendothelialLDLRetention: no sound quote, no statement.

def gene_PROCR_plaqueRuptureAndThrombosis : Statement where
  id := "gene_PROCR_plaqueRuptureAndThrombosis"
  text := "PROCR lowers blood coagulation"
  claim := .effect g_procr .neg (.process s_plaqueRuptureAndThrombosis)
  evidence := [
    { pmid := 21845431, year := 2012, kind := .review, polarity := .supports, note := "EPCR binds protein C with high affinity to the surface of endothelial cells adjacent to the thrombomodulin-thrombin complex, so that a relatively high local protein C concentration and effective aPC generation is achieved. aPC will split and inactivate the cofactors Va and VIIIa, in part in interaction with protein S, and thereby shut down continued coagulation." },
    { pmid := 41892356, year := 2026, kind := .review, polarity := .supports, note := "During haemostasis, EPCR enhances the conversion of PC to its activated form (APC) to optimise local and systemic anticoagulation." }
  ]

end BioLean.Diseases.CoronaryArteryDisease
