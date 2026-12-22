import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `Chronic_Obstructive_Pulmonary_Disease.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.Copd
open BioLean.Disease

/-! ## Steps -/

def s_airflowLimitation : Entity .phenotype := ⟨"BIOLEAN:copd.airflow_limitation", "Airflow Limitation"⟩
def s_chronicInflammation : Entity .phenotype := ⟨"BIOLEAN:copd.chronic_inflammation", "Chronic Inflammation"⟩
def s_airwayRemodeling : Entity .phenotype := ⟨"BIOLEAN:copd.airway_remodeling", "Airway Remodeling"⟩
def s_alveolarDestruction : Entity .phenotype := ⟨"BIOLEAN:copd.alveolar_destruction", "Alveolar Destruction"⟩
def s_oxidativeStressAndMitochondrialDysfunction : Entity .phenotype := ⟨"BIOLEAN:copd.oxidative_stress_and_mitochondrial_dysfunction", "Oxidative Stress and Mitochondrial Dysfunction"⟩
def s_mucusHypersecretion : Entity .phenotype := ⟨"BIOLEAN:copd.mucus_hypersecretion", "Mucus Hypersecretion"⟩
def s_nlrp3InflammasomeActivation : Entity .phenotype := ⟨"BIOLEAN:copd.nlrp3_inflammasome_activation", "NLRP3 Inflammasome Activation"⟩
def s_pulmonaryCopperDyshomeostasis : Entity .phenotype := ⟨"BIOLEAN:copd.pulmonary_copper_dyshomeostasis", "Pulmonary Copper Dyshomeostasis"⟩
def s_cuproptosisOfAlveolarStructuralCells : Entity .phenotype := ⟨"BIOLEAN:copd.cuproptosis_of_alveolar_structural_cells", "Cuproptosis of Alveolar Structural Cells"⟩
def s_cuproptoticDAMPRelease : Entity .phenotype := ⟨"BIOLEAN:copd.cuproptotic_damp_release", "Cuproptotic DAMP Release"⟩
def s_proInflammatoryMacrophagePolarization : Entity .process := (⟨"GO:0042116", "macrophage activation"⟩ : Entity .process).inCtx { anatomy := some (⟨"UBERON:0002299", "alveolus of lung"⟩ : Entity .anatomy), cellType := some (⟨"CL:0000863", "M1 macrophage"⟩ : Entity .cellType) }
def s_cellularSenescence : Entity .phenotype := ⟨"BIOLEAN:copd.cellular_senescence", "Cellular Senescence"⟩
def s_sirt1MediatedNADSignalingAndProtectiveDeacetylation : Entity .phenotype := ⟨"BIOLEAN:copd.sirt1_mediated_nad_signaling_and_protective_deacetylation", "SIRT1-Mediated NAD+ Signaling and Protective Deacetylation"⟩
def s_proteaseAntiproteaseImbalanceMMP2TIMP2Axis : Entity .phenotype := ⟨"BIOLEAN:copd.protease_antiprotease_imbalance_mmp_2_timp_2_axis", "Protease-Antiprotease Imbalance (MMP-2/TIMP-2 Axis)"⟩
def s_beta2AgonistOccupancyOfAirwaySmoothMuscleReceptors : Entity .function := (⟨"GO:0004941", "beta2-adrenergic receptor activity"⟩ : Entity .function).inCtx { anatomy := some (⟨"UBERON:0002185", "bronchus"⟩ : Entity .anatomy), cellType := some (⟨"CL:0002598", "bronchial smooth muscle cell"⟩ : Entity .cellType) }
def s_muscarinicAntagonistOccupancyOfAirwayM3Receptors : Entity .function := (⟨"GO:0016907", "G protein-coupled acetylcholine receptor activity"⟩ : Entity .function).inCtx { anatomy := some (⟨"UBERON:0002185", "bronchus"⟩ : Entity .anatomy), cellType := some (⟨"CL:0002598", "bronchial smooth muscle cell"⟩ : Entity .cellType) }

/-! ## Symptoms and other link targets -/

def p_dyspnea : Entity .phenotype := ⟨"HP:0002094", "Dyspnea"⟩
def p_chronicCough : Entity .phenotype := ⟨"HP:0034315", "Chronic cough"⟩
def p_sputumProduction : Entity .phenotype := ⟨"HP:0033709", "Increased sputum production"⟩
def p_wheezing : Entity .phenotype := ⟨"HP:0030828", "Wheezing"⟩
def p_barrelChest : Entity .phenotype := ⟨"HP:0001552", "Barrel-shaped chest"⟩
def p_respiratoryFailure : Entity .phenotype := ⟨"HP:0002878", "Respiratory failure"⟩
def p_fatigue : Entity .phenotype := ⟨"HP:0012378", "Fatigue"⟩
def p_weightLoss : Entity .phenotype := ⟨"HP:0001824", "Weight loss"⟩
def p_exerciseIntolerance : Entity .phenotype := ⟨"HP:0003546", "Exercise intolerance"⟩
def p_hypoxemia : Entity .phenotype := ⟨"HP:0012418", "Hypoxemia"⟩
def p_hypercapnia : Entity .phenotype := ⟨"HP:0012416", "Hypercapnia"⟩
def o_progressiveRespiratoryImpairment : Entity .phenotype := ⟨"BIOLEAN:copd.unresolved.progressive_respiratory_impairment", "Progressive Respiratory Impairment"⟩

/-! ## Genes -/

def g_serpina1 : Entity .gene := ⟨"HGNC:8941", "SERPINA1"⟩
def g_mmp12 : Entity .gene := ⟨"HGNC:7158", "MMP12"⟩
def g_nlrp3 : Entity .gene := ⟨"HGNC:16400", "NLRP3"⟩
def g_tnf : Entity .gene := ⟨"HGNC:11892", "TNF"⟩
def g_il1b : Entity .gene := ⟨"HGNC:5992", "IL1B"⟩
def g_il6 : Entity .gene := ⟨"HGNC:6018", "IL6"⟩
def g_nfe2l2 : Entity .gene := ⟨"HGNC:7782", "NFE2L2"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "Airflow Limitation", target := .phenotype s_airflowLimitation, curie := s_airflowLimitation.curie,
    grounding := .relatedTerm, annotations := [{ slot := "cell_types", curie := "CL:0000066", label := "epithelial cell" }, { slot := "biological_processes", curie := "GO:0006954", label := "inflammatory response" }, { slot := "locations", curie := "UBERON:0002185", label := "bronchus" }] },
  { name := "Chronic Inflammation", target := .phenotype s_chronicInflammation, curie := s_chronicInflammation.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000775", label := "neutrophil" }, { slot := "cell_types", curie := "CL:0000235", label := "macrophage" }, { slot := "cell_types", curie := "CL:0000084", label := "T cell" }, { slot := "biological_processes", curie := "GO:0006954", label := "inflammatory response" }, { slot := "biological_processes", curie := "GO:0043312", label := "neutrophil degranulation" }, { slot := "locations", curie := "UBERON:0002185", label := "bronchus" }, { slot := "locations", curie := "UBERON:0002299", label := "alveolus of lung" }] },
  { name := "Airway Remodeling", target := .phenotype s_airwayRemodeling, curie := s_airwayRemodeling.curie,
    grounding := .relatedTerm, annotations := [{ slot := "cell_types", curie := "CL:0000192", label := "smooth muscle cell" }, { slot := "biological_processes", curie := "GO:0030198", label := "extracellular matrix organization" }, { slot := "locations", curie := "UBERON:0002185", label := "bronchus" }] },
  { name := "Alveolar Destruction", target := .phenotype s_alveolarDestruction, curie := s_alveolarDestruction.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000583", label := "alveolar macrophage" }, { slot := "biological_processes", curie := "GO:0006508", label := "proteolysis" }, { slot := "biological_processes", curie := "GO:0030198", label := "extracellular matrix organization" }, { slot := "locations", curie := "UBERON:0002299", label := "alveolus of lung" }, { slot := "locations", curie := "UBERON:0008946", label := "lung parenchyma" }] },
  { name := "Oxidative Stress and Mitochondrial Dysfunction", target := .phenotype s_oxidativeStressAndMitochondrialDysfunction, curie := s_oxidativeStressAndMitochondrialDysfunction.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0002368", label := "respiratory tract epithelial cell" }, { slot := "cell_types", curie := "CL:0000583", label := "alveolar macrophage" }, { slot := "biological_processes", curie := "GO:0006979", label := "response to oxidative stress" }, { slot := "biological_processes", curie := "GO:0007005", label := "mitochondrion organization" }, { slot := "biological_processes", curie := "GO:0000422", label := "autophagy of mitochondrion" }, { slot := "locations", curie := "UBERON:0002185", label := "bronchus" }, { slot := "locations", curie := "UBERON:0002299", label := "alveolus of lung" }] },
  { name := "Mucus Hypersecretion", target := .phenotype s_mucusHypersecretion, curie := s_mucusHypersecretion.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000160", label := "goblet cell" }, { slot := "cell_types", curie := "CL:0000158", label := "club cell" }, { slot := "biological_processes", curie := "GO:0070254", label := "mucus secretion" }, { slot := "biological_processes", curie := "GO:0003341", label := "cilium movement" }, { slot := "locations", curie := "UBERON:0002185", label := "bronchus" }] },
  { name := "NLRP3 Inflammasome Activation", target := .phenotype s_nlrp3InflammasomeActivation, curie := s_nlrp3InflammasomeActivation.curie,
    grounding := .relatedTerm, annotations := [{ slot := "cell_types", curie := "CL:0000235", label := "macrophage" }, { slot := "cell_types", curie := "CL:0002368", label := "respiratory tract epithelial cell" }, { slot := "biological_processes", curie := "GO:0006954", label := "inflammatory response" }, { slot := "cellular_components", curie := "GO:0072559", label := "NLRP3 inflammasome complex" }, { slot := "locations", curie := "UBERON:0002185", label := "bronchus" }, { slot := "locations", curie := "UBERON:0002299", label := "alveolus of lung" }] },
  { name := "Pulmonary Copper Dyshomeostasis", target := .phenotype s_pulmonaryCopperDyshomeostasis, curie := s_pulmonaryCopperDyshomeostasis.curie,
    grounding := .severalTerms, annotations := [{ slot := "biological_processes", curie := "GO:0055070", label := "copper ion homeostasis", modifier := "DYSREGULATED" }, { slot := "biological_processes", curie := "GO:1990169", label := "stress response to copper ion" }, { slot := "locations", curie := "UBERON:0002048", label := "lung" }] },
  { name := "Cuproptosis of Alveolar Structural Cells", target := .phenotype s_cuproptosisOfAlveolarStructuralCells, curie := s_cuproptosisOfAlveolarStructuralCells.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0002063", label := "pulmonary alveolar type 2 cell" }, { slot := "cell_types", curie := "CL:0000890", label := "M2 macrophage" }, { slot := "biological_processes", curie := "GO:0160119", label := "cuproptosis", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0141164", label := "mitochondrial protein quality control" }, { slot := "biological_processes", curie := "GO:0006119", label := "oxidative phosphorylation" }, { slot := "locations", curie := "UBERON:0002299", label := "alveolus of lung" }] },
  { name := "Cuproptotic DAMP Release", target := .phenotype s_cuproptoticDAMPRelease, curie := s_cuproptoticDAMPRelease.curie,
    grounding := .noTerm, annotations := [{ slot := "locations", curie := "UBERON:0002299", label := "alveolus of lung" }] },
  { name := "Pro-Inflammatory Macrophage Polarization", target := .process s_proInflammatoryMacrophagePolarization, curie := s_proInflammatoryMacrophagePolarization.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000863", label := "M1 macrophage" }, { slot := "biological_processes", curie := "GO:0042116", label := "macrophage activation", modifier := "INCREASED" }, { slot := "locations", curie := "UBERON:0002299", label := "alveolus of lung" }] },
  { name := "Cellular Senescence", target := .phenotype s_cellularSenescence, curie := s_cellularSenescence.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0002368", label := "respiratory tract epithelial cell" }, { slot := "cell_types", curie := "CL:0000057", label := "fibroblast" }, { slot := "biological_processes", curie := "GO:0090398", label := "cellular senescence" }, { slot := "biological_processes", curie := "GO:0006954", label := "inflammatory response" }, { slot := "locations", curie := "UBERON:0002048", label := "lung" }] },
  { name := "SIRT1-Mediated NAD+ Signaling and Protective Deacetylation", target := .phenotype s_sirt1MediatedNADSignalingAndProtectiveDeacetylation, curie := s_sirt1MediatedNADSignalingAndProtectiveDeacetylation.curie,
    grounding := .severalTerms, annotations := [{ slot := "biological_processes", curie := "GO:0006476", label := "protein deacetylation" }, { slot := "biological_processes", curie := "GO:0006979", label := "response to oxidative stress" }, { slot := "biological_processes", curie := "GO:0006355", label := "regulation of DNA-templated transcription" }, { slot := "biological_processes", curie := "GO:0050728", label := "negative regulation of inflammatory response" }, { slot := "cell_types", curie := "CL:0000775", label := "neutrophil" }, { slot := "cell_types", curie := "CL:0002368", label := "respiratory tract epithelial cell" }, { slot := "cell_types", curie := "CL:0000583", label := "alveolar macrophage" }, { slot := "genes", curie := "hgnc:14929", label := "SIRT1" }, { slot := "genes", curie := "hgnc:7794", label := "NFKB1" }, { slot := "genes", curie := "hgnc:11364", label := "STAT3" }, { slot := "genes", curie := "hgnc:7782", label := "NFE2L2" }, { slot := "genes", curie := "hgnc:3821", label := "FOXO3" }, { slot := "genes", curie := "hgnc:11766", label := "TGFB1" }] },
  { name := "Protease-Antiprotease Imbalance (MMP-2/TIMP-2 Axis)", target := .phenotype s_proteaseAntiproteaseImbalanceMMP2TIMP2Axis, curie := s_proteaseAntiproteaseImbalanceMMP2TIMP2Axis.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000775", label := "neutrophil" }, { slot := "cell_types", curie := "CL:0000583", label := "alveolar macrophage" }, { slot := "biological_processes", curie := "GO:0006508", label := "proteolysis", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0022617", label := "extracellular matrix disassembly", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0006979", label := "response to oxidative stress" }] },
  { name := "Beta2 Agonist Occupancy of Airway Smooth Muscle Receptors", target := .activity s_beta2AgonistOccupancyOfAirwaySmoothMuscleReceptors, curie := s_beta2AgonistOccupancyOfAirwaySmoothMuscleReceptors.curie,
    grounding := .term, annotations := [{ slot := "molecular_functions", curie := "GO:0004941", label := "beta2-adrenergic receptor activity", modifier := "INCREASED" }, { slot := "cell_types", curie := "CL:0002598", label := "bronchial smooth muscle cell" }, { slot := "locations", curie := "UBERON:0002185", label := "bronchus" }, { slot := "genes", curie := "hgnc:286", label := "ADRB2" }] },
  { name := "Muscarinic Antagonist Occupancy of Airway M3 Receptors", target := .activity s_muscarinicAntagonistOccupancyOfAirwayM3Receptors, curie := s_muscarinicAntagonistOccupancyOfAirwayM3Receptors.curie,
    grounding := .term, annotations := [{ slot := "molecular_functions", curie := "GO:0016907", label := "G protein-coupled acetylcholine receptor activity", modifier := "DECREASED" }, { slot := "cell_types", curie := "CL:0002598", label := "bronchial smooth muscle cell" }, { slot := "locations", curie := "UBERON:0002185", label := "bronchus" }, { slot := "genes", curie := "hgnc:1952", label := "CHRM3" }] }
]

def links : List UnsignedLink := [
  { id := "airflowLimitation__progressiveRespiratoryImpairment", agent := s_airflowLimitation, target := .phenotype o_progressiveRespiratoryImpairment, targetKind := .unresolved,
    candidates := [
      { pmid := 39046133, polarity := .supports, snippet := "Chronic exposure to smoking and noxious particles or gases induces inflammation and remodeling, leading to airway obstruction and SAD, eventually resulting in complete airway loss." }] },
  { id := "oxidativeStressAndMitochondrialDysfunction__proteaseAntiproteaseImbalanceMMP2TIMP2Axis", agent := s_oxidativeStressAndMitochondrialDysfunction, target := .phenotype s_proteaseAntiproteaseImbalanceMMP2TIMP2Axis, targetKind := .step },
  { id := "pulmonaryCopperDyshomeostasis__cuproptosisOfAlveolarStructuralCells", agent := s_pulmonaryCopperDyshomeostasis, target := .phenotype s_cuproptosisOfAlveolarStructuralCells, targetKind := .step,
    candidates := [
      { pmid := 42604614, polarity := .supports, snippet := "cigarette smoke actively disrupts pulmonary copper homeostasis, creating a microenvironment permissive for cuproptosis." }] },
  { id := "cuproptosisOfAlveolarStructuralCells__cuproptoticDAMPRelease", agent := s_cuproptosisOfAlveolarStructuralCells, target := .phenotype s_cuproptoticDAMPRelease, targetKind := .step,
    candidates := [
      { pmid := 42604614, polarity := .supports, snippet := "cuproptotic death of structural cells releases immunogenic damage-associated molecular patterns (DAMPs) that fuel neutrophilic inflammation and pro-inflammatory macrophage polarization; in turn, this inflammatory milieu further impairs copper handling in surviving cells, sensitizing them to subsequent death." }] },
  { id := "cuproptoticDAMPRelease__proInflammatoryMacrophagePolarization", agent := s_cuproptoticDAMPRelease, target := .process s_proInflammatoryMacrophagePolarization, targetKind := .step,
    candidates := [
      { pmid := 42604614, polarity := .supports, snippet := "cuproptotic death of structural cells releases immunogenic damage-associated molecular patterns (DAMPs) that fuel neutrophilic inflammation and pro-inflammatory macrophage polarization; in turn, this inflammatory milieu further impairs copper handling in surviving cells, sensitizing them to subsequent death." }] },
  { id := "cuproptoticDAMPRelease__chronicInflammation", agent := s_cuproptoticDAMPRelease, target := .phenotype s_chronicInflammation, targetKind := .step,
    candidates := [
      { pmid := 42604614, polarity := .supports, snippet := "cuproptotic death of structural cells releases immunogenic damage-associated molecular patterns (DAMPs) that fuel neutrophilic inflammation and pro-inflammatory macrophage polarization; in turn, this inflammatory milieu further impairs copper handling in surviving cells, sensitizing them to subsequent death." }] },
  { id := "proInflammatoryMacrophagePolarization__pulmonaryCopperDyshomeostasis", agent := s_proInflammatoryMacrophagePolarization, target := .phenotype s_pulmonaryCopperDyshomeostasis, targetKind := .step,
    candidates := [
      { pmid := 42604614, polarity := .supports, snippet := "cuproptotic death of structural cells releases immunogenic damage-associated molecular patterns (DAMPs) that fuel neutrophilic inflammation and pro-inflammatory macrophage polarization; in turn, this inflammatory milieu further impairs copper handling in surviving cells, sensitizing them to subsequent death." }] },
  { id := "sirt1MediatedNADSignalingAndProtectiveDeacetylation__chronicInflammation", agent := s_sirt1MediatedNADSignalingAndProtectiveDeacetylation, target := .phenotype s_chronicInflammation, targetKind := .step },
  { id := "sirt1MediatedNADSignalingAndProtectiveDeacetylation__cellularSenescence", agent := s_sirt1MediatedNADSignalingAndProtectiveDeacetylation, target := .phenotype s_cellularSenescence, targetKind := .step },
  { id := "sirt1MediatedNADSignalingAndProtectiveDeacetylation__alveolarDestruction", agent := s_sirt1MediatedNADSignalingAndProtectiveDeacetylation, target := .phenotype s_alveolarDestruction, targetKind := .step },
  { id := "sirt1MediatedNADSignalingAndProtectiveDeacetylation__oxidativeStressAndMitochondrialDysfunction", agent := s_sirt1MediatedNADSignalingAndProtectiveDeacetylation, target := .phenotype s_oxidativeStressAndMitochondrialDysfunction, targetKind := .step },
  { id := "proteaseAntiproteaseImbalanceMMP2TIMP2Axis__alveolarDestruction", agent := s_proteaseAntiproteaseImbalanceMMP2TIMP2Axis, target := .phenotype s_alveolarDestruction, targetKind := .step }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0005002", "chronic obstructive pulmonary disease"⟩
  source := "DisMech Chronic_Obstructive_Pulmonary_Disease.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_dyspnea, p_chronicCough, p_sputumProduction, p_wheezing, p_barrelChest, p_respiratoryFailure, p_fatigue, p_weightLoss, p_exerciseIntolerance, p_hypoxemia, p_hypercapnia]
  genes := [g_serpina1, g_mmp12, g_nlrp3, g_tnf, g_il1b, g_il6, g_nfe2l2]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.stepsWith .relatedTerm,
    skeleton.sharedIds, skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==
  (16, 3, 1, 9, 0, 3, 0, 11, 0, 7)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (12, 11, 0, 0, 1, 6, 6)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.Copd
