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
    { pmid := 25700433, year := 2015, kind := .mechanistic, polarity := .supports, note := "Fn-EDA(-/-) mice exhibited prolonged times to first thrombus formation and complete occlusion and a significant decrease in the rate of thrombus growth (P < .05 vs Fn-EDA(+/+) mice)." },
    { pmid := 26508731, year := 2015, kind := .mechanistic, polarity := .supports, note := "In an FeCl3 injury-induced carotid artery thrombosis model, thrombus growth rate and the time to occlusion were prolonged in Fn-EDA(-/-)Apoe(-/-) mice (P<0.05 versus Apoe(-/-) mice)." },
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

def gene_LDLR_hypercholesterolemia : Statement where
  id := "gene_LDLR_hypercholesterolemia"
  text := "LDLR lowers hypercholesterolemia"
  claim := .effect g_ldlr .neg (.phenotype p_hypercholesterolemia)
  evidence := [
    { pmid := 2144923, year := 1990, kind := .mechanistic, polarity := .supports, note := "The Watanabe heritable hyperlipidemic (WHHL) rabbit reproduces human familial hypercholesterolemia due to a congenital low-density lipoprotein receptor deficiency and is characterized by elevated serum LDL cholesterol levels and early atherosclerosis." },
    { pmid := 8349823, year := 1993, kind := .mechanistic, polarity := .supports, note := "We conclude that the LDL receptor is responsible in part for the low levels of VLDL, IDL, and LDL in wild-type mice and that adenovirus-encoded LDL receptors can acutely reverse the hypercholesterolemic effects of LDL receptor deficiency." },
    { pmid := 9788969, year := 1998, kind := .mechanistic, polarity := .supports, note := "The plasma apo-B48 and LDL cholesterol levels were higher in Ldlr-/-Apob48/48 mice than in Apob48/48 mice, indicating that the LDL receptor plays a significant role in the removal of apo-B48-containing lipoproteins." }
  ]

def gene_APOA5_hypertriglyceridemia : Statement where
  id := "gene_APOA5_hypertriglyceridemia"
  text := "APOA5 lowers hypertriglyceridemia"
  claim := .effect g_apoa5 .neg (.phenotype p_hypertriglyceridemia)
  evidence := [
    { pmid := 11588264, year := 2001, kind := .mechanistic, polarity := .supports, note := "Mice expressing a human APOAV transgene showed a decrease in plasma triglyceride concentrations to one-third of those in control mice; conversely, knockout mice lacking Apoav had four times as much plasma triglycerides as controls." },
    { pmid := 12135615, year := 2002, kind := .mechanistic, polarity := .supports, note := "Mice lacking ApoA-V, a novel HDL-associated apolipoprotein identified by our group and independently by Pennacchio et al. [Science 294 (2001) 169], were recently shown to be hypertriglyceridemic." },
    { pmid := 12752569, year := 2003, kind := .mechanistic, polarity := .supports, note := "Transgenic mice overexpressing the homologous gene, apoa5, showed reduced plasma triglyceride levels, while knockout mice had greatly increased triglycerides, suggesting that human genetic variants affecting expression of the protein product, APOAV, might affect triglyceride levels." },
    { pmid := 15591215, year := 2005, kind := .mechanistic, polarity := .supports, note := "Because inactivation or hyperexpression of APOA5 gene, encoding apolipoprotein A-V (apoA-V), causes a marked increase or decrease of plasma triglycerides in mice, and because some common polymorphisms of this gene affect plasma triglycerides in humans, we have hypothesized that loss of function mutations in APOA5 gene might cause hypertriglyceridemia." },
    { pmid := 20966404, year := 2010, kind := .mechanistic, polarity := .supports, note := "Administration of apoA-V rHDL to hypertriglyceridemic apoav-/- mice resulted in a 60% reduction in plasma TG concentration after 4 hours." }
  ]

def gene_IRS1_hypertension : Statement where
  id := "gene_IRS1_hypertension"
  text := "IRS1 lowers hypertension"
  claim := .effect g_irs1 .neg (.phenotype p_hypertension)
  evidence := [
    { pmid := 9541510, year := 1998, kind := .mechanistic, polarity := .supports, note := "Blood pressure and plasma triglyceride levels were significantly higher in IRS-1 deficient mice than in normal mice." },
    { pmid := 23054891, year := 2012, kind := .review, polarity := .supports, note := "Whole-body IRS1 knockout (KO) mice are hypertensive and endothelial specific IRS1 KO mice display endothelial dysfunction [9], supporting the functional importance of intact IRS1-mediated PI3K signaling to eNOS." },
    { pmid := 23292334, year := 2013, kind := .review, polarity := .supports, note := "Mice with germline deletion of insulin receptor substrate-1 (IRS-1) are hypertensive and endothelial specific IRS-1 knockout mice display endothelial dysfunction,[30] demonstrating the importance of intact signaling via this pathway to eNOS." },
    { pmid := 25652709, year := 2015, kind := .mechanistic, polarity := .supports, note := "Mice lacking insulin receptor substrate-1, which model type 2 diabetes, showed a hypertensive phenotype with impaired endothelium-dependent vascular relaxation [32]." },
    { pmid := 28106778, year := 2017, kind := .review, polarity := .supports, note := "Mice lacking IRS-1 feature hypertension and impaired endothelium-dependent vasorelaxation [91]." },
    { pmid := 32964344, year := 2020, kind := .review, polarity := .supports, note := "In particular, transgenic mice with targeted disruption of the IRS-1 gene, exhibited higher BP and plasma triglyceride levels compared to wild-type mice." }
  ]

