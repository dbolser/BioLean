import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `Griscelli_Syndrome_Type_2.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.GriscelliSyndromeType2
open BioLean.Disease

/-! ## Steps -/

def s_biallelicRAB27ALossOfFunctionVariants : Entity .phenotype := ⟨"BIOLEAN:griscelli_syndrome_type_2.biallelic_rab27a_loss_of_function_variants", "Biallelic RAB27A Loss-of-Function Variants"⟩
def s_lossOfAComponentOfTheRAB27AMelanophilinMyosinVaComplex : Entity .function := (⟨"GO:0003924", "GTPase activity"⟩ : Entity .function).inCtx { cellType := some (⟨"CL:0000148", "melanocyte"⟩ : Entity .cellType) }
def s_failureOfPeripheralMelanosomeCaptureAndTransferToKeratinocytes : Entity .phenotype := ⟨"BIOLEAN:griscelli_syndrome_type_2.failure_of_peripheral_melanosome_capture_and_transfer_to_keratinocytes", "Failure of Peripheral Melanosome Capture and Transfer to Keratinocytes"⟩
def s_silveryHairAndPartialCutaneousAlbinism : Entity .phenotype := ⟨"BIOLEAN:griscelli_syndrome_type_2.silvery_hair_and_partial_cutaneous_albinism", "Silvery Hair and Partial Cutaneous Albinism"⟩
def s_lossOfCytotoxicGranuleExocytosis : Entity .process := ⟨"GO:0045055", "regulated exocytosis"⟩
def s_haemophagocyticLymphohistiocytosisAcceleratedPhase : Entity .phenotype := ⟨"BIOLEAN:griscelli_syndrome_type_2.haemophagocytic_lymphohistiocytosis_accelerated_phase", "Haemophagocytic Lymphohistiocytosis (Accelerated Phase)"⟩

/-! ## Symptoms and other link targets -/

def p_silveryGreyHair : Entity .phenotype := ⟨"HP:0005599", "Hypopigmentation of hair"⟩
def p_partialAlbinism : Entity .phenotype := ⟨"HP:0007443", "Partial albinism"⟩
def p_haemophagocyticLymphohistiocytosis : Entity .phenotype := ⟨"HP:0012156", "Hemophagocytosis"⟩
def p_neurologicalImpairment : Entity .phenotype := ⟨"HP:0001298", "Encephalopathy"⟩
def p_fever : Entity .phenotype := ⟨"HP:0001945", "Fever"⟩
def p_cytopenias : Entity .phenotype := ⟨"HP:0001876", "Pancytopenia"⟩
def p_hepatosplenomegaly : Entity .phenotype := ⟨"HP:0001433", "Hepatosplenomegaly"⟩
def p_recurrentInfections : Entity .phenotype := ⟨"HP:0002719", "Recurrent infections"⟩

/-! ## Genes -/

def g_rab27a : Entity .gene := ⟨"HGNC:9766", "RAB27A"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "Biallelic RAB27A Loss-of-Function Variants", target := .phenotype s_biallelicRAB27ALossOfFunctionVariants, curie := s_biallelicRAB27ALossOfFunctionVariants.curie,
    grounding := .relatedTerm, annotations := [{ slot := "genes", curie := "hgnc:9766", label := "RAB27A" }, { slot := "molecular_functions", curie := "GO:0003924", label := "GTPase activity" }] },
  { name := "Loss of a Component of the RAB27A-Melanophilin-Myosin Va Complex", target := .activity s_lossOfAComponentOfTheRAB27AMelanophilinMyosinVaComplex, curie := s_lossOfAComponentOfTheRAB27AMelanophilinMyosinVaComplex.curie,
    grounding := .term, annotations := [{ slot := "genes", curie := "hgnc:9766", label := "RAB27A" }, { slot := "molecular_functions", curie := "GO:0003924", label := "GTPase activity", modifier := "LOSS_OF_FUNCTION" }, { slot := "cell_types", curie := "CL:0000148", label := "melanocyte" }, { slot := "cellular_components", curie := "GO:0042470", label := "melanosome" }] },
  { name := "Failure of Peripheral Melanosome Capture and Transfer to Keratinocytes", target := .phenotype s_failureOfPeripheralMelanosomeCaptureAndTransferToKeratinocytes, curie := s_failureOfPeripheralMelanosomeCaptureAndTransferToKeratinocytes.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000148", label := "melanocyte" }, { slot := "cell_types", curie := "CL:0000312", label := "keratinocyte" }, { slot := "biological_processes", curie := "GO:0032402", label := "melanosome transport", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0043473", label := "pigmentation", modifier := "DECREASED" }] },
  { name := "Silvery Hair and Partial Cutaneous Albinism", target := .phenotype s_silveryHairAndPartialCutaneousAlbinism, curie := s_silveryHairAndPartialCutaneousAlbinism.curie,
    grounding := .noTerm, annotations := [{ slot := "locations", curie := "UBERON:0002097", label := "skin of body" }] },
  { name := "Loss of Cytotoxic Granule Exocytosis", target := .process s_lossOfCytotoxicGranuleExocytosis, curie := s_lossOfCytotoxicGranuleExocytosis.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000910", label := "cytotoxic T cell" }, { slot := "cell_types", curie := "CL:0000623", label := "natural killer cell" }, { slot := "biological_processes", curie := "GO:0045055", label := "regulated exocytosis", modifier := "DECREASED" }] },
  { name := "Haemophagocytic Lymphohistiocytosis (Accelerated Phase)", target := .phenotype s_haemophagocyticLymphohistiocytosisAcceleratedPhase, curie := s_haemophagocyticLymphohistiocytosisAcceleratedPhase.curie,
    grounding := .noTerm, annotations := [] }
]

def links : List UnsignedLink := [
  { id := "biallelicRAB27ALossOfFunctionVariants__lossOfAComponentOfTheRAB27AMelanophilinMyosinVaComplex", agent := s_biallelicRAB27ALossOfFunctionVariants, target := .activity s_lossOfAComponentOfTheRAB27AMelanophilinMyosinVaComplex, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 25500851, polarity := .supports, snippet := "Analysis of RAB27A gene in this patient revealed a homozygous mutation in exon 6, c.550C>T, p.R184X . This nonsense mutation causes premature truncation of the protein resulting in a dysfunctional RAB27A." }] },
  { id := "lossOfAComponentOfTheRAB27AMelanophilinMyosinVaComplex__failureOfPeripheralMelanosomeCaptureAndTransferToKeratinocytes", agent := s_lossOfAComponentOfTheRAB27AMelanophilinMyosinVaComplex, target := .phenotype s_failureOfPeripheralMelanosomeCaptureAndTransferToKeratinocytes, targetKind := .step,
    candidates := [
      { pmid := 12062444, polarity := .supports, snippet := "Cosedimentation assays using recombinant proteins reveal that melanophilin directly binds to Rab27a and myosin Va through its N-terminal and its first C-terminal coiled-coil region, respectively. Moreover, we show that Rab27a, melanophilin, and myosin Va form a ternary complex in the human melanocyte cell line HMV-II." }] },
  { id := "lossOfAComponentOfTheRAB27AMelanophilinMyosinVaComplex__lossOfCytotoxicGranuleExocytosis", agent := s_lossOfAComponentOfTheRAB27AMelanophilinMyosinVaComplex, target := .process s_lossOfCytotoxicGranuleExocytosis, targetKind := .step,
    candidates := [
      { pmid := 12058346, polarity := .supports, snippet := "Most patients with GS display the hemophagocytic syndrome and have mutations in RAB27A, which codes for a small GTPase." }] },
  { id := "failureOfPeripheralMelanosomeCaptureAndTransferToKeratinocytes__silveryHairAndPartialCutaneousAlbinism", agent := s_failureOfPeripheralMelanosomeCaptureAndTransferToKeratinocytes, target := .phenotype s_silveryHairAndPartialCutaneousAlbinism, targetKind := .step,
    candidates := [
      { pmid := 17483661, polarity := .supports, snippet := "The melanocytes were large and distended with a large volume of melanin (Figure 2). The adjacent keratinocytes were completely devoid of melanin." }] },
  { id := "silveryHairAndPartialCutaneousAlbinism__silveryGreyHair", agent := s_silveryHairAndPartialCutaneousAlbinism, target := .phenotype p_silveryGreyHair, targetKind := .symptom,
    candidates := [
      { pmid := 17483661, polarity := .supports, snippet := "She had silver-gray hair (Figure 1) and white eyebrows and body hair." }] },
  { id := "silveryHairAndPartialCutaneousAlbinism__partialAlbinism", agent := s_silveryHairAndPartialCutaneousAlbinism, target := .phenotype p_partialAlbinism, targetKind := .symptom,
    candidates := [
      { pmid := 12058346, polarity := .supports, snippet := "Griscelli syndrome (GS), a rare autosomal recessive disorder, is characterized by partial albinism, along with immunologic abnormalities or severe neurological impairment or both." }] },
  { id := "lossOfCytotoxicGranuleExocytosis__haemophagocyticLymphohistiocytosisAcceleratedPhase", agent := s_lossOfCytotoxicGranuleExocytosis, target := .phenotype s_haemophagocyticLymphohistiocytosisAcceleratedPhase, targetKind := .step,
    candidates := [
      { pmid := 12058346, polarity := .supports, snippet := "Most patients with GS display the hemophagocytic syndrome and have mutations in RAB27A, which codes for a small GTPase." }] },
  { id := "lossOfCytotoxicGranuleExocytosis__recurrentInfections", agent := s_lossOfCytotoxicGranuleExocytosis, target := .phenotype p_recurrentInfections, targetKind := .symptom,
    candidates := [
      { pmid := 12058346, polarity := .supports, snippet := "Griscelli syndrome (GS), a rare autosomal recessive disorder, is characterized by partial albinism, along with immunologic abnormalities or severe neurological impairment or both." }] },
  { id := "haemophagocyticLymphohistiocytosisAcceleratedPhase__haemophagocyticLymphohistiocytosis", agent := s_haemophagocyticLymphohistiocytosisAcceleratedPhase, target := .phenotype p_haemophagocyticLymphohistiocytosis, targetKind := .symptom,
    candidates := [
      { pmid := 25500851, polarity := .supports, snippet := "Our patient initially presented with a diagnosis of haemophagocytic lymphistiocytosis (HLH)." }] },
  { id := "haemophagocyticLymphohistiocytosisAcceleratedPhase__neurologicalImpairment", agent := s_haemophagocyticLymphohistiocytosisAcceleratedPhase, target := .phenotype p_neurologicalImpairment, targetKind := .symptom,
    candidates := [
      { pmid := 12058346, polarity := .supports, snippet := "Finally, we propose that all patients with GS have RAB27A mutations and immunologic abnormalities that sometimes result in secondary neurological involvement." }] },
  { id := "haemophagocyticLymphohistiocytosisAcceleratedPhase__fever", agent := s_haemophagocyticLymphohistiocytosisAcceleratedPhase, target := .phenotype p_fever, targetKind := .symptom,
    candidates := [
      { pmid := 24678334, polarity := .supports, snippet := "The elder brother presented with a purely neurological picture, whereas the younger one presented with fever, pancytopenia, hepatosplenomegaly, and erythema nodosum." }] },
  { id := "haemophagocyticLymphohistiocytosisAcceleratedPhase__cytopenias", agent := s_haemophagocyticLymphohistiocytosisAcceleratedPhase, target := .phenotype p_cytopenias, targetKind := .symptom,
    candidates := [
      { pmid := 24678334, polarity := .supports, snippet := "The elder brother presented with a purely neurological picture, whereas the younger one presented with fever, pancytopenia, hepatosplenomegaly, and erythema nodosum." }] },
  { id := "haemophagocyticLymphohistiocytosisAcceleratedPhase__hepatosplenomegaly", agent := s_haemophagocyticLymphohistiocytosisAcceleratedPhase, target := .phenotype p_hepatosplenomegaly, targetKind := .symptom,
    candidates := [
      { pmid := 24678334, polarity := .supports, snippet := "The elder brother presented with a purely neurological picture, whereas the younger one presented with fever, pancytopenia, hepatosplenomegaly, and erythema nodosum." }] }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0011872", "Griscelli syndrome type 2"⟩
  source := "DisMech Griscelli_Syndrome_Type_2.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_silveryGreyHair, p_partialAlbinism, p_haemophagocyticLymphohistiocytosis, p_neurologicalImpairment, p_fever, p_cytopenias, p_hepatosplenomegaly, p_recurrentInfections]
  genes := [g_rab27a]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.stepsWith .relatedTerm,
    skeleton.sharedIds, skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==
  (6, 2, 2, 1, 0, 1, 0, 8, 0, 1)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (13, 5, 8, 0, 0, 13, 0)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.GriscelliSyndromeType2
