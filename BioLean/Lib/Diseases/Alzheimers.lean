import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `Alzheimer_Disease.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.Alzheimers
open BioLean.Disease

/-! ## Steps -/

def s_amyloidPlaqueFormation : Entity .phenotype := ⟨"BIOLEAN:alzheimers.amyloid_plaque_formation", "Amyloid Plaque Formation"⟩
def s_neurofibrillaryTangleFormation : Entity .phenotype := ⟨"BIOLEAN:alzheimers.neurofibrillary_tangle_formation", "Neurofibrillary Tangle Formation"⟩
def s_synapticDysfunction : Entity .phenotype := ⟨"BIOLEAN:alzheimers.synaptic_dysfunction", "Synaptic Dysfunction"⟩
def s_corticalStructuralConnectivityDegeneration : Entity .phenotype := ⟨"BIOLEAN:alzheimers.cortical_structural_connectivity_degeneration", "Cortical Structural Connectivity Degeneration"⟩
def s_neuroinflammation : Entity .phenotype := ⟨"BIOLEAN:alzheimers.neuroinflammation", "Neuroinflammation"⟩
def s_oxidativeStress : Entity .phenotype := ⟨"BIOLEAN:alzheimers.oxidative_stress", "Oxidative Stress"⟩
def s_mitochondrialQualityControlFailure : Entity .process := ⟨"GO:0000422", "autophagy of mitochondrion"⟩
def s_vascularDysfunction : Entity .phenotype := ⟨"BIOLEAN:alzheimers.vascular_dysfunction", "Vascular Dysfunction"⟩
def s_glymphaticClearanceFailure : Entity .phenotype := ⟨"BIOLEAN:alzheimers.glymphatic_clearance_failure", "Glymphatic Clearance Failure"⟩
def s_autophagyLysosomalDysfunction : Entity .phenotype := ⟨"BIOLEAN:alzheimers.autophagy_lysosomal_dysfunction", "Autophagy-Lysosomal Dysfunction"⟩
def s_hsv1ReactivationInRORBGlutamatergicNeurons : Entity .phenotype := ⟨"BIOLEAN:alzheimers.hsv_1_reactivation_in_rorb_glutamatergic_neurons", "HSV-1 Reactivation in RORB+ Glutamatergic Neurons"⟩
def s_intercellularTauTransmissionViaExtracellularVesicles : Entity .phenotype := ⟨"BIOLEAN:alzheimers.intercellular_tau_transmission_via_extracellular_vesicles", "Intercellular Tau Transmission via Extracellular Vesicles"⟩
def s_parp1MediatedParthanatos : Entity .phenotype := ⟨"BIOLEAN:alzheimers.parp1_mediated_parthanatos", "PARP1-Mediated Parthanatos"⟩
def s_adaptiveImmuneTCellResponseToTauPathology : Entity .phenotype := ⟨"BIOLEAN:alzheimers.adaptive_immune_t_cell_response_to_tau_pathology", "Adaptive Immune T Cell Response to Tau Pathology"⟩
def s_muscarinicM1ReceptorSignalingLoss : Entity .phenotype := ⟨"BIOLEAN:alzheimers.muscarinic_m1_receptor_signaling_loss", "Muscarinic M1 Receptor Signaling Loss"⟩
def s_basalForebrainCholinergicNeuronDegeneration : Entity .process := (⟨"GO:0007271", "synaptic transmission, cholinergic"⟩ : Entity .process).inCtx { anatomy := some (⟨"UBERON:0010010", "basal nucleus of telencephalon"⟩ : Entity .anatomy), cellType := some (⟨"CL:0000108", "cholinergic neuron"⟩ : Entity .cellType) }
def s_corticalAndEntorhinalNeuronalLoss : Entity .process := (⟨"GO:0008219", "cell death"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0000540", "neuron"⟩ : Entity .cellType) }
def s_complementMediatedMicroglialSynapseElimination : Entity .phenotype := ⟨"BIOLEAN:alzheimers.complement_mediated_microglial_synapse_elimination", "Complement-Mediated Microglial Synapse Elimination"⟩
def s_neuronalEndosomalLysosomalAcidificationFailure : Entity .phenotype := ⟨"BIOLEAN:alzheimers.neuronal_endosomal_lysosomal_acidification_failure", "Neuronal Endosomal-Lysosomal Acidification Failure"⟩
def s_selectiveVulnerabilityOfRORBEntorhinalExcitatoryNeurons : Entity .phenotype := ⟨"BIOLEAN:alzheimers.selective_vulnerability_of_rorb_entorhinal_excitatory_neurons", "Selective Vulnerability of RORB+ Entorhinal Excitatory Neurons"⟩
def s_necroptoticNeuronalDeath : Entity .process := (⟨"GO:0070266", "necroptotic process"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0000540", "neuron"⟩ : Entity .cellType) }
def s_senescentCellAccumulation : Entity .process := ⟨"GO:0090398", "cellular senescence"⟩
def s_oligodendrocyteAndMyelinDysfunction : Entity .phenotype := ⟨"BIOLEAN:alzheimers.oligodendrocyte_and_myelin_dysfunction", "Oligodendrocyte and Myelin Dysfunction"⟩
def s_glialAndPericyteMesenchymalDrift : Entity .phenotype := ⟨"BIOLEAN:alzheimers.glial_and_pericyte_mesenchymal_drift", "Glial and Pericyte Mesenchymal Drift"⟩
def s_microglialLipidDropletAccumulation : Entity .phenotype := ⟨"BIOLEAN:alzheimers.microglial_lipid_droplet_accumulation", "Microglial Lipid Droplet Accumulation"⟩
def s_interneuronDysfunctionAndNetworkHypersynchrony : Entity .phenotype := ⟨"BIOLEAN:alzheimers.interneuron_dysfunction_and_network_hypersynchrony", "Interneuron Dysfunction and Network Hypersynchrony"⟩
def s_tauInducedNucleocytoplasmicTransportFailure : Entity .process := (⟨"GO:0006913", "nucleocytoplasmic transport"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0000540", "neuron"⟩ : Entity .cellType) }
def s_scarna13NuclearNcRNAUpregulation : Entity .phenotype := ⟨"BIOLEAN:alzheimers.scarna13_nuclear_ncrna_upregulation", "scaRNA13 Nuclear ncRNA Upregulation"⟩
def s_brainNGlycanHyperglycosylation : Entity .phenotype := ⟨"BIOLEAN:alzheimers.brain_n_glycan_hyperglycosylation", "Brain N-Glycan Hyperglycosylation"⟩
def s_microMKKS63MicroproteinDepletion : Entity .phenotype := ⟨"BIOLEAN:alzheimers.micro_mkks63_microprotein_depletion", "Micro-MKKS63 Microprotein Depletion"⟩
def s_microglialOxidativePhosphorylationFailure : Entity .phenotype := ⟨"BIOLEAN:alzheimers.microglial_oxidative_phosphorylation_failure", "Microglial Oxidative Phosphorylation Failure"⟩

/-! ## Symptoms and other link targets -/

def p_memoryLoss : Entity .phenotype := ⟨"HP:0002354", "Memory impairment"⟩
def p_executiveDysfunction : Entity .phenotype := ⟨"HP:0033051", "Impaired executive functioning"⟩
def p_behavioralChanges : Entity .phenotype := ⟨"HP:0000708", "Atypical behavior"⟩
def p_aphasia : Entity .phenotype := ⟨"HP:0002381", "Aphasia"⟩
def p_apraxia : Entity .phenotype := ⟨"HP:0002186", "Apraxia"⟩
def p_agnosia : Entity .phenotype := ⟨"HP:0010524", "Disturbed sensory perception"⟩
def p_seizures : Entity .phenotype := ⟨"HP:0001250", "Seizure"⟩
def p_apathy : Entity .phenotype := ⟨"HP:0000741", "Apathy"⟩
def p_depression : Entity .phenotype := ⟨"HP:0000716", "Depression"⟩
def p_agitationAndAggression : Entity .phenotype := ⟨"HP:0000718", "Aggressive behavior"⟩
def p_anxiety : Entity .phenotype := ⟨"HP:0000739", "Anxiety"⟩
def p_sleepDisturbance : Entity .phenotype := ⟨"HP:0002360", "Sleep disturbance"⟩
def p_irritability : Entity .phenotype := ⟨"HP:0000737", "Irritability"⟩
def p_delusions : Entity .phenotype := ⟨"HP:0000746", "Delusion"⟩
def p_hallucinations : Entity .phenotype := ⟨"HP:0000738", "Hallucinations"⟩

/-! ## Genes -/

def g_app : Entity .gene := ⟨"HGNC:620", "APP"⟩
def g_psen1 : Entity .gene := ⟨"HGNC:9508", "PSEN1"⟩
def g_psen2 : Entity .gene := ⟨"HGNC:9509", "PSEN2"⟩
def g_apoe : Entity .gene := ⟨"HGNC:613", "APOE"⟩
def g_bin1 : Entity .gene := ⟨"HGNC:1052", "BIN1"⟩
def g_trem2 : Entity .gene := ⟨"HGNC:17761", "TREM2"⟩
def g_nlrp3 : Entity .gene := ⟨"HGNC:16400", "NLRP3"⟩
def g_pycard : Entity .gene := ⟨"HGNC:16608", "PYCARD"⟩
def g_lrp1 : Entity .gene := ⟨"HGNC:6692", "LRP1"⟩
def g_adam10 : Entity .gene := ⟨"HGNC:188", "ADAM10"⟩
def g_sorl1 : Entity .gene := ⟨"HGNC:11185", "SORL1"⟩
def g_abca7 : Entity .gene := ⟨"HGNC:37", "ABCA7"⟩
def g_clu : Entity .gene := ⟨"HGNC:2095", "CLU"⟩
def g_picalm : Entity .gene := ⟨"HGNC:15514", "PICALM"⟩
def g_cr1 : Entity .gene := ⟨"HGNC:2334", "CR1"⟩
def g_ms4a6a : Entity .gene := ⟨"HGNC:13375", "MS4A6A"⟩
def g_cd33 : Entity .gene := ⟨"HGNC:1659", "CD33"⟩
def g_epha1 : Entity .gene := ⟨"HGNC:3385", "EPHA1"⟩
def g_plcg2 : Entity .gene := ⟨"HGNC:9066", "PLCG2"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "Amyloid Plaque Formation", target := .phenotype s_amyloidPlaqueFormation, curie := s_amyloidPlaqueFormation.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000540", label := "neuron" }, { slot := "cell_types", curie := "CL:0000129", label := "microglial cell" }, { slot := "cell_types", curie := "CL:0000127", label := "astrocyte" }, { slot := "biological_processes", curie := "GO:0006457", label := "protein folding", modifier := "ABNORMAL" }, { slot := "biological_processes", curie := "GO:0034205", label := "amyloid-beta formation" }, { slot := "biological_processes", curie := "GO:1990000", label := "amyloid fibril formation", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0150076", label := "neuroinflammatory response" }, { slot := "genes", curie := "hgnc:620", label := "APP" }, { slot := "genes", curie := "hgnc:9508", label := "PSEN1" }, { slot := "genes", curie := "hgnc:9509", label := "PSEN2" }, { slot := "genes", curie := "hgnc:188", label := "ADAM10" }, { slot := "pathways", curie := "GO:0042982", label := "amyloid precursor protein metabolic process" }] },
  { name := "Neurofibrillary Tangle Formation", target := .phenotype s_neurofibrillaryTangleFormation, curie := s_neurofibrillaryTangleFormation.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000540", label := "neuron" }, { slot := "biological_processes", curie := "GO:0006468", label := "protein phosphorylation", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0007019", label := "microtubule depolymerization" }, { slot := "biological_processes", curie := "GO:1902988", label := "neurofibrillary tangle assembly", modifier := "INCREASED" }, { slot := "molecular_functions", curie := "GO:0050321", label := "tau-protein kinase activity", modifier := "INCREASED" }, { slot := "genes", curie := "hgnc:6893", label := "MAPT" }, { slot := "genes", curie := "hgnc:4617", label := "GSK3B" }, { slot := "pathways", curie := "GO:0006468", label := "protein phosphorylation" }] },
  { name := "Synaptic Dysfunction", target := .phenotype s_synapticDysfunction, curie := s_synapticDysfunction.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000540", label := "neuron" }, { slot := "biological_processes", curie := "GO:0007269", label := "neurotransmitter secretion", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0048167", label := "regulation of synaptic plasticity", modifier := "DECREASED" }, { slot := "chemical_entities", curie := "CHEBI:15355", label := "acetylcholine" }, { slot := "chemical_entities", curie := "CHEBI:14321", label := "glutamate(1-)" }, { slot := "chemical_entities", curie := "CHEBI:16865", label := "gamma-aminobutyric acid" }, { slot := "pathways", curie := "GO:0099504", label := "synaptic vesicle cycle" }, { slot := "pathways", curie := "GO:0050804", label := "modulation of chemical synaptic transmission" }] },
  { name := "Cortical Structural Connectivity Degeneration", target := .phenotype s_corticalStructuralConnectivityDegeneration, curie := s_corticalStructuralConnectivityDegeneration.curie,
    grounding := .noTerm, annotations := [{ slot := "locations", curie := "UBERON:0000956", label := "cerebral cortex" }, { slot := "locations", curie := "UBERON:0002316", label := "white matter" }] },
  { name := "Neuroinflammation", target := .phenotype s_neuroinflammation, curie := s_neuroinflammation.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000129", label := "microglial cell" }, { slot := "cell_types", curie := "CL:0000127", label := "astrocyte" }, { slot := "genes", curie := "hgnc:17761", label := "TREM2" }, { slot := "genes", curie := "hgnc:16400", label := "NLRP3" }, { slot := "genes", curie := "hgnc:16608", label := "PYCARD" }, { slot := "biological_processes", curie := "GO:0002253", label := "activation of immune response", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0001774", label := "microglial cell activation", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0048143", label := "astrocyte activation", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0001816", label := "cytokine production", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0006909", label := "phagocytosis" }, { slot := "molecular_functions", curie := "GO:0035591", label := "signaling adaptor activity" }, { slot := "molecular_functions", curie := "GO:0140608", label := "cysteine-type endopeptidase activator activity" }, { slot := "molecular_functions", curie := "GO:0004888", label := "transmembrane signaling receptor activity" }, { slot := "pathways", curie := "GO:0007249", label := "canonical NF-kappaB signal transduction" }, { slot := "pathways", curie := "GO:0044546", label := "NLRP3 inflammasome complex assembly" }] },
  { name := "Oxidative Stress", target := .phenotype s_oxidativeStress, curie := s_oxidativeStress.curie,
    grounding := .severalTerms, annotations := [{ slot := "biological_processes", curie := "GO:1903409", label := "reactive oxygen species biosynthetic process", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0006979", label := "response to oxidative stress", modifier := "DECREASED" }, { slot := "cellular_components", curie := "GO:0005739", label := "mitochondrion" }, { slot := "cellular_components", curie := "GO:0005886", label := "plasma membrane" }, { slot := "chemical_entities", curie := "CHEBI:26523", label := "reactive oxygen species" }, { slot := "chemical_entities", curie := "CHEBI:62764", label := "reactive nitrogen species" }, { slot := "pathways", curie := "GO:0022904", label := "respiratory electron transport chain" }] },
  { name := "Mitochondrial Quality-Control Failure", target := .process s_mitochondrialQualityControlFailure, curie := s_mitochondrialQualityControlFailure.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000540", label := "neuron" }, { slot := "cell_types", curie := "CL:0000129", label := "microglial cell" }, { slot := "biological_processes", curie := "GO:0000422", label := "autophagy of mitochondrion", modifier := "DECREASED" }, { slot := "cellular_components", curie := "GO:0005739", label := "mitochondrion" }] },
  { name := "Vascular Dysfunction", target := .phenotype s_vascularDysfunction, curie := s_vascularDysfunction.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000115", label := "endothelial cell" }, { slot := "cell_types", curie := "CL:0000669", label := "pericyte" }, { slot := "biological_processes", curie := "GO:1905603", label := "regulation of blood-brain barrier permeability", modifier := "DYSREGULATED" }, { slot := "biological_processes", curie := "GO:0120275", label := "cerebral blood circulation", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0097242", label := "amyloid-beta clearance", modifier := "DECREASED" }, { slot := "genes", curie := "hgnc:6692", label := "LRP1" }] },
  { name := "Glymphatic Clearance Failure", target := .phenotype s_glymphaticClearanceFailure, curie := s_glymphaticClearanceFailure.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000127", label := "astrocyte" }, { slot := "cellular_components", curie := "GO:0097450", label := "astrocyte end-foot" }, { slot := "biological_processes", curie := "GO:0097242", label := "amyloid-beta clearance", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0090660", label := "cerebrospinal fluid circulation", modifier := "DECREASED" }, { slot := "locations", curie := "UBERON:0014930", label := "perivascular space" }] },
  { name := "Autophagy-Lysosomal Dysfunction", target := .phenotype s_autophagyLysosomalDysfunction, curie := s_autophagyLysosomalDysfunction.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000540", label := "neuron" }, { slot := "biological_processes", curie := "GO:0006914", label := "autophagy", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0007041", label := "lysosomal transport", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0030163", label := "protein catabolic process", modifier := "DECREASED" }] },
  { name := "HSV-1 Reactivation in RORB+ Glutamatergic Neurons", target := .phenotype s_hsv1ReactivationInRORBGlutamatergicNeurons, curie := s_hsv1ReactivationInRORBGlutamatergicNeurons.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000679", label := "glutamatergic neuron" }, { slot := "biological_processes", curie := "GO:0019046", label := "release from viral latency", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0019079", label := "viral genome replication", modifier := "INCREASED" }] },
  { name := "Intercellular Tau Transmission via Extracellular Vesicles", target := .phenotype s_intercellularTauTransmissionViaExtracellularVesicles, curie := s_intercellularTauTransmissionViaExtracellularVesicles.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000540", label := "neuron" }, { slot := "cell_types", curie := "CL:0000129", label := "microglial cell" }, { slot := "biological_processes", curie := "GO:0140112", label := "extracellular vesicle biogenesis", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0009306", label := "protein secretion", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:1990000", label := "amyloid fibril formation", modifier := "INCREASED" }, { slot := "genes", curie := "hgnc:648", label := "ARC" }, { slot := "genes", curie := "hgnc:6893", label := "MAPT" }, { slot := "genes", curie := "hgnc:947", label := "BAIAP2" }] },
  { name := "PARP1-Mediated Parthanatos", target := .phenotype s_parp1MediatedParthanatos, curie := s_parp1MediatedParthanatos.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000540", label := "neuron" }, { slot := "cell_types", curie := "CL:0000129", label := "microglial cell" }, { slot := "biological_processes", curie := "GO:0006974", label := "DNA damage response", modifier := "ABNORMAL" }, { slot := "biological_processes", curie := "GO:0150076", label := "neuroinflammatory response", modifier := "INCREASED" }, { slot := "chemical_entities", curie := "CHEBI:15846", label := "NAD(+)" }, { slot := "chemical_entities", curie := "CHEBI:15422", label := "ATP" }, { slot := "genes", curie := "hgnc:270", label := "PARP1" }, { slot := "genes", curie := "hgnc:14929", label := "SIRT1" }] },
  { name := "Adaptive Immune T Cell Response to Tau Pathology", target := .phenotype s_adaptiveImmuneTCellResponseToTauPathology, curie := s_adaptiveImmuneTCellResponseToTauPathology.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000625", label := "CD8-positive, alpha-beta T cell" }, { slot := "cell_types", curie := "CL:0000129", label := "microglial cell" }, { slot := "biological_processes", curie := "GO:0010818", label := "T cell chemotaxis", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0001913", label := "T cell mediated cytotoxicity", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0032609", label := "type II interferon production", modifier := "INCREASED" }] },
  { name := "Muscarinic M1 Receptor Signaling Loss", target := .phenotype s_muscarinicM1ReceptorSignalingLoss, curie := s_muscarinicM1ReceptorSignalingLoss.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000540", label := "neuron" }, { slot := "cell_types", curie := "CL:0000108", label := "cholinergic neuron" }, { slot := "molecular_functions", curie := "GO:0016907", label := "G protein-coupled acetylcholine receptor activity", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0007207", label := "phospholipase C-activating G protein-coupled acetylcholine receptor signaling pathway", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0034205", label := "amyloid-beta formation", modifier := "INCREASED" }, { slot := "genes", curie := "hgnc:1950", label := "CHRM1" }, { slot := "genes", curie := "hgnc:195", label := "ADAM17" }, { slot := "genes", curie := "hgnc:4617", label := "GSK3B" }] },
  { name := "Basal Forebrain Cholinergic Neuron Degeneration", target := .process s_basalForebrainCholinergicNeuronDegeneration, curie := s_basalForebrainCholinergicNeuronDegeneration.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000108", label := "cholinergic neuron" }, { slot := "biological_processes", curie := "GO:0007271", label := "synaptic transmission, cholinergic", modifier := "DECREASED" }, { slot := "locations", curie := "UBERON:0010010", label := "basal nucleus of telencephalon" }] },
  { name := "Cortical and Entorhinal Neuronal Loss", target := .process s_corticalAndEntorhinalNeuronalLoss, curie := s_corticalAndEntorhinalNeuronalLoss.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000540", label := "neuron" }, { slot := "biological_processes", curie := "GO:0008219", label := "cell death", modifier := "INCREASED" }, { slot := "locations", curie := "UBERON:0002728", label := "entorhinal cortex" }, { slot := "locations", curie := "UBERON:0000956", label := "cerebral cortex" }] },
  { name := "Complement-Mediated Microglial Synapse Elimination", target := .phenotype s_complementMediatedMicroglialSynapseElimination, curie := s_complementMediatedMicroglialSynapseElimination.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000129", label := "microglial cell" }, { slot := "cell_types", curie := "CL:0000127", label := "astrocyte" }, { slot := "cell_types", curie := "CL:0000540", label := "neuron" }, { slot := "biological_processes", curie := "GO:0150062", label := "complement-mediated synapse pruning", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0006956", label := "complement activation", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0006909", label := "phagocytosis", modifier := "INCREASED" }, { slot := "genes", curie := "hgnc:1241", label := "C1QA" }, { slot := "genes", curie := "hgnc:1318", label := "C3" }, { slot := "genes", curie := "hgnc:6149", label := "ITGAM" }, { slot := "genes", curie := "hgnc:7036", label := "MFGE8" }] },
  { name := "Neuronal Endosomal-Lysosomal Acidification Failure", target := .phenotype s_neuronalEndosomalLysosomalAcidificationFailure, curie := s_neuronalEndosomalLysosomalAcidificationFailure.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000540", label := "neuron" }, { slot := "cell_types", curie := "CL:0000598", label := "pyramidal neuron" }, { slot := "biological_processes", curie := "GO:0007042", label := "lysosomal lumen acidification", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0006897", label := "endocytosis", modifier := "INCREASED" }, { slot := "cellular_components", curie := "GO:0005769", label := "early endosome" }, { slot := "genes", curie := "hgnc:620", label := "APP" }, { slot := "genes", curie := "hgnc:1052", label := "BIN1" }, { slot := "genes", curie := "hgnc:9508", label := "PSEN1" }] },
  { name := "Selective Vulnerability of RORB+ Entorhinal Excitatory Neurons", target := .phenotype s_selectiveVulnerabilityOfRORBEntorhinalExcitatoryNeurons, curie := s_selectiveVulnerabilityOfRORBEntorhinalExcitatoryNeurons.curie,
    grounding := .relatedTerm, annotations := [{ slot := "cell_types", curie := "CL:0000679", label := "glutamatergic neuron" }, { slot := "cell_types", curie := "CL:0000598", label := "pyramidal neuron" }, { slot := "biological_processes", curie := "GO:1990000", label := "amyloid fibril formation", modifier := "INCREASED" }, { slot := "genes", curie := "hgnc:10259", label := "RORB" }] },
  { name := "Necroptotic Neuronal Death", target := .process s_necroptoticNeuronalDeath, curie := s_necroptoticNeuronalDeath.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000540", label := "neuron" }, { slot := "biological_processes", curie := "GO:0070266", label := "necroptotic process", modifier := "INCREASED" }, { slot := "genes", curie := "hgnc:10019", label := "RIPK1" }, { slot := "genes", curie := "hgnc:10021", label := "RIPK3" }, { slot := "genes", curie := "hgnc:26617", label := "MLKL" }] },
  { name := "Senescent Cell Accumulation", target := .process s_senescentCellAccumulation, curie := s_senescentCellAccumulation.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000127", label := "astrocyte" }, { slot := "cell_types", curie := "CL:0000129", label := "microglial cell" }, { slot := "cell_types", curie := "CL:0002453", label := "oligodendrocyte precursor cell" }, { slot := "cell_types", curie := "CL:0000679", label := "glutamatergic neuron" }, { slot := "biological_processes", curie := "GO:0090398", label := "cellular senescence", modifier := "INCREASED" }, { slot := "genes", curie := "hgnc:1787", label := "CDKN2A" }] },
  { name := "Oligodendrocyte and Myelin Dysfunction", target := .phenotype s_oligodendrocyteAndMyelinDysfunction, curie := s_oligodendrocyteAndMyelinDysfunction.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000128", label := "oligodendrocyte" }, { slot := "cell_types", curie := "CL:0002453", label := "oligodendrocyte precursor cell" }, { slot := "cell_types", curie := "CL:0000129", label := "microglial cell" }, { slot := "biological_processes", curie := "GO:0042552", label := "myelination", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0008203", label := "cholesterol metabolic process", modifier := "DYSREGULATED" }, { slot := "genes", curie := "hgnc:613", label := "APOE" }, { slot := "genes", curie := "hgnc:620", label := "APP" }] },
  { name := "Glial and Pericyte Mesenchymal Drift", target := .phenotype s_glialAndPericyteMesenchymalDrift, curie := s_glialAndPericyteMesenchymalDrift.curie,
    grounding := .undirectedTerm, annotations := [{ slot := "cell_types", curie := "CL:0000127", label := "astrocyte" }, { slot := "cell_types", curie := "CL:0000128", label := "oligodendrocyte" }, { slot := "cell_types", curie := "CL:2000043", label := "brain pericyte" }, { slot := "biological_processes", curie := "GO:0048762", label := "mesenchymal cell differentiation", modifier := "ABNORMAL" }] },
  { name := "Microglial Lipid Droplet Accumulation", target := .phenotype s_microglialLipidDropletAccumulation, curie := s_microglialLipidDropletAccumulation.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000129", label := "microglial cell" }, { slot := "biological_processes", curie := "GO:0034389", label := "lipid droplet organization", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0006909", label := "phagocytosis", modifier := "DECREASED" }, { slot := "cellular_components", curie := "GO:0005811", label := "lipid droplet" }, { slot := "genes", curie := "hgnc:3569", label := "ACSL1" }, { slot := "genes", curie := "hgnc:613", label := "APOE" }] },
  { name := "Interneuron Dysfunction and Network Hypersynchrony", target := .phenotype s_interneuronDysfunctionAndNetworkHypersynchrony, curie := s_interneuronDysfunctionAndNetworkHypersynchrony.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:4023018", label := "pvalb GABAergic interneuron" }, { slot := "cell_types", curie := "CL:0000617", label := "GABAergic neuron" }, { slot := "molecular_functions", curie := "GO:0005248", label := "voltage-gated sodium channel activity", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0051932", label := "synaptic transmission, GABAergic", modifier := "DECREASED" }, { slot := "genes", curie := "hgnc:10585", label := "SCN1A" }] },
  { name := "Tau-Induced Nucleocytoplasmic Transport Failure", target := .process s_tauInducedNucleocytoplasmicTransportFailure, curie := s_tauInducedNucleocytoplasmicTransportFailure.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000540", label := "neuron" }, { slot := "biological_processes", curie := "GO:0006913", label := "nucleocytoplasmic transport", modifier := "DECREASED" }, { slot := "cellular_components", curie := "GO:0005643", label := "nuclear pore" }, { slot := "genes", curie := "hgnc:6893", label := "MAPT" }, { slot := "genes", curie := "hgnc:8068", label := "NUP98" }] },
  { name := "scaRNA13 Nuclear ncRNA Upregulation", target := .phenotype s_scarna13NuclearNcRNAUpregulation, curie := s_scarna13NuclearNcRNAUpregulation.curie,
    grounding := .relatedTerm, annotations := [{ slot := "cell_types", curie := "CL:0000540", label := "neuron" }, { slot := "biological_processes", curie := "GO:0000398", label := "mRNA splicing, via spliceosome" }] },
  { name := "Brain N-Glycan Hyperglycosylation", target := .phenotype s_brainNGlycanHyperglycosylation, curie := s_brainNGlycanHyperglycosylation.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000540", label := "neuron" }, { slot := "biological_processes", curie := "GO:0006487", label := "protein N-linked glycosylation", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0006048", label := "UDP-N-acetylglucosamine biosynthetic process", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:7770074", label := "protein O-linked glycosylation via N-acetylglucosamine", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0030213", label := "hyaluronan biosynthetic process", modifier := "DECREASED" }, { slot := "chemical_entities", curie := "CHEBI:59520", label := "N-glycan" }, { slot := "locations", curie := "UBERON:0000956", label := "cerebral cortex" }, { slot := "locations", curie := "UBERON:0002421", label := "hippocampal formation" }, { slot := "locations", curie := "UBERON:0001897", label := "dorsal plus ventral thalamus" }, { slot := "genes", curie := "hgnc:8907", label := "PGM3" }] },
  { name := "Micro-MKKS63 Microprotein Depletion", target := .phenotype s_microMKKS63MicroproteinDepletion, curie := s_microMKKS63MicroproteinDepletion.curie,
    grounding := .noTerm, annotations := [{ slot := "genes", curie := "hgnc:7108", label := "MKKS" }, { slot := "cellular_components", curie := "GO:0005739", label := "mitochondrion" }, { slot := "cellular_components", curie := "GO:0005741", label := "mitochondrial outer membrane" }] },
  { name := "Microglial Oxidative Phosphorylation Failure", target := .phenotype s_microglialOxidativePhosphorylationFailure, curie := s_microglialOxidativePhosphorylationFailure.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000129", label := "microglial cell" }, { slot := "biological_processes", curie := "GO:0006119", label := "oxidative phosphorylation", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0042776", label := "proton motive force-driven mitochondrial ATP synthesis", modifier := "DECREASED" }, { slot := "cellular_components", curie := "GO:0005739", label := "mitochondrion" }] }
]

def links : List UnsignedLink := [
  { id := "amyloidPlaqueFormation__neurofibrillaryTangleFormation", agent := s_amyloidPlaqueFormation, target := .phenotype s_neurofibrillaryTangleFormation, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 25941885, polarity := .supports, snippet := "The 'amyloid cascade hypothesis' posits that an extracellular build-up of amyloid-beta oligomers (Abeta-os) and polymers (fibrils) subsequently inducing toxic hyperphosphorylated (p)-Tau oligomers (p-Tau-os) and neurofibrillary tangles starts the sporadic late-onset Alzheimer's disease (LOAD)..." }] },
  { id := "amyloidPlaqueFormation__synapticDysfunction", agent := s_amyloidPlaqueFormation, target := .phenotype s_synapticDysfunction, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 22351073, polarity := .supports, snippet := "Generation of amyloid peptide (Abeta) is at the beginning of a cascade that leads to Alzheimer's disease (AD)... soluble assembly states of Abeta peptides can cause cognitive problems by disrupting synaptic function..." }] },
  { id := "amyloidPlaqueFormation__neuroinflammation", agent := s_amyloidPlaqueFormation, target := .phenotype s_neuroinflammation, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 23930978, polarity := .supports, snippet := "A vicious cycle of inflammation has been formed between Abeta accumulation, activated microglia, and microglial inflammatory mediators, which enhance Abeta deposition and neuroinflammation." }] },
  { id := "neurofibrillaryTangleFormation__synapticDysfunction", agent := s_neurofibrillaryTangleFormation, target := .phenotype s_synapticDysfunction, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 27662312, polarity := .supports, snippet := "Compelling evidence suggests that soluble amyloid-beta (Abeta) and hyperphosphorylated tau serve as toxins in the dysfunction of synaptic plasticity and aberrant neurotransmitter (NT) release at synapses consequently causing a cognitive decline in Alzheimer's disease (AD)." }] },
  { id := "neurofibrillaryTangleFormation__necroptoticNeuronalDeath", agent := s_neurofibrillaryTangleFormation, target := .process s_necroptoticNeuronalDeath, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 35971179, polarity := .supports, snippet := "Hyperphosphorylated tau could induce necroptosis in neuronal cells by promoting the formation of the RIPK1/RIPK3/MLKL necrosome." },
      { pmid := 35971179, polarity := .supports, snippet := "Furthermore, necroptosis stimulation, NF-κB activation, and cytokine induction have been detected in TauP301S mice and blocking necroptosis markedly ameliorated behavioral defects and excessive neuroinflammation in AD mice." }] },
  { id := "neurofibrillaryTangleFormation__intercellularTauTransmissionViaExtracellularVesicles", agent := s_neurofibrillaryTangleFormation, target := .phenotype s_intercellularTauTransmissionViaExtracellularVesicles, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 42372723, polarity := .supports, snippet := "Brain EVs purified from transgenic rTg4510 mutant tau mice (rTgWT) crossed with Arc knockout mice (rTgArc KO) contain less tau and reduced tau seeding potential." }] },
  { id := "neurofibrillaryTangleFormation__agnosia", agent := s_neurofibrillaryTangleFormation, target := .phenotype p_agnosia, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 26962052, polarity := .supports, snippet := "Voxel-wise contrasts against controls (at P < 0.05 family-wise error corrected) showed that (18)F-AV1451 and (18)F-FDG patterns in patients with posterior cortical atrophy ('visual variant of Alzheimer's disease', n = 7) specifically targeted the clinically affected posterior brain regions, while (11)C-PiB bound diffusely throughout the neocortex." }] },
  { id := "neurofibrillaryTangleFormation__aphasia", agent := s_neurofibrillaryTangleFormation, target := .phenotype p_aphasia, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 26962052, polarity := .supports, snippet := "Patients with logopenic variant primary progressive aphasia ('language variant of Alzheimer's disease', n = 5) demonstrated asymmetric left greater than right hemisphere (18)F-AV1451 uptake in three of five patients." }] },
  { id := "neurofibrillaryTangleFormation__corticalAndEntorhinalNeuronalLoss", agent := s_neurofibrillaryTangleFormation, target := .process s_corticalAndEntorhinalNeuronalLoss, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 9005861, polarity := .supports, snippet := "Both neuronal loss and neurofibrillary tangles increased in parallel with the duration and severity of illness, but the amount of neuronal loss exceeded by manyfold the amount of neurofibrillary tangles accumulated." },
      { pmid := 8699259, polarity := .supports, snippet := "Neuronal number in AD was inversely proportional to NFT formation and neuritic plaques, but was not related significantly to diffuse plaques or to total plaques." }] },
  { id := "neurofibrillaryTangleFormation__basalForebrainCholinergicNeuronDegeneration", agent := s_neurofibrillaryTangleFormation, target := .process s_basalForebrainCholinergicNeuronDegeneration, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 27811848, polarity := .supports, snippet := "The cholinergic cells of the NbM and their cholinoreceptive targets in EC exhibit particular sensitivity to neurofibrillary degeneration in the early stages of AD" }] },
  { id := "synapticDysfunction__corticalStructuralConnectivityDegeneration", agent := s_synapticDysfunction, target := .phenotype s_corticalStructuralConnectivityDegeneration, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 23380151, polarity := .supports, snippet := "The earliest changes are synaptic in nature and are detectable in particularly vulnerable white matter pathways such as the perforant path. These are followed by structural degradation in the transentorhinal region and subsequently neurodegeneration of the hippocampus as a result of accumulating pathology as well as deafferentation from entorhinal input." }] },
  { id := "synapticDysfunction__memoryLoss", agent := s_synapticDysfunction, target := .phenotype p_memoryLoss, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 27662312, polarity := .supports, snippet := "Compelling evidence suggests that soluble amyloid-beta (Abeta) and hyperphosphorylated tau serve as toxins in the dysfunction of synaptic plasticity and aberrant neurotransmitter (NT) release at synapses consequently causing a cognitive decline in Alzheimer's disease (AD)." }] },
  { id := "corticalStructuralConnectivityDegeneration__memoryLoss", agent := s_corticalStructuralConnectivityDegeneration, target := .phenotype p_memoryLoss, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 23294972, polarity := .supports, snippet := "On the other hand, much progress has been made in characterizing the longitudinal progression of AD pathology, which includes the formation of \"plaques and tangles\", a distinct topological pattern of atrophy of grey and white matter, and the concurrent decline of specific cognitive functions, beginning with mild memory impairments and ending with general debilitating dementia." }] },
  { id := "neuroinflammation__amyloidPlaqueFormation", agent := s_neuroinflammation, target := .phenotype s_amyloidPlaqueFormation, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 29293211, polarity := .supports, snippet := "ASC specks released by microglia bind rapidly to amyloid-β and increase the formation of amyloid-β oligomers and aggregates, acting as an inflammation-driven cross-seed for amyloid-β pathology." }] },
  { id := "neuroinflammation__neurofibrillaryTangleFormation", agent := s_neuroinflammation, target := .phenotype s_neurofibrillaryTangleFormation, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 34100905, polarity := .supports, snippet := "Together, these data suggest that TREM2-dependent activation of the DAM phenotype is essential in delaying Aβ-induced pathological tau propagation." },
      { pmid := 39381137, polarity := .refutes, snippet := "The absence of key components of the NLRP3 inflammasome pathway did not yield a beneficial effect on tau pathology or neurodegeneration in the preclinical Tau-P301S mouse model of AD." }] },
  { id := "neuroinflammation__oxidativeStress", agent := s_neuroinflammation, target := .phenotype s_oxidativeStress, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 21546088, polarity := .supports, snippet := "In age related diseases, such as Alzheimer's disease (AD), accumulating amyloid proteins elicit complement activation and a local, chronic inflammatory response that leads to attraction and activation of glial cells that, under such activation conditions, can produce neurotoxic substances, including pro-inflammatory cytokines and oxygen radicals." }] },
  { id := "neuroinflammation__vascularDysfunction", agent := s_neuroinflammation, target := .phenotype s_vascularDysfunction, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 36293539, polarity := .supports, snippet := "Aberrant remodeling of microvesselsis associated with blood-brain barrier breakdown, development of neuroinflammation, inadequate microcirculation in active brain regions, and leads to the dysfunction of the neurovascular unit and progressive neurological deficits." }] },
  { id := "neuroinflammation__senescentCellAccumulation", agent := s_neuroinflammation, target := .process s_senescentCellAccumulation, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 23770676, polarity := .supports, snippet := "Treatment with Caspase 1 or IL-1R inhibitors (Fig 6i, S6i) but not TGFBRI inhibitors (Fig S6j), blunted the expression of SASP components during OIS, suggesting that activation of the inflammasome was a cause rather than an effect of the SASP." }] },
  { id := "oxidativeStress__synapticDysfunction", agent := s_oxidativeStress, target := .phenotype s_synapticDysfunction, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 34416493, polarity := .supports, snippet := "Emerging evidence suggests that accumulated oxidative stress may be one of the key mechanisms causing cognitive aging and neurodegenerative diseases such as Alzheimer's disease (AD)." }] },
  { id := "mitochondrialQualityControlFailure__amyloidPlaqueFormation", agent := s_mitochondrialQualityControlFailure, target := .phenotype s_amyloidPlaqueFormation, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 30742114, polarity := .supports, snippet := "Mitophagy diminishes insoluble Aβ1-42 and Aβ1-40 and prevents cognitive impairment in an APP/PS1 mouse model through microglial phagocytosis of extracellular Aβ plaques and suppression of neuroinflammation." }] },
  { id := "mitochondrialQualityControlFailure__neurofibrillaryTangleFormation", agent := s_mitochondrialQualityControlFailure, target := .phenotype s_neurofibrillaryTangleFormation, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 30742114, polarity := .supports, snippet := "Mitophagy enhancement abolishes AD-related tau hyperphosphorylation in human neuronal cells" },
      { pmid := 30742114, polarity := .supports, snippet := "reverses memory impairment in transgenic tau nematodes and mice." }] },
  { id := "mitochondrialQualityControlFailure__memoryLoss", agent := s_mitochondrialQualityControlFailure, target := .phenotype p_memoryLoss, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 30742114, polarity := .supports, snippet := "In both amyloid-β (Aβ) and tau Caenorhabditis elegans models of AD, mitophagy stimulation (through NAD+ supplementation, urolithin A, and actinonin) reverses memory impairment through PINK-1 (PTEN-induced kinase-1)-, PDR-1 (Parkinson's disease-related-1; parkin)-, or DCT-1 (DAF-16/FOXO-controlled germline-tumor affecting-1)-dependent pathways." }] },
  { id := "mitochondrialQualityControlFailure__neuroinflammation", agent := s_mitochondrialQualityControlFailure, target := .phenotype s_neuroinflammation, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 21151103, polarity := .supports, snippet := "Depletion of autophagic proteins promoted the accumulation of dysfunctional mitochondria and cytosolic translocation of mitochondrial DNA (mtDNA) in response to lipopolysaccharide (LPS) and ATP in macrophages." },
      { pmid := 30742114, polarity := .supports, snippet := "Mitophagy diminishes insoluble Aβ1-42 and Aβ1-40 and prevents cognitive impairment in an APP/PS1 mouse model through microglial phagocytosis of extracellular Aβ plaques and suppression of neuroinflammation." }] },
  { id := "vascularDysfunction__amyloidPlaqueFormation", agent := s_vascularDysfunction, target := .phenotype s_amyloidPlaqueFormation, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 28902142, polarity := .supports, snippet := "Thus, current evidence suggests that BBB dysfunction may causatively and consequently contribute to AD pathogenesis, forming a vicious cycle between brain Abeta accumulation and neurovascular unit impairments during disease progression." }] },
  { id := "vascularDysfunction__synapticDysfunction", agent := s_vascularDysfunction, target := .phenotype s_synapticDysfunction, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 36293539, polarity := .supports, snippet := "Aberrant remodeling of microvesselsis associated with blood-brain barrier breakdown, development of neuroinflammation, inadequate microcirculation in active brain regions, and leads to the dysfunction of the neurovascular unit and progressive neurological deficits." }] },
  { id := "glymphaticClearanceFailure__amyloidPlaqueFormation", agent := s_glymphaticClearanceFailure, target := .phenotype s_amyloidPlaqueFormation, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 28899014, polarity := .supports, snippet := "Specific disruption of slow wave activity correlated with an increase in amyloid-β40" },
      { pmid := 29632177, polarity := .supports, snippet := "one night of sleep deprivation, relative to baseline, resulted in a significant increase in Aβ burden in the right hippocampus and thalamus" }] },
  { id := "autophagyLysosomalDysfunction__amyloidPlaqueFormation", agent := s_autophagyLysosomalDysfunction, target := .phenotype s_amyloidPlaqueFormation, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 18497889, polarity := .supports, snippet := "In transgenic mice that express human amyloid precursor protein (APP), a model for AD, genetic reduction of Becn1 expression increased intraneuronal amyloid beta (Abeta) accumulation, extracellular Abeta deposition, and neurodegeneration and caused microglial changes and profound neuronal ultrastructural abnormalities." },
      { pmid := 18497889, polarity := .supports, snippet := "Here we report that beclin 1, a protein with a key role in autophagy, was decreased in affected brain regions of patients with Alzheimer disease (AD) early in the disease process." }] },
  { id := "autophagyLysosomalDysfunction__neurofibrillaryTangleFormation", agent := s_autophagyLysosomalDysfunction, target := .phenotype s_neurofibrillaryTangleFormation, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 22998728, polarity := .supports, snippet := "Phosphorylated tau was significantly accumulated in Atg7 cKO brains, but neurofibrillary tangles that typify end-stage human tauopathy were not apparent." }] },
  { id := "hsv1ReactivationInRORBGlutamatergicNeurons__synapticDysfunction", agent := s_hsv1ReactivationInRORBGlutamatergicNeurons, target := .phenotype s_synapticDysfunction, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 42094473, polarity := .supports, snippet := "Integrative single-nucleus analyses resolve direct evidence of HSV-1 expression in RORB+ glutamatergic neurons, implicating viral reactivation in a neuronal population progressively lost during dementia." }] },
  { id := "intercellularTauTransmissionViaExtracellularVesicles__neurofibrillaryTangleFormation", agent := s_intercellularTauTransmissionViaExtracellularVesicles, target := .phenotype s_neurofibrillaryTangleFormation, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 42372723, polarity := .supports, snippet := "These results show that Arc is critical for the packaging of tau in EVs, which plays a significant role in intercellular tau transmission." }] },
  { id := "parp1MediatedParthanatos__neuroinflammation", agent := s_parp1MediatedParthanatos, target := .phenotype s_neuroinflammation, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 42413719, polarity := .supports, snippet := "NF-κB-induced neuroinflammation, dysregulation of mitophagy, and disruption of the neuroprotective SIRT1 signaling pathway" }] },
  { id := "parp1MediatedParthanatos__oxidativeStress", agent := s_parp1MediatedParthanatos, target := .phenotype s_oxidativeStress, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 42413719, polarity := .supports, snippet := "dysregulation of mitophagy, and disruption of the neuroprotective SIRT1 signaling pathway" }] },
  { id := "parp1MediatedParthanatos__mitochondrialQualityControlFailure", agent := s_parp1MediatedParthanatos, target := .process s_mitochondrialQualityControlFailure, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 42413719, polarity := .supports, snippet := "precursors of NAD+ such as nicotinamide and NMN attenuate Aβ deposition, normalize metabolism, and ameliorate cognitive decline" }] },
  { id := "adaptiveImmuneTCellResponseToTauPathology__synapticDysfunction", agent := s_adaptiveImmuneTCellResponseToTauPathology, target := .phenotype s_synapticDysfunction, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 36890231, polarity := .supports, snippet := "Inhibition of interferon-γ and PDCD1 signalling both significantly ameliorated brain atrophy." }] },
  { id := "muscarinicM1ReceptorSignalingLoss__amyloidPlaqueFormation", agent := s_muscarinicM1ReceptorSignalingLoss, target := .phenotype s_amyloidPlaqueFormation, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 16504943, polarity := .supports, snippet := "The mechanism underlying the effect on the Abeta pathology was caused by the selective activation of ADAM17, thereby shifting APP processing toward the nonamyloidogenic pathway, whereas the reduction in tau pathology is mediated by decreased GSK3beta activity." },
      { pmid := 21704011, polarity := .supports, snippet := "Ablating the M(1)R increased plaque and tangle levels in the brains of 3xTgAD mice" }] },
  { id := "muscarinicM1ReceptorSignalingLoss__neurofibrillaryTangleFormation", agent := s_muscarinicM1ReceptorSignalingLoss, target := .phenotype s_neurofibrillaryTangleFormation, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 21704011, polarity := .supports, snippet := "tau hyperphosphorylation and potentiation of amyloidogenic processing in the mice with AD lacking M(1)R were attributed to changes in the glycogen synthase kinase 3β and protein kinase C activities" }] },
  { id := "basalForebrainCholinergicNeuronDegeneration__muscarinicM1ReceptorSignalingLoss", agent := s_basalForebrainCholinergicNeuronDegeneration, target := .phenotype s_muscarinicM1ReceptorSignalingLoss, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 7058341, polarity := .supports, snippet := "Recent evidence indicates that the nucleus basalis of Meynert, a distinct population of basal forebrain neurons, is a major source of cholinergic innervation of the cerebral cortex." }] },
  { id := "basalForebrainCholinergicNeuronDegeneration__corticalAndEntorhinalNeuronalLoss", agent := s_basalForebrainCholinergicNeuronDegeneration, target := .process s_corticalAndEntorhinalNeuronalLoss, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 27811848, polarity := .supports, snippet := "In a large cohort of age-matched older adults ranging from cognitively normal to AD, we demonstrate that basal forebrain volume predicts longitudinal entorhinal degeneration." }] },
  { id := "basalForebrainCholinergicNeuronDegeneration__memoryLoss", agent := s_basalForebrainCholinergicNeuronDegeneration, target := .phenotype p_memoryLoss, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 7046051, polarity := .supports, snippet := "Significant cholinergic dysfunctions occur in the aged and demented central nervous system, relationships between these changes and loss of memory exist, similar memory deficits can be artificially induced by blocking cholinergic mechanisms in young subjects" },
      { pmid := 27811848, polarity := .supports, snippet := "We provide evidence that basal forebrain pathology precedes and predicts both entorhinal pathology and memory impairment, challenging the widely held belief that AD has a cortical origin." }] },
  { id := "corticalAndEntorhinalNeuronalLoss__memoryLoss", agent := s_corticalAndEntorhinalNeuronalLoss, target := .phenotype p_memoryLoss, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 9005861, polarity := .supports, snippet := "These data suggest that neuronal loss in association areas such as the superior temporal sulcus contributes directly to cognitive impairment in AD." },
      { pmid := 8699259, polarity := .supports, snippet := "The EC is affected severely in Alzheimer disease (AD), likely contributing to memory impairment." }] },
  { id := "complementMediatedMicroglialSynapseElimination__synapticDysfunction", agent := s_complementMediatedMicroglialSynapseElimination, target := .phenotype s_synapticDysfunction, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 27033548, polarity := .supports, snippet := "Here we show in mouse models that complement and microglia mediate synaptic loss early in AD." }] },
  { id := "neuronalEndosomalLysosomalAcidificationFailure__amyloidPlaqueFormation", agent := s_neuronalEndosomalLysosomalAcidificationFailure, target := .phenotype s_amyloidPlaqueFormation, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 35654956, polarity := .supports, snippet := "Quantitative analyses confirm that individual neurons exhibiting PANTHOS are the principal source of senile plaques in amyloid precursor protein AD models." }] },
  { id := "neuronalEndosomalLysosomalAcidificationFailure__autophagyLysosomalDysfunction", agent := s_neuronalEndosomalLysosomalAcidificationFailure, target := .phenotype s_autophagyLysosomalDysfunction, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 37494443, polarity := .supports, snippet := "Elevated APP-βCTF Tyr682 phosphorylation in two mouse AD models similarly disrupts v-ATPase function." }] },
  { id := "selectiveVulnerabilityOfRORBEntorhinalExcitatoryNeurons__neurofibrillaryTangleFormation", agent := s_selectiveVulnerabilityOfRORBEntorhinalExcitatoryNeurons, target := .phenotype s_neurofibrillaryTangleFormation, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 33432193, polarity := .supports, snippet := "Alzheimer's disease (AD) is characterized by the selective vulnerability of specific neuronal populations, the molecular signatures of which are largely unknown." }] },
  { id := "necroptoticNeuronalDeath__neuroinflammation", agent := s_necroptoticNeuronalDeath, target := .phenotype s_neuroinflammation, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 28758999, polarity := .supports, snippet := "In addition, we found that the set of genes regulated by RIPK1 overlapped significantly with multiple independent AD transcriptomic signatures, indicating that RIPK1 activity could explain a substantial portion of transcriptomic changes in AD." }] },
  { id := "necroptoticNeuronalDeath__corticalAndEntorhinalNeuronalLoss", agent := s_necroptoticNeuronalDeath, target := .process s_corticalAndEntorhinalNeuronalLoss, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 28758999, polarity := .supports, snippet := "We found that necroptosis was activated in postmortem human AD brains, positively correlated with Braak stage, and inversely correlated with brain weight and cognitive scores." }] },
  { id := "senescentCellAccumulation__neurofibrillaryTangleFormation", agent := s_senescentCellAccumulation, target := .phenotype s_neurofibrillaryTangleFormation, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 30232451, polarity := .supports, snippet := "Collectively, these results show that senescent cells have a role in the initiation and progression of tau-mediated disease, and suggest that targeting senescent cells may provide a therapeutic avenue for the treatment of these pathologies." }] },
  { id := "senescentCellAccumulation__neuroinflammation", agent := s_senescentCellAccumulation, target := .phenotype s_neuroinflammation, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 30936558, polarity := .supports, snippet := "Our findings suggest a role for Aβ-induced OPC cell senescence in neuroinflammation and cognitive deficits in AD, and a potential therapeutic benefit of senolytic treatments." }] },
  { id := "oligodendrocyteAndMyelinDysfunction__amyloidPlaqueFormation", agent := s_oligodendrocyteAndMyelinDysfunction, target := .phenotype s_amyloidPlaqueFormation, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 37258678, polarity := .supports, snippet := "Mechanistically, myelin dysfunction causes the accumulation of the Aβ-producing machinery within axonal swellings and increases the cleavage of cortical amyloid precursor protein." }] },
  { id := "microglialLipidDropletAccumulation__neurofibrillaryTangleFormation", agent := s_microglialLipidDropletAccumulation, target := .phenotype s_neurofibrillaryTangleFormation, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 38480892, polarity := .supports, snippet := "Additionally, conditioned media from lipid droplet-containing microglia lead to Tau phosphorylation and neurotoxicity in an APOE-dependent manner." }] },
  { id := "microglialLipidDropletAccumulation__neuroinflammation", agent := s_microglialLipidDropletAccumulation, target := .phenotype s_neuroinflammation, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 31959936, polarity := .supports, snippet := "RNA-sequencing analysis of LDAM revealed a transcriptional profile driven by innate inflammation that is distinct from previously reported microglial states." }] },
  { id := "interneuronDysfunctionAndNetworkHypersynchrony__memoryLoss", agent := s_interneuronDysfunctionAndNetworkHypersynchrony, target := .phenotype p_memoryLoss, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 22541439, polarity := .supports, snippet := "Restoring Nav1.1 levels in hAPP mice by Nav1.1-BAC expression increased inhibitory synaptic activity and gamma oscillations and reduced hypersynchrony, memory deficits, and premature mortality." },
      { pmid := 27696483, polarity := .supports, snippet := "However, patients with subclinical epileptiform activity showed faster declines in global cognition, determined by the Mini-Mental State Examination (3.9 points/year in patients with epileptiform activity vs 1.6 points/year in patients without; p = 0.006), and in executive function (p = 0.01)." }] },
  { id := "interneuronDysfunctionAndNetworkHypersynchrony__seizures", agent := s_interneuronDysfunctionAndNetworkHypersynchrony, target := .phenotype p_seizures, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 22541439, polarity := .supports, snippet := "Electroencephalographic recordings in hAPP mice revealed spontaneous epileptiform discharges, indicating network hypersynchrony, primarily during reduced gamma oscillatory activity." },
      { pmid := 27696483, polarity := .supports, snippet := "Subclinical epileptiform activity was detected in 42.4% of AD patients and 10.5% of controls (p = 0.02)." }] },
  { id := "tauInducedNucleocytoplasmicTransportFailure__neurofibrillaryTangleFormation", agent := s_tauInducedNucleocytoplasmicTransportFailure, target := .phenotype s_neurofibrillaryTangleFormation, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 30189209, polarity := .supports, snippet := "Furthermore, the nucleoporin Nup98 accumulates in the cell bodies of some tangle-bearing neurons and can facilitate tau aggregation in vitro." }] },
  { id := "scarna13NuclearNcRNAUpregulation__neurofibrillaryTangleFormation", agent := s_scarna13NuclearNcRNAUpregulation, target := .phenotype s_neurofibrillaryTangleFormation, targetKind := .step, linkType := "UNKNOWN",
    candidates := [
      { pmid := 42432296, polarity := .supports, snippet := "Perturbation of scaRNA13 altered splicing patterns and global translational capacity, accompanied by altered tau aggregation- and phosphorylation-related phenotypes in neuronal cell systems" }] },
  { id := "brainNGlycanHyperglycosylation__memoryLoss", agent := s_brainNGlycanHyperglycosylation, target := .phenotype p_memoryLoss, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 42265388, polarity := .supports, snippet := "Notably, shPGM3-treated 5xFAD as well as PS19 mice exhibited significant improvement in social memory interaction patterns when compared with the shScr-treated mice" },
      { pmid := 42265388, polarity := .supports, snippet := "These data reinforce that lowering excessive N-glycosylation is sufficient to enhance cognitive outcomes and highlight hyperglycosylation as an actionable target for dementia-related memory decline in mice." },
      { pmid := 42265388, polarity := .supports, snippet := "By contrast, glucosamine-treated 5xFAD mice exhibited a further exacerbation of social memory deficits, showing no recognition of previously encountered conspecifics across trials" },
      { pmid := 42265388, polarity := .supports, snippet := "Notably, our data indicate that neither OST inhibition nor shRNA-mediated inhibition of PGM3 significantly impacted neuroinflammatory markers such as astrocytosis or GFAP levels, nor did they substantially alter amyloid-beta formation in the mouse model." }] },
  { id := "microMKKS63MicroproteinDepletion__microglialOxidativePhosphorylationFailure", agent := s_microMKKS63MicroproteinDepletion, target := .phenotype s_microglialOxidativePhosphorylationFailure, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 42736449, polarity := .supports, snippet := "Seahorse Mito Stress Test analysis showed significant reductions in basal oxygen consumption rate (OCR), ATP-linked OCR and maximal respiration across KO lines relative to nontargeting controls" },
      { pmid := 42736449, polarity := .supports, snippet := "we generated two independent polyclonal CRISPR–Cas9 KO HMC3 lines using single-guide RNAs (sgRNAs) disrupting the micro-MKKS63 smORF while preserving the mORF" }] }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0004975", "Alzheimer disease"⟩
  source := "DisMech Alzheimer_Disease.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_memoryLoss, p_executiveDysfunction, p_behavioralChanges, p_aphasia, p_apraxia, p_agnosia, p_seizures, p_apathy, p_depression, p_agitationAndAggression, p_anxiety, p_sleepDisturbance, p_irritability, p_delusions, p_hallucinations]
  genes := [g_app, g_psen1, g_psen2, g_apoe, g_bin1, g_trem2, g_nlrp3, g_pycard, g_lrp1, g_adam10, g_sorl1, g_abca7, g_clu, g_picalm, g_cr1, g_ms4a6a, g_cd33, g_epha1, g_plcg2]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.stepsWith .relatedTerm,
    skeleton.sharedIds, skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==
  (31, 6, 2, 20, 1, 2, 0, 15, 0, 19)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (57, 47, 10, 0, 0, 73, 0)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.Alzheimers
