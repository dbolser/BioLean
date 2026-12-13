import BioLean
import BioLean.Stress.Parkinsons.SymptomEntities

/-! Rendered by `scripts/diseases/parkinsons_step_links.py` from DisMech's Parkinson's skeleton (`BioLean/Lib/Diseases/Parkinsons.lean`). Do not edit by hand.
The DisMech steps G3.16a, b search links for that program 12's model does not hold, with the skeleton's grounding. -/

namespace BioLean.Stress.Parkinsons

def pgc1alphaTranscriptionalProgramRepression : Entity .phenotype := ⟨"BIOLEAN:parkinsons.pgc_1alpha_transcriptional_program_repression", "PGC-1alpha Transcriptional Program Repression"⟩
def mapkDysregulation : Entity .phenotype := ⟨"BIOLEAN:parkinsons.mapk_dysregulation", "MAPK Dysregulation"⟩
def reactiveAstrogliosis : Entity .phenotype := ⟨"BIOLEAN:parkinsons.reactive_astrogliosis", "Reactive Astrogliosis"⟩
def complementC3C3aRActivationInDepression : Entity .phenotype := ⟨"BIOLEAN:parkinsons.complement_c3_c3ar_activation_in_depression", "Complement C3-C3aR Activation in Depression"⟩
def serotonergicRapheNeuronLoss : Entity .phenotype := ⟨"BIOLEAN:parkinsons.serotonergic_raphe_neuron_loss", "Serotonergic Raphe Neuron Loss"⟩
def posteriorCorticalAndLimbicAtrophy : Entity .phenotype := ⟨"BIOLEAN:parkinsons.posterior_cortical_and_limbic_atrophy", "Posterior Cortical and Limbic Atrophy"⟩
def lrrk2GTPaseDomainDysregulation : Entity .phenotype := ⟨"BIOLEAN:parkinsons.lrrk2_gtpase_domain_dysregulation", "LRRK2 GTPase Domain Dysregulation"⟩
def gutMicrobiomeDysbiosis : Entity .phenotype := ⟨"BIOLEAN:parkinsons.gut_microbiome_dysbiosis", "Gut Microbiome Dysbiosis"⟩
def intestinalInflammationAndBarrierDysfunction : Entity .process := ⟨"GO:0006954", "inflammatory response"⟩
def intestinalTightJunctionProteinLoss : Entity .process := (⟨"GO:0120193", "tight junction organization"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0002563", "intestinal epithelial cell"⟩ : Entity .cellType) }
def entericAlphaSynucleinSeeding : Entity .process := (⟨"GO:0070841", "inclusion body assembly"⟩ : Entity .process).inCtx { anatomy := some (⟨"UBERON:0002005", "enteric nervous system"⟩ : Entity .anatomy), cellType := some (⟨"CL:0007011", "enteric neuron"⟩ : Entity .cellType) }
def vagalBrainstemAlphaSynucleinPropagation : Entity .phenotype := ⟨"BIOLEAN:parkinsons.vagal_brainstem_alpha_synuclein_propagation", "Vagal-Brainstem Alpha-Synuclein Propagation"⟩
def centralAlphaSynucleinInitiation : Entity .process := (⟨"GO:0070841", "inclusion body assembly"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0000700", "dopaminergic neuron"⟩ : Entity .cellType) }
def nigralCellularSenescence : Entity .process := ⟨"GO:0090398", "cellular senescence"⟩
def calciumDysregulation : Entity .phenotype := ⟨"BIOLEAN:parkinsons.calcium_dysregulation", "Calcium Dysregulation"⟩
def endoplasmicReticulumStress : Entity .phenotype := ⟨"BIOLEAN:parkinsons.endoplasmic_reticulum_stress", "Endoplasmic Reticulum Stress"⟩
def ironAccumulationAndFerroptosis : Entity .phenotype := ⟨"BIOLEAN:parkinsons.iron_accumulation_and_ferroptosis", "Iron Accumulation and Ferroptosis"⟩
def bloodBrainBarrierDysfunction : Entity .phenotype := ⟨"BIOLEAN:parkinsons.blood_brain_barrier_dysfunction", "Blood-Brain Barrier Dysfunction"⟩
def pp2aPhosphataseActivationFailure : Entity .function := ⟨"GO:0004722", "protein serine/threonine phosphatase activity"⟩
def pharyngealPeripheralNerveAlphaSynucleinPathology : Entity .phenotype := ⟨"BIOLEAN:parkinsons.pharyngeal_peripheral_nerve_alpha_synuclein_pathology", "Pharyngeal Peripheral Nerve Alpha-Synuclein Pathology"⟩
def pontineTegmentalAlphaSynucleinPathology : Entity .process := (⟨"GO:0070841", "inclusion body assembly"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0000540", "neuron"⟩ : Entity .cellType) }
def lossOfDescendingDriveToInhibitoryPremotorNeurons : Entity .phenotype := ⟨"BIOLEAN:parkinsons.loss_of_descending_drive_to_inhibitory_premotor_neurons", "Loss of Descending Drive to Inhibitory Premotor Neurons"⟩
def remSleepMuscleAtoniaLoss : Entity .phenotype := ⟨"BIOLEAN:parkinsons.rem_sleep_muscle_atonia_loss", "REM Sleep Muscle Atonia Loss"⟩
def cardiacAndVascularSympatheticNoradrenergicDenervation : Entity .phenotype := ⟨"BIOLEAN:parkinsons.cardiac_and_vascular_sympathetic_noradrenergic_denervation", "Cardiac and Vascular Sympathetic Noradrenergic Denervation"⟩
def deficientNorepinephrineReleaseOnStanding : Entity .process := (⟨"GO:0048243", "norepinephrine secretion"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:3000002", "sympathetic noradrenergic neuron"⟩ : Entity .cellType) }
def intermediolateralNucleusPreganglionicNeuronLoss : Entity .phenotype := ⟨"BIOLEAN:parkinsons.intermediolateral_nucleus_preganglionic_neuron_loss", "Intermediolateral Nucleus Preganglionic Neuron Loss"⟩
def failureOfBaroreflexMediatedVasoconstriction : Entity .process := ⟨"GO:0001987", "vasoconstriction of artery involved in baroreceptor response to lowering of systemic arterial blood pressure"⟩

end BioLean.Stress.Parkinsons