def gene_IRS1_hypertriglyceridemia : Statement where
  id := "gene_IRS1_hypertriglyceridemia"
  text := "IRS1 lowers hypertriglyceridemia"
  claim := .effect g_irs1 .neg (.phenotype p_hypertriglyceridemia)
  evidence := [
    { pmid := 9541510, year := 1998, kind := .mechanistic, polarity := .supports, note := "Blood pressure and plasma triglyceride levels were significantly higher in IRS-1 deficient mice than in normal mice." },
    { pmid := 22999242, year := 2012, kind := .review, polarity := .supports, note := "Insulin receptor substrate-1 (IRS-1) knockout mice, a nonobese animal model of insulin resistance, have impairments in endothelium-dependent vascular relaxation and hypertriglyceridemia (HTG) with low activity of lipoprotein lipase (LPL).12 This suggests that insulin resistance may play an important role in hypertriglyceridemia and endothelial dysfunction that may accelerate the progression of atherosclerosis." },
    { pmid := 23101478, year := 2012, kind := .mechanistic, polarity := .supports, note := "Accordingly an IRS1 knock-out mouse model displayed a MetS like phenotype with insulin resistance, increased blood pressure, increased triglycerides, decreased HDL cholesterol and decreased LPL activity [35]." },
    { pmid := 32964344, year := 2020, kind := .review, polarity := .supports, note := "In particular, transgenic mice with targeted disruption of the IRS-1 gene, exhibited higher BP and plasma triglyceride levels compared to wild-type mice." },
    { pmid := 37153892, year := 2023, kind := .review, polarity := .supports, note := "Studies have shown significant increases in blood pressure and triglyceride levels in IRS-1 deficient mice, accompanied by impaired endothelium-dependent vasodilation (29)." }
  ]

def gene_IRS1_glucoseIntolerance : Statement where
  id := "gene_IRS1_glucoseIntolerance"
  text := "IRS1 lowers glucose intolerance"
  claim := .effect g_irs1 .neg (.phenotype p_glucoseIntolerance)
  evidence := [
    { pmid := 7526222, year := 1994, kind := .mechanistic, polarity := .supports, note := "These mice had no IRS-1 and showed no evidence of IRS-1 phosphorylation or IRS-1-associated PI(3)K activity. They also had a 50 per cent reduction in intrauterine growth, impaired glucose tolerance, and a decrease in insulin/IGF-1-stimulated glucose uptake in vivo and in vitro." },
    { pmid := 9062343, year := 1997, kind := .mechanistic, polarity := .refutes, note := "Homozygous mice with insulin receptor substrate-1 (IRS-1) gene knockout showed normal glucose tolerance associated with insulin resistance and compensatory hyperinsulinemia." },
    { pmid := 29779018, year := 2018, kind := .mechanistic, polarity := .supports, note := "However, in contrast to several other long-lived mouse mutants, Irs1-/- mice are glucose intolerant and hyperinsulinaemic when young [13], and do not exhibit enhanced cellular (fibroblast or myoblast) stress resistance [37]." }
  ]

def gene_IRS1_impairedGlucoseTolerance : Statement where
  id := "gene_IRS1_impairedGlucoseTolerance"
  text := "IRS1 lowers impaired glucose tolerance"
  claim := .effect g_irs1 .neg (.phenotype p_impairedGlucoseTolerance)
  evidence := [
    { pmid := 7526222, year := 1994, kind := .mechanistic, polarity := .supports, note := "To elucidate the role of IRS-1 in insulin/IGF-1 action, we created IRS-1-deficient mice by targeted gene mutation. These mice had no IRS-1 and showed no evidence of IRS-1 phosphorylation or IRS-1-associated PI(3)K activity. They also had a 50 per cent reduction in intrauterine growth, impaired glucose tolerance, and a decrease in insulin/IGF-1-stimulated glucose uptake in vivo and in vitro." },
    { pmid := 9062343, year := 1997, kind := .mechanistic, polarity := .refutes, note := "Homozygous mice with insulin receptor substrate-1 (IRS-1) gene knockout showed normal glucose tolerance associated with insulin resistance and compensatory hyperinsulinemia." },
    { pmid := 29779018, year := 2018, kind := .mechanistic, polarity := .supports, note := "However, in contrast to several other long-lived mouse mutants, Irs1-/- mice are glucose intolerant and hyperinsulinaemic when young [13], and do not exhibit enhanced cellular (fibroblast or myoblast) stress resistance [37]." }
  ]

