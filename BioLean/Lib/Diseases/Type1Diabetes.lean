import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `Type_I_Diabetes.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.Type1Diabetes
open BioLean.Disease

/-! ## Steps -/

def s_geneticSusceptibility : Entity .phenotype := ⟨"BIOLEAN:type_1_diabetes.genetic_susceptibility", "Genetic Susceptibility"⟩
def s_environmentalTriggers : Entity .phenotype := ⟨"BIOLEAN:type_1_diabetes.environmental_triggers", "Environmental Triggers"⟩
def s_persistentLowGradeIsletEnteroviralInfection : Entity .phenotype := ⟨"BIOLEAN:type_1_diabetes.persistent_low_grade_islet_enteroviral_infection", "Persistent Low-Grade Islet Enteroviral Infection"⟩
def s_gutPancreasLymphNodeCrosstalk : Entity .phenotype := ⟨"BIOLEAN:type_1_diabetes.gut_pancreas_lymph_node_crosstalk", "Gut-Pancreas Lymph Node Crosstalk"⟩
def s_interferonDrivenBetaCellResponse : Entity .phenotype := ⟨"BIOLEAN:type_1_diabetes.interferon_driven_beta_cell_response", "Interferon-Driven Beta Cell Response"⟩
def s_autoimmuneDestructionOfBetaCells : Entity .phenotype := ⟨"BIOLEAN:type_1_diabetes.autoimmune_destruction_of_beta_cells", "Autoimmune Destruction of Beta Cells"⟩
def s_insulinDeficiency : Entity .phenotype := ⟨"BIOLEAN:type_1_diabetes.insulin_deficiency", "Insulin Deficiency"⟩
def s_hyperglycemia : Entity .phenotype := ⟨"BIOLEAN:type_1_diabetes.hyperglycemia", "Hyperglycemia"⟩
def s_impairedGlucoseUtilization : Entity .phenotype := ⟨"BIOLEAN:type_1_diabetes.impaired_glucose_utilization", "Impaired Glucose Utilization"⟩
def s_erStressAndUnfoldedProteinResponse : Entity .phenotype := ⟨"BIOLEAN:type_1_diabetes.er_stress_and_unfolded_protein_response", "ER Stress and Unfolded Protein Response"⟩
def s_increasedLipolysis : Entity .phenotype := ⟨"BIOLEAN:type_1_diabetes.increased_lipolysis", "Increased Lipolysis"⟩
def s_chronicComplications : Entity .phenotype := ⟨"BIOLEAN:type_1_diabetes.chronic_complications", "Chronic Complications"⟩
def s_diabeticKetoacidosisDKA : Entity .phenotype := ⟨"BIOLEAN:type_1_diabetes.diabetic_ketoacidosis_dka", "Diabetic Ketoacidosis (DKA)"⟩

/-! ## Symptoms and other link targets -/

def p_hyperglycemia : Entity .phenotype := ⟨"HP:0003074", "Hyperglycemia"⟩
def p_weightLoss : Entity .phenotype := ⟨"HP:0001824", "Weight loss"⟩
def p_polyuria : Entity .phenotype := ⟨"HP:0000103", "Polyuria"⟩
def p_polydipsia : Entity .phenotype := ⟨"HP:0001959", "Polydipsia"⟩
def p_diabeticKetoacidosis : Entity .phenotype := ⟨"HP:0001953", "Diabetic ketoacidosis"⟩
def p_diabeticRetinopathy : Entity .phenotype := ⟨"HP:0000488", "Retinopathy"⟩
def p_diabeticNeuropathy : Entity .phenotype := ⟨"HP:0009830", "Peripheral neuropathy"⟩
def p_diabeticNephropathy : Entity .phenotype := ⟨"HP:0000112", "Nephropathy"⟩
def p_glucosuria : Entity .phenotype := ⟨"HP:0003076", "Glycosuria"⟩
def p_fatigue : Entity .phenotype := ⟨"HP:0012378", "Fatigue"⟩
def p_coronaryArteryDisease : Entity .phenotype := ⟨"HP:0001677", "Coronary artery atherosclerosis"⟩
def p_stroke : Entity .phenotype := ⟨"HP:0001297", "Stroke"⟩
def p_abdominalPain : Entity .phenotype := ⟨"HP:0002027", "Abdominal pain"⟩
def p_vomiting : Entity .phenotype := ⟨"HP:0002013", "Vomiting"⟩
def p_rapidBreathing : Entity .phenotype := ⟨"HP:0002789", "Tachypnea"⟩
def p_confusion : Entity .phenotype := ⟨"HP:0001289", "Confusion"⟩

/-! ## Genes -/

def g_ins : Entity .gene := ⟨"HGNC:6081", "INS"⟩
def g_ptpn22 : Entity .gene := ⟨"HGNC:9652", "PTPN22"⟩
def g_il2ra : Entity .gene := ⟨"HGNC:6008", "IL2RA"⟩
def g_ctla4 : Entity .gene := ⟨"HGNC:2505", "CTLA4"⟩
def g_tyk2 : Entity .gene := ⟨"HGNC:12440", "TYK2"⟩
def g_ifih1 : Entity .gene := ⟨"HGNC:18873", "IFIH1"⟩
def g_bach2 : Entity .gene := ⟨"HGNC:14078", "BACH2"⟩
def g_tnfaip3 : Entity .gene := ⟨"HGNC:11896", "TNFAIP3"⟩
def g_egr2 : Entity .gene := ⟨"HGNC:3239", "EGR2"⟩
def g_irf4 : Entity .gene := ⟨"HGNC:6119", "IRF4"⟩
def g_ikzf1 : Entity .gene := ⟨"HGNC:13176", "IKZF1"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "Genetic Susceptibility", target := .phenotype s_geneticSusceptibility, curie := s_geneticSusceptibility.curie,
    grounding := .noTerm, annotations := [{ slot := "genes", curie := "hgnc:4942", label := "HLA-DQA1" }, { slot := "genes", curie := "hgnc:4944", label := "HLA-DQB1" }, { slot := "genes", curie := "hgnc:6081", label := "INS" }] },
  { name := "Environmental Triggers", target := .phenotype s_environmentalTriggers, curie := s_environmentalTriggers.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Persistent Low-Grade Islet Enteroviral Infection", target := .phenotype s_persistentLowGradeIsletEnteroviralInfection, curie := s_persistentLowGradeIsletEnteroviralInfection.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000169", label := "type B pancreatic cell" }, { slot := "biological_processes", curie := "GO:0019079", label := "viral genome replication" }, { slot := "biological_processes", curie := "GO:0051607", label := "defense response to virus" }, { slot := "locations", curie := "UBERON:0001264", label := "pancreas" }] },
  { name := "Gut-Pancreas Lymph Node Crosstalk", target := .phenotype s_gutPancreasLymphNodeCrosstalk, curie := s_gutPancreasLymphNodeCrosstalk.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000451", label := "dendritic cell" }, { slot := "cell_types", curie := "CL:0000084", label := "T cell" }, { slot := "biological_processes", curie := "GO:0036336", label := "dendritic cell migration" }, { slot := "biological_processes", curie := "GO:0002250", label := "adaptive immune response" }, { slot := "locations", curie := "UBERON:0000029", label := "lymph node" }, { slot := "locations", curie := "UBERON:0001264", label := "pancreas" }, { slot := "locations", curie := "UBERON:0002114", label := "duodenum" }] },
  { name := "Interferon-Driven Beta Cell Response", target := .phenotype s_interferonDrivenBetaCellResponse, curie := s_interferonDrivenBetaCellResponse.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000169", label := "type B pancreatic cell" }, { slot := "biological_processes", curie := "GO:0060337", label := "type I interferon-mediated signaling pathway" }, { slot := "biological_processes", curie := "GO:0002474", label := "antigen processing and presentation of peptide antigen via MHC class I" }, { slot := "biological_processes", curie := "GO:0032602", label := "chemokine production" }, { slot := "biological_processes", curie := "GO:0006119", label := "oxidative phosphorylation", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0051607", label := "defense response to virus" }] },
  { name := "Autoimmune Destruction of Beta Cells", target := .phenotype s_autoimmuneDestructionOfBetaCells, curie := s_autoimmuneDestructionOfBetaCells.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000169", label := "type B pancreatic cell" }, { slot := "cell_types", curie := "CL:0000794", label := "CD8-positive, alpha-beta cytotoxic T cell" }, { slot := "cell_types", curie := "CL:0000624", label := "CD4-positive, alpha-beta T cell" }, { slot := "cell_types", curie := "CL:0000815", label := "regulatory T cell" }, { slot := "cell_types", curie := "CL:0000236", label := "B cell" }, { slot := "cell_types", curie := "CL:0000451", label := "dendritic cell" }, { slot := "cell_types", curie := "CL:0000235", label := "macrophage" }, { slot := "biological_processes", curie := "GO:0001913", label := "T cell mediated cytotoxicity" }, { slot := "biological_processes", curie := "GO:0002377", label := "immunoglobulin production", modifier := "ABNORMAL" }, { slot := "biological_processes", curie := "GO:0019221", label := "cytokine-mediated signaling pathway" }, { slot := "locations", curie := "UBERON:0000006", label := "islet of Langerhans" }] },
  { name := "Insulin Deficiency", target := .phenotype s_insulinDeficiency, curie := s_insulinDeficiency.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Hyperglycemia", target := .phenotype s_hyperglycemia, curie := s_hyperglycemia.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Impaired Glucose Utilization", target := .phenotype s_impairedGlucoseUtilization, curie := s_impairedGlucoseUtilization.curie,
    grounding := .noTerm, annotations := [] },
  { name := "ER Stress and Unfolded Protein Response", target := .phenotype s_erStressAndUnfoldedProteinResponse, curie := s_erStressAndUnfoldedProteinResponse.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000169", label := "type B pancreatic cell" }, { slot := "biological_processes", curie := "GO:0030968", label := "endoplasmic reticulum unfolded protein response" }, { slot := "biological_processes", curie := "GO:0006915", label := "apoptotic process" }] },
  { name := "Increased Lipolysis", target := .phenotype s_increasedLipolysis, curie := s_increasedLipolysis.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Chronic Complications", target := .phenotype s_chronicComplications, curie := s_chronicComplications.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Diabetic Ketoacidosis (DKA)", target := .phenotype s_diabeticKetoacidosisDKA, curie := s_diabeticKetoacidosisDKA.curie,
    grounding := .noTerm, annotations := [] }
]

def links : List UnsignedLink := [
  { id := "geneticSusceptibility__autoimmuneDestructionOfBetaCells", agent := s_geneticSusceptibility, target := .phenotype s_autoimmuneDestructionOfBetaCells, targetKind := .step },
  { id := "environmentalTriggers__interferonDrivenBetaCellResponse", agent := s_environmentalTriggers, target := .phenotype s_interferonDrivenBetaCellResponse, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 38409439, polarity := .supports, snippet := "The IFN-induced gene signatures have a strong correlation with those observed in beta cells from individuals with type 1 diabetes, and the level of expression of specific IFN-stimulated genes is positively correlated with proteins present in islets of these individuals, regulating beta cell responses to 'danger signals' such as viral infections." }] },
  { id := "environmentalTriggers__persistentLowGradeIsletEnteroviralInfection", agent := s_environmentalTriggers, target := .phenotype s_persistentLowGradeIsletEnteroviralInfection, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 39314969, polarity := .supports, snippet := "These findings are consistent with the notion that both the subjects with type 1 diabetes and those with islet autoantibodies may carry a low-grade enterovirus infection in the pancreas and lymphoid tissues." }] },
  { id := "environmentalTriggers__gutPancreasLymphNodeCrosstalk", agent := s_environmentalTriggers, target := .phenotype s_gutPancreasLymphNodeCrosstalk, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 37557168, polarity := .supports, snippet := "However, duodenal viral infections rendered non-intestinal migDCs and β-cell-reactive T cells more pro-inflammatory in all shared LNs, resulting in elevated pancreatic islet lymphocyte infiltration." }] },
  { id := "environmentalTriggers__autoimmuneDestructionOfBetaCells", agent := s_environmentalTriggers, target := .phenotype s_autoimmuneDestructionOfBetaCells, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "persistentLowGradeIsletEnteroviralInfection__interferonDrivenBetaCellResponse", agent := s_persistentLowGradeIsletEnteroviralInfection, target := .phenotype s_interferonDrivenBetaCellResponse, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 40090995, polarity := .supports, snippet := "For all donor groups combined, HLA-I hyperexpression occurred more frequently in VP1+ compared with VP1- donors (45.8% vs 16%, p<0.001)." }] },
  { id := "gutPancreasLymphNodeCrosstalk__autoimmuneDestructionOfBetaCells", agent := s_gutPancreasLymphNodeCrosstalk, target := .phenotype s_autoimmuneDestructionOfBetaCells, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES" },
  { id := "interferonDrivenBetaCellResponse__autoimmuneDestructionOfBetaCells", agent := s_interferonDrivenBetaCellResponse, target := .phenotype s_autoimmuneDestructionOfBetaCells, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 23434930, polarity := .refutes, snippet := "Our present data in a viral mouse model challenge the notion that specific blockade of the CXCL10/CXCR3 chemokine axis halts T1D onset and progression." }] },
  { id := "autoimmuneDestructionOfBetaCells__insulinDeficiency", agent := s_autoimmuneDestructionOfBetaCells, target := .phenotype s_insulinDeficiency, targetKind := .step,
    candidates := [
      { pmid := 40734585, polarity := .supports, snippet := "Type 1 diabetes is characterised by the autoimmune destruction of pancreatic β‐cells, leading to an absolute or near‐absolute insulin deficiency." }] },
  { id := "insulinDeficiency__hyperglycemia", agent := s_insulinDeficiency, target := .phenotype s_hyperglycemia, targetKind := .step },
  { id := "insulinDeficiency__impairedGlucoseUtilization", agent := s_insulinDeficiency, target := .phenotype s_impairedGlucoseUtilization, targetKind := .step },
  { id := "insulinDeficiency__increasedLipolysis", agent := s_insulinDeficiency, target := .phenotype s_increasedLipolysis, targetKind := .step },
  { id := "hyperglycemia__glucosuria", agent := s_hyperglycemia, target := .phenotype p_glucosuria, targetKind := .symptom },
  { id := "hyperglycemia__polyuria", agent := s_hyperglycemia, target := .phenotype p_polyuria, targetKind := .symptom },
  { id := "hyperglycemia__polydipsia", agent := s_hyperglycemia, target := .phenotype p_polydipsia, targetKind := .symptom },
  { id := "hyperglycemia__diabeticKetoacidosisDKA", agent := s_hyperglycemia, target := .phenotype s_diabeticKetoacidosisDKA, targetKind := .step },
  { id := "impairedGlucoseUtilization__weightLoss", agent := s_impairedGlucoseUtilization, target := .phenotype p_weightLoss, targetKind := .symptom },
  { id := "impairedGlucoseUtilization__fatigue", agent := s_impairedGlucoseUtilization, target := .phenotype p_fatigue, targetKind := .symptom },
  { id := "erStressAndUnfoldedProteinResponse__autoimmuneDestructionOfBetaCells", agent := s_erStressAndUnfoldedProteinResponse, target := .phenotype s_autoimmuneDestructionOfBetaCells, targetKind := .step },
  { id := "increasedLipolysis__diabeticKetoacidosisDKA", agent := s_increasedLipolysis, target := .phenotype s_diabeticKetoacidosisDKA, targetKind := .step },
  { id := "chronicComplications__diabeticRetinopathy", agent := s_chronicComplications, target := .phenotype p_diabeticRetinopathy, targetKind := .symptom },
  { id := "chronicComplications__diabeticNeuropathy", agent := s_chronicComplications, target := .phenotype p_diabeticNeuropathy, targetKind := .symptom },
  { id := "chronicComplications__diabeticNephropathy", agent := s_chronicComplications, target := .phenotype p_diabeticNephropathy, targetKind := .symptom },
  { id := "chronicComplications__coronaryArteryDisease", agent := s_chronicComplications, target := .phenotype p_coronaryArteryDisease, targetKind := .symptom },
  { id := "chronicComplications__stroke", agent := s_chronicComplications, target := .phenotype p_stroke, targetKind := .symptom }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0005147", "type 1 diabetes mellitus"⟩
  source := "DisMech Type_I_Diabetes.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_hyperglycemia, p_weightLoss, p_polyuria, p_polydipsia, p_diabeticKetoacidosis, p_diabeticRetinopathy, p_diabeticNeuropathy, p_diabeticNephropathy, p_glucosuria, p_fatigue, p_coronaryArteryDisease, p_stroke, p_abdominalPain, p_vomiting, p_rapidBreathing, p_confusion]
  genes := [g_ins, g_ptpn22, g_il2ra, g_ctla4, g_tyk2, g_ifih1, g_bach2, g_tnfaip3, g_egr2, g_irf4, g_ikzf1]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.stepsWith .relatedTerm,
    skeleton.sharedIds, skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==
  (13, 0, 8, 5, 0, 0, 0, 16, 0, 11)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (25, 15, 10, 0, 0, 6, 19)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.Type1Diabetes
