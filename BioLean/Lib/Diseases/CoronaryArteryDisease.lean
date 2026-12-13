import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `Coronary_Artery_Disease.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.CoronaryArteryDisease
open BioLean.Disease

/-! ## Steps -/

def s_endothelialDysfunction : Entity .process := (⟨"GO:0006809", "nitric oxide biosynthetic process"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0000115", "endothelial cell"⟩ : Entity .cellType) }
def s_coronaryEndothelialInjuryAndSubendothelialLDLRetention : Entity .phenotype := ⟨"BIOLEAN:coronary_artery_disease.coronary_endothelial_injury_and_subendothelial_ldl_retention", "Coronary Endothelial Injury and Subendothelial LDL Retention"⟩
def s_monocyteRecruitmentAndMacrophageFoamCellFormation : Entity .phenotype := ⟨"BIOLEAN:coronary_artery_disease.monocyte_recruitment_and_macrophage_foam_cell_formation", "Monocyte Recruitment and Macrophage Foam Cell Formation"⟩
def s_atheroscleroticPlaqueFormation : Entity .phenotype := ⟨"BIOLEAN:coronary_artery_disease.atherosclerotic_plaque_formation", "Atherosclerotic Plaque Formation"⟩
def s_advancedAtheromaWithNecroticCoreAndFibrousCap : Entity .process := (⟨"GO:0030198", "extracellular matrix organization"⟩ : Entity .process).inCtx { anatomy := some (⟨"UBERON:0001621", "coronary artery"⟩ : Entity .anatomy), cellType := some (⟨"CL:0000359", "vascular associated smooth muscle cell"⟩ : Entity .cellType) }
def s_plaqueRuptureAndThrombosis : Entity .process := (⟨"GO:0007596", "blood coagulation"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0000233", "platelet"⟩ : Entity .cellType) }
def s_p2y12AntagonistOccupancyOfPlateletADPReceptors : Entity .function := (⟨"GO:0001621", "G protein-coupled ADP receptor activity"⟩ : Entity .function).inCtx { cellType := some (⟨"CL:0000233", "platelet"⟩ : Entity .cellType) }

/-! ## Symptoms and other link targets -/

def p_anginaPectoris : Entity .phenotype := ⟨"HP:0001681", "Angina pectoris"⟩
def p_dyspneaOnExertion : Entity .phenotype := ⟨"HP:0002094", "Dyspnea"⟩
def p_myocardialInfarction : Entity .phenotype := ⟨"HP:0001658", "Myocardial infarction"⟩

/-! ## Genes -/

def g_apoe : Entity .gene := ⟨"HGNC:613", "APOE"⟩
def g_ldlr : Entity .gene := ⟨"HGNC:6547", "LDLR"⟩
def g_pcsk9 : Entity .gene := ⟨"HGNC:20001", "PCSK9"⟩
def g_dab2ip : Entity .gene := ⟨"HGNC:17294", "DAB2IP"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "Endothelial Dysfunction", target := .process s_endothelialDysfunction, curie := s_endothelialDysfunction.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000115", label := "endothelial cell" }, { slot := "biological_processes", curie := "GO:0006809", label := "nitric oxide biosynthetic process", modifier := "DECREASED" }] },
  { name := "Coronary Endothelial Injury and Subendothelial LDL Retention", target := .phenotype s_coronaryEndothelialInjuryAndSubendothelialLDLRetention, curie := s_coronaryEndothelialInjuryAndSubendothelialLDLRetention.curie,
    grounding := .undirectedTerm, annotations := [{ slot := "cell_types", curie := "CL:0000115", label := "endothelial cell" }, { slot := "biological_processes", curie := "GO:0042632", label := "cholesterol homeostasis", modifier := "DYSREGULATED" }] },
  { name := "Monocyte Recruitment and Macrophage Foam Cell Formation", target := .phenotype s_monocyteRecruitmentAndMacrophageFoamCellFormation, curie := s_monocyteRecruitmentAndMacrophageFoamCellFormation.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000235", label := "macrophage" }, { slot := "cell_types", curie := "CL:0000891", label := "foam cell" }, { slot := "biological_processes", curie := "GO:0090077", label := "foam cell differentiation", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0019915", label := "lipid storage", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0006954", label := "inflammatory response", modifier := "INCREASED" }] },
  { name := "Atherosclerotic Plaque Formation", target := .phenotype s_atheroscleroticPlaqueFormation, curie := s_atheroscleroticPlaqueFormation.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000359", label := "vascular associated smooth muscle cell" }, { slot := "biological_processes", curie := "GO:0048661", label := "positive regulation of smooth muscle cell proliferation", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0030198", label := "extracellular matrix organization", modifier := "INCREASED" }] },
  { name := "Advanced Atheroma with Necrotic Core and Fibrous Cap", target := .process s_advancedAtheromaWithNecroticCoreAndFibrousCap, curie := s_advancedAtheromaWithNecroticCoreAndFibrousCap.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000359", label := "vascular associated smooth muscle cell" }, { slot := "locations", curie := "UBERON:0001621", label := "coronary artery" }, { slot := "biological_processes", curie := "GO:0030198", label := "extracellular matrix organization", modifier := "INCREASED" }] },
  { name := "Plaque Rupture and Thrombosis", target := .process s_plaqueRuptureAndThrombosis, curie := s_plaqueRuptureAndThrombosis.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000233", label := "platelet" }, { slot := "biological_processes", curie := "GO:0007596", label := "blood coagulation", modifier := "INCREASED" }] },
  { name := "P2Y12 Antagonist Occupancy of Platelet ADP Receptors", target := .activity s_p2y12AntagonistOccupancyOfPlateletADPReceptors, curie := s_p2y12AntagonistOccupancyOfPlateletADPReceptors.curie,
    grounding := .term, annotations := [{ slot := "molecular_functions", curie := "GO:0001621", label := "G protein-coupled ADP receptor activity", modifier := "DECREASED" }, { slot := "cell_types", curie := "CL:0000233", label := "platelet" }, { slot := "genes", curie := "hgnc:18124", label := "P2RY12" }] }
]

def links : List UnsignedLink := [
  { id := "endothelialDysfunction__coronaryEndothelialInjuryAndSubendothelialLDLRetention", agent := s_endothelialDysfunction, target := .phenotype s_coronaryEndothelialInjuryAndSubendothelialLDLRetention, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 26844337, polarity := .supports, snippet := "Arterial injury causes endothelial dysfunction promoting modification of apoB containing lipoproteins and infiltration of monocytes into the subendothelial space." }] },
  { id := "coronaryEndothelialInjuryAndSubendothelialLDLRetention__monocyteRecruitmentAndMacrophageFoamCellFormation", agent := s_coronaryEndothelialInjuryAndSubendothelialLDLRetention, target := .phenotype s_monocyteRecruitmentAndMacrophageFoamCellFormation, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 26844337, polarity := .supports, snippet := "Arterial injury causes endothelial dysfunction promoting modification of apoB containing lipoproteins and infiltration of monocytes into the subendothelial space." }] },
  { id := "monocyteRecruitmentAndMacrophageFoamCellFormation__atheroscleroticPlaqueFormation", agent := s_monocyteRecruitmentAndMacrophageFoamCellFormation, target := .phenotype s_atheroscleroticPlaqueFormation, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 26844337, polarity := .supports, snippet := "Macrophage inflammatory chemoattractants stimulate infiltration and proliferation of smooth muscle cells. Smooth muscle cells produce the extracellular matrix providing a stable fibrous barrier between plaque prothrombotic factors and platelets." }] },
  { id := "atheroscleroticPlaqueFormation__advancedAtheromaWithNecroticCoreAndFibrousCap", agent := s_atheroscleroticPlaqueFormation, target := .process s_advancedAtheromaWithNecroticCoreAndFibrousCap, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 26844337, polarity := .supports, snippet := "Unresolved inflammation results in formation of vulnerable plaques characterized by enhanced macrophage apoptosis and defective efferocytosis of apoptotic cells resulting in necrotic cell death leading to increased smooth muscle cell death, decreased extracellular matrix production, and collagen degradation by macrophage proteases." }] },
  { id := "advancedAtheromaWithNecroticCoreAndFibrousCap__plaqueRuptureAndThrombosis", agent := s_advancedAtheromaWithNecroticCoreAndFibrousCap, target := .process s_plaqueRuptureAndThrombosis, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 37595697, polarity := .supports, snippet := "There are several rupture-associated phenotypes causing thrombotic vascular occlusion including simple fibrous cap rupture of an atheroma, fibrous cap rupture at site of previous rupture-and-repair of an atheroma, and nodular calcification with rupture." }] },
  { id := "advancedAtheromaWithNecroticCoreAndFibrousCap__anginaPectoris", agent := s_advancedAtheromaWithNecroticCoreAndFibrousCap, target := .phenotype p_anginaPectoris, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES" },
  { id := "advancedAtheromaWithNecroticCoreAndFibrousCap__dyspneaOnExertion", agent := s_advancedAtheromaWithNecroticCoreAndFibrousCap, target := .phenotype p_dyspneaOnExertion, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES" },
  { id := "plaqueRuptureAndThrombosis__myocardialInfarction", agent := s_plaqueRuptureAndThrombosis, target := .phenotype p_myocardialInfarction, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 24902970, polarity := .supports, snippet := "may suddenly cause life-threatening coronary thrombosis presenting as an acute coronary syndrome" }] }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0021661", "coronary atherosclerosis"⟩
  source := "DisMech Coronary_Artery_Disease.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_anginaPectoris, p_dyspneaOnExertion, p_myocardialInfarction]
  genes := [g_apoe, g_ldlr, g_pcsk9, g_dab2ip]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.stepsWith .relatedTerm,
    skeleton.sharedIds, skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==
  (7, 4, 0, 2, 1, 0, 0, 3, 0, 4)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (8, 5, 3, 0, 0, 6, 2)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.CoronaryArteryDisease
