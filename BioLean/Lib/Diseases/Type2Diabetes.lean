import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `Type_2_Diabetes_Mellitus.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.Type2Diabetes
open BioLean.Disease

/-! ## Steps -/

def s_whiteAdiposeTissueInflammation : Entity .phenotype := ⟨"BIOLEAN:type_2_diabetes.white_adipose_tissue_inflammation", "White Adipose Tissue Inflammation"⟩
def s_impairedGLUT4MediatedGlucoseUptake : Entity .phenotype := ⟨"BIOLEAN:type_2_diabetes.impaired_glut4_mediated_glucose_uptake", "Impaired GLUT4-Mediated Glucose Uptake"⟩
def s_insulinStimulatedAdipocyteFattyAcidUptakeViaFATP1 : Entity .phenotype := ⟨"BIOLEAN:type_2_diabetes.insulin_stimulated_adipocyte_fatty_acid_uptake_via_fatp1", "Insulin-Stimulated Adipocyte Fatty Acid Uptake via FATP1"⟩
def s_insulinResistance : Entity .process := ⟨"GO:0008286", "insulin receptor signaling pathway"⟩
def s_betaCellDysfunction : Entity .process := (⟨"GO:0030073", "insulin secretion"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0000169", "type B pancreatic cell"⟩ : Entity .cellType) }
def s_hepaticGlucoseOverproduction : Entity .process := (⟨"GO:0006094", "gluconeogenesis"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0000182", "hepatocyte"⟩ : Entity .cellType) }
def s_mitochondrialDysfunctionAndOxidativeStress : Entity .phenotype := ⟨"BIOLEAN:type_2_diabetes.mitochondrial_dysfunction_and_oxidative_stress", "Mitochondrial Dysfunction and Oxidative Stress"⟩
def s_ceramideAccumulation : Entity .process := ⟨"GO:0046513", "ceramide biosynthetic process"⟩
def s_diacylglycerolAccumulation : Entity .function := (⟨"GO:0004697", "diacylglycerol-dependent serine/threonine kinase activity"⟩ : Entity .function).inCtx { cellType := some (⟨"CL:0000188", "cell of skeletal muscle"⟩ : Entity .cellType) }
def s_isletAmyloidPolypeptideOligomerProteotoxicity : Entity .process := (⟨"GO:0051260", "protein homooligomerization"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0000169", "type B pancreatic cell"⟩ : Entity .cellType) }
def s_incretinAxisDysfunction : Entity .phenotype := ⟨"BIOLEAN:type_2_diabetes.incretin_axis_dysfunction", "Incretin Axis Dysfunction"⟩
def s_chronicHyperglycemia : Entity .phenotype := ⟨"BIOLEAN:type_2_diabetes.chronic_hyperglycemia", "Chronic Hyperglycemia"⟩
def s_glp1ReceptorEngagementIncretinMimeticTarget : Entity .function := ⟨"GO:0044508", "glucagon-like peptide 1 receptor activity"⟩

/-! ## Symptoms and other link targets -/

def p_hyperglycemia : Entity .phenotype := ⟨"HP:0003074", "Hyperglycemia"⟩
def p_polydipsia : Entity .phenotype := ⟨"HP:0001959", "Polydipsia"⟩
def p_polyuria : Entity .phenotype := ⟨"HP:0000103", "Polyuria"⟩
def p_obesity : Entity .phenotype := ⟨"HP:0001513", "Obesity"⟩
def p_fatigue : Entity .phenotype := ⟨"HP:0012378", "Fatigue"⟩
def p_insulinResistance : Entity .phenotype := ⟨"HP:0000855", "Insulin resistance"⟩
def p_impairedGlucoseTolerance : Entity .phenotype := ⟨"HP:0001952", "Glucose intolerance"⟩
def p_hyperinsulinemia : Entity .phenotype := ⟨"HP:0000842", "Hyperinsulinemia"⟩
def p_diabeticRetinopathy : Entity .phenotype := ⟨"HP:0000488", "Retinopathy"⟩
def p_peripheralNeuropathy : Entity .phenotype := ⟨"HP:0009830", "Peripheral neuropathy"⟩

/-! ## Genes -/

def g_tcf7l2 : Entity .gene := ⟨"HGNC:11641", "TCF7L2"⟩
def g_pparg : Entity .gene := ⟨"HGNC:9236", "PPARG"⟩
def g_kcnj11 : Entity .gene := ⟨"HGNC:6257", "KCNJ11"⟩
def g_slc30a8 : Entity .gene := ⟨"HGNC:20303", "SLC30A8"⟩
def g_tbc1d4 : Entity .gene := ⟨"HGNC:19165", "TBC1D4"⟩
def g_capn10 : Entity .gene := ⟨"HGNC:1477", "CAPN10"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "White Adipose Tissue Inflammation", target := .phenotype s_whiteAdiposeTissueInflammation, curie := s_whiteAdiposeTissueInflammation.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000448", label := "white adipocyte" }, { slot := "cell_types", curie := "CL:0000863", label := "M1 macrophage" }, { slot := "genes", curie := "hgnc:11892", label := "TNF" }, { slot := "biological_processes", curie := "GO:0006954", label := "inflammatory response", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0032640", label := "tumor necrosis factor production", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0019433", label := "triglyceride catabolic process", modifier := "INCREASED" }, { slot := "locations", curie := "UBERON:0001347", label := "white adipose tissue" }] },
  { name := "Impaired GLUT4-Mediated Glucose Uptake", target := .phenotype s_impairedGLUT4MediatedGlucoseUptake, curie := s_impairedGLUT4MediatedGlucoseUptake.curie,
    grounding := .severalTerms, annotations := [{ slot := "genes", curie := "hgnc:18649", label := "GULP1" }, { slot := "genes", curie := "hgnc:16467", label := "ACAP1" }, { slot := "genes", curie := "hgnc:659", label := "ARF6" }, { slot := "genes", curie := "hgnc:19165", label := "TBC1D4" }, { slot := "cell_types", curie := "CL:0000136", label := "adipocyte" }, { slot := "cell_types", curie := "CL:0000188", label := "cell of skeletal muscle" }, { slot := "biological_processes", curie := "GO:0008286", label := "insulin receptor signaling pathway" }, { slot := "biological_processes", curie := "GO:0015031", label := "protein transport" }] },
  { name := "Insulin-Stimulated Adipocyte Fatty Acid Uptake via FATP1", target := .phenotype s_insulinStimulatedAdipocyteFattyAcidUptakeViaFATP1, curie := s_insulinStimulatedAdipocyteFattyAcidUptakeViaFATP1.curie,
    grounding := .severalTerms, annotations := [{ slot := "genes", curie := "hgnc:10995", label := "SLC27A1" }, { slot := "genes", curie := "hgnc:10998", label := "SLC27A4" }, { slot := "cell_types", curie := "CL:0000448", label := "white adipocyte" }, { slot := "cell_types", curie := "CL:0000188", label := "cell of skeletal muscle" }, { slot := "biological_processes", curie := "GO:0044539", label := "long-chain fatty acid import into cell", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0008286", label := "insulin receptor signaling pathway" }, { slot := "molecular_functions", curie := "GO:0005324", label := "long-chain fatty acid transmembrane transporter activity" }, { slot := "locations", curie := "UBERON:0001347", label := "white adipose tissue" }] },
  { name := "Insulin Resistance", target := .process s_insulinResistance, curie := s_insulinResistance.curie,
    grounding := .term, annotations := [{ slot := "genes", curie := "hgnc:9236", label := "PPARG" }, { slot := "cell_types", curie := "CL:0000182", label := "hepatocyte" }, { slot := "cell_types", curie := "CL:0000188", label := "cell of skeletal muscle" }, { slot := "cell_types", curie := "CL:0000136", label := "adipocyte" }, { slot := "biological_processes", curie := "GO:0008286", label := "insulin receptor signaling pathway" }] },
  { name := "Beta Cell Dysfunction", target := .process s_betaCellDysfunction, curie := s_betaCellDysfunction.curie,
    grounding := .term, annotations := [{ slot := "genes", curie := "hgnc:6257", label := "KCNJ11" }, { slot := "genes", curie := "hgnc:20303", label := "SLC30A8" }, { slot := "cell_types", curie := "CL:0000169", label := "type B pancreatic cell" }, { slot := "biological_processes", curie := "GO:0030073", label := "insulin secretion" }] },
  { name := "Hepatic Glucose Overproduction", target := .process s_hepaticGlucoseOverproduction, curie := s_hepaticGlucoseOverproduction.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000182", label := "hepatocyte" }, { slot := "biological_processes", curie := "GO:0006094", label := "gluconeogenesis" }] },
  { name := "Mitochondrial Dysfunction and Oxidative Stress", target := .phenotype s_mitochondrialDysfunctionAndOxidativeStress, curie := s_mitochondrialDysfunctionAndOxidativeStress.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000169", label := "type B pancreatic cell" }, { slot := "cell_types", curie := "CL:0000188", label := "cell of skeletal muscle" }, { slot := "biological_processes", curie := "GO:0006979", label := "response to oxidative stress" }, { slot := "biological_processes", curie := "GO:0000422", label := "autophagy of mitochondrion" }] },
  { name := "Ceramide Accumulation", target := .process s_ceramideAccumulation, curie := s_ceramideAccumulation.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000188", label := "cell of skeletal muscle" }, { slot := "cell_types", curie := "CL:0000169", label := "type B pancreatic cell" }, { slot := "biological_processes", curie := "GO:0046513", label := "ceramide biosynthetic process", modifier := "INCREASED" }] },
  { name := "Diacylglycerol Accumulation", target := .activity s_diacylglycerolAccumulation, curie := s_diacylglycerolAccumulation.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000188", label := "cell of skeletal muscle" }, { slot := "molecular_functions", curie := "GO:0004697", label := "diacylglycerol-dependent serine/threonine kinase activity", modifier := "INCREASED" }] },
  { name := "Islet Amyloid Polypeptide Oligomer Proteotoxicity", target := .process s_isletAmyloidPolypeptideOligomerProteotoxicity, curie := s_isletAmyloidPolypeptideOligomerProteotoxicity.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000169", label := "type B pancreatic cell" }, { slot := "biological_processes", curie := "GO:0051260", label := "protein homooligomerization", modifier := "INCREASED" }] },
  { name := "Incretin Axis Dysfunction", target := .phenotype s_incretinAxisDysfunction, curie := s_incretinAxisDysfunction.curie,
    grounding := .severalTerms, annotations := [{ slot := "genes", curie := "hgnc:11641", label := "TCF7L2" }, { slot := "cell_types", curie := "CL:0000169", label := "type B pancreatic cell" }, { slot := "cell_types", curie := "CL:0000164", label := "enteroendocrine cell" }, { slot := "biological_processes", curie := "GO:0141156", label := "cAMP/PKA signal transduction" }, { slot := "biological_processes", curie := "GO:0050796", label := "regulation of insulin secretion" }] },
  { name := "Chronic Hyperglycemia", target := .phenotype s_chronicHyperglycemia, curie := s_chronicHyperglycemia.curie,
    grounding := .undirectedTerm, annotations := [{ slot := "biological_processes", curie := "GO:0042593", label := "glucose homeostasis", modifier := "ABNORMAL" }] },
  { name := "GLP-1 Receptor Engagement (Incretin Mimetic Target)", target := .activity s_glp1ReceptorEngagementIncretinMimeticTarget, curie := s_glp1ReceptorEngagementIncretinMimeticTarget.curie,
    grounding := .term, annotations := [{ slot := "molecular_functions", curie := "GO:0044508", label := "glucagon-like peptide 1 receptor activity", modifier := "INCREASED" }, { slot := "genes", curie := "hgnc:4324", label := "GLP1R" }] }
]

def links : List UnsignedLink := [
  { id := "whiteAdiposeTissueInflammation__insulinResistance", agent := s_whiteAdiposeTissueInflammation, target := .process s_insulinResistance, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 7678183, polarity := .supports, snippet := "Neutralization of TNF-alpha in obese fa/fa rats caused a significant increase in the peripheral uptake of glucose in response to insulin." },
      { pmid := 21633179, polarity := .supports, snippet := "Over time, ectopic lipid accumulation in muscle, liver, and blood vessels activates tissue leukocytes, contributes to organ-specific disease, and exacerbates systemic insulin resistance." }] },
  { id := "whiteAdiposeTissueInflammation__insulinStimulatedAdipocyteFattyAcidUptakeViaFATP1", agent := s_whiteAdiposeTissueInflammation, target := .phenotype s_insulinStimulatedAdipocyteFattyAcidUptakeViaFATP1, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 11970897, polarity := .supports, snippet := "In contrast, treatment with TNF-alpha inhibited basal and insulin-induced LCFA uptake and reduced FATP1 and -4 levels." }] },
  { id := "impairedGLUT4MediatedGlucoseUptake__insulinResistance", agent := s_impairedGLUT4MediatedGlucoseUptake, target := .process s_insulinResistance, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 42436120, polarity := .supports, snippet := "GULP1 can bind to ACAP1 and ARF6, and alleviate the inhibitory effect of ACAP1 on ARF6 activity, thereby enhancing insulin-mediated glucose uptake and improving insulin sensitivity in obese mice." }] },
  { id := "insulinResistance__betaCellDysfunction", agent := s_insulinResistance, target := .process s_betaCellDysfunction, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 29939616, polarity := .supports, snippet := "This vicious cycle continues until pancreatic beta-cell activity can no longer adequately meet the insulin demand created by insulin resistance, resulting in hyperglycemia." }] },
  { id := "insulinResistance__hepaticGlucoseOverproduction", agent := s_insulinResistance, target := .process s_hepaticGlucoseOverproduction, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 32872570, polarity := .supports, snippet := "IR contributes to increased glucose production in the liver and decreased glucose uptake both in the muscle, liver and adipose tissue." }] },
  { id := "betaCellDysfunction__hyperglycemia", agent := s_betaCellDysfunction, target := .phenotype p_hyperglycemia, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 32872570, polarity := .supports, snippet := "In the case of β-cell dysfunction, insulin secretion is reduced, limiting the body’s capacity to maintain physiological glucose levels." }] },
  { id := "hepaticGlucoseOverproduction__hyperglycemia", agent := s_hepaticGlucoseOverproduction, target := .phenotype p_hyperglycemia, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 30150719, polarity := .supports, snippet := "Diabetes is characterized by impaired glucose homeostasis partly due to abnormally elevated hepatic glucose production (HGP)." }] },
  { id := "ceramideAccumulation__insulinResistance", agent := s_ceramideAccumulation, target := .process s_insulinResistance, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 42549109, polarity := .supports, snippet := "Intramyocellular lipid, specifically in the form of DAG and ceramide, is a key mediator of this defect" }] },
  { id := "ceramideAccumulation__betaCellDysfunction", agent := s_ceramideAccumulation, target := .process s_betaCellDysfunction, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 42549109, polarity := .supports, snippet := "Within the β-cell, chronic exposure to saturated fatty acids like palmitate promotes the formation of ceramides, which induce ERS and mitochondrial dysfunction, ultimately triggering apoptosis" }] },
  { id := "diacylglycerolAccumulation__insulinResistance", agent := s_diacylglycerolAccumulation, target := .process s_insulinResistance, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 42549109, polarity := .supports, snippet := "DAG accumulation activates novel PKCθ, which phosphorylates IRS-1 on inhibitory serine residues" },
      { pmid := 42549109, polarity := .supports, snippet := "Intramyocellular lipid, specifically in the form of DAG and ceramide, is a key mediator of this defect" }] },
  { id := "isletAmyloidPolypeptideOligomerProteotoxicity__betaCellDysfunction", agent := s_isletAmyloidPolypeptideOligomerProteotoxicity, target := .process s_betaCellDysfunction, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 42549109, polarity := .supports, snippet := "Beyond the direct impact of lipotoxicity, β-cell failure in T2D is profoundly exacerbated by the toxic misfolding of islet amyloid polypeptide (IAPP)" },
      { pmid := 42549109, polarity := .supports, snippet := "Intracellularly, hIAPP oligomers impair mitochondrial function, reducing ATP production and increasing ROS" }] },
  { id := "incretinAxisDysfunction__betaCellDysfunction", agent := s_incretinAxisDysfunction, target := .process s_betaCellDysfunction, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 19934000, polarity := .supports, snippet := "This is not due to reduced secretion of GLP-1 and GIP but rather due to the effect of TCF7L2 on the sensitivity of the beta-cell to incretins." }] },
  { id := "chronicHyperglycemia__diabeticRetinopathy", agent := s_chronicHyperglycemia, target := .phenotype p_diabeticRetinopathy, targetKind := .symptom,
    candidates := [
      { pmid := 39158206, polarity := .supports, snippet := "Diabetic microvascular complications such as retinopathy, nephropathy, and neuropathy are primary causes of blindness, terminal renal failure, and neuropathic disorders in type 2 diabetes mellitus patients." }] },
  { id := "chronicHyperglycemia__peripheralNeuropathy", agent := s_chronicHyperglycemia, target := .phenotype p_peripheralNeuropathy, targetKind := .symptom,
    candidates := [
      { pmid := 39158206, polarity := .supports, snippet := "Diabetic microvascular complications such as retinopathy, nephropathy, and neuropathy are primary causes of blindness, terminal renal failure, and neuropathic disorders in type 2 diabetes mellitus patients." }] }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0005148", "type 2 diabetes mellitus"⟩
  source := "DisMech Type_2_Diabetes_Mellitus.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_hyperglycemia, p_polydipsia, p_polyuria, p_obesity, p_fatigue, p_insulinResistance, p_impairedGlucoseTolerance, p_hyperinsulinemia, p_diabeticRetinopathy, p_peripheralNeuropathy]
  genes := [g_tcf7l2, g_pparg, g_kcnj11, g_slc30a8, g_tbc1d4, g_capn10]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.stepsWith .relatedTerm,
    skeleton.sharedIds, skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==
  (13, 7, 0, 5, 1, 0, 0, 10, 0, 6)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (14, 10, 4, 0, 0, 17, 0)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.Type2Diabetes
