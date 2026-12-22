import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `Smith-Magenis_Syndrome.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.SmithMagenisSyndrome
open BioLean.Disease

/-! ## Steps -/

def s_rai1Haploinsufficiency : Entity .phenotype := ⟨"BIOLEAN:smith_magenis_syndrome.rai1_haploinsufficiency", "RAI1 Haploinsufficiency"⟩
def s_contiguousGeneDeletionAt17p112 : Entity .phenotype := ⟨"BIOLEAN:smith_magenis_syndrome.contiguous_gene_deletion_at_17p11_2", "Contiguous-Gene Deletion at 17p11.2"⟩
def s_circadianClockTranscriptionalDysregulation : Entity .phenotype := ⟨"BIOLEAN:smith_magenis_syndrome.circadian_clock_transcriptional_dysregulation", "Circadian Clock Transcriptional Dysregulation"⟩
def s_invertedCircadianMelatoninRhythm : Entity .phenotype := ⟨"BIOLEAN:smith_magenis_syndrome.inverted_circadian_melatonin_rhythm", "Inverted Circadian Melatonin Rhythm"⟩
def s_hypothalamicSatietyDysregulationAndHyperphagia : Entity .phenotype := ⟨"BIOLEAN:smith_magenis_syndrome.hypothalamic_satiety_dysregulation_and_hyperphagia", "Hypothalamic Satiety Dysregulation and Hyperphagia"⟩

/-! ## Symptoms and other link targets -/

def p_intellectualDisability : Entity .phenotype := ⟨"HP:0001249", "Intellectual disability"⟩
def p_developmentalDelay : Entity .phenotype := ⟨"HP:0001263", "Global developmental delay"⟩
def p_sleepDisturbance : Entity .phenotype := ⟨"HP:0002360", "Sleep disturbance"⟩
def p_abnormalPinealMelatoninSecretion : Entity .phenotype := ⟨"HP:0012689", "Abnormal pineal melatonin secretion"⟩
def p_selfInjuriousBehavior : Entity .phenotype := ⟨"HP:0100716", "Self-injurious behavior"⟩
def p_onychotillomania : Entity .phenotype := ⟨"HP:0032509", "Onychotillomania"⟩
def p_motorStereotypy : Entity .phenotype := ⟨"HP:0000733", "Motor stereotypy"⟩
def p_aggressiveBehavior : Entity .phenotype := ⟨"HP:0000718", "Aggressive behavior"⟩
def p_hyperactivity : Entity .phenotype := ⟨"HP:0000752", "Hyperactivity"⟩
def p_anxiety : Entity .phenotype := ⟨"HP:0000739", "Anxiety"⟩
def p_coarseFacialFeatures : Entity .phenotype := ⟨"HP:0000280", "Coarse facial features"⟩
def p_neonatalHypotonia : Entity .phenotype := ⟨"HP:0001319", "Neonatal hypotonia"⟩
def p_abdominalObesity : Entity .phenotype := ⟨"HP:0012743", "Abdominal obesity"⟩
def p_delayedSpeechAndLanguageDevelopment : Entity .phenotype := ⟨"HP:0000750", "Delayed speech and language development"⟩
def p_hearingImpairment : Entity .phenotype := ⟨"HP:0000365", "Hearing impairment"⟩
def p_otitisMedia : Entity .phenotype := ⟨"HP:0000388", "Otitis media"⟩
def p_ophthalmologicAbnormality : Entity .phenotype := ⟨"HP:0000478", "Abnormality of the eye"⟩
def p_scoliosis : Entity .phenotype := ⟨"HP:0002650", "Scoliosis"⟩
def p_constipation : Entity .phenotype := ⟨"HP:0002019", "Constipation"⟩
def p_obesity : Entity .phenotype := ⟨"HP:0001513", "Obesity"⟩
def p_polyphagia : Entity .phenotype := ⟨"HP:0002591", "Polyphagia"⟩
def p_abnormalHeartMorphology : Entity .phenotype := ⟨"HP:0001627", "Abnormal heart morphology"⟩
def p_failureToThrive : Entity .phenotype := ⟨"HP:0001508", "Failure to thrive"⟩
def p_feedingDifficulties : Entity .phenotype := ⟨"HP:0011968", "Feeding difficulties"⟩
def p_hyporeflexia : Entity .phenotype := ⟨"HP:0001265", "Hyporeflexia"⟩
def p_seizure : Entity .phenotype := ⟨"HP:0001250", "Seizure"⟩
def p_gastroesophagealReflux : Entity .phenotype := ⟨"HP:0002020", "Gastroesophageal reflux"⟩
def p_hypercholesterolemia : Entity .phenotype := ⟨"HP:0003124", "Hypercholesterolemia"⟩
def p_hypothyroidism : Entity .phenotype := ⟨"HP:0000821", "Hypothyroidism"⟩

/-! ## Genes -/

def g_rai1 : Entity .gene := ⟨"HGNC:9834", "RAI1"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "RAI1 Haploinsufficiency", target := .phenotype s_rai1Haploinsufficiency, curie := s_rai1Haploinsufficiency.curie,
    grounding := .severalTerms, annotations := [{ slot := "genes", curie := "hgnc:9834", label := "RAI1", modifier := "DECREASED" }, { slot := "molecular_functions", curie := "GO:0003712", label := "transcription coregulator activity", modifier := "DECREASED" }, { slot := "cell_types", curie := "CL:0000540", label := "neuron" }, { slot := "biological_processes", curie := "GO:0006357", label := "regulation of transcription by RNA polymerase II", modifier := "DECREASED" }] },
  { name := "Contiguous-Gene Deletion at 17p11.2", target := .phenotype s_contiguousGeneDeletionAt17p112, curie := s_contiguousGeneDeletionAt17p112.curie,
    grounding := .undirectedTerm, annotations := [{ slot := "biological_processes", curie := "GO:0007399", label := "nervous system development", modifier := "ABNORMAL" }] },
  { name := "Circadian Clock Transcriptional Dysregulation", target := .phenotype s_circadianClockTranscriptionalDysregulation, curie := s_circadianClockTranscriptionalDysregulation.curie,
    grounding := .undirectedTerm, annotations := [{ slot := "cell_types", curie := "CL:0000540", label := "neuron" }, { slot := "biological_processes", curie := "GO:0042752", label := "regulation of circadian rhythm", modifier := "ABNORMAL" }] },
  { name := "Inverted Circadian Melatonin Rhythm", target := .phenotype s_invertedCircadianMelatoninRhythm, curie := s_invertedCircadianMelatoninRhythm.curie,
    grounding := .undirectedTerm, annotations := [{ slot := "cell_types", curie := "CL:0000652", label := "pinealocyte" }, { slot := "biological_processes", curie := "GO:0030187", label := "melatonin biosynthetic process", modifier := "ABNORMAL" }] },
  { name := "Hypothalamic Satiety Dysregulation and Hyperphagia", target := .phenotype s_hypothalamicSatietyDysregulationAndHyperphagia, curie := s_hypothalamicSatietyDysregulationAndHyperphagia.curie,
    grounding := .undirectedTerm, annotations := [{ slot := "cell_types", curie := "CL:0000540", label := "neuron" }, { slot := "biological_processes", curie := "GO:0032098", label := "regulation of appetite", modifier := "ABNORMAL" }] }
]

def links : List UnsignedLink := [
  { id := "rai1Haploinsufficiency__circadianClockTranscriptionalDysregulation", agent := s_rai1Haploinsufficiency, target := .phenotype s_circadianClockTranscriptionalDysregulation, targetKind := .step },
  { id := "rai1Haploinsufficiency__hypothalamicSatietyDysregulationAndHyperphagia", agent := s_rai1Haploinsufficiency, target := .phenotype s_hypothalamicSatietyDysregulationAndHyperphagia, targetKind := .step },
  { id := "rai1Haploinsufficiency__intellectualDisability", agent := s_rai1Haploinsufficiency, target := .phenotype p_intellectualDisability, targetKind := .symptom, linkType := "DIRECT" },
  { id := "rai1Haploinsufficiency__developmentalDelay", agent := s_rai1Haploinsufficiency, target := .phenotype p_developmentalDelay, targetKind := .symptom, linkType := "DIRECT" },
  { id := "rai1Haploinsufficiency__selfInjuriousBehavior", agent := s_rai1Haploinsufficiency, target := .phenotype p_selfInjuriousBehavior, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "rai1Haploinsufficiency__onychotillomania", agent := s_rai1Haploinsufficiency, target := .phenotype p_onychotillomania, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "rai1Haploinsufficiency__motorStereotypy", agent := s_rai1Haploinsufficiency, target := .phenotype p_motorStereotypy, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "rai1Haploinsufficiency__aggressiveBehavior", agent := s_rai1Haploinsufficiency, target := .phenotype p_aggressiveBehavior, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "rai1Haploinsufficiency__hyperactivity", agent := s_rai1Haploinsufficiency, target := .phenotype p_hyperactivity, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "rai1Haploinsufficiency__anxiety", agent := s_rai1Haploinsufficiency, target := .phenotype p_anxiety, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "rai1Haploinsufficiency__coarseFacialFeatures", agent := s_rai1Haploinsufficiency, target := .phenotype p_coarseFacialFeatures, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "rai1Haploinsufficiency__neonatalHypotonia", agent := s_rai1Haploinsufficiency, target := .phenotype p_neonatalHypotonia, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "rai1Haploinsufficiency__delayedSpeechAndLanguageDevelopment", agent := s_rai1Haploinsufficiency, target := .phenotype p_delayedSpeechAndLanguageDevelopment, targetKind := .symptom, linkType := "DIRECT" },
  { id := "rai1Haploinsufficiency__seizure", agent := s_rai1Haploinsufficiency, target := .phenotype p_seizure, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "rai1Haploinsufficiency__gastroesophagealReflux", agent := s_rai1Haploinsufficiency, target := .phenotype p_gastroesophagealReflux, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "rai1Haploinsufficiency__hypercholesterolemia", agent := s_rai1Haploinsufficiency, target := .phenotype p_hypercholesterolemia, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "rai1Haploinsufficiency__hypothyroidism", agent := s_rai1Haploinsufficiency, target := .phenotype p_hypothyroidism, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "rai1Haploinsufficiency__hyporeflexia", agent := s_rai1Haploinsufficiency, target := .phenotype p_hyporeflexia, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "contiguousGeneDeletionAt17p112__rai1Haploinsufficiency", agent := s_contiguousGeneDeletionAt17p112, target := .phenotype s_rai1Haploinsufficiency, targetKind := .step },
  { id := "contiguousGeneDeletionAt17p112__hearingImpairment", agent := s_contiguousGeneDeletionAt17p112, target := .phenotype p_hearingImpairment, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "contiguousGeneDeletionAt17p112__otitisMedia", agent := s_contiguousGeneDeletionAt17p112, target := .phenotype p_otitisMedia, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "contiguousGeneDeletionAt17p112__ophthalmologicAbnormality", agent := s_contiguousGeneDeletionAt17p112, target := .phenotype p_ophthalmologicAbnormality, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "contiguousGeneDeletionAt17p112__scoliosis", agent := s_contiguousGeneDeletionAt17p112, target := .phenotype p_scoliosis, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "contiguousGeneDeletionAt17p112__constipation", agent := s_contiguousGeneDeletionAt17p112, target := .phenotype p_constipation, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "contiguousGeneDeletionAt17p112__abnormalHeartMorphology", agent := s_contiguousGeneDeletionAt17p112, target := .phenotype p_abnormalHeartMorphology, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "circadianClockTranscriptionalDysregulation__invertedCircadianMelatoninRhythm", agent := s_circadianClockTranscriptionalDysregulation, target := .phenotype s_invertedCircadianMelatoninRhythm, targetKind := .step },
  { id := "circadianClockTranscriptionalDysregulation__abnormalPinealMelatoninSecretion", agent := s_circadianClockTranscriptionalDysregulation, target := .phenotype p_abnormalPinealMelatoninSecretion, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES" },
  { id := "invertedCircadianMelatoninRhythm__sleepDisturbance", agent := s_invertedCircadianMelatoninRhythm, target := .phenotype p_sleepDisturbance, targetKind := .symptom, linkType := "DIRECT" },
  { id := "invertedCircadianMelatoninRhythm__abnormalPinealMelatoninSecretion", agent := s_invertedCircadianMelatoninRhythm, target := .phenotype p_abnormalPinealMelatoninSecretion, targetKind := .symptom, linkType := "DIRECT" },
  { id := "hypothalamicSatietyDysregulationAndHyperphagia__abdominalObesity", agent := s_hypothalamicSatietyDysregulationAndHyperphagia, target := .phenotype p_abdominalObesity, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "hypothalamicSatietyDysregulationAndHyperphagia__obesity", agent := s_hypothalamicSatietyDysregulationAndHyperphagia, target := .phenotype p_obesity, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "hypothalamicSatietyDysregulationAndHyperphagia__polyphagia", agent := s_hypothalamicSatietyDysregulationAndHyperphagia, target := .phenotype p_polyphagia, targetKind := .symptom, linkType := "DIRECT" }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0008434", "Smith-Magenis syndrome"⟩
  source := "DisMech Smith-Magenis_Syndrome.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_intellectualDisability, p_developmentalDelay, p_sleepDisturbance, p_abnormalPinealMelatoninSecretion, p_selfInjuriousBehavior, p_onychotillomania, p_motorStereotypy, p_aggressiveBehavior, p_hyperactivity, p_anxiety, p_coarseFacialFeatures, p_neonatalHypotonia, p_abdominalObesity, p_delayedSpeechAndLanguageDevelopment, p_hearingImpairment, p_otitisMedia, p_ophthalmologicAbnormality, p_scoliosis, p_constipation, p_obesity, p_polyphagia, p_abnormalHeartMorphology, p_failureToThrive, p_feedingDifficulties, p_hyporeflexia, p_seizure, p_gastroesophagealReflux, p_hypercholesterolemia, p_hypothyroidism]
  genes := [g_rai1]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.stepsWith .relatedTerm,
    skeleton.sharedIds, skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==
  (5, 0, 0, 1, 4, 0, 0, 29, 0, 1)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (32, 4, 28, 0, 0, 0, 32)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.SmithMagenisSyndrome
