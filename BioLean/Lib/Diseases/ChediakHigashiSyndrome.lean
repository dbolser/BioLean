import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `Chediak-Higashi_Syndrome.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.ChediakHigashiSyndrome
open BioLean.Disease

/-! ## Steps -/

def s_lystLossAndAberrantLysosomeRelatedOrganelleBiogenesis : Entity .phenotype := ⟨"BIOLEAN:chediak_higashi_syndrome.lyst_loss_and_aberrant_lysosome_related_organelle_biogenesis", "LYST Loss and Aberrant Lysosome-Related Organelle Biogenesis"⟩
def s_melanosomeDysfunctionAndPartialAlbinism : Entity .phenotype := ⟨"BIOLEAN:chediak_higashi_syndrome.melanosome_dysfunction_and_partial_albinism", "Melanosome Dysfunction and Partial Albinism"⟩
def s_leukocyteDysfunctionAndImpairedCytotoxicity : Entity .phenotype := ⟨"BIOLEAN:chediak_higashi_syndrome.leukocyte_dysfunction_and_impaired_cytotoxicity", "Leukocyte Dysfunction and Impaired Cytotoxicity"⟩
def s_plateletDenseGranuleDeficiencyAndBleeding : Entity .process := (⟨"GO:0045055", "regulated exocytosis"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0000233", "platelet"⟩ : Entity .cellType) }
def s_progressiveNeurodegeneration : Entity .phenotype := ⟨"BIOLEAN:chediak_higashi_syndrome.progressive_neurodegeneration", "Progressive Neurodegeneration"⟩
def s_acceleratedPhaseHLHLikeLymphoproliferation : Entity .phenotype := ⟨"BIOLEAN:chediak_higashi_syndrome.accelerated_phase_hlh_like_lymphoproliferation", "Accelerated Phase (HLH-like Lymphoproliferation)"⟩

/-! ## Symptoms and other link targets -/

def p_partialOculocutaneousAlbinism : Entity .phenotype := ⟨"HP:0007443", "Partial albinism"⟩
def p_silveryHair : Entity .phenotype := ⟨"HP:0011358", "Generalized hypopigmentation of hair"⟩
def p_photophobia : Entity .phenotype := ⟨"HP:0000613", "Photophobia"⟩
def p_nystagmus : Entity .phenotype := ⟨"HP:0000639", "Nystagmus"⟩
def p_immunodeficiencyWithRecurrentInfections : Entity .phenotype := ⟨"HP:0002721", "Immunodeficiency"⟩
def p_recurrentInfections : Entity .phenotype := ⟨"HP:0002719", "Recurrent infections"⟩
def p_neutropenia : Entity .phenotype := ⟨"HP:0001875", "Decreased total neutrophil count"⟩
def p_reducedNaturalKillerCellFunction : Entity .phenotype := ⟨"HP:0025808", "Decreased natural killer cell-induced killing of target cells"⟩
def p_giantNeutrophilGranules : Entity .phenotype := ⟨"HP:0032499", "Giant neutrophil granules"⟩
def p_mildBleedingTendency : Entity .phenotype := ⟨"HP:0001892", "Abnormal bleeding"⟩
def p_peripheralNeuropathy : Entity .phenotype := ⟨"HP:0009830", "Peripheral neuropathy"⟩
def p_ataxia : Entity .phenotype := ⟨"HP:0001251", "Ataxia"⟩
def p_parkinsonism : Entity .phenotype := ⟨"HP:0001300", "Parkinsonism"⟩
def p_cognitiveDecline : Entity .phenotype := ⟨"HP:0100543", "Cognitive impairment"⟩
def p_hepatosplenomegaly : Entity .phenotype := ⟨"HP:0001433", "Hepatosplenomegaly"⟩
def p_hemophagocytosisAcceleratedPhase : Entity .phenotype := ⟨"HP:0012156", "Hemophagocytosis"⟩

/-! ## Genes -/

def g_lyst : Entity .gene := ⟨"HGNC:1968", "LYST"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "LYST Loss and Aberrant Lysosome-Related Organelle Biogenesis", target := .phenotype s_lystLossAndAberrantLysosomeRelatedOrganelleBiogenesis, curie := s_lystLossAndAberrantLysosomeRelatedOrganelleBiogenesis.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000775", label := "neutrophil" }, { slot := "biological_processes", curie := "GO:0007040", label := "lysosome organization", modifier := "ABNORMAL" }, { slot := "biological_processes", curie := "GO:0016192", label := "vesicle-mediated transport", modifier := "ABNORMAL" }] },
  { name := "Melanosome Dysfunction and Partial Albinism", target := .phenotype s_melanosomeDysfunctionAndPartialAlbinism, curie := s_melanosomeDysfunctionAndPartialAlbinism.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000148", label := "melanocyte" }, { slot := "biological_processes", curie := "GO:0032438", label := "melanosome organization", modifier := "ABNORMAL" }, { slot := "biological_processes", curie := "GO:0043473", label := "pigmentation", modifier := "DECREASED" }] },
  { name := "Leukocyte Dysfunction and Impaired Cytotoxicity", target := .phenotype s_leukocyteDysfunctionAndImpairedCytotoxicity, curie := s_leukocyteDysfunctionAndImpairedCytotoxicity.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000775", label := "neutrophil" }, { slot := "cell_types", curie := "CL:0000623", label := "natural killer cell" }, { slot := "cell_types", curie := "CL:0000910", label := "cytotoxic T cell" }, { slot := "biological_processes", curie := "GO:0042267", label := "natural killer cell mediated cytotoxicity", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0030593", label := "neutrophil chemotaxis", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0045055", label := "regulated exocytosis", modifier := "DECREASED" }] },
  { name := "Platelet Dense-Granule Deficiency and Bleeding", target := .process s_plateletDenseGranuleDeficiencyAndBleeding, curie := s_plateletDenseGranuleDeficiencyAndBleeding.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000233", label := "platelet" }, { slot := "biological_processes", curie := "GO:0045055", label := "regulated exocytosis", modifier := "DECREASED" }] },
  { name := "Progressive Neurodegeneration", target := .phenotype s_progressiveNeurodegeneration, curie := s_progressiveNeurodegeneration.curie,
    grounding := .undirectedTerm, annotations := [{ slot := "cell_types", curie := "CL:0000540", label := "neuron" }, { slot := "biological_processes", curie := "GO:0007040", label := "lysosome organization", modifier := "ABNORMAL" }] },
  { name := "Accelerated Phase (HLH-like Lymphoproliferation)", target := .phenotype s_acceleratedPhaseHLHLikeLymphoproliferation, curie := s_acceleratedPhaseHLHLikeLymphoproliferation.curie,
    grounding := .relatedTerm, annotations := [{ slot := "cell_types", curie := "CL:0000235", label := "macrophage" }, { slot := "cell_types", curie := "CL:0000910", label := "cytotoxic T cell" }, { slot := "biological_processes", curie := "GO:0006909", label := "phagocytosis", modifier := "INCREASED" }] }
]

def links : List UnsignedLink := [
  { id := "lystLossAndAberrantLysosomeRelatedOrganelleBiogenesis__giantNeutrophilGranules", agent := s_lystLossAndAberrantLysosomeRelatedOrganelleBiogenesis, target := .phenotype p_giantNeutrophilGranules, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 20301751, polarity := .supports, snippet := "the universal feature being the pathognomonic giant granules within leukocytes observed on peripheral blood smear" },
      { pmid := 38774881, polarity := .supports, snippet := "Enlarged granules have been observed in LYST-mutant NK cells (60), cytotoxic T cells (61), B cells and helper T cells, neurons, neutrophils/granulocytes, monocytes/macrophages, fibroblasts, platelets, and pigment-producing cells." }] },
  { id := "lystLossAndAberrantLysosomeRelatedOrganelleBiogenesis__melanosomeDysfunctionAndPartialAlbinism", agent := s_lystLossAndAberrantLysosomeRelatedOrganelleBiogenesis, target := .phenotype s_melanosomeDysfunctionAndPartialAlbinism, targetKind := .step },
  { id := "lystLossAndAberrantLysosomeRelatedOrganelleBiogenesis__leukocyteDysfunctionAndImpairedCytotoxicity", agent := s_lystLossAndAberrantLysosomeRelatedOrganelleBiogenesis, target := .phenotype s_leukocyteDysfunctionAndImpairedCytotoxicity, targetKind := .step },
  { id := "lystLossAndAberrantLysosomeRelatedOrganelleBiogenesis__plateletDenseGranuleDeficiencyAndBleeding", agent := s_lystLossAndAberrantLysosomeRelatedOrganelleBiogenesis, target := .process s_plateletDenseGranuleDeficiencyAndBleeding, targetKind := .step },
  { id := "lystLossAndAberrantLysosomeRelatedOrganelleBiogenesis__progressiveNeurodegeneration", agent := s_lystLossAndAberrantLysosomeRelatedOrganelleBiogenesis, target := .phenotype s_progressiveNeurodegeneration, targetKind := .step },
  { id := "melanosomeDysfunctionAndPartialAlbinism__partialOculocutaneousAlbinism", agent := s_melanosomeDysfunctionAndPartialAlbinism, target := .phenotype p_partialOculocutaneousAlbinism, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 20301751, polarity := .supports, snippet := "Chediak-Higashi syndrome (CHS) is characterized by partial oculocutaneous albinism (OCA)" }] },
  { id := "melanosomeDysfunctionAndPartialAlbinism__silveryHair", agent := s_melanosomeDysfunctionAndPartialAlbinism, target := .phenotype p_silveryHair, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 33329964, polarity := .supports, snippet := "diagnosed with Chediak-Higashi Syndrome based on silvery hair, pathognomonic hair microscopy and giant azurophilic granules in granulocytes" }] },
  { id := "melanosomeDysfunctionAndPartialAlbinism__photophobia", agent := s_melanosomeDysfunctionAndPartialAlbinism, target := .phenotype p_photophobia, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 20301751, polarity := .supports, snippet := "Chediak-Higashi syndrome (CHS) is characterized by partial oculocutaneous albinism (OCA)" }] },
  { id := "melanosomeDysfunctionAndPartialAlbinism__nystagmus", agent := s_melanosomeDysfunctionAndPartialAlbinism, target := .phenotype p_nystagmus, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 20301751, polarity := .supports, snippet := "Chediak-Higashi syndrome (CHS) is characterized by partial oculocutaneous albinism (OCA)" }] },
  { id := "leukocyteDysfunctionAndImpairedCytotoxicity__immunodeficiencyWithRecurrentInfections", agent := s_leukocyteDysfunctionAndImpairedCytotoxicity, target := .phenotype p_immunodeficiencyWithRecurrentInfections, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 38774881, polarity := .supports, snippet := "an autosomal recessive immunodeficiency characterized by defective granule exocytosis, cytotoxicity" },
      { pmid := 20301751, polarity := .supports, snippet := "Chediak-Higashi syndrome (CHS) is characterized by partial oculocutaneous albinism (OCA), immunodeficiency, a mild bleeding tendency" }] },
  { id := "leukocyteDysfunctionAndImpairedCytotoxicity__recurrentInfections", agent := s_leukocyteDysfunctionAndImpairedCytotoxicity, target := .phenotype p_recurrentInfections, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 38774881, polarity := .supports, snippet := "Neutrophils isolated from CHS patients demonstrated delayed chemotactic responses, large and irregular azurophilic granules, and abnormal bactericidal functions (80)." },
      { pmid := 33329964, polarity := .supports, snippet := "a rare, autosomal-recessive disorder characterized by oculocutaneous albinism, recurrent bacterial infections, progressive neurologic abnormalities, coagulation defects" }] },
  { id := "leukocyteDysfunctionAndImpairedCytotoxicity__reducedNaturalKillerCellFunction", agent := s_leukocyteDysfunctionAndImpairedCytotoxicity, target := .phenotype p_reducedNaturalKillerCellFunction, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 38774881, polarity := .supports, snippet := "Chiang et al. reported that enlarged granules failed to polarize to the immune synapse and release their cytotoxic cargo (61)." },
      { pmid := 38774881, polarity := .supports, snippet := "Defective natural killer (NK) cell function is a common feature of CHS." }] },
  { id := "leukocyteDysfunctionAndImpairedCytotoxicity__acceleratedPhaseHLHLikeLymphoproliferation", agent := s_leukocyteDysfunctionAndImpairedCytotoxicity, target := .phenotype s_acceleratedPhaseHLHLikeLymphoproliferation, targetKind := .step },
  { id := "plateletDenseGranuleDeficiencyAndBleeding__mildBleedingTendency", agent := s_plateletDenseGranuleDeficiencyAndBleeding, target := .phenotype p_mildBleedingTendency, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 20301751, polarity := .supports, snippet := "Chediak-Higashi syndrome (CHS) is characterized by partial oculocutaneous albinism (OCA), immunodeficiency, a mild bleeding tendency" }] },
  { id := "progressiveNeurodegeneration__peripheralNeuropathy", agent := s_progressiveNeurodegeneration, target := .phenotype p_peripheralNeuropathy, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 23521865, polarity := .supports, snippet := "affected individuals exhibiting progressive neurodegenerative disease beginning in early adulthood with cognitive decline, parkinsonism, features of spinocerebellar degeneration, and peripheral neuropathy" }] },
  { id := "progressiveNeurodegeneration__ataxia", agent := s_progressiveNeurodegeneration, target := .phenotype p_ataxia, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 20301751, polarity := .supports, snippet := "late adolescent- to adult-onset neurologic manifestations (e.g., learning difficulties, peripheral neuropathy, ataxia, and parkinsonism)" },
      { pmid := 23521865, polarity := .supports, snippet := "affected individuals exhibiting progressive neurodegenerative disease beginning in early adulthood with cognitive decline, parkinsonism, features of spinocerebellar degeneration, and peripheral neuropathy" }] },
  { id := "progressiveNeurodegeneration__parkinsonism", agent := s_progressiveNeurodegeneration, target := .phenotype p_parkinsonism, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 23521865, polarity := .supports, snippet := "affected individuals exhibiting progressive neurodegenerative disease beginning in early adulthood with cognitive decline, parkinsonism, features of spinocerebellar degeneration, and peripheral neuropathy" }] },
  { id := "progressiveNeurodegeneration__cognitiveDecline", agent := s_progressiveNeurodegeneration, target := .phenotype p_cognitiveDecline, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 23521865, polarity := .supports, snippet := "affected individuals exhibiting progressive neurodegenerative disease beginning in early adulthood with cognitive decline, parkinsonism, features of spinocerebellar degeneration, and peripheral neuropathy" }] },
  { id := "acceleratedPhaseHLHLikeLymphoproliferation__hemophagocytosisAcceleratedPhase", agent := s_acceleratedPhaseHLHLikeLymphoproliferation, target := .phenotype p_hemophagocytosisAcceleratedPhase, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 33329964, polarity := .supports, snippet := "a high risk of developing hemophagocytic lymphohistiocytosis characterized by pancytopenia, high fever, and lymphohistiocytic infiltration" }] },
  { id := "acceleratedPhaseHLHLikeLymphoproliferation__hepatosplenomegaly", agent := s_acceleratedPhaseHLHLikeLymphoproliferation, target := .phenotype p_hepatosplenomegaly, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 33329964, polarity := .supports, snippet := "lymphohistiocytic infiltration of liver, spleen, and lymph nodes" },
      { pmid := 38774881, polarity := .supports, snippet := "HLH is caused by defective vesicle trafficking-dependent immune cell apoptosis, leading to marked overactivation of host defenses, bone marrow infiltration, pancytopenia, liver dysfunction, and hepatosplenomegaly" }] }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0008963", "Chediak-Higashi syndrome"⟩
  source := "DisMech Chediak-Higashi_Syndrome.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_partialOculocutaneousAlbinism, p_silveryHair, p_photophobia, p_nystagmus, p_immunodeficiencyWithRecurrentInfections, p_recurrentInfections, p_neutropenia, p_reducedNaturalKillerCellFunction, p_giantNeutrophilGranules, p_mildBleedingTendency, p_peripheralNeuropathy, p_ataxia, p_parkinsonism, p_cognitiveDecline, p_hepatosplenomegaly, p_hemophagocytosisAcceleratedPhase]
  genes := [g_lyst]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.stepsWith .relatedTerm,
    skeleton.sharedIds, skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==
  (6, 1, 0, 3, 1, 1, 0, 16, 0, 1)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (20, 5, 15, 0, 0, 21, 5)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.ChediakHigashiSyndrome
