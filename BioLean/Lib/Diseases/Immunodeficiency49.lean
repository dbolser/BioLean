import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `Immunodeficiency_49.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.Immunodeficiency49
open BioLean.Disease

/-! ## Steps -/

def s_dominantNegativeBCL11BZincFingerMissenseVariant : Entity .function := ⟨"GO:0043565", "sequence-specific DNA binding"⟩
def s_bcl11bHaploinsufficiencyOrTruncation : Entity .phenotype := ⟨"BIOLEAN:immunodeficiency_49.bcl11b_haploinsufficiency_or_truncation", "BCL11B Haploinsufficiency or Truncation"⟩
def s_reducedBCL11BNuRDInteraction : Entity .phenotype := ⟨"BIOLEAN:immunodeficiency_49.reduced_bcl11b_nurd_interaction", "Reduced BCL11B-NuRD Interaction"⟩
def s_impairedBCL11BTranscriptionalRegulation : Entity .process := ⟨"GO:0006355", "regulation of DNA-templated transcription"⟩
def s_arrestOfTLineageCommitmentAndDevelopment : Entity .process := ⟨"GO:0033077", "T cell differentiation in thymus"⟩
def s_dysregulatedHematopoieticProgenitorMigration : Entity .process := (⟨"GO:0035701", "hematopoietic stem cell migration"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0000037", "hematopoietic stem cell"⟩ : Entity .cellType) }
def s_impairedThymopoiesisWithSkewedTCellCompartment : Entity .phenotype := ⟨"BIOLEAN:immunodeficiency_49.impaired_thymopoiesis_with_skewed_t_cell_compartment", "Impaired Thymopoiesis with Skewed T-Cell Compartment"⟩
def s_lossOfType2InnateLymphoidCells : Entity .process := (⟨"GO:0030098", "lymphocyte differentiation"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0001069", "group 2 innate lymphoid cell"⟩ : Entity .cellType) }
def s_abnormalCorticalAndHippocampalNeurodevelopment : Entity .phenotype := ⟨"BIOLEAN:immunodeficiency_49.abnormal_cortical_and_hippocampal_neurodevelopment", "Abnormal Cortical and Hippocampal Neurodevelopment"⟩
def s_abnormalCranialSutureAndCraniofacialDevelopment : Entity .phenotype := ⟨"BIOLEAN:immunodeficiency_49.abnormal_cranial_suture_and_craniofacial_development", "Abnormal Cranial Suture and Craniofacial Development"⟩
def s_abnormalOdontogenesis : Entity .phenotype := ⟨"BIOLEAN:immunodeficiency_49.abnormal_odontogenesis", "Abnormal Odontogenesis"⟩
def s_abnormalEpidermalDevelopment : Entity .phenotype := ⟨"BIOLEAN:immunodeficiency_49.abnormal_epidermal_development", "Abnormal Epidermal Development"⟩
def s_exacerbatedType2HelperTCellResponses : Entity .process := ⟨"GO:0045064", "T-helper 2 cell differentiation"⟩

/-! ## Symptoms and other link targets -/

def p_severeCombinedImmunodeficiency : Entity .phenotype := ⟨"HP:0004430", "Severe combined immunodeficiency"⟩
def p_absentTCellReceptorExcisionCircles : Entity .phenotype := ⟨"HP:0031545", "Abnormally low T cell receptor excision circle level"⟩
def p_tLymphopenia : Entity .phenotype := ⟨"HP:0005403", "Decreased total T cell count"⟩
def p_decreasedNaiveCD4TCells : Entity .phenotype := ⟨"HP:0410378", "Decreased naive CD4+ T cell proportion"⟩
def p_impairedTCellProliferationToPhytohemagglutinin : Entity .phenotype := ⟨"HP:0025834", "Impaired phytohemagglutinin-induced T lymphocyte transformation"⟩
def p_decreasedRecentThymicEmigrantCD4TCells : Entity .phenotype := ⟨"HP:0025839", "Decreased RTE CD4+ T cell proportion"⟩
def p_increasedGammaDeltaTCellProportion : Entity .phenotype := ⟨"HP:0500270", "Increased gamma-delta T cell proportion"⟩
def p_intellectualDisability : Entity .phenotype := ⟨"HP:0001249", "Intellectual disability"⟩
def p_globalDevelopmentalDelay : Entity .phenotype := ⟨"HP:0001263", "Global developmental delay"⟩
def p_delayedSpeechAndLanguageDevelopment : Entity .phenotype := ⟨"HP:0000750", "Delayed speech and language development"⟩
def p_autisticBehavior : Entity .phenotype := ⟨"HP:0000729", "Autistic behavior"⟩
def p_agenesisOfCorpusCallosum : Entity .phenotype := ⟨"HP:0001274", "Agenesis of corpus callosum"⟩
def p_hypotonia : Entity .phenotype := ⟨"HP:0001252", "Hypotonia"⟩
def p_spasticTetraplegia : Entity .phenotype := ⟨"HP:0002510", "Spastic tetraplegia"⟩
def p_lowerLimbSpasticity : Entity .phenotype := ⟨"HP:0002061", "Lower limb spasticity"⟩
def p_seizures : Entity .phenotype := ⟨"HP:0001250", "Seizure"⟩
def p_dystonia : Entity .phenotype := ⟨"HP:0001332", "Dystonia"⟩
def p_craniosynostosis : Entity .phenotype := ⟨"HP:0001363", "Craniosynostosis"⟩
def p_wormianBones : Entity .phenotype := ⟨"HP:0002645", "Wormian bones"⟩
def p_facialDysmorphism : Entity .phenotype := ⟨"HP:0001999", "Abnormal facial shape"⟩
def p_natalTeeth : Entity .phenotype := ⟨"HP:0000695", "Natal tooth"⟩
def p_dentalAnomalies : Entity .phenotype := ⟨"HP:0000164", "Abnormality of the dentition"⟩
def p_psoriasiformDermatitis : Entity .phenotype := ⟨"HP:0003765", "Psoriasiform dermatitis"⟩
def p_abnormalityOfRefraction : Entity .phenotype := ⟨"HP:0000539", "Abnormality of refraction"⟩
def p_umbilicalHernia : Entity .phenotype := ⟨"HP:0001537", "Umbilical hernia"⟩
def p_pulmonaryArteryStenosis : Entity .phenotype := ⟨"HP:0004415", "Pulmonary artery stenosis"⟩
def p_increasedEosinophilCount : Entity .phenotype := ⟨"HP:0001880", "Increased total eosinophil count"⟩
def p_allergy : Entity .phenotype := ⟨"HP:0012393", "Allergy"⟩
def p_autoimmunity : Entity .phenotype := ⟨"HP:0002960", "Autoimmunity"⟩

/-! ## Genes -/

def g_bcl11b : Entity .gene := ⟨"HGNC:13222", "BCL11B"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "Dominant-Negative BCL11B Zinc-Finger Missense Variant", target := .activity s_dominantNegativeBCL11BZincFingerMissenseVariant, curie := s_dominantNegativeBCL11BZincFingerMissenseVariant.curie,
    grounding := .term, annotations := [{ slot := "genes", curie := "hgnc:13222", label := "BCL11B" }, { slot := "molecular_functions", curie := "GO:0043565", label := "sequence-specific DNA binding", modifier := "DECREASED" }] },
  { name := "BCL11B Haploinsufficiency or Truncation", target := .phenotype s_bcl11bHaploinsufficiencyOrTruncation, curie := s_bcl11bHaploinsufficiencyOrTruncation.curie,
    grounding := .noTerm, annotations := [{ slot := "genes", curie := "hgnc:13222", label := "BCL11B" }] },
  { name := "Reduced BCL11B-NuRD Interaction", target := .phenotype s_reducedBCL11BNuRDInteraction, curie := s_reducedBCL11BNuRDInteraction.curie,
    grounding := .noTerm, annotations := [{ slot := "genes", curie := "hgnc:13222", label := "BCL11B" }] },
  { name := "Impaired BCL11B Transcriptional Regulation", target := .process s_impairedBCL11BTranscriptionalRegulation, curie := s_impairedBCL11BTranscriptionalRegulation.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0006355", label := "regulation of DNA-templated transcription", modifier := "DECREASED" }] },
  { name := "Arrest of T-Lineage Commitment and Development", target := .process s_arrestOfTLineageCommitmentAndDevelopment, curie := s_arrestOfTLineageCommitmentAndDevelopment.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000084", label := "T cell" }, { slot := "cell_types", curie := "CL:0002489", label := "double negative thymocyte" }, { slot := "biological_processes", curie := "GO:0033077", label := "T cell differentiation in thymus", modifier := "DECREASED" }] },
  { name := "Dysregulated Hematopoietic Progenitor Migration", target := .process s_dysregulatedHematopoieticProgenitorMigration, curie := s_dysregulatedHematopoieticProgenitorMigration.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000037", label := "hematopoietic stem cell" }, { slot := "biological_processes", curie := "GO:0035701", label := "hematopoietic stem cell migration", modifier := "INCREASED" }] },
  { name := "Impaired Thymopoiesis with Skewed T-Cell Compartment", target := .phenotype s_impairedThymopoiesisWithSkewedTCellCompartment, curie := s_impairedThymopoiesisWithSkewedTCellCompartment.curie,
    grounding := .relatedTerm, annotations := [{ slot := "cell_types", curie := "CL:0000084", label := "T cell" }, { slot := "cell_types", curie := "CL:0000798", label := "gamma-delta T cell" }, { slot := "biological_processes", curie := "GO:0033077", label := "T cell differentiation in thymus", modifier := "DECREASED" }] },
  { name := "Loss of Type 2 Innate Lymphoid Cells", target := .process s_lossOfType2InnateLymphoidCells, curie := s_lossOfType2InnateLymphoidCells.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0001069", label := "group 2 innate lymphoid cell" }, { slot := "biological_processes", curie := "GO:0030098", label := "lymphocyte differentiation", modifier := "DECREASED" }] },
  { name := "Abnormal Cortical and Hippocampal Neurodevelopment", target := .phenotype s_abnormalCorticalAndHippocampalNeurodevelopment, curie := s_abnormalCorticalAndHippocampalNeurodevelopment.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000540", label := "neuron" }, { slot := "biological_processes", curie := "GO:0021542", label := "dentate gyrus development", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0022038", label := "corpus callosum development", modifier := "ABNORMAL" }] },
  { name := "Abnormal Cranial Suture and Craniofacial Development", target := .phenotype s_abnormalCranialSutureAndCraniofacialDevelopment, curie := s_abnormalCranialSutureAndCraniofacialDevelopment.curie,
    grounding := .undirectedTerm, annotations := [{ slot := "biological_processes", curie := "GO:0060363", label := "cranial suture morphogenesis", modifier := "ABNORMAL" }] },
  { name := "Abnormal Odontogenesis", target := .phenotype s_abnormalOdontogenesis, curie := s_abnormalOdontogenesis.curie,
    grounding := .undirectedTerm, annotations := [{ slot := "biological_processes", curie := "GO:0042476", label := "odontogenesis", modifier := "ABNORMAL" }] },
  { name := "Abnormal Epidermal Development", target := .phenotype s_abnormalEpidermalDevelopment, curie := s_abnormalEpidermalDevelopment.curie,
    grounding := .undirectedTerm, annotations := [{ slot := "biological_processes", curie := "GO:0008544", label := "epidermis development", modifier := "ABNORMAL" }] },
  { name := "Exacerbated Type 2 Helper T-Cell Responses", target := .process s_exacerbatedType2HelperTCellResponses, curie := s_exacerbatedType2HelperTCellResponses.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0045064", label := "T-helper 2 cell differentiation", modifier := "INCREASED" }] }
]

def links : List UnsignedLink := [
  { id := "dominantNegativeBCL11BZincFingerMissenseVariant__impairedBCL11BTranscriptionalRegulation", agent := s_dominantNegativeBCL11BZincFingerMissenseVariant, target := .process s_impairedBCL11BTranscriptionalRegulation, targetKind := .step },
  { id := "dominantNegativeBCL11BZincFingerMissenseVariant__arrestOfTLineageCommitmentAndDevelopment", agent := s_dominantNegativeBCL11BZincFingerMissenseVariant, target := .process s_arrestOfTLineageCommitmentAndDevelopment, targetKind := .step },
  { id := "dominantNegativeBCL11BZincFingerMissenseVariant__dysregulatedHematopoieticProgenitorMigration", agent := s_dominantNegativeBCL11BZincFingerMissenseVariant, target := .process s_dysregulatedHematopoieticProgenitorMigration, targetKind := .step },
  { id := "bcl11bHaploinsufficiencyOrTruncation__impairedBCL11BTranscriptionalRegulation", agent := s_bcl11bHaploinsufficiencyOrTruncation, target := .process s_impairedBCL11BTranscriptionalRegulation, targetKind := .step },
  { id := "reducedBCL11BNuRDInteraction__abnormalCranialSutureAndCraniofacialDevelopment", agent := s_reducedBCL11BNuRDInteraction, target := .phenotype s_abnormalCranialSutureAndCraniofacialDevelopment, targetKind := .step },
  { id := "impairedBCL11BTranscriptionalRegulation__impairedThymopoiesisWithSkewedTCellCompartment", agent := s_impairedBCL11BTranscriptionalRegulation, target := .phenotype s_impairedThymopoiesisWithSkewedTCellCompartment, targetKind := .step },
  { id := "impairedBCL11BTranscriptionalRegulation__lossOfType2InnateLymphoidCells", agent := s_impairedBCL11BTranscriptionalRegulation, target := .process s_lossOfType2InnateLymphoidCells, targetKind := .step },
  { id := "impairedBCL11BTranscriptionalRegulation__abnormalCorticalAndHippocampalNeurodevelopment", agent := s_impairedBCL11BTranscriptionalRegulation, target := .phenotype s_abnormalCorticalAndHippocampalNeurodevelopment, targetKind := .step },
  { id := "impairedBCL11BTranscriptionalRegulation__abnormalCranialSutureAndCraniofacialDevelopment", agent := s_impairedBCL11BTranscriptionalRegulation, target := .phenotype s_abnormalCranialSutureAndCraniofacialDevelopment, targetKind := .step },
  { id := "impairedBCL11BTranscriptionalRegulation__abnormalOdontogenesis", agent := s_impairedBCL11BTranscriptionalRegulation, target := .phenotype s_abnormalOdontogenesis, targetKind := .step },
  { id := "impairedBCL11BTranscriptionalRegulation__abnormalEpidermalDevelopment", agent := s_impairedBCL11BTranscriptionalRegulation, target := .phenotype s_abnormalEpidermalDevelopment, targetKind := .step },
  { id := "impairedBCL11BTranscriptionalRegulation__exacerbatedType2HelperTCellResponses", agent := s_impairedBCL11BTranscriptionalRegulation, target := .process s_exacerbatedType2HelperTCellResponses, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "arrestOfTLineageCommitmentAndDevelopment__severeCombinedImmunodeficiency", agent := s_arrestOfTLineageCommitmentAndDevelopment, target := .phenotype p_severeCombinedImmunodeficiency, targetKind := .symptom },
  { id := "arrestOfTLineageCommitmentAndDevelopment__absentTCellReceptorExcisionCircles", agent := s_arrestOfTLineageCommitmentAndDevelopment, target := .phenotype p_absentTCellReceptorExcisionCircles, targetKind := .symptom },
  { id := "arrestOfTLineageCommitmentAndDevelopment__tLymphopenia", agent := s_arrestOfTLineageCommitmentAndDevelopment, target := .phenotype p_tLymphopenia, targetKind := .symptom },
  { id := "arrestOfTLineageCommitmentAndDevelopment__decreasedNaiveCD4TCells", agent := s_arrestOfTLineageCommitmentAndDevelopment, target := .phenotype p_decreasedNaiveCD4TCells, targetKind := .symptom },
  { id := "arrestOfTLineageCommitmentAndDevelopment__impairedTCellProliferationToPhytohemagglutinin", agent := s_arrestOfTLineageCommitmentAndDevelopment, target := .phenotype p_impairedTCellProliferationToPhytohemagglutinin, targetKind := .symptom },
  { id := "dysregulatedHematopoieticProgenitorMigration__arrestOfTLineageCommitmentAndDevelopment", agent := s_dysregulatedHematopoieticProgenitorMigration, target := .process s_arrestOfTLineageCommitmentAndDevelopment, targetKind := .step },
  { id := "impairedThymopoiesisWithSkewedTCellCompartment__decreasedRecentThymicEmigrantCD4TCells", agent := s_impairedThymopoiesisWithSkewedTCellCompartment, target := .phenotype p_decreasedRecentThymicEmigrantCD4TCells, targetKind := .symptom },
  { id := "impairedThymopoiesisWithSkewedTCellCompartment__increasedGammaDeltaTCellProportion", agent := s_impairedThymopoiesisWithSkewedTCellCompartment, target := .phenotype p_increasedGammaDeltaTCellProportion, targetKind := .symptom },
  { id := "impairedThymopoiesisWithSkewedTCellCompartment__decreasedNaiveCD4TCells", agent := s_impairedThymopoiesisWithSkewedTCellCompartment, target := .phenotype p_decreasedNaiveCD4TCells, targetKind := .symptom },
  { id := "abnormalCorticalAndHippocampalNeurodevelopment__intellectualDisability", agent := s_abnormalCorticalAndHippocampalNeurodevelopment, target := .phenotype p_intellectualDisability, targetKind := .symptom },
  { id := "abnormalCorticalAndHippocampalNeurodevelopment__globalDevelopmentalDelay", agent := s_abnormalCorticalAndHippocampalNeurodevelopment, target := .phenotype p_globalDevelopmentalDelay, targetKind := .symptom },
  { id := "abnormalCorticalAndHippocampalNeurodevelopment__delayedSpeechAndLanguageDevelopment", agent := s_abnormalCorticalAndHippocampalNeurodevelopment, target := .phenotype p_delayedSpeechAndLanguageDevelopment, targetKind := .symptom },
  { id := "abnormalCorticalAndHippocampalNeurodevelopment__autisticBehavior", agent := s_abnormalCorticalAndHippocampalNeurodevelopment, target := .phenotype p_autisticBehavior, targetKind := .symptom },
  { id := "abnormalCorticalAndHippocampalNeurodevelopment__agenesisOfCorpusCallosum", agent := s_abnormalCorticalAndHippocampalNeurodevelopment, target := .phenotype p_agenesisOfCorpusCallosum, targetKind := .symptom },
  { id := "abnormalCorticalAndHippocampalNeurodevelopment__hypotonia", agent := s_abnormalCorticalAndHippocampalNeurodevelopment, target := .phenotype p_hypotonia, targetKind := .symptom },
  { id := "abnormalCorticalAndHippocampalNeurodevelopment__spasticTetraplegia", agent := s_abnormalCorticalAndHippocampalNeurodevelopment, target := .phenotype p_spasticTetraplegia, targetKind := .symptom },
  { id := "abnormalCorticalAndHippocampalNeurodevelopment__lowerLimbSpasticity", agent := s_abnormalCorticalAndHippocampalNeurodevelopment, target := .phenotype p_lowerLimbSpasticity, targetKind := .symptom },
  { id := "abnormalCorticalAndHippocampalNeurodevelopment__seizures", agent := s_abnormalCorticalAndHippocampalNeurodevelopment, target := .phenotype p_seizures, targetKind := .symptom },
  { id := "abnormalCorticalAndHippocampalNeurodevelopment__dystonia", agent := s_abnormalCorticalAndHippocampalNeurodevelopment, target := .phenotype p_dystonia, targetKind := .symptom },
  { id := "abnormalCranialSutureAndCraniofacialDevelopment__craniosynostosis", agent := s_abnormalCranialSutureAndCraniofacialDevelopment, target := .phenotype p_craniosynostosis, targetKind := .symptom },
  { id := "abnormalCranialSutureAndCraniofacialDevelopment__wormianBones", agent := s_abnormalCranialSutureAndCraniofacialDevelopment, target := .phenotype p_wormianBones, targetKind := .symptom },
  { id := "abnormalCranialSutureAndCraniofacialDevelopment__facialDysmorphism", agent := s_abnormalCranialSutureAndCraniofacialDevelopment, target := .phenotype p_facialDysmorphism, targetKind := .symptom },
  { id := "abnormalOdontogenesis__natalTeeth", agent := s_abnormalOdontogenesis, target := .phenotype p_natalTeeth, targetKind := .symptom },
  { id := "abnormalOdontogenesis__dentalAnomalies", agent := s_abnormalOdontogenesis, target := .phenotype p_dentalAnomalies, targetKind := .symptom },
  { id := "abnormalEpidermalDevelopment__psoriasiformDermatitis", agent := s_abnormalEpidermalDevelopment, target := .phenotype p_psoriasiformDermatitis, targetKind := .symptom },
  { id := "exacerbatedType2HelperTCellResponses__increasedEosinophilCount", agent := s_exacerbatedType2HelperTCellResponses, target := .phenotype p_increasedEosinophilCount, targetKind := .symptom },
  { id := "exacerbatedType2HelperTCellResponses__allergy", agent := s_exacerbatedType2HelperTCellResponses, target := .phenotype p_allergy, targetKind := .symptom }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0014981", "immunodeficiency 49"⟩
  source := "DisMech Immunodeficiency_49.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_severeCombinedImmunodeficiency, p_absentTCellReceptorExcisionCircles, p_tLymphopenia, p_decreasedNaiveCD4TCells, p_impairedTCellProliferationToPhytohemagglutinin, p_decreasedRecentThymicEmigrantCD4TCells, p_increasedGammaDeltaTCellProportion, p_intellectualDisability, p_globalDevelopmentalDelay, p_delayedSpeechAndLanguageDevelopment, p_autisticBehavior, p_agenesisOfCorpusCallosum, p_hypotonia, p_spasticTetraplegia, p_lowerLimbSpasticity, p_seizures, p_dystonia, p_craniosynostosis, p_wormianBones, p_facialDysmorphism, p_natalTeeth, p_dentalAnomalies, p_psoriasiformDermatitis, p_abnormalityOfRefraction, p_umbilicalHernia, p_pulmonaryArteryStenosis, p_increasedEosinophilCount, p_allergy, p_autoimmunity]
  genes := [g_bcl11b]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.stepsWith .relatedTerm,
    skeleton.sharedIds, skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==
  (13, 6, 2, 1, 3, 1, 0, 29, 0, 1)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (39, 13, 26, 0, 0, 0, 39)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.Immunodeficiency49
