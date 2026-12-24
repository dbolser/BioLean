import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `Hepatic_Veno-occlusive_Disease-Immunodeficiency_Syndrome.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.HepaticVenoOcclusiveDiseaseImmunodeficiencySyndrome
open BioLean.Disease

/-! ## Steps -/

def s_sp110LossOfFunction : Entity .phenotype := ⟨"BIOLEAN:hepatic_veno_occlusive_disease_immunodeficiency_syndrome.sp110_loss_of_function", "SP110 loss of function"⟩
def s_defectiveAdaptiveImmuneMaturation : Entity .phenotype := ⟨"BIOLEAN:hepatic_veno_occlusive_disease_immunodeficiency_syndrome.defective_adaptive_immune_maturation", "Defective adaptive immune maturation"⟩
def s_combinedImmunodeficiencyWithImpairedPathogenControl : Entity .process := ⟨"GO:0006955", "immune response"⟩
def s_opportunisticPulmonaryInfectionSusceptibility : Entity .phenotype := ⟨"BIOLEAN:hepatic_veno_occlusive_disease_immunodeficiency_syndrome.opportunistic_pulmonary_infection_susceptibility", "Opportunistic pulmonary infection susceptibility"⟩
def s_hepaticSinusoidalAndTerminalVenularOcclusion : Entity .phenotype := ⟨"BIOLEAN:hepatic_veno_occlusive_disease_immunodeficiency_syndrome.hepatic_sinusoidal_and_terminal_venular_occlusion", "Hepatic sinusoidal and terminal venular occlusion"⟩
def s_hepaticStellateCellActivationAndFibroticRemodeling : Entity .phenotype := ⟨"BIOLEAN:hepatic_veno_occlusive_disease_immunodeficiency_syndrome.hepatic_stellate_cell_activation_and_fibrotic_remodeling", "Hepatic stellate cell activation and fibrotic remodeling"⟩
def s_progressiveHepaticFibrosisAndOrganDysfunction : Entity .phenotype := ⟨"BIOLEAN:hepatic_veno_occlusive_disease_immunodeficiency_syndrome.progressive_hepatic_fibrosis_and_organ_dysfunction", "Progressive hepatic fibrosis and organ dysfunction"⟩

/-! ## Symptoms and other link targets -/

def p_combinedImmunodeficiency : Entity .phenotype := ⟨"HP:0005387", "Combined immunodeficiency"⟩
def p_hypogammaglobulinemia : Entity .phenotype := ⟨"HP:0004313", "Decreased circulating immunoglobulin concentration"⟩
def p_hepatomegaly : Entity .phenotype := ⟨"HP:0002240", "Hepatomegaly"⟩
def p_acuteHepaticFailure : Entity .phenotype := ⟨"HP:0006554", "Acute hepatic failure"⟩
def p_ascites : Entity .phenotype := ⟨"HP:0001541", "Ascites"⟩
def p_pneumocystisJiroveciiPneumonia : Entity .phenotype := ⟨"HP:0020102", "Pneumocystis jirovecii pneumonia"⟩

/-! ## Genes -/

def g_sp110 : Entity .gene := ⟨"HGNC:5401", "SP110"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "SP110 loss of function", target := .phenotype s_sp110LossOfFunction, curie := s_sp110LossOfFunction.curie,
    grounding := .noTerm, annotations := [{ slot := "genes", curie := "hgnc:5401", label := "SP110" }] },
  { name := "Defective adaptive immune maturation", target := .phenotype s_defectiveAdaptiveImmuneMaturation, curie := s_defectiveAdaptiveImmuneMaturation.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000084", label := "T cell" }, { slot := "cell_types", curie := "CL:0000236", label := "B cell" }, { slot := "biological_processes", curie := "GO:0030183", label := "B cell differentiation" }, { slot := "biological_processes", curie := "GO:0002250", label := "adaptive immune response" }] },
  { name := "Combined immunodeficiency with impaired pathogen control", target := .process s_combinedImmunodeficiencyWithImpairedPathogenControl, curie := s_combinedImmunodeficiencyWithImpairedPathogenControl.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0006955", label := "immune response" }] },
  { name := "Opportunistic pulmonary infection susceptibility", target := .phenotype s_opportunisticPulmonaryInfectionSusceptibility, curie := s_opportunisticPulmonaryInfectionSusceptibility.curie,
    grounding := .relatedTerm, annotations := [{ slot := "locations", curie := "UBERON:0002048", label := "lung" }, { slot := "biological_processes", curie := "GO:0006955", label := "immune response" }] },
  { name := "Hepatic sinusoidal and terminal venular occlusion", target := .phenotype s_hepaticSinusoidalAndTerminalVenularOcclusion, curie := s_hepaticSinusoidalAndTerminalVenularOcclusion.curie,
    grounding := .noTerm, annotations := [{ slot := "locations", curie := "UBERON:0002107", label := "liver" }] },
  { name := "Hepatic stellate cell activation and fibrotic remodeling", target := .phenotype s_hepaticStellateCellActivationAndFibroticRemodeling, curie := s_hepaticStellateCellActivationAndFibroticRemodeling.curie,
    grounding := .noTerm, annotations := [{ slot := "locations", curie := "UBERON:0002107", label := "liver" }, { slot := "cell_types", curie := "CL:0000632", label := "hepatic stellate cell" }] },
  { name := "Progressive hepatic fibrosis and organ dysfunction", target := .phenotype s_progressiveHepaticFibrosisAndOrganDysfunction, curie := s_progressiveHepaticFibrosisAndOrganDysfunction.curie,
    grounding := .noTerm, annotations := [{ slot := "locations", curie := "UBERON:0002107", label := "liver" }] }
]

def links : List UnsignedLink := [
  { id := "sp110LossOfFunction__defectiveAdaptiveImmuneMaturation", agent := s_sp110LossOfFunction, target := .phenotype s_defectiveAdaptiveImmuneMaturation, targetKind := .step },
  { id := "sp110LossOfFunction__hepaticSinusoidalAndTerminalVenularOcclusion", agent := s_sp110LossOfFunction, target := .phenotype s_hepaticSinusoidalAndTerminalVenularOcclusion, targetKind := .step },
  { id := "defectiveAdaptiveImmuneMaturation__combinedImmunodeficiencyWithImpairedPathogenControl", agent := s_defectiveAdaptiveImmuneMaturation, target := .process s_combinedImmunodeficiencyWithImpairedPathogenControl, targetKind := .step },
  { id := "combinedImmunodeficiencyWithImpairedPathogenControl__opportunisticPulmonaryInfectionSusceptibility", agent := s_combinedImmunodeficiencyWithImpairedPathogenControl, target := .phenotype s_opportunisticPulmonaryInfectionSusceptibility, targetKind := .step },
  { id := "opportunisticPulmonaryInfectionSusceptibility__pneumocystisJiroveciiPneumonia", agent := s_opportunisticPulmonaryInfectionSusceptibility, target := .phenotype p_pneumocystisJiroveciiPneumonia, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 22982295, polarity := .supports, snippet := "broncho-alveolar lavage detected Pneumocystis jiroveci." }] },
  { id := "hepaticSinusoidalAndTerminalVenularOcclusion__hepaticStellateCellActivationAndFibroticRemodeling", agent := s_hepaticSinusoidalAndTerminalVenularOcclusion, target := .phenotype s_hepaticStellateCellActivationAndFibroticRemodeling, targetKind := .step },
  { id := "hepaticStellateCellActivationAndFibroticRemodeling__progressiveHepaticFibrosisAndOrganDysfunction", agent := s_hepaticStellateCellActivationAndFibroticRemodeling, target := .phenotype s_progressiveHepaticFibrosisAndOrganDysfunction, targetKind := .step }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0009338", "hepatic veno-occlusive disease-immunodeficiency syndrome"⟩
  source := "DisMech Hepatic_Veno-occlusive_Disease-Immunodeficiency_Syndrome.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_combinedImmunodeficiency, p_hypogammaglobulinemia, p_hepatomegaly, p_acuteHepaticFailure, p_ascites, p_pneumocystisJiroveciiPneumonia]
  genes := [g_sp110]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.stepsWith .relatedTerm,
    skeleton.sharedIds, skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==
  (7, 1, 4, 1, 0, 1, 0, 6, 0, 1)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (7, 6, 1, 0, 0, 1, 6)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.HepaticVenoOcclusiveDiseaseImmunodeficiencySyndrome
