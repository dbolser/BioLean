import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `Gaucher_Disease.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.GaucherDisease
open BioLean.Disease

/-! ## Steps -/

def s_gba1Mutation : Entity .phenotype := ⟨"BIOLEAN:gaucher_disease.gba1_mutation", "GBA1 Mutation"⟩
def s_glucocerebrosidaseDeficiency : Entity .function := ⟨"GO:0004348", "glucosylceramidase activity"⟩
def s_impairedSphingolipidCatabolism : Entity .process := ⟨"GO:0030149", "sphingolipid catabolic process"⟩
def s_glucocerebrosideAccumulationInMacrophages : Entity .phenotype := ⟨"BIOLEAN:gaucher_disease.glucocerebroside_accumulation_in_macrophages", "Glucocerebroside Accumulation in Macrophages"⟩
def s_gaucherCellFormation : Entity .process := (⟨"GO:0042116", "macrophage activation"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0000235", "macrophage"⟩ : Entity .cellType) }
def s_visceralReticuloendothelialInfiltration : Entity .phenotype := ⟨"BIOLEAN:gaucher_disease.visceral_reticuloendothelial_infiltration", "Visceral Reticuloendothelial Infiltration"⟩
def s_boneMarrowInfiltration : Entity .process := (⟨"GO:0030097", "hemopoiesis"⟩ : Entity .process).inCtx { anatomy := some (⟨"UBERON:0002371", "bone marrow"⟩ : Entity .anatomy) }
def s_macrophageInflammatoryMediatorRelease : Entity .phenotype := ⟨"BIOLEAN:gaucher_disease.macrophage_inflammatory_mediator_release", "Macrophage Inflammatory Mediator Release"⟩
def s_glucosylsphingosineAccumulation : Entity .phenotype := ⟨"BIOLEAN:gaucher_disease.glucosylsphingosine_accumulation", "Glucosylsphingosine Accumulation"⟩
def s_boneRemodelingImbalance : Entity .phenotype := ⟨"BIOLEAN:gaucher_disease.bone_remodeling_imbalance", "Bone Remodeling Imbalance"⟩
def s_neuronalGlycosphingolipidAccumulation : Entity .phenotype := ⟨"BIOLEAN:gaucher_disease.neuronal_glycosphingolipid_accumulation", "Neuronal Glycosphingolipid Accumulation"⟩
def s_neuroinflammation : Entity .process := (⟨"GO:0150076", "neuroinflammatory response"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0000129", "microglial cell"⟩ : Entity .cellType) }
def s_neuronalDysfunctionAndLoss : Entity .phenotype := ⟨"BIOLEAN:gaucher_disease.neuronal_dysfunction_and_loss", "Neuronal Dysfunction and Loss"⟩
def s_gba1AssociatedAlphaSynucleinProteostasis : Entity .phenotype := ⟨"BIOLEAN:gaucher_disease.gba1_associated_alpha_synuclein_proteostasis", "GBA1-Associated Alpha-Synuclein Proteostasis"⟩
def s_splenicSequestration : Entity .phenotype := ⟨"BIOLEAN:gaucher_disease.splenic_sequestration", "Splenic Sequestration"⟩
def s_complementC5aR1Activation : Entity .phenotype := ⟨"BIOLEAN:gaucher_disease.complement_c5ar1_activation", "Complement C5aR1 Activation"⟩
def s_increasedGlucosylceramideSynthesis : Entity .phenotype := ⟨"BIOLEAN:gaucher_disease.increased_glucosylceramide_synthesis", "Increased Glucosylceramide Synthesis"⟩
def s_lysolipidReactiveBCellStimulation : Entity .phenotype := ⟨"BIOLEAN:gaucher_disease.lysolipid_reactive_b_cell_stimulation", "Lysolipid-Reactive B-Cell Stimulation"⟩
def s_boneInfarction : Entity .phenotype := ⟨"BIOLEAN:gaucher_disease.bone_infarction", "Bone Infarction"⟩
def s_mincleDependentLipidSensing : Entity .phenotype := ⟨"BIOLEAN:gaucher_disease.mincle_dependent_lipid_sensing", "Mincle-Dependent Lipid Sensing"⟩
def s_stromalInflammatorySecretome : Entity .phenotype := ⟨"BIOLEAN:gaucher_disease.stromal_inflammatory_secretome", "Stromal Inflammatory Secretome"⟩

/-! ## Symptoms and other link targets -/

def p_hepatomegaly : Entity .phenotype := ⟨"HP:0002240", "Hepatomegaly"⟩
def p_splenomegaly : Entity .phenotype := ⟨"HP:0001744", "Splenomegaly"⟩
def p_thrombocytopenia : Entity .phenotype := ⟨"HP:0001873", "Thrombocytopenia"⟩
def p_anemia : Entity .phenotype := ⟨"HP:0001903", "Anemia"⟩
def p_fatigue : Entity .phenotype := ⟨"HP:0012378", "Fatigue"⟩
def p_bonePain : Entity .phenotype := ⟨"HP:0002653", "Bone pain"⟩
def p_osteopenia : Entity .phenotype := ⟨"HP:0000938", "Osteopenia"⟩
def p_pathologicFractures : Entity .phenotype := ⟨"HP:0002756", "Pathologic fracture"⟩
def p_erlenmeyerFlaskDeformity : Entity .phenotype := ⟨"HP:0004975", "Erlenmeyer flask deformity of the femurs"⟩
def p_oculomotorApraxia : Entity .phenotype := ⟨"HP:0000657", "Oculomotor apraxia"⟩
def p_horizontalSupranuclearGazePalsy : Entity .phenotype := ⟨"HP:0007817", "Horizontal supranuclear gaze palsy"⟩
def p_seizures : Entity .phenotype := ⟨"HP:0001250", "Seizure"⟩
def p_myoclonus : Entity .phenotype := ⟨"HP:0001336", "Myoclonus"⟩
def p_dysphagia : Entity .phenotype := ⟨"HP:0002015", "Dysphagia"⟩
def p_spasticity : Entity .phenotype := ⟨"HP:0002191", "Progressive spasticity"⟩
def p_globalDevelopmentalDelay : Entity .phenotype := ⟨"HP:0001263", "Global developmental delay"⟩
def p_strabismus : Entity .phenotype := ⟨"HP:0000486", "Strabismus"⟩
def p_failureToThrive : Entity .phenotype := ⟨"HP:0001508", "Failure to thrive"⟩
def p_parkinsonism : Entity .phenotype := ⟨"HP:0001300", "Parkinsonism"⟩
def p_monoclonalGammopathy : Entity .phenotype := ⟨"HP:0031047", "Paraproteinemia"⟩
def p_multipleMyeloma : Entity .phenotype := ⟨"HP:0006775", "Multiple myeloma"⟩
def p_osteonecrosis : Entity .phenotype := ⟨"HP:0010885", "Avascular necrosis"⟩
def p_lungDisease : Entity .phenotype := ⟨"BIOLEAN:gaucher_disease.symptom.lung_disease", "Lung Disease"⟩
def p_ichthyosis : Entity .phenotype := ⟨"HP:0008064", "Ichthyosis"⟩
def p_nonimmuneHydropsFetalis : Entity .phenotype := ⟨"HP:0001790", "Nonimmune hydrops fetalis"⟩
def p_valvularCalcification : Entity .phenotype := ⟨"HP:0005146", "Cardiac valve calcification"⟩
def p_cornealOpacity : Entity .phenotype := ⟨"HP:0007957", "Corneal opacity"⟩
def p_kyphosis : Entity .phenotype := ⟨"HP:0002942", "Thoracic kyphosis"⟩

/-! ## Genes -/

def g_gba : Entity .gene := ⟨"HGNC:4177", "GBA"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "GBA1 Mutation", target := .phenotype s_gba1Mutation, curie := s_gba1Mutation.curie,
    grounding := .noTerm, annotations := [{ slot := "genes", curie := "hgnc:4177", label := "GBA" }] },
  { name := "Glucocerebrosidase Deficiency", target := .activity s_glucocerebrosidaseDeficiency, curie := s_glucocerebrosidaseDeficiency.curie,
    grounding := .term, annotations := [{ slot := "genes", curie := "hgnc:4177", label := "GBA" }, { slot := "molecular_functions", curie := "GO:0004348", label := "glucosylceramidase activity", modifier := "DECREASED" }] },
  { name := "Impaired Sphingolipid Catabolism", target := .process s_impairedSphingolipidCatabolism, curie := s_impairedSphingolipidCatabolism.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0030149", label := "sphingolipid catabolic process", modifier := "DECREASED" }] },
  { name := "Glucocerebroside Accumulation in Macrophages", target := .phenotype s_glucocerebrosideAccumulationInMacrophages, curie := s_glucocerebrosideAccumulationInMacrophages.curie,
    grounding := .noTerm, annotations := [{ slot := "cell_types", curie := "CL:0000235", label := "macrophage" }] },
  { name := "Gaucher Cell Formation", target := .process s_gaucherCellFormation, curie := s_gaucherCellFormation.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000235", label := "macrophage" }, { slot := "biological_processes", curie := "GO:0042116", label := "macrophage activation", modifier := "INCREASED" }] },
  { name := "Visceral Reticuloendothelial Infiltration", target := .phenotype s_visceralReticuloendothelialInfiltration, curie := s_visceralReticuloendothelialInfiltration.curie,
    grounding := .noTerm, annotations := [{ slot := "locations", curie := "UBERON:0002106", label := "spleen" }, { slot := "locations", curie := "UBERON:0002107", label := "liver" }] },
  { name := "Bone Marrow Infiltration", target := .process s_boneMarrowInfiltration, curie := s_boneMarrowInfiltration.curie,
    grounding := .term, annotations := [{ slot := "locations", curie := "UBERON:0002371", label := "bone marrow" }, { slot := "biological_processes", curie := "GO:0030097", label := "hemopoiesis", modifier := "DECREASED" }] },
  { name := "Macrophage Inflammatory Mediator Release", target := .phenotype s_macrophageInflammatoryMediatorRelease, curie := s_macrophageInflammatoryMediatorRelease.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000235", label := "macrophage" }, { slot := "biological_processes", curie := "GO:0006954", label := "inflammatory response", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0042116", label := "macrophage activation", modifier := "INCREASED" }] },
  { name := "Glucosylsphingosine Accumulation", target := .phenotype s_glucosylsphingosineAccumulation, curie := s_glucosylsphingosineAccumulation.curie,
    grounding := .relatedTerm, annotations := [{ slot := "biological_processes", curie := "GO:0030149", label := "sphingolipid catabolic process", modifier := "DECREASED" }] },
  { name := "Bone Remodeling Imbalance", target := .phenotype s_boneRemodelingImbalance, curie := s_boneRemodelingImbalance.curie,
    grounding := .undirectedTerm, annotations := [{ slot := "locations", curie := "UBERON:0002371", label := "bone marrow" }, { slot := "biological_processes", curie := "GO:0046849", label := "bone remodeling", modifier := "DYSREGULATED" }] },
  { name := "Neuronal Glycosphingolipid Accumulation", target := .phenotype s_neuronalGlycosphingolipidAccumulation, curie := s_neuronalGlycosphingolipidAccumulation.curie,
    grounding := .noTerm, annotations := [{ slot := "cell_types", curie := "CL:0000540", label := "neuron" }, { slot := "locations", curie := "UBERON:0000955", label := "brain" }] },
  { name := "Neuroinflammation", target := .process s_neuroinflammation, curie := s_neuroinflammation.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000129", label := "microglial cell" }, { slot := "biological_processes", curie := "GO:0150076", label := "neuroinflammatory response", modifier := "INCREASED" }] },
  { name := "Neuronal Dysfunction and Loss", target := .phenotype s_neuronalDysfunctionAndLoss, curie := s_neuronalDysfunctionAndLoss.curie,
    grounding := .noTerm, annotations := [{ slot := "cell_types", curie := "CL:0000540", label := "neuron" }, { slot := "locations", curie := "UBERON:0000955", label := "brain" }] },
  { name := "GBA1-Associated Alpha-Synuclein Proteostasis", target := .phenotype s_gba1AssociatedAlphaSynucleinProteostasis, curie := s_gba1AssociatedAlphaSynucleinProteostasis.curie,
    grounding := .relatedTerm, annotations := [{ slot := "cell_types", curie := "CL:0000540", label := "neuron" }, { slot := "locations", curie := "UBERON:0000955", label := "brain" }, { slot := "biological_processes", curie := "GO:0030149", label := "sphingolipid catabolic process", modifier := "DECREASED" }] },
  { name := "Splenic Sequestration", target := .phenotype s_splenicSequestration, curie := s_splenicSequestration.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Complement C5aR1 Activation", target := .phenotype s_complementC5aR1Activation, curie := s_complementC5aR1Activation.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Increased Glucosylceramide Synthesis", target := .phenotype s_increasedGlucosylceramideSynthesis, curie := s_increasedGlucosylceramideSynthesis.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Lysolipid-Reactive B-Cell Stimulation", target := .phenotype s_lysolipidReactiveBCellStimulation, curie := s_lysolipidReactiveBCellStimulation.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Bone Infarction", target := .phenotype s_boneInfarction, curie := s_boneInfarction.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Mincle-Dependent Lipid Sensing", target := .phenotype s_mincleDependentLipidSensing, curie := s_mincleDependentLipidSensing.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Stromal Inflammatory Secretome", target := .phenotype s_stromalInflammatorySecretome, curie := s_stromalInflammatorySecretome.curie,
    grounding := .noTerm, annotations := [] }
]

def links : List UnsignedLink := [
  { id := "gba1Mutation__glucocerebrosidaseDeficiency", agent := s_gba1Mutation, target := .activity s_glucocerebrosidaseDeficiency, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 28218669, polarity := .supports, snippet := "Mutations in the GBA1 gene lead to a marked decrease in GCase activity." }] },
  { id := "glucocerebrosidaseDeficiency__impairedSphingolipidCatabolism", agent := s_glucocerebrosidaseDeficiency, target := .process s_impairedSphingolipidCatabolism, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 28218669, polarity := .supports, snippet := "This leads to a markedly decreased activity of the lysosomal enzyme, glucocerebrosidase (GCase, also called glucosylceramidase or acid β-glucosidase, EC: 4.2.1.25), which hydrolyzes glucosylceramide (GlcCer) into ceramide and glucose" }] },
  { id := "glucocerebrosidaseDeficiency__neuronalGlycosphingolipidAccumulation", agent := s_glucocerebrosidaseDeficiency, target := .phenotype s_neuronalGlycosphingolipidAccumulation, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 28218669, polarity := .supports, snippet := "GlcCer turnover in neurons is low and its accumulation is only significant when residual GCase activity is drastically decreased, i.e., only with some types of GBA1 mutations" }] },
  { id := "glucocerebrosidaseDeficiency__gba1AssociatedAlphaSynucleinProteostasis", agent := s_glucocerebrosidaseDeficiency, target := .phenotype s_gba1AssociatedAlphaSynucleinProteostasis, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 21700325, polarity := .supports, snippet := "functional loss of GD-linked glucocerebrosidase (GCase) in primary cultures or human iPS neurons compromises lysosomal protein degradation, causes accumulation of α-synuclein (α-syn), and results in neurotoxicity through aggregation-dependent mechanisms." }] },
  { id := "glucocerebrosidaseDeficiency__stromalInflammatorySecretome", agent := s_glucocerebrosidaseDeficiency, target := .phenotype s_stromalInflammatorySecretome, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 19587377, polarity := .supports, snippet := "In conclusion, Gaucher disease MSCs display an altered secretome that could contribute to skeletal disease and immune disease manifestations in a manner distinct and additive to Gaucher macrophages themselves." }] },
  { id := "impairedSphingolipidCatabolism__glucocerebrosideAccumulationInMacrophages", agent := s_impairedSphingolipidCatabolism, target := .phenotype s_glucocerebrosideAccumulationInMacrophages, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 28218669, polarity := .supports, snippet := "It is caused by a deficiency of the lysosomal enzyme, glucocerebrosidase, which leads to an accumulation of its substrate, glucosylceramide, in macrophages." }] },
  { id := "impairedSphingolipidCatabolism__glucosylsphingosineAccumulation", agent := s_impairedSphingolipidCatabolism, target := .phenotype s_glucosylsphingosineAccumulation, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 28218669, polarity := .supports, snippet := "GlcCer is also the substrate of an alternative pathway in which a ceramidase transforms it into glucosylsphingosine" },
      { pmid := 35764179, polarity := .supports, snippet := "Reduced GCase activity leads to the accumulation of glucosylceramide (GlcCer), which is deacylated by lysosomal acid ceramidase to a toxic metabolite" }] },
  { id := "glucocerebrosideAccumulationInMacrophages__gaucherCellFormation", agent := s_glucocerebrosideAccumulationInMacrophages, target := .process s_gaucherCellFormation, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 28218669, polarity := .supports, snippet := "Mutations in the GBA1 gene lead to a marked decrease in GCase activity. The consequences of this deficiency are generally attributed to the accumulation of the GCase substrate, GlcCer, in macrophages, inducing their transformation into Gaucher cells." }] },
  { id := "glucocerebrosideAccumulationInMacrophages__complementC5aR1Activation", agent := s_glucocerebrosideAccumulationInMacrophages, target := .phenotype s_complementC5aR1Activation, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 28225753, polarity := .supports, snippet := "Marked local and systemic complement activation occurred in GCase-deficient mice or after pharmacological inhibition of GCase and was associated with GC storage, tissue inflammation and proinflammatory cytokine production." }] },
  { id := "glucocerebrosideAccumulationInMacrophages__mincleDependentLipidSensing", agent := s_glucocerebrosideAccumulationInMacrophages, target := .phenotype s_mincleDependentLipidSensing, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 28373578, polarity := .supports, snippet := "Synthetic β-GlcCer activated myeloid cells and induced production of inflammatory cytokines; this production was abrogated in Mincle-deficient cells." }] },
  { id := "gaucherCellFormation__visceralReticuloendothelialInfiltration", agent := s_gaucherCellFormation, target := .phenotype s_visceralReticuloendothelialInfiltration, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 28218669, polarity := .supports, snippet := "The main cause of the cytopenia, splenomegaly, hepatomegaly, and bone lesions associated with the disease is considered to be the infiltration of the bone marrow, spleen, and liver by Gaucher cells." }] },
  { id := "gaucherCellFormation__boneMarrowInfiltration", agent := s_gaucherCellFormation, target := .process s_boneMarrowInfiltration, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 28218669, polarity := .supports, snippet := "The main cause of the cytopenia, splenomegaly, hepatomegaly, and bone lesions associated with the disease is considered to be the infiltration of the bone marrow, spleen, and liver by Gaucher cells." }] },
  { id := "gaucherCellFormation__macrophageInflammatoryMediatorRelease", agent := s_gaucherCellFormation, target := .phenotype s_macrophageInflammatoryMediatorRelease, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 28218669, polarity := .supports, snippet := "Thus numerous cytokines, chemokines and other molecules—including IL-1β, IL-6, IL-8, TNFα (Tumor Necrosis Factor), M-CSF (Macrophage-Colony Stimulating Factor), MIP-1β, IL-18, IL-10, TGFβ, CCL-18, chitotriosidase, CD14s, and CD163s—are present in increased amounts in Gaucher patients’ plasma and could be implicated in hematological and bone complications" }] },
  { id := "gaucherCellFormation__boneInfarction", agent := s_gaucherCellFormation, target := .phenotype s_boneInfarction, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 28218669, polarity := .supports, snippet := "GlcCer accumulation in Gaucher cells is considered the first step towards bone involvement, leading to the vascular compression which is the source of necrotic complications" },
      { pmid := 28218669, polarity := .supports, snippet := "The pathophysiological mechanism can involve other potential factors, such as alterations in the bone marrow or immune cells, inflammation, macrophage-derived factors, cytokines, and hormones" }] },
  { id := "visceralReticuloendothelialInfiltration__hepatomegaly", agent := s_visceralReticuloendothelialInfiltration, target := .phenotype p_hepatomegaly, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 28218669, polarity := .supports, snippet := "The main cause of the cytopenia, splenomegaly, hepatomegaly, and bone lesions associated with the disease is considered to be the infiltration of the bone marrow, spleen, and liver by Gaucher cells." }] },
  { id := "visceralReticuloendothelialInfiltration__splenomegaly", agent := s_visceralReticuloendothelialInfiltration, target := .phenotype p_splenomegaly, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 28218669, polarity := .supports, snippet := "The main cause of the cytopenia, splenomegaly, hepatomegaly, and bone lesions associated with the disease is considered to be the infiltration of the bone marrow, spleen, and liver by Gaucher cells." }] },
  { id := "visceralReticuloendothelialInfiltration__failureToThrive", agent := s_visceralReticuloendothelialInfiltration, target := .phenotype p_failureToThrive, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 28218669, polarity := .supports, snippet := "Growth retardation (30% of patients) may be the first sign, sometimes associated with cachexia." }] },
  { id := "visceralReticuloendothelialInfiltration__splenicSequestration", agent := s_visceralReticuloendothelialInfiltration, target := .phenotype s_splenicSequestration, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 28218669, polarity := .supports, snippet := "The main cause of the cytopenia, splenomegaly, hepatomegaly, and bone lesions associated with the disease is considered to be the infiltration of the bone marrow, spleen, and liver by Gaucher cells." }] },
  { id := "boneMarrowInfiltration__thrombocytopenia", agent := s_boneMarrowInfiltration, target := .phenotype p_thrombocytopenia, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 28218669, polarity := .supports, snippet := "The main cause of the cytopenia, splenomegaly, hepatomegaly, and bone lesions associated with the disease is considered to be the infiltration of the bone marrow, spleen, and liver by Gaucher cells." }] },
  { id := "boneMarrowInfiltration__anemia", agent := s_boneMarrowInfiltration, target := .phenotype p_anemia, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 28218669, polarity := .supports, snippet := "The main cause of the cytopenia, splenomegaly, hepatomegaly, and bone lesions associated with the disease is considered to be the infiltration of the bone marrow, spleen, and liver by Gaucher cells." }] },
  { id := "boneMarrowInfiltration__fatigue", agent := s_boneMarrowInfiltration, target := .phenotype p_fatigue, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:355"] },
  { id := "macrophageInflammatoryMediatorRelease__boneRemodelingImbalance", agent := s_macrophageInflammatoryMediatorRelease, target := .phenotype s_boneRemodelingImbalance, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 28218669, polarity := .supports, snippet := "Osteoporosis may be linked to IL-10, which inhibits osteoblast activity, but also to IL-1β, IL-6 and M-CSF, MIP-1α and MIP-1β, which stimulate bone resorption by increasing osteoclast activity" }] },
  { id := "glucosylsphingosineAccumulation__neuronalDysfunctionAndLoss", agent := s_glucosylsphingosineAccumulation, target := .phenotype s_neuronalDysfunctionAndLoss, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 28218669, polarity := .supports, snippet := "the accumulation of glucosylsphingosine may cause neuronal dysfunction and death, leading mainly to GD-related neurological symptoms" }] },
  { id := "glucosylsphingosineAccumulation__boneRemodelingImbalance", agent := s_glucosylsphingosineAccumulation, target := .phenotype s_boneRemodelingImbalance, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 28218669, polarity := .supports, snippet := "Sphingosine could be particularly toxic to bone; in this model, deletion of GBA2 could reverse the Gaucher disease phenotype, particularly the bone abnormalities." }] },
  { id := "glucosylsphingosineAccumulation__lysolipidReactiveBCellStimulation", agent := s_glucosylsphingosineAccumulation, target := .phenotype s_lysolipidReactiveBCellStimulation, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 26863356, polarity := .supports, snippet := "Substrate reduction ameliorates Gaucher's disease-associated gammopathy in mice." }] },
  { id := "boneRemodelingImbalance__bonePain", agent := s_boneRemodelingImbalance, target := .phenotype p_bonePain, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 19047232, polarity := .supports, snippet := "The parameters measured were hemoglobin levels, platelet counts, spleen and liver volumes, z scores for height and bone mineral density, and reports of bone pain and bone crises." }] },
  { id := "boneRemodelingImbalance__osteopenia", agent := s_boneRemodelingImbalance, target := .phenotype p_osteopenia, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:355"] },
  { id := "boneRemodelingImbalance__pathologicFractures", agent := s_boneRemodelingImbalance, target := .phenotype p_pathologicFractures, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 28218669, polarity := .supports, snippet := "Loss of bone mass occurs earlier and is more severe in patients with GD and may cause pathological fractures (of long bones, vertebrae, etc.)." }] },
  { id := "boneRemodelingImbalance__erlenmeyerFlaskDeformity", agent := s_boneRemodelingImbalance, target := .phenotype p_erlenmeyerFlaskDeformity, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 22010032, polarity := .supports, snippet := "Erlenmeyer flask deformity is a common radiological finding in patients with Gaucher's disease" }] },
  { id := "neuronalGlycosphingolipidAccumulation__neuroinflammation", agent := s_neuronalGlycosphingolipidAccumulation, target := .process s_neuroinflammation, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 30315684, polarity := .supports, snippet := "A common feature appears to be microgliosis and subsequent astrogliosis and neuronal loss, particularly in hippocampal regions" }] },
  { id := "neuronalGlycosphingolipidAccumulation__neuronalDysfunctionAndLoss", agent := s_neuronalGlycosphingolipidAccumulation, target := .phenotype s_neuronalDysfunctionAndLoss, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 28218669, polarity := .supports, snippet := "the accumulation of glucosylsphingosine may cause neuronal dysfunction and death, leading mainly to GD-related neurological symptoms" }] },
  { id := "neuroinflammation__neuronalDysfunctionAndLoss", agent := s_neuroinflammation, target := .phenotype s_neuronalDysfunctionAndLoss, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 39101473, polarity := .supports, snippet := "Neurodegeneration in PG9VN was characterized by activated microglial phagocytosis of impaired neurons and programmed cell death due to necrosis and, possibly, pyroptosis." }] },
  { id := "neuronalDysfunctionAndLoss__oculomotorApraxia", agent := s_neuronalDysfunctionAndLoss, target := .phenotype p_oculomotorApraxia, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 37893235, polarity := .supports, snippet := "The most frequent neurological abnormalities at onset were psychomotor retardation (14/19) and extrinsic muscle disorders (11/19), including oculomotor apraxia, supranuclear palsy, and strabismus." }] },
  { id := "neuronalDysfunctionAndLoss__horizontalSupranuclearGazePalsy", agent := s_neuronalDysfunctionAndLoss, target := .phenotype p_horizontalSupranuclearGazePalsy, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 28218669, polarity := .supports, snippet := "Some patients present moderate systemic involvement with horizontal ophthalmoplegia as the only neurological symptom" }] },
  { id := "neuronalDysfunctionAndLoss__seizures", agent := s_neuronalDysfunctionAndLoss, target := .phenotype p_seizures, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 28218669, polarity := .supports, snippet := "Seizures occurring later manifest as myoclonic epilepsy that is resistant to antiepileptic drugs." }] },
  { id := "neuronalDysfunctionAndLoss__myoclonus", agent := s_neuronalDysfunctionAndLoss, target := .phenotype p_myoclonus, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 28218669, polarity := .supports, snippet := "others present more severe forms with varying neurological signs including progressive myoclonus epilepsy (16% of patients)" }] },
  { id := "neuronalDysfunctionAndLoss__dysphagia", agent := s_neuronalDysfunctionAndLoss, target := .phenotype p_dysphagia, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 28218669, polarity := .supports, snippet := "bulbar signs (particularly severe swallowing disorders)" }] },
  { id := "neuronalDysfunctionAndLoss__spasticity", agent := s_neuronalDysfunctionAndLoss, target := .phenotype p_spasticity, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 28218669, polarity := .supports, snippet := "hypertonia with pyramidal and possibly extrapyramidal rigidity" }] },
  { id := "neuronalDysfunctionAndLoss__globalDevelopmentalDelay", agent := s_neuronalDysfunctionAndLoss, target := .phenotype p_globalDevelopmentalDelay, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 28218669, polarity := .supports, snippet := "Psychomotor development is then altered, although some children may still continue to acquire skills." }] },
  { id := "neuronalDysfunctionAndLoss__strabismus", agent := s_neuronalDysfunctionAndLoss, target := .phenotype p_strabismus, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 28218669, polarity := .supports, snippet := "oculomotor paralysis (or bilateral fixed strabismus) is very suggestive of the disease" }] },
  { id := "gba1AssociatedAlphaSynucleinProteostasis__parkinsonism", agent := s_gba1AssociatedAlphaSynucleinProteostasis, target := .phenotype p_parkinsonism, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 30315684, polarity := .supports, snippet := "Mutations of the GBA allele are the most significant genetic risk factor for idiopathic PD, found in 5%-20% of idiopathic PD cases depending on ethnicity." }] },
  { id := "splenicSequestration__anemia", agent := s_splenicSequestration, target := .phenotype p_anemia, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 28218669, polarity := .supports, snippet := "The main cause of the cytopenia, splenomegaly, hepatomegaly, and bone lesions associated with the disease is considered to be the infiltration of the bone marrow, spleen, and liver by Gaucher cells." }] },
  { id := "splenicSequestration__thrombocytopenia", agent := s_splenicSequestration, target := .phenotype p_thrombocytopenia, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 28218669, polarity := .supports, snippet := "The main cause of the cytopenia, splenomegaly, hepatomegaly, and bone lesions associated with the disease is considered to be the infiltration of the bone marrow, spleen, and liver by Gaucher cells." }] },
  { id := "complementC5aR1Activation__increasedGlucosylceramideSynthesis", agent := s_complementC5aR1Activation, target := .phenotype s_increasedGlucosylceramideSynthesis, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 28225753, polarity := .supports, snippet := "Subsequent C5aR1 activation controlled UDP-glucose ceramide glucosyltransferase production, thereby tipping the balance between GC formation and degradation." }] },
  { id := "complementC5aR1Activation__macrophageInflammatoryMediatorRelease", agent := s_complementC5aR1Activation, target := .phenotype s_macrophageInflammatoryMediatorRelease, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 28225753, polarity := .supports, snippet := "Marked local and systemic complement activation occurred in GCase-deficient mice or after pharmacological inhibition of GCase and was associated with GC storage, tissue inflammation and proinflammatory cytokine production." }] },
  { id := "increasedGlucosylceramideSynthesis__glucocerebrosideAccumulationInMacrophages", agent := s_increasedGlucosylceramideSynthesis, target := .phenotype s_glucocerebrosideAccumulationInMacrophages, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 28225753, polarity := .supports, snippet := "Subsequent C5aR1 activation controlled UDP-glucose ceramide glucosyltransferase production, thereby tipping the balance between GC formation and degradation." }] },
  { id := "lysolipidReactiveBCellStimulation__monoclonalGammopathy", agent := s_lysolipidReactiveBCellStimulation, target := .phenotype p_monoclonalGammopathy, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 26863356, polarity := .supports, snippet := "Substrate reduction ameliorates Gaucher's disease-associated gammopathy in mice." }] },
  { id := "boneInfarction__osteonecrosis", agent := s_boneInfarction, target := .phenotype p_osteonecrosis, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 28218669, polarity := .supports, snippet := "In addition to the vascular theory explaining the ischemic events (bone infarcts and AVN), a mechanical theory has also been put forward to explain the spontaneous or trabecular microfractures that are observed (mechanical or spontaneous AVN), particularly on the femoral head, the femoral condyle and the tibial plateau." }] },
  { id := "boneInfarction__bonePain", agent := s_boneInfarction, target := .phenotype p_bonePain, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 2013590, polarity := .supports, snippet := "Of thirty-four occurrences of bone pain in seventeen children and young adults who had type-I Gaucher disease, twenty-five were finally diagnosed as bone crises." },
      { pmid := 2013590, polarity := .supports, snippet := "At the onset of a crisis, the bone scan typically showed decreased uptake of radionuclide at the involved site." },
      { pmid := 20301446, polarity := .supports, snippet := "analgesics for bone pain; joint replacement surgery for relief from chronic pain and restoration of function" }] },
  { id := "mincleDependentLipidSensing__macrophageInflammatoryMediatorRelease", agent := s_mincleDependentLipidSensing, target := .phenotype s_macrophageInflammatoryMediatorRelease, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 28373578, polarity := .supports, snippet := "Synthetic β-GlcCer activated myeloid cells and induced production of inflammatory cytokines; this production was abrogated in Mincle-deficient cells." }] },
  { id := "stromalInflammatorySecretome__boneRemodelingImbalance", agent := s_stromalInflammatorySecretome, target := .phenotype s_boneRemodelingImbalance, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 19587377, polarity := .supports, snippet := "In conclusion, Gaucher disease MSCs display an altered secretome that could contribute to skeletal disease and immune disease manifestations in a manner distinct and additive to Gaucher macrophages themselves." }] }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0018150", "Gaucher disease"⟩
  source := "DisMech Gaucher_Disease.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_hepatomegaly, p_splenomegaly, p_thrombocytopenia, p_anemia, p_fatigue, p_bonePain, p_osteopenia, p_pathologicFractures, p_erlenmeyerFlaskDeformity, p_oculomotorApraxia, p_horizontalSupranuclearGazePalsy, p_seizures, p_myoclonus, p_dysphagia, p_spasticity, p_globalDevelopmentalDelay, p_strabismus, p_failureToThrive, p_parkinsonism, p_monoclonalGammopathy, p_multipleMyeloma, p_osteonecrosis, p_lungDisease, p_ichthyosis, p_nonimmuneHydropsFetalis, p_valvularCalcification, p_cornealOpacity, p_kyphosis]
  genes := [g_gba]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.stepsWith .relatedTerm,
    skeleton.sharedIds, skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==
  (21, 5, 12, 1, 1, 2, 0, 28, 1, 1)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (51, 27, 24, 0, 0, 53, 2)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.GaucherDisease
