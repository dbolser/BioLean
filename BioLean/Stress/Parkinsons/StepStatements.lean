import BioLean
import BioLean.Stress.Parkinsons.StepEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/parkinsons/steps/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Stress.Parkinsons

def st_mitochondrialDysfunction_dopaminergicNeuronLoss : Statement where
  id := "st_mitochondrialDysfunction_dopaminergicNeuronLoss"
  text := "oxidative phosphorylation lowers dopaminergic neuron loss"
  claim := .effect oxPhos .neg (.phenotype nigralNeuronLoss)
  evidence := [
    { pmid := 27911343, year := 2017, kind := .review, polarity := .supports, note := "The product of MPTP oxidation, MPP+, was shown to selectively inhibit complex I, a component of the mitochondrial respiratory chain, which subsequently induces DA neuronal death [16, 17]." }
  ]

-- st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction: no sound quote, no statement.

-- st_mapkDysregulation_alphaSynucleinAggregation: no sound quote, no statement.

-- st_reactiveAstrogliosis_dopaminergicNeuronLoss: no sound quote, no statement.

-- st_complementC3C3aRActivationInDepression_depression: no sound quote, no statement.

-- st_serotonergicRapheNeuronLoss_anxiety: no sound quote, no statement.

-- st_posteriorCorticalAndLimbicAtrophy_hallucinations: no sound quote, no statement.

-- st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction: no sound quote, no statement.

def st_gutMicrobiomeDysbiosis_intestinalInflammationAndBarrierDysfunction : Statement where
  id := "st_gutMicrobiomeDysbiosis_intestinalInflammationAndBarrierDysfunction"
  text := "gut microbiome dysbiosis raises intestinal inflammation and barrier dysfunction"
  claim := .effect gutMicrobiomeDysbiosis .pos (.process intestinalInflammationAndBarrierDysfunction)
  evidence := [
    { pmid := 42903485, year := 2026, kind := .review, polarity := .supports, note := "Dysbiosis, by contrast, can shift the balance toward a pro-inflammatory state, increase zonulin release and weaken the barrier." }
  ]

-- st_intestinalTightJunctionProteinLoss_intestinalInflammationAndBarrierDysfunction: no sound quote, no statement.

-- st_intestinalInflammationAndBarrierDysfunction_entericAlphaSynucleinSeeding: no sound quote, no statement.

-- st_entericAlphaSynucleinSeeding_constipation: no sound quote, no statement.

-- st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation: no sound quote, no statement.

-- st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation: no sound quote, no statement.

-- st_nigralCellularSenescence_neuroinflammation: no sound quote, no statement.

def st_oxidativeStress_dopaminergicNeuronLoss : Statement where
  id := "st_oxidativeStress_dopaminergicNeuronLoss"
  text := "oxidative stress raises dopaminergic neuron loss"
  claim := .effect oxidativeStress .pos (.phenotype nigralNeuronLoss)
  evidence := [
    { pmid := 24252804, year := 2013, kind := .review, polarity := .supports, note := "Oxidative stress plays an important role in the degeneration of dopaminergic neurons in Parkinson's disease (PD)." }
  ]

-- st_calciumDysregulation_dopaminergicNeuronLoss: no sound quote, no statement.

def st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction : Statement where
  id := "st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction"
  text := "endoplasmic reticulum stress lowers autophagy"
  claim := .effect endoplasmicReticulumStress .neg (.process autophagy)
  evidence := [
    { pmid := 42274487, year := 2026, kind := .review, polarity := .supports, note := "Excessive ERS can lead to apoptosis, inflammatory responses, Ca2+ homeostasis imbalance, oxidative stress, and autophagy inhibition, thereby contributing to the onset and progression of major depressive disorder (MDD) [5]." }
  ]

-- st_synapticDysfunction_dopaminergicNeuronLoss: no sound quote, no statement.

def st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss : Statement where
  id := "st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss"
  text := "iron accumulation and ferroptosis raises dopaminergic neuron loss"
  claim := .effect ironAccumulationAndFerroptosis .pos (.phenotype nigralNeuronLoss)
  evidence := [
    { pmid := 42934350, year := 2026, kind := .mechanistic, polarity := .supports, note := "Pharmacological inhibition of LCN2-SLC22A17 axis or ferroptosis alleviated dopaminergic neuron loss and PD-like symptoms caused by microglial NgBR deficiency in vitro and in vivo." },
    { pmid := 43017090, year := 2026, kind := .review, polarity := .supports, note := "At this stage, ferroptosis functions as the terminal executioner of dopaminergic neuron death. However, because iron deposition and lipid peroxidation precede overt neuronal loss in rotenone models, ferroptosis is not merely a downstream epiphenomenon; once engaged, it becomes a driver of degeneration." }
  ]

