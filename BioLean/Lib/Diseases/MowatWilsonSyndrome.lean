import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `Mowat-Wilson_syndrome.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.MowatWilsonSyndrome
open BioLean.Disease

/-! ## Steps -/

def s_2q22ContiguousGeneDeletionRemovingZEB2 : Entity .phenotype := ⟨"BIOLEAN:mowat_wilson_syndrome.2q22_contiguous_gene_deletion_removing_zeb2", "2q22 contiguous-gene deletion removing ZEB2"⟩
def s_zeb2Haploinsufficiency : Entity .phenotype := ⟨"BIOLEAN:mowat_wilson_syndrome.zeb2_haploinsufficiency", "ZEB2 haploinsufficiency"⟩
def s_abnormalNeurodevelopment : Entity .phenotype := ⟨"BIOLEAN:mowat_wilson_syndrome.abnormal_neurodevelopment", "Abnormal neurodevelopment"⟩
def s_abnormalEntericNervousSystemDevelopment : Entity .phenotype := ⟨"BIOLEAN:mowat_wilson_syndrome.abnormal_enteric_nervous_system_development", "Abnormal enteric nervous system development"⟩
def s_abnormalCraniofacialAndCardiacDevelopment : Entity .phenotype := ⟨"BIOLEAN:mowat_wilson_syndrome.abnormal_craniofacial_and_cardiac_development", "Abnormal craniofacial and cardiac development"⟩

/-! ## Symptoms and other link targets -/

def p_globalDevelopmentalDelay : Entity .phenotype := ⟨"HP:0001263", "Global developmental delay"⟩
def p_intellectualDisability : Entity .phenotype := ⟨"HP:0001249", "Intellectual disability"⟩
def p_seizures : Entity .phenotype := ⟨"HP:0001250", "Seizure"⟩
def p_hirschsprungDisease : Entity .phenotype := ⟨"HP:0002251", "Aganglionic megacolon"⟩
def p_abnormalFacialShape : Entity .phenotype := ⟨"HP:0001999", "Abnormal facial shape"⟩
def p_congenitalHeartDefect : Entity .phenotype := ⟨"HP:0001627", "Abnormal heart morphology"⟩
def p_absentOrLimitedSpeech : Entity .phenotype := ⟨"HP:0001344", "Absent speech"⟩
def p_corpusCallosumHypogenesisOrAgenesis : Entity .phenotype := ⟨"HP:0007370", "Aplasia/Hypoplasia of the corpus callosum"⟩
def p_microcephaly : Entity .phenotype := ⟨"HP:0000252", "Microcephaly"⟩
def p_hypospadias : Entity .phenotype := ⟨"HP:0000047", "Hypospadias"⟩

/-! ## Genes -/

def g_zeb2 : Entity .gene := ⟨"HGNC:14881", "ZEB2"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "2q22 contiguous-gene deletion removing ZEB2", target := .phenotype s_2q22ContiguousGeneDeletionRemovingZEB2, curie := s_2q22ContiguousGeneDeletionRemovingZEB2.curie,
    grounding := .noTerm, annotations := [{ slot := "gene", curie := "hgnc:14881", label := "ZEB2", modifier := "ABSENT" }, { slot := "genes", curie := "hgnc:14881", label := "ZEB2" }] },
  { name := "ZEB2 haploinsufficiency", target := .phenotype s_zeb2Haploinsufficiency, curie := s_zeb2Haploinsufficiency.curie,
    grounding := .noTerm, annotations := [{ slot := "gene", curie := "hgnc:14881", label := "ZEB2", modifier := "DECREASED" }, { slot := "genes", curie := "hgnc:14881", label := "ZEB2" }] },
  { name := "Abnormal neurodevelopment", target := .phenotype s_abnormalNeurodevelopment, curie := s_abnormalNeurodevelopment.curie,
    grounding := .undirectedTerm, annotations := [{ slot := "biological_processes", curie := "GO:0030182", label := "neuron differentiation", modifier := "ABNORMAL" }] },
  { name := "Abnormal enteric nervous system development", target := .phenotype s_abnormalEntericNervousSystemDevelopment, curie := s_abnormalEntericNervousSystemDevelopment.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Abnormal craniofacial and cardiac development", target := .phenotype s_abnormalCraniofacialAndCardiacDevelopment, curie := s_abnormalCraniofacialAndCardiacDevelopment.curie,
    grounding := .undirectedTerm, annotations := [{ slot := "biological_processes", curie := "GO:0007507", label := "heart development", modifier := "ABNORMAL" }] }
]

def links : List UnsignedLink := [
  { id := "2q22ContiguousGeneDeletionRemovingZEB2__zeb2Haploinsufficiency", agent := s_2q22ContiguousGeneDeletionRemovingZEB2, target := .phenotype s_zeb2Haploinsufficiency, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 23466526, polarity := .supports, snippet := "The majority of mutations lead to haplo-insufficiency through premature stop codons or large gene deletions." }] },
  { id := "zeb2Haploinsufficiency__abnormalNeurodevelopment", agent := s_zeb2Haploinsufficiency, target := .phenotype s_abnormalNeurodevelopment, targetKind := .step },
  { id := "zeb2Haploinsufficiency__abnormalEntericNervousSystemDevelopment", agent := s_zeb2Haploinsufficiency, target := .phenotype s_abnormalEntericNervousSystemDevelopment, targetKind := .step },
  { id := "zeb2Haploinsufficiency__abnormalCraniofacialAndCardiacDevelopment", agent := s_zeb2Haploinsufficiency, target := .phenotype s_abnormalCraniofacialAndCardiacDevelopment, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES" },
  { id := "abnormalNeurodevelopment__globalDevelopmentalDelay", agent := s_abnormalNeurodevelopment, target := .phenotype p_globalDevelopmentalDelay, targetKind := .symptom },
  { id := "abnormalNeurodevelopment__intellectualDisability", agent := s_abnormalNeurodevelopment, target := .phenotype p_intellectualDisability, targetKind := .symptom },
  { id := "abnormalNeurodevelopment__seizures", agent := s_abnormalNeurodevelopment, target := .phenotype p_seizures, targetKind := .symptom },
  { id := "abnormalEntericNervousSystemDevelopment__hirschsprungDisease", agent := s_abnormalEntericNervousSystemDevelopment, target := .phenotype p_hirschsprungDisease, targetKind := .symptom },
  { id := "abnormalCraniofacialAndCardiacDevelopment__abnormalFacialShape", agent := s_abnormalCraniofacialAndCardiacDevelopment, target := .phenotype p_abnormalFacialShape, targetKind := .symptom, linkType := "DIRECT" },
  { id := "abnormalCraniofacialAndCardiacDevelopment__congenitalHeartDefect", agent := s_abnormalCraniofacialAndCardiacDevelopment, target := .phenotype p_congenitalHeartDefect, targetKind := .symptom, linkType := "DIRECT" }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0009341", "Mowat-Wilson syndrome"⟩
  source := "DisMech Mowat-Wilson_syndrome.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_globalDevelopmentalDelay, p_intellectualDisability, p_seizures, p_hirschsprungDisease, p_abnormalFacialShape, p_congenitalHeartDefect, p_absentOrLimitedSpeech, p_corpusCallosumHypogenesisOrAgenesis, p_microcephaly, p_hypospadias]
  genes := [g_zeb2]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.stepsWith .relatedTerm,
    skeleton.sharedIds, skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==
  (5, 0, 3, 0, 2, 0, 0, 10, 0, 1)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (10, 4, 6, 0, 0, 1, 9)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.MowatWilsonSyndrome
