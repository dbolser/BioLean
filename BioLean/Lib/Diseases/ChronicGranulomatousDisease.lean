import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `Chronic_Granulomatous_Disease.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.ChronicGranulomatousDisease
open BioLean.Disease

/-! ## Steps -/

def s_nadphOxidaseNOX2ComplexAssemblyFailure : Entity .phenotype := ⟨"BIOLEAN:chronic_granulomatous_disease.nadph_oxidase_nox2_complex_assembly_failure", "NADPH oxidase (NOX2) complex assembly failure"⟩
def s_failedRespiratoryBurstAndROSDeficiency : Entity .phenotype := ⟨"BIOLEAN:chronic_granulomatous_disease.failed_respiratory_burst_and_ros_deficiency", "Failed respiratory burst and ROS deficiency"⟩
def s_lossOfOxidaseDependentMitochondrialROSSignaling : Entity .phenotype := ⟨"BIOLEAN:chronic_granulomatous_disease.loss_of_oxidase_dependent_mitochondrial_ros_signaling", "Loss of oxidase-dependent mitochondrial ROS signaling"⟩
def s_impairedEfferocytosisOfApoptoticCells : Entity .process := ⟨"GO:0043277", "apoptotic cell clearance"⟩
def s_defectivePhagosomalAutophagy : Entity .process := ⟨"GO:0016236", "macroautophagy"⟩
def s_rosIndependentInflammasomeActivationAndIL1BetaRelease : Entity .process := ⟨"GO:0032611", "interleukin-1 beta production"⟩
def s_impairedMicrobialKillingAndRecurrentInfection : Entity .phenotype := ⟨"BIOLEAN:chronic_granulomatous_disease.impaired_microbial_killing_and_recurrent_infection", "Impaired microbial killing and recurrent infection"⟩
def s_dysregulatedInflammationAndGranulomaFormation : Entity .phenotype := ⟨"BIOLEAN:chronic_granulomatous_disease.dysregulated_inflammation_and_granuloma_formation", "Dysregulated inflammation and granuloma formation"⟩

/-! ## Symptoms and other link targets -/

def p_recurrentBacterialInfections : Entity .phenotype := ⟨"HP:0002718", "Recurrent bacterial infections"⟩
def p_recurrentFungalInfections : Entity .phenotype := ⟨"HP:0002841", "Recurrent fungal infections"⟩
def p_pneumonia : Entity .phenotype := ⟨"HP:0002090", "Pneumonia"⟩
def p_lymphadenitis : Entity .phenotype := ⟨"HP:0002840", "Lymphadenitis"⟩
def p_liverAbscess : Entity .phenotype := ⟨"HP:0100523", "Liver abscess"⟩
def p_osteomyelitis : Entity .phenotype := ⟨"HP:0002754", "Osteomyelitis"⟩
def p_recurrentSkinAbscesses : Entity .phenotype := ⟨"HP:0002722", "Recurrent abscess formation"⟩
def p_granulomatousInflammation : Entity .phenotype := ⟨"HP:0002955", "Granulomatosis"⟩
def p_colitis : Entity .phenotype := ⟨"HP:0002583", "Colitis"⟩
def p_sepsis : Entity .phenotype := ⟨"HP:0100806", "Sepsis"⟩
def p_brainAbscess : Entity .phenotype := ⟨"HP:0030049", "Brain abscess"⟩
def p_perianalAbscess : Entity .phenotype := ⟨"HP:0009789", "Perianal abscess"⟩
def p_septicArthritis : Entity .phenotype := ⟨"HP:0003095", "Septic arthritis"⟩
def p_chorioretinitis : Entity .phenotype := ⟨"HP:0012424", "Chorioretinitis"⟩
def p_autoimmunity : Entity .phenotype := ⟨"HP:0002960", "Autoimmunity"⟩
def p_gastricOutletObstruction : Entity .phenotype := ⟨"HP:0002021", "Pyloric stenosis"⟩

/-! ## Genes -/

def g_cybb : Entity .gene := ⟨"HGNC:2578", "CYBB"⟩
def g_cyba : Entity .gene := ⟨"HGNC:2577", "CYBA"⟩
def g_ncf1 : Entity .gene := ⟨"HGNC:7660", "NCF1"⟩
def g_ncf2 : Entity .gene := ⟨"HGNC:7661", "NCF2"⟩
def g_ncf4 : Entity .gene := ⟨"HGNC:7662", "NCF4"⟩
def g_cybc1 : Entity .gene := ⟨"HGNC:28672", "CYBC1"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "NADPH oxidase (NOX2) complex assembly failure", target := .phenotype s_nadphOxidaseNOX2ComplexAssemblyFailure, curie := s_nadphOxidaseNOX2ComplexAssemblyFailure.curie,
    grounding := .severalTerms, annotations := [{ slot := "genes", curie := "hgnc:2578", label := "CYBB" }, { slot := "genes", curie := "hgnc:7660", label := "NCF1" }, { slot := "genes", curie := "hgnc:2577", label := "CYBA" }, { slot := "genes", curie := "hgnc:7661", label := "NCF2" }, { slot := "genes", curie := "hgnc:7662", label := "NCF4" }, { slot := "genes", curie := "hgnc:28672", label := "CYBC1" }, { slot := "cell_types", curie := "CL:0000775", label := "neutrophil" }, { slot := "cell_types", curie := "CL:0000576", label := "monocyte" }, { slot := "cell_types", curie := "CL:0000235", label := "macrophage" }, { slot := "cell_types", curie := "CL:0000771", label := "eosinophil" }, { slot := "molecular_functions", curie := "GO:0016175", label := "superoxide-generating NAD(P)H oxidase activity", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0042554", label := "superoxide anion generation", modifier := "DECREASED" }] },
  { name := "Failed respiratory burst and ROS deficiency", target := .phenotype s_failedRespiratoryBurstAndROSDeficiency, curie := s_failedRespiratoryBurstAndROSDeficiency.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000775", label := "neutrophil" }, { slot := "biological_processes", curie := "GO:0045730", label := "respiratory burst", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0072593", label := "reactive oxygen species metabolic process", modifier := "DECREASED" }] },
  { name := "Loss of oxidase-dependent mitochondrial ROS signaling", target := .phenotype s_lossOfOxidaseDependentMitochondrialROSSignaling, curie := s_lossOfOxidaseDependentMitochondrialROSSignaling.curie,
    grounding := .relatedTerm, annotations := [{ slot := "cell_types", curie := "CL:0000775", label := "neutrophil" }, { slot := "cell_types", curie := "CL:0000576", label := "monocyte" }, { slot := "cell_types", curie := "CL:0000235", label := "macrophage" }, { slot := "biological_processes", curie := "GO:1903409", label := "reactive oxygen species biosynthetic process", modifier := "DECREASED" }] },
  { name := "Impaired efferocytosis of apoptotic cells", target := .process s_impairedEfferocytosisOfApoptoticCells, curie := s_impairedEfferocytosisOfApoptoticCells.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000576", label := "monocyte" }, { slot := "cell_types", curie := "CL:0000235", label := "macrophage" }, { slot := "biological_processes", curie := "GO:0043277", label := "apoptotic cell clearance", modifier := "DECREASED" }] },
  { name := "Defective phagosomal autophagy", target := .process s_defectivePhagosomalAutophagy, curie := s_defectivePhagosomalAutophagy.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000576", label := "monocyte" }, { slot := "cell_types", curie := "CL:0000235", label := "macrophage" }, { slot := "biological_processes", curie := "GO:0016236", label := "macroautophagy", modifier := "DECREASED" }] },
  { name := "ROS-independent inflammasome activation and IL-1 beta release", target := .process s_rosIndependentInflammasomeActivationAndIL1BetaRelease, curie := s_rosIndependentInflammasomeActivationAndIL1BetaRelease.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000576", label := "monocyte" }, { slot := "cell_types", curie := "CL:0000235", label := "macrophage" }, { slot := "biological_processes", curie := "GO:0032611", label := "interleukin-1 beta production", modifier := "INCREASED" }] },
  { name := "Impaired microbial killing and recurrent infection", target := .phenotype s_impairedMicrobialKillingAndRecurrentInfection, curie := s_impairedMicrobialKillingAndRecurrentInfection.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000775", label := "neutrophil" }, { slot := "biological_processes", curie := "GO:0042742", label := "defense response to bacterium", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0050832", label := "defense response to fungus", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0140645", label := "neutrophil extracellular trap formation", modifier := "DECREASED" }] },
  { name := "Dysregulated inflammation and granuloma formation", target := .phenotype s_dysregulatedInflammationAndGranulomaFormation, curie := s_dysregulatedInflammationAndGranulomaFormation.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000235", label := "macrophage" }, { slot := "biological_processes", curie := "GO:0002432", label := "granuloma formation", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0006954", label := "inflammatory response", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0032640", label := "tumor necrosis factor production", modifier := "INCREASED" }] }
]

def links : List UnsignedLink := [
  { id := "nadphOxidaseNOX2ComplexAssemblyFailure__failedRespiratoryBurstAndROSDeficiency", agent := s_nadphOxidaseNOX2ComplexAssemblyFailure, target := .phenotype s_failedRespiratoryBurstAndROSDeficiency, targetKind := .step, linkType := "DIRECT" },
  { id := "failedRespiratoryBurstAndROSDeficiency__impairedMicrobialKillingAndRecurrentInfection", agent := s_failedRespiratoryBurstAndROSDeficiency, target := .phenotype s_impairedMicrobialKillingAndRecurrentInfection, targetKind := .step, linkType := "DIRECT" },
  { id := "failedRespiratoryBurstAndROSDeficiency__dysregulatedInflammationAndGranulomaFormation", agent := s_failedRespiratoryBurstAndROSDeficiency, target := .phenotype s_dysregulatedInflammationAndGranulomaFormation, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES" },
  { id := "failedRespiratoryBurstAndROSDeficiency__lossOfOxidaseDependentMitochondrialROSSignaling", agent := s_failedRespiratoryBurstAndROSDeficiency, target := .phenotype s_lossOfOxidaseDependentMitochondrialROSSignaling, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 25498313, polarity := .supports, snippet := "the data support the hypothesis that signaling from the NADPH oxidase under normal circumstances governs phagocyte mtROS production and that such signaling is lacking in the absence of a functioning phagocyte oxidase" }] },
  { id := "failedRespiratoryBurstAndROSDeficiency__defectivePhagosomalAutophagy", agent := s_failedRespiratoryBurstAndROSDeficiency, target := .process s_defectivePhagosomalAutophagy, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 27702670, polarity := .supports, snippet := "phagocytes from patients with CGD display a defect in autophagy and a reactive oxygen species-independent activation of the inflammasome" }] },
  { id := "lossOfOxidaseDependentMitochondrialROSSignaling__impairedEfferocytosisOfApoptoticCells", agent := s_lossOfOxidaseDependentMitochondrialROSSignaling, target := .process s_impairedEfferocytosisOfApoptoticCells, targetKind := .step, linkType := "DIRECT" },
  { id := "lossOfOxidaseDependentMitochondrialROSSignaling__impairedMicrobialKillingAndRecurrentInfection", agent := s_lossOfOxidaseDependentMitochondrialROSSignaling, target := .phenotype s_impairedMicrobialKillingAndRecurrentInfection, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES" },
  { id := "impairedEfferocytosisOfApoptoticCells__dysregulatedInflammationAndGranulomaFormation", agent := s_impairedEfferocytosisOfApoptoticCells, target := .phenotype s_dysregulatedInflammationAndGranulomaFormation, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 26386811, polarity := .supports, snippet := "Defects in efferocytosis, the process of clearing dying cells by macrophages, may contribute to the heightened, prolonged, and granulomatous inflammation in this disease" }] },
  { id := "defectivePhagosomalAutophagy__rosIndependentInflammasomeActivationAndIL1BetaRelease", agent := s_defectivePhagosomalAutophagy, target := .process s_rosIndependentInflammasomeActivationAndIL1BetaRelease, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 24550444, polarity := .supports, snippet := "This defect in autophagy results in increased IL-1β release." }] },
  { id := "rosIndependentInflammasomeActivationAndIL1BetaRelease__dysregulatedInflammationAndGranulomaFormation", agent := s_rosIndependentInflammasomeActivationAndIL1BetaRelease, target := .phenotype s_dysregulatedInflammationAndGranulomaFormation, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 20495074, polarity := .supports, snippet := "caspase-1 activation and IL-1beta secretion from CGD monocytes was elevated in asymptomatic patients and strongly increased in patients with noninfectious inflammatory conditions" }] },
  { id := "rosIndependentInflammasomeActivationAndIL1BetaRelease__colitis", agent := s_rosIndependentInflammasomeActivationAndIL1BetaRelease, target := .phenotype p_colitis, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 24550444, polarity := .supports, snippet := "Anakinra treatment resulted in a rapid and sustained improvement in colitis." }] },
  { id := "impairedMicrobialKillingAndRecurrentInfection__recurrentBacterialInfections", agent := s_impairedMicrobialKillingAndRecurrentInfection, target := .phenotype p_recurrentBacterialInfections, targetKind := .symptom, linkType := "DIRECT" },
  { id := "impairedMicrobialKillingAndRecurrentInfection__recurrentFungalInfections", agent := s_impairedMicrobialKillingAndRecurrentInfection, target := .phenotype p_recurrentFungalInfections, targetKind := .symptom, linkType := "DIRECT" },
  { id := "impairedMicrobialKillingAndRecurrentInfection__pneumonia", agent := s_impairedMicrobialKillingAndRecurrentInfection, target := .phenotype p_pneumonia, targetKind := .symptom, linkType := "DIRECT" },
  { id := "impairedMicrobialKillingAndRecurrentInfection__lymphadenitis", agent := s_impairedMicrobialKillingAndRecurrentInfection, target := .phenotype p_lymphadenitis, targetKind := .symptom, linkType := "DIRECT" },
  { id := "impairedMicrobialKillingAndRecurrentInfection__recurrentSkinAbscesses", agent := s_impairedMicrobialKillingAndRecurrentInfection, target := .phenotype p_recurrentSkinAbscesses, targetKind := .symptom, linkType := "DIRECT" },
  { id := "impairedMicrobialKillingAndRecurrentInfection__liverAbscess", agent := s_impairedMicrobialKillingAndRecurrentInfection, target := .phenotype p_liverAbscess, targetKind := .symptom, linkType := "DIRECT" },
  { id := "impairedMicrobialKillingAndRecurrentInfection__osteomyelitis", agent := s_impairedMicrobialKillingAndRecurrentInfection, target := .phenotype p_osteomyelitis, targetKind := .symptom, linkType := "DIRECT" },
  { id := "impairedMicrobialKillingAndRecurrentInfection__sepsis", agent := s_impairedMicrobialKillingAndRecurrentInfection, target := .phenotype p_sepsis, targetKind := .symptom, linkType := "DIRECT" },
  { id := "impairedMicrobialKillingAndRecurrentInfection__brainAbscess", agent := s_impairedMicrobialKillingAndRecurrentInfection, target := .phenotype p_brainAbscess, targetKind := .symptom, linkType := "DIRECT" },
  { id := "impairedMicrobialKillingAndRecurrentInfection__septicArthritis", agent := s_impairedMicrobialKillingAndRecurrentInfection, target := .phenotype p_septicArthritis, targetKind := .symptom, linkType := "DIRECT" },
  { id := "impairedMicrobialKillingAndRecurrentInfection__perianalAbscess", agent := s_impairedMicrobialKillingAndRecurrentInfection, target := .phenotype p_perianalAbscess, targetKind := .symptom, linkType := "DIRECT" },
  { id := "dysregulatedInflammationAndGranulomaFormation__granulomatousInflammation", agent := s_dysregulatedInflammationAndGranulomaFormation, target := .phenotype p_granulomatousInflammation, targetKind := .symptom, linkType := "DIRECT" },
  { id := "dysregulatedInflammationAndGranulomaFormation__gastricOutletObstruction", agent := s_dysregulatedInflammationAndGranulomaFormation, target := .phenotype p_gastricOutletObstruction, targetKind := .symptom, linkType := "DIRECT" },
  { id := "dysregulatedInflammationAndGranulomaFormation__colitis", agent := s_dysregulatedInflammationAndGranulomaFormation, target := .phenotype p_colitis, targetKind := .symptom, linkType := "DIRECT" }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0018305", "chronic granulomatous disease"⟩
  source := "DisMech Chronic_Granulomatous_Disease.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_recurrentBacterialInfections, p_recurrentFungalInfections, p_pneumonia, p_lymphadenitis, p_liverAbscess, p_osteomyelitis, p_recurrentSkinAbscesses, p_granulomatousInflammation, p_colitis, p_sepsis, p_brainAbscess, p_perianalAbscess, p_septicArthritis, p_chorioretinitis, p_autoimmunity, p_gastricOutletObstruction]
  genes := [g_cybb, g_cyba, g_ncf1, g_ncf2, g_ncf4, g_cybc1]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.stepsWith .relatedTerm,
    skeleton.sharedIds, skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==
  (8, 3, 0, 4, 0, 1, 0, 16, 0, 6)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (25, 10, 15, 0, 0, 6, 19)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.ChronicGranulomatousDisease
