import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `Parkinsons_Disease.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.Parkinsons
open BioLean.Disease

/-! ## Steps -/

def s_dopaminergicNeuronLoss : Entity .process := (⟨"GO:0042416", "dopamine biosynthetic process"⟩ : Entity .process).inCtx { anatomy := some (⟨"UBERON:0002038", "substantia nigra"⟩ : Entity .anatomy), cellType := some (⟨"CL:0000700", "dopaminergic neuron"⟩ : Entity .cellType) }
def s_striatalDopamineDeficiency : Entity .phenotype := ⟨"BIOLEAN:parkinsons.striatal_dopamine_deficiency", "Striatal Dopamine Deficiency"⟩
def s_basalGangliaCircuitDysfunction : Entity .process := (⟨"GO:0051932", "synaptic transmission, GABAergic"⟩ : Entity .process).inCtx { anatomy := some (⟨"UBERON:0002420", "basal ganglion"⟩ : Entity .anatomy) }
def s_alphaSynucleinAggregation : Entity .process := ⟨"GO:0070841", "inclusion body assembly"⟩
def s_mitochondrialDysfunction : Entity .phenotype := ⟨"BIOLEAN:parkinsons.mitochondrial_dysfunction", "Mitochondrial Dysfunction"⟩
def s_pgc1alphaTranscriptionalProgramRepression : Entity .phenotype := ⟨"BIOLEAN:parkinsons.pgc_1alpha_transcriptional_program_repression", "PGC-1alpha Transcriptional Program Repression"⟩
def s_mapkDysregulation : Entity .phenotype := ⟨"BIOLEAN:parkinsons.mapk_dysregulation", "MAPK Dysregulation"⟩
def s_neuroinflammation : Entity .phenotype := ⟨"BIOLEAN:parkinsons.neuroinflammation", "Neuroinflammation"⟩
def s_reactiveAstrogliosis : Entity .phenotype := ⟨"BIOLEAN:parkinsons.reactive_astrogliosis", "Reactive Astrogliosis"⟩
def s_complementC3C3aRActivationInDepression : Entity .phenotype := ⟨"BIOLEAN:parkinsons.complement_c3_c3ar_activation_in_depression", "Complement C3-C3aR Activation in Depression"⟩
def s_serotonergicRapheNeuronLoss : Entity .phenotype := ⟨"BIOLEAN:parkinsons.serotonergic_raphe_neuron_loss", "Serotonergic Raphe Neuron Loss"⟩
def s_posteriorCorticalAndLimbicAtrophy : Entity .phenotype := ⟨"BIOLEAN:parkinsons.posterior_cortical_and_limbic_atrophy", "Posterior Cortical and Limbic Atrophy"⟩
def s_autophagyLysosomePathwayDysfunction : Entity .phenotype := ⟨"BIOLEAN:parkinsons.autophagy_lysosome_pathway_dysfunction", "Autophagy-Lysosome Pathway Dysfunction"⟩
def s_lrrk2GTPaseDomainDysregulation : Entity .phenotype := ⟨"BIOLEAN:parkinsons.lrrk2_gtpase_domain_dysregulation", "LRRK2 GTPase Domain Dysregulation"⟩
def s_gutMicrobiomeDysbiosis : Entity .phenotype := ⟨"BIOLEAN:parkinsons.gut_microbiome_dysbiosis", "Gut Microbiome Dysbiosis"⟩
def s_intestinalTightJunctionProteinLoss : Entity .process := (⟨"GO:0120193", "tight junction organization"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0002563", "intestinal epithelial cell"⟩ : Entity .cellType) }
def s_intestinalInflammationAndBarrierDysfunction : Entity .process := ⟨"GO:0006954", "inflammatory response"⟩
def s_entericAlphaSynucleinSeeding : Entity .process := (⟨"GO:0070841", "inclusion body assembly"⟩ : Entity .process).inCtx { anatomy := some (⟨"UBERON:0002005", "enteric nervous system"⟩ : Entity .anatomy), cellType := some (⟨"CL:0007011", "enteric neuron"⟩ : Entity .cellType) }
def s_vagalBrainstemAlphaSynucleinPropagation : Entity .phenotype := ⟨"BIOLEAN:parkinsons.vagal_brainstem_alpha_synuclein_propagation", "Vagal-Brainstem Alpha-Synuclein Propagation"⟩
def s_pontineTegmentalAlphaSynucleinPathology : Entity .process := (⟨"GO:0070841", "inclusion body assembly"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0000540", "neuron"⟩ : Entity .cellType) }
def s_lossOfDescendingDriveToInhibitoryPremotorNeurons : Entity .phenotype := ⟨"BIOLEAN:parkinsons.loss_of_descending_drive_to_inhibitory_premotor_neurons", "Loss of Descending Drive to Inhibitory Premotor Neurons"⟩
def s_remSleepMuscleAtoniaLoss : Entity .phenotype := ⟨"BIOLEAN:parkinsons.rem_sleep_muscle_atonia_loss", "REM Sleep Muscle Atonia Loss"⟩
def s_centralAlphaSynucleinInitiation : Entity .process := (⟨"GO:0070841", "inclusion body assembly"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0000700", "dopaminergic neuron"⟩ : Entity .cellType) }
def s_nigralCellularSenescence : Entity .process := ⟨"GO:0090398", "cellular senescence"⟩
def s_oxidativeStress : Entity .phenotype := ⟨"BIOLEAN:parkinsons.oxidative_stress", "Oxidative Stress"⟩
def s_calciumDysregulation : Entity .phenotype := ⟨"BIOLEAN:parkinsons.calcium_dysregulation", "Calcium Dysregulation"⟩
def s_endoplasmicReticulumStress : Entity .phenotype := ⟨"BIOLEAN:parkinsons.endoplasmic_reticulum_stress", "Endoplasmic Reticulum Stress"⟩
def s_synapticDysfunction : Entity .phenotype := ⟨"BIOLEAN:parkinsons.synaptic_dysfunction", "Synaptic Dysfunction"⟩
def s_ironAccumulationAndFerroptosis : Entity .phenotype := ⟨"BIOLEAN:parkinsons.iron_accumulation_and_ferroptosis", "Iron Accumulation and Ferroptosis"⟩
def s_bloodBrainBarrierDysfunction : Entity .phenotype := ⟨"BIOLEAN:parkinsons.blood_brain_barrier_dysfunction", "Blood-Brain Barrier Dysfunction"⟩
def s_metabolicDysfunctionAndWeightLoss : Entity .process := ⟨"GO:0008152", "metabolic process"⟩
def s_pp2aPhosphataseActivationFailure : Entity .function := ⟨"GO:0004722", "protein serine/threonine phosphatase activity"⟩
def s_postsynapticD2D3ReceptorOccupancyByAgonistTherapy : Entity .function := (⟨"GO:0001591", "dopamine neurotransmitter receptor activity, coupled via Gi/Go"⟩ : Entity .function).inCtx { anatomy := some (⟨"UBERON:0002435", "striatum"⟩ : Entity .anatomy) }
def s_pharyngealPeripheralNerveAlphaSynucleinPathology : Entity .phenotype := ⟨"BIOLEAN:parkinsons.pharyngeal_peripheral_nerve_alpha_synuclein_pathology", "Pharyngeal Peripheral Nerve Alpha-Synuclein Pathology"⟩
def s_cardiacAndVascularSympatheticNoradrenergicDenervation : Entity .phenotype := ⟨"BIOLEAN:parkinsons.cardiac_and_vascular_sympathetic_noradrenergic_denervation", "Cardiac and Vascular Sympathetic Noradrenergic Denervation"⟩
def s_intermediolateralNucleusPreganglionicNeuronLoss : Entity .phenotype := ⟨"BIOLEAN:parkinsons.intermediolateral_nucleus_preganglionic_neuron_loss", "Intermediolateral Nucleus Preganglionic Neuron Loss"⟩
def s_deficientNorepinephrineReleaseOnStanding : Entity .process := (⟨"GO:0048243", "norepinephrine secretion"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:3000002", "sympathetic noradrenergic neuron"⟩ : Entity .cellType) }
def s_failureOfBaroreflexMediatedVasoconstriction : Entity .process := ⟨"GO:0001987", "vasoconstriction of artery involved in baroreceptor response to lowering of systemic arterial blood pressure"⟩

/-! ## Symptoms and other link targets -/

def p_restingTremor : Entity .phenotype := ⟨"HP:0002322", "Resting tremor"⟩
def p_bradykinesia : Entity .phenotype := ⟨"HP:0002067", "Bradykinesia"⟩
def p_rigidity : Entity .phenotype := ⟨"HP:0002063", "Rigidity"⟩
def p_posturalInstability : Entity .phenotype := ⟨"HP:0002172", "Postural instability"⟩
def p_hyposmia : Entity .phenotype := ⟨"HP:0004409", "Hyposmia"⟩
def p_constipation : Entity .phenotype := ⟨"HP:0002019", "Constipation"⟩
def p_depression : Entity .phenotype := ⟨"HP:0000716", "Depression"⟩
def p_remSleepBehaviorDisorder : Entity .phenotype := ⟨"HP:5200291", "REM sleep behavior disorder"⟩
def p_cognitiveImpairment : Entity .phenotype := ⟨"HP:0100543", "Cognitive impairment"⟩
def p_excessiveDaytimeSomnolence : Entity .phenotype := ⟨"HP:0001262", "Excessive daytime somnolence"⟩
def p_apathy : Entity .phenotype := ⟨"HP:0000741", "Apathy"⟩
def p_fatigue : Entity .phenotype := ⟨"HP:0012378", "Fatigue"⟩
def p_dystonia : Entity .phenotype := ⟨"HP:0001332", "Dystonia"⟩
def p_weightLoss : Entity .phenotype := ⟨"HP:0001824", "Weight loss"⟩
def p_impulseControlBehaviors : Entity .phenotype := ⟨"HP:0100710", "Impulsivity"⟩
def p_anxiety : Entity .phenotype := ⟨"HP:0000739", "Anxiety"⟩
def p_freezingOfGait : Entity .phenotype := ⟨"HP:0031825", "Freezing of gait"⟩
def p_insomnia : Entity .phenotype := ⟨"HP:0100785", "Insomnia"⟩
def p_hallucinations : Entity .phenotype := ⟨"HP:0000738", "Hallucinations"⟩
def p_neurogenicOrthostaticHypotension : Entity .phenotype := ⟨"HP:0004926", "Orthostatic hypotension due to autonomic dysfunction"⟩
def p_dysphagia : Entity .phenotype := ⟨"HP:0200136", "Oral-pharyngeal dysphagia"⟩
def p_aspirationPneumonia : Entity .phenotype := ⟨"HP:0011951", "Aspiration pneumonia"⟩

/-! ## Genes -/

def g_snca : Entity .gene := ⟨"HGNC:11138", "SNCA"⟩
def g_lrrk2 : Entity .gene := ⟨"HGNC:18618", "LRRK2"⟩
def g_pink1 : Entity .gene := ⟨"HGNC:14581", "PINK1"⟩
def g_gba : Entity .gene := ⟨"HGNC:4177", "GBA"⟩
def g_park7 : Entity .gene := ⟨"HGNC:16369", "PARK7"⟩
def g_prkn : Entity .gene := ⟨"HGNC:8607", "PRKN"⟩
def g_vps35 : Entity .gene := ⟨"HGNC:13487", "VPS35"⟩
def g_chchd2 : Entity .gene := ⟨"HGNC:21645", "CHCHD2"⟩
def g_ptpa : Entity .gene := ⟨"HGNC:9308", "PTPA"⟩
def g_vps13c : Entity .gene := ⟨"HGNC:23594", "VPS13C"⟩
def g_synj1 : Entity .gene := ⟨"HGNC:11503", "SYNJ1"⟩
def g_dnajc6 : Entity .gene := ⟨"HGNC:15469", "DNAJC6"⟩
def g_fbxo7 : Entity .gene := ⟨"HGNC:13586", "FBXO7"⟩
def g_itsn1 : Entity .gene := ⟨"HGNC:6183", "ITSN1"⟩
def g_tmem175 : Entity .gene := ⟨"HGNC:28709", "TMEM175"⟩
def g_uchl1 : Entity .gene := ⟨"HGNC:12513", "UCHL1"⟩
def g_gigyf2 : Entity .gene := ⟨"HGNC:11960", "GIGYF2"⟩
def g_htra2 : Entity .gene := ⟨"HGNC:14348", "HTRA2"⟩
def g_eif4g1 : Entity .gene := ⟨"HGNC:3296", "EIF4G1"⟩
def g_rab32 : Entity .gene := ⟨"HGNC:9772", "RAB32"⟩
def g_psap : Entity .gene := ⟨"HGNC:9498", "PSAP"⟩
def g_dnajc13 : Entity .gene := ⟨"HGNC:30343", "DNAJC13"⟩
def g_tmem230 : Entity .gene := ⟨"HGNC:15876", "TMEM230"⟩
def g_psmf1 : Entity .gene := ⟨"HGNC:9571", "PSMF1"⟩
def g_epg5 : Entity .gene := ⟨"HGNC:29331", "EPG5"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "Dopaminergic Neuron Loss", target := .process s_dopaminergicNeuronLoss, curie := s_dopaminergicNeuronLoss.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000700", label := "dopaminergic neuron" }, { slot := "locations", curie := "UBERON:0002038", label := "substantia nigra" }, { slot := "biological_processes", curie := "GO:0042416", label := "dopamine biosynthetic process" }] },
  { name := "Striatal Dopamine Deficiency", target := .phenotype s_striatalDopamineDeficiency, curie := s_striatalDopamineDeficiency.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:1001474", label := "medium spiny neuron" }, { slot := "biological_processes", curie := "GO:0001963", label := "synaptic transmission, dopaminergic", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0014046", label := "dopamine secretion", modifier := "DECREASED" }, { slot := "locations", curie := "UBERON:0002435", label := "striatum" }] },
  { name := "Basal Ganglia Circuit Dysfunction", target := .process s_basalGangliaCircuitDysfunction, curie := s_basalGangliaCircuitDysfunction.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:1001474", label := "medium spiny neuron" }, { slot := "cell_types", curie := "CL:0000617", label := "GABAergic neuron" }, { slot := "biological_processes", curie := "GO:0051932", label := "synaptic transmission, GABAergic", modifier := "DYSREGULATED" }, { slot := "locations", curie := "UBERON:0002420", label := "basal ganglion" }] },
  { name := "Alpha-Synuclein Aggregation", target := .process s_alphaSynucleinAggregation, curie := s_alphaSynucleinAggregation.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0070841", label := "inclusion body assembly" }] },
  { name := "Mitochondrial Dysfunction", target := .phenotype s_mitochondrialDysfunction, curie := s_mitochondrialDysfunction.curie,
    grounding := .severalTerms, annotations := [{ slot := "genes", curie := "hgnc:14581", label := "PINK1" }, { slot := "genes", curie := "hgnc:8607", label := "PRKN" }, { slot := "genes", curie := "hgnc:13586", label := "FBXO7" }, { slot := "genes", curie := "hgnc:23594", label := "VPS13C" }, { slot := "genes", curie := "hgnc:21645", label := "CHCHD2" }, { slot := "biological_processes", curie := "GO:0007005", label := "mitochondrion organization" }, { slot := "biological_processes", curie := "GO:0006119", label := "oxidative phosphorylation", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0000422", label := "autophagy of mitochondrion", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0072593", label := "reactive oxygen species metabolic process", modifier := "INCREASED" }] },
  { name := "PGC-1alpha Transcriptional Program Repression", target := .phenotype s_pgc1alphaTranscriptionalProgramRepression, curie := s_pgc1alphaTranscriptionalProgramRepression.curie,
    grounding := .severalTerms, annotations := [{ slot := "molecular_functions", curie := "GO:0003713", label := "transcription coactivator activity", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0007005", label := "mitochondrion organization", modifier := "DECREASED" }, { slot := "cell_types", curie := "CL:0000700", label := "dopaminergic neuron" }] },
  { name := "MAPK Dysregulation", target := .phenotype s_mapkDysregulation, curie := s_mapkDysregulation.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000700", label := "dopaminergic neuron" }, { slot := "cell_types", curie := "CL:0000129", label := "microglial cell" }, { slot := "biological_processes", curie := "GO:0000165", label := "MAPK cascade", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0007254", label := "JNK cascade", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0038066", label := "p38MAPK cascade", modifier := "INCREASED" }] },
  { name := "Neuroinflammation", target := .phenotype s_neuroinflammation, curie := s_neuroinflammation.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000129", label := "microglial cell" }, { slot := "cell_types", curie := "CL:0000127", label := "astrocyte" }, { slot := "biological_processes", curie := "GO:0001774", label := "microglial cell activation", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0032640", label := "tumor necrosis factor production", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0032611", label := "interleukin-1 beta production", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0032635", label := "interleukin-6 production", modifier := "INCREASED" }] },
  { name := "Reactive Astrogliosis", target := .phenotype s_reactiveAstrogliosis, curie := s_reactiveAstrogliosis.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000127", label := "astrocyte" }, { slot := "biological_processes", curie := "GO:0048143", label := "astrocyte activation", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0098712", label := "L-glutamate import across plasma membrane", modifier := "DECREASED" }] },
  { name := "Complement C3-C3aR Activation in Depression", target := .phenotype s_complementC3C3aRActivationInDepression, curie := s_complementC3C3aRActivationInDepression.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000129", label := "microglial cell" }, { slot := "locations", curie := "UBERON:0002421", label := "hippocampal formation" }, { slot := "biological_processes", curie := "GO:0006956", label := "complement activation", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0098883", label := "synapse pruning", modifier := "INCREASED" }] },
  { name := "Serotonergic Raphe Neuron Loss", target := .phenotype s_serotonergicRapheNeuronLoss, curie := s_serotonergicRapheNeuronLoss.curie,
    grounding := .noTerm, annotations := [{ slot := "cell_types", curie := "CL:0000850", label := "serotonergic neuron" }, { slot := "locations", curie := "UBERON:0004684", label := "raphe nuclei" }] },
  { name := "Posterior Cortical and Limbic Atrophy", target := .phenotype s_posteriorCorticalAndLimbicAtrophy, curie := s_posteriorCorticalAndLimbicAtrophy.curie,
    grounding := .noTerm, annotations := [{ slot := "locations", curie := "UBERON:0006093", label := "precuneus cortex" }, { slot := "locations", curie := "UBERON:0002021", label := "occipital lobe" }, { slot := "locations", curie := "UBERON:0002421", label := "hippocampal formation" }] },
  { name := "Autophagy-Lysosome Pathway Dysfunction", target := .phenotype s_autophagyLysosomePathwayDysfunction, curie := s_autophagyLysosomePathwayDysfunction.curie,
    grounding := .severalTerms, annotations := [{ slot := "genes", curie := "hgnc:4177", label := "GBA" }, { slot := "genes", curie := "hgnc:18618", label := "LRRK2" }, { slot := "genes", curie := "hgnc:11138", label := "SNCA" }, { slot := "genes", curie := "hgnc:8607", label := "PRKN" }, { slot := "genes", curie := "hgnc:14581", label := "PINK1" }, { slot := "genes", curie := "hgnc:13487", label := "VPS35" }, { slot := "cell_types", curie := "CL:0000700", label := "dopaminergic neuron" }, { slot := "biological_processes", curie := "GO:0006914", label := "autophagy" }, { slot := "biological_processes", curie := "GO:0061684", label := "chaperone-mediated autophagy" }] },
  { name := "LRRK2 GTPase Domain Dysregulation", target := .phenotype s_lrrk2GTPaseDomainDysregulation, curie := s_lrrk2GTPaseDomainDysregulation.curie,
    grounding := .severalTerms, annotations := [{ slot := "genes", curie := "hgnc:18618", label := "LRRK2" }, { slot := "cell_types", curie := "CL:0000700", label := "dopaminergic neuron" }, { slot := "cell_types", curie := "CL:0000540", label := "neuron" }, { slot := "biological_processes", curie := "GO:0006914", label := "autophagy", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0008104", label := "intracellular protein localization", modifier := "DYSREGULATED" }, { slot := "biological_processes", curie := "GO:0016192", label := "vesicle-mediated transport", modifier := "DECREASED" }] },
  { name := "Gut Microbiome Dysbiosis", target := .phenotype s_gutMicrobiomeDysbiosis, curie := s_gutMicrobiomeDysbiosis.curie,
    grounding := .noTerm, annotations := [{ slot := "cell_types", curie := "CL:0000164", label := "enteroendocrine cell" }, { slot := "locations", curie := "UBERON:0000160", label := "intestine" }] },
  { name := "Intestinal Tight Junction Protein Loss", target := .process s_intestinalTightJunctionProteinLoss, curie := s_intestinalTightJunctionProteinLoss.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0002563", label := "intestinal epithelial cell" }, { slot := "biological_processes", curie := "GO:0120193", label := "tight junction organization", modifier := "DECREASED" }, { slot := "cellular_components", curie := "GO:0005923", label := "bicellular tight junction", modifier := "DECREASED" }, { slot := "locations", curie := "UBERON:0001155", label := "colon" }, { slot := "locations", curie := "UBERON:0002116", label := "ileum" }] },
  { name := "Intestinal Inflammation and Barrier Dysfunction", target := .process s_intestinalInflammationAndBarrierDysfunction, curie := s_intestinalInflammationAndBarrierDysfunction.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0006954", label := "inflammatory response" }] },
  { name := "Enteric Alpha-Synuclein Seeding", target := .process s_entericAlphaSynucleinSeeding, curie := s_entericAlphaSynucleinSeeding.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0007011", label := "enteric neuron" }, { slot := "locations", curie := "UBERON:0002005", label := "enteric nervous system" }, { slot := "biological_processes", curie := "GO:0070841", label := "inclusion body assembly" }] },
  { name := "Vagal-Brainstem Alpha-Synuclein Propagation", target := .phenotype s_vagalBrainstemAlphaSynucleinPropagation, curie := s_vagalBrainstemAlphaSynucleinPropagation.curie,
    grounding := .noTerm, annotations := [{ slot := "locations", curie := "UBERON:0001759", label := "vagus nerve" }, { slot := "locations", curie := "UBERON:0001891", label := "midbrain" }] },
  { name := "Pontine Tegmental Alpha-Synuclein Pathology", target := .process s_pontineTegmentalAlphaSynucleinPathology, curie := s_pontineTegmentalAlphaSynucleinPathology.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0070841", label := "inclusion body assembly" }, { slot := "cell_types", curie := "CL:0000540", label := "neuron", modifier := "DECREASED" }, { slot := "locations", curie := "UBERON:8440035", label := "sublaterodorsal nucleus" }, { slot := "locations", curie := "UBERON:0000988", label := "pons" }, { slot := "locations", curie := "UBERON:0002298", label := "brainstem" }] },
  { name := "Loss of Descending Drive to Inhibitory Premotor Neurons", target := .phenotype s_lossOfDescendingDriveToInhibitoryPremotorNeurons, curie := s_lossOfDescendingDriveToInhibitoryPremotorNeurons.curie,
    grounding := .severalTerms, annotations := [{ slot := "biological_processes", curie := "GO:0035249", label := "synaptic transmission, glutamatergic", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0006937", label := "regulation of muscle contraction", modifier := "DECREASED" }, { slot := "locations", curie := "UBERON:0002298", label := "brainstem" }] },
  { name := "REM Sleep Muscle Atonia Loss", target := .phenotype s_remSleepMuscleAtoniaLoss, curie := s_remSleepMuscleAtoniaLoss.curie,
    grounding := .severalTerms, annotations := [{ slot := "biological_processes", curie := "GO:0042747", label := "circadian sleep/wake cycle, REM sleep", modifier := "ABNORMAL" }, { slot := "biological_processes", curie := "GO:0003009", label := "skeletal muscle contraction", modifier := "INCREASED" }] },
  { name := "Central Alpha-Synuclein Initiation", target := .process s_centralAlphaSynucleinInitiation, curie := s_centralAlphaSynucleinInitiation.curie,
    grounding := .term, annotations := [{ slot := "locations", curie := "UBERON:0002264", label := "olfactory bulb" }, { slot := "locations", curie := "UBERON:0001876", label := "amygdala" }, { slot := "cell_types", curie := "CL:0000700", label := "dopaminergic neuron" }, { slot := "biological_processes", curie := "GO:0070841", label := "inclusion body assembly" }] },
  { name := "Nigral Cellular Senescence", target := .process s_nigralCellularSenescence, curie := s_nigralCellularSenescence.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000127", label := "astrocyte" }, { slot := "cell_types", curie := "CL:0000700", label := "dopaminergic neuron" }, { slot := "biological_processes", curie := "GO:0090398", label := "cellular senescence", modifier := "INCREASED" }] },
  { name := "Oxidative Stress", target := .phenotype s_oxidativeStress, curie := s_oxidativeStress.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000700", label := "dopaminergic neuron" }, { slot := "biological_processes", curie := "GO:0006979", label := "response to oxidative stress" }, { slot := "biological_processes", curie := "GO:0072593", label := "reactive oxygen species metabolic process" }] },
  { name := "Calcium Dysregulation", target := .phenotype s_calciumDysregulation, curie := s_calciumDysregulation.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000700", label := "dopaminergic neuron" }, { slot := "biological_processes", curie := "GO:0055074", label := "calcium ion homeostasis" }, { slot := "biological_processes", curie := "GO:0070588", label := "calcium ion transmembrane transport" }] },
  { name := "Endoplasmic Reticulum Stress", target := .phenotype s_endoplasmicReticulumStress, curie := s_endoplasmicReticulumStress.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000700", label := "dopaminergic neuron" }, { slot := "biological_processes", curie := "GO:0034976", label := "response to endoplasmic reticulum stress" }, { slot := "biological_processes", curie := "GO:0030968", label := "endoplasmic reticulum unfolded protein response" }] },
  { name := "Synaptic Dysfunction", target := .phenotype s_synapticDysfunction, curie := s_synapticDysfunction.curie,
    grounding := .severalTerms, annotations := [{ slot := "genes", curie := "hgnc:15469", label := "DNAJC6" }, { slot := "genes", curie := "hgnc:11503", label := "SYNJ1" }, { slot := "genes", curie := "hgnc:6183", label := "ITSN1" }, { slot := "cell_types", curie := "CL:0000700", label := "dopaminergic neuron" }, { slot := "biological_processes", curie := "GO:0099504", label := "synaptic vesicle cycle" }, { slot := "biological_processes", curie := "GO:0048488", label := "synaptic vesicle endocytosis" }, { slot := "molecular_functions", curie := "GO:0060090", label := "molecular adaptor activity", modifier := "DECREASED" }] },
  { name := "Iron Accumulation and Ferroptosis", target := .phenotype s_ironAccumulationAndFerroptosis, curie := s_ironAccumulationAndFerroptosis.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000700", label := "dopaminergic neuron" }, { slot := "biological_processes", curie := "GO:0006879", label := "intracellular iron ion homeostasis" }, { slot := "biological_processes", curie := "GO:0097707", label := "ferroptosis" }] },
  { name := "Blood-Brain Barrier Dysfunction", target := .phenotype s_bloodBrainBarrierDysfunction, curie := s_bloodBrainBarrierDysfunction.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:2000044", label := "brain microvascular endothelial cell" }, { slot := "cell_types", curie := "CL:0000669", label := "pericyte" }, { slot := "cell_types", curie := "CL:0000127", label := "astrocyte" }, { slot := "biological_processes", curie := "GO:0035633", label := "maintenance of blood-brain barrier" }, { slot := "biological_processes", curie := "GO:0043114", label := "regulation of vascular permeability" }] },
  { name := "Metabolic Dysfunction and Weight Loss", target := .process s_metabolicDysfunctionAndWeightLoss, curie := s_metabolicDysfunctionAndWeightLoss.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0008152", label := "metabolic process" }] },
  { name := "PP2A Phosphatase Activation Failure", target := .activity s_pp2aPhosphataseActivationFailure, curie := s_pp2aPhosphataseActivationFailure.curie,
    grounding := .term, annotations := [{ slot := "genes", curie := "hgnc:9308", label := "PTPA" }, { slot := "molecular_functions", curie := "GO:0004722", label := "protein serine/threonine phosphatase activity", modifier := "DECREASED" }] },
  { name := "Postsynaptic D2/D3 Receptor Occupancy by Agonist Therapy", target := .activity s_postsynapticD2D3ReceptorOccupancyByAgonistTherapy, curie := s_postsynapticD2D3ReceptorOccupancyByAgonistTherapy.curie,
    grounding := .term, annotations := [{ slot := "molecular_functions", curie := "GO:0001591", label := "dopamine neurotransmitter receptor activity, coupled via Gi/Go", modifier := "INCREASED" }, { slot := "locations", curie := "UBERON:0002435", label := "striatum" }, { slot := "genes", curie := "hgnc:3023", label := "DRD2" }, { slot := "genes", curie := "hgnc:3024", label := "DRD3" }] },
  { name := "Pharyngeal Peripheral Nerve Alpha-Synuclein Pathology", target := .phenotype s_pharyngealPeripheralNerveAlphaSynucleinPathology, curie := s_pharyngealPeripheralNerveAlphaSynucleinPathology.curie,
    grounding := .noTerm, annotations := [{ slot := "locations", curie := "UBERON:0000929", label := "pharyngeal branch of vagus nerve" }, { slot := "locations", curie := "UBERON:0011325", label := "pharyngeal nerve plexus" }, { slot := "locations", curie := "UBERON:0001649", label := "glossopharyngeal nerve" }] },
  { name := "Cardiac and Vascular Sympathetic Noradrenergic Denervation", target := .phenotype s_cardiacAndVascularSympatheticNoradrenergicDenervation, curie := s_cardiacAndVascularSympatheticNoradrenergicDenervation.curie,
    grounding := .noTerm, annotations := [{ slot := "cell_types", curie := "CL:3000002", label := "sympathetic noradrenergic neuron" }] },
  { name := "Intermediolateral Nucleus Preganglionic Neuron Loss", target := .phenotype s_intermediolateralNucleusPreganglionicNeuronLoss, curie := s_intermediolateralNucleusPreganglionicNeuronLoss.curie,
    grounding := .noTerm, annotations := [{ slot := "cell_types", curie := "CL:0000107", label := "autonomic neuron" }, { slot := "locations", curie := "UBERON:0002175", label := "intermediolateral nucleus" }] },
  { name := "Deficient Norepinephrine Release on Standing", target := .process s_deficientNorepinephrineReleaseOnStanding, curie := s_deficientNorepinephrineReleaseOnStanding.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:3000002", label := "sympathetic noradrenergic neuron" }, { slot := "biological_processes", curie := "GO:0048243", label := "norepinephrine secretion", modifier := "DECREASED" }] },
  { name := "Failure of Baroreflex-Mediated Vasoconstriction", target := .process s_failureOfBaroreflexMediatedVasoconstriction, curie := s_failureOfBaroreflexMediatedVasoconstriction.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0001987", label := "vasoconstriction of artery involved in baroreceptor response to lowering of systemic arterial blood pressure", modifier := "DECREASED" }] }
]

def links : List UnsignedLink := [
  { id := "dopaminergicNeuronLoss__striatalDopamineDeficiency", agent := s_dopaminergicNeuronLoss, target := .phenotype s_striatalDopamineDeficiency, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 28332488, polarity := .supports, snippet := "Neuronal loss in the substantia nigra, which causes striatal dopamine deficiency, and intracellular inclusions containing aggregates of α-synuclein are the neuropathological hallmarks of Parkinson disease." }] },
  { id := "striatalDopamineDeficiency__basalGangliaCircuitDysfunction", agent := s_striatalDopamineDeficiency, target := .process s_basalGangliaCircuitDysfunction, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 18781672, polarity := .supports, snippet := "Dopaminergic depletion in Parkinson's disease disrupts the corticostriatal balance leading to increased activity the indirect circuit and reduced activity in the direct circuit." }] },
  { id := "striatalDopamineDeficiency__intestinalTightJunctionProteinLoss", agent := s_striatalDopamineDeficiency, target := .process s_intestinalTightJunctionProteinLoss, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 42732868, polarity := .supports, snippet := "Together, these findings demonstrate that neurotrauma in the DA system can compromise gut integrity and microbial composition, supporting a brain-to-gut axis in PD pathophysiology" },
      { pmid := 37271045, polarity := .supports, snippet := "6-OHDA decreased the Zonula occludens protein 1 barrier integrity score, suggesting increased colonic permeability." },
      { pmid := 37271045, polarity := .supports, snippet := "6-OHDA-induced nigrostriatal dopaminergic damage leads to increased aSyn levels and glial cell activation particularly in the colon, suggesting that the gut-brain axis interactions in PD are bidirectional and the detrimental process may start in the brain." }] },
  { id := "striatalDopamineDeficiency__gutMicrobiomeDysbiosis", agent := s_striatalDopamineDeficiency, target := .phenotype s_gutMicrobiomeDysbiosis, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 42732868, polarity := .supports, snippet := "6-OHDA-lesioned rats also exhibited alterations in specific gram-negative bacterial classes and reduced short-chain fatty acid levels (SCFAs)." }] },
  { id := "basalGangliaCircuitDysfunction__restingTremor", agent := s_basalGangliaCircuitDysfunction, target := .phenotype p_restingTremor, targetKind := .symptom, linkType := "UNKNOWN",
    candidates := [
      { pmid := 22382359, polarity := .supports, snippet := "Pathophysiologically, tremor is linked to altered activity in not one, but two distinct circuits: the basal ganglia, which are primarily affected by dopamine depletion in Parkinson's disease, and the cerebello-thalamo-cortical circuit, which is also involved in many other tremors." }] },
  { id := "basalGangliaCircuitDysfunction__bradykinesia", agent := s_basalGangliaCircuitDysfunction, target := .phenotype p_bradykinesia, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 19127584, polarity := .supports, snippet := "In the parkinsonian state, dopamine depletion shifts the BG toward inhibiting cortically generated movements by increasing the gain in the globus pallidus pars externa-subthalamic nucleus-globus pallidus pars interna network and reducing activity in \"direct\" cortico-putaminal-globus pallidus pars interna projections." }] },
  { id := "basalGangliaCircuitDysfunction__rigidity", agent := s_basalGangliaCircuitDysfunction, target := .phenotype p_rigidity, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 19127584, polarity := .supports, snippet := "In the parkinsonian state, dopamine depletion shifts the BG toward inhibiting cortically generated movements by increasing the gain in the globus pallidus pars externa-subthalamic nucleus-globus pallidus pars interna network and reducing activity in \"direct\" cortico-putaminal-globus pallidus pars interna projections." }] },
  { id := "basalGangliaCircuitDysfunction__posturalInstability", agent := s_basalGangliaCircuitDysfunction, target := .phenotype p_posturalInstability, targetKind := .symptom, linkType := "UNKNOWN",
    candidates := [
      { pmid := 26966928, polarity := .supports, snippet := "The delayed effect of dopaminergic medication combined with the success of extrastriatal deep brain stimulation suggests that PI involves neurotransmitter systems other than dopamine and brain regions extending beyond the basal ganglia" }] },
  { id := "basalGangliaCircuitDysfunction__freezingOfGait", agent := s_basalGangliaCircuitDysfunction, target := .phenotype p_freezingOfGait, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 42646502, polarity := .supports, snippet := "Glutamate and GABA Dysfunction | Imbalance between excitatory (glutamatergic) and inhibitory (GABAergic) signaling within the regulatory circuits of the basal ganglia, inducing excitotoxic hyperactivity. | Global motor circuit dysfunction: Incoordination, postural instability, and motor blocks (Freezing of gait)." },
      { pmid := 42646502, polarity := .supports, snippet := "FOG increases fall risk and lowers quality of life, often occurring during the “off” phase of dopaminergic medication, suggesting a motor component." }] },
  { id := "alphaSynucleinAggregation__dopaminergicNeuronLoss", agent := s_alphaSynucleinAggregation, target := .process s_dopaminergicNeuronLoss, targetKind := .step,
    candidates := [
      { pmid := 38245249, polarity := .supports, snippet := "Biochemical studies, investigation of transplanted neurons in patients with Parkinson's disease, and cell and animal model studies suggest that abnormal aggregation of α-synuclein and spreading of pathology between the gut, brainstem, and higher brain regions probably underlie the development and progression of Parkinson's disease." }] },
  { id := "alphaSynucleinAggregation__neuroinflammation", agent := s_alphaSynucleinAggregation, target := .phenotype s_neuroinflammation, targetKind := .step,
    candidates := [
      { pmid := 36598534, polarity := .supports, snippet := "α-Syn is a crucial marker of PD, and its accumulation leads to microglia M1-like phenotype polarization, activation of NLRP3 inflammasomes, and impaired autophagy and phagocytosis in microglia." }] },
  { id := "alphaSynucleinAggregation__nigralCellularSenescence", agent := s_alphaSynucleinAggregation, target := .process s_nigralCellularSenescence, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 34359864, polarity := .supports, snippet := "Our results demonstrate that α-syn PFF-induced toxicity reduces the levels of Lamin B1 and HMGB1, both established markers of cellular senescence, in correlation with an increase in the levels of p21, a cell cycle-arrester and senescence marker, in both reactive astrocytes and microglia in mouse brains." }] },
  { id := "alphaSynucleinAggregation__cardiacAndVascularSympatheticNoradrenergicDenervation", agent := s_alphaSynucleinAggregation, target := .phenotype s_cardiacAndVascularSympatheticNoradrenergicDenervation, targetKind := .step,
    candidates := [
      { pmid := 18079166, polarity := .supports, snippet := "These findings indicate that accumulation of alpha-synuclein aggregates in the distal axons of the cardiac sympathetic nervous system precedes that of neuronal somata or neurites in the paravertebral sympathetic ganglia and that heralds centripetal degeneration of the cardiac sympathetic nerve in PD" }] },
  { id := "alphaSynucleinAggregation__intermediolateralNucleusPreganglionicNeuronLoss", agent := s_alphaSynucleinAggregation, target := .phenotype s_intermediolateralNucleusPreganglionicNeuronLoss, targetKind := .step,
    candidates := [
      { pmid := 27061071, polarity := .supports, snippet := "We present neuropathological evidence that IML neurons and FFs in the ventral root are reduced in PD and DLB and that the reduction was more severe in the combined group of OH+ than in OH-." }] },
  { id := "alphaSynucleinAggregation__pharyngealPeripheralNerveAlphaSynucleinPathology", agent := s_alphaSynucleinAggregation, target := .phenotype s_pharyngealPeripheralNerveAlphaSynucleinPathology, targetKind := .step,
    candidates := [
      { pmid := 23334595, polarity := .supports, snippet := "Alpha-synuclein aggregates were revealed in nerve X and the pharyngeal branch of nerve X, and immunoreactive intramuscular nerve twigs and axon terminals within the neuromuscular junctions were identified in all of the PD patients but in none of the controls." }] },
  { id := "mitochondrialDysfunction__dopaminergicNeuronLoss", agent := s_mitochondrialDysfunction, target := .process s_dopaminergicNeuronLoss, targetKind := .step,
    candidates := [
      { pmid := 27911343, polarity := .supports, snippet := "For the past 30 years, mitochondrial dysfunction has been hypothesized to play a central role in the pathobiology of this devastating neurodegenerative disease." }] },
  { id := "pgc1alphaTranscriptionalProgramRepression__mitochondrialDysfunction", agent := s_pgc1alphaTranscriptionalProgramRepression, target := .phenotype s_mitochondrialDysfunction, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 20926834, polarity := .supports, snippet := "These gene sets pinpoint defects in mitochondrial electron transport, glucose utilization, and glucose sensing and reveal that they occur early in disease pathogenesis." },
      { pmid := 20926834, polarity := .supports, snippet := "Activation of PGC-1α results in increased expression of nuclear-encoded subunits of the mitochondrial respiratory chain and blocks the dopaminergic neuron loss induced by mutant α-synuclein or the pesticide rotenone in cellular disease models." }] },
  { id := "pgc1alphaTranscriptionalProgramRepression__oxidativeStress", agent := s_pgc1alphaTranscriptionalProgramRepression, target := .phenotype s_oxidativeStress, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 42430091, polarity := .supports, snippet := "Current findings indicate that PGC-1α supports mitochondrial biogenesis, oxidative phosphorylation, antioxidant defense, mitophagy, autophagy, protein quality control, and inflammatory balance." }] },
  { id := "mapkDysregulation__alphaSynucleinAggregation", agent := s_mapkDysregulation, target := .process s_alphaSynucleinAggregation, targetKind := .step,
    candidates := [
      { pmid := 42320726, polarity := .supports, snippet := "detailing how its dysregulation promotes the accumulation of alpha-synuclein and the activation of microglia" }] },
  { id := "mapkDysregulation__neuroinflammation", agent := s_mapkDysregulation, target := .phenotype s_neuroinflammation, targetKind := .step,
    candidates := [
      { pmid := 42320726, polarity := .supports, snippet := "detailing how its dysregulation promotes the accumulation of alpha-synuclein and the activation of microglia" }] },
  { id := "mapkDysregulation__dopaminergicNeuronLoss", agent := s_mapkDysregulation, target := .process s_dopaminergicNeuronLoss, targetKind := .step,
    candidates := [
      { pmid := 42320726, polarity := .supports, snippet := "Preclinical evidence strongly supports the use of MAPK inhibitors to mitigate dopaminergic neurotoxicity and reduce proinflammatory cytokine release" }] },
  { id := "neuroinflammation__dopaminergicNeuronLoss", agent := s_neuroinflammation, target := .process s_dopaminergicNeuronLoss, targetKind := .step,
    candidates := [
      { pmid := 37048085, polarity := .supports, snippet := "Neuroinflammation has emerged as an involving mechanism at the initiation and development of PD." },
      { pmid := 15668962, polarity := .supports, snippet := "In vivo demonstration of parallel changes in microglial activation and corresponding dopaminergic terminal loss in the affected nigrostriatal pathway in early PD supports that neuroinflammatory responses by intrinsic microglia contribute significantly to the progressive degeneration process of the disease" },
      { pmid := 16182554, polarity := .refutes, snippet := "Levels of microglial activation did not correlate with clinical severity or putamen ... dopa uptake." }] },
  { id := "neuroinflammation__complementC3C3aRActivationInDepression", agent := s_neuroinflammation, target := .phenotype s_complementC3C3aRActivationInDepression, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 42263400, polarity := .supports, snippet := "In MPTP-treated male and female mice, hippocampal complement components (C1Q, C3, C3aR) and downstream signalling (p-STAT3, p-P65) were elevated, accompanied by microglial synapse phagocytosis and depressive-like behaviours." }] },
  { id := "reactiveAstrogliosis__dopaminergicNeuronLoss", agent := s_reactiveAstrogliosis, target := .process s_dopaminergicNeuronLoss, targetKind := .step,
    candidates := [
      { pmid := 42599550, polarity := .supports, snippet := "Activated astrocytes accelerate neuronal degeneration by releasing inflammatory mediators, disrupting glutamate homeostasis, and triggering oxidative stress." }] },
  { id := "reactiveAstrogliosis__neuroinflammation", agent := s_reactiveAstrogliosis, target := .phenotype s_neuroinflammation, targetKind := .step,
    candidates := [
      { pmid := 42599550, polarity := .supports, snippet := "Activated astrocytes accelerate neuronal degeneration by releasing inflammatory mediators, disrupting glutamate homeostasis, and triggering oxidative stress." }] },
  { id := "reactiveAstrogliosis__oxidativeStress", agent := s_reactiveAstrogliosis, target := .phenotype s_oxidativeStress, targetKind := .step,
    candidates := [
      { pmid := 42599550, polarity := .supports, snippet := "Activated astrocytes accelerate neuronal degeneration by releasing inflammatory mediators, disrupting glutamate homeostasis, and triggering oxidative stress." }] },
  { id := "reactiveAstrogliosis__bloodBrainBarrierDysfunction", agent := s_reactiveAstrogliosis, target := .phenotype s_bloodBrainBarrierDysfunction, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "complementC3C3aRActivationInDepression__depression", agent := s_complementC3C3aRActivationInDepression, target := .phenotype p_depression, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 42263400, polarity := .supports, snippet := "In MPTP-treated male and female mice, hippocampal complement components (C1Q, C3, C3aR) and downstream signalling (p-STAT3, p-P65) were elevated, accompanied by microglial synapse phagocytosis and depressive-like behaviours. Genetic deletion of C3 rescued both MPTP-induced motor and depressive-like behavioural deficits and prevented hippocampal synaptic loss associated with microglial synaptic engulfment." }] },
  { id := "serotonergicRapheNeuronLoss__anxiety", agent := s_serotonergicRapheNeuronLoss, target := .phenotype p_anxiety, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 42646502, polarity := .supports, snippet := "Serotonin ↓ | Impairment and loss of serotonergic neurons within the raphe nuclei, which are responsible for modulating the limbic circuits and circadian rhythms. | Neuropsychiatric and vegetative symptoms: Depression, anxiety, sleep fragmentation, and sleep disturbances." },
      { pmid := 42646502, polarity := .supports, snippet := "Changes in anxiety to changes in hypothesized fear and limbic circuits were reported, suggesting PD neuropathology interacts with these pathways to promote anxiety." }] },
  { id := "serotonergicRapheNeuronLoss__apathy", agent := s_serotonergicRapheNeuronLoss, target := .phenotype p_apathy, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 42646502, polarity := .supports, snippet := "apathy is thought to be related to losses of dopamine and serotonin" }] },
  { id := "posteriorCorticalAndLimbicAtrophy__hallucinations", agent := s_posteriorCorticalAndLimbicAtrophy, target := .phenotype p_hallucinations, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 42646502, polarity := .supports, snippet := "Hallucinations in PD are linked to cortical atrophy in areas like the cuneus, precuneus, occipital gyrus, lingual and fusiform gyri, supramarginal and angular gyri, anterior cingulate, hippocampus, and thalamus." }] },
  { id := "autophagyLysosomePathwayDysfunction__alphaSynucleinAggregation", agent := s_autophagyLysosomePathwayDysfunction, target := .process s_alphaSynucleinAggregation, targetKind := .step,
    candidates := [
      { pmid := 31761667, polarity := .supports, snippet := "α-synuclein, encoded by the SNCA gene, is degraded mainly by the ALP, and mutations/multiplications in SNCA may lead to impairment of chaperone mediated autophagy or other ALP functions." }] },
  { id := "autophagyLysosomePathwayDysfunction__dopaminergicNeuronLoss", agent := s_autophagyLysosomePathwayDysfunction, target := .process s_dopaminergicNeuronLoss, targetKind := .step,
    candidates := [
      { pmid := 31761667, polarity := .supports, snippet := "In recent years, multiple lines of evidence from human genetic and molecular studies have highlighted the importance of the autophagy lysosomal pathway (ALP) in Parkinson's disease (PD)." }] },
  { id := "lrrk2GTPaseDomainDysregulation__autophagyLysosomePathwayDysfunction", agent := s_lrrk2GTPaseDomainDysregulation, target := .phenotype s_autophagyLysosomePathwayDysfunction, targetKind := .step },
  { id := "lrrk2GTPaseDomainDysregulation__dopaminergicNeuronLoss", agent := s_lrrk2GTPaseDomainDysregulation, target := .process s_dopaminergicNeuronLoss, targetKind := .step },
  { id := "gutMicrobiomeDysbiosis__intestinalInflammationAndBarrierDysfunction", agent := s_gutMicrobiomeDysbiosis, target := .process s_intestinalInflammationAndBarrierDysfunction, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 33692356, polarity := .supports, snippet := "This dysbiosis might result in a pro-inflammatory status which could be linked to the recurrent gastrointestinal symptoms affecting PD patients." },
      { pmid := 34220443, polarity := .supports, snippet := "A causal relationship has not been established, but gut dysbiosis is prevalent in PD and may lead to intestinal inflammation and barrier dysfunction." }] },
  { id := "intestinalTightJunctionProteinLoss__intestinalInflammationAndBarrierDysfunction", agent := s_intestinalTightJunctionProteinLoss, target := .process s_intestinalInflammationAndBarrierDysfunction, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 42732868, polarity := .supports, snippet := "6-OHDA lesioning led to increased circulating lipopolysaccharide (LPS) and intestinal fatty acid-binding protein (iFABP), consistent with impaired gut barrier function." }] },
  { id := "intestinalInflammationAndBarrierDysfunction__entericAlphaSynucleinSeeding", agent := s_intestinalInflammationAndBarrierDysfunction, target := .process s_entericAlphaSynucleinSeeding, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 34220443, polarity := .supports, snippet := "Gut dysbiosis is common in PD and can result in local inflammatory changes and barrier dysfunction/disruption, which may increase alpha-synuclein expression and facilitate its exposure to amyloidogenic compounds found in the gut, thus possibly contributing to key pathogenic events in PD; prospective evidence is nevertheless scarce" },
      { pmid := 42295088, polarity := .supports, snippet := "Overall, our findings demonstrate that chronic peripheral inflammation synergizes with LRRK2 G2019S to trigger early intestinal inflammation and α-synuclein/tau co-pathology in the absence of overt neurodegeneration." },
      { pmid := 42327194, polarity := .supports, snippet := "In parallel, recurrent infection induced pronounced intestinal p-αSyn accumulation and expansion of pathology beyond the epithelial layer in KI mice, supporting a gut-brain axis mechanism linking intestinal inflammation to neurodegeneration." }] },
  { id := "entericAlphaSynucleinSeeding__vagalBrainstemAlphaSynucleinPropagation", agent := s_entericAlphaSynucleinSeeding, target := .phenotype s_vagalBrainstemAlphaSynucleinPropagation, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 31255487, polarity := .supports, snippet := "Spread of pathologic α-syn in brain, as assessed by phosphorylation of serine 129 of α-syn, was observed first in the dorsal motor nucleus, then in caudal portions of the hindbrain" },
      { pmid := 39241780, polarity := .supports, snippet := "Gut pathology was initially observed, and α-Syn or Tau pathology was subsequently propagated into the DMV or NTS and then to other brain regions." }] },
  { id := "entericAlphaSynucleinSeeding__constipation", agent := s_entericAlphaSynucleinSeeding, target := .phenotype p_constipation, targetKind := .symptom, linkType := "UNKNOWN",
    candidates := [
      { pmid := 34220443, polarity := .supports, snippet := "most people with sporadic PD develop gastrointestinal symptoms related to decreased transit time, constipation preceding the motor dysfunction with more than a decade in some cases" }] },
  { id := "vagalBrainstemAlphaSynucleinPropagation__alphaSynucleinAggregation", agent := s_vagalBrainstemAlphaSynucleinPropagation, target := .process s_alphaSynucleinAggregation, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 31255487, polarity := .supports, snippet := "Truncal vagotomy and α-syn deficiency prevented the gut-to-brain spread of α-synucleinopathy and associated neurodegeneration and behavioral deficits." },
      { pmid := 39241780, polarity := .supports, snippet := "Truncal vagotomy and α-Syn deficiency significantly inhibited synucleinopathy or tauopathy spreading." }] },
  { id := "vagalBrainstemAlphaSynucleinPropagation__pontineTegmentalAlphaSynucleinPathology", agent := s_vagalBrainstemAlphaSynucleinPropagation, target := .process s_pontineTegmentalAlphaSynucleinPathology, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 20187227, polarity := .supports, snippet := "involvement of anterior olfactory nucleus, medulla, and pontine tegmentum occur earlier" }] },
  { id := "pontineTegmentalAlphaSynucleinPathology__lossOfDescendingDriveToInhibitoryPremotorNeurons", agent := s_pontineTegmentalAlphaSynucleinPathology, target := .phenotype s_lossOfDescendingDriveToInhibitoryPremotorNeurons, targetKind := .step, linkType := "DIRECT" },
  { id := "lossOfDescendingDriveToInhibitoryPremotorNeurons__remSleepMuscleAtoniaLoss", agent := s_lossOfDescendingDriveToInhibitoryPremotorNeurons, target := .phenotype s_remSleepMuscleAtoniaLoss, targetKind := .step, linkType := "DIRECT" },
  { id := "remSleepMuscleAtoniaLoss__remSleepBehaviorDisorder", agent := s_remSleepMuscleAtoniaLoss, target := .phenotype p_remSleepBehaviorDisorder, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 12196654, polarity := .supports, snippet := "Of these 19 patients with PD, 8 (42%) did not present with behavioral manifestations of RBD, and their cases may represent preclinical forms of RBD associated with PD." }] },
  { id := "centralAlphaSynucleinInitiation__alphaSynucleinAggregation", agent := s_centralAlphaSynucleinInitiation, target := .process s_alphaSynucleinAggregation, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 38519273, polarity := .supports, snippet := "the initial pathology starts either in the olfactory bulb or amygdala leading to a brain-first subtype, or in the enteric nervous system leading to a body-first subtype." }] },
  { id := "nigralCellularSenescence__neuroinflammation", agent := s_nigralCellularSenescence, target := .phenotype s_neuroinflammation, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 29386135, polarity := .supports, snippet := "Compared to control tissues, Parkinsonian SNpc tissues displayed elevated expression of the senescence marker p16INK4a, and several SASP factors included the protease MMP-3 and the pro-inflammatory cytokines interleukin-6 (IL-6), IL-1α, and IL-8" }] },
  { id := "nigralCellularSenescence__dopaminergicNeuronLoss", agent := s_nigralCellularSenescence, target := .process s_dopaminergicNeuronLoss, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 29386135, polarity := .supports, snippet := "In the mouse SNpc, PQ caused a significant decline in a marker of DAergic neurons, tyrosine hydroxylase (TH); co-administration of GCV with PQ prevented this decline" },
      { pmid := 29386135, polarity := .supports, snippet := "Significantly, inducible depletion of in vivo senescence reduces the development of neurodegenerative phenotypes associated with systemic PQ exposure, demonstrating that senescent cells contribute to neurodegeneration in an in vivo neurodegenerative disease model." },
      { pmid := 29386135, polarity := .supports, snippet := "but IL-6 alone was not sufficient to induce significant degeneration of cultured DAergic neurons, suggesting that additional SASP factors may be required" }] },
  { id := "oxidativeStress__mitochondrialDysfunction", agent := s_oxidativeStress, target := .phenotype s_mitochondrialDysfunction, targetKind := .step },
  { id := "oxidativeStress__dopaminergicNeuronLoss", agent := s_oxidativeStress, target := .process s_dopaminergicNeuronLoss, targetKind := .step },
  { id := "oxidativeStress__alphaSynucleinAggregation", agent := s_oxidativeStress, target := .process s_alphaSynucleinAggregation, targetKind := .step },
  { id := "calciumDysregulation__mitochondrialDysfunction", agent := s_calciumDysregulation, target := .phenotype s_mitochondrialDysfunction, targetKind := .step },
  { id := "calciumDysregulation__oxidativeStress", agent := s_calciumDysregulation, target := .phenotype s_oxidativeStress, targetKind := .step },
  { id := "calciumDysregulation__dopaminergicNeuronLoss", agent := s_calciumDysregulation, target := .process s_dopaminergicNeuronLoss, targetKind := .step },
  { id := "endoplasmicReticulumStress__autophagyLysosomePathwayDysfunction", agent := s_endoplasmicReticulumStress, target := .phenotype s_autophagyLysosomePathwayDysfunction, targetKind := .step },
  { id := "endoplasmicReticulumStress__dopaminergicNeuronLoss", agent := s_endoplasmicReticulumStress, target := .process s_dopaminergicNeuronLoss, targetKind := .step },
  { id := "synapticDysfunction__dopaminergicNeuronLoss", agent := s_synapticDysfunction, target := .process s_dopaminergicNeuronLoss, targetKind := .step },
  { id := "synapticDysfunction__alphaSynucleinAggregation", agent := s_synapticDysfunction, target := .process s_alphaSynucleinAggregation, targetKind := .step },
  { id := "ironAccumulationAndFerroptosis__oxidativeStress", agent := s_ironAccumulationAndFerroptosis, target := .phenotype s_oxidativeStress, targetKind := .step },
  { id := "ironAccumulationAndFerroptosis__dopaminergicNeuronLoss", agent := s_ironAccumulationAndFerroptosis, target := .process s_dopaminergicNeuronLoss, targetKind := .step },
  { id := "bloodBrainBarrierDysfunction__neuroinflammation", agent := s_bloodBrainBarrierDysfunction, target := .phenotype s_neuroinflammation, targetKind := .step },
  { id := "bloodBrainBarrierDysfunction__dopaminergicNeuronLoss", agent := s_bloodBrainBarrierDysfunction, target := .process s_dopaminergicNeuronLoss, targetKind := .step },
  { id := "metabolicDysfunctionAndWeightLoss__weightLoss", agent := s_metabolicDysfunctionAndWeightLoss, target := .phenotype p_weightLoss, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 41781031, polarity := .supports, snippet := "Emerging research highlights the role of metabolic regulation, neuroendocrine signaling, pharmacologic treatment, cognitive decline, gastrointestinal dysfunction, and brain stimulation in shaping weight trajectories in PD." }] },
  { id := "pp2aPhosphataseActivationFailure__striatalDopamineDeficiency", agent := s_pp2aPhosphataseActivationFailure, target := .phenotype s_striatalDopamineDeficiency, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 36073231, polarity := .supports, snippet := "PTPA orthologue knock-down in Drosophila neurons induced a significant impairment of locomotion in the climbing test. This defect was age-dependent and fully reversed by L-DOPA treatment." }] },
  { id := "pharyngealPeripheralNerveAlphaSynucleinPathology__dysphagia", agent := s_pharyngealPeripheralNerveAlphaSynucleinPathology, target := .phenotype p_dysphagia, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 23334595, polarity := .supports, snippet := "Notably, PD patients who have had dysphagia had a higher density of α-synuclein aggregates in the pharyngeal nerves than those without dysphagia. These findings indicate that motor involvement of the pharynx in PD is one of the factors leading to oropharyngeal dysphagia commonly seen in PD patients." },
      { pmid := 23771215, polarity := .supports, snippet := "The density of α-synuclein-positive lesions was greater in PD patients with dysphagia versus those without dysphagia." }] },
  { id := "cardiacAndVascularSympatheticNoradrenergicDenervation__deficientNorepinephrineReleaseOnStanding", agent := s_cardiacAndVascularSympatheticNoradrenergicDenervation, target := .process s_deficientNorepinephrineReleaseOnStanding, targetKind := .step },
  { id := "intermediolateralNucleusPreganglionicNeuronLoss__deficientNorepinephrineReleaseOnStanding", agent := s_intermediolateralNucleusPreganglionicNeuronLoss, target := .process s_deficientNorepinephrineReleaseOnStanding, targetKind := .step },
  { id := "deficientNorepinephrineReleaseOnStanding__failureOfBaroreflexMediatedVasoconstriction", agent := s_deficientNorepinephrineReleaseOnStanding, target := .process s_failureOfBaroreflexMediatedVasoconstriction, targetKind := .step },
  { id := "failureOfBaroreflexMediatedVasoconstriction__neurogenicOrthostaticHypotension", agent := s_failureOfBaroreflexMediatedVasoconstriction, target := .phenotype p_neurogenicOrthostaticHypotension, targetKind := .symptom }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0005180", "Parkinson disease"⟩
  source := "DisMech Parkinsons_Disease.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_restingTremor, p_bradykinesia, p_rigidity, p_posturalInstability, p_hyposmia, p_constipation, p_depression, p_remSleepBehaviorDisorder, p_cognitiveImpairment, p_excessiveDaytimeSomnolence, p_apathy, p_fatigue, p_dystonia, p_weightLoss, p_impulseControlBehaviors, p_anxiety, p_freezingOfGait, p_insomnia, p_hallucinations, p_neurogenicOrthostaticHypotension, p_dysphagia, p_aspirationPneumonia]
  genes := [g_snca, g_lrrk2, g_pink1, g_gba, g_park7, g_prkn, g_vps35, g_chchd2, g_ptpa, g_vps13c, g_synj1, g_dnajc6, g_fbxo7, g_itsn1, g_tmem175, g_uchl1, g_gigyf2, g_htra2, g_eif4g1, g_rab32, g_psap, g_dnajc13, g_tmem230, g_psmf1, g_epg5]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.sharedIds, skeleton.symptoms.length,
    skeleton.localSymptoms, skeleton.genes.length) ==
  (38, 14, 7, 17, 0, 22, 0, 25)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (69, 55, 14, 0, 0, 61, 23)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.Parkinsons
