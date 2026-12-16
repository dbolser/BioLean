import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `Rett_Syndrome.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.RettSyndrome
open BioLean.Disease

/-! ## Steps -/

def s_mecp2PathogenicVariants : Entity .phenotype := ⟨"BIOLEAN:rett_syndrome.mecp2_pathogenic_variants", "MECP2 Pathogenic Variants"⟩
def s_lossOfMeCP2EpigeneticRegulation : Entity .phenotype := ⟨"BIOLEAN:rett_syndrome.loss_of_mecp2_epigenetic_regulation", "Loss of MeCP2 Epigenetic Regulation"⟩
def s_dysregulatedNeuronalGeneExpression : Entity .phenotype := ⟨"BIOLEAN:rett_syndrome.dysregulated_neuronal_gene_expression", "Dysregulated Neuronal Gene Expression"⟩
def s_nonCellAutonomousGlialInjuryOfNeurons : Entity .phenotype := ⟨"BIOLEAN:rett_syndrome.non_cell_autonomous_glial_injury_of_neurons", "Non-Cell-Autonomous Glial Injury of Neurons"⟩
def s_corticalExcitationInhibitionImbalance : Entity .phenotype := ⟨"BIOLEAN:rett_syndrome.cortical_excitation_inhibition_imbalance", "Cortical Excitation/Inhibition Imbalance"⟩
def s_reducedSynapseAndDendriticSpineDensity : Entity .phenotype := ⟨"BIOLEAN:rett_syndrome.reduced_synapse_and_dendritic_spine_density", "Reduced Synapse and Dendritic Spine Density"⟩
def s_reducedNeuronalSomaSize : Entity .phenotype := ⟨"BIOLEAN:rett_syndrome.reduced_neuronal_soma_size", "Reduced Neuronal Soma Size"⟩
def s_alteredNeuronalCalciumSignalingAndElectrophysiology : Entity .phenotype := ⟨"BIOLEAN:rett_syndrome.altered_neuronal_calcium_signaling_and_electrophysiology", "Altered Neuronal Calcium Signaling and Electrophysiology"⟩
def s_brainstemRespiratoryCircuitDysregulation : Entity .phenotype := ⟨"BIOLEAN:rett_syndrome.brainstem_respiratory_circuit_dysregulation", "Brainstem Respiratory Circuit Dysregulation"⟩
def s_variantDependentClinicalSeverity : Entity .phenotype := ⟨"BIOLEAN:rett_syndrome.variant_dependent_clinical_severity", "Variant-Dependent Clinical Severity"⟩

/-! ## Symptoms and other link targets -/

def p_globalDevelopmentalDelay : Entity .phenotype := ⟨"HP:0001263", "Global developmental delay"⟩
def p_developmentalRegression : Entity .phenotype := ⟨"HP:0002376", "Developmental regression"⟩
def p_stereotypicalHandMovements : Entity .phenotype := ⟨"HP:0012171", "Stereotypical hand wringing"⟩
def p_lossOfSpokenLanguage : Entity .phenotype := ⟨"HP:0001344", "Absent speech"⟩
def p_gaitAbnormalities : Entity .phenotype := ⟨"HP:0001288", "Gait disturbance"⟩
def p_secondaryMicrocephaly : Entity .phenotype := ⟨"HP:0005484", "Secondary microcephaly"⟩
def p_seizures : Entity .phenotype := ⟨"HP:0001250", "Seizure"⟩
def p_breathingAbnormalities : Entity .phenotype := ⟨"HP:0002793", "Abnormal pattern of respiration"⟩
def p_scoliosis : Entity .phenotype := ⟨"HP:0002650", "Scoliosis"⟩
def p_intellectualDisability : Entity .phenotype := ⟨"HP:0001249", "Intellectual disability"⟩
def p_autisticBehavior : Entity .phenotype := ⟨"HP:0000729", "Autistic behavior"⟩
def p_bruxism : Entity .phenotype := ⟨"HP:0003763", "Bruxism"⟩
def p_sleepDisturbance : Entity .phenotype := ⟨"HP:0002360", "Sleep disturbance"⟩
def p_constipation : Entity .phenotype := ⟨"HP:0002019", "Constipation"⟩

/-! ## Genes -/

def g_mecp2 : Entity .gene := ⟨"HGNC:6990", "MECP2"⟩
def g_gabbr2 : Entity .gene := ⟨"HGNC:4507", "GABBR2"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "MECP2 Pathogenic Variants", target := .phenotype s_mecp2PathogenicVariants, curie := s_mecp2PathogenicVariants.curie,
    grounding := .undirectedTerm, annotations := [{ slot := "genes", curie := "hgnc:6990", label := "MECP2" }, { slot := "cell_types", curie := "CL:0000540", label := "neuron" }, { slot := "biological_processes", curie := "GO:0040029", label := "epigenetic regulation of gene expression", modifier := "DYSREGULATED" }] },
  { name := "Loss of MeCP2 Epigenetic Regulation", target := .phenotype s_lossOfMeCP2EpigeneticRegulation, curie := s_lossOfMeCP2EpigeneticRegulation.curie,
    grounding := .severalTerms, annotations := [{ slot := "genes", curie := "hgnc:6990", label := "MECP2" }, { slot := "cell_types", curie := "CL:0000540", label := "neuron" }, { slot := "biological_processes", curie := "GO:0040029", label := "epigenetic regulation of gene expression", modifier := "DYSREGULATED" }, { slot := "biological_processes", curie := "GO:0010468", label := "regulation of gene expression", modifier := "DYSREGULATED" }, { slot := "biological_processes", curie := "GO:0006325", label := "chromatin organization", modifier := "DYSREGULATED" }, { slot := "biological_processes", curie := "GO:0008380", label := "RNA splicing", modifier := "DYSREGULATED" }] },
  { name := "Dysregulated Neuronal Gene Expression", target := .phenotype s_dysregulatedNeuronalGeneExpression, curie := s_dysregulatedNeuronalGeneExpression.curie,
    grounding := .undirectedTerm, annotations := [{ slot := "genes", curie := "hgnc:6990", label := "MECP2" }, { slot := "cell_types", curie := "CL:0000540", label := "neuron" }, { slot := "biological_processes", curie := "GO:0010468", label := "regulation of gene expression", modifier := "DYSREGULATED" }] },
  { name := "Non-Cell-Autonomous Glial Injury of Neurons", target := .phenotype s_nonCellAutonomousGlialInjuryOfNeurons, curie := s_nonCellAutonomousGlialInjuryOfNeurons.curie,
    grounding := .relatedTerm, annotations := [{ slot := "cell_types", curie := "CL:0000129", label := "microglial cell" }, { slot := "cell_types", curie := "CL:0000128", label := "oligodendrocyte" }, { slot := "biological_processes", curie := "GO:0048813", label := "dendrite morphogenesis", modifier := "DECREASED" }] },
  { name := "Cortical Excitation/Inhibition Imbalance", target := .phenotype s_corticalExcitationInhibitionImbalance, curie := s_corticalExcitationInhibitionImbalance.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000617", label := "GABAergic neuron" }, { slot := "cell_types", curie := "CL:0000540", label := "neuron" }, { slot := "biological_processes", curie := "GO:0051932", label := "synaptic transmission, GABAergic", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0048167", label := "regulation of synaptic plasticity", modifier := "DECREASED" }] },
  { name := "Reduced Synapse and Dendritic Spine Density", target := .phenotype s_reducedSynapseAndDendriticSpineDensity, curie := s_reducedSynapseAndDendriticSpineDensity.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000679", label := "glutamatergic neuron" }, { slot := "cell_types", curie := "CL:0000540", label := "neuron" }, { slot := "biological_processes", curie := "GO:0050808", label := "synapse organization", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0048813", label := "dendrite morphogenesis", modifier := "DECREASED" }] },
  { name := "Reduced Neuronal Soma Size", target := .phenotype s_reducedNeuronalSomaSize, curie := s_reducedNeuronalSomaSize.curie,
    grounding := .relatedTerm, annotations := [{ slot := "cell_types", curie := "CL:0000540", label := "neuron" }, { slot := "biological_processes", curie := "GO:0048812", label := "neuron projection morphogenesis", modifier := "DECREASED" }] },
  { name := "Altered Neuronal Calcium Signaling and Electrophysiology", target := .phenotype s_alteredNeuronalCalciumSignalingAndElectrophysiology, curie := s_alteredNeuronalCalciumSignalingAndElectrophysiology.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000540", label := "neuron" }, { slot := "biological_processes", curie := "GO:0007268", label := "chemical synaptic transmission", modifier := "DYSREGULATED" }, { slot := "biological_processes", curie := "GO:0048167", label := "regulation of synaptic plasticity", modifier := "DYSREGULATED" }] },
  { name := "Brainstem Respiratory Circuit Dysregulation", target := .phenotype s_brainstemRespiratoryCircuitDysregulation, curie := s_brainstemRespiratoryCircuitDysregulation.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000540", label := "neuron" }, { slot := "cell_types", curie := "CL:0000617", label := "GABAergic neuron" }, { slot := "locations", curie := "UBERON:0002298", label := "brainstem" }, { slot := "biological_processes", curie := "GO:0007268", label := "chemical synaptic transmission", modifier := "DYSREGULATED" }, { slot := "biological_processes", curie := "GO:0051932", label := "synaptic transmission, GABAergic", modifier := "DECREASED" }] },
  { name := "Variant-Dependent Clinical Severity", target := .phenotype s_variantDependentClinicalSeverity, curie := s_variantDependentClinicalSeverity.curie,
    grounding := .noTerm, annotations := [{ slot := "genes", curie := "hgnc:6990", label := "MECP2" }] }
]

def links : List UnsignedLink := [
  { id := "mecp2PathogenicVariants__lossOfMeCP2EpigeneticRegulation", agent := s_mecp2PathogenicVariants, target := .phenotype s_lossOfMeCP2EpigeneticRegulation, targetKind := .step },
  { id := "mecp2PathogenicVariants__variantDependentClinicalSeverity", agent := s_mecp2PathogenicVariants, target := .phenotype s_variantDependentClinicalSeverity, targetKind := .step },
  { id := "lossOfMeCP2EpigeneticRegulation__dysregulatedNeuronalGeneExpression", agent := s_lossOfMeCP2EpigeneticRegulation, target := .phenotype s_dysregulatedNeuronalGeneExpression, targetKind := .step },
  { id := "lossOfMeCP2EpigeneticRegulation__nonCellAutonomousGlialInjuryOfNeurons", agent := s_lossOfMeCP2EpigeneticRegulation, target := .phenotype s_nonCellAutonomousGlialInjuryOfNeurons, targetKind := .step },
  { id := "dysregulatedNeuronalGeneExpression__reducedSynapseAndDendriticSpineDensity", agent := s_dysregulatedNeuronalGeneExpression, target := .phenotype s_reducedSynapseAndDendriticSpineDensity, targetKind := .step },
  { id := "dysregulatedNeuronalGeneExpression__reducedNeuronalSomaSize", agent := s_dysregulatedNeuronalGeneExpression, target := .phenotype s_reducedNeuronalSomaSize, targetKind := .step },
  { id := "dysregulatedNeuronalGeneExpression__corticalExcitationInhibitionImbalance", agent := s_dysregulatedNeuronalGeneExpression, target := .phenotype s_corticalExcitationInhibitionImbalance, targetKind := .step },
  { id := "nonCellAutonomousGlialInjuryOfNeurons__reducedSynapseAndDendriticSpineDensity", agent := s_nonCellAutonomousGlialInjuryOfNeurons, target := .phenotype s_reducedSynapseAndDendriticSpineDensity, targetKind := .step },
  { id := "corticalExcitationInhibitionImbalance__seizures", agent := s_corticalExcitationInhibitionImbalance, target := .phenotype p_seizures, targetKind := .symptom },
  { id := "corticalExcitationInhibitionImbalance__gaitAbnormalities", agent := s_corticalExcitationInhibitionImbalance, target := .phenotype p_gaitAbnormalities, targetKind := .symptom },
  { id := "reducedSynapseAndDendriticSpineDensity__alteredNeuronalCalciumSignalingAndElectrophysiology", agent := s_reducedSynapseAndDendriticSpineDensity, target := .phenotype s_alteredNeuronalCalciumSignalingAndElectrophysiology, targetKind := .step },
  { id := "reducedSynapseAndDendriticSpineDensity__developmentalRegression", agent := s_reducedSynapseAndDendriticSpineDensity, target := .phenotype p_developmentalRegression, targetKind := .symptom },
  { id := "reducedSynapseAndDendriticSpineDensity__globalDevelopmentalDelay", agent := s_reducedSynapseAndDendriticSpineDensity, target := .phenotype p_globalDevelopmentalDelay, targetKind := .symptom },
  { id := "reducedSynapseAndDendriticSpineDensity__intellectualDisability", agent := s_reducedSynapseAndDendriticSpineDensity, target := .phenotype p_intellectualDisability, targetKind := .symptom },
  { id := "reducedSynapseAndDendriticSpineDensity__autisticBehavior", agent := s_reducedSynapseAndDendriticSpineDensity, target := .phenotype p_autisticBehavior, targetKind := .symptom },
  { id := "reducedNeuronalSomaSize__secondaryMicrocephaly", agent := s_reducedNeuronalSomaSize, target := .phenotype p_secondaryMicrocephaly, targetKind := .symptom },
  { id := "alteredNeuronalCalciumSignalingAndElectrophysiology__seizures", agent := s_alteredNeuronalCalciumSignalingAndElectrophysiology, target := .phenotype p_seizures, targetKind := .symptom },
  { id := "alteredNeuronalCalciumSignalingAndElectrophysiology__gaitAbnormalities", agent := s_alteredNeuronalCalciumSignalingAndElectrophysiology, target := .phenotype p_gaitAbnormalities, targetKind := .symptom },
  { id := "alteredNeuronalCalciumSignalingAndElectrophysiology__stereotypicalHandMovements", agent := s_alteredNeuronalCalciumSignalingAndElectrophysiology, target := .phenotype p_stereotypicalHandMovements, targetKind := .symptom },
  { id := "alteredNeuronalCalciumSignalingAndElectrophysiology__developmentalRegression", agent := s_alteredNeuronalCalciumSignalingAndElectrophysiology, target := .phenotype p_developmentalRegression, targetKind := .symptom },
  { id := "alteredNeuronalCalciumSignalingAndElectrophysiology__lossOfSpokenLanguage", agent := s_alteredNeuronalCalciumSignalingAndElectrophysiology, target := .phenotype p_lossOfSpokenLanguage, targetKind := .symptom },
  { id := "alteredNeuronalCalciumSignalingAndElectrophysiology__bruxism", agent := s_alteredNeuronalCalciumSignalingAndElectrophysiology, target := .phenotype p_bruxism, targetKind := .symptom },
  { id := "alteredNeuronalCalciumSignalingAndElectrophysiology__sleepDisturbance", agent := s_alteredNeuronalCalciumSignalingAndElectrophysiology, target := .phenotype p_sleepDisturbance, targetKind := .symptom },
  { id := "alteredNeuronalCalciumSignalingAndElectrophysiology__constipation", agent := s_alteredNeuronalCalciumSignalingAndElectrophysiology, target := .phenotype p_constipation, targetKind := .symptom },
  { id := "alteredNeuronalCalciumSignalingAndElectrophysiology__brainstemRespiratoryCircuitDysregulation", agent := s_alteredNeuronalCalciumSignalingAndElectrophysiology, target := .phenotype s_brainstemRespiratoryCircuitDysregulation, targetKind := .step },
  { id := "brainstemRespiratoryCircuitDysregulation__breathingAbnormalities", agent := s_brainstemRespiratoryCircuitDysregulation, target := .phenotype p_breathingAbnormalities, targetKind := .symptom },
  { id := "variantDependentClinicalSeverity__gaitAbnormalities", agent := s_variantDependentClinicalSeverity, target := .phenotype p_gaitAbnormalities, targetKind := .symptom },
  { id := "variantDependentClinicalSeverity__developmentalRegression", agent := s_variantDependentClinicalSeverity, target := .phenotype p_developmentalRegression, targetKind := .symptom },
  { id := "variantDependentClinicalSeverity__scoliosis", agent := s_variantDependentClinicalSeverity, target := .phenotype p_scoliosis, targetKind := .symptom }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0010726", "Rett syndrome"⟩
  source := "DisMech Rett_Syndrome.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_globalDevelopmentalDelay, p_developmentalRegression, p_stereotypicalHandMovements, p_lossOfSpokenLanguage, p_gaitAbnormalities, p_secondaryMicrocephaly, p_seizures, p_breathingAbnormalities, p_scoliosis, p_intellectualDisability, p_autisticBehavior, p_bruxism, p_sleepDisturbance, p_constipation]
  genes := [g_mecp2, g_gabbr2]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.stepsWith .relatedTerm,
    skeleton.sharedIds, skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==
  (10, 0, 1, 5, 2, 2, 0, 14, 0, 2)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (29, 10, 19, 0, 0, 0, 29)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.RettSyndrome
