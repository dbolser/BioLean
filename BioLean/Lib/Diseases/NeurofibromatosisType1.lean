import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `Neurofibromatosis_Type_1.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.NeurofibromatosisType1
open BioLean.Disease

/-! ## Steps -/

def s_nf1TumorSuppressorLoss : Entity .process := ⟨"GO:0046578", "regulation of Ras protein signal transduction"⟩
def s_rasMAPKPathwayHyperactivation : Entity .phenotype := ⟨"BIOLEAN:neurofibromatosis_type_1.ras_mapk_pathway_hyperactivation", "RAS-MAPK Pathway Hyperactivation"⟩
def s_pi3kAKTMTORPathwayHyperactivation : Entity .phenotype := ⟨"BIOLEAN:neurofibromatosis_type_1.pi3k_akt_mtor_pathway_hyperactivation", "PI3K-AKT-mTOR Pathway Hyperactivation"⟩
def s_campPKASignalingDysregulation : Entity .phenotype := ⟨"BIOLEAN:neurofibromatosis_type_1.camp_pka_signaling_dysregulation", "cAMP-PKA Signaling Dysregulation"⟩
def s_melanocytePigmentationProgramActivation : Entity .phenotype := ⟨"BIOLEAN:neurofibromatosis_type_1.melanocyte_pigmentation_program_activation", "Melanocyte Pigmentation Program Activation"⟩
def s_schwannCellNeurofibromaInitiation : Entity .process := (⟨"GO:0008283", "cell population proliferation"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0002573", "Schwann cell"⟩ : Entity .cellType) }
def s_mastCellRichNeurofibromaMicroenvironment : Entity .phenotype := ⟨"BIOLEAN:neurofibromatosis_type_1.mast_cell_rich_neurofibroma_microenvironment", "Mast Cell-Rich Neurofibroma Microenvironment"⟩
def s_malignantPeripheralNerveSheathTumorProgression : Entity .phenotype := ⟨"BIOLEAN:neurofibromatosis_type_1.malignant_peripheral_nerve_sheath_tumor_progression", "Malignant Peripheral Nerve Sheath Tumor Progression"⟩
def s_glialProgenitorHyperproliferation : Entity .phenotype := ⟨"BIOLEAN:neurofibromatosis_type_1.glial_progenitor_hyperproliferation", "Glial Progenitor Hyperproliferation"⟩
def s_opticGliomaMTORDependentMaintenance : Entity .phenotype := ⟨"BIOLEAN:neurofibromatosis_type_1.optic_glioma_mtor_dependent_maintenance", "Optic Glioma mTOR-Dependent Maintenance"⟩
def s_neurodevelopmentalGABAergicPlasticityDefect : Entity .phenotype := ⟨"BIOLEAN:neurofibromatosis_type_1.neurodevelopmental_gabaergic_plasticity_defect", "Neurodevelopmental GABAergic Plasticity Defect"⟩
def s_osteoblastOsteoclastRemodelingDefect : Entity .phenotype := ⟨"BIOLEAN:neurofibromatosis_type_1.osteoblast_osteoclast_remodeling_defect", "Osteoblast-Osteoclast Remodeling Defect"⟩

/-! ## Symptoms and other link targets -/

def p_cafeAuLaitMacules : Entity .phenotype := ⟨"HP:0007565", "Multiple cafe-au-lait spots"⟩
def p_axillaryAndInguinalFreckling : Entity .phenotype := ⟨"HP:0000997", "Axillary freckling"⟩
def p_juvenileXanthogranuloma : Entity .phenotype := ⟨"MONDO:0015534", "juvenile xanthogranuloma"⟩
def p_cutaneousNeurofibromas : Entity .phenotype := ⟨"HP:0001067", "Neurofibroma"⟩
def p_plexiformNeurofibromas : Entity .phenotype := ⟨"HP:0009732", "Plexiform neurofibroma"⟩
def p_lischNodules : Entity .phenotype := ⟨"HP:0009737", "Lisch nodules"⟩
def p_choroidalAbnormalities : Entity .phenotype := ⟨"HP:0000610", "Abnormal choroid morphology"⟩
def p_opticPathwayGlioma : Entity .phenotype := ⟨"HP:0009734", "Optic nerve glioma"⟩
def p_malignantPeripheralNerveSheathTumor : Entity .phenotype := ⟨"HP:0100697", "Neurofibrosarcoma"⟩
def p_scoliosis : Entity .phenotype := ⟨"HP:0002650", "Scoliosis"⟩
def p_tibialPseudarthrosis : Entity .phenotype := ⟨"HP:0009736", "Tibial pseudarthrosis"⟩
def p_learningDifficulties : Entity .phenotype := ⟨"HP:0001328", "Specific learning disability"⟩
def p_attentionDeficitHyperactivityDisorder : Entity .phenotype := ⟨"HP:0007018", "Attention deficit hyperactivity disorder"⟩
def p_macrocephaly : Entity .phenotype := ⟨"HP:0000256", "Macrocephaly"⟩
def p_pheochromocytoma : Entity .phenotype := ⟨"HP:0002666", "Pheochromocytoma"⟩
def p_neuroblastoma : Entity .phenotype := ⟨"HP:0003006", "Neuroblastoma"⟩
def p_gastrointestinalStromalTumor : Entity .phenotype := ⟨"HP:0100723", "Gastrointestinal stroma tumor"⟩
def p_breastNeoplasm : Entity .phenotype := ⟨"HP:0100013", "Neoplasm of the breast"⟩

/-! ## Genes -/

def g_nf1 : Entity .gene := ⟨"HGNC:7765", "NF1"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "NF1 Tumor Suppressor Loss", target := .process s_nf1TumorSuppressorLoss, curie := s_nf1TumorSuppressorLoss.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0046578", label := "regulation of Ras protein signal transduction", modifier := "DECREASED" }, { slot := "genes", curie := "hgnc:7765", label := "NF1" }] },
  { name := "RAS-MAPK Pathway Hyperactivation", target := .phenotype s_rasMAPKPathwayHyperactivation, curie := s_rasMAPKPathwayHyperactivation.curie,
    grounding := .severalTerms, annotations := [{ slot := "biological_processes", curie := "GO:0007265", label := "Ras protein signal transduction", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0000165", label := "MAPK cascade", modifier := "INCREASED" }] },
  { name := "PI3K-AKT-mTOR Pathway Hyperactivation", target := .phenotype s_pi3kAKTMTORPathwayHyperactivation, curie := s_pi3kAKTMTORPathwayHyperactivation.curie,
    grounding := .severalTerms, annotations := [{ slot := "biological_processes", curie := "GO:0043491", label := "phosphatidylinositol 3-kinase/protein kinase B signal transduction", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0031929", label := "TOR signaling", modifier := "INCREASED" }] },
  { name := "cAMP-PKA Signaling Dysregulation", target := .phenotype s_campPKASignalingDysregulation, curie := s_campPKASignalingDysregulation.curie,
    grounding := .undirectedTerm, annotations := [{ slot := "biological_processes", curie := "GO:0141156", label := "cAMP/PKA signal transduction", modifier := "ABNORMAL" }] },
  { name := "Melanocyte Pigmentation Program Activation", target := .phenotype s_melanocytePigmentationProgramActivation, curie := s_melanocytePigmentationProgramActivation.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000148", label := "melanocyte" }, { slot := "biological_processes", curie := "GO:0042438", label := "melanin biosynthetic process", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0048066", label := "developmental pigmentation", modifier := "INCREASED" }] },
  { name := "Schwann Cell Neurofibroma Initiation", target := .process s_schwannCellNeurofibromaInitiation, curie := s_schwannCellNeurofibromaInitiation.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0002573", label := "Schwann cell" }, { slot := "biological_processes", curie := "GO:0008283", label := "cell population proliferation", modifier := "INCREASED" }] },
  { name := "Mast Cell-Rich Neurofibroma Microenvironment", target := .phenotype s_mastCellRichNeurofibromaMicroenvironment, curie := s_mastCellRichNeurofibromaMicroenvironment.curie,
    grounding := .relatedTerm, annotations := [{ slot := "cell_types", curie := "CL:0002573", label := "Schwann cell" }, { slot := "cell_types", curie := "CL:0000097", label := "mast cell" }, { slot := "biological_processes", curie := "GO:0008283", label := "cell population proliferation", modifier := "INCREASED" }] },
  { name := "Malignant Peripheral Nerve Sheath Tumor Progression", target := .phenotype s_malignantPeripheralNerveSheathTumorProgression, curie := s_malignantPeripheralNerveSheathTumorProgression.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0002573", label := "Schwann cell" }, { slot := "biological_processes", curie := "GO:0043491", label := "phosphatidylinositol 3-kinase/protein kinase B signal transduction", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0008283", label := "cell population proliferation", modifier := "INCREASED" }, { slot := "genes", curie := "hgnc:7765", label := "NF1" }, { slot := "genes", curie := "hgnc:9588", label := "PTEN" }] },
  { name := "Glial Progenitor Hyperproliferation", target := .phenotype s_glialProgenitorHyperproliferation, curie := s_glialProgenitorHyperproliferation.curie,
    grounding := .relatedTerm, annotations := [{ slot := "cell_types", curie := "CL:0000127", label := "astrocyte" }, { slot := "biological_processes", curie := "GO:0008283", label := "cell population proliferation", modifier := "INCREASED" }] },
  { name := "Optic Glioma mTOR-Dependent Maintenance", target := .phenotype s_opticGliomaMTORDependentMaintenance, curie := s_opticGliomaMTORDependentMaintenance.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000127", label := "astrocyte" }, { slot := "biological_processes", curie := "GO:0031929", label := "TOR signaling", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0008283", label := "cell population proliferation", modifier := "INCREASED" }] },
  { name := "Neurodevelopmental GABAergic Plasticity Defect", target := .phenotype s_neurodevelopmentalGABAergicPlasticityDefect, curie := s_neurodevelopmentalGABAergicPlasticityDefect.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000540", label := "neuron" }, { slot := "biological_processes", curie := "GO:0007612", label := "learning", modifier := "ABNORMAL" }, { slot := "biological_processes", curie := "GO:0007265", label := "Ras protein signal transduction", modifier := "INCREASED" }] },
  { name := "Osteoblast-Osteoclast Remodeling Defect", target := .phenotype s_osteoblastOsteoclastRemodelingDefect, curie := s_osteoblastOsteoclastRemodelingDefect.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000062", label := "osteoblast" }, { slot := "cell_types", curie := "CL:0000092", label := "osteoclast" }, { slot := "biological_processes", curie := "GO:0046849", label := "bone remodeling", modifier := "ABNORMAL" }, { slot := "biological_processes", curie := "GO:0001649", label := "osteoblast differentiation", modifier := "ABNORMAL" }] }
]

def links : List UnsignedLink := [
  { id := "nf1TumorSuppressorLoss__rasMAPKPathwayHyperactivation", agent := s_nf1TumorSuppressorLoss, target := .phenotype s_rasMAPKPathwayHyperactivation, targetKind := .step, linkType := "DIRECT" },
  { id := "nf1TumorSuppressorLoss__pi3kAKTMTORPathwayHyperactivation", agent := s_nf1TumorSuppressorLoss, target := .phenotype s_pi3kAKTMTORPathwayHyperactivation, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES" },
  { id := "nf1TumorSuppressorLoss__campPKASignalingDysregulation", agent := s_nf1TumorSuppressorLoss, target := .phenotype s_campPKASignalingDysregulation, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES" },
  { id := "rasMAPKPathwayHyperactivation__schwannCellNeurofibromaInitiation", agent := s_rasMAPKPathwayHyperactivation, target := .process s_schwannCellNeurofibromaInitiation, targetKind := .step, linkType := "DIRECT" },
  { id := "rasMAPKPathwayHyperactivation__melanocytePigmentationProgramActivation", agent := s_rasMAPKPathwayHyperactivation, target := .phenotype s_melanocytePigmentationProgramActivation, targetKind := .step, linkType := "DIRECT" },
  { id := "rasMAPKPathwayHyperactivation__glialProgenitorHyperproliferation", agent := s_rasMAPKPathwayHyperactivation, target := .phenotype s_glialProgenitorHyperproliferation, targetKind := .step, linkType := "DIRECT" },
  { id := "rasMAPKPathwayHyperactivation__neurodevelopmentalGABAergicPlasticityDefect", agent := s_rasMAPKPathwayHyperactivation, target := .phenotype s_neurodevelopmentalGABAergicPlasticityDefect, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES" },
  { id := "rasMAPKPathwayHyperactivation__osteoblastOsteoclastRemodelingDefect", agent := s_rasMAPKPathwayHyperactivation, target := .phenotype s_osteoblastOsteoclastRemodelingDefect, targetKind := .step, linkType := "DIRECT" },
  { id := "pi3kAKTMTORPathwayHyperactivation__opticGliomaMTORDependentMaintenance", agent := s_pi3kAKTMTORPathwayHyperactivation, target := .phenotype s_opticGliomaMTORDependentMaintenance, targetKind := .step, linkType := "DIRECT" },
  { id := "pi3kAKTMTORPathwayHyperactivation__malignantPeripheralNerveSheathTumorProgression", agent := s_pi3kAKTMTORPathwayHyperactivation, target := .phenotype s_malignantPeripheralNerveSheathTumorProgression, targetKind := .step, linkType := "DIRECT" },
  { id := "campPKASignalingDysregulation__melanocytePigmentationProgramActivation", agent := s_campPKASignalingDysregulation, target := .phenotype s_melanocytePigmentationProgramActivation, targetKind := .step, linkType := "DIRECT" },
  { id := "melanocytePigmentationProgramActivation__cafeAuLaitMacules", agent := s_melanocytePigmentationProgramActivation, target := .phenotype p_cafeAuLaitMacules, targetKind := .symptom, linkType := "DIRECT" },
  { id := "melanocytePigmentationProgramActivation__lischNodules", agent := s_melanocytePigmentationProgramActivation, target := .phenotype p_lischNodules, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "schwannCellNeurofibromaInitiation__mastCellRichNeurofibromaMicroenvironment", agent := s_schwannCellNeurofibromaInitiation, target := .phenotype s_mastCellRichNeurofibromaMicroenvironment, targetKind := .step, linkType := "DIRECT" },
  { id := "schwannCellNeurofibromaInitiation__cutaneousNeurofibromas", agent := s_schwannCellNeurofibromaInitiation, target := .phenotype p_cutaneousNeurofibromas, targetKind := .symptom, linkType := "DIRECT" },
  { id := "schwannCellNeurofibromaInitiation__plexiformNeurofibromas", agent := s_schwannCellNeurofibromaInitiation, target := .phenotype p_plexiformNeurofibromas, targetKind := .symptom, linkType := "DIRECT" },
  { id := "mastCellRichNeurofibromaMicroenvironment__cutaneousNeurofibromas", agent := s_mastCellRichNeurofibromaMicroenvironment, target := .phenotype p_cutaneousNeurofibromas, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES" },
  { id := "mastCellRichNeurofibromaMicroenvironment__plexiformNeurofibromas", agent := s_mastCellRichNeurofibromaMicroenvironment, target := .phenotype p_plexiformNeurofibromas, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES" },
  { id := "mastCellRichNeurofibromaMicroenvironment__malignantPeripheralNerveSheathTumorProgression", agent := s_mastCellRichNeurofibromaMicroenvironment, target := .phenotype s_malignantPeripheralNerveSheathTumorProgression, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES" },
  { id := "malignantPeripheralNerveSheathTumorProgression__malignantPeripheralNerveSheathTumor", agent := s_malignantPeripheralNerveSheathTumorProgression, target := .phenotype p_malignantPeripheralNerveSheathTumor, targetKind := .symptom, linkType := "DIRECT" },
  { id := "glialProgenitorHyperproliferation__opticGliomaMTORDependentMaintenance", agent := s_glialProgenitorHyperproliferation, target := .phenotype s_opticGliomaMTORDependentMaintenance, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES" },
  { id := "opticGliomaMTORDependentMaintenance__opticPathwayGlioma", agent := s_opticGliomaMTORDependentMaintenance, target := .phenotype p_opticPathwayGlioma, targetKind := .symptom, linkType := "DIRECT" },
  { id := "neurodevelopmentalGABAergicPlasticityDefect__learningDifficulties", agent := s_neurodevelopmentalGABAergicPlasticityDefect, target := .phenotype p_learningDifficulties, targetKind := .symptom, linkType := "DIRECT" },
  { id := "osteoblastOsteoclastRemodelingDefect__scoliosis", agent := s_osteoblastOsteoclastRemodelingDefect, target := .phenotype p_scoliosis, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES" },
  { id := "osteoblastOsteoclastRemodelingDefect__tibialPseudarthrosis", agent := s_osteoblastOsteoclastRemodelingDefect, target := .phenotype p_tibialPseudarthrosis, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 24932921, polarity := .supports, snippet := "Neurofibromatosis type 1 (NF1) is an autosomal dominant disease caused by mutations in NF1. Among the earliest manifestations is tibial pseudoarthrosis and persistent nonunion after fracture." }] }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0018975", "neurofibromatosis type 1"⟩
  source := "DisMech Neurofibromatosis_Type_1.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_cafeAuLaitMacules, p_axillaryAndInguinalFreckling, p_juvenileXanthogranuloma, p_cutaneousNeurofibromas, p_plexiformNeurofibromas, p_lischNodules, p_choroidalAbnormalities, p_opticPathwayGlioma, p_malignantPeripheralNerveSheathTumor, p_scoliosis, p_tibialPseudarthrosis, p_learningDifficulties, p_attentionDeficitHyperactivityDisorder, p_macrocephaly, p_pheochromocytoma, p_neuroblastoma, p_gastrointestinalStromalTumor, p_breastNeoplasm]
  genes := [g_nf1]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.stepsWith .relatedTerm,
    skeleton.sharedIds, skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==
  (12, 2, 0, 7, 1, 2, 0, 18, 0, 1)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (25, 14, 11, 0, 0, 1, 24)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.NeurofibromatosisType1