def gene_SCARB1_hypercholesterolemia : Statement where
  id := "gene_SCARB1_hypercholesterolemia"
  text := "SCARB1 lowers hypercholesterolemia"
  claim := .effect g_scarb1 .neg (.phenotype p_hypercholesterolemia)
  evidence := [
    { pmid := 9356497, year := 1997, kind := .mechanistic, polarity := .supports, note := "To test directly the normal role of SR-BI in HDL metabolism, we generated mice with a targeted null mutation in the SR-BI gene. In heterozygous and homozygous mutants relative to wild-type controls, plasma cholesterol concentrations were increased by approximately 31% and 125%, respectively, because of the formation of large, apolipoprotein A-I (apoA-I)-containing particles, and adrenal gland cholesterol content decreased by 42% and 72%, respectively." },
    { pmid := 16964311, year := 2006, kind := .mechanistic, polarity := .supports, note := "Attenuated SR-BI expression in hypomSR-BI mice resulted in 2-fold elevation in plasma total cholesterol (TC) levels." },
    { pmid := 21836069, year := 2011, kind := .mechanistic, polarity := .supports, note := "4–7 Mice lacking SR-BI exhibit a 2-fold increase in plasma cholesterol levels and are susceptible to atherosclerosis." },
    { pmid := 22652597, year := 2012, kind := .mechanistic, polarity := .supports, note := "As SR-BI(-/-) mice have increased plasma cholesterol levels and abnormal HDL particles, we tested SR-BI(-/-) mice with an SR-BI liver transgene that normalizes both parameters." }
  ]

def gene_LIPC_hypercholesterolemia : Statement where
  id := "gene_LIPC_hypercholesterolemia"
  text := "LIPC lowers hypercholesterolemia"
  claim := .effect g_lipc .neg (.phenotype p_hypercholesterolemia)
  evidence := [
    { pmid := 7852377, year := 1995, kind := .mechanistic, polarity := .supports, note := "No mRNA for HL was detected in the liver of homozygous mutants, and no HL activity was detected in their plasma. Total cholesterol levels in plasma of mutant mice were increased by about 30% compared with wild type animals." },
    { pmid := 9153204, year := 1997, kind := .mechanistic, polarity := .supports, note := "Mice lacking both HL and apoE (hhee) have a plasma total cholesterol of 917 +/- 252 mg/dl (n = 24), which is 184% that of mice lacking only apoE (HHee; 497 +/- 161 mg/dl, n = 20, p < 0." },
    { pmid := 26423094, year := 2015, kind := .mechanistic, polarity := .supports, note := "In the present study, we demonstrate that hepatic lipase (HL)-inactivation in mice fed with a high-fat, high-cholesterol diet produced dyslipidemia including hypercholesterolemia, hypertriglyceridemia and increased non-esterified fatty acid levels." }
  ]

def gene_LIPG_hypercholesterolemia : Statement where
  id := "gene_LIPG_hypercholesterolemia"
  text := "LIPG lowers hypercholesterolemia"
  claim := .effect g_lipg .neg (.phenotype p_hypercholesterolemia)
  evidence := [
    { pmid := 12601178, year := 2003, kind := .mechanistic, polarity := .supports, note := "EL(-/-) mice have elevated plasma and HDL cholesterol, and increased apolipoproteins A-I and E." },
    { pmid := 12909635, year := 2003, kind := .mechanistic, polarity := .supports, note := "Overexpression of wild-type EL was associated with a significantly increased postheparin-plasma phospholipase activity and dramatically decreased levels of total cholesterol, HDL cholesterol, phospholipids, and apoA-I. Injection of AdELS149A did not result in increased phospholipase activity confirming that ELS149A was catalytically inactive." },
    { pmid := 28546217, year := 2017, kind := .mechanistic, polarity := .supports, note := "Overexpression of EL in the liver protected against cholesterol-induced hypercholesterolemia and atherosclerosis." },
    { pmid := 32646941, year := 2020, kind := .mechanistic, polarity := .supports, note := "The combined deletion of Lipg and Ldlr exacerbated the lipid phenotypes on chow diet, with Lipg−/−Ldlr−/− mice displaying substantially higher cholesterol levels than Ldlr−/− mice (Fig. 1C, supplemental Fig. S2A) (41). In addition to further elevated HDL-C, the increase in VLDL-C and LDL-C was particularly notable (Fig. 1C)." },
    { pmid := 34543263, year := 2021, kind := .mechanistic, polarity := .supports, note := "In the fasting state, Lipg-/- mice have elevated total cholesterol, HDL-C, nonHDL-C, and phospholipids compared to WT mice." }
  ]

