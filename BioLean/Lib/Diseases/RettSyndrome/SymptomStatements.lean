import BioLean
import BioLean.Lib.Diseases.RettSyndrome.SymptomEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/rett_syndrome/symptoms/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.RettSyndrome

-- st_reducedNeuronalSomaSize_progressiveMicrocephaly: no sound quote, no statement.

-- st_alteredNeuronalCalciumSignalingAndElectrophysiology_motorStereotypy: no sound quote, no statement.

-- st_corticalExcitationInhibitionImbalance_gaitAtaxia: no sound quote, no statement.

-- st_alteredNeuronalCalciumSignalingAndElectrophysiology_gaitAtaxia: no sound quote, no statement.

-- st_variantDependentClinicalSeverity_gaitAtaxia: no sound quote, no statement.

def st_brainstemRespiratoryCircuitDysregulation_apnea : Statement where
  id := "st_brainstemRespiratoryCircuitDysregulation_apnea"
  text := "brainstem respiratory circuit dysregulation raises apnea"
  claim := .effect s_brainstemRespiratoryCircuitDysregulation .pos (.phenotype p_apnea)
  evidence := [
    { pmid := 24910619, year := 2014, kind := .review, polarity := .supports, note := "One of the most severe and life-threatening presentations of this syndrome is brainstem dysfunction, which results in autonomic disturbances such as breathing deficits, typified by episodes of breathing cessation intercalated with episodes of hyperventilation or irregular breathing." },
    { pmid := 41989852, year := 2026, kind := .mechanistic, polarity := .supports, note := "Consistent with Voituron et al. (49), we observed central obstructive apneas likely caused by a failure of the respiratory CPG to drive diaphragmic inspiratory burst, even while laryngeal rhythmicity remains intact (SI Appendix, Fig. S3)." },
    { pmid := 42811632, year := 2026, kind := .observational, polarity := .supports, note := "Respiratory dysfunction is highly prevalent in RTT, affecting up to 93% of patients, and includes manifestations such as hyperventilation, apneas, breath‐holding spells, and aerophagia. These abnormalities are thought to reflect dysfunction of brainstem regulatory circuits." }
  ]

def st_lossOfMeCP2EpigeneticRegulation_cerebralCorticalAtrophy : Statement where
  id := "st_lossOfMeCP2EpigeneticRegulation_cerebralCorticalAtrophy"
  text := "loss of mecp2 epigenetic regulation raises cerebral cortical atrophy"
  claim := .effect s_lossOfMeCP2EpigeneticRegulation .pos (.phenotype p_cerebralCorticalAtrophy)
  evidence := [
    { pmid := 35242007, year := 2022, kind := .mechanistic, polarity := .supports, note := "Mecp2 deficiency causes a reduction of the thickness of the motor and somatosensory cortex, which correlates with astrocytic atrophy." }
  ]

-- st_reducedNeuronalSomaSize_cerebralCorticalAtrophy: no sound quote, no statement.

-- st_reducedSynapseAndDendriticSpineDensity_profoundIntellectualDisability: no sound quote, no statement.

-- st_dysregulatedNeuronalGeneExpression_motorDeterioration: no sound quote, no statement.

-- st_reducedSynapseAndDendriticSpineDensity_motorDeterioration: no sound quote, no statement.

def st_lossOfMeCP2EpigeneticRegulation_skeletalMuscleAtrophy : Statement where
  id := "st_lossOfMeCP2EpigeneticRegulation_skeletalMuscleAtrophy"
  text := "loss of mecp2 epigenetic regulation raises skeletal muscle atrophy"
  claim := .effect s_lossOfMeCP2EpigeneticRegulation .pos (.phenotype p_skeletalMuscleAtrophy)
  evidence := [
    { pmid := 34308425, year := 2021, kind := .review, polarity := .supports, note := "Mecp2 deficiency induces severe skeletal muscle atrophy with no dystrophic features other than a reduced muscle mass80." }
  ]

def st_brainstemRespiratoryCircuitDysregulation_intermittentHyperventilation : Statement where
  id := "st_brainstemRespiratoryCircuitDysregulation_intermittentHyperventilation"
  text := "brainstem respiratory circuit dysregulation raises intermittent hyperventilation"
  claim := .effect s_brainstemRespiratoryCircuitDysregulation .pos (.phenotype p_intermittentHyperventilation)
  evidence := [
    { pmid := 24910619, year := 2014, kind := .review, polarity := .supports, note := "One of the most severe and life-threatening presentations of this syndrome is brainstem dysfunction, which results in autonomic disturbances such as breathing deficits, typified by episodes of breathing cessation intercalated with episodes of hyperventilation or irregular breathing." }
  ]

-- st_corticalExcitationInhibitionImbalance_gaitApraxia: no sound quote, no statement.

-- st_alteredNeuronalCalciumSignalingAndElectrophysiology_gaitApraxia: no sound quote, no statement.

-- st_variantDependentClinicalSeverity_gaitApraxia: no sound quote, no statement.

-- st_reducedSynapseAndDendriticSpineDensity_lossOfAcquiredPurposefulHandSkills: no sound quote, no statement.

-- st_alteredNeuronalCalciumSignalingAndElectrophysiology_lossOfAcquiredPurposefulHandSkills: no sound quote, no statement.

-- st_variantDependentClinicalSeverity_lossOfAcquiredPurposefulHandSkills: no sound quote, no statement.

def st_developmentalRegression_lossOfAcquiredPurposefulHandSkills : Statement where
  id := "st_developmentalRegression_lossOfAcquiredPurposefulHandSkills"
  text := "developmental regression raises loss of acquired purposeful hand skills"
  claim := .effect p_developmentalRegression .pos (.phenotype p_lossOfAcquiredPurposefulHandSkills)
  evidence := [
    { pmid := 36430969, year := 2022, kind := .inVitro, polarity := .supports, note := "RTT is characterized by early developmental regression leading to loss of language, purposeful use of the hands, onset of typical stereotypies, gait abnormalities, seizures, apnea, hyperventilation, and autonomic dysfunction [5]." }
  ]

-- st_reducedSynapseAndDendriticSpineDensity_lossOfAcquiredSpokenLanguage: no sound quote, no statement.

-- st_alteredNeuronalCalciumSignalingAndElectrophysiology_lossOfAcquiredSpokenLanguage: no sound quote, no statement.

-- st_variantDependentClinicalSeverity_lossOfAcquiredSpokenLanguage: no sound quote, no statement.

def st_developmentalRegression_lossOfAcquiredSpokenLanguage : Statement where
  id := "st_developmentalRegression_lossOfAcquiredSpokenLanguage"
  text := "developmental regression raises loss of acquired spoken language"
  claim := .effect p_developmentalRegression .pos (.phenotype p_lossOfAcquiredSpokenLanguage)
  evidence := [
    { pmid := 36430969, year := 2022, kind := .inVitro, polarity := .supports, note := "RTT is characterized by early developmental regression leading to loss of language, purposeful use of the hands, onset of typical stereotypies, gait abnormalities, seizures, apnea, hyperventilation, and autonomic dysfunction [5]." }
  ]

end BioLean.Diseases.RettSyndrome
