import BioLean
import BioLean.Lib.Diseases.RettSyndrome.SymptomEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/rett_syndrome/symptoms/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.RettSyndrome

def st_dysregulatedNeuronalGeneExpression_dopaminergicDeficit : Statement where
  id := "st_dysregulatedNeuronalGeneExpression_dopaminergicDeficit"
  text := "dysregulated neuronal gene expression raises dopaminergic deficit"
  claim := .effect s_dysregulatedNeuronalGeneExpression .pos (.phenotype p_dopaminergicDeficit)
  evidence := [
    { pmid := 34366796, year := 2021, kind := .review, polarity := .supports, note := "The studies discussed above show that alterations in protein degradation (Ube3a), gene expression (Mecp2), RNA regulation (Fmr1) or protein synthesis (Pten, Tsc1) can impact DA neuron structure and function. The overarching theme from these models is that interference with protein degradation or RNA processing leads to DA neuron death specifically in the SNc, coupled with progressive impairments in motor function." }
  ]

def st_lossOfMeCP2EpigeneticRegulation_dopaminergicDeficit : Statement where
  id := "st_lossOfMeCP2EpigeneticRegulation_dopaminergicDeficit"
  text := "loss of mecp2 epigenetic regulation raises dopaminergic deficit"
  claim := .effect s_lossOfMeCP2EpigeneticRegulation .pos (.phenotype p_dopaminergicDeficit)
  evidence := [
    { pmid := 20007372, year := 2009, kind := .mechanistic, polarity := .supports, note := "Deleting Mecp2 from either TH-positive dopaminergic and noradrenergic neurons or PET1-positive serotonergic neurons in mice decreased corresponding neurotransmitter concentration and specific phenotypes, likely through MeCP2 regulation of rate-limiting enzymes involved in aminergic neurotransmitter production." },
    { pmid := 34366796, year := 2021, kind := .review, polarity := .supports, note := "Overall, studies from mouse models show that disruption of Mecp2 expression leads to a progressive loss of SNc DA neurons and a reduction in the soma size and dendritic branching of the remaining neurons, which is first observed in juvenile animals." },
    { pmid := 39768168, year := 2024, kind := .review, polarity := .supports, note := "Synaptic deficits were observed in dopaminergic neurons in Mecp2-null mice, with reduced cell capacitance, shorter dendritic lengths, and decreased DA release [35]." }
  ]

-- st_reducedNeuronalSomaSize_progressiveMicrocephaly: no sound quote, no statement.

-- st_alteredNeuronalCalciumSignalingAndElectrophysiology_motorStereotypy: no sound quote, no statement.

def st_lossOfMeCP2EpigeneticRegulation_motorStereotypy : Statement where
  id := "st_lossOfMeCP2EpigeneticRegulation_motorStereotypy"
  text := "loss of mecp2 epigenetic regulation raises motor stereotypy"
  claim := .effect s_lossOfMeCP2EpigeneticRegulation .pos (.phenotype p_motorStereotypy)
  evidence := [
    { pmid := 21068835, year := 2010, kind := .mechanistic, polarity := .supports, note := "Here we show that mice lacking Mecp2 from GABA (γ-aminobutyric acid)-releasing neurons recapitulate numerous Rett syndrome and autistic features, including repetitive behaviours." },
    { pmid := 40943197, year := 2025, kind := .review, polarity := .supports, note := "Pre- and postnatal MECP2 loss in the forebrain causes excessive grooming, a stereotypic behavior commonly observed in Rett syndrome [160]." },
    { pmid := 42802491, year := 2026, kind := .mechanistic, polarity := .supports, note := "Mice with MECP2 “deficiency in GABAergic neurons initially exhibit normal behavior, then develop forepaw stereotyped movements, compulsive grooming, increased sociability, impaired motor coordination, learning/memory deficits, abnormal EEG hyperexcitability, severe respiratory dysrhythmias, and premature lethality” (page 6) (Chao et al. 2010)." }
  ]

def st_dopaminergicDeficit_dystonia : Statement where
  id := "st_dopaminergicDeficit_dystonia"
  text := "dopaminergic deficit raises dystonia"
  claim := .effect p_dopaminergicDeficit .pos (.phenotype p_dystonia)
  evidence := [
    { pmid := 40448273, year := 2025, kind := .observational, polarity := .supports, note := "In previous studies, the progressive nature of dystonia in RTT was attributed to dysfunction of the dopaminergic system, particularly iron deposition in the basal ganglia." }
  ]

def st_lossOfMeCP2EpigeneticRegulation_growthDelay : Statement where
  id := "st_lossOfMeCP2EpigeneticRegulation_growthDelay"
  text := "loss of mecp2 epigenetic regulation raises growth delay"
  claim := .effect s_lossOfMeCP2EpigeneticRegulation .pos (.phenotype p_growthDelay)
  evidence := [
    { pmid := 27313794, year := 2016, kind := .mechanistic, polarity := .supports, note := "Mecp2 (-/Y) rats displayed growth retardation, malocclusion, and lack of movements, while hindlimb clasping was not seen." },
    { pmid := 28993314, year := 2017, kind := .mechanistic, polarity := .supports, note := "Upon further characterization, we found that developing mecp2-null embryos displayed growth retardation at 2 days postfertilization (dpf) (Fig. 1A,B)." },
    { pmid := 34755500, year := 2021, kind := .review, polarity := .supports, note := "In rat models, loss of Mecp2 results in growth retardation, malocclusion, lack of exercise, weak forelimb grip, and significant social communication defects (Wu et al., 2016)." }
  ]