def gene_PPARG_impairedGlucoseTolerance : Statement where
  id := "gene_PPARG_impairedGlucoseTolerance"
  text := "PPARG lowers impaired glucose tolerance"
  claim := .effect g_pparg .neg (.phenotype p_impairedGlucoseTolerance)
  evidence := [
    { pmid := 15919792, year := 2005, kind := .mechanistic, polarity := .supports, note := "GTTs performed in 16-week-old male and female mice fed normal diet revealed glucose intolerance in PPARγ2 knockout male mice, but not in females (Fig. 6A)." },
    { pmid := 20401461, year := 2010, kind := .mechanistic, polarity := .supports, note := "Macrophage-specific PPAR-γ deficiency impairs M2 activation [14] and causes insulin resistance and glucose intolerance in mice [14, 15]." },
    { pmid := 20401461, year := 2010, kind := .mechanistic, polarity := .refutes, note := "As previously reported, the female MORE-PGKO mice were not diabetic and the GTT showed enhanced glucose tolerance compared with LC mice (Fig. 1c,d), and they had higher insulin levels than LC mice during GTT (Fig. 1e)." }
  ]

def gene_TCF7L2_impairedGlucoseTolerance : Statement where
  id := "gene_TCF7L2_impairedGlucoseTolerance"
  text := "TCF7L2 lowers impaired glucose tolerance"
  claim := .effect g_tcf7l2 .neg (.phenotype p_impairedGlucoseTolerance)
  evidence := [
    { pmid := 22717537, year := 2012, kind := .mechanistic, polarity := .supports, note := "However, unlike GLP-1 receptor null mice, which have disturbed glucose tolerance irrespective of whether glucose was administered by the oral or intraperitoneal route [47], glucose intolerance in pTcf7l2 mice was milder and more pronounced with age (Fig. 2, 3) or following a high fat diet (Fig. 6A)." },
    { pmid := 22717537, year := 2012, kind := .mechanistic, polarity := .refutes, note := "Transgenic mice containing three copies of full-length Tcf7l2 cDNA driven by the enhancer region had increased Tcf7l2 expression and impaired glucose tolerance, while deletion of exon 11 of Tcf7l2 led to improved glucose tolerance in heterozygote mice [33]." },
    { pmid := 22719219, year := 2012, kind := .mechanistic, polarity := .refutes, note := "However, we surprisingly found a slightly increase in the expression of Pck1, another rate-limiting enzyme in hepatic gluconeogenesis in the liver from Tcf7l2+/- mice and the wild-type primary hepatocytes of Tcf7l2 knocked-down, despite the decreased blood glucose and improved glucose intolerance in the Tcf7l2+/- mice." },
    { pmid := 23028378, year := 2012, kind := .mechanistic, polarity := .supports, note := "Knockdown of hepatic TCF7L2 promoted increased blood glucose levels and glucose intolerance with increased gluconeogenic gene expression in wild-type mice, in accordance with the PCR array data showing that only the gluconeogenic pathway is specifically up-regulated upon depletion of hepatic TCF7L2." },
    { pmid := 25398947, year := 2015, kind := .mechanistic, polarity := .supports, note := "Recent work from Guy Rutter's laboratory has shown that a beta cell-specific knock-out of Tcf7l2 leads to decreased beta cell volume, decreased insulin secretion, and subsequent glucose intolerance in mice fed high fat diet (23)." },
    { pmid := 25398947, year := 2015, kind := .mechanistic, polarity := .refutes, note := "Here, we use a humanized mouse model overexpressing Tcf7l2, resulting in glucose intolerance, to infer the contribution of Tcf7l2 overexpression in beta cells and in other tissues to the metabolic phenotypes displayed by these mice." },
    { pmid := 30948248, year := 2019, kind := .mechanistic, polarity := .supports, note := "When challenged with a high-fat diet, conditional deletion of TCF7L2 in adipocytes led to impaired glucose tolerance, impaired insulin sensitivity, promoted weight gain, and increased adipose tissue mass." },
    { pmid := 30948248, year := 2019, kind := .mechanistic, polarity := .refutes, note := "In contrast, mice with deletion of TCF7L2 in the liver have improved glucose tolerance and reduced gluconeogenesis, while mice overexpressing TCF7L2 in the liver are glucose intolerant [134]." },
    { pmid := 33068125, year := 2021, kind := .mechanistic, polarity := .supports, note := "Thus, on a normal chow diet, male heterozygote knockout mice (aTCF7L2het) exhibited impaired glucose tolerance at 16 weeks (p = 0.03) and increased fat mass (1.4 ± 0.1-fold, p = 0.007) but no changes in insulin secretion." }
  ]