def st_bloodBrainBarrierDysfunction_neuroinflammation : Statement where
  id := "st_bloodBrainBarrierDysfunction_neuroinflammation"
  text := "blood-brain barrier dysfunction raises neuroinflammation"
  claim := .effect bloodBrainBarrierDysfunction .pos (.process neuroinflammation)
  evidence := [
    { pmid := 42569353, year := 2026, kind := .review, polarity := .supports, note := "TBI frequently causes mechanical and biochemical damage to the cerebral microvasculature, leading to early disruption of blood brain barrier integrity (Rauchman et al., 2023; Yang et al., 2024b; Zhang et al., 2026) This disruption allows plasma proteins, immune cells, and inflammatory mediators to enter the brain parenchyma, thereby aggravating edema, neuroinflammation, and neuronal injury (Ghaith et al., 2022)." }
  ]

-- st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency: no sound quote, no statement.

-- st_pharyngealPeripheralNerveAlphaSynucleinPathology_dysphagia: no sound quote, no statement.

-- st_pontineTegmentalAlphaSynucleinPathology_lossOfDescendingDriveToInhibitoryPremotorNeurons: no sound quote, no statement.

-- st_lossOfDescendingDriveToInhibitoryPremotorNeurons_remSleepMuscleAtoniaLoss: no sound quote, no statement.

-- st_cardiacAndVascularSympatheticNoradrenergicDenervation_deficientNorepinephrineReleaseOnStanding: no sound quote, no statement.

-- st_intermediolateralNucleusPreganglionicNeuronLoss_deficientNorepinephrineReleaseOnStanding: no sound quote, no statement.

-- st_deficientNorepinephrineReleaseOnStanding_failureOfBaroreflexMediatedVasoconstriction: no sound quote, no statement.

def st_remSleepMuscleAtoniaLoss_sleepDisturbance : Statement where
  id := "st_remSleepMuscleAtoniaLoss_sleepDisturbance"
  text := "rem sleep muscle atonia loss raises sleep disturbance"
  claim := .effect remSleepMuscleAtoniaLoss .pos (.phenotype sleepDisturbance)
  evidence := [
    { pmid := 30323786, year := 2018, kind := .review, polarity := .supports, note := "Idiopathic REM sleep behavior disorder (iRBD) is a parasomnia characterized by the lack of normal skeletal muscle atonia during REM sleep, resulting in dream-enacting behaviors often associated with violent or aggressive dreams (16)." },
    { pmid := 42165013, year := 2026, kind := .review, polarity := .supports, note := "Rapid eye movement (REM) sleep behavior disorder (RBD) is a parasomnia characterized by the loss of physiological muscle atonia during REM sleep, resulting in complex motor behaviors that often mirror the content of vivid dreams." },
    { pmid := 42314103, year := 2026, kind := .observational, polarity := .supports, note := "REM sleep behavior disorder (RBD) is characterized by loss of REM sleep atonia leading to dream enactment behavior." },
    { pmid := 42984845, year := 2026, kind := .review, polarity := .supports, note := "RBD is characterized by the loss of physiological REM sleep atonia, resulting in abnormal motor behaviors that reflect the enactment of dream content (Boeve et al., 2007; Peever and Fuller, 2017; Dauvilliers et al., 2018)." },
    { pmid := 42997636, year := 2026, kind := .review, polarity := .supports, note := "Rapid eye movement (REM) sleep behavior disorder (RBD) is a parasomnia in which patients physically act out their dreams due to loss of the normal muscle paralysis that occurs during REM sleep." },
    { pmid := 43045430, year := 2027, kind := .review, polarity := .supports, note := "Rapid eye movement (REM) sleep behavior disorder (RBD) is a parasomnia characterized by dream enactment behaviors resulting from loss of normal REM sleep atonia." }
  ]

-- st_failureOfBaroreflexMediatedVasoconstriction_autonomicDysfunction: no sound quote, no statement.

end BioLean.Stress.Parkinsons