def st_lossOfMeCP2EpigeneticRegulation_gastroesophagealReflux : Statement where
  id := "st_lossOfMeCP2EpigeneticRegulation_gastroesophagealReflux"
  text := "loss of mecp2 epigenetic regulation raises gastroesophageal reflux"
  claim := .effect s_lossOfMeCP2EpigeneticRegulation .pos (.phenotype p_gastroesophagealReflux)
  evidence := [
    { pmid := 41964096, year := 2026, kind := .review, polarity := .supports, note := "In Rett syndrome [291], loss of MeCP2 gene within the enteric nervous system disrupts nitrergic signaling and produces gastroesophageal hypomotility compounded by scoliosis, resulting in GERD in 40–70% of cases." }
  ]

def st_scoliosis_gastroesophagealReflux : Statement where
  id := "st_scoliosis_gastroesophagealReflux"
  text := "scoliosis raises gastroesophageal reflux"
  claim := .effect p_scoliosis .pos (.phenotype p_gastroesophagealReflux)
  evidence := [
    { pmid := 41964096, year := 2026, kind := .review, polarity := .supports, note := "In Rett syndrome [291], loss of MeCP2 gene within the enteric nervous system disrupts nitrergic signaling and produces gastroesophageal hypomotility compounded by scoliosis, resulting in GERD in 40–70% of cases." }
  ]

-- st_corticalExcitationInhibitionImbalance_gaitAtaxia: no sound quote, no statement.

-- st_alteredNeuronalCalciumSignalingAndElectrophysiology_gaitAtaxia: no sound quote, no statement.

-- st_variantDependentClinicalSeverity_gaitAtaxia: no sound quote, no statement.

def st_dopaminergicDeficit_bradykinesia : Statement where
  id := "st_dopaminergicDeficit_bradykinesia"
  text := "dopaminergic deficit raises bradykinesia"
  claim := .effect p_dopaminergicDeficit .pos (.phenotype p_bradykinesia)
  evidence := [
    { pmid := 37847966, year := 2023, kind := .observational, polarity := .supports, note := "It has been well-established that nigrostriatal degeneration is the key factor contributing to bradykinesia in PD, and dopaminergic medications have shown significant efficacy in improving this symptom (Bologna et al., 2020)." },
    { pmid := 40966690, year := 2026, kind := .review, polarity := .supports, note := "Reduced dopaminergic transmission in the dorsal striatum leads to some of the cardinal motor signs of Parkinson’s disease, specifically bradykinesia (slowness, with progressive decrement in amplitude and speed of self-initiated movement) and rigidity,25 although its role in tremor is probably more complex.26" }
  ]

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

def st_lossOfMeCP2EpigeneticRegulation_eegAbnormality : Statement where
  id := "st_lossOfMeCP2EpigeneticRegulation_eegAbnormality"
  text := "loss of mecp2 epigenetic regulation raises eeg abnormality"
  claim := .effect s_lossOfMeCP2EpigeneticRegulation .pos (.phenotype p_eegAbnormality)
  evidence := [
    { pmid := 21068835, year := 2010, kind := .mechanistic, polarity := .supports, note := "Mice with MeCP2 deficiency in GABAergic neurons initially exhibit normal behavior, then develop forepaw stereotyped movements, compulsive grooming, increased sociability (similar to RTT Stage III or IV)12, impaired motor coordination, learning/memory deficits, abnormal EEG hyperexcitability, severe respiratory dysrhythmias, and premature lethality." },
    { pmid := 27328325, year := 2016, kind := .mechanistic, polarity := .supports, note := "Thus, deleting MeCP2 only from glutamatergic neurons induced seizure-like abnormal EEGs, while restoring MeCP2 only in this group of neurons is not sufficient to rescue seizures." },
    { pmid := 42594875, year := 2026, kind := .mechanistic, polarity := .supports, note := "Indeed, in adult Mecp2-deficient mice, reactivation of Mecp2 expression rescued established deficits in motor function, anxiety-like behavior, epileptiform activity, EEG abnormalities, and thermoregulation." },
    { pmid := 42802491, year := 2026, kind := .mechanistic, polarity := .supports, note := "Mice with MECP2 “deficiency in GABAergic neurons initially exhibit normal behavior, then develop forepaw stereotyped movements, compulsive grooming, increased sociability, impaired motor coordination, learning/memory deficits, abnormal EEG hyperexcitability, severe respiratory dysrhythmias, and premature lethality” (page 6) (Chao et al. 2010)." }
  ]