def gene_HNF1A_hypercholesterolemia : Statement where
  id := "gene_HNF1A_hypercholesterolemia"
  text := "HNF1A lowers hypercholesterolemia"
  claim := .effect g_hnf1a .neg (.phenotype p_hypercholesterolemia)
  evidence := [
    { pmid := 21176092, year := 2011, kind := .mechanistic, polarity := .supports, note := "HNF-1α-null mice show corresponding defects in liver and β cell functions and have hyperglycemia, hypercholesterolemia, and low levels of IGF-1 (Lee et al. 1998; Shih et al. 2001a; Shih et al. 2001b)." },
    { pmid := 25652089, year := 2015, kind := .mechanistic, polarity := .refutes, note := "Furthermore, we observed a modest but significant reduction in circulating LDL cholesterol after knockdown of HNF1α in these normolipidemic mice." },
    { pmid := 34771521, year := 2021, kind := .review, polarity := .supports, note := "Whole-body knockout Hnf1α mice suffered from hyperglycemia, hypercholesterolemia, and fatty liver, indicating the essential role of HNF1α in liver function and fat metabolism [71,72]." }
  ]

def gene_PCSK9_hypercholesterolemia : Statement where
  id := "gene_PCSK9_hypercholesterolemia"
  text := "PCSK9 raises hypercholesterolemia"
  claim := .effect g_pcsk9 .pos (.phenotype p_hypercholesterolemia)
  evidence := [
    { pmid := 15654334, year := 2005, kind := .mechanistic, polarity := .supports, note := "These mutations are probably gain-of-function mutations, as overexpression of PCSK9 in the liver of mice produces hypercholesterolemia by reducing LDLR number." },
    { pmid := 15805190, year := 2005, kind := .mechanistic, polarity := .supports, note := "Missense mutations in PCSK9 cause an autosomal dominant form of hypercholesterolemia in humans, likely due to a gain-of-function mechanism because overexpression of either WT or mutant PCSK9 reduces hepatic LDL receptor protein (LDLR) in mice." },
    { pmid := 17080197, year := 2006, kind := .mechanistic, polarity := .supports, note := "Transgenic mice overexpressing human PCSK9 in liver secreted large amounts of the protein into plasma, which increased plasma LDL cholesterol concentrations to levels similar to those of LDLR-knockout mice." },
    { pmid := 23283366, year := 2013, kind := .mechanistic, polarity := .supports, note := "D374Y-PCSK9 transgenic pigs displayed reduced hepatic low-density lipoprotein (LDL) receptor levels, impaired LDL clearance, severe hypercholesterolemia, and spontaneous development of progressive atherosclerotic lesions that could be visualized by noninvasive imaging." },
    { pmid := 24094767, year := 2014, kind := .observational, polarity := .supports, note := "Genetics studies have shown that loss-of-function mutations in PCSK9 result in reduced plasma LDL cholesterol and decreased risk of coronary heart disease." }
  ]

def gene_APOB_hypercholesterolemia : Statement where
  id := "gene_APOB_hypercholesterolemia"
  text := "APOB raises hypercholesterolemia"
  claim := .effect g_apob .pos (.phenotype p_hypercholesterolemia)
  evidence := [
    { pmid := 3399894, year := 1988, kind := .observational, polarity := .supports, note := "This short deletion, which results in a frameshift and a premature stop codon, accounts for the truncated apo-B species and explains the low apo-B and low cholesterol levels in this family." },
    { pmid := 8460149, year := 1993, kind := .mechanistic, polarity := .supports, note := "Mice containing this allele display all of the hallmarks of human hypobetalipoproteinemia: they produce a truncated apoB protein, apoB70, and have markedly decreased plasma concentrations of apoB, beta-lipoproteins, and total cholesterol." },
    { pmid := 7878058, year := 1995, kind := .mechanistic, polarity := .supports, note := "Mice that were heterozygous for the disrupted apolipoprotein B allele had an approximately 20% reduction in plasma cholesterol levels, markedly reduced plasma concentrations of the pre-beta and beta-migrating lipoproteins, and an approximately 70% reduction in plasma apolipoprotein B levels." },
    { pmid := 15716585, year := 2005, kind := .mechanistic, polarity := .supports, note := "The lead apoB-100 antisense compound, ISIS 147764, reduced apoB-100 mRNA levels in the liver and serum apoB-100 levels in a dose- and time-dependent manner. Consistent with those findings, total cholesterol and LDL-C decreased by 25-55% and 40-88%, respectively." },
    { pmid := 20615897, year := 2010, kind := .mechanistic, polarity := .supports, note := "Given the relationship between the hepatic apoB expression, hepatic VLDL secretion and plasma LDL levels, inhibition of apoB mRNA will lead to a reduction of plasma LDL-cholesterol levels." }
  ]

