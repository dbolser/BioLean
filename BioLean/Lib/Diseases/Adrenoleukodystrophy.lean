import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `adrenoleukodystrophy.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.Adrenoleukodystrophy
open BioLean.Disease

/-! ## Steps -/

def s_abcd1MediatedPeroxisomalFattyAcidTransportDefect : Entity .phenotype := ⟨"BIOLEAN:adrenoleukodystrophy.abcd1_mediated_peroxisomal_fatty_acid_transport_defect", "ABCD1-mediated peroxisomal fatty acid transport defect"⟩
def s_veryLongChainFattyAcidAccumulation : Entity .chemical := ⟨"CHEBI:27283", "very long-chain fatty acid"⟩
def s_oxidativeStress : Entity .process := ⟨"GO:0006979", "response to oxidative stress"⟩
def s_astrocyteMetabolicAndInflammatoryDysfunction : Entity .process := (⟨"GO:0006954", "inflammatory response"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0000127", "astrocyte"⟩ : Entity .cellType) }
def s_bloodBrainBarrierDysfunction : Entity .phenotype := ⟨"BIOLEAN:adrenoleukodystrophy.blood_brain_barrier_dysfunction", "Blood-brain barrier dysfunction"⟩
def s_microglialAndMacrophageActivation : Entity .phenotype := ⟨"BIOLEAN:adrenoleukodystrophy.microglial_and_macrophage_activation", "Microglial and macrophage activation"⟩
def s_inflammatoryCerebralDemyelination : Entity .phenotype := ⟨"BIOLEAN:adrenoleukodystrophy.inflammatory_cerebral_demyelination", "Inflammatory cerebral demyelination"⟩
def s_adrenomyeloneuropathySpinalCordAxonopathy : Entity .phenotype := ⟨"BIOLEAN:adrenoleukodystrophy.adrenomyeloneuropathy_spinal_cord_axonopathy", "Adrenomyeloneuropathy spinal cord axonopathy"⟩
def s_adrenocorticalDysfunction : Entity .phenotype := ⟨"BIOLEAN:adrenoleukodystrophy.adrenocortical_dysfunction", "Adrenocortical dysfunction"⟩
def s_gonadalDysfunction : Entity .phenotype := ⟨"BIOLEAN:adrenoleukodystrophy.gonadal_dysfunction", "Gonadal dysfunction"⟩

/-! ## Symptoms and other link targets -/

def p_progressiveSpasticParaplegiaAMN : Entity .phenotype := ⟨"HP:0007020", "Progressive spastic paraplegia"⟩
def p_bladderAndBowelDysfunctionAMN : Entity .phenotype := ⟨"HP:0000020", "Urinary incontinence"⟩
def p_adrenalInsufficiency : Entity .phenotype := ⟨"HP:0000846", "Adrenal insufficiency"⟩
def p_hyperpigmentationOfTheSkin : Entity .phenotype := ⟨"HP:0000953", "Hyperpigmentation of the skin"⟩
def p_weightLoss : Entity .phenotype := ⟨"HP:0001824", "Weight loss"⟩
def p_anorexia : Entity .phenotype := ⟨"HP:0002039", "Anorexia"⟩
def p_cnsDemyelination : Entity .phenotype := ⟨"HP:0007305", "CNS demyelination"⟩
def p_cerebralWhiteMatterLesions : Entity .phenotype := ⟨"HP:0002500", "Abnormal cerebral white matter morphology"⟩
def p_hypogonadism : Entity .phenotype := ⟨"HP:0000135", "Hypogonadism"⟩
def p_leukoencephalopathy : Entity .phenotype := ⟨"HP:0002352", "Leukoencephalopathy"⟩
def p_behavioralAbnormality : Entity .phenotype := ⟨"HP:0000708", "Atypical behavior"⟩
def p_cognitiveImpairment : Entity .phenotype := ⟨"HP:0100543", "Cognitive impairment"⟩
def p_visualLoss : Entity .phenotype := ⟨"HP:0000572", "Visual loss"⟩
def p_progressiveMyelopathy : Entity .phenotype := ⟨"HP:0002196", "Myelopathy"⟩
def p_peripheralNeuropathy : Entity .phenotype := ⟨"HP:0009830", "Peripheral neuropathy"⟩
def o_csfChitotriosidaseActivity : Entity .phenotype := ⟨"BIOLEAN:adrenoleukodystrophy.biochemical.csf_chitotriosidase_activity", "CSF Chitotriosidase Activity"⟩
def o_cortisol : Entity .chemical := ⟨"CHEBI:17650", "cortisol"⟩
def o_acth : Entity .chemical := ⟨"CHEBI:3892", "corticotropin"⟩

/-! ## Genes -/

def g_abcd1 : Entity .gene := ⟨"HGNC:61", "ABCD1"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "ABCD1-mediated peroxisomal fatty acid transport defect", target := .phenotype s_abcd1MediatedPeroxisomalFattyAcidTransportDefect, curie := s_abcd1MediatedPeroxisomalFattyAcidTransportDefect.curie,
    grounding := .severalTerms, annotations := [{ slot := "genes", curie := "hgnc:61", label := "ABCD1" }, { slot := "molecular_functions", curie := "GO:0015607", label := "ABC-type fatty-acyl-CoA transporter activity", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0015908", label := "fatty acid transport", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0006635", label := "fatty acid beta-oxidation", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0000038", label := "very long-chain fatty acid metabolic process", modifier := "DECREASED" }, { slot := "cellular_components", curie := "GO:0005777", label := "peroxisome" }, { slot := "chemical_entities", curie := "CHEBI:27283", label := "very long-chain fatty acid", modifier := "INCREASED" }] },
  { name := "Very long-chain fatty acid accumulation", target := .amount s_veryLongChainFattyAcidAccumulation, curie := s_veryLongChainFattyAcidAccumulation.curie,
    grounding := .term, annotations := [{ slot := "chemical_entities", curie := "CHEBI:27283", label := "very long-chain fatty acid", modifier := "INCREASED" }] },
  { name := "Oxidative stress", target := .process s_oxidativeStress, curie := s_oxidativeStress.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0006979", label := "response to oxidative stress", modifier := "INCREASED" }] },
  { name := "Astrocyte metabolic and inflammatory dysfunction", target := .process s_astrocyteMetabolicAndInflammatoryDysfunction, curie := s_astrocyteMetabolicAndInflammatoryDysfunction.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000127", label := "astrocyte" }, { slot := "biological_processes", curie := "GO:0006954", label := "inflammatory response", modifier := "INCREASED" }] },
  { name := "Blood-brain barrier dysfunction", target := .phenotype s_bloodBrainBarrierDysfunction, curie := s_bloodBrainBarrierDysfunction.curie,
    grounding := .undirectedTerm, annotations := [{ slot := "biological_processes", curie := "GO:0030198", label := "extracellular matrix organization", modifier := "DYSREGULATED" }] },
  { name := "Microglial and macrophage activation", target := .phenotype s_microglialAndMacrophageActivation, curie := s_microglialAndMacrophageActivation.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000129", label := "microglial cell" }, { slot := "cell_types", curie := "CL:0000235", label := "macrophage" }, { slot := "biological_processes", curie := "GO:0001774", label := "microglial cell activation", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0042116", label := "macrophage activation", modifier := "INCREASED" }] },
  { name := "Inflammatory cerebral demyelination", target := .phenotype s_inflammatoryCerebralDemyelination, curie := s_inflammatoryCerebralDemyelination.curie,
    grounding := .severalTerms, annotations := [{ slot := "locations", curie := "UBERON:0002437", label := "cerebral hemisphere white matter" }, { slot := "cell_types", curie := "CL:0000128", label := "oligodendrocyte" }, { slot := "cell_types", curie := "CL:0000129", label := "microglial cell" }, { slot := "cell_types", curie := "CL:0000794", label := "CD8-positive, alpha-beta cytotoxic T cell" }, { slot := "biological_processes", curie := "GO:0006954", label := "inflammatory response", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0008366", label := "axon ensheathment", modifier := "DECREASED" }] },
  { name := "Adrenomyeloneuropathy spinal cord axonopathy", target := .phenotype s_adrenomyeloneuropathySpinalCordAxonopathy, curie := s_adrenomyeloneuropathySpinalCordAxonopathy.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Adrenocortical dysfunction", target := .phenotype s_adrenocorticalDysfunction, curie := s_adrenocorticalDysfunction.curie,
    grounding := .severalTerms, annotations := [{ slot := "locations", curie := "UBERON:0001235", label := "adrenal cortex" }, { slot := "biological_processes", curie := "GO:0035929", label := "steroid hormone secretion", modifier := "DECREASED" }, { slot := "chemical_entities", curie := "CHEBI:17650", label := "cortisol", modifier := "DECREASED" }] },
  { name := "Gonadal dysfunction", target := .phenotype s_gonadalDysfunction, curie := s_gonadalDysfunction.curie,
    grounding := .noTerm, annotations := [] }
]

def links : List UnsignedLink := [
  { id := "abcd1MediatedPeroxisomalFattyAcidTransportDefect__veryLongChainFattyAcidAccumulation", agent := s_abcd1MediatedPeroxisomalFattyAcidTransportDefect, target := .amount s_veryLongChainFattyAcidAccumulation, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 26427835, polarity := .supports, snippet := "Mediated by elevated concentrations of very long chain fatty acids, the disease may manifest as central nervous system demyelination, primary hypoadrenalism, and/or primary hypogonadism." }] },
  { id := "veryLongChainFattyAcidAccumulation__oxidativeStress", agent := s_veryLongChainFattyAcidAccumulation, target := .process s_oxidativeStress, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 35463999, polarity := .supports, snippet := "research showed that VLCFA could induce oxidative stress and inflammation, leading to damage." }] },
  { id := "veryLongChainFattyAcidAccumulation__inflammatoryCerebralDemyelination", agent := s_veryLongChainFattyAcidAccumulation, target := .phenotype s_inflammatoryCerebralDemyelination, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 26427835, polarity := .supports, snippet := "Mediated by elevated concentrations of very long chain fatty acids, the disease may manifest as central nervous system demyelination" }] },
  { id := "veryLongChainFattyAcidAccumulation__adrenomyeloneuropathySpinalCordAxonopathy", agent := s_veryLongChainFattyAcidAccumulation, target := .phenotype s_adrenomyeloneuropathySpinalCordAxonopathy, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 20301491, polarity := .supports, snippet := "AMN is characterized by leg weakness, spasticity, clumsy gait, pain, and bladder and bowel dysfunction" }] },
  { id := "veryLongChainFattyAcidAccumulation__adrenocorticalDysfunction", agent := s_veryLongChainFattyAcidAccumulation, target := .phenotype s_adrenocorticalDysfunction, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 26427835, polarity := .supports, snippet := "Mediated by elevated concentrations of very long chain fatty acids, the disease may manifest as central nervous system demyelination, primary hypoadrenalism" }] },
  { id := "veryLongChainFattyAcidAccumulation__gonadalDysfunction", agent := s_veryLongChainFattyAcidAccumulation, target := .phenotype s_gonadalDysfunction, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 26427835, polarity := .supports, snippet := "Mediated by elevated concentrations of very long chain fatty acids, the disease may manifest as central nervous system demyelination, primary hypoadrenalism, and/or primary hypogonadism." }] },
  { id := "oxidativeStress__astrocyteMetabolicAndInflammatoryDysfunction", agent := s_oxidativeStress, target := .process s_astrocyteMetabolicAndInflammatoryDysfunction, targetKind := .step, linkType := "DIRECT" },
  { id := "oxidativeStress__adrenomyeloneuropathySpinalCordAxonopathy", agent := s_oxidativeStress, target := .phenotype s_adrenomyeloneuropathySpinalCordAxonopathy, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 24316281, polarity := .supports, snippet := "Cell autonomous processes such as oxidative stress and energy shortage in axons as well as non-cell autonomous processes involving axon-glial interactions seem pertinent to the dying-back axonopathy." }] },
  { id := "astrocyteMetabolicAndInflammatoryDysfunction__bloodBrainBarrierDysfunction", agent := s_astrocyteMetabolicAndInflammatoryDysfunction, target := .phenotype s_bloodBrainBarrierDysfunction, targetKind := .step, linkType := "DIRECT" },
  { id := "bloodBrainBarrierDysfunction__microglialAndMacrophageActivation", agent := s_bloodBrainBarrierDysfunction, target := .phenotype s_microglialAndMacrophageActivation, targetKind := .step, linkType := "DIRECT" },
  { id := "microglialAndMacrophageActivation__inflammatoryCerebralDemyelination", agent := s_microglialAndMacrophageActivation, target := .phenotype s_inflammatoryCerebralDemyelination, targetKind := .step, linkType := "DIRECT" },
  { id := "inflammatoryCerebralDemyelination__cnsDemyelination", agent := s_inflammatoryCerebralDemyelination, target := .phenotype p_cnsDemyelination, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 26427835, polarity := .supports, snippet := "This devastating phenotype is characterized by rapidly progressive central nervous demyelination" }] },
  { id := "inflammatoryCerebralDemyelination__cerebralWhiteMatterLesions", agent := s_inflammatoryCerebralDemyelination, target := .phenotype p_cerebralWhiteMatterLesions, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 26427835, polarity := .supports, snippet := "Radiographic changes generally precede clinical neurologic disease by several years in childhood cALD and are characterized by symmetric, expanding white matter lesions." }] },
  { id := "inflammatoryCerebralDemyelination__csfChitotriosidaseActivity", agent := s_inflammatoryCerebralDemyelination, target := .phenotype o_csfChitotriosidaseActivity, targetKind := .other, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 26427835, polarity := .supports, snippet := "CSF chitotriosidase levels, a known inflammatory marker correlating with outcomes following transplantation." }] },
  { id := "adrenomyeloneuropathySpinalCordAxonopathy__progressiveSpasticParaplegiaAMN", agent := s_adrenomyeloneuropathySpinalCordAxonopathy, target := .phenotype p_progressiveSpasticParaplegiaAMN, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 20301491, polarity := .supports, snippet := "AMN is characterized by leg weakness, spasticity, clumsy gait, pain, and bladder and bowel dysfunction" }] },
  { id := "adrenomyeloneuropathySpinalCordAxonopathy__bladderAndBowelDysfunctionAMN", agent := s_adrenomyeloneuropathySpinalCordAxonopathy, target := .phenotype p_bladderAndBowelDysfunctionAMN, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 20301491, polarity := .supports, snippet := "AMN is characterized by leg weakness, spasticity, clumsy gait, pain, and bladder and bowel dysfunction" }] },
  { id := "adrenocorticalDysfunction__adrenalInsufficiency", agent := s_adrenocorticalDysfunction, target := .phenotype p_adrenalInsufficiency, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 26427835, polarity := .supports, snippet := "Mediated by elevated concentrations of very long chain fatty acids, the disease may manifest as central nervous system demyelination, primary hypoadrenalism" }] },
  { id := "adrenocorticalDysfunction__cortisol", agent := s_adrenocorticalDysfunction, target := .amount o_cortisol, targetKind := .other, linkType := "DIRECT",
    candidates := [
      { pmid := 32101828, polarity := .supports, snippet := "Endocrinological examination showed low serum cortisol" }] },
  { id := "adrenocorticalDysfunction__acth", agent := s_adrenocorticalDysfunction, target := .amount o_acth, targetKind := .other, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 32101828, polarity := .supports, snippet := "with high plasma ACTH" }] },
  { id := "adrenocorticalDysfunction__hyperpigmentationOfTheSkin", agent := s_adrenocorticalDysfunction, target := .phenotype p_hyperpigmentationOfTheSkin, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 32101828, polarity := .supports, snippet := "anorexia, weight loss, and skin pigmentation from 18 years of age." }] },
  { id := "adrenocorticalDysfunction__weightLoss", agent := s_adrenocorticalDysfunction, target := .phenotype p_weightLoss, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 32101828, polarity := .supports, snippet := "At first visit, his weight had decreased by 12 kg from 57 kg when he was 15 years old." }] },
  { id := "adrenocorticalDysfunction__anorexia", agent := s_adrenocorticalDysfunction, target := .phenotype p_anorexia, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 32101828, polarity := .supports, snippet := "anorexia, weight loss, and skin pigmentation from 18 years of age." }] },
  { id := "gonadalDysfunction__hypogonadism", agent := s_gonadalDysfunction, target := .phenotype p_hypogonadism, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 26427835, polarity := .supports, snippet := "Mediated by elevated concentrations of very long chain fatty acids, the disease may manifest as central nervous system demyelination, primary hypoadrenalism, and/or primary hypogonadism." }] }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0018544", "adrenoleukodystrophy"⟩
  source := "DisMech adrenoleukodystrophy.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_progressiveSpasticParaplegiaAMN, p_bladderAndBowelDysfunctionAMN, p_adrenalInsufficiency, p_hyperpigmentationOfTheSkin, p_weightLoss, p_anorexia, p_cnsDemyelination, p_cerebralWhiteMatterLesions, p_hypogonadism, p_leukoencephalopathy, p_behavioralAbnormality, p_cognitiveImpairment, p_visualLoss, p_progressiveMyelopathy, p_peripheralNeuropathy]
  genes := [g_abcd1]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.stepsWith .relatedTerm,
    skeleton.sharedIds, skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==
  (10, 3, 2, 4, 1, 0, 0, 15, 0, 1)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (23, 11, 9, 3, 0, 19, 4)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.Adrenoleukodystrophy
