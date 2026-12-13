import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `Hemophilia_A.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.HemophiliaA
open BioLean.Disease

/-! ## Steps -/

def s_factorVIIIDeficiency : Entity .phenotype := ⟨"BIOLEAN:hemophilia_a.factor_viii_deficiency", "Factor VIII Deficiency"⟩
def s_alloimmuneFVIIIInhibitorResponse : Entity .phenotype := ⟨"BIOLEAN:hemophilia_a.alloimmune_fviii_inhibitor_response", "Alloimmune FVIII Inhibitor Response"⟩
def s_impairedThrombinGeneration : Entity .process := ⟨"GO:0007596", "blood coagulation"⟩
def s_defectiveTAFIActivationAndPrematureFibrinolysis : Entity .phenotype := ⟨"BIOLEAN:hemophilia_a.defective_tafi_activation_and_premature_fibrinolysis", "Defective TAFI Activation and Premature Fibrinolysis"⟩
def s_intrinsicTenaseDysfunction : Entity .phenotype := ⟨"BIOLEAN:hemophilia_a.intrinsic_tenase_dysfunction", "Intrinsic Tenase Dysfunction"⟩
def s_unstableFibrinClotFormation : Entity .process := ⟨"GO:0072378", "blood coagulation, fibrin clot formation"⟩

/-! ## Symptoms and other link targets -/

def p_hemarthrosis : Entity .phenotype := ⟨"HP:0005261", "Joint hemorrhage"⟩
def p_hemophilicArthropathy : Entity .phenotype := ⟨"HP:0003040", "Arthropathy"⟩
def p_prolongedBleeding : Entity .phenotype := ⟨"HP:0001892", "Abnormal bleeding"⟩
def p_easyBruising : Entity .phenotype := ⟨"HP:0000978", "Bruising susceptibility"⟩
def p_muscleHematomas : Entity .phenotype := ⟨"HP:0012233", "Intramuscular hematoma"⟩
def p_fviiiInhibitorDevelopment : Entity .phenotype := ⟨"HP:6000494", "Anti-factor VIII antibody positivity"⟩
def p_prolongedAPTT : Entity .phenotype := ⟨"HP:0003645", "Prolonged partial thromboplastin time"⟩
def p_prolongedBleedingAfterDentalExtraction : Entity .phenotype := ⟨"HP:0006298", "Prolonged bleeding after dental extraction"⟩
def p_prolongedBleedingAfterSurgery : Entity .phenotype := ⟨"HP:0004846", "Prolonged bleeding after surgery"⟩
def p_oralCavityBleeding : Entity .phenotype := ⟨"HP:0030140", "Oral cavity bleeding"⟩
def p_intracranialHemorrhage : Entity .phenotype := ⟨"HP:0002170", "Intracranial hemorrhage"⟩
def p_epistaxis : Entity .phenotype := ⟨"HP:0000421", "Epistaxis"⟩
def p_menorrhagia : Entity .phenotype := ⟨"HP:0000132", "Menorrhagia"⟩
def p_postPartumHemorrhage : Entity .phenotype := ⟨"HP:0011891", "Post-partum hemorrhage"⟩
def p_gastrointestinalHemorrhage : Entity .phenotype := ⟨"HP:0002239", "Gastrointestinal hemorrhage"⟩
def p_reducedBoneMineralDensity : Entity .phenotype := ⟨"HP:0004349", "Reduced bone mineral density"⟩
def p_increasedSusceptibilityToFractures : Entity .phenotype := ⟨"HP:0002659", "Increased susceptibility to fractures"⟩
def p_hypercalciuria : Entity .phenotype := ⟨"HP:0002150", "Hypercalciuria"⟩

/-! ## Genes -/

def g_f8 : Entity .gene := ⟨"HGNC:3546", "F8"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "Factor VIII Deficiency", target := .phenotype s_factorVIIIDeficiency, curie := s_factorVIIIDeficiency.curie,
    grounding := .severalTerms, annotations := [{ slot := "gene", curie := "hgnc:3546", label := "F8" }, { slot := "cell_types", curie := "CL:1000398", label := "endothelial cell of hepatic sinusoid" }, { slot := "biological_processes", curie := "GO:0007596", label := "blood coagulation", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0007597", label := "blood coagulation, intrinsic pathway", modifier := "DECREASED" }, { slot := "molecular_functions", curie := "GO:0008047", label := "enzyme activator activity", modifier := "DECREASED" }, { slot := "cellular_components", curie := "GO:0005576", label := "extracellular region" }] },
  { name := "Alloimmune FVIII Inhibitor Response", target := .phenotype s_alloimmuneFVIIIInhibitorResponse, curie := s_alloimmuneFVIIIInhibitorResponse.curie,
    grounding := .severalTerms, annotations := [{ slot := "biological_processes", curie := "GO:0006955", label := "immune response", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0002377", label := "immunoglobulin production", modifier := "INCREASED" }] },
  { name := "Impaired Thrombin Generation", target := .process s_impairedThrombinGeneration, curie := s_impairedThrombinGeneration.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0007596", label := "blood coagulation", modifier := "DECREASED" }] },
  { name := "Defective TAFI Activation and Premature Fibrinolysis", target := .phenotype s_defectiveTAFIActivationAndPrematureFibrinolysis, curie := s_defectiveTAFIActivationAndPrematureFibrinolysis.curie,
    grounding := .severalTerms, annotations := [{ slot := "biological_processes", curie := "GO:0042730", label := "fibrinolysis", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0051918", label := "negative regulation of fibrinolysis", modifier := "DECREASED" }] },
  { name := "Intrinsic Tenase Dysfunction", target := .phenotype s_intrinsicTenaseDysfunction, curie := s_intrinsicTenaseDysfunction.curie,
    grounding := .severalTerms, annotations := [{ slot := "biological_processes", curie := "GO:0007597", label := "blood coagulation, intrinsic pathway", modifier := "DECREASED" }, { slot := "molecular_functions", curie := "GO:0004252", label := "serine-type endopeptidase activity", modifier := "DECREASED" }, { slot := "cellular_components", curie := "GO:0009986", label := "cell surface" }] },
  { name := "Unstable Fibrin Clot Formation", target := .process s_unstableFibrinClotFormation, curie := s_unstableFibrinClotFormation.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0072378", label := "blood coagulation, fibrin clot formation", modifier := "DECREASED" }] }
]

def links : List UnsignedLink := [
  { id := "factorVIIIDeficiency__intrinsicTenaseDysfunction", agent := s_factorVIIIDeficiency, target := .phenotype s_intrinsicTenaseDysfunction, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 19563500, polarity := .supports, snippet := "the intrinsic tenase complex (factor VIIIa-factor IXa) is unable to generate the additional factor Xa that is required for the burst (propagation) of thrombin generation" }] },
  { id := "factorVIIIDeficiency__prolongedAPTT", agent := s_factorVIIIDeficiency, target := .phenotype p_prolongedAPTT, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES" },
  { id := "alloimmuneFVIIIInhibitorResponse__fviiiInhibitorDevelopment", agent := s_alloimmuneFVIIIInhibitorResponse, target := .phenotype p_fviiiInhibitorDevelopment, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 29482894, polarity := .supports, snippet := "This antibody response renders FVIII replacement therapy ineffective, thereby increasing the risk for uncontrollable bleeding and morbidity, decreasing quality of life and increasing healthcare costs." }] },
  { id := "impairedThrombinGeneration__unstableFibrinClotFormation", agent := s_impairedThrombinGeneration, target := .process s_unstableFibrinClotFormation, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 29713693, polarity := .supports, snippet := "FVIII profoundly affected HemA clot structure and physical properties; added FVIII converted the open and porous fibrin meshwork and low stiffness of HemA clots to a highly branched and dense meshwork with higher stiffness." }] },
  { id := "impairedThrombinGeneration__defectiveTAFIActivationAndPrematureFibrinolysis", agent := s_impairedThrombinGeneration, target := .phenotype s_defectiveTAFIActivationAndPrematureFibrinolysis, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 30026184, polarity := .supports, snippet := "Measurements of circulating TAFI zymogen consumption after joint injury indicated severely defective TAFI activation in FVIII-/- mice in vivo, consistent with previous in vitro analyses in FVIII-deficient plasma." }] },
  { id := "defectiveTAFIActivationAndPrematureFibrinolysis__hemarthrosis", agent := s_defectiveTAFIActivationAndPrematureFibrinolysis, target := .phenotype p_hemarthrosis, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 30026184, polarity := .supports, snippet := "Joint bleeding in TAFI-/- mice with anti-FVIII antibody was increased, compared with WT aHA mice, and became indistinguishable from joint bleeding in FVIII-/- mice." }] },
  { id := "intrinsicTenaseDysfunction__impairedThrombinGeneration", agent := s_intrinsicTenaseDysfunction, target := .process s_impairedThrombinGeneration, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 19563500, polarity := .supports, snippet := "Our empirical study in CTI-inhibited whole blood shows that the MaxL of thrombin generation appears to correlate with the bleeding phenotype of haemophilia A." }] },
  { id := "unstableFibrinClotFormation__hemarthrosis", agent := s_unstableFibrinClotFormation, target := .phenotype p_hemarthrosis, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 34197690, polarity := .supports, snippet := "Recurrent joint bleeding (hemarthrosis) is the most frequent clinical manifestation of severe hemophilia." }] },
  { id := "unstableFibrinClotFormation__prolongedBleeding", agent := s_unstableFibrinClotFormation, target := .phenotype p_prolongedBleeding, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 27890816, polarity := .supports, snippet := "Hemophilia is a congenital clotting factor deficiency characterized by spontaneous and trauma-related bleeding." }] },
  { id := "unstableFibrinClotFormation__easyBruising", agent := s_unstableFibrinClotFormation, target := .phenotype p_easyBruising, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES" },
  { id := "unstableFibrinClotFormation__muscleHematomas", agent := s_unstableFibrinClotFormation, target := .phenotype p_muscleHematomas, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES" },
  { id := "unstableFibrinClotFormation__prolongedBleedingAfterDentalExtraction", agent := s_unstableFibrinClotFormation, target := .phenotype p_prolongedBleedingAfterDentalExtraction, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 20301578, polarity := .supports, snippet := "Hemophilia A is characterized by deficiency in factor VIII clotting activity that results in prolonged bleeding after injuries, tooth extractions, or surgery, and delayed or recurrent bleeding prior to complete wound healing." }] },
  { id := "unstableFibrinClotFormation__prolongedBleedingAfterSurgery", agent := s_unstableFibrinClotFormation, target := .phenotype p_prolongedBleedingAfterSurgery, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 20301578, polarity := .supports, snippet := "Hemophilia A is characterized by deficiency in factor VIII clotting activity that results in prolonged bleeding after injuries, tooth extractions, or surgery, and delayed or recurrent bleeding prior to complete wound healing." }] },
  { id := "unstableFibrinClotFormation__intracranialHemorrhage", agent := s_unstableFibrinClotFormation, target := .phenotype p_intracranialHemorrhage, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES" },
  { id := "unstableFibrinClotFormation__oralCavityBleeding", agent := s_unstableFibrinClotFormation, target := .phenotype p_oralCavityBleeding, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES" },
  { id := "unstableFibrinClotFormation__menorrhagia", agent := s_unstableFibrinClotFormation, target := .phenotype p_menorrhagia, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES" },
  { id := "unstableFibrinClotFormation__postPartumHemorrhage", agent := s_unstableFibrinClotFormation, target := .phenotype p_postPartumHemorrhage, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES" },
  { id := "unstableFibrinClotFormation__epistaxis", agent := s_unstableFibrinClotFormation, target := .phenotype p_epistaxis, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES" },
  { id := "unstableFibrinClotFormation__gastrointestinalHemorrhage", agent := s_unstableFibrinClotFormation, target := .phenotype p_gastrointestinalHemorrhage, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES" }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0010602", "hemophilia A"⟩
  source := "DisMech Hemophilia_A.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_hemarthrosis, p_hemophilicArthropathy, p_prolongedBleeding, p_easyBruising, p_muscleHematomas, p_fviiiInhibitorDevelopment, p_prolongedAPTT, p_prolongedBleedingAfterDentalExtraction, p_prolongedBleedingAfterSurgery, p_oralCavityBleeding, p_intracranialHemorrhage, p_epistaxis, p_menorrhagia, p_postPartumHemorrhage, p_gastrointestinalHemorrhage, p_reducedBoneMineralDensity, p_increasedSusceptibilityToFractures, p_hypercalciuria]
  genes := [g_f8]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.stepsWith .relatedTerm,
    skeleton.sharedIds, skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==
  (6, 2, 0, 4, 0, 0, 0, 18, 0, 1)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (19, 4, 15, 0, 0, 10, 9)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.HemophiliaA