def gene_LIPA_hypercholesterolemia : Statement where
  id := "gene_LIPA_hypercholesterolemia"
  text := "LIPA lowers hypercholesterolemia"
  claim := .effect g_lipa .neg (.phenotype p_hypercholesterolemia)
  evidence := [
    { pmid := 28322747, year := 2017, kind := .mechanistic, polarity := .refutes, note := "In contrast to the marked dyslipidemia frequently seen in CESD patients [26–28], LAL-deficient mice, depending considerably on their strain background, do not develop elevated plasma total cholesterol concentrations although there may be a shift in their lipoprotein composition [20, 38]." },
    { pmid := 28402950, year := 2017, kind := .observational, polarity := .supports, note := "LAL-D patients have elevated LDL-cholesterol concentrations, reduced HDL-cholesterol levels and develop atherosclerosis [6], indicating a critical role for LAL in cellular lipoprotein and lipid metabolism." },
    { pmid := 30639734, year := 2019, kind := .mechanistic, polarity := .supports, note := "LAL deficiency (LAL-D) in both humans and mice leads to hepatomegaly, hypercholesterolemia, and shortened life span." },
    { pmid := 34416392, year := 2021, kind := .mechanistic, polarity := .supports, note := "LAL deficiency in human and mice leads to hypercholesterolemia, hepatic CE deposition, and atherosclerosis." },
    { pmid := 36204319, year := 2022, kind := .review, polarity := .supports, note := "In contrast to CESD, where very low LAL activity results in elevated LDL-C, low HDL-C levels and increased risk of atherosclerosis (Dubland and Francis, 2015), CAD risk variants have generally not been found to be associated with alterations in plasma lipid levels." },
    { pmid := 37595802, year := 2023, kind := .mechanistic, polarity := .supports, note := "Furthermore, Lal−/− mice have increased circulating total cholesterol (TC) levels, with elevated LDL- and decreased HDL-cholesterol (14)." }
  ]

def gene_ABCG5_hypercholesterolemia : Statement where
  id := "gene_ABCG5_hypercholesterolemia"
  text := "ABCG5 lowers hypercholesterolemia"
  claim := .effect g_abcg5 .neg (.phenotype p_hypercholesterolemia)
  evidence := [
    { pmid := 15175362, year := 2004, kind := .mechanistic, polarity := .supports, note := "On a Western diet (21% fat, 0.2% cholesterol), G5G8Tg; Ldlr-/- mice had a 30% reduction in the level of hepatic cholesterol and 45% lower plasma cholesterol levels than the Ldlr-/- mice." },
    { pmid := 28521186, year := 2017, kind := .observational, polarity := .supports, note := "Sitosterolemia is a recessive disorder characterized by high plasma levels of cholesterol and plant sterols due to mutations in the ABCG5 or the ABCG8 gene, leading to a loss of function of the ATP-binding cassette (ABC) heterodimer transporter G5-G8." },
    { pmid := 30033951, year := 2018, kind := .review, polarity := .supports, note := "Another group showed that a portion of hypercholesterolemia other than FH could be explained by a deleterious mutation in ABCG5 or ABCG8 gene14)." }
  ]

def gene_ABCG8_hypercholesterolemia : Statement where
  id := "gene_ABCG8_hypercholesterolemia"
  text := "ABCG8 lowers hypercholesterolemia"
  claim := .effect g_abcg8 .neg (.phenotype p_hypercholesterolemia)
  evidence := [
    { pmid := 28521186, year := 2017, kind := .observational, polarity := .supports, note := "Sitosterolemia is a recessive disorder characterized by high plasma levels of cholesterol and plant sterols due to mutations in the ABCG5 or the ABCG8 gene, leading to a loss of function of the ATP-binding cassette (ABC) heterodimer transporter G5-G8." },
    { pmid := 30033951, year := 2018, kind := .review, polarity := .supports, note := "We previously showed that a portion of hypercholesterolemia other than FH could be explained by a deleterious mutation in the ABCG8 gene20)." }
  ]