def st_corticalExcitationInhibitionImbalance_eegAbnormality : Statement where
  id := "st_corticalExcitationInhibitionImbalance_eegAbnormality"
  text := "cortical excitation/inhibition imbalance raises eeg abnormality"
  claim := .effect s_corticalExcitationInhibitionImbalance .pos (.phenotype p_eegAbnormality)
  evidence := [
    { pmid := 42338965, year := 2026, kind := .review, polarity := .supports, note := "Variations in receptor distribution between the prefrontal cortex and limbic circuits disturb the E/I balance, leading to network instability, EEG irregularities, hyperactivity or hypoactivity, and core ASD features such as social impairments and cognitive difficulties." }
  ]

def st_lossOfMeCP2EpigeneticRegulation_kyphosis : Statement where
  id := "st_lossOfMeCP2EpigeneticRegulation_kyphosis"
  text := "loss of mecp2 epigenetic regulation raises kyphosis"
  claim := .effect s_lossOfMeCP2EpigeneticRegulation .pos (.phenotype p_kyphosis)
  evidence := [
    { pmid := 19414073, year := 2009, kind := .mechanistic, polarity := .supports, note := "Our studies using a Mecp2 deficient animal model demonstrate that Mecp2−/yBIRD mice have a reduced skeletal size apparent by P60, along with evidence for a kyphotic curvature of the spine." }
  ]

def st_lossOfMeCP2EpigeneticRegulation_skeletalMuscleAtrophy : Statement where
  id := "st_lossOfMeCP2EpigeneticRegulation_skeletalMuscleAtrophy"
  text := "loss of mecp2 epigenetic regulation raises skeletal muscle atrophy"
  claim := .effect s_lossOfMeCP2EpigeneticRegulation .pos (.phenotype p_skeletalMuscleAtrophy)
  evidence := [
    { pmid := 34308425, year := 2021, kind := .review, polarity := .supports, note := "Mecp2 deficiency induces severe skeletal muscle atrophy with no dystrophic features other than a reduced muscle mass80." }
  ]

def st_lossOfMeCP2EpigeneticRegulation_shortStature : Statement where
  id := "st_lossOfMeCP2EpigeneticRegulation_shortStature"
  text := "loss of mecp2 epigenetic regulation raises short stature"
  claim := .effect s_lossOfMeCP2EpigeneticRegulation .pos (.phenotype p_shortStature)
  evidence := [
    { pmid := 19414073, year := 2009, kind := .mechanistic, polarity := .supports, note := "Between 3 and 5 weeks of age, the small stature and curved spine of the Mecp2 null mice became obvious (Figure 1A and 1B), with both phenotypes becoming more pronounced as the animals aged." }
  ]

def st_brainstemRespiratoryCircuitDysregulation_intermittentHyperventilation : Statement where
  id := "st_brainstemRespiratoryCircuitDysregulation_intermittentHyperventilation"
  text := "brainstem respiratory circuit dysregulation raises intermittent hyperventilation"
  claim := .effect s_brainstemRespiratoryCircuitDysregulation .pos (.phenotype p_intermittentHyperventilation)
  evidence := [
    { pmid := 24910619, year := 2014, kind := .review, polarity := .supports, note := "One of the most severe and life-threatening presentations of this syndrome is brainstem dysfunction, which results in autonomic disturbances such as breathing deficits, typified by episodes of breathing cessation intercalated with episodes of hyperventilation or irregular breathing." }
  ]

def st_lossOfMeCP2EpigeneticRegulation_prolongedQTcInterval : Statement where
  id := "st_lossOfMeCP2EpigeneticRegulation_prolongedQTcInterval"
  text := "loss of mecp2 epigenetic regulation raises prolonged qtc interval"
  claim := .effect s_lossOfMeCP2EpigeneticRegulation .pos (.phenotype p_prolongedQTcInterval)
  evidence := [
    { pmid := 22174313, year := 2011, kind := .mechanistic, polarity := .supports, note := "Genetic deletion of MeCP2 function in only the nervous system was sufficient to cause long QTc and ventricular tachycardia, implicating neuronally mediated changes to cardiac electrical conduction as a potential cause of ventricular tachycardia in Rett syndrome." },
    { pmid := 25713300, year := 2015, kind := .mechanistic, polarity := .supports, note := "Mecp2Null/Y mice presented with a prolonged QTc in both vehicle- and drug-treated Mecp2Null/Y mice when compared to wild-type control mice (Fig. 1C)." },
    { pmid := 35628543, year := 2022, kind := .mechanistic, polarity := .supports, note := "ECG recordings from 8-10-week-old Mecp2 Null/Y male mice revealed prolongation of the QT and rate corrected QT (QTc) intervals and QRS widening compared to wild-type (WT) controls." },
    { pmid := 35628543, year := 2022, kind := .mechanistic, polarity := .refutes, note := "However, a separate study, in which measurements were made at 6 and 8 weeks of age, has failed to observe QTc prolongation in Mecp2Null/Y mice [24]." },
    { pmid := 36200140, year := 2022, kind := .mechanistic, polarity := .supports, note := "Mice were generated with cholinergic neurone specific Mecp2 deletion and these exhibited QTc prolongation and increased susceptibility to induced arrhythmias (Herrera et al., 2016)." }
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
