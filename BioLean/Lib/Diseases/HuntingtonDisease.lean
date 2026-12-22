import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `Huntington_Disease.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.HuntingtonDisease
open BioLean.Disease

/-! ## Steps -/

def s_httCAGRepeatExpansion : Entity .phenotype := ⟨"BIOLEAN:huntington_disease.htt_cag_repeat_expansion", "HTT CAG Repeat Expansion"⟩
def s_uninterruptedCAGTractLengthAndLossOfCAAInterruption : Entity .process := ⟨"GO:0035753", "maintenance of DNA trinucleotide repeats"⟩
def s_somaticCAGRepeatExpansion : Entity .phenotype := ⟨"BIOLEAN:huntington_disease.somatic_cag_repeat_expansion", "Somatic CAG Repeat Expansion"⟩
def s_paternalGermlineCAGRepeatInstabilityAndAnticipation : Entity .phenotype := ⟨"BIOLEAN:huntington_disease.paternal_germline_cag_repeat_instability_and_anticipation", "Paternal Germline CAG Repeat Instability and Anticipation"⟩
def s_juvenileRangeCAGExpansion : Entity .phenotype := ⟨"BIOLEAN:huntington_disease.juvenile_range_cag_expansion", "Juvenile-Range CAG Expansion"⟩
def s_juvenileOnsetBrainMorphometricDivergence : Entity .phenotype := ⟨"BIOLEAN:huntington_disease.juvenile_onset_brain_morphometric_divergence", "Juvenile-Onset Brain Morphometric Divergence"⟩
def s_highlyExpandedPediatricHDCerebralHypometabolicState : Entity .process := (⟨"GO:1904659", "D-glucose transmembrane transport"⟩ : Entity .process).inCtx { anatomy := some (⟨"UBERON:0001870", "frontal cortex"⟩ : Entity .anatomy) }
def s_mutantHuntingtinProteinAggregation : Entity .process := ⟨"GO:0070841", "inclusion body assembly"⟩
def s_mediumSpinyNeuronDegeneration : Entity .phenotype := ⟨"BIOLEAN:huntington_disease.medium_spiny_neuron_degeneration", "Medium Spiny Neuron Degeneration"⟩
def s_neuroinflammation : Entity .phenotype := ⟨"BIOLEAN:huntington_disease.neuroinflammation", "Neuroinflammation"⟩
def s_neuronalInnateImmuneActivationByReleasedMitochondrialRNA : Entity .process := (⟨"GO:0002218", "activation of innate immune response"⟩ : Entity .process).inCtx { anatomy := some (⟨"UBERON:0002435", "striatum"⟩ : Entity .anatomy), cellType := some (⟨"CL:1001474", "medium spiny neuron"⟩ : Entity .cellType) }
def s_expandedCAGRepeatRNAToxicity : Entity .phenotype := ⟨"BIOLEAN:huntington_disease.expanded_cag_repeat_rna_toxicity", "Expanded CAG Repeat RNA Toxicity"⟩
def s_extrasynapticGluN2BNMDAReceptorRedistribution : Entity .phenotype := ⟨"BIOLEAN:huntington_disease.extrasynaptic_glun2b_nmda_receptor_redistribution", "Extrasynaptic GluN2B-NMDA Receptor Redistribution"⟩
def s_excitotoxicity : Entity .phenotype := ⟨"BIOLEAN:huntington_disease.excitotoxicity", "Excitotoxicity"⟩
def s_mitochondrialDysfunction : Entity .phenotype := ⟨"BIOLEAN:huntington_disease.mitochondrial_dysfunction", "Mitochondrial Dysfunction"⟩
def s_sphingolipidDysregulation : Entity .phenotype := ⟨"BIOLEAN:huntington_disease.sphingolipid_dysregulation", "Sphingolipid Dysregulation"⟩
def s_d2ReceptorMediumSpinyNeuronSelectiveVulnerability : Entity .phenotype := ⟨"BIOLEAN:huntington_disease.d2_receptor_medium_spiny_neuron_selective_vulnerability", "D2 Receptor Medium Spiny Neuron Selective Vulnerability"⟩
def s_transcriptionalDysregulation : Entity .phenotype := ⟨"BIOLEAN:huntington_disease.transcriptional_dysregulation", "Transcriptional Dysregulation"⟩
def s_mhttSuppressionOfNonHomologousEndJoining : Entity .process := (⟨"GO:0006303", "double-strand break repair via nonhomologous end joining"⟩ : Entity .process).inCtx { anatomy := some (⟨"UBERON:0002435", "striatum"⟩ : Entity .anatomy), cellType := some (⟨"CL:1001474", "medium spiny neuron"⟩ : Entity .cellType) }
def s_oxidativeSingleStrandToDoubleStrandBreakConversion : Entity .phenotype := ⟨"BIOLEAN:huntington_disease.oxidative_single_strand_to_double_strand_break_conversion", "Oxidative Single-Strand to Double-Strand Break Conversion"⟩
def s_genomeWideDoubleStrandBreakAccumulation : Entity .process := (⟨"GO:0006302", "double-strand break repair"⟩ : Entity .process).inCtx { anatomy := some (⟨"UBERON:0002435", "striatum"⟩ : Entity .anatomy), cellType := some (⟨"CL:1001474", "medium spiny neuron"⟩ : Entity .cellType) }

/-! ## Symptoms and other link targets -/

def p_chorea : Entity .phenotype := ⟨"HP:0002072", "Chorea"⟩
def p_cognitiveDecline : Entity .phenotype := ⟨"HP:0001268", "Mental deterioration"⟩
def p_depression : Entity .phenotype := ⟨"HP:0000716", "Depression"⟩
def p_anxiety : Entity .phenotype := ⟨"HP:0000739", "Anxiety"⟩
def p_agitation : Entity .phenotype := ⟨"HP:0000713", "Agitation"⟩
def p_aggressiveBehavior : Entity .phenotype := ⟨"HP:0000718", "Aggressive behavior"⟩
def p_compulsiveBehaviors : Entity .phenotype := ⟨"HP:0000722", "Compulsive behaviors"⟩
def p_disinhibition : Entity .phenotype := ⟨"HP:0000734", "Disinhibition"⟩
def p_irritability : Entity .phenotype := ⟨"HP:0000737", "Irritability"⟩
def p_hallucinations : Entity .phenotype := ⟨"HP:0000738", "Hallucinations"⟩
def p_apathy : Entity .phenotype := ⟨"HP:0000741", "Apathy"⟩
def p_delusion : Entity .phenotype := ⟨"HP:0000746", "Delusion"⟩
def p_hostility : Entity .phenotype := ⟨"HP:0031473", "Anger"⟩
def p_abnormalLibido : Entity .phenotype := ⟨"HP:0031845", "Abnormal libido"⟩
def p_memoryImpairment : Entity .phenotype := ⟨"HP:0002354", "Memory impairment"⟩
def p_bradyphrenia : Entity .phenotype := ⟨"HP:0031843", "Abnormally slow thought process"⟩
def p_gaitDisturbance : Entity .phenotype := ⟨"HP:0001288", "Gait disturbance"⟩
def p_gaitImbalance : Entity .phenotype := ⟨"HP:0002141", "Gait imbalance"⟩
def p_clumsiness : Entity .phenotype := ⟨"HP:0002312", "Clumsiness"⟩
def p_poorFineMotorCoordination : Entity .phenotype := ⟨"HP:0007010", "Poor fine motor coordination"⟩
def p_abnormalityOfEyeMovement : Entity .phenotype := ⟨"HP:0000496", "Abnormality of eye movement"⟩
def p_staringGaze : Entity .phenotype := ⟨"HP:0025401", "Staring gaze"⟩
def p_bradykinesia : Entity .phenotype := ⟨"HP:0002067", "Bradykinesia"⟩
def p_hypokinesia : Entity .phenotype := ⟨"HP:0002375", "Hypokinesia"⟩
def p_hyperreflexia : Entity .phenotype := ⟨"HP:0001347", "Hyperreflexia"⟩
def p_dystonia : Entity .phenotype := ⟨"HP:0001332", "Dystonia"⟩
def p_myoclonus : Entity .phenotype := ⟨"HP:0001336", "Myoclonus"⟩
def p_involuntaryMovements : Entity .phenotype := ⟨"HP:0004305", "Involuntary movements"⟩
def p_weightLoss : Entity .phenotype := ⟨"HP:0001824", "Weight loss"⟩
def p_generalizedMuscleWeakness : Entity .phenotype := ⟨"HP:0003324", "Generalized muscle weakness"⟩
def p_abnormalityOfTheSenseOfSmell : Entity .phenotype := ⟨"HP:0004408", "Abnormality of the sense of smell"⟩
def p_speechArticulationDifficulties : Entity .phenotype := ⟨"HP:0009088", "Speech articulation difficulties"⟩
def p_oralPharyngealDysphagia : Entity .phenotype := ⟨"HP:0200136", "Oral-pharyngeal dysphagia"⟩
def p_seizures : Entity .phenotype := ⟨"HP:0001250", "Seizure"⟩
def p_developmentalRegressionAndDelay : Entity .phenotype := ⟨"HP:0002376", "Developmental regression"⟩
def p_juvenileOnsetParkinsonism : Entity .phenotype := ⟨"HP:0001300", "Parkinsonism"⟩
def p_decliningSchoolPerformance : Entity .phenotype := ⟨"HP:0100543", "Cognitive impairment"⟩
def p_behaviouralDisturbanceMimickingNeurodevelopmentalDisorder : Entity .phenotype := ⟨"HP:0000708", "Atypical behavior"⟩
def p_ataxia : Entity .phenotype := ⟨"HP:0001251", "Ataxia"⟩
def p_spasticity : Entity .phenotype := ⟨"HP:0001257", "Spasticity"⟩
def p_constipation : Entity .phenotype := ⟨"HP:0002019", "Constipation"⟩
def p_acuteRespiratorySymptoms : Entity .phenotype := ⟨"HP:0002795", "Abnormal respiratory system physiology"⟩
def p_sleepDisturbances : Entity .phenotype := ⟨"HP:0002360", "Sleep disturbance"⟩

/-! ## Genes -/

def g_htt : Entity .gene := ⟨"HGNC:4851", "HTT"⟩
def g_msh3 : Entity .gene := ⟨"HGNC:7326", "MSH3"⟩
def g_fan1 : Entity .gene := ⟨"HGNC:29170", "FAN1"⟩
def g_slc2a3 : Entity .gene := ⟨"HGNC:11007", "SLC2A3"⟩
def g_mlh1 : Entity .gene := ⟨"HGNC:7127", "MLH1"⟩
def g_pms1 : Entity .gene := ⟨"HGNC:9121", "PMS1"⟩
def g_pms2 : Entity .gene := ⟨"HGNC:9122", "PMS2"⟩
def g_lig1 : Entity .gene := ⟨"HGNC:6598", "LIG1"⟩
def g_ppargc1a : Entity .gene := ⟨"HGNC:9237", "PPARGC1A"⟩
def g_slc1a2 : Entity .gene := ⟨"HGNC:10940", "SLC1A2"⟩
def g_bdnf : Entity .gene := ⟨"HGNC:1033", "BDNF"⟩
def g_ntrk2 : Entity .gene := ⟨"HGNC:8032", "NTRK2"⟩
def g_drd1 : Entity .gene := ⟨"HGNC:3020", "DRD1"⟩
def g_drd2 : Entity .gene := ⟨"HGNC:3023", "DRD2"⟩
def g_sqstm1 : Entity .gene := ⟨"HGNC:11280", "SQSTM1"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "HTT CAG Repeat Expansion", target := .phenotype s_httCAGRepeatExpansion, curie := s_httCAGRepeatExpansion.curie,
    grounding := .noTerm, annotations := [{ slot := "genes", curie := "hgnc:4851", label := "HTT" }] },
  { name := "Uninterrupted CAG Tract Length and Loss of CAA Interruption", target := .process s_uninterruptedCAGTractLengthAndLossOfCAAInterruption, curie := s_uninterruptedCAGTractLengthAndLossOfCAAInterruption.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0035753", label := "maintenance of DNA trinucleotide repeats", modifier := "DECREASED" }] },
  { name := "Somatic CAG Repeat Expansion", target := .phenotype s_somaticCAGRepeatExpansion, curie := s_somaticCAGRepeatExpansion.curie,
    grounding := .relatedTerm, annotations := [{ slot := "cell_types", curie := "CL:1001474", label := "medium spiny neuron" }, { slot := "locations", curie := "UBERON:0002435", label := "striatum" }, { slot := "biological_processes", curie := "GO:0006298", label := "mismatch repair" }] },
  { name := "Paternal Germline CAG Repeat Instability and Anticipation", target := .phenotype s_paternalGermlineCAGRepeatInstabilityAndAnticipation, curie := s_paternalGermlineCAGRepeatInstabilityAndAnticipation.curie,
    grounding := .severalTerms, annotations := [{ slot := "biological_processes", curie := "GO:0035753", label := "maintenance of DNA trinucleotide repeats", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0007140", label := "male meiotic nuclear division" }] },
  { name := "Juvenile-Range CAG Expansion", target := .phenotype s_juvenileRangeCAGExpansion, curie := s_juvenileRangeCAGExpansion.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Juvenile-Onset Brain Morphometric Divergence", target := .phenotype s_juvenileOnsetBrainMorphometricDivergence, curie := s_juvenileOnsetBrainMorphometricDivergence.curie,
    grounding := .noTerm, annotations := [{ slot := "locations", curie := "UBERON:0002435", label := "striatum" }, { slot := "locations", curie := "UBERON:0002037", label := "cerebellum" }] },
  { name := "Highly Expanded Pediatric HD Cerebral Hypometabolic State", target := .process s_highlyExpandedPediatricHDCerebralHypometabolicState, curie := s_highlyExpandedPediatricHDCerebralHypometabolicState.curie,
    grounding := .term, annotations := [{ slot := "locations", curie := "UBERON:0001870", label := "frontal cortex" }, { slot := "biological_processes", curie := "GO:1904659", label := "D-glucose transmembrane transport", modifier := "DECREASED" }] },
  { name := "Mutant Huntingtin Protein Aggregation", target := .process s_mutantHuntingtinProteinAggregation, curie := s_mutantHuntingtinProteinAggregation.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0070841", label := "inclusion body assembly" }] },
  { name := "Medium Spiny Neuron Degeneration", target := .phenotype s_mediumSpinyNeuronDegeneration, curie := s_mediumSpinyNeuronDegeneration.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:1001474", label := "medium spiny neuron" }, { slot := "biological_processes", curie := "GO:0006915", label := "apoptotic process" }, { slot := "biological_processes", curie := "GO:0007215", label := "glutamate receptor signaling pathway" }, { slot := "biological_processes", curie := "GO:0031547", label := "brain-derived neurotrophic factor receptor signaling pathway", modifier := "DECREASED" }] },
  { name := "Neuroinflammation", target := .phenotype s_neuroinflammation, curie := s_neuroinflammation.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000129", label := "microglial cell" }, { slot := "cell_types", curie := "CL:0000127", label := "astrocyte" }, { slot := "biological_processes", curie := "GO:0150076", label := "neuroinflammatory response" }, { slot := "biological_processes", curie := "GO:0001774", label := "microglial cell activation", modifier := "INCREASED" }] },
  { name := "Neuronal Innate Immune Activation by Released Mitochondrial RNA", target := .process s_neuronalInnateImmuneActivationByReleasedMitochondrialRNA, curie := s_neuronalInnateImmuneActivationByReleasedMitochondrialRNA.curie,
    grounding := .term, annotations := [{ slot := "locations", curie := "UBERON:0002435", label := "striatum" }, { slot := "cell_types", curie := "CL:1001474", label := "medium spiny neuron" }, { slot := "biological_processes", curie := "GO:0002218", label := "activation of innate immune response", modifier := "INCREASED" }] },
  { name := "Expanded CAG Repeat RNA Toxicity", target := .phenotype s_expandedCAGRepeatRNAToxicity, curie := s_expandedCAGRepeatRNAToxicity.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:1001474", label := "medium spiny neuron" }, { slot := "biological_processes", curie := "GO:0008380", label := "RNA splicing" }, { slot := "biological_processes", curie := "GO:0035196", label := "miRNA processing" }] },
  { name := "Extrasynaptic GluN2B-NMDA Receptor Redistribution", target := .phenotype s_extrasynapticGluN2BNMDAReceptorRedistribution, curie := s_extrasynapticGluN2BNMDAReceptorRedistribution.curie,
    grounding := .severalTerms, annotations := [{ slot := "locations", curie := "UBERON:0002435", label := "striatum" }, { slot := "cell_types", curie := "CL:1001474", label := "medium spiny neuron" }, { slot := "biological_processes", curie := "GO:0007215", label := "glutamate receptor signaling pathway" }, { slot := "biological_processes", curie := "GO:0006816", label := "calcium ion transport" }] },
  { name := "Excitotoxicity", target := .phenotype s_excitotoxicity, curie := s_excitotoxicity.curie,
    grounding := .severalTerms, annotations := [{ slot := "locations", curie := "UBERON:0002435", label := "striatum" }, { slot := "cell_types", curie := "CL:1001474", label := "medium spiny neuron" }, { slot := "cell_types", curie := "CL:0000127", label := "astrocyte" }, { slot := "biological_processes", curie := "GO:0007268", label := "chemical synaptic transmission" }, { slot := "biological_processes", curie := "GO:0060079", label := "excitatory postsynaptic potential" }, { slot := "biological_processes", curie := "GO:0006979", label := "response to oxidative stress" }] },
  { name := "Mitochondrial Dysfunction", target := .phenotype s_mitochondrialDysfunction, curie := s_mitochondrialDysfunction.curie,
    grounding := .severalTerms, annotations := [{ slot := "locations", curie := "UBERON:0002435", label := "striatum" }, { slot := "locations", curie := "UBERON:0000956", label := "cerebral cortex" }, { slot := "cell_types", curie := "CL:1001474", label := "medium spiny neuron" }, { slot := "cell_types", curie := "CL:0000127", label := "astrocyte" }, { slot := "biological_processes", curie := "GO:0006119", label := "oxidative phosphorylation" }, { slot := "biological_processes", curie := "GO:0007005", label := "mitochondrion organization" }, { slot := "biological_processes", curie := "GO:0006979", label := "response to oxidative stress" }] },
  { name := "Sphingolipid Dysregulation", target := .phenotype s_sphingolipidDysregulation, curie := s_sphingolipidDysregulation.curie,
    grounding := .severalTerms, annotations := [{ slot := "locations", curie := "UBERON:0001873", label := "caudate nucleus" }, { slot := "locations", curie := "UBERON:0002435", label := "striatum" }, { slot := "cell_types", curie := "CL:1001474", label := "medium spiny neuron" }, { slot := "biological_processes", curie := "GO:0006665", label := "sphingolipid metabolic process", modifier := "DYSREGULATED" }, { slot := "biological_processes", curie := "GO:0001574", label := "ganglioside biosynthetic process", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0006684", label := "sphingomyelin metabolic process", modifier := "DYSREGULATED" }] },
  { name := "D2 Receptor Medium Spiny Neuron Selective Vulnerability", target := .phenotype s_d2ReceptorMediumSpinyNeuronSelectiveVulnerability, curie := s_d2ReceptorMediumSpinyNeuronSelectiveVulnerability.curie,
    grounding := .severalTerms, annotations := [{ slot := "locations", curie := "UBERON:0002435", label := "striatum" }, { slot := "cell_types", curie := "CL:1001474", label := "medium spiny neuron" }, { slot := "biological_processes", curie := "GO:0070841", label := "inclusion body assembly" }, { slot := "biological_processes", curie := "GO:0007268", label := "chemical synaptic transmission" }] },
  { name := "Transcriptional Dysregulation", target := .phenotype s_transcriptionalDysregulation, curie := s_transcriptionalDysregulation.curie,
    grounding := .severalTerms, annotations := [{ slot := "locations", curie := "UBERON:0002435", label := "striatum" }, { slot := "locations", curie := "UBERON:0000956", label := "cerebral cortex" }, { slot := "cell_types", curie := "CL:1001474", label := "medium spiny neuron" }, { slot := "biological_processes", curie := "GO:0006357", label := "regulation of transcription by RNA polymerase II" }, { slot := "biological_processes", curie := "GO:0006338", label := "chromatin remodeling" }] },
  { name := "mHTT Suppression of Non-Homologous End Joining", target := .process s_mhttSuppressionOfNonHomologousEndJoining, curie := s_mhttSuppressionOfNonHomologousEndJoining.curie,
    grounding := .term, annotations := [{ slot := "locations", curie := "UBERON:0002435", label := "striatum" }, { slot := "cell_types", curie := "CL:1001474", label := "medium spiny neuron" }, { slot := "biological_processes", curie := "GO:0006303", label := "double-strand break repair via nonhomologous end joining", modifier := "DECREASED" }] },
  { name := "Oxidative Single-Strand to Double-Strand Break Conversion", target := .phenotype s_oxidativeSingleStrandToDoubleStrandBreakConversion, curie := s_oxidativeSingleStrandToDoubleStrandBreakConversion.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:1001474", label := "medium spiny neuron" }, { slot := "biological_processes", curie := "GO:0006284", label := "base-excision repair" }, { slot := "biological_processes", curie := "GO:0006979", label := "response to oxidative stress", modifier := "INCREASED" }] },
  { name := "Genome-Wide Double Strand Break Accumulation", target := .process s_genomeWideDoubleStrandBreakAccumulation, curie := s_genomeWideDoubleStrandBreakAccumulation.curie,
    grounding := .term, annotations := [{ slot := "locations", curie := "UBERON:0002435", label := "striatum" }, { slot := "cell_types", curie := "CL:1001474", label := "medium spiny neuron" }, { slot := "biological_processes", curie := "GO:0006302", label := "double-strand break repair", modifier := "DECREASED" }] }
]

def links : List UnsignedLink := [
  { id := "httCAGRepeatExpansion__mutantHuntingtinProteinAggregation", agent := s_httCAGRepeatExpansion, target := .process s_mutantHuntingtinProteinAggregation, targetKind := .step },
  { id := "httCAGRepeatExpansion__somaticCAGRepeatExpansion", agent := s_httCAGRepeatExpansion, target := .phenotype s_somaticCAGRepeatExpansion, targetKind := .step },
  { id := "httCAGRepeatExpansion__mhttSuppressionOfNonHomologousEndJoining", agent := s_httCAGRepeatExpansion, target := .process s_mhttSuppressionOfNonHomologousEndJoining, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 42091595, polarity := .supports, snippet := "The disease-length CAG tract leads to early inhibition of DSBR and accumulating DSBs over time ultimately kill neurons." }] },
  { id := "httCAGRepeatExpansion__uninterruptedCAGTractLengthAndLossOfCAAInterruption", agent := s_httCAGRepeatExpansion, target := .process s_uninterruptedCAGTractLengthAndLossOfCAAInterruption, targetKind := .step, linkType := "DIRECT" },
  { id := "httCAGRepeatExpansion__sphingolipidDysregulation", agent := s_httCAGRepeatExpansion, target := .phenotype s_sphingolipidDysregulation, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 20237277, polarity := .supports, snippet := "We have discovered that synthesis of the ganglioside GM1 is reduced in fibroblasts from HD patients and in cell and animal models of HD, and that decreased GM1 levels contribute to heighten HD cell susceptibility to apoptosis." }] },
  { id := "uninterruptedCAGTractLengthAndLossOfCAAInterruption__somaticCAGRepeatExpansion", agent := s_uninterruptedCAGTractLengthAndLossOfCAAInterruption, target := .phenotype s_somaticCAGRepeatExpansion, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 31104771, polarity := .supports, snippet := "the number of uninterrupted CAG repeats, which is lengthened by the LOI, is the most significant contributor to AOO of HD and is more significant than polyglutamine length" }] },
  { id := "somaticCAGRepeatExpansion__mediumSpinyNeuronDegeneration", agent := s_somaticCAGRepeatExpansion, target := .phenotype s_mediumSpinyNeuronDegeneration, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 39824182, polarity := .supports, snippet := "SPNs with 150-500+ CAGs lost positive and then negative features of neuronal identity, de-repressed senescence/apoptosis genes, and were lost" }] },
  { id := "paternalGermlineCAGRepeatInstabilityAndAnticipation__juvenileRangeCAGExpansion", agent := s_paternalGermlineCAGRepeatInstabilityAndAnticipation, target := .phenotype s_juvenileRangeCAGExpansion, targetKind := .step, linkType := "DIRECT" },
  { id := "juvenileRangeCAGExpansion__mutantHuntingtinProteinAggregation", agent := s_juvenileRangeCAGExpansion, target := .process s_mutantHuntingtinProteinAggregation, targetKind := .step, linkType := "DIRECT" },
  { id := "juvenileRangeCAGExpansion__juvenileOnsetBrainMorphometricDivergence", agent := s_juvenileRangeCAGExpansion, target := .phenotype s_juvenileOnsetBrainMorphometricDivergence, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES" },
  { id := "juvenileRangeCAGExpansion__somaticCAGRepeatExpansion", agent := s_juvenileRangeCAGExpansion, target := .phenotype s_somaticCAGRepeatExpansion, targetKind := .step, linkType := "DIRECT" },
  { id := "juvenileRangeCAGExpansion__highlyExpandedPediatricHDCerebralHypometabolicState", agent := s_juvenileRangeCAGExpansion, target := .process s_highlyExpandedPediatricHDCerebralHypometabolicState, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 37898095, polarity := .supports, snippet := "Expression JOHD levels were consistently different to those of HE-PHD but similar to those of AOHD." }] },
  { id := "juvenileOnsetBrainMorphometricDivergence__mediumSpinyNeuronDegeneration", agent := s_juvenileOnsetBrainMorphometricDivergence, target := .phenotype s_mediumSpinyNeuronDegeneration, targetKind := .step, linkType := "DIRECT" },
  { id := "highlyExpandedPediatricHDCerebralHypometabolicState__developmentalRegressionAndDelay", agent := s_highlyExpandedPediatricHDCerebralHypometabolicState, target := .phenotype p_developmentalRegressionAndDelay, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 37898095, polarity := .supports, snippet := "Since genetic GLUT-1 deficiency syndrome shows a symptom spectrum similar to HE-PHD, we investigated the potential role of the two main glucose transporters, GLUT-1 and GLUT-3, in HE-PHD." }] },
  { id := "highlyExpandedPediatricHDCerebralHypometabolicState__seizures", agent := s_highlyExpandedPediatricHDCerebralHypometabolicState, target := .phenotype p_seizures, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 37898095, polarity := .supports, snippet := "Paediatric Huntington disease with highly expanded mutations (HE-PHD; >80 CAG repeats) presents atypically, compared to adult-onset Huntington disease (AOHD), with neurodevelopmental delay, epilepsy, abnormal brain glucose metabolism, early striatal damage, and reduced lifespan." }] },
  { id := "mutantHuntingtinProteinAggregation__mediumSpinyNeuronDegeneration", agent := s_mutantHuntingtinProteinAggregation, target := .phenotype s_mediumSpinyNeuronDegeneration, targetKind := .step },
  { id := "mutantHuntingtinProteinAggregation__transcriptionalDysregulation", agent := s_mutantHuntingtinProteinAggregation, target := .phenotype s_transcriptionalDysregulation, targetKind := .step },
  { id := "mutantHuntingtinProteinAggregation__excitotoxicity", agent := s_mutantHuntingtinProteinAggregation, target := .phenotype s_excitotoxicity, targetKind := .step },
  { id := "mutantHuntingtinProteinAggregation__extrasynapticGluN2BNMDAReceptorRedistribution", agent := s_mutantHuntingtinProteinAggregation, target := .phenotype s_extrasynapticGluN2BNMDAReceptorRedistribution, targetKind := .step, linkType := "DIRECT" },
  { id := "mutantHuntingtinProteinAggregation__mitochondrialDysfunction", agent := s_mutantHuntingtinProteinAggregation, target := .phenotype s_mitochondrialDysfunction, targetKind := .step },
  { id := "mediumSpinyNeuronDegeneration__chorea", agent := s_mediumSpinyNeuronDegeneration, target := .phenotype p_chorea, targetKind := .symptom },
  { id := "mediumSpinyNeuronDegeneration__cognitiveDecline", agent := s_mediumSpinyNeuronDegeneration, target := .phenotype p_cognitiveDecline, targetKind := .symptom },
  { id := "mediumSpinyNeuronDegeneration__memoryImpairment", agent := s_mediumSpinyNeuronDegeneration, target := .phenotype p_memoryImpairment, targetKind := .symptom },
  { id := "mediumSpinyNeuronDegeneration__bradyphrenia", agent := s_mediumSpinyNeuronDegeneration, target := .phenotype p_bradyphrenia, targetKind := .symptom },
  { id := "mediumSpinyNeuronDegeneration__gaitDisturbance", agent := s_mediumSpinyNeuronDegeneration, target := .phenotype p_gaitDisturbance, targetKind := .symptom },
  { id := "mediumSpinyNeuronDegeneration__gaitImbalance", agent := s_mediumSpinyNeuronDegeneration, target := .phenotype p_gaitImbalance, targetKind := .symptom },
  { id := "mediumSpinyNeuronDegeneration__clumsiness", agent := s_mediumSpinyNeuronDegeneration, target := .phenotype p_clumsiness, targetKind := .symptom },
  { id := "mediumSpinyNeuronDegeneration__poorFineMotorCoordination", agent := s_mediumSpinyNeuronDegeneration, target := .phenotype p_poorFineMotorCoordination, targetKind := .symptom },
  { id := "mediumSpinyNeuronDegeneration__abnormalityOfEyeMovement", agent := s_mediumSpinyNeuronDegeneration, target := .phenotype p_abnormalityOfEyeMovement, targetKind := .symptom },
  { id := "mediumSpinyNeuronDegeneration__staringGaze", agent := s_mediumSpinyNeuronDegeneration, target := .phenotype p_staringGaze, targetKind := .symptom },
  { id := "mediumSpinyNeuronDegeneration__bradykinesia", agent := s_mediumSpinyNeuronDegeneration, target := .phenotype p_bradykinesia, targetKind := .symptom },
  { id := "mediumSpinyNeuronDegeneration__hypokinesia", agent := s_mediumSpinyNeuronDegeneration, target := .phenotype p_hypokinesia, targetKind := .symptom },
  { id := "mediumSpinyNeuronDegeneration__hyperreflexia", agent := s_mediumSpinyNeuronDegeneration, target := .phenotype p_hyperreflexia, targetKind := .symptom },
  { id := "mediumSpinyNeuronDegeneration__involuntaryMovements", agent := s_mediumSpinyNeuronDegeneration, target := .phenotype p_involuntaryMovements, targetKind := .symptom },
  { id := "mediumSpinyNeuronDegeneration__speechArticulationDifficulties", agent := s_mediumSpinyNeuronDegeneration, target := .phenotype p_speechArticulationDifficulties, targetKind := .symptom },
  { id := "mediumSpinyNeuronDegeneration__oralPharyngealDysphagia", agent := s_mediumSpinyNeuronDegeneration, target := .phenotype p_oralPharyngealDysphagia, targetKind := .symptom },
  { id := "neuroinflammation__mediumSpinyNeuronDegeneration", agent := s_neuroinflammation, target := .phenotype s_mediumSpinyNeuronDegeneration, targetKind := .step },
  { id := "neuroinflammation__abnormalityOfTheSenseOfSmell", agent := s_neuroinflammation, target := .phenotype p_abnormalityOfTheSenseOfSmell, targetKind := .symptom },
  { id := "neuronalInnateImmuneActivationByReleasedMitochondrialRNA__neuroinflammation", agent := s_neuronalInnateImmuneActivationByReleasedMitochondrialRNA, target := .phenotype s_neuroinflammation, targetKind := .step, linkType := "DIRECT" },
  { id := "neuronalInnateImmuneActivationByReleasedMitochondrialRNA__mediumSpinyNeuronDegeneration", agent := s_neuronalInnateImmuneActivationByReleasedMitochondrialRNA, target := .phenotype s_mediumSpinyNeuronDegeneration, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "expandedCAGRepeatRNAToxicity__transcriptionalDysregulation", agent := s_expandedCAGRepeatRNAToxicity, target := .phenotype s_transcriptionalDysregulation, targetKind := .step, linkType := "DIRECT" },
  { id := "extrasynapticGluN2BNMDAReceptorRedistribution__excitotoxicity", agent := s_extrasynapticGluN2BNMDAReceptorRedistribution, target := .phenotype s_excitotoxicity, targetKind := .step, linkType := "DIRECT" },
  { id := "excitotoxicity__mediumSpinyNeuronDegeneration", agent := s_excitotoxicity, target := .phenotype s_mediumSpinyNeuronDegeneration, targetKind := .step },
  { id := "excitotoxicity__seizures", agent := s_excitotoxicity, target := .phenotype p_seizures, targetKind := .symptom },
  { id := "mitochondrialDysfunction__mediumSpinyNeuronDegeneration", agent := s_mitochondrialDysfunction, target := .phenotype s_mediumSpinyNeuronDegeneration, targetKind := .step },
  { id := "mitochondrialDysfunction__excitotoxicity", agent := s_mitochondrialDysfunction, target := .phenotype s_excitotoxicity, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 8971131, polarity := .supports, snippet := "It is proposed that impaired energy metabolism results in deterioration of membrane function and loss of the voltage-dependent Mg2+ block of N-methyl-D-aspartate receptors, which allows persistent activation of these receptors by glutamate, even if concentrations of glutamate at the receptor are within the normal physiological range." },
      { pmid := 7582122, polarity := .supports, snippet := "Moreover, both ouabain (1-10 microM) and strophanthidin (1-10 microM) dramatically increased the membrane depolarization and the inward current produced by subcritical concentrations of glutamate, AMPA and NMDA." }] },
  { id := "mitochondrialDysfunction__oxidativeSingleStrandToDoubleStrandBreakConversion", agent := s_mitochondrialDysfunction, target := .phenotype s_oxidativeSingleStrandToDoubleStrandBreakConversion, targetKind := .step, linkType := "DIRECT" },
  { id := "mitochondrialDysfunction__weightLoss", agent := s_mitochondrialDysfunction, target := .phenotype p_weightLoss, targetKind := .symptom },
  { id := "mitochondrialDysfunction__generalizedMuscleWeakness", agent := s_mitochondrialDysfunction, target := .phenotype p_generalizedMuscleWeakness, targetKind := .symptom },
  { id := "sphingolipidDysregulation__mediumSpinyNeuronDegeneration", agent := s_sphingolipidDysregulation, target := .phenotype s_mediumSpinyNeuronDegeneration, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 20237277, polarity := .supports, snippet := "Administration of GM1 restores ganglioside levels in HD cells and promotes activation of AKT and phosphorylation of mutant Htt, leading to decreased mutant Htt toxicity and increased survival of HD cells." },
      { pmid := 28993428, polarity := .supports, snippet := "Treatment with GM1 slows down neurodegeneration, white matter atrophy and body weight loss in R6/2 mice." }] },
  { id := "d2ReceptorMediumSpinyNeuronSelectiveVulnerability__mediumSpinyNeuronDegeneration", agent := s_d2ReceptorMediumSpinyNeuronSelectiveVulnerability, target := .phenotype s_mediumSpinyNeuronDegeneration, targetKind := .step },
  { id := "d2ReceptorMediumSpinyNeuronSelectiveVulnerability__dystonia", agent := s_d2ReceptorMediumSpinyNeuronSelectiveVulnerability, target := .phenotype p_dystonia, targetKind := .symptom },
  { id := "d2ReceptorMediumSpinyNeuronSelectiveVulnerability__myoclonus", agent := s_d2ReceptorMediumSpinyNeuronSelectiveVulnerability, target := .phenotype p_myoclonus, targetKind := .symptom },
  { id := "transcriptionalDysregulation__mitochondrialDysfunction", agent := s_transcriptionalDysregulation, target := .phenotype s_mitochondrialDysfunction, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 23602910, polarity := .supports, snippet := "Studies over the past few years have implicated an impaired function of peroxisome proliferator-activated receptor (PPAR)-gamma coactivator-1alpha (PGC-1alpha), a transcriptional master coregulator of mitochondrial biogenesis, metabolism, and antioxidant defenses, in causing mitochondrial dysfunction in HD." }] },
  { id := "transcriptionalDysregulation__mediumSpinyNeuronDegeneration", agent := s_transcriptionalDysregulation, target := .phenotype s_mediumSpinyNeuronDegeneration, targetKind := .step },
  { id := "transcriptionalDysregulation__depression", agent := s_transcriptionalDysregulation, target := .phenotype p_depression, targetKind := .symptom },
  { id := "transcriptionalDysregulation__anxiety", agent := s_transcriptionalDysregulation, target := .phenotype p_anxiety, targetKind := .symptom },
  { id := "transcriptionalDysregulation__agitation", agent := s_transcriptionalDysregulation, target := .phenotype p_agitation, targetKind := .symptom },
  { id := "transcriptionalDysregulation__aggressiveBehavior", agent := s_transcriptionalDysregulation, target := .phenotype p_aggressiveBehavior, targetKind := .symptom },
  { id := "transcriptionalDysregulation__compulsiveBehaviors", agent := s_transcriptionalDysregulation, target := .phenotype p_compulsiveBehaviors, targetKind := .symptom },
  { id := "transcriptionalDysregulation__disinhibition", agent := s_transcriptionalDysregulation, target := .phenotype p_disinhibition, targetKind := .symptom },
  { id := "transcriptionalDysregulation__irritability", agent := s_transcriptionalDysregulation, target := .phenotype p_irritability, targetKind := .symptom },
  { id := "transcriptionalDysregulation__hallucinations", agent := s_transcriptionalDysregulation, target := .phenotype p_hallucinations, targetKind := .symptom },
  { id := "transcriptionalDysregulation__apathy", agent := s_transcriptionalDysregulation, target := .phenotype p_apathy, targetKind := .symptom },
  { id := "transcriptionalDysregulation__delusion", agent := s_transcriptionalDysregulation, target := .phenotype p_delusion, targetKind := .symptom },
  { id := "transcriptionalDysregulation__hostility", agent := s_transcriptionalDysregulation, target := .phenotype p_hostility, targetKind := .symptom },
  { id := "transcriptionalDysregulation__abnormalLibido", agent := s_transcriptionalDysregulation, target := .phenotype p_abnormalLibido, targetKind := .symptom },
  { id := "transcriptionalDysregulation__sleepDisturbances", agent := s_transcriptionalDysregulation, target := .phenotype p_sleepDisturbances, targetKind := .symptom },
  { id := "mhttSuppressionOfNonHomologousEndJoining__genomeWideDoubleStrandBreakAccumulation", agent := s_mhttSuppressionOfNonHomologousEndJoining, target := .process s_genomeWideDoubleStrandBreakAccumulation, targetKind := .step, linkType := "DIRECT" },
  { id := "oxidativeSingleStrandToDoubleStrandBreakConversion__genomeWideDoubleStrandBreakAccumulation", agent := s_oxidativeSingleStrandToDoubleStrandBreakConversion, target := .process s_genomeWideDoubleStrandBreakAccumulation, targetKind := .step, linkType := "DIRECT" },
  { id := "genomeWideDoubleStrandBreakAccumulation__mediumSpinyNeuronDegeneration", agent := s_genomeWideDoubleStrandBreakAccumulation, target := .phenotype s_mediumSpinyNeuronDegeneration, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 42091595, polarity := .supports, snippet := "Conversely, suppression of DSBs is sufficient to reverse neuropathology even when somatic expansion is active." }] },
  { id := "genomeWideDoubleStrandBreakAccumulation__transcriptionalDysregulation", agent := s_genomeWideDoubleStrandBreakAccumulation, target := .phenotype s_transcriptionalDysregulation, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 42091595, polarity := .supports, snippet := "DSBs and transcriptional dysfunction occur in animals that cannot somatically expand their inherited allele." }] }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0007739", "Huntington disease"⟩
  source := "DisMech Huntington_Disease.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_chorea, p_cognitiveDecline, p_depression, p_anxiety, p_agitation, p_aggressiveBehavior, p_compulsiveBehaviors, p_disinhibition, p_irritability, p_hallucinations, p_apathy, p_delusion, p_hostility, p_abnormalLibido, p_memoryImpairment, p_bradyphrenia, p_gaitDisturbance, p_gaitImbalance, p_clumsiness, p_poorFineMotorCoordination, p_abnormalityOfEyeMovement, p_staringGaze, p_bradykinesia, p_hypokinesia, p_hyperreflexia, p_dystonia, p_myoclonus, p_involuntaryMovements, p_weightLoss, p_generalizedMuscleWeakness, p_abnormalityOfTheSenseOfSmell, p_speechArticulationDifficulties, p_oralPharyngealDysphagia, p_seizures, p_developmentalRegressionAndDelay, p_juvenileOnsetParkinsonism, p_decliningSchoolPerformance, p_behaviouralDisturbanceMimickingNeurodevelopmentalDisorder, p_ataxia, p_spasticity, p_constipation, p_acuteRespiratorySymptoms, p_sleepDisturbances]
  genes := [g_htt, g_msh3, g_fan1, g_slc2a3, g_mlh1, g_pms1, g_pms2, g_lig1, g_ppargc1a, g_slc1a2, g_bdnf, g_ntrk2, g_drd1, g_drd2, g_sqstm1]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.stepsWith .relatedTerm,
    skeleton.sharedIds, skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==
  (21, 6, 3, 11, 0, 1, 0, 43, 0, 15)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (72, 35, 37, 0, 0, 14, 60)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.HuntingtonDisease
