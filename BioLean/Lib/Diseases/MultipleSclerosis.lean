import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `Multiple_Sclerosis.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.MultipleSclerosis
open BioLean.Disease

/-! ## Steps -/

def s_demyelination : Entity .phenotype := ⟨"BIOLEAN:multiple_sclerosis.demyelination", "Demyelination"⟩
def s_axonalDamage : Entity .phenotype := ⟨"BIOLEAN:multiple_sclerosis.axonal_damage", "Axonal Damage"⟩
def s_ebna1GlialCAMMolecularMimicry : Entity .phenotype := ⟨"BIOLEAN:multiple_sclerosis.ebna1_glialcam_molecular_mimicry", "EBNA1-GlialCAM Molecular Mimicry"⟩
def s_th1Th17MediatedNeuroinflammation : Entity .phenotype := ⟨"BIOLEAN:multiple_sclerosis.th1_th17_mediated_neuroinflammation", "Th1/Th17-Mediated Neuroinflammation"⟩
def s_sema4aDrivenTh1Th17Skewing : Entity .phenotype := ⟨"BIOLEAN:multiple_sclerosis.sema4a_driven_th1_th17_skewing", "SEMA4A-Driven Th1/Th17 Skewing"⟩
def s_semaphorinImpairedOligodendrocytePrecursorRecruitment : Entity .phenotype := ⟨"BIOLEAN:multiple_sclerosis.semaphorin_impaired_oligodendrocyte_precursor_recruitment", "Semaphorin-Impaired Oligodendrocyte Precursor Recruitment"⟩
def s_inflammatoryLesions : Entity .process := ⟨"GO:0006954", "inflammatory response"⟩
def s_compartmentalizedCNSInflammation : Entity .phenotype := ⟨"BIOLEAN:multiple_sclerosis.compartmentalized_cns_inflammation", "Compartmentalized CNS Inflammation"⟩
def s_oligodendrocytePrecursorAndMicroglialAutophagicMitophagicDysregulation : Entity .phenotype := ⟨"BIOLEAN:multiple_sclerosis.oligodendrocyte_precursor_and_microglial_autophagic_mitophagic_dysregulation", "Oligodendrocyte Precursor and Microglial Autophagic-Mitophagic Dysregulation"⟩
def s_chronicInflammationInducedOligodendroglialAndGlialSenescence : Entity .process := ⟨"GO:0090398", "cellular senescence"⟩
def s_microglialNLRP3InflammasomeActivation : Entity .process := (⟨"GO:0044546", "NLRP3 inflammasome complex assembly"⟩ : Entity .process).inCtx { anatomy := some (⟨"UBERON:0002316", "white matter"⟩ : Entity .anatomy), cellType := some (⟨"CL:0000129", "microglial cell"⟩ : Entity .cellType) }
def s_clonallyExpandedNeuronalMtDNADeletions : Entity .process := (⟨"GO:0009060", "aerobic respiration"⟩ : Entity .process).inCtx { anatomy := some (⟨"UBERON:0002020", "gray matter"⟩ : Entity .anatomy), cellType := some (⟨"CL:0000540", "neuron"⟩ : Entity .cellType) }
def s_cnsMitochondrialRespiratoryDeficiency : Entity .phenotype := ⟨"BIOLEAN:multiple_sclerosis.cns_mitochondrial_respiratory_deficiency", "CNS Mitochondrial Respiratory Deficiency"⟩

/-! ## Symptoms and other link targets -/

def p_muscleWeakness : Entity .phenotype := ⟨"HP:0001324", "Muscle weakness"⟩
def p_visionProblems : Entity .phenotype := ⟨"BIOLEAN:multiple_sclerosis.symptom.vision_problems", "Vision Problems"⟩
def p_fatigue : Entity .phenotype := ⟨"HP:0012378", "Fatigue"⟩
def p_gaitAndBalanceIssues : Entity .phenotype := ⟨"HP:0001288", "Gait disturbance"⟩
def p_spasticity : Entity .phenotype := ⟨"HP:0001257", "Spasticity"⟩
def p_cognitiveImpairment : Entity .phenotype := ⟨"HP:0100543", "Cognitive impairment"⟩
def p_bladderAndBowelDysfunction : Entity .phenotype := ⟨"HP:0000011", "Neurogenic bladder"⟩
def p_sensoryDisturbances : Entity .phenotype := ⟨"HP:0033748", "Hypoesthesia"⟩
def p_ataxia : Entity .phenotype := ⟨"HP:0001251", "Ataxia"⟩
def p_opticNeuritis : Entity .phenotype := ⟨"HP:0100653", "Optic neuritis"⟩
def p_dysesthesia : Entity .phenotype := ⟨"HP:0012534", "Dysesthesia"⟩
def p_pain : Entity .phenotype := ⟨"HP:0012531", "Pain"⟩
def p_depression : Entity .phenotype := ⟨"HP:0000716", "Depression"⟩
def p_intentionTremor : Entity .phenotype := ⟨"HP:0002080", "Intention tremor"⟩
def p_lhermitteSign : Entity .phenotype := ⟨"HP:0032504", "Lhermitte's sign"⟩
def p_nystagmus : Entity .phenotype := ⟨"HP:0000639", "Nystagmus"⟩
def p_diplopia : Entity .phenotype := ⟨"HP:0000651", "Diplopia"⟩
def p_dysphagia : Entity .phenotype := ⟨"HP:0002015", "Dysphagia"⟩
def p_vertigo : Entity .phenotype := ⟨"HP:0002321", "Vertigo"⟩
def p_paresthesia : Entity .phenotype := ⟨"HP:0003401", "Paresthesia"⟩
def p_maleSexualDysfunction : Entity .phenotype := ⟨"HP:0040307", "Male sexual dysfunction"⟩
def p_internuclearOphthalmoplegia : Entity .phenotype := ⟨"HP:0030773", "Internuclear ophthalmoplegia"⟩
def p_memoryImpairment : Entity .phenotype := ⟨"HP:0002354", "Memory impairment"⟩

/-! ## Genes -/

def g_hlaDRB1 : Entity .gene := ⟨"HGNC:4948", "HLA-DRB1"⟩
def g_il7r : Entity .gene := ⟨"HGNC:6024", "IL7R"⟩
def g_il2ra : Entity .gene := ⟨"HGNC:6008", "IL2RA"⟩
def g_tyk2 : Entity .gene := ⟨"HGNC:12440", "TYK2"⟩
def g_cd40 : Entity .gene := ⟨"HGNC:11919", "CD40"⟩
def g_tnfrsf1a : Entity .gene := ⟨"HGNC:11916", "TNFRSF1A"⟩
def g_bach2 : Entity .gene := ⟨"HGNC:14078", "BACH2"⟩
def g_tnfaip3 : Entity .gene := ⟨"HGNC:11896", "TNFAIP3"⟩
def g_stat3 : Entity .gene := ⟨"HGNC:11364", "STAT3"⟩
def g_il10 : Entity .gene := ⟨"HGNC:5962", "IL10"⟩
def g_cd28 : Entity .gene := ⟨"HGNC:1653", "CD28"⟩
def g_egr2 : Entity .gene := ⟨"HGNC:3239", "EGR2"⟩
def g_ets1 : Entity .gene := ⟨"HGNC:3488", "ETS1"⟩
def g_irf8 : Entity .gene := ⟨"HGNC:5358", "IRF8"⟩
def g_satb1 : Entity .gene := ⟨"HGNC:10541", "SATB1"⟩
def g_ikzf1 : Entity .gene := ⟨"HGNC:13176", "IKZF1"⟩
def g_rel : Entity .gene := ⟨"HGNC:9954", "REL"⟩
def g_ptpn22 : Entity .gene := ⟨"HGNC:9652", "PTPN22"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "Demyelination", target := .phenotype s_demyelination, curie := s_demyelination.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000128", label := "oligodendrocyte" }, { slot := "cell_types", curie := "CL:0000084", label := "T cell" }, { slot := "cell_types", curie := "CL:0000236", label := "B cell" }, { slot := "cell_types", curie := "CL:0000129", label := "microglial cell" }, { slot := "cell_types", curie := "CL:0000127", label := "astrocyte" }, { slot := "cell_types", curie := "CL:0000624", label := "CD4-positive, alpha-beta T cell" }, { slot := "biological_processes", curie := "GO:0002495", label := "antigen processing and presentation of peptide antigen via MHC class II" }, { slot := "biological_processes", curie := "GO:0042110", label := "T cell activation" }, { slot := "biological_processes", curie := "GO:0019221", label := "cytokine-mediated signaling pathway" }, { slot := "biological_processes", curie := "GO:0006956", label := "complement activation" }, { slot := "biological_processes", curie := "GO:0042552", label := "myelination" }, { slot := "locations", curie := "UBERON:0001017", label := "central nervous system" }, { slot := "locations", curie := "UBERON:0002360", label := "meninx" }, { slot := "locations", curie := "UBERON:0002316", label := "white matter" }, { slot := "locations", curie := "UBERON:0002020", label := "gray matter" }, { slot := "locations", curie := "UBERON:0000955", label := "brain" }, { slot := "locations", curie := "UBERON:0002240", label := "spinal cord" }] },
  { name := "Axonal Damage", target := .phenotype s_axonalDamage, curie := s_axonalDamage.curie,
    grounding := .noTerm, annotations := [] },
  { name := "EBNA1-GlialCAM Molecular Mimicry", target := .phenotype s_ebna1GlialCAMMolecularMimicry, curie := s_ebna1GlialCAMMolecularMimicry.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000236", label := "B cell" }, { slot := "cell_types", curie := "CL:0000980", label := "plasmablast" }, { slot := "biological_processes", curie := "GO:0042113", label := "B cell activation" }, { slot := "biological_processes", curie := "GO:0002455", label := "humoral immune response mediated by circulating immunoglobulin" }, { slot := "locations", curie := "UBERON:0001017", label := "central nervous system" }] },
  { name := "Th1/Th17-Mediated Neuroinflammation", target := .phenotype s_th1Th17MediatedNeuroinflammation, curie := s_th1Th17MediatedNeuroinflammation.curie,
    grounding := .severalTerms, annotations := [{ slot := "biological_processes", curie := "GO:0072538", label := "T-helper 17 type immune response" }, { slot := "biological_processes", curie := "GO:0006954", label := "inflammatory response" }, { slot := "cell_types", curie := "CL:0000899", label := "T-helper 17 cell" }, { slot := "cell_types", curie := "CL:0000545", label := "T-helper 1 cell" }, { slot := "genes", curie := "hgnc:4948", label := "HLA-DRB1" }, { slot := "genes", curie := "hgnc:12440", label := "TYK2" }, { slot := "genes", curie := "hgnc:11364", label := "STAT3" }, { slot := "genes", curie := "hgnc:6024", label := "IL7R" }, { slot := "genes", curie := "hgnc:6008", label := "IL2RA" }, { slot := "genes", curie := "hgnc:11919", label := "CD40" }, { slot := "genes", curie := "hgnc:1653", label := "CD28" }] },
  { name := "SEMA4A-Driven Th1/Th17 Skewing", target := .phenotype s_sema4aDrivenTh1Th17Skewing, curie := s_sema4aDrivenTh1Th17Skewing.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000451", label := "dendritic cell" }, { slot := "cell_types", curie := "CL:0000545", label := "T-helper 1 cell" }, { slot := "cell_types", curie := "CL:0000899", label := "T-helper 17 cell" }, { slot := "biological_processes", curie := "GO:0045063", label := "T-helper 1 cell differentiation", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0072539", label := "T-helper 17 cell differentiation", modifier := "INCREASED" }, { slot := "genes", curie := "hgnc:10729", label := "SEMA4A" }] },
  { name := "Semaphorin-Impaired Oligodendrocyte Precursor Recruitment", target := .phenotype s_semaphorinImpairedOligodendrocytePrecursorRecruitment, curie := s_semaphorinImpairedOligodendrocytePrecursorRecruitment.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0002453", label := "oligodendrocyte precursor cell" }, { slot := "cell_types", curie := "CL:0000129", label := "microglial cell" }, { slot := "biological_processes", curie := "GO:0008347", label := "glial cell migration", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0042552", label := "myelination", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0001774", label := "microglial cell activation", modifier := "INCREASED" }, { slot := "genes", curie := "hgnc:10723", label := "SEMA3A" }, { slot := "genes", curie := "hgnc:10728", label := "SEMA3F" }, { slot := "genes", curie := "hgnc:10732", label := "SEMA4D" }, { slot := "genes", curie := "hgnc:9103", label := "PLXNB1" }] },
  { name := "Inflammatory Lesions", target := .process s_inflammatoryLesions, curie := s_inflammatoryLesions.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0006954", label := "inflammatory response" }, { slot := "cell_types", curie := "CL:0000084", label := "T cell" }, { slot := "cell_types", curie := "CL:0000235", label := "macrophage" }, { slot := "genes", curie := "hgnc:11916", label := "TNFRSF1A" }] },
  { name := "Compartmentalized CNS Inflammation", target := .phenotype s_compartmentalizedCNSInflammation, curie := s_compartmentalizedCNSInflammation.curie,
    grounding := .relatedTerm, annotations := [{ slot := "biological_processes", curie := "GO:0006954", label := "inflammatory response" }, { slot := "cell_types", curie := "CL:0000129", label := "microglial cell" }, { slot := "cell_types", curie := "CL:0000236", label := "B cell" }, { slot := "locations", curie := "UBERON:0002360", label := "meninx" }, { slot := "locations", curie := "UBERON:0002020", label := "gray matter" }] },
  { name := "Oligodendrocyte Precursor and Microglial Autophagic-Mitophagic Dysregulation", target := .phenotype s_oligodendrocytePrecursorAndMicroglialAutophagicMitophagicDysregulation, curie := s_oligodendrocytePrecursorAndMicroglialAutophagicMitophagicDysregulation.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000129", label := "microglial cell" }, { slot := "cell_types", curie := "CL:0002453", label := "oligodendrocyte precursor cell" }, { slot := "biological_processes", curie := "GO:0016236", label := "macroautophagy", modifier := "DYSREGULATED" }, { slot := "biological_processes", curie := "GO:0000422", label := "autophagy of mitochondrion", modifier := "INCREASED" }, { slot := "genes", curie := "hgnc:1034", label := "BECN1" }] },
  { name := "Chronic Inflammation-Induced Oligodendroglial and Glial Senescence", target := .process s_chronicInflammationInducedOligodendroglialAndGlialSenescence, curie := s_chronicInflammationInducedOligodendroglialAndGlialSenescence.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000128", label := "oligodendrocyte" }, { slot := "cell_types", curie := "CL:0000127", label := "astrocyte" }, { slot := "cell_types", curie := "CL:0000129", label := "microglial cell" }, { slot := "biological_processes", curie := "GO:0090398", label := "cellular senescence", modifier := "INCREASED" }, { slot := "locations", curie := "UBERON:0002316", label := "white matter" }, { slot := "locations", curie := "UBERON:0002020", label := "gray matter" }] },
  { name := "Microglial NLRP3 Inflammasome Activation", target := .process s_microglialNLRP3InflammasomeActivation, curie := s_microglialNLRP3InflammasomeActivation.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000129", label := "microglial cell" }, { slot := "biological_processes", curie := "GO:0044546", label := "NLRP3 inflammasome complex assembly", modifier := "INCREASED" }, { slot := "genes", curie := "hgnc:16400", label := "NLRP3" }, { slot := "genes", curie := "hgnc:16608", label := "PYCARD" }, { slot := "genes", curie := "hgnc:1499", label := "CASP1" }, { slot := "locations", curie := "UBERON:0002316", label := "white matter" }] },
  { name := "Clonally Expanded Neuronal mtDNA Deletions", target := .process s_clonallyExpandedNeuronalMtDNADeletions, curie := s_clonallyExpandedNeuronalMtDNADeletions.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000540", label := "neuron" }, { slot := "biological_processes", curie := "GO:0009060", label := "aerobic respiration", modifier := "DECREASED" }, { slot := "locations", curie := "UBERON:0002020", label := "gray matter" }] },
  { name := "CNS Mitochondrial Respiratory Deficiency", target := .phenotype s_cnsMitochondrialRespiratoryDeficiency, curie := s_cnsMitochondrialRespiratoryDeficiency.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000540", label := "neuron" }, { slot := "cell_types", curie := "CL:0000128", label := "oligodendrocyte" }, { slot := "cell_types", curie := "CL:0000127", label := "astrocyte" }, { slot := "biological_processes", curie := "GO:0006119", label := "oxidative phosphorylation", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0072593", label := "reactive oxygen species metabolic process", modifier := "INCREASED" }, { slot := "genes", curie := "hgnc:9237", label := "PPARGC1A" }, { slot := "locations", curie := "UBERON:0000956", label := "cerebral cortex" }, { slot := "locations", curie := "UBERON:0002020", label := "gray matter" }, { slot := "locations", curie := "UBERON:0002129", label := "cerebellar cortex" }, { slot := "locations", curie := "UBERON:0002316", label := "white matter" }] }
]

def links : List UnsignedLink := [
  { id := "demyelination__opticNeuritis", agent := s_demyelination, target := .phenotype p_opticNeuritis, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 15664543, polarity := .supports, snippet := "By contrast, tissue-injury mechanisms involving inflammatory demyelination can involve more eloquent sites, such as the optic nerve and brainstem, which can correspondingly produce the development of well recognised syndromes such as optic neuritis and internuclear ophthalmoplegia, respectively." },
      { pmid := 34348598, polarity := .supports, snippet := "Multiple sclerosis (MS) is a neurological inflammatory disorder known to attack the heavily myelinated regions of the nervous system including the optic nerves, cerebellum, brainstem and spinal cord." }] },
  { id := "demyelination__visionProblems", agent := s_demyelination, target := .phenotype p_visionProblems, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 34348598, polarity := .supports, snippet := "Multiple sclerosis (MS) is a neurological inflammatory disorder known to attack the heavily myelinated regions of the nervous system including the optic nerves, cerebellum, brainstem and spinal cord." },
      { pmid := 34939452, polarity := .supports, snippet := "The first ocular crisis or clinical debut of MS is characterized by slow and progressive visual impairment, increasing and adding to other ocular manifestations during its evolutionary course." }] },
  { id := "demyelination__internuclearOphthalmoplegia", agent := s_demyelination, target := .phenotype p_internuclearOphthalmoplegia, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 15664543, polarity := .supports, snippet := "By contrast, tissue-injury mechanisms involving inflammatory demyelination can involve more eloquent sites, such as the optic nerve and brainstem, which can correspondingly produce the development of well recognised syndromes such as optic neuritis and internuclear ophthalmoplegia, respectively." },
      { pmid := 34348598, polarity := .supports, snippet := "internuclear ophthalmoplegia, with failure of ipsilateral eye adduction and contralateral eye abduction nystagmus" }] },
  { id := "demyelination__nystagmus", agent := s_demyelination, target := .phenotype p_nystagmus, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 34348598, polarity := .supports, snippet := "Multiple sclerosis (MS) is a neurological inflammatory disorder known to attack the heavily myelinated regions of the nervous system including the optic nerves, cerebellum, brainstem and spinal cord." },
      { pmid := 34348598, polarity := .supports, snippet := "internuclear ophthalmoplegia, with failure of ipsilateral eye adduction and contralateral eye abduction nystagmus" },
      { pmid := 15664543, polarity := .supports, snippet := "The commonness of visual sensory and eye movement abnormalities in MS highlights the importance of understanding the principles addressed in this review." }] },
  { id := "demyelination__vertigo", agent := s_demyelination, target := .phenotype p_vertigo, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 34348598, polarity := .supports, snippet := "Multiple sclerosis (MS) is a neurological inflammatory disorder known to attack the heavily myelinated regions of the nervous system including the optic nerves, cerebellum, brainstem and spinal cord." },
      { pmid := 25877451, polarity := .supports, snippet := "Dizziness affects 49-59% of persons with MS but few prior studies examined the impact of dizziness in persons with multiple sclerosis (MS)." },
      { pmid := 25877451, polarity := .supports, snippet := "The odds of reporting moderate or severe dizziness were reduced with higher socioeconomic status" }] },
  { id := "demyelination__dysphagia", agent := s_demyelination, target := .phenotype p_dysphagia, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 34348598, polarity := .supports, snippet := "Multiple sclerosis (MS) is a neurological inflammatory disorder known to attack the heavily myelinated regions of the nervous system including the optic nerves, cerebellum, brainstem and spinal cord." },
      { pmid := 36630841, polarity := .supports, snippet := "The overall prevalence of dysphagia across all 54 studies was 44.8 %" }] },
  { id := "demyelination__ataxia", agent := s_demyelination, target := .phenotype p_ataxia, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 35977131, polarity := .supports, snippet := "Symptoms of MS depend on the areas of neuronal involvement. Common symptoms include sensory disturbances, motor weakness, impaired gait, incoordination, optic neuritis, and Lhermitte sign." },
      { pmid := 34348598, polarity := .supports, snippet := "Multiple sclerosis (MS) is a neurological inflammatory disorder known to attack the heavily myelinated regions of the nervous system including the optic nerves, cerebellum, brainstem and spinal cord." }] },
  { id := "demyelination__intentionTremor", agent := s_demyelination, target := .phenotype p_intentionTremor, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 23439953, polarity := .supports, snippet := "The predominant type of MS tremor is a large-amplitude, postural, and kinetic tremor, which most commonly affects the arms" },
      { pmid := 23439953, polarity := .supports, snippet := "tremor is one of the most prevalent and disabling features of multiple sclerosis (MS)" },
      { pmid := 17115075, polarity := .supports, snippet := "Recent studies have implicated specific sodium channel isoforms as having an important role in several aspects of the pathophysiology of MS, including the restoration of impulse conduction after demyelination, axonal degeneration and the mistuning of Purkinje neurons that leads to cerebellar dysfunction." }] },
  { id := "demyelination__spasticity", agent := s_demyelination, target := .phenotype p_spasticity, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 20586738, polarity := .supports, snippet := "Spasticity is a sign of upper motor neurone lesion, which can be located in the cerebrum or the spinal cord, and be caused by stroke, multiple sclerosis, spinal cord injury, brain injury, cerebral paresis, or other neurological conditions." },
      { pmid := 34348598, polarity := .supports, snippet := "Multiple sclerosis (MS) is a neurological inflammatory disorder known to attack the heavily myelinated regions of the nervous system including the optic nerves, cerebellum, brainstem and spinal cord." }] },
  { id := "demyelination__sensoryDisturbances", agent := s_demyelination, target := .phenotype p_sensoryDisturbances, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 35977131, polarity := .supports, snippet := "Symptoms of MS depend on the areas of neuronal involvement. Common symptoms include sensory disturbances, motor weakness, impaired gait, incoordination, optic neuritis, and Lhermitte sign." },
      { pmid := 34348598, polarity := .supports, snippet := "Multiple sclerosis (MS) is a neurological inflammatory disorder known to attack the heavily myelinated regions of the nervous system including the optic nerves, cerebellum, brainstem and spinal cord." }] },
  { id := "demyelination__paresthesia", agent := s_demyelination, target := .phenotype p_paresthesia, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 35977131, polarity := .supports, snippet := "Symptoms of MS depend on the areas of neuronal involvement. Common symptoms include sensory disturbances, motor weakness, impaired gait, incoordination, optic neuritis, and Lhermitte sign." },
      { pmid := 2602337, polarity := .supports, snippet := "Multiple sclerosis is the most common serious neurological disease in young patients but it is not the only cause of paraesthesiae." }] },
  { id := "demyelination__dysesthesia", agent := s_demyelination, target := .phenotype p_dysesthesia, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 35977131, polarity := .supports, snippet := "Symptoms of MS depend on the areas of neuronal involvement. Common symptoms include sensory disturbances, motor weakness, impaired gait, incoordination, optic neuritis, and Lhermitte sign." },
      { pmid := 34348598, polarity := .supports, snippet := "Multiple sclerosis (MS) is a neurological inflammatory disorder known to attack the heavily myelinated regions of the nervous system including the optic nerves, cerebellum, brainstem and spinal cord." }] },
  { id := "demyelination__lhermitteSign", agent := s_demyelination, target := .phenotype p_lhermitteSign, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 35977131, polarity := .supports, snippet := "Symptoms of MS depend on the areas of neuronal involvement. Common symptoms include sensory disturbances, motor weakness, impaired gait, incoordination, optic neuritis, and Lhermitte sign." },
      { pmid := 16042221, polarity := .supports, snippet := "Forty-one per cent of the patients and none of the controls reported having LS during the course of their illness" }] },
  { id := "demyelination__bladderAndBowelDysfunction", agent := s_demyelination, target := .phenotype p_bladderAndBowelDysfunction, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 37084150, polarity := .supports, snippet := "Manifestations of MS in the ANS include urological, sexual, gastrointestinal, cardiovascular, and thermoregulatory disorders as well as increased fatigue." },
      { pmid := 37084150, polarity := .supports, snippet := "Most of these symptoms seem to be related to localized lesions in the CNS. However, the mechanisms by which these disorders are caused in MS have not been fully investigated, thus preventing any focused etiological treatment." },
      { pmid := 35977131, polarity := .supports, snippet := "Symptom-based care is important to address the bowel and bladder dysfunction, depression, fatigue, movement disorders, and pain that often complicate MS." }] },
  { id := "demyelination__maleSexualDysfunction", agent := s_demyelination, target := .phenotype p_maleSexualDysfunction, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 37084150, polarity := .supports, snippet := "Manifestations of MS in the ANS include urological, sexual, gastrointestinal, cardiovascular, and thermoregulatory disorders as well as increased fatigue." },
      { pmid := 33407874, polarity := .supports, snippet := "Symptoms in multiple sclerosis (MS) can lead to different types and ranges of sexual dysfunction in MS patients." },
      { pmid := 33407874, polarity := .supports, snippet := "the pooled prevalence of sexual dysfunction in men with MS in all studies was 62.9% with a 95% confidence interval 53 to 72.7%" }] },
  { id := "demyelination__fatigue", agent := s_demyelination, target := .phenotype p_fatigue, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 37084150, polarity := .supports, snippet := "Manifestations of MS in the ANS include urological, sexual, gastrointestinal, cardiovascular, and thermoregulatory disorders as well as increased fatigue." },
      { pmid := 37084150, polarity := .supports, snippet := "Most of these symptoms seem to be related to localized lesions in the CNS. However, the mechanisms by which these disorders are caused in MS have not been fully investigated, thus preventing any focused etiological treatment." },
      { pmid := 35977131, polarity := .supports, snippet := "Symptom-based care is important to address the bowel and bladder dysfunction, depression, fatigue, movement disorders, and pain that often complicate MS." }] },
  { id := "demyelination__depression", agent := s_demyelination, target := .phenotype p_depression, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 30264730, polarity := .supports, snippet := "clinical manifestations of multiple sclerosis, such as memory impairment and depression" },
      { pmid := 28017241, polarity := .supports, snippet := "Pooled mean prevalence was 30.5% (95% CI=26.3%-35.1%) for depression, and 22.1% (95% CI=15.2%-31.0%) for anxiety" },
      { pmid := 35977131, polarity := .supports, snippet := "Symptom-based care is important to address the bowel and bladder dysfunction, depression, fatigue, movement disorders, and pain that often complicate MS." }] },
  { id := "demyelination__memoryImpairment", agent := s_demyelination, target := .phenotype p_memoryImpairment, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 30264730, polarity := .supports, snippet := "clinical manifestations of multiple sclerosis, such as memory impairment and depression" }] },
  { id := "demyelination__pain", agent := s_demyelination, target := .phenotype p_pain, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 23318126, polarity := .supports, snippet := "We quantified prevalence of headache (43%; 95% CI 33-52%), neuropathic extremity pain (26%; 95% CI 7-53%), back pain (20%; 95% CI 13-28%), painful spasms (15%; 95% CI 8.5-23%), Lhermitte sign (16%; 95% CI 10-25%), and trigeminal neuralgia (3.8%; 95% CI 2-6%) in included studies." },
      { pmid := 23318126, polarity := .supports, snippet := "Pooled overall pain prevalence (17 studies, 5319 subjects) was 63% (95% confidence interval [CI] 55-70%)." },
      { pmid := 23318126, polarity := .supports, snippet := "The clinical associations and natural history of pain in MS require clarification." }] },
  { id := "demyelination__muscleWeakness", agent := s_demyelination, target := .phenotype p_muscleWeakness, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 40636815, polarity := .supports, snippet := "Multiple sclerosis (MS) is a complex immune-mediated disease that leads to neurological disability" }] },
  { id := "demyelination__gaitAndBalanceIssues", agent := s_demyelination, target := .phenotype p_gaitAndBalanceIssues, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 40636815, polarity := .supports, snippet := "Multiple sclerosis (MS) is a complex immune-mediated disease that leads to neurological disability" }] },
  { id := "demyelination__cognitiveImpairment", agent := s_demyelination, target := .phenotype p_cognitiveImpairment, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 40636815, polarity := .supports, snippet := "Multiple sclerosis (MS) is a complex immune-mediated disease that leads to neurological disability" }] },
  { id := "demyelination__cnsMitochondrialRespiratoryDeficiency", agent := s_demyelination, target := .phenotype s_cnsMitochondrialRespiratoryDeficiency, targetKind := .step, linkType := "UNKNOWN",
    candidates := [
      { pmid := 19591199, polarity := .supports, snippet := "Mitochondrial alterations might occur as a response to demyelination and inflammation, since demyelination leads to an increased energy demand in axons and could thereby affect the number, distribution and activity of mitochondria." }] },
  { id := "ebna1GlialCAMMolecularMimicry__inflammatoryLesions", agent := s_ebna1GlialCAMMolecularMimicry, target := .process s_inflammatoryLesions, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 35073561, polarity := .supports, snippet := "EBNA1 immunization exacerbates disease in a mouse model of MS" }] },
  { id := "th1Th17MediatedNeuroinflammation__inflammatoryLesions", agent := s_th1Th17MediatedNeuroinflammation, target := .process s_inflammatoryLesions, targetKind := .step },
  { id := "th1Th17MediatedNeuroinflammation__oligodendrocytePrecursorAndMicroglialAutophagicMitophagicDysregulation", agent := s_th1Th17MediatedNeuroinflammation, target := .phenotype s_oligodendrocytePrecursorAndMicroglialAutophagicMitophagicDysregulation, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 34099564, polarity := .supports, snippet := "in vitro and in vivo MS models (induced by proinflammatory cytokines, lysolecithin, and cuprizone) are associated with strongly impaired mitochondrial activity, inducing a lactic acid metabolism and prompting an increase in the autophagic flux and in mitophagy" }] },
  { id := "sema4aDrivenTh1Th17Skewing__th1Th17MediatedNeuroinflammation", agent := s_sema4aDrivenTh1Th17Skewing, target := .phenotype s_th1Th17MediatedNeuroinflammation, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 22491253, polarity := .supports, snippet := "DC-derived Sema4A is not only critical for Th1 but also for Th17 cell differentiation, and MS patients with high Sema4A levels exhibit Th17 skewing" }] },
  { id := "semaphorinImpairedOligodendrocytePrecursorRecruitment__demyelination", agent := s_semaphorinImpairedOligodendrocytePrecursorRecruitment, target := .phenotype s_demyelination, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 21421691, polarity := .supports, snippet := "we demonstrate that semaphorin 3A impairs oligodendrocyte precursor cell recruitment to the demyelinated area. In contrast, semaphorin 3F overexpression accelerates not only oligodendrocyte precursor cell recruitment, but also remyelination rate." }] },
  { id := "compartmentalizedCNSInflammation__axonalDamage", agent := s_compartmentalizedCNSInflammation, target := .phenotype s_axonalDamage, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES" },
  { id := "compartmentalizedCNSInflammation__microglialNLRP3InflammasomeActivation", agent := s_compartmentalizedCNSInflammation, target := .process s_microglialNLRP3InflammasomeActivation, targetKind := .step },
  { id := "compartmentalizedCNSInflammation__chronicInflammationInducedOligodendroglialAndGlialSenescence", agent := s_compartmentalizedCNSInflammation, target := .process s_chronicInflammationInducedOligodendroglialAndGlialSenescence, targetKind := .step,
    candidates := [
      { pmid := 38722375, polarity := .supports, snippet := "Impaired differentiation and upregulation of cellular senescence markers could be induced in young dchiOL in vitro using supernatants from pro-inflammatory microglia." }] },
  { id := "compartmentalizedCNSInflammation__cognitiveImpairment", agent := s_compartmentalizedCNSInflammation, target := .phenotype p_cognitiveImpairment, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 41961242, polarity := .supports, snippet := "Across imaging modalities, CALs consistently associate with more severe tissue destruction, physical and cognitive deficits, and disability progression." }] },
  { id := "oligodendrocytePrecursorAndMicroglialAutophagicMitophagicDysregulation__demyelination", agent := s_oligodendrocytePrecursorAndMicroglialAutophagicMitophagicDysregulation, target := .phenotype s_demyelination, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 34099564, polarity := .supports, snippet := "Multiple structurally and mechanistically unrelated inhibitors of autophagy improved myelin production and normalized axonal myelination" }] },
  { id := "chronicInflammationInducedOligodendroglialAndGlialSenescence__demyelination", agent := s_chronicInflammationInducedOligodendroglialAndGlialSenescence, target := .phenotype s_demyelination, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 39891488, polarity := .supports, snippet := "P16+ cell counts in WMLs exhibited an inverse correlation with time to requiring a wheelchair and with age at death." }] },
  { id := "microglialNLRP3InflammasomeActivation__axonalDamage", agent := s_microglialNLRP3InflammasomeActivation, target := .phenotype s_axonalDamage, targetKind := .step },
  { id := "clonallyExpandedNeuronalMtDNADeletions__cnsMitochondrialRespiratoryDeficiency", agent := s_clonallyExpandedNeuronalMtDNADeletions, target := .phenotype s_cnsMitochondrialRespiratoryDeficiency, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 21446022, polarity := .supports, snippet := "mtDNA deletions sufficiently explained the biochemical defect in the majority of respiratory-deficient neurons." }] },
  { id := "cnsMitochondrialRespiratoryDeficiency__axonalDamage", agent := s_cnsMitochondrialRespiratoryDeficiency, target := .phenotype s_axonalDamage, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 16392116, polarity := .supports, snippet := "Our data supports a mechanism whereby reduced ATP production in demyelinated segments of upper motor neuron axons impacts ion homeostasis, induces Ca2+-mediated axonal degeneration, and contributes to progressive neurological disability in MS patients." },
      { pmid := 23073717, polarity := .supports, snippet := "we found extensive neuronal loss in NAGM from cingulate gyrus and frontal cortex of MS patients, which significantly correlated with the extent of PGC-1α decrease" }] }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0005301", "multiple sclerosis"⟩
  source := "DisMech Multiple_Sclerosis.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_muscleWeakness, p_visionProblems, p_fatigue, p_gaitAndBalanceIssues, p_spasticity, p_cognitiveImpairment, p_bladderAndBowelDysfunction, p_sensoryDisturbances, p_ataxia, p_opticNeuritis, p_dysesthesia, p_pain, p_depression, p_intentionTremor, p_lhermitteSign, p_nystagmus, p_diplopia, p_dysphagia, p_vertigo, p_paresthesia, p_maleSexualDysfunction, p_internuclearOphthalmoplegia, p_memoryImpairment]
  genes := [g_hlaDRB1, g_il7r, g_il2ra, g_tyk2, g_cd40, g_tnfrsf1a, g_bach2, g_tnfaip3, g_stat3, g_il10, g_cd28, g_egr2, g_ets1, g_irf8, g_satb1, g_ikzf1, g_rel, g_ptpn22]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.stepsWith .relatedTerm,
    skeleton.sharedIds, skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==
  (13, 4, 1, 7, 0, 1, 0, 23, 1, 18)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (37, 14, 23, 0, 0, 60, 4)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.MultipleSclerosis
