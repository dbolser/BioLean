import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `Cholera.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.Cholera
open BioLean.Disease

/-! ## Steps -/

def s_choleraToxinBindingAndUptake : Entity .phenotype := ⟨"BIOLEAN:cholera.cholera_toxin_binding_and_uptake", "Cholera Toxin Binding and Uptake"⟩
def s_eradMediatedCTA1Translocation : Entity .process := (⟨"GO:0036503", "ERAD pathway"⟩ : Entity .process).inCtx { anatomy := some (⟨"UBERON:0002108", "small intestine"⟩ : Entity .anatomy), cellType := some (⟨"CL:0002563", "intestinal epithelial cell"⟩ : Entity .cellType) }
def s_gsADPRibosylation : Entity .process := (⟨"GO:0007189", "adenylate cyclase-activating G protein-coupled receptor signaling pathway"⟩ : Entity .process).inCtx { anatomy := some (⟨"UBERON:0002108", "small intestine"⟩ : Entity .anatomy), cellType := some (⟨"CL:0002563", "intestinal epithelial cell"⟩ : Entity .cellType) }
def s_choleraToxin : Entity .phenotype := ⟨"BIOLEAN:cholera.cholera_toxin", "Cholera Toxin"⟩
def s_increasedCAMP : Entity .phenotype := ⟨"BIOLEAN:cholera.increased_camp", "Increased cAMP"⟩
def s_profuseWateryDiarrhea : Entity .phenotype := ⟨"BIOLEAN:cholera.profuse_watery_diarrhea", "Profuse Watery Diarrhea"⟩
def s_colonizationAndBiofilmFormation : Entity .phenotype := ⟨"BIOLEAN:cholera.colonization_and_biofilm_formation", "Colonization and Biofilm Formation"⟩
def s_accessoryToxinsAndVirulenceFactors : Entity .phenotype := ⟨"BIOLEAN:cholera.accessory_toxins_and_virulence_factors", "Accessory Toxins and Virulence Factors"⟩
def s_hostMetabolicReprogramming : Entity .process := (⟨"GO:0019216", "regulation of lipid metabolic process"⟩ : Entity .process).inCtx { anatomy := some (⟨"UBERON:0002108", "small intestine"⟩ : Entity .anatomy), cellType := some (⟨"CL:0002563", "intestinal epithelial cell"⟩ : Entity .cellType) }

/-! ## Symptoms and other link targets -/

def p_profuseWateryDiarrhea : Entity .phenotype := ⟨"BIOLEAN:cholera.symptom.profuse_watery_diarrhea", "Profuse Watery Diarrhea"⟩
def p_dehydration : Entity .phenotype := ⟨"HP:0001944", "Dehydration"⟩
def p_hypovolemicShock : Entity .phenotype := ⟨"HP:0031274", "Hypovolemic shock"⟩
def p_hypokalemia : Entity .phenotype := ⟨"HP:0002900", "Hypokalemia"⟩
def p_metabolicAcidosis : Entity .phenotype := ⟨"HP:0001942", "Metabolic acidosis"⟩
def p_muscleCramps : Entity .phenotype := ⟨"HP:0003394", "Muscle spasm"⟩
def p_sunkenEyes : Entity .phenotype := ⟨"HP:0000490", "Deeply set eye"⟩
def p_lowBloodPressure : Entity .phenotype := ⟨"HP:0002615", "Hypotension"⟩
def p_tachycardia : Entity .phenotype := ⟨"HP:0001649", "Tachycardia"⟩
def p_acuteKidneyInjury : Entity .phenotype := ⟨"HP:0001919", "Acute kidney injury"⟩

/-! ## Genes -/


/-! ## The skeleton -/

def steps : List Step := [
  { name := "Cholera Toxin Binding and Uptake", target := .phenotype s_choleraToxinBindingAndUptake, curie := s_choleraToxinBindingAndUptake.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0002563", label := "intestinal epithelial cell" }, { slot := "locations", curie := "UBERON:0002108", label := "small intestine" }, { slot := "biological_processes", curie := "GO:0006897", label := "endocytosis" }, { slot := "biological_processes", curie := "GO:0006890", label := "retrograde vesicle-mediated transport, Golgi to endoplasmic reticulum" }] },
  { name := "ERAD-mediated CTA1 Translocation", target := .process s_eradMediatedCTA1Translocation, curie := s_eradMediatedCTA1Translocation.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0002563", label := "intestinal epithelial cell" }, { slot := "locations", curie := "UBERON:0002108", label := "small intestine" }, { slot := "biological_processes", curie := "GO:0036503", label := "ERAD pathway" }] },
  { name := "Gsα ADP-Ribosylation", target := .process s_gsADPRibosylation, curie := s_gsADPRibosylation.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0002563", label := "intestinal epithelial cell" }, { slot := "locations", curie := "UBERON:0002108", label := "small intestine" }, { slot := "biological_processes", curie := "GO:0007189", label := "adenylate cyclase-activating G protein-coupled receptor signaling pathway" }] },
  { name := "Cholera Toxin", target := .phenotype s_choleraToxin, curie := s_choleraToxin.curie,
    grounding := .noTerm, annotations := [{ slot := "cell_types", curie := "CL:0002563", label := "intestinal epithelial cell" }, { slot := "locations", curie := "UBERON:0002108", label := "small intestine" }] },
  { name := "Increased cAMP", target := .phenotype s_increasedCAMP, curie := s_increasedCAMP.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0002563", label := "intestinal epithelial cell" }, { slot := "locations", curie := "UBERON:0002108", label := "small intestine" }, { slot := "biological_processes", curie := "GO:0141156", label := "cAMP/PKA signal transduction" }, { slot := "biological_processes", curie := "GO:1902476", label := "chloride transmembrane transport" }] },
  { name := "Profuse Watery Diarrhea", target := .phenotype s_profuseWateryDiarrhea, curie := s_profuseWateryDiarrhea.curie,
    grounding := .noTerm, annotations := [{ slot := "locations", curie := "UBERON:0002108", label := "small intestine" }] },
  { name := "Colonization and Biofilm Formation", target := .phenotype s_colonizationAndBiofilmFormation, curie := s_colonizationAndBiofilmFormation.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0002563", label := "intestinal epithelial cell" }, { slot := "locations", curie := "UBERON:0002108", label := "small intestine" }, { slot := "biological_processes", curie := "GO:0042710", label := "biofilm formation" }, { slot := "biological_processes", curie := "GO:0044406", label := "adhesion of symbiont to host" }] },
  { name := "Accessory Toxins and Virulence Factors", target := .phenotype s_accessoryToxinsAndVirulenceFactors, curie := s_accessoryToxinsAndVirulenceFactors.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0002563", label := "intestinal epithelial cell" }, { slot := "locations", curie := "UBERON:0002108", label := "small intestine" }, { slot := "biological_processes", curie := "GO:0031640", label := "killing of cells of another organism" }, { slot := "biological_processes", curie := "GO:0120193", label := "tight junction organization" }] },
  { name := "Host Metabolic Reprogramming", target := .process s_hostMetabolicReprogramming, curie := s_hostMetabolicReprogramming.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0002563", label := "intestinal epithelial cell" }, { slot := "locations", curie := "UBERON:0002108", label := "small intestine" }, { slot := "biological_processes", curie := "GO:0019216", label := "regulation of lipid metabolic process" }] }
]

def links : List UnsignedLink := [
  { id := "choleraToxinBindingAndUptake__eradMediatedCTA1Translocation", agent := s_choleraToxinBindingAndUptake, target := .process s_eradMediatedCTA1Translocation, targetKind := .step },
  { id := "eradMediatedCTA1Translocation__gsADPRibosylation", agent := s_eradMediatedCTA1Translocation, target := .process s_gsADPRibosylation, targetKind := .step },
  { id := "gsADPRibosylation__increasedCAMP", agent := s_gsADPRibosylation, target := .phenotype s_increasedCAMP, targetKind := .step },
  { id := "choleraToxin__increasedCAMP", agent := s_choleraToxin, target := .phenotype s_increasedCAMP, targetKind := .step },
  { id := "choleraToxin__hostMetabolicReprogramming", agent := s_choleraToxin, target := .process s_hostMetabolicReprogramming, targetKind := .step,
    candidates := [
      { pmid := 37022166, polarity := .supports, snippet := "the catalytic activity of CT also alters host intestinal metabolism, which promotes the growth of V. cholerae during infection through the acquisition of host-derived nutrients" },
      { pmid := 42262925, polarity := .supports, snippet := "CT-induced disease leads to the upregulation of mammalian lactate dehydrogenase A (LDHA), an enzyme that catalyzes the conversion of pyruvate to L-lactate, in small intestinal epithelial cells" }] },
  { id := "increasedCAMP__profuseWateryDiarrhea", agent := s_increasedCAMP, target := .phenotype s_profuseWateryDiarrhea, targetKind := .step },
  { id := "hostMetabolicReprogramming__colonizationAndBiofilmFormation", agent := s_hostMetabolicReprogramming, target := .phenotype s_colonizationAndBiofilmFormation, targetKind := .step,
    candidates := [
      { pmid := 42262925, polarity := .supports, snippet := "Cholera toxin (CT) promotes Vibrio cholerae colonization by altering gut metabolism to favor pathogen growth." }] }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0015766", "cholera"⟩
  source := "DisMech Cholera.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_profuseWateryDiarrhea, p_dehydration, p_hypovolemicShock, p_hypokalemia, p_metabolicAcidosis, p_muscleCramps, p_sunkenEyes, p_lowBloodPressure, p_tachycardia, p_acuteKidneyInjury]
  genes := []
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.sharedIds,
    skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==
  (9, 3, 2, 4, 0, 0, 10, 1, 0)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (7, 7, 0, 0, 0, 3, 5)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.Cholera