def gene_TRIB1_hypertriglyceridemia : Statement where
  id := "gene_TRIB1_hypertriglyceridemia"
  text := "TRIB1 lowers hypertriglyceridemia"
  claim := .effect g_trib1 .neg (.phenotype p_hypertriglyceridemia)
  evidence := [
    { pmid := 21084752, year := 2010, kind := .mechanistic, polarity := .supports, note := "Hepatic-specific overexpression of Trib1 reduced levels of plasma TG and cholesterol by reducing VLDL production; conversely, Trib1-knockout mice showed elevated levels of plasma TG and cholesterol due to increased VLDL production." },
    { pmid := 24389359, year := 2014, kind := .mechanistic, polarity := .supports, note := "The overexpression of TRIB1 reduced, whereas induction of the shRNA template increased, plasma glucose, TG, and cholesterol and simultaneously hepatic TG and glycogen levels." },
    { pmid := 31018662, year := 2019, kind := .review, polarity := .supports, note := "To address the TRIB1 molecular mechanism, we previously generated mice with liver-specific knockout of Trib1 (Trib1_LSKO), and these mice exhibit significant increases in plasma cholesterol and triglycerides.20 Hepatic lipogenic gene expression and de novo lipogenesis are increased in Trib1_LSKO livers, leading to hepatic steatosis and the aforementioned increase in plasma ALT levels." },
    { pmid := 34890852, year := 2022, kind := .mechanistic, polarity := .supports, note := "Subsequent in vivo studies confirmed the role of hepatic TRIB1 in these metabolic phenotypes, as liver-specific overexpression of Trib1 in mice decreases plasma cholesterol and TGs [12], whereas hepatic deletion of Trib1 increases plasma cholesterol and TGs and also increases hepatic steatosis due to elevated de novo lipogenesis [13]." },
    { pmid := 34890852, year := 2022, kind := .mechanistic, polarity := .refutes, note := "Here, we report the first adipocyte-specific Trib1 knockout mouse and show that these mice have an overall improved metabolic phenotype with increased plasma adiponectin levels, decreased plasma TG and cholesterol levels, and improved glucose tolerance." }
  ]

def gene_COL6A3_glucoseIntolerance : Statement where
  id := "gene_COL6A3_glucoseIntolerance"
  text := "COL6A3 raises glucose intolerance"
  claim := .effect g_col6a3 .pos (.phenotype p_glucoseIntolerance)
  evidence := [
    { pmid := 24647224, year := 2014, kind := .mechanistic, polarity := .supports, note := "Endotrophin overexpressing mice display a larger area under the curve for the OGTT, and show a less significant decrease in plasma glucose levels upon injection of insulin during an ITT." },
    { pmid := 38569471, year := 2024, kind := .mechanistic, polarity := .supports, note := "Studies conducted in rodent models have shown: i) increased adipose tissue fibrosis causes systemic insulin resistance35, possibly mediated by the type VI collagen cleavage product endotrophin that is released into the circulation and causes both glucose intolerance and insulin resistance36,37; ii) adipose tissue inflammation and increased adipose tissue macrophages associated with obesity secrete proinflammatory adipokines/cytokines38 and exosomes containing specific miRNAs into the circulation that cause liver and skeletal muscle insulin resistance39; and iii) enhancing adipose tissue glucose transport and lipogenesis increases whole body insulin sensitivity40,41." }
  ]

def gene_CDKN1A_hypercholesterolemia : Statement where
  id := "gene_CDKN1A_hypercholesterolemia"
  text := "CDKN1A lowers hypercholesterolemia"
  claim := .effect g_cdkn1a .neg (.phenotype p_hypercholesterolemia)
  evidence := [
    { pmid := 19604372, year := 2009, kind := .mechanistic, polarity := .supports, note := "A significant (p < 0.05) increase in circulating levels of cholesterol was observed when levels in sera of wild-type and p21-/- mice fed with high fat diet were compared." },
    { pmid := 31097688, year := 2019, kind := .mechanistic, polarity := .supports, note := "Ad-p21 infection reduced lipogenesis and liver triglyceride content, as well as circulating total cholesterol, high-density lipoprotein (HDL)-cholesterol, and low-density lipoprotein (LDL)-cholesterol concentrations (Fig. 7a, b)." }
  ]

