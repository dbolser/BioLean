import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `hyper-IgE_Recurrent_Infection_Syndrome_4A_Autosomal_Dominant.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.HyperIgeRecurrentInfectionSyndrome4aAutosomalDominant
open BioLean.Disease

/-! ## Steps -/

def s_gp130IL6STDominantNegativeDysfunction : Entity .function := ⟨"GO:0004896", "cytokine receptor activity"⟩
def s_impairedIL6FamilyGp130CytokineSignaling : Entity .phenotype := ⟨"BIOLEAN:hyper_ige_recurrent_infection_syndrome_4a_autosomal_dominant.impaired_il_6_family_gp130_cytokine_signaling", "Impaired IL-6 Family (gp130) Cytokine Signaling"⟩
def s_th2SkewedTh17ImpairedCD4THelperResponse : Entity .phenotype := ⟨"BIOLEAN:hyper_ige_recurrent_infection_syndrome_4a_autosomal_dominant.th2_skewed_th17_impaired_cd4_t_helper_response", "Th2-Skewed, Th17-Impaired CD4 T Helper Response"⟩

/-! ## Symptoms and other link targets -/

def p_elevatedCirculatingIgE : Entity .phenotype := ⟨"HP:0003212", "Increased circulating IgE concentration"⟩
def p_eosinophilia : Entity .phenotype := ⟨"HP:0001880", "Increased total eosinophil count"⟩
def p_eczema : Entity .phenotype := ⟨"HP:0000964", "Eczematoid dermatitis"⟩
def p_recurrentPulmonaryInfections : Entity .phenotype := ⟨"HP:0006532", "Recurrent pneumonia"⟩
def p_bronchiectasis : Entity .phenotype := ⟨"HP:0002110", "Bronchiectasis"⟩
def p_pulmonaryPneumatocele : Entity .phenotype := ⟨"HP:0025419", "Pulmonary pneumatocele"⟩
def p_recurrentCutaneousAbscess : Entity .phenotype := ⟨"HP:0100838", "Recurrent cutaneous abscess formation"⟩
def p_recurrentSinusitis : Entity .phenotype := ⟨"HP:0000246", "Sinusitis"⟩
def p_scoliosis : Entity .phenotype := ⟨"HP:0002650", "Scoliosis"⟩
def p_persistenceOfPrimaryTeeth : Entity .phenotype := ⟨"HP:0006335", "Persistence of primary teeth"⟩
def p_asthma : Entity .phenotype := ⟨"HP:0002099", "Asthma"⟩
def p_jointHypermobility : Entity .phenotype := ⟨"HP:0001382", "Joint hypermobility"⟩

/-! ## Genes -/

def g_il6st : Entity .gene := ⟨"HGNC:6021", "IL6ST"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "gp130 (IL6ST) Dominant-Negative Dysfunction", target := .activity s_gp130IL6STDominantNegativeDysfunction, curie := s_gp130IL6STDominantNegativeDysfunction.curie,
    grounding := .term, annotations := [{ slot := "locations", curie := "UBERON:0000178", label := "blood" }, { slot := "locations", curie := "UBERON:0002048", label := "lung" }, { slot := "locations", curie := "UBERON:0002097", label := "skin of body" }, { slot := "cell_types", curie := "CL:0000738", label := "leukocyte" }, { slot := "cell_types", curie := "CL:0000057", label := "fibroblast" }, { slot := "genes", curie := "hgnc:6021", label := "IL6ST" }, { slot := "molecular_functions", curie := "GO:0004896", label := "cytokine receptor activity", modifier := "DECREASED" }] },
  { name := "Impaired IL-6 Family (gp130) Cytokine Signaling", target := .phenotype s_impairedIL6FamilyGp130CytokineSignaling, curie := s_impairedIL6FamilyGp130CytokineSignaling.curie,
    grounding := .severalTerms, annotations := [{ slot := "locations", curie := "UBERON:0000178", label := "blood" }, { slot := "locations", curie := "UBERON:0002048", label := "lung" }, { slot := "locations", curie := "UBERON:0002481", label := "bone tissue" }, { slot := "locations", curie := "UBERON:0002097", label := "skin of body" }, { slot := "cell_types", curie := "CL:0000738", label := "leukocyte" }, { slot := "cell_types", curie := "CL:0000057", label := "fibroblast" }, { slot := "biological_processes", curie := "GO:0070102", label := "interleukin-6-mediated signaling pathway", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0038165", label := "oncostatin-M-mediated signaling pathway", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0007260", label := "tyrosine phosphorylation of STAT protein", modifier := "DECREASED" }, { slot := "molecular_functions", curie := "GO:0004896", label := "cytokine receptor activity", modifier := "DECREASED" }] },
  { name := "Th2-Skewed, Th17-Impaired CD4 T Helper Response", target := .phenotype s_th2SkewedTh17ImpairedCD4THelperResponse, curie := s_th2SkewedTh17ImpairedCD4THelperResponse.curie,
    grounding := .severalTerms, annotations := [{ slot := "locations", curie := "UBERON:0000178", label := "blood" }, { slot := "locations", curie := "UBERON:0002048", label := "lung" }, { slot := "locations", curie := "UBERON:0002097", label := "skin of body" }, { slot := "cell_types", curie := "CL:0000546", label := "T-helper 2 cell" }, { slot := "cell_types", curie := "CL:0000492", label := "CD4-positive helper T cell" }, { slot := "biological_processes", curie := "GO:0045064", label := "T-helper 2 cell differentiation", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0035745", label := "T-helper 2 cell cytokine production", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0072539", label := "T-helper 17 cell differentiation", modifier := "DECREASED" }] }
]

def links : List UnsignedLink := [
  { id := "gp130IL6STDominantNegativeDysfunction__impairedIL6FamilyGp130CytokineSignaling", agent := s_gp130IL6STDominantNegativeDysfunction, target := .phenotype s_impairedIL6FamilyGp130CytokineSignaling, targetKind := .step, linkType := "DIRECT" },
  { id := "impairedIL6FamilyGp130CytokineSignaling__th2SkewedTh17ImpairedCD4THelperResponse", agent := s_impairedIL6FamilyGp130CytokineSignaling, target := .phenotype s_th2SkewedTh17ImpairedCD4THelperResponse, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "impairedIL6FamilyGp130CytokineSignaling__recurrentPulmonaryInfections", agent := s_impairedIL6FamilyGp130CytokineSignaling, target := .phenotype p_recurrentPulmonaryInfections, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "impairedIL6FamilyGp130CytokineSignaling__recurrentCutaneousAbscess", agent := s_impairedIL6FamilyGp130CytokineSignaling, target := .phenotype p_recurrentCutaneousAbscess, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "impairedIL6FamilyGp130CytokineSignaling__recurrentSinusitis", agent := s_impairedIL6FamilyGp130CytokineSignaling, target := .phenotype p_recurrentSinusitis, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "impairedIL6FamilyGp130CytokineSignaling__scoliosis", agent := s_impairedIL6FamilyGp130CytokineSignaling, target := .phenotype p_scoliosis, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "impairedIL6FamilyGp130CytokineSignaling__persistenceOfPrimaryTeeth", agent := s_impairedIL6FamilyGp130CytokineSignaling, target := .phenotype p_persistenceOfPrimaryTeeth, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "impairedIL6FamilyGp130CytokineSignaling__jointHypermobility", agent := s_impairedIL6FamilyGp130CytokineSignaling, target := .phenotype p_jointHypermobility, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "th2SkewedTh17ImpairedCD4THelperResponse__elevatedCirculatingIgE", agent := s_th2SkewedTh17ImpairedCD4THelperResponse, target := .phenotype p_elevatedCirculatingIgE, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "th2SkewedTh17ImpairedCD4THelperResponse__eczema", agent := s_th2SkewedTh17ImpairedCD4THelperResponse, target := .phenotype p_eczema, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "th2SkewedTh17ImpairedCD4THelperResponse__eosinophilia", agent := s_th2SkewedTh17ImpairedCD4THelperResponse, target := .phenotype p_eosinophilia, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "th2SkewedTh17ImpairedCD4THelperResponse__asthma", agent := s_th2SkewedTh17ImpairedCD4THelperResponse, target := .phenotype p_asthma, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0800131", "hyper-IgE recurrent infection syndrome 4A, autosomal dominant"⟩
  source := "DisMech hyper-IgE_Recurrent_Infection_Syndrome_4A_Autosomal_Dominant.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_elevatedCirculatingIgE, p_eosinophilia, p_eczema, p_recurrentPulmonaryInfections, p_bronchiectasis, p_pulmonaryPneumatocele, p_recurrentCutaneousAbscess, p_recurrentSinusitis, p_scoliosis, p_persistenceOfPrimaryTeeth, p_asthma, p_jointHypermobility]
  genes := [g_il6st]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.stepsWith .relatedTerm,
    skeleton.sharedIds, skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==
  (3, 1, 0, 2, 0, 0, 0, 12, 0, 1)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (12, 2, 10, 0, 0, 0, 12)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.HyperIgeRecurrentInfectionSyndrome4aAutosomalDominant
