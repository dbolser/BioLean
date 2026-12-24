import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `Combined_Immunodeficiency_Due_To_DOCK8_Deficiency.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.CombinedImmunodeficiencyDueToDock8Deficiency
open BioLean.Disease

/-! ## Steps -/

def s_biallelicDOCK8LossOfFunction : Entity .function := ⟨"GO:0005085", "guanyl-nucleotide exchange factor activity"⟩
def s_lossOfCDC42ActivationAtTheLeadingEdgeMembrane : Entity .process := ⟨"GO:0032489", "regulation of Cdc42 protein signal transduction"⟩
def s_corticalActinCytoskeletonDysregulationInLeukocytes : Entity .process := (⟨"GO:0030866", "cortical actin cytoskeleton organization"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0000542", "lymphocyte"⟩ : Entity .cellType) }
def s_lymphocyteCytothripsisDuringInterstitialMigration : Entity .phenotype := ⟨"BIOLEAN:combined_immunodeficiency_due_to_dock8_deficiency.lymphocyte_cytothripsis_during_interstitial_migration", "Lymphocyte Cytothripsis During Interstitial Migration"⟩
def s_lossOfSkinResidentMemoryCD8TCells : Entity .phenotype := ⟨"BIOLEAN:combined_immunodeficiency_due_to_dock8_deficiency.loss_of_skin_resident_memory_cd8_t_cells", "Loss of Skin-Resident Memory CD8 T Cells"⟩
def s_impairedDendriticCellInterstitialMigration : Entity .process := (⟨"GO:0050900", "leukocyte migration"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0000990", "conventional dendritic cell"⟩ : Entity .cellType) }
def s_defectiveNKCellLyticImmunologicalSynapse : Entity .phenotype := ⟨"BIOLEAN:combined_immunodeficiency_due_to_dock8_deficiency.defective_nk_cell_lytic_immunological_synapse", "Defective NK Cell Lytic Immunological Synapse"⟩
def s_impairedCD8TCellSurvivalAndMemory : Entity .phenotype := ⟨"BIOLEAN:combined_immunodeficiency_due_to_dock8_deficiency.impaired_cd8_t_cell_survival_and_memory", "Impaired CD8 T Cell Survival and Memory"⟩
def s_failureOfCutaneousAntiviralImmunosurveillance : Entity .process := (⟨"GO:0051607", "defense response to virus"⟩ : Entity .process).inCtx { anatomy := some (⟨"UBERON:0002097", "skin of body"⟩ : Entity .anatomy) }
def s_persistentCutaneotropicAndOncogenicDNAVirusInfection : Entity .process := ⟨"GO:0019042", "viral latency"⟩
def s_defectiveBCellImmunologicalSynapseAndGerminalCentrePersistence : Entity .phenotype := ⟨"BIOLEAN:combined_immunodeficiency_due_to_dock8_deficiency.defective_b_cell_immunological_synapse_and_germinal_centre_persistence", "Defective B Cell Immunological Synapse and Germinal Centre Persistence"⟩
def s_impairedHumoralMemoryAndSpecificAntibodyResponses : Entity .process := ⟨"GO:0002377", "immunoglobulin production"⟩
def s_impairedDOCK8DependentSTAT3Activation : Entity .process := ⟨"GO:0007259", "cell surface receptor signaling pathway via JAK-STAT"⟩
def s_th17DifferentiationBlock : Entity .process := (⟨"GO:0072539", "T-helper 17 cell differentiation"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0000899", "T-helper 17 cell"⟩ : Entity .cellType) }
def s_th2SkewingAndIgEDysregulation : Entity .phenotype := ⟨"BIOLEAN:combined_immunodeficiency_due_to_dock8_deficiency.th2_skewing_and_ige_dysregulation", "Th2 Skewing and IgE Dysregulation"⟩
def s_cerebralVasculopathy : Entity .phenotype := ⟨"BIOLEAN:combined_immunodeficiency_due_to_dock8_deficiency.cerebral_vasculopathy", "Cerebral Vasculopathy"⟩

/-! ## Symptoms and other link targets -/

def p_recurrentViralSkinInfections : Entity .phenotype := ⟨"HP:0011371", "Recurrent viral skin infections"⟩
def p_disseminatedMolluscumContagiosum : Entity .phenotype := ⟨"HP:0032185", "Disseminated molluscum contagiosum"⟩
def p_verrucae : Entity .phenotype := ⟨"HP:0200043", "Verrucae"⟩
def p_recurrentHerpes : Entity .phenotype := ⟨"HP:0005353", "Recurrent herpes"⟩
def p_recurrentRespiratoryInfections : Entity .phenotype := ⟨"HP:0002205", "Recurrent respiratory infections"⟩
def p_otitisMedia : Entity .phenotype := ⟨"HP:0000388", "Otitis media"⟩
def p_bronchiectasis : Entity .phenotype := ⟨"HP:0002110", "Bronchiectasis"⟩
def p_chronicMucocutaneousCandidiasis : Entity .phenotype := ⟨"HP:0002728", "Chronic mucocutaneous candidiasis"⟩
def p_recurrentCutaneousAbscessFormation : Entity .phenotype := ⟨"HP:0100838", "Recurrent cutaneous abscess formation"⟩
def p_atopicDermatitis : Entity .phenotype := ⟨"HP:0001047", "Atopic dermatitis"⟩
def p_increasedCirculatingIgEConcentration : Entity .phenotype := ⟨"HP:0003212", "Increased circulating IgE concentration"⟩
def p_eosinophilia : Entity .phenotype := ⟨"HP:0001880", "Increased total eosinophil count"⟩
def p_foodAllergy : Entity .phenotype := ⟨"HP:0500093", "Food allergy"⟩
def p_asthma : Entity .phenotype := ⟨"HP:0002099", "Asthma"⟩
def p_anaphylacticShock : Entity .phenotype := ⟨"HP:0100845", "Anaphylactic shock"⟩
def p_squamousCellCarcinomaOfTheSkin : Entity .phenotype := ⟨"HP:0006739", "Squamous cell carcinoma of the skin"⟩
def p_lymphoma : Entity .phenotype := ⟨"HP:0002665", "Lymphoma"⟩
def p_stroke : Entity .phenotype := ⟨"HP:0001297", "Stroke"⟩
def p_decreasedCirculatingTotalIgM : Entity .phenotype := ⟨"HP:0002850", "Decreased circulating total IgM"⟩
def p_impairedSpecificAntibodyResponse : Entity .phenotype := ⟨"HP:0012475", "Impaired specific antibody response"⟩
def p_decreasedTotalTCellCount : Entity .phenotype := ⟨"HP:0005403", "Decreased total T cell count"⟩
def p_decreasedNaturalKillerCellInducedKillingOfTargetCells : Entity .phenotype := ⟨"HP:0025808", "Decreased natural killer cell-induced killing of target cells"⟩
def p_failureToThrive : Entity .phenotype := ⟨"HP:0001508", "Failure to thrive"⟩

/-! ## Genes -/

def g_dock8 : Entity .gene := ⟨"HGNC:19191", "DOCK8"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "Biallelic DOCK8 Loss of Function", target := .activity s_biallelicDOCK8LossOfFunction, curie := s_biallelicDOCK8LossOfFunction.curie,
    grounding := .term, annotations := [{ slot := "molecular_functions", curie := "GO:0005085", label := "guanyl-nucleotide exchange factor activity", modifier := "LOSS_OF_FUNCTION" }] },
  { name := "Loss of CDC42 Activation at the Leading-Edge Membrane", target := .process s_lossOfCDC42ActivationAtTheLeadingEdgeMembrane, curie := s_lossOfCDC42ActivationAtTheLeadingEdgeMembrane.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0032489", label := "regulation of Cdc42 protein signal transduction", modifier := "DECREASED" }] },
  { name := "Cortical Actin Cytoskeleton Dysregulation in Leukocytes", target := .process s_corticalActinCytoskeletonDysregulationInLeukocytes, curie := s_corticalActinCytoskeletonDysregulationInLeukocytes.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000542", label := "lymphocyte" }, { slot := "biological_processes", curie := "GO:0030866", label := "cortical actin cytoskeleton organization", modifier := "DECREASED" }] },
  { name := "Lymphocyte Cytothripsis During Interstitial Migration", target := .phenotype s_lymphocyteCytothripsisDuringInterstitialMigration, curie := s_lymphocyteCytothripsisDuringInterstitialMigration.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000625", label := "CD8-positive, alpha-beta T cell" }, { slot := "cell_types", curie := "CL:0000623", label := "natural killer cell" }, { slot := "biological_processes", curie := "GO:0050900", label := "leukocyte migration", modifier := "ABNORMAL" }, { slot := "biological_processes", curie := "GO:0008219", label := "cell death", modifier := "INCREASED" }] },
  { name := "Loss of Skin-Resident Memory CD8 T Cells", target := .phenotype s_lossOfSkinResidentMemoryCD8TCells, curie := s_lossOfSkinResidentMemoryCD8TCells.curie,
    grounding := .relatedTerm, annotations := [{ slot := "cell_types", curie := "CL:0000625", label := "CD8-positive, alpha-beta T cell" }, { slot := "locations", curie := "UBERON:0002097", label := "skin of body" }, { slot := "biological_processes", curie := "GO:0051607", label := "defense response to virus", modifier := "DECREASED" }] },
  { name := "Impaired Dendritic Cell Interstitial Migration", target := .process s_impairedDendriticCellInterstitialMigration, curie := s_impairedDendriticCellInterstitialMigration.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000990", label := "conventional dendritic cell" }, { slot := "biological_processes", curie := "GO:0050900", label := "leukocyte migration", modifier := "DECREASED" }] },
  { name := "Defective NK Cell Lytic Immunological Synapse", target := .phenotype s_defectiveNKCellLyticImmunologicalSynapse, curie := s_defectiveNKCellLyticImmunologicalSynapse.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000623", label := "natural killer cell" }, { slot := "biological_processes", curie := "GO:0001771", label := "immunological synapse formation", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0042267", label := "natural killer cell mediated cytotoxicity", modifier := "DECREASED" }] },
  { name := "Impaired CD8 T Cell Survival and Memory", target := .phenotype s_impairedCD8TCellSurvivalAndMemory, curie := s_impairedCD8TCellSurvivalAndMemory.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000625", label := "CD8-positive, alpha-beta T cell" }, { slot := "biological_processes", curie := "GO:0043029", label := "T cell homeostasis", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0001771", label := "immunological synapse formation", modifier := "DECREASED" }] },
  { name := "Failure of Cutaneous Antiviral Immunosurveillance", target := .process s_failureOfCutaneousAntiviralImmunosurveillance, curie := s_failureOfCutaneousAntiviralImmunosurveillance.curie,
    grounding := .term, annotations := [{ slot := "locations", curie := "UBERON:0002097", label := "skin of body" }, { slot := "biological_processes", curie := "GO:0051607", label := "defense response to virus", modifier := "DECREASED" }] },
  { name := "Persistent Cutaneotropic and Oncogenic DNA Virus Infection", target := .process s_persistentCutaneotropicAndOncogenicDNAVirusInfection, curie := s_persistentCutaneotropicAndOncogenicDNAVirusInfection.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0019042", label := "viral latency", modifier := "INCREASED" }] },
  { name := "Defective B Cell Immunological Synapse and Germinal Centre Persistence", target := .phenotype s_defectiveBCellImmunologicalSynapseAndGerminalCentrePersistence, curie := s_defectiveBCellImmunologicalSynapseAndGerminalCentrePersistence.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000236", label := "B cell" }, { slot := "biological_processes", curie := "GO:0001771", label := "immunological synapse formation", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0002314", label := "germinal center B cell differentiation", modifier := "DECREASED" }] },
  { name := "Impaired Humoral Memory and Specific Antibody Responses", target := .process s_impairedHumoralMemoryAndSpecificAntibodyResponses, curie := s_impairedHumoralMemoryAndSpecificAntibodyResponses.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0002377", label := "immunoglobulin production", modifier := "DECREASED" }] },
  { name := "Impaired DOCK8-Dependent STAT3 Activation", target := .process s_impairedDOCK8DependentSTAT3Activation, curie := s_impairedDOCK8DependentSTAT3Activation.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0007259", label := "cell surface receptor signaling pathway via JAK-STAT", modifier := "DECREASED" }] },
  { name := "Th17 Differentiation Block", target := .process s_th17DifferentiationBlock, curie := s_th17DifferentiationBlock.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000899", label := "T-helper 17 cell" }, { slot := "biological_processes", curie := "GO:0072539", label := "T-helper 17 cell differentiation", modifier := "DECREASED" }] },
  { name := "Th2 Skewing and IgE Dysregulation", target := .phenotype s_th2SkewingAndIgEDysregulation, curie := s_th2SkewingAndIgEDysregulation.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000546", label := "T-helper 2 cell" }, { slot := "biological_processes", curie := "GO:0045064", label := "T-helper 2 cell differentiation", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0002377", label := "immunoglobulin production", modifier := "INCREASED" }] },
  { name := "Cerebral Vasculopathy", target := .phenotype s_cerebralVasculopathy, curie := s_cerebralVasculopathy.curie,
    grounding := .noTerm, annotations := [{ slot := "locations", curie := "UBERON:0000955", label := "brain" }] }
]

def links : List UnsignedLink := [
  { id := "biallelicDOCK8LossOfFunction__lossOfCDC42ActivationAtTheLeadingEdgeMembrane", agent := s_biallelicDOCK8LossOfFunction, target := .process s_lossOfCDC42ActivationAtTheLeadingEdgeMembrane, targetKind := .step, linkType := "DIRECT" },
  { id := "biallelicDOCK8LossOfFunction__impairedDOCK8DependentSTAT3Activation", agent := s_biallelicDOCK8LossOfFunction, target := .process s_impairedDOCK8DependentSTAT3Activation, targetKind := .step, linkType := "DIRECT" },
  { id := "lossOfCDC42ActivationAtTheLeadingEdgeMembrane__corticalActinCytoskeletonDysregulationInLeukocytes", agent := s_lossOfCDC42ActivationAtTheLeadingEdgeMembrane, target := .process s_corticalActinCytoskeletonDysregulationInLeukocytes, targetKind := .step, linkType := "DIRECT" },
  { id := "corticalActinCytoskeletonDysregulationInLeukocytes__lymphocyteCytothripsisDuringInterstitialMigration", agent := s_corticalActinCytoskeletonDysregulationInLeukocytes, target := .phenotype s_lymphocyteCytothripsisDuringInterstitialMigration, targetKind := .step, linkType := "DIRECT" },
  { id := "corticalActinCytoskeletonDysregulationInLeukocytes__impairedDendriticCellInterstitialMigration", agent := s_corticalActinCytoskeletonDysregulationInLeukocytes, target := .process s_impairedDendriticCellInterstitialMigration, targetKind := .step, linkType := "DIRECT" },
  { id := "corticalActinCytoskeletonDysregulationInLeukocytes__defectiveNKCellLyticImmunologicalSynapse", agent := s_corticalActinCytoskeletonDysregulationInLeukocytes, target := .phenotype s_defectiveNKCellLyticImmunologicalSynapse, targetKind := .step, linkType := "DIRECT" },
  { id := "corticalActinCytoskeletonDysregulationInLeukocytes__defectiveBCellImmunologicalSynapseAndGerminalCentrePersistence", agent := s_corticalActinCytoskeletonDysregulationInLeukocytes, target := .phenotype s_defectiveBCellImmunologicalSynapseAndGerminalCentrePersistence, targetKind := .step, linkType := "DIRECT" },
  { id := "lymphocyteCytothripsisDuringInterstitialMigration__lossOfSkinResidentMemoryCD8TCells", agent := s_lymphocyteCytothripsisDuringInterstitialMigration, target := .phenotype s_lossOfSkinResidentMemoryCD8TCells, targetKind := .step, linkType := "DIRECT" },
  { id := "lymphocyteCytothripsisDuringInterstitialMigration__impairedCD8TCellSurvivalAndMemory", agent := s_lymphocyteCytothripsisDuringInterstitialMigration, target := .phenotype s_impairedCD8TCellSurvivalAndMemory, targetKind := .step, linkType := "DIRECT" },
  { id := "lossOfSkinResidentMemoryCD8TCells__failureOfCutaneousAntiviralImmunosurveillance", agent := s_lossOfSkinResidentMemoryCD8TCells, target := .process s_failureOfCutaneousAntiviralImmunosurveillance, targetKind := .step, linkType := "DIRECT" },
  { id := "impairedDendriticCellInterstitialMigration__failureOfCutaneousAntiviralImmunosurveillance", agent := s_impairedDendriticCellInterstitialMigration, target := .process s_failureOfCutaneousAntiviralImmunosurveillance, targetKind := .step, linkType := "DIRECT" },
  { id := "defectiveNKCellLyticImmunologicalSynapse__failureOfCutaneousAntiviralImmunosurveillance", agent := s_defectiveNKCellLyticImmunologicalSynapse, target := .process s_failureOfCutaneousAntiviralImmunosurveillance, targetKind := .step, linkType := "DIRECT" },
  { id := "impairedCD8TCellSurvivalAndMemory__failureOfCutaneousAntiviralImmunosurveillance", agent := s_impairedCD8TCellSurvivalAndMemory, target := .process s_failureOfCutaneousAntiviralImmunosurveillance, targetKind := .step, linkType := "DIRECT" },
  { id := "failureOfCutaneousAntiviralImmunosurveillance__persistentCutaneotropicAndOncogenicDNAVirusInfection", agent := s_failureOfCutaneousAntiviralImmunosurveillance, target := .process s_persistentCutaneotropicAndOncogenicDNAVirusInfection, targetKind := .step, linkType := "DIRECT" },
  { id := "failureOfCutaneousAntiviralImmunosurveillance__recurrentViralSkinInfections", agent := s_failureOfCutaneousAntiviralImmunosurveillance, target := .phenotype p_recurrentViralSkinInfections, targetKind := .symptom, linkType := "DIRECT" },
  { id := "failureOfCutaneousAntiviralImmunosurveillance__disseminatedMolluscumContagiosum", agent := s_failureOfCutaneousAntiviralImmunosurveillance, target := .phenotype p_disseminatedMolluscumContagiosum, targetKind := .symptom, linkType := "DIRECT" },
  { id := "failureOfCutaneousAntiviralImmunosurveillance__verrucae", agent := s_failureOfCutaneousAntiviralImmunosurveillance, target := .phenotype p_verrucae, targetKind := .symptom, linkType := "DIRECT" },
  { id := "failureOfCutaneousAntiviralImmunosurveillance__recurrentHerpes", agent := s_failureOfCutaneousAntiviralImmunosurveillance, target := .phenotype p_recurrentHerpes, targetKind := .symptom, linkType := "DIRECT" },
  { id := "persistentCutaneotropicAndOncogenicDNAVirusInfection__squamousCellCarcinomaOfTheSkin", agent := s_persistentCutaneotropicAndOncogenicDNAVirusInfection, target := .phenotype p_squamousCellCarcinomaOfTheSkin, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES" },
  { id := "persistentCutaneotropicAndOncogenicDNAVirusInfection__lymphoma", agent := s_persistentCutaneotropicAndOncogenicDNAVirusInfection, target := .phenotype p_lymphoma, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES" },
  { id := "persistentCutaneotropicAndOncogenicDNAVirusInfection__cerebralVasculopathy", agent := s_persistentCutaneotropicAndOncogenicDNAVirusInfection, target := .phenotype s_cerebralVasculopathy, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "defectiveBCellImmunologicalSynapseAndGerminalCentrePersistence__impairedHumoralMemoryAndSpecificAntibodyResponses", agent := s_defectiveBCellImmunologicalSynapseAndGerminalCentrePersistence, target := .process s_impairedHumoralMemoryAndSpecificAntibodyResponses, targetKind := .step, linkType := "DIRECT" },
  { id := "impairedHumoralMemoryAndSpecificAntibodyResponses__recurrentRespiratoryInfections", agent := s_impairedHumoralMemoryAndSpecificAntibodyResponses, target := .phenotype p_recurrentRespiratoryInfections, targetKind := .symptom, linkType := "DIRECT" },
  { id := "impairedHumoralMemoryAndSpecificAntibodyResponses__otitisMedia", agent := s_impairedHumoralMemoryAndSpecificAntibodyResponses, target := .phenotype p_otitisMedia, targetKind := .symptom, linkType := "DIRECT" },
  { id := "impairedHumoralMemoryAndSpecificAntibodyResponses__decreasedCirculatingTotalIgM", agent := s_impairedHumoralMemoryAndSpecificAntibodyResponses, target := .phenotype p_decreasedCirculatingTotalIgM, targetKind := .symptom, linkType := "DIRECT" },
  { id := "impairedDOCK8DependentSTAT3Activation__th17DifferentiationBlock", agent := s_impairedDOCK8DependentSTAT3Activation, target := .process s_th17DifferentiationBlock, targetKind := .step, linkType := "DIRECT" },
  { id := "impairedDOCK8DependentSTAT3Activation__th2SkewingAndIgEDysregulation", agent := s_impairedDOCK8DependentSTAT3Activation, target := .phenotype s_th2SkewingAndIgEDysregulation, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "th17DifferentiationBlock__chronicMucocutaneousCandidiasis", agent := s_th17DifferentiationBlock, target := .phenotype p_chronicMucocutaneousCandidiasis, targetKind := .symptom, linkType := "DIRECT" },
  { id := "th17DifferentiationBlock__recurrentRespiratoryInfections", agent := s_th17DifferentiationBlock, target := .phenotype p_recurrentRespiratoryInfections, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "th2SkewingAndIgEDysregulation__atopicDermatitis", agent := s_th2SkewingAndIgEDysregulation, target := .phenotype p_atopicDermatitis, targetKind := .symptom, linkType := "DIRECT" },
  { id := "th2SkewingAndIgEDysregulation__increasedCirculatingIgEConcentration", agent := s_th2SkewingAndIgEDysregulation, target := .phenotype p_increasedCirculatingIgEConcentration, targetKind := .symptom, linkType := "DIRECT" },
  { id := "th2SkewingAndIgEDysregulation__eosinophilia", agent := s_th2SkewingAndIgEDysregulation, target := .phenotype p_eosinophilia, targetKind := .symptom, linkType := "DIRECT" },
  { id := "th2SkewingAndIgEDysregulation__foodAllergy", agent := s_th2SkewingAndIgEDysregulation, target := .phenotype p_foodAllergy, targetKind := .symptom, linkType := "DIRECT" },
  { id := "cerebralVasculopathy__stroke", agent := s_cerebralVasculopathy, target := .phenotype p_stroke, targetKind := .symptom, linkType := "DIRECT" }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0009478", "combined immunodeficiency due to DOCK8 deficiency"⟩
  source := "DisMech Combined_Immunodeficiency_Due_To_DOCK8_Deficiency.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_recurrentViralSkinInfections, p_disseminatedMolluscumContagiosum, p_verrucae, p_recurrentHerpes, p_recurrentRespiratoryInfections, p_otitisMedia, p_bronchiectasis, p_chronicMucocutaneousCandidiasis, p_recurrentCutaneousAbscessFormation, p_atopicDermatitis, p_increasedCirculatingIgEConcentration, p_eosinophilia, p_foodAllergy, p_asthma, p_anaphylacticShock, p_squamousCellCarcinomaOfTheSkin, p_lymphoma, p_stroke, p_decreasedCirculatingTotalIgM, p_impairedSpecificAntibodyResponse, p_decreasedTotalTCellCount, p_decreasedNaturalKillerCellInducedKillingOfTargetCells, p_failureToThrive]
  genes := [g_dock8]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.stepsWith .relatedTerm,
    skeleton.sharedIds, skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==
  (16, 9, 1, 5, 0, 1, 0, 23, 0, 1)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (34, 18, 16, 0, 0, 0, 34)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.CombinedImmunodeficiencyDueToDock8Deficiency