def gene_LDLR_elevatedLDLC : Statement where
  id := "gene_LDLR_elevatedLDLC"
  text := "LDLR lowers elevated circulating LDL-C concentration"
  claim := .effect g_ldlr .neg (.phenotype p_elevatedCirculatingLDLCConcentration)
  evidence := [
    { pmid := 19852847, year := 2009, kind := .mechanistic, polarity := .supports, note := "LDLR-/- mice spontaneously develop moderately increased total plasma cholesterol levels and increased LDL-C when fed a standard low cholesterol rodent chow diet (~4-6% fat, 0.04% or less cholesterol)." },
    { pmid := 22461740, year := 2012, kind := .review, polarity := .supports, note := "Defect in LDLR function or expression triggers elevated LDL cholesterol and results in major atherosclerotic diseases." },
    { pmid := 24691380, year := 2014, kind := .mechanistic, polarity := .supports, note := "When fed a standard swine diet (low fat, no cholesterol), LDLR+/- pigs exhibited a moderate, but consistent increase in total and LDL cholesterol, while LDLR-/- pigs had considerably elevated levels." },
    { pmid := 25413784, year := 2014, kind := .mechanistic, polarity := .supports, note := "Total (fasting) plasma cholesterol (TC) values were approximately three-fold higher in the Ldlr-/- mice compared with theC57BL/6 J mice (t(4) = 4.08, P = 0.02) due to an eight-fold increase in LDL-c (t(4) = 3.77, P = 0.02), whereas there was no significant change in HDL-c (t(4) = 2.31, P = 0.14)." },
    { pmid := 25474576, year := 2014, kind := .mechanistic, polarity := .supports, note := "It is known that elimination of functional LDLR in mice (in a knock-out transgenic strain) elevates LDLc levels [2]." },
    { pmid := 24603306, year := 2015, kind := .mechanistic, polarity := .supports, note := "Ldlr plays a critical role in the regulation of plasma LDL-cholesterol levels,10,11 a key determinant of atherogenesis.17 Mice overexpressing hepatic Ldlr have reduced plasma LDL-cholesterol levels and are protected from plaque formation, whereas Ldlr-deficient mice exhibit increased levels of plasma LDL- and VLDL-cholesterol and are prone to atherosclerosis when exposed to a high-cholesterol diet.4,18 We show that Ldlr protein expression is increased despite no change in Ldlr mRNA, indicating a post-translational mechanism." },
    { pmid := 26445568, year := 2015, kind := .review, polarity := .supports, note := "When fed a high fat/high cholesterol diet, Ldlr-/- mice show severely increased plasma levels of LDL-C, develop atherosclerosis, and are susceptible to obesity and diabetes[12-14]." },
    { pmid := 27019638, year := 2016, kind := .review, polarity := .supports, note := "Plasma lipoproteins revealed a remarkable increase in LDL-cholesterol levels in LDLR -/- mice, while unregulated hepatic LDLR expression significantly decreased the hepatic lipid content49." },
    { pmid := 28302950, year := 2017, kind := .review, polarity := .supports, note := "As compared to LDLR knockout (KO) mice, which have a 15-fold increase in plasma LDL-C, this PCSK9 overexpression model exhibits a more modest (5-fold) increase in plasma LDL-C despite the fact that, as in the LDLR KO model, there is no demonstrable LDLR in the liver12)." },
    { pmid := 31323736, year := 2019, kind := .mechanistic, polarity := .supports, note := "The results showed that VLDL and LDL peaks of LDLR+/− hamsters were obviously higher than WT hamsters, and there was no difference in HDL peaks between WT and LDLR+/− hamsters (Figure 1C)." },
    { pmid := 31767163, year := 2019, kind := .mechanistic, polarity := .supports, note := "Objective In familial hypercholesterolemia (FH), mutations in the low-density lipoprotein (LDL) receptor (LDLr) gene result in increased plasma LDL cholesterol." },
    { pmid := 33258000, year := 2020, kind := .review, polarity := .supports, note := "Mutations in the LDLR gene in humans cause familial hypercholesterolemia, with elevated plasma LDL cholesterol levels and deposition of cholesterol in vessels leading to the formation of atherosclerotic plaques [23, 110]." },
    { pmid := 33519890, year := 2020, kind := .review, polarity := .supports, note := "LDLR mutations affect the binding of LDL-C to LDLR and cause the accumulation of LDL-C in circulation." },
    { pmid := 37371118, year := 2023, kind := .review, polarity := .supports, note := "Zhao et al. [210] first generated an LDLR loss-of-function mouse model by introducing a nonsense point mutation using CRISPR base editing technology that caused a remarkable increase in LDL cholesterol on a high-fat diet and severe atherosclerosis in the aortae." }
  ]

def gene_LIPA_monocyteRecruitmentAndMacrophageFoamCellFormation : Statement where
  id := "gene_LIPA_monocyteRecruitmentAndMacrophageFoamCellFormation"
  text := "LIPA lowers macrophage foam cell formation"
  claim := .effect g_lipa .neg (.phenotype s_monocyteRecruitmentAndMacrophageFoamCellFormation)
  evidence := [
    { pmid := 25699256, year := 2015, kind := .review, polarity := .supports, note := "As LAL hydrolyzes lipoprotein CE, the loss of LAL function due to excess FC within the lysosome contributes to the formation of foam cells and the altered distribution of lipid stores within these cells." },
    { pmid := 28402950, year := 2017, kind := .mechanistic, polarity := .supports, note := "Lal-deficient (-/-) macrophages accumulate neutral lipids, mainly cholesteryl esters, within lysosomes." },
    { pmid := 28882870, year := 2017, kind := .inVitro, polarity := .supports, note := "In nonlipid loaded state, LIPA -/- IPSDM had high levels of cholesteryl ester mass compared with minute amounts in control IPSDM." },
    { pmid := 29599133, year := 2018, kind := .inVitro, polarity := .supports, note := "Elevated levels of 3H-CE and low 3H-UC in lal−/− macrophages prior to addition of apoAI were recapitulated in lal+/+ macrophages treated with the lysosomal inhibitor chloroquine, confirming the dependence of this observation in lal−/− macrophages on deficiency of LAL activity (Supplemental Figure I)." }
  ]

-- gene_FOXC1_advancedAtheromaWithNecroticCoreAndFibrousCap: no sound quote, no statement.

end BioLean.Diseases.CoronaryArteryDisease
