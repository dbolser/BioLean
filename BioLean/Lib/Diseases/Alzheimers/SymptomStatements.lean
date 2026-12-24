import BioLean
import BioLean.Lib.Diseases.Alzheimers.SymptomEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/alzheimers/symptoms/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.Alzheimers

-- st_neurofibrillaryTangleFormation_agitation: no sound quote, no statement.

-- st_corticalAndEntorhinalNeuronalLoss_agitation: no sound quote, no statement.

-- st_basalForebrainCholinergicNeuronDegeneration_agitation: no sound quote, no statement.

-- st_neurofibrillaryTangleFormation_agitationAndAggression: no sound quote, no statement.

-- st_corticalAndEntorhinalNeuronalLoss_agitationAndAggression: no sound quote, no statement.

-- st_basalForebrainCholinergicNeuronDegeneration_agitationAndAggression: no sound quote, no statement.

-- st_corticalAndEntorhinalNeuronalLoss_dementia: no sound quote, no statement.

def st_synapticDysfunction_dementia : Statement where
  id := "st_synapticDysfunction_dementia"
  text := "synaptic dysfunction raises dementia"
  claim := .effect s_synapticDysfunction .pos (.phenotype p_dementia)
  evidence := [
    { pmid := 20533377, year := 2010, kind := .review, polarity := .supports, note := "Synaptic transmission is essential for nervous system function, and its dysfunction is a known major contributing factor to Alzheimer's-type dementia." },
    { pmid := 26365177, year := 2015, kind := .review, polarity := .supports, note := "The pathogenesis of AD remains elusive, but the abnormal accumulation in the brain of amyloid-beta (Aβ), a peptide derived from the amyloid precursor protein (APP), and of the microtubule associated protein tau is believed to lead to the synaptic dysfunction and neurodegeneration underlying the dementia (Musiek and Holtzman, 2015)." },
    { pmid := 39688618, year := 2024, kind := .observational, polarity := .supports, note := "Notably, oligomeric forms of Aβ (AβO) and tau (tauO) have been consistently associated with synaptic dysfunction underlying dementia in AD, where disease-specific tauO conformers have been further shown to drive clinical presentation [48, 57, 79, 114]." },
    { pmid := 40164724, year := 2025, kind := .observational, polarity := .supports, note := "Overall, our findings underscore CSF YWHAG:NPTX2 as a robust prognostic biomarker for cognitive resilience versus AD onset and progression, highlight the potential of plasma proteomics in replacing CSF measurement and further implicate synapse dysfunction as a core driver of AD dementia." },
    { pmid := 42351821, year := 2026, kind := .review, polarity := .supports, note := "Consequently, the synergistic interaction between Aβ, tau, and α-Syn in the PFC likely amplifies synaptic toxicity, promoting the dendritic spine loss and excitatory/inhibitory (E/I) imbalance that drives the clinical transition towards dementia." }
  ]

-- st_neurofibrillaryTangleFormation_disinhibition: no sound quote, no statement.

def st_corticalAndEntorhinalNeuronalLoss_disinhibition : Statement where
  id := "st_corticalAndEntorhinalNeuronalLoss_disinhibition"
  text := "cortical and entorhinal neuronal loss raises disinhibition"
  claim := .effect s_corticalAndEntorhinalNeuronalLoss .pos (.phenotype p_disinhibition)
  evidence := [
    { pmid := 16430769, year := 2006, kind := .observational, polarity := .supports, note := "It is common knowledge that the frontal lobes mediate complex human behavior and that damage to these regions can cause executive dysfunction, apathy, disinhibition and personality changes." },
    { pmid := 39846564, year := 2025, kind := .review, polarity := .supports, note := "The loss of neurons in the orbitofrontal cortex, anterior cingulate cortex, and related fronto-limbic pathways leads to disinhibition, impulsivity, apathy, and emotional blunting." },
    { pmid := 40034531, year := 2025, kind := .observational, polarity := .supports, note := "Still, our findings add to this literature by suggesting that agitation and disinhibition in FTD may have a common substrate resulting from degeneration in a wide frontal network." },
    { pmid := 43036605, year := 2026, kind := .observational, polarity := .supports, note := "Neuroanatomically, bvFTD is associated with degeneration of the orbitofrontal cortex, ventromedial prefrontal cortex, and anterior temporal regions, contributing to impaired judgment, loss of empathy, and behavioral disinhibition." }
  ]

-- st_basalForebrainCholinergicNeuronDegeneration_disinhibition: no sound quote, no statement.

def st_neurofibrillaryTangleFormation_hallucinations : Statement where
  id := "st_neurofibrillaryTangleFormation_hallucinations"
  text := "neurofibrillary tangle formation raises hallucinations"
  claim := .effect s_neurofibrillaryTangleFormation .pos (.phenotype p_hallucinations)
  evidence := [
    { pmid := 41696647, year := 2026, kind := .observational, polarity := .refutes, note := "In the Translational Biomarkers in Aging and Dementia (TRIAD) cohort, hallucinations and delusions were not associated with tau PET burden in composite Braak stages after adjusting for clinical severity." }
  ]

-- st_corticalAndEntorhinalNeuronalLoss_hallucinations: no sound quote, no statement.

-- st_basalForebrainCholinergicNeuronDegeneration_hallucinations: no sound quote, no statement.

def st_neurofibrillaryTangleFormation_apathy : Statement where
  id := "st_neurofibrillaryTangleFormation_apathy"
  text := "neurofibrillary tangle formation raises apathy"
  claim := .effect s_neurofibrillaryTangleFormation .pos (.phenotype p_apathy)
  evidence := [
    { pmid := 42404296, year := 2026, kind := .review, polarity := .supports, note := "Molecular imaging studies confirm that structural degeneration of the locus coeruleus, dopaminergic presynaptic transmission dysfunction, and synergistic pathological accumulation of amyloid-beta and Tau proteins in the motivational circuit collectively constitute the neurobiological basis of apathy." },
    { pmid := 43140365, year := 2026, kind := .observational, polarity := .supports, note := "Recent studies also suggest that amyloid and tau deposition in these regions may occur independent of cognitive decline and contribute to the onset of apathy in preclinical and prodromal stages (Chen et al. 2021; Stella et al. 2014)." }
  ]

def st_corticalAndEntorhinalNeuronalLoss_apathy : Statement where
  id := "st_corticalAndEntorhinalNeuronalLoss_apathy"
  text := "cortical and entorhinal neuronal loss raises apathy"
  claim := .effect s_corticalAndEntorhinalNeuronalLoss .pos (.phenotype p_apathy)
  evidence := [
    { pmid := 23890751, year := 2014, kind := .observational, polarity := .supports, note := "These results suggest that greater baseline temporal and parietal atrophy is associated with worsening apathy and hallucinations in a large AD spectrum cohort, while adjusting for multiple disease-related variables. Localized cortical neurodegeneration may contribute to the pathophysiology of apathy and hallucinations and their adverse consequences in AD." },
    { pmid := 42952837, year := 2026, kind := .observational, polarity := .supports, note := "In AD, orbitofrontal cortex tau deposition induces local neurotoxicity and cortical atrophy, significantly contributing to apathy (Kitamura et al., 2018)." }
  ]

def st_basalForebrainCholinergicNeuronDegeneration_apathy : Statement where
  id := "st_basalForebrainCholinergicNeuronDegeneration_apathy"
  text := "synaptic transmission, cholinergic lowers apathy"
  claim := .effect s_basalForebrainCholinergicNeuronDegeneration .neg (.phenotype p_apathy)
  evidence := [
    { pmid := 40117894, year := 2025, kind := .observational, polarity := .supports, note := "Conclusion Our findings highlighted that BF cholinergic degeneration driven by Ch4 atrophy may be involved in the pathogenesis of apathy in PD patients without dementia or depression." },
    { pmid := 42404296, year := 2026, kind := .review, polarity := .supports, note := "Structural impairment of the basal forebrain cholinergic projection system affects the attentional arousal in the cerebral cortex, which is an important neuroanatomical basis for cognitive apathy." }
  ]

-- st_neurofibrillaryTangleFormation_personalityChanges: no sound quote, no statement.

def st_corticalAndEntorhinalNeuronalLoss_personalityChanges : Statement where
  id := "st_corticalAndEntorhinalNeuronalLoss_personalityChanges"
  text := "cortical and entorhinal neuronal loss raises personality changes"
  claim := .effect s_corticalAndEntorhinalNeuronalLoss .pos (.phenotype p_personalityChanges)
  evidence := [
    { pmid := 16430769, year := 2006, kind := .observational, polarity := .supports, note := "It is common knowledge that the frontal lobes mediate complex human behavior and that damage to these regions can cause executive dysfunction, apathy, disinhibition and personality changes." },
    { pmid := 21840892, year := 2011, kind := .observational, polarity := .supports, note := "Behavioural variant frontotemporal dementia is a neurodegenerative disorder with dysfunction and atrophy of the frontal lobes leading to changes in personality, behaviour, empathy, social conduct and insight, with relative preservation of language and memory." },
    { pmid := 22697423, year := 2012, kind := .review, polarity := .supports, note := "FTLD causes neuronal degeneration in the frontal and temporal cortices leading to personality changes and a loss of executive function [5]." },
    { pmid := 36687395, year := 2023, kind := .observational, polarity := .supports, note := "Two common clinical variants of frontotemporal dementia are the behavioural variant frontotemporal dementia, presenting with behavioural and personality changes attributable to prefrontal atrophy, and semantic dementia, displaying early semantic dysfunction primarily due to anterior temporal degeneration." },
    { pmid := 37149645, year := 2023, kind := .mechanistic, polarity := .supports, note := "Frontotemporal dementia (FTD) is a heterogeneous group of early onset and progressive neurodegenerative disorders, characterized by degeneration in the frontal and temporal lobes, which causes deterioration in cognition, personality, social behavior and language." },
    { pmid := 40244285, year := 2025, kind := .review, polarity := .supports, note := "In contrast, FTD is marked by selective degeneration of the frontal and/or temporal lobes, typically resulting in profound changes in personality and social behavior, speech disorders, and psychiatric symptoms." },
    { pmid := 42256560, year := 2026, kind := .review, polarity := .refutes, note := "Greater white matter hyperintensities (WMH) burden was associated with higher neuroticism and lower conscientiousness, while no associations were found for MTL atrophy or lacunar strokes. These findings suggest that personality changes in MCI are more closely linked to MRI-derived white matter pathology than to medial temporal lobe degeneration (64)." }
  ]

-- st_basalForebrainCholinergicNeuronDegeneration_personalityChanges: no sound quote, no statement.

def st_corticalStructuralConnectivityDegeneration_dysarthria : Statement where
  id := "st_corticalStructuralConnectivityDegeneration_dysarthria"
  text := "cortical structural connectivity degeneration raises dysarthria"
  claim := .effect s_corticalStructuralConnectivityDegeneration .pos (.phenotype p_dysarthria)
  evidence := [
    { pmid := 8909418, year := 1996, kind := .observational, polarity := .supports, note := "We conclude that interruption of the corticolingual pathways to the tongue is crucial in the pathogenesis of dysarthria following extracerebellar lacunar stroke." },
    { pmid := 24053325, year := 2014, kind := .observational, polarity := .supports, note := "A neurodegenerative disorder that begins focally with spastic dysarthria due to involvement of the motor and premotor cortex and descending corticospinal and corticobulbar pathways is characterized." },
    { pmid := 33107776, year := 2020, kind := .observational, polarity := .supports, note := "In CPM, patients show a biphasic clinical course, initially presenting with seizures caused by hyponatremia, then recovering as soon as normonatremia is restored, only to deteriorate several days later with symptoms secondary to corticobulbar fiber involvement (dysarthria and dysphagia) or corticospinal tract involvement (flaccid quadriparesis)." },
    { pmid := 42471326, year := 2026, kind := .observational, polarity := .supports, note := "Speech and swallowing are complex motor sequences driven by cortico-bulbar communication between motor cortex and cranial muscles. Damage to these pathways impairs strength and control of orofacial muscles, causing chronic dysarthria and dysphagia that increase social isolation, aspiration risks, and mortality." }
  ]

-- st_neurofibrillaryTangleFormation_dysarthria: no sound quote, no statement.

-- st_neurofibrillaryTangleFormation_hypertonia: no sound quote, no statement.

-- st_amyloidPlaqueFormation_spasticTetraparesis: no sound quote, no statement.

def st_corticalStructuralConnectivityDegeneration_spasticTetraparesis : Statement where
  id := "st_corticalStructuralConnectivityDegeneration_spasticTetraparesis"
  text := "cortical structural connectivity degeneration raises spastic tetraparesis"
  claim := .effect s_corticalStructuralConnectivityDegeneration .pos (.phenotype p_spasticTetraparesis)
  evidence := [
    { pmid := 25834750, year := 2015, kind := .observational, polarity := .supports, note := "The ensuing lesions of the pyramidal tracts (anterior and posterior limbs of the internal capsule to the brain stem) resulted in spastic quadriparesis and swallowing disorders." },
    { pmid := 27610136, year := 2016, kind := .observational, polarity := .supports, note := "Involvement of the corticospinal tracts in the pons and midbrain, resulting in spastic quadriparesis and pseudobulbar palsy, is a characteristic neurological finding and renders this condition its name [2]." },
    { pmid := 40546635, year := 2025, kind := .observational, polarity := .supports, note := "FMM may present with a progressive spastic quadriparesis (or hemiparesis) because of the compression of the pyramidal tracts at the cervico-medullary junction, where the lower extremities are usually affected before the arms because of the somatotopic organization of the corticospinal tract." },
    { pmid := 40606583, year := 2025, kind := .review, polarity := .supports, note := "When the pons is affected, the clinical presentation includes dysarthria, dysphagia due to the involvement of the corticobulbar tracts, progressive spastic quadriparesis secondary to the damage of the corticospinal tract, pseudobulbar palsy, and ataxia." }
  ]

def st_corticalStructuralConnectivityDegeneration_gaitDisturbance : Statement where
  id := "st_corticalStructuralConnectivityDegeneration_gaitDisturbance"
  text := "cortical structural connectivity degeneration raises gait disturbance"
  claim := .effect s_corticalStructuralConnectivityDegeneration .pos (.phenotype p_gaitDisturbance)
  evidence := [
    { pmid := 42568133, year := 2026, kind := .review, polarity := .supports, note := "Disruption of these tracts produces domain-specific syndromes: cingulum and ATR lesions lead to attentional and executive deficits; anterior limb of the internal capsule contributes to dysexecutive symptoms and gait impairment; fornix damage results in episodic memory loss; uncinate involvement causes behavioral and affective symptoms; SLF, IFOF, and ILF disruption impairs integration of executive, visuospatial, and semantic processing; corpus callosum lesions produce interhemispheric disconnection; and arcuate injury leads to language impairment." },
    { pmid := 42999661, year := 2026, kind := .review, polarity := .supports, note := "The characteristic gait pattern in CSVD includes reduced walking speed, shortened stride length, widened base of support, increased stride-to-stride variability, impaired dual-task walking (the “walk-talk” phenomenon), and difficulty turning.6,24,57 These features overlap with those of “vascular parkinsonism” or “lower-body parkinsonism,” but the underlying pathology involves vascular damage to subcortical white matter and basal ganglia rather than nigrostriatal dopaminergic degeneration.24" }
  ]

def st_vascularDysfunction_gaitDisturbance : Statement where
  id := "st_vascularDysfunction_gaitDisturbance"
  text := "vascular dysfunction raises gait disturbance"
  claim := .effect s_vascularDysfunction .pos (.phenotype p_gaitDisturbance)
  evidence := [
    { pmid := 21156660, year := 2011, kind := .observational, polarity := .supports, note := "Cerebral small vessel disease, including white matter lesions and lacunars infarcts, is thought to disrupt white matter tracts that connect important motor regions, hence resulting in gait disturbances." },
    { pmid := 34566627, year := 2021, kind := .review, polarity := .supports, note := "cSVD refers to various and complex pathological and etiological processes. Therefore, the clinical manifestations depend on both the cause of the pathology and the affected brain territory. Among the most common symptoms are stroke-related manifestations, progressive cognitive deterioration, VaD, gait disturbance, sphincter dysfunction, and psychiatric disorders (van der Flier et al., 2005; Pantoni, 2010; Del Bene et al., 2013; Li et al., 2018; de Laat et al., 2011)." },
    { pmid := 42543199, year := 2026, kind := .review, polarity := .supports, note := "The same vascular pathologies are associated with gait disturbances [65]. Atherosclerosis, white matter hyperintensities, and lacunar infarcts cause chronic cerebral hypoperfusion and impair neural connectivity in motor and executive control circuits [66, 67]. Such disruptions manifest clinically as slower gait, reduced stride length, and impaired balance, even in cognitively normal older adults." },
    { pmid := 42999661, year := 2026, kind := .review, polarity := .supports, note := "Gait disturbance is a prominent motor manifestation of CSVD with significant clinical consequences." }
  ]

def st_neurofibrillaryTangleFormation_confusion : Statement where
  id := "st_neurofibrillaryTangleFormation_confusion"
  text := "neurofibrillary tangle formation raises confusion"
  claim := .effect s_neurofibrillaryTangleFormation .pos (.phenotype p_confusion)
  evidence := [
    { pmid := 30605407, year := 2019, kind := .review, polarity := .supports, note := "In a somewhat narrow diagnostic lens, Alzheimer disease (AD) has been considered a brain-specific disease characterized by the presence of Aβ (β-amyloid) plaques and tau neural fibrillary tangles and neural inflammation; these pathologies lead to neuronal death and consequently clinical symptoms, such as memory loss, confusion, and impaired cognitive function." },
    { pmid := 39474414, year := 2024, kind := .review, polarity := .supports, note := "The misfolding of the extracellular Aβ protein forming senile plaques, concomitant with the intracellular deposition of misfolded tau protein in neurofibrillary tangles cause memory loss and confusion and result in personality and cognitive decline over time (92)." }
  ]

-- st_corticalAndEntorhinalNeuronalLoss_confusion: no sound quote, no statement.

-- st_basalForebrainCholinergicNeuronDegeneration_confusion: no sound quote, no statement.

-- st_neurofibrillaryTangleFormation_dystonia: no sound quote, no statement.

def st_interneuronDysfunctionAndNetworkHypersynchrony_myoclonus : Statement where
  id := "st_interneuronDysfunctionAndNetworkHypersynchrony_myoclonus"
  text := "interneuron dysfunction and network hypersynchrony raises myoclonus"
  claim := .effect s_interneuronDysfunctionAndNetworkHypersynchrony .pos (.phenotype p_myoclonus)
  evidence := [
    { pmid := 32636798, year := 2020, kind := .mechanistic, polarity := .supports, note := "Isolated epileptiform events occasionally occurred with myoclonus, indicating epileptic myoclonus due to cortical hyperexcitability (1, 2, 35)." },
    { pmid := 40292011, year := 2025, kind := .observational, polarity := .supports, note := "The epileptiform discharges that were variably associated with myoclonic jerks on EEG further support the presence of cortical excitability to which an excitatory-inhibitory imbalance of the primary motor cortex (M1) has been shown to underlie cortical myoclonus [15]." },
    { pmid := 40347042, year := 2025, kind := .observational, polarity := .supports, note := "Once the disinhibition of the pyramidal layer 5/6 neurons of the pre‐motor cortex occurs from synaptic pruning, the area loses the precision feedback from interneurons, resulting in hypersynchronous discharges with rapid synchronization across the corpus callosum, leading to myoclonus that can quickly spread to a bilateral tonic clonic seizure." },
    { pmid := 42328043, year := 2026, kind := .observational, polarity := .supports, note := "Cerebellar Purkinje cell vulnerability accounts for ataxia, while cortical hyperexcitability underlies the myoclonus." },
    { pmid := 42725623, year := 2026, kind := .mechanistic, polarity := .supports, note := "This, together with substantial alterations of brain lipid content, causes neuronal dysfunction and scarcity of interneurons, most likely responsible for the cognitive decline, seizures and myoclonic jerks observed in the mutant mice and human patients." }
  ]

-- st_corticalAndEntorhinalNeuronalLoss_dysphagia: no sound quote, no statement.

def st_neurofibrillaryTangleFormation_abnormalityOfExtrapyramidalMotorFunction : Statement where
  id := "st_neurofibrillaryTangleFormation_abnormalityOfExtrapyramidalMotorFunction"
  text := "neurofibrillary tangle formation raises abnormality of extrapyramidal motor function"
  claim := .effect s_neurofibrillaryTangleFormation .pos (.phenotype p_abnormalityOfExtrapyramidalMotorFunction)
  evidence := [
    { pmid := 15851730, year := 2005, kind := .observational, polarity := .supports, note := "Conclusions Clinically detected extrapyramidal signs (EPS) in Alzheimer disease (AD) are associated with substantia nigra pathology including alpha-synuclein aggregation, hyperphosphorylated tau accumulation, and neuron loss that may account for the increasing prevalence of EPS as AD progresses." },
    { pmid := 17031655, year := 2007, kind := .observational, polarity := .refutes, note := "Although both pathologies in substantia nigra correlated with neuron loss (P < 0.001), nigral tau lesions, present in 88.5% of EPS positive cases (without AS lesions in 55.6%), did not correlate with EPS." }
  ]

def st_neurofibrillaryTangleFormation_substantiaNigraDopaminergicNeuronLoss : Statement where
  id := "st_neurofibrillaryTangleFormation_substantiaNigraDopaminergicNeuronLoss"
  text := "neurofibrillary tangle formation raises substantia nigra dopaminergic neuron loss"
  claim := .effect s_neurofibrillaryTangleFormation .pos (.phenotype p_substantiaNigraDopaminergicNeuronLoss)
  evidence := [
    { pmid := 8766873, year := 1996, kind := .observational, polarity := .refutes, note := "By contrast, the loss of neuronal cell bodies in our patients without nigral Lewy bodies regardless of whether or not they also had nigral neurofibrillary tangles was no greater than what we observed in our age-matched controls." },
    { pmid := 17031655, year := 2007, kind := .observational, polarity := .supports, note := "With other recent data, these results suggest that neuronal loss in SN, partly related to tau lesions, is a major pathological substrate of EPS in AD, but some cases with and without EPS may show no or only minimal nigral changes." },
    { pmid := 31689387, year := 2019, kind := .mechanistic, polarity := .supports, note := "Growing evidence demonstrates that in all of these diseases toxic tau aggregates are expressed in the substantia nigra (SN) and other sensorimotor coordinating regions where the majority of the dopaminergic neurons in the brain are located (Dickson et al., 2010; Kovacs, 2015). There is a gradual deterioration of these cells causally related to tau abnormalities, which can contribute to progressive clinical symptoms of diseases including movement difficulty, dementia, and supranuclear gaze palsy (Fahn et al., 2011; Ghetti, et al. 2015)." },
    { pmid := 40042515, year := 2025, kind := .observational, polarity := .refutes, note := "Tau burden did not explain the nigral neuronal loss." }
  ]

def st_substantiaNigraDopaminergicNeuronLoss_abnormalityOfExtrapyramidalMotorFunction : Statement where
  id := "st_substantiaNigraDopaminergicNeuronLoss_abnormalityOfExtrapyramidalMotorFunction"
  text := "substantia nigra dopaminergic neuron loss raises abnormality of extrapyramidal motor function"
  claim := .effect p_substantiaNigraDopaminergicNeuronLoss .pos (.phenotype p_abnormalityOfExtrapyramidalMotorFunction)
  evidence := [
    { pmid := 9066358, year := 1997, kind := .observational, polarity := .refutes, note := "Patients with AD (with or without extrapyramidal signs) did not show neuronal loss in the nigra compared to control subjects, while both Parkinson's disease and progressive supranuclear palsy brains showed marked depletion." },
    { pmid := 15851730, year := 2005, kind := .observational, polarity := .supports, note := "Clinically detected extrapyramidal signs (EPS) in Alzheimer disease (AD) are associated with substantia nigra pathology including alpha-synuclein aggregation, hyperphosphorylated tau accumulation, and neuron loss that may account for the increasing prevalence of EPS as AD progresses." },
    { pmid := 17031655, year := 2007, kind := .observational, polarity := .supports, note := "With other recent data, these results suggest that neuronal loss in SN, partly related to tau lesions, is a major pathological substrate of EPS in AD, but some cases with and without EPS may show no or only minimal nigral changes." }
  ]

def st_substantiaNigraDopaminergicNeuronLoss_parkinsonism : Statement where
  id := "st_substantiaNigraDopaminergicNeuronLoss_parkinsonism"
  text := "substantia nigra dopaminergic neuron loss raises parkinsonism"
  claim := .effect p_substantiaNigraDopaminergicNeuronLoss .pos (.phenotype p_parkinsonism)
  evidence := [
    { pmid := 39367741, year := 2024, kind := .observational, polarity := .supports, note := "Neuronal loss with neurofibrillary tangles and amyloid plaques in the brainstem, substantia nigra, and locus coeruleus likely contributed to Parkinsonism features." },
    { pmid := 42980247, year := 2026, kind := .observational, polarity := .supports, note := "Relative preservation of neuronal populations in the substantia nigra may account for the absence of parkinsonism during the early phases dominated by isolated delusions." },
    { pmid := 43080189, year := 2026, kind := .observational, polarity := .supports, note := "Recent studies have suggested that patients with AGD exhibit parkinsonism, which is induced by the loss of dopaminergic neurons in the substantia nigra." }
  ]

-- st_corticalStructuralConnectivityDegeneration_cerebralCorticalAtrophy: no sound quote, no statement.

def st_corticalAndEntorhinalNeuronalLoss_cerebralCorticalAtrophy : Statement where
  id := "st_corticalAndEntorhinalNeuronalLoss_cerebralCorticalAtrophy"
  text := "cortical and entorhinal neuronal loss raises cerebral cortical atrophy"
  claim := .effect s_corticalAndEntorhinalNeuronalLoss .pos (.phenotype p_cerebralCorticalAtrophy)
  evidence := [
    { pmid := 39734227, year := 2024, kind := .review, polarity := .supports, note := "Using MRI, it has been shown that cortical atrophy in AD is caused by loss of neurons in the medial temporal and parietal lobes, spreading to limbic gray matter structures and finally to the frontal cortical regions, allowing the relationship between atrophic changes and neuronal loss to be studied, which is well established and correlates well with clinical variability [68]." },
    { pmid := 41462623, year := 2025, kind := .review, polarity := .supports, note := "Over time, neuronal death results in observable brain changes such as cortical thinning, ventricular enlargement, and medial temporal lobe atrophy that can be seen on neuroimaging [27]." },
    { pmid := 42180237, year := 2026, kind := .observational, polarity := .supports, note := "Cortical thinning following ischemic injury is mechanistically attributable to neuronal loss, dendritic arborization reduction, and synaptic pruning driven by energy failure, excitotoxicity, and subsequent apoptotic and neuroinflammatory cascades (11)." },
    { pmid := 42306624, year := 2026, kind := .observational, polarity := .supports, note := "Cortical atrophy reflects irreversible neuronal loss, synaptic degeneration, and reduced cortical reserve, which severely constrain compensatory reorganization and treatment effectiveness (75)." },
    { pmid := 42795355, year := 2026, kind := .observational, polarity := .supports, note := "These relationships are biologically expected because progressive neuronal loss results in cortical thinning, GM reduction, and enlargement of CSF spaces." },
    { pmid := 43151921, year := 2026, kind := .observational, polarity := .supports, note := "Cortical atrophy due to neuronal loss is a common neuroimaging finding in AD and may increase the certainty of a clinical diagnosis when supplemented by additional diagnostic criteria [7]." }
  ]

-- st_brainNGlycanHyperglycosylation_cerebralCorticalAtrophy: no sound quote, no statement.

-- st_neurofibrillaryTangleFormation_abnormalSpeechPattern: no sound quote, no statement.

def st_intercellularTauTransmissionViaExtracellularVesicles_neurofibrillaryTangles : Statement where
  id := "st_intercellularTauTransmissionViaExtracellularVesicles_neurofibrillaryTangles"
  text := "intercellular tau transmission via extracellular vesicles raises neurofibrillary tangles"
  claim := .effect s_intercellularTauTransmissionViaExtracellularVesicles .pos (.phenotype p_neurofibrillaryTangles)
  evidence := [
    { pmid := 41974642, year := 2026, kind := .review, polarity := .supports, note := "Wang et al. 42 demonstrated that neuronal exosomes mediate trans‐synaptic transmission of tau protein, exacerbating neurofibrillary tangle formation." },
    { pmid := 43101637, year := 2026, kind := .review, polarity := .supports, note := "Crucially, this cellular network highlights the “seeding” propagation of pathological tau species, including monomers, oligomers, and fibrils, between neurons and glia through exosomes, extracellular vesicles, and tunneling nanotubes. Recipient neurons internalize these tau seeds through LRP1 and heparan sulfate proteoglycans (HSPGs), subsequently stimulating intracellular GSK3β and p38 MAPK pathways. This cascade accelerates tau hyperphosphorylation and Caspase-3 activation, culminating in the assembly of paired helical filaments (PHFs) and neurofibrillary tangles (NFTs)." }
  ]

def st_neurofibrillaryTangleFormation_apraxia : Statement where
  id := "st_neurofibrillaryTangleFormation_apraxia"
  text := "neurofibrillary tangle formation raises apraxia"
  claim := .effect s_neurofibrillaryTangleFormation .pos (.phenotype p_apraxia)
  evidence := [
    { pmid := 17028557, year := 2006, kind := .review, polarity := .supports, note := "On the other hand, AD is also characterized by another inescapable degenerating process: tauopathy, an intraneuronal aggregation of tau proteins into neurofibrillary tangles. Remarkably enough, progression of tauopathy in neocortical areas fully explains the progressive clinical deficits of AD, from memory loss to aphasia, apraxia, agnosia." },
    { pmid := 39626130, year := 2024, kind := .observational, polarity := .supports, note := "Based on these findings, we hypothesized that tau pathology in praxis-related brain motor networks may contribute to apraxic deficits in AD." }
  ]

-- st_corticalAndEntorhinalNeuronalLoss_apraxia: no sound quote, no statement.

def st_interneuronDysfunctionAndNetworkHypersynchrony_generalizedOnsetSeizure : Statement where
  id := "st_interneuronDysfunctionAndNetworkHypersynchrony_generalizedOnsetSeizure"
  text := "interneuron dysfunction and network hypersynchrony raises generalized-onset seizure"
  claim := .effect s_interneuronDysfunctionAndNetworkHypersynchrony .pos (.phenotype p_generalizedOnsetSeizure)
  evidence := [
    { pmid := 38791587, year := 2024, kind := .review, polarity := .supports, note := "Nevertheless, from the preceding discussion of recent research into the cellular and molecular mechanisms underlying CAE (an example of a genetic, generalized onset epilepsy) and TLE (the most common type of focal epilepsy) there is compelling evidence for dysfunctional GABAergic signaling, and specifically impaired PV+ interneuron function, in the initiation and generation of seizures in CAE and TLE." },
    { pmid := 42690681, year := 2026, kind := .mechanistic, polarity := .supports, note := "Rossignol et al. [7] showed that selective ablation of Cav2.1 channel function in cortical PV+ interneurons impaired GABA release and disinhibited pyramidal neurons, leading to absence and other generalized seizures, while other interneuron subtypes such as SST+ cells were unaffected." }
  ]

-- st_amyloidPlaqueFormation_lowerLimbHyperreflexia: no sound quote, no statement.

def st_corticalStructuralConnectivityDegeneration_lowerLimbHyperreflexia : Statement where
  id := "st_corticalStructuralConnectivityDegeneration_lowerLimbHyperreflexia"
  text := "cortical structural connectivity degeneration raises lower limb hyperreflexia"
  claim := .effect s_corticalStructuralConnectivityDegeneration .pos (.phenotype p_lowerLimbHyperreflexia)
  evidence := [
    { pmid := 32860341, year := 2020, kind := .observational, polarity := .supports, note := "Hereditary spastic paraplegia (HSP) comprises a group of clinically heterogeneous disorders characterized by progressive spasticity and hyperreflexia of the legs due to corticospinal tract degeneration." },
    { pmid := 34022130, year := 2021, kind := .observational, polarity := .supports, note := "All probands had a severe motor disorder with pyramidal tract involvement resulting in hyperreflexia and spasticity of the lower limbs (15/15), while some probands had additional dystonic or dyskinetic movements (5/15)." },
    { pmid := 38186854, year := 2023, kind := .observational, polarity := .supports, note := "Hereditary spastic paraplegia (HSP) consists of a group of neurological disorders characterised by length-dependent corticospinal tract and dorsal column degeneration, typically resulting in bilateral lower limb spasticity, hyperreflexia, and extensor plantar responses [1]." }
  ]

def st_corticalStructuralConnectivityDegeneration_longTractSign : Statement where
  id := "st_corticalStructuralConnectivityDegeneration_longTractSign"
  text := "cortical structural connectivity degeneration raises long-tract sign"
  claim := .effect s_corticalStructuralConnectivityDegeneration .pos (.phenotype p_longTractSign)
  evidence := [
    { pmid := 28503323, year := 2017, kind := .observational, polarity := .supports, note := "However, in rare cases the damage can spread to the white matter and present as long tract signs." },
    { pmid := 34449818, year := 2021, kind := .observational, polarity := .supports, note := "Objective findings include long tract signs [12,14], which are brought about by the failure of the white matter [12,15] of the spinal cord conduction pathway." }
  ]

def st_neurofibrillaryTangleFormation_languageImpairment : Statement where
  id := "st_neurofibrillaryTangleFormation_languageImpairment"
  text := "neurofibrillary tangle formation raises language impairment"
  claim := .effect s_neurofibrillaryTangleFormation .pos (.phenotype p_languageImpairment)
  evidence := [
    { pmid := 43079857, year := 2026, kind := .observational, polarity := .supports, note := "Associations with cognition were region- and domain specific: higher tau and lower synaptic density were linked to lower performance in language, executive, memory, and visuospatial functioning. Post hoc mediation analysis revealed that the effects of tau on language and executive function were mediated by synaptic density." }
  ]

-- st_corticalAndEntorhinalNeuronalLoss_languageImpairment: no sound quote, no statement.

-- st_basalForebrainCholinergicNeuronDegeneration_languageImpairment: no sound quote, no statement.

def st_corticalStructuralConnectivityDegeneration_babinskiSign : Statement where
  id := "st_corticalStructuralConnectivityDegeneration_babinskiSign"
  text := "cortical structural connectivity degeneration raises babinski sign"
  claim := .effect s_corticalStructuralConnectivityDegeneration .pos (.phenotype p_babinskiSign)
  evidence := [
    { pmid := 38186854, year := 2023, kind := .observational, polarity := .supports, note := "Hereditary spastic paraplegia (HSP) consists of a group of neurological disorders characterised by length-dependent corticospinal tract and dorsal column degeneration, typically resulting in bilateral lower limb spasticity, hyperreflexia, and extensor plantar responses [1]." },
    { pmid := 31082020, year := 2026, kind := .review, polarity := .supports, note := "Lesions involving the pyramidal tract can produce significant neurological deficits, including spasticity, hyperactive reflexes, weakness, and a Babinski sign (upward movement of the great toe after stroking the sole of the foot)." },
    { pmid := 42495455, year := 2026, kind := .observational, polarity := .supports, note := "The involvement of corticospinal tracts accounts for the increased tone and extensor plantar response observed on the right side, while corticobulbar tract involvement explains the dysphagia, particularly for liquids [1, 8]." }
  ]

def st_glymphaticClearanceFailure_depositsImmunoreactiveToBetaAmyloidProtein : Statement where
  id := "st_glymphaticClearanceFailure_depositsImmunoreactiveToBetaAmyloidProtein"
  text := "glymphatic clearance failure raises deposits immunoreactive to beta-amyloid protein"
  claim := .effect s_glymphaticClearanceFailure .pos (.phenotype p_depositsImmunoreactiveToBetaAmyloidProtein)
  evidence := [
    { pmid := 34229722, year := 2021, kind := .mechanistic, polarity := .supports, note := "Dysfunction of glymphatic clearance has been shown to enhance Aβ deposition [46], and indeed, DSS-fed WT mice showed greater Aβ accumulation concomitant with reduced glymphatic clearance of a dextran tracer as well as multiple additional signs of glymphatic impairment such as loss of AQP4 polarity." },
    { pmid := 38501315, year := 2024, kind := .observational, polarity := .supports, note := "Together, one of the most critical findings of this study is that glymphatic failure may precede and contribute to the development of brain parenchymal Aβ deposits." }
  ]

-- st_corticalStructuralConnectivityDegeneration_cerebralCortexWithSpongiformChanges: no sound quote, no statement.

-- st_corticalAndEntorhinalNeuronalLoss_cerebralCortexWithSpongiformChanges: no sound quote, no statement.

-- st_brainNGlycanHyperglycosylation_cerebralCortexWithSpongiformChanges: no sound quote, no statement.

def st_neurofibrillaryTangleFormation_sleepWakeCycleDisturbance : Statement where
  id := "st_neurofibrillaryTangleFormation_sleepWakeCycleDisturbance"
  text := "neurofibrillary tangle formation raises sleep-wake cycle disturbance"
  claim := .effect s_neurofibrillaryTangleFormation .pos (.phenotype p_sleepWakeCycleDisturbance)
  evidence := [
    { pmid := 31416793, year := 2019, kind := .observational, polarity := .supports, note := "Our findings do not rebuke the bidirectional role of β-amyloid and sleep disturbances in AD but argue that AD-tau driven degeneration of the arousal system should be included in the models explaining sleep-wake disturbances in AD and considered when designing a clinical intervention." },
    { pmid := 34500400, year := 2021, kind := .review, polarity := .supports, note := "It opens the possibility that sleep disruption caused by early tau-driven degeneration have downstream effects that exacerbate the accumulation of Aβ plaques suggesting that even symptomatic treatment of AD-tau-related sleep cycle disturbances could delay AD progression." },
    { pmid := 42694129, year := 2026, kind := .review, polarity := .supports, note := "Early in AD, tauopathy in the hypothalamus leads to loss of wake-promoting orexinergic and histaminergic neuron populations, with orexinergic neuron loss preceding even LC tauopathy. However, sleep-promoting MCH neurons display resilience to tau pathology thereby upsetting the intricate sleep-wake balance1,76,127." }
  ]

-- st_corticalAndEntorhinalNeuronalLoss_sleepWakeCycleDisturbance: no sound quote, no statement.

-- st_basalForebrainCholinergicNeuronDegeneration_sleepWakeCycleDisturbance: no sound quote, no statement.

-- st_corticalStructuralConnectivityDegeneration_temporalCorticalAtrophy: no sound quote, no statement.

def st_corticalAndEntorhinalNeuronalLoss_temporalCorticalAtrophy : Statement where
  id := "st_corticalAndEntorhinalNeuronalLoss_temporalCorticalAtrophy"
  text := "cortical and entorhinal neuronal loss raises temporal cortical atrophy"
  claim := .effect s_corticalAndEntorhinalNeuronalLoss .pos (.phenotype p_temporalCorticalAtrophy)
  evidence := [
    { pmid := 41462623, year := 2025, kind := .review, polarity := .supports, note := "Over time, neuronal death results in observable brain changes such as cortical thinning, ventricular enlargement, and medial temporal lobe atrophy that can be seen on neuroimaging [27]." },
    { pmid := 41213082, year := 2026, kind := .review, polarity := .supports, note := "During this preclinical phase, some patients experience progressive neuronal and axonal loss that usually results in episodic memory impairment and medial temporal lobe atrophy [5]." },
    { pmid := 42871154, year := 2026, kind := .observational, polarity := .supports, note := "Medial temporal gray matter atrophy observed in clinical cohorts is primarily driven by tau-mediated neuronal loss rather than primary Aβ toxicity alone (Jack et al., 2013)." }
  ]

-- st_brainNGlycanHyperglycosylation_temporalCorticalAtrophy: no sound quote, no statement.

def st_glymphaticClearanceFailure_cerebralAmyloidAngiopathy : Statement where
  id := "st_glymphaticClearanceFailure_cerebralAmyloidAngiopathy"
  text := "glymphatic clearance failure raises cerebral amyloid angiopathy"
  claim := .effect s_glymphaticClearanceFailure .pos (.phenotype p_cerebralAmyloidAngiopathy)
  evidence := [
    { pmid := 22482447, year := 2012, kind := .review, polarity := .supports, note := "CAA would be promoted by overproduction of Aβ40 (a major molecular species of cerebrovascular Aβ), a decrease of Aβ degradation, or reduction of Aβ clearance due to impairment of perivascular drainage pathway." },
    { pmid := 31375134, year := 2019, kind := .review, polarity := .supports, note := "The evidence from animal models suggest capillary CAA is derived from neuronal Aβ, which leads to impaired perivascular clearance, peri-capillary Aβ deposits and ultimately CAA [53]." },
    { pmid := 31810839, year := 2020, kind := .mechanistic, polarity := .supports, note := "It has been proposed that the accumulation of Aβ in the walls of cerebral vessels as observed in patients with CAA is due to impaired paravascular drainage of solutes, including Aβ (Arbel-Ornath et al., 2013; Wojtas et al., 2017)." },
    { pmid := 31827267, year := 2020, kind := .review, polarity := .supports, note := "A plausible explanation for ARIA, first proposed on the basis of postmortem studies of people who received the original active immunotherapy AN1792 (refs205), is that solubilization of Aβ overwhelms the capacity for Aβ clearance via the perivascular CSF bulk flow pathways, leading to amyloid deposition in the arterial wall and accelerated development of CAA (Fig. 3)." },
    { pmid := 34456336, year := 2021, kind := .review, polarity := .supports, note := "Failure of perivascular drainage of Aβ and increased Aβ deposition in arterial walls has two detrimental downstream effects: (a) microbleeds due to rupture of Aβ-laden arteries, namely cerebral amyloid angiopathy that has high comorbidity with AD, and (b) AD itself where the failure of elimination of ISF, Aβ, and other soluble metabolites from the brain alters homeostasis and the neuronal micro-environment, and is associated with synaptic decline and cognitive-functional impairment." },
    { pmid := 41087750, year := 2025, kind := .observational, polarity := .supports, note := "CAA, especially, is a common small-vessel disease and leading cause of hemorrhagic stroke and dementia in older individuals, which is characterized by the accumulation of amyloid-β in the vessel wall, possibly because of impaired CSF-mediated amyloid-β clearance15,18." },
    { pmid := 43084985, year := 2026, kind := .review, polarity := .supports, note := "Both animal models of CAA and patients with CAA show decreases in vascular reactivity to visual and CO2 stimuli.88, 89, 90, 91, 92, 93 Such impairments, whether dependent on stimulus-evoked NVC or CO2 responsiveness, indicate cerebrovascular dysfunction and may further promote amyloid-β (Aβ) deposition (discussed below). This occurs through impaired glymphatic and perivascular clearance pathways, leading to a feed-forward cycle of worsening vascular amyloid accumulation." }
  ]

-- st_neurofibrillaryTangleFormation_abnormalSocialBehavior: no sound quote, no statement.

def st_corticalAndEntorhinalNeuronalLoss_abnormalSocialBehavior : Statement where
  id := "st_corticalAndEntorhinalNeuronalLoss_abnormalSocialBehavior"
  text := "cortical and entorhinal neuronal loss raises abnormal social behavior"
  claim := .effect s_corticalAndEntorhinalNeuronalLoss .pos (.phenotype p_abnormalSocialBehavior)
  evidence := [
    { pmid := 21840892, year := 2011, kind := .observational, polarity := .supports, note := "Behavioural variant frontotemporal dementia is a neurodegenerative disorder with dysfunction and atrophy of the frontal lobes leading to changes in personality, behaviour, empathy, social conduct and insight, with relative preservation of language and memory." },
    { pmid := 24917807, year := 2014, kind := .review, polarity := .supports, note := "They exert inhibitory control on behavior, and damage in the frontal lobes often results in behavioral disinhibition, socially inappropriate behavior, and neglect of hygiene and physical appearance (Teffer and Semendeferi, 2012)." },
    { pmid := 28646671, year := 2017, kind := .observational, polarity := .supports, note := "One possibility is that the atrophy to the frontal lobes in FTLD (Miller et al., 1991, Miller et al., 1997, Neary et al., 1993, Neary et al., 1998), is largely responsible for inappropriate social behaviour, as the posterior orbitofrontal cortex is regularly affected in SD as well (Liu et al., 2004, Mummery et al., 2000, Rosen et al., 2002)." },
    { pmid := 37149645, year := 2023, kind := .mechanistic, polarity := .supports, note := "Frontotemporal dementia (FTD) is a heterogeneous group of early onset and progressive neurodegenerative disorders, characterized by degeneration in the frontal and temporal lobes, which causes deterioration in cognition, personality, social behavior and language." },
    { pmid := 39846564, year := 2025, kind := .review, polarity := .supports, note := "Behavioral variant FTD is especially associated with socially inappropriate and impulsive behaviors due to frontal lobe degeneration." },
    { pmid := 40244285, year := 2025, kind := .review, polarity := .supports, note := "In contrast, FTD is marked by selective degeneration of the frontal and/or temporal lobes, typically resulting in profound changes in personality and social behavior, speech disorders, and psychiatric symptoms." }
  ]

-- st_basalForebrainCholinergicNeuronDegeneration_abnormalSocialBehavior: no sound quote, no statement.

def st_synapticDysfunction_parietalHypometabolismInFDGPET : Statement where
  id := "st_synapticDysfunction_parietalHypometabolismInFDGPET"
  text := "synaptic dysfunction raises parietal hypometabolism in fdg pet"
  claim := .effect s_synapticDysfunction .pos (.phenotype p_parietalHypometabolismInFDGPET)
  evidence := [
    { pmid := 35849149, year := 2022, kind := .observational, polarity := .supports, note := "In symptomatic stages of AD, [18F]FDG uptake is typically reduced in temporo-parietal brain regions, probably reflecting, at least in part, synaptic dysfunction and neuronal loss [26, 27]." },
    { pmid := 39073196, year := 2024, kind := .observational, polarity := .supports, note := "55 Similarly, glucose metabolism decline, reflecting synaptic dysfunction and loss, correlated with MMSE scores and was marked by hypometabolism in the precuneus, posterior cingulate, inferior parietal lobule, and medial and inferior temporal gyrus." },
    { pmid := 40114266, year := 2025, kind := .review, polarity := .supports, note := "This glucose hypometabolism corresponds to impaired synaptic functioning across temporoparietal and frontal brain regions and is associated with symptom severity in patients [17, 20, 74]." }
  ]

-- st_neurofibrillaryTangleFormation_anomicAphasia: no sound quote, no statement.

def st_glymphaticClearanceFailure_senilePlaques : Statement where
  id := "st_glymphaticClearanceFailure_senilePlaques"
  text := "glymphatic clearance failure raises senile plaques"
  claim := .effect s_glymphaticClearanceFailure .pos (.phenotype p_senilePlaques)
  evidence := [
    { pmid := 23434588, year := 2013, kind := .mechanistic, polarity := .supports, note := "Because soluble amyloid β clearance depends on glymphatic pathway function, we proposed that failure of this clearance system contributes to amyloid plaque deposition and Alzheimer's disease progression." },
    { pmid := 33008458, year := 2020, kind := .mechanistic, polarity := .refutes, note := "AQP4 deletion in APP/PS1 mice significantly exaggerated glymphatic clearance dysfunction, and intraneuronal accumulation of Aβ and apoE, although it did not lead to Aβ plaque deposition." },
    { pmid := 42683218, year := 2026, kind := .review, polarity := .supports, note := "As a result, failure of glymphatic clearance promotes retention of soluble Aβ within the interstitial compartment as plaques, and in the perivascular glia limitans as double barreling and dysphoric angiopathy-type of accumulations, whereas impaired IPAD favors deposition of Aβ within vascular basement membranes as CAA (Figure 1) (Tarasoff-Conway et al., 2015)." }
  ]

def st_autophagyLysosomalDysfunction_senilePlaques : Statement where
  id := "st_autophagyLysosomalDysfunction_senilePlaques"
  text := "autophagy-lysosomal dysfunction raises senile plaques"
  claim := .effect s_autophagyLysosomalDysfunction .pos (.phenotype p_senilePlaques)
  evidence := [
    { pmid := 36618946, year := 2022, kind := .review, polarity := .supports, note := "Other target mechanisms such as autophagosome maturation, and autophagy-lysosomal pathway, may initiate a faulty autophagy process resulting in senile plaques due to defective lysosomal acidification and alteration in lysosomal pH." },
    { pmid := 36681681, year := 2023, kind := .mechanistic, polarity := .supports, note := "Therefore, dysfunction of autophagy may be an essential pathological mechanism leading to the accumulation of intracellular Aβ peptides, further causing neuronal damage and the formation of senile plaques (SPs) deposited in the AD brain." },
    { pmid := 39030577, year := 2024, kind := .mechanistic, polarity := .supports, note := "Using a mouse model of AD, Lee and colleagues suggested that faulty autolysosome acidification induces the autophagic accumulation of Aβ in neurons and the formation of senile plaques in brain tissues [98]." },
    { pmid := 39259382, year := 2024, kind := .review, polarity := .supports, note := "In AD, an imbalance between heightened autophagy induction and diminished lysosomal function in highly vulnerable pyramidal neuron populations yields an intracellular lysosomal build-up of undegraded substrates, including APP-βCTF, an inhibitor of lysosomal acidification, and membrane-damaging Aβ peptide. In the most compromised of these neurons, β-amyloid accumulates intraneuronally in plaque-like aggregates that become extracellular senile plaques when these neurons die, reflecting an 'inside-out' origin of amyloid plaques seen in human AD brain and in mouse models of AD pathology." },
    { pmid := 42745943, year := 2026, kind := .review, polarity := .refutes, note := "Interestingly, autophagy deficits caused by excitatory neuron-specific deletion of Atg7 in the APP mouse forebrain led to reductions in extracellular amyloid secretion and plaque burden [86]." }
  ]

def st_synapticDysfunction_cognitiveImpairment : Statement where
  id := "st_synapticDysfunction_cognitiveImpairment"
  text := "synaptic dysfunction raises cognitive impairment"
  claim := .effect s_synapticDysfunction .pos (.phenotype p_cognitiveImpairment)
  evidence := [
    { pmid := 27018940, year := 2016, kind := .observational, polarity := .supports, note := "Cognitive deficits attributed to synaptic dysfunction occur in the absence of, or even before, neuronal loss in AD55" },
    { pmid := 28059794, year := 2017, kind := .review, polarity := .supports, note := "Increased production of reactive oxygen species (ROS) associated with age- and disease-dependent loss of mitochondrial function, altered metal homeostasis, and reduced antioxidant defense directly affect synaptic activity and neurotransmission in neurons leading to cognitive dysfunction." },
    { pmid := 30664773, year := 2019, kind := .review, polarity := .supports, note := "Indeed, abnormal astrocytic signaling can cause or contribute to synaptic and network imbalances, leading to cognitive impairment." },
    { pmid := 40634107, year := 2025, kind := .mechanistic, polarity := .supports, note := "This delayed maturation of functional synapses likely contributes to the cognitive deficits observed in Pla2g4e−/− mice." },
    { pmid := 41893050, year := 2026, kind := .review, polarity := .supports, note := "Although Aβ and tau pathology define AD, cognitive impairment is increasingly recognized to arise from synaptic and network dysfunction rather than neuronal loss alone." },
    { pmid := 42061654, year := 2026, kind := .review, polarity := .supports, note := "These ApoE4-driven mechanisms impair presynaptic vesicle trafficking, destabilize postsynaptic receptor and scaffolding networks (including PSD-95, SynGAP, and Shank3), and accelerate complement- and microglia-mediated synaptic pruning. Collectively, these processes converge to destabilize neuronal circuits and drive early cognitive decline." },
    { pmid := 43161682, year := 2026, kind := .review, polarity := .supports, note := "Alzheimer's disease (AD) is increasingly viewed as a synaptopathy, with early and progressive synaptic dysfunction driving cognitive decline." }
  ]

-- st_corticalStructuralConnectivityDegeneration_cognitiveImpairment: no sound quote, no statement.

def st_mitochondrialQualityControlFailure_cognitiveImpairment : Statement where
  id := "st_mitochondrialQualityControlFailure_cognitiveImpairment"
  text := "autophagy of mitochondrion lowers cognitive impairment"
  claim := .effect s_mitochondrialQualityControlFailure .neg (.phenotype p_cognitiveImpairment)
  evidence := [
    { pmid := 28190529, year := 2017, kind := .review, polarity := .supports, note := "Results in animal and cellular models of AD and in patients with sporadic late-onset AD suggest that impaired mitophagy contributes to synaptic dysfunction and cognitive deficits by triggering Aβ and Tau accumulation through increases in oxidative damage and cellular energy deficits; these, in turn, impair mitophagy." },
    { pmid := 36614219, year := 2023, kind := .review, polarity := .supports, note := "Together with the downregulation of mitophagy, these alterations lead to the accumulation of dysfunctional mitochondria, that are unable to supply the energy neuronal demands, produce excessive ROS and Ca2+ levels, induce synaptic dysfunction and promotes Aβ and tau accumulation. These alterations will in turn contribute to AD progression and cognitive decline [2]." },
    { pmid := 42418295, year := 2026, kind := .review, polarity := .supports, note := "Pathological Tau inhibits the PINK1/Parkin pathway, reducing the clearance of damaged mitochondria and leading to elevated mitochondrial ROS levels, which further promotes neuronal apoptosis and cognitive decline (Song et al. 2021; Mary et al. 2023)." }
  ]

def st_basalForebrainCholinergicNeuronDegeneration_cognitiveImpairment : Statement where
  id := "st_basalForebrainCholinergicNeuronDegeneration_cognitiveImpairment"
  text := "synaptic transmission, cholinergic lowers cognitive impairment"
  claim := .effect s_basalForebrainCholinergicNeuronDegeneration .neg (.phenotype p_cognitiveImpairment)
  evidence := [
    { pmid := 35335180, year := 2022, kind := .review, polarity := .supports, note := "Neuronal dysfunction in the denervated cortical region mediates degeneration of the basal forebrain cholinergic nucleus, leading to cognitive decline [75]." },
    { pmid := 41096819, year := 2025, kind := .mechanistic, polarity := .refutes, note := "Conversely, no such cerebellar damage and, more importantly, no obvious cognitive impairment is detectable when the 192 IgG-saporin is infused directly into the basal forebrain nuclei [28,29,30,31,32] or given intraventricularly to developing animals [33,34,35], in spite of comparable cholinergic neuronal and terminal fiber loss." }
  ]

-- st_corticalAndEntorhinalNeuronalLoss_cognitiveImpairment: no sound quote, no statement.

def st_interneuronDysfunctionAndNetworkHypersynchrony_cognitiveImpairment : Statement where
  id := "st_interneuronDysfunctionAndNetworkHypersynchrony_cognitiveImpairment"
  text := "interneuron dysfunction and network hypersynchrony raises cognitive impairment"
  claim := .effect s_interneuronDysfunctionAndNetworkHypersynchrony .pos (.phenotype p_cognitiveImpairment)
  evidence := [
    { pmid := 19204149, year := 2009, kind := .review, polarity := .supports, note := "Therefore, nonconvulsive epileptiform activity could underlie at least some of the cognitive impairments observed in AD." },
    { pmid := 22541439, year := 2012, kind := .mechanistic, polarity := .supports, note := "These results are consistent with other data indicating that aberrant network activity contributes to cognitive deficits in hAPP mice (Palop et al., 2007; Roberson et al., 2011; Roberson et al., 2007)." },
    { pmid := 27829687, year := 2016, kind := .review, polarity := .supports, note := "Although the precise causes and pathophysiological consequences of these network alterations remain to be defined, interneuron dysfunction and network abnormalities have emerged as potential mechanisms of cognitive dysfunction in AD and related disorders." },
    { pmid := 38791587, year := 2024, kind := .review, polarity := .supports, note := "This review focuses on the role of dysfunctional PV+ inhibitory interneurons in the generation of epileptic seizures and cognitive impairment and their potential as targets in the design of future therapeutic strategies to treat these disorders." },
    { pmid := 38926897, year := 2024, kind := .review, polarity := .supports, note := "Verret et al. (2012) identified that both AD patients and hAPPJ20 transgenic mice show PV-IN and inhibitory synaptic dysfunctions, which result in aberrant gamma oscillatory activity and cognitive alterations [67]." },
    { pmid := 42619312, year := 2026, kind := .review, polarity := .supports, note := "Disrupted PV interneuron activity has been causally linked to cognitive impairment in AD models, where Aβ accumulation further diminishes both cell numbers and functional activity of PV neurons, leading to aberrant synaptic signaling and dysfunctional network oscillations." },
    { pmid := 42801635, year := 2026, kind := .mechanistic, polarity := .supports, note := "Beta-amyloid peptide (Aβ)-induced suppression of hippocampal GABAergic interneuron activity drives hyperexcitability, amyloid pathology, and cognitive impairment in Alzheimer's disease (AD), suggesting that enhancing hippocampal inhibition may be protective." }
  ]

def st_brainNGlycanHyperglycosylation_cognitiveImpairment : Statement where
  id := "st_brainNGlycanHyperglycosylation_cognitiveImpairment"
  text := "brain n-glycan hyperglycosylation raises cognitive impairment"
  claim := .effect s_brainNGlycanHyperglycosylation .pos (.phenotype p_cognitiveImpairment)
  evidence := [
    { pmid := 42265388, year := 2026, kind := .mechanistic, polarity := .supports, note := "Our findings suggest that hyperglycosylation and the deleterious effects of glucosamine are not generalizable across all individuals but are uniquely positioned to exacerbate metabolic vulnerability and cognitive decline in the context of neurodegeneration." }
  ]

def st_cognitiveImpairment_impairmentOfActivitiesOfDailyLiving : Statement where
  id := "st_cognitiveImpairment_impairmentOfActivitiesOfDailyLiving"
  text := "cognitive impairment raises impairment of activities of daily living"
  claim := .effect p_cognitiveImpairment .pos (.phenotype p_impairmentOfActivitiesOfDailyLiving)
  evidence := [
    { pmid := 42978812, year := 2026, kind := .review, polarity := .supports, note := "Stages 4–6 of the revised AD clinical staging framework reflects progression to the stage of dementia in which cognitive decline engenders deficits in activities of daily living, with mild (Stage 4), moderate (Stage 5), and severe (Stage 6) levels of functional impairment." },
    { pmid := 43068455, year := 2026, kind := .observational, polarity := .supports, note := "IADL require more complex neuropsychological processing capacity than more basic functional measures of daily activities (ADLs) and therefore may be the first to decline due to age-related cognitive decline." },
    { pmid := 43176009, year := 2026, kind := .review, polarity := .supports, note := "AD is characterized by a progressive decline in episodic memory that gradually extends to other cognitive domains and increasingly interferes with activities of daily living." },
    { pmid := 43202038, year := 2026, kind := .review, polarity := .supports, note := "Furthermore, cognitive and behavioral impairments significantly compromise patients’ ADL and frequently induce neuropsychiatric symptoms such as depression and anxiety." }
  ]

def st_sleepWakeCycleDisturbance_agitation : Statement where
  id := "st_sleepWakeCycleDisturbance_agitation"
  text := "sleep-wake cycle disturbance raises agitation"
  claim := .effect p_sleepWakeCycleDisturbance .pos (.phenotype p_agitation)
  evidence := [
    { pmid := 39571101, year := 2024, kind := .review, polarity := .supports, note := "Disruptions in the body’s internal clock can affect sleep-wake cycles and lead to increased confusion and agitation." },
    { pmid := 41096196, year := 2025, kind := .review, polarity := .supports, note := "Disrupted sleep may directly aggravate neuropsychiatric symptoms, like depression, anxiety, agitation, and hallucinations, and conversely, such symptoms can make sleeping more difficult." }
  ]

def st_dementia_dysphagia : Statement where
  id := "st_dementia_dysphagia"
  text := "dementia raises dysphagia"
  claim := .effect p_dementia .pos (.phenotype p_dysphagia)
  evidence := [
    { pmid := 32213845, year := 2020, kind := .observational, polarity := .supports, note := "Dementia impacts on the nutritional status of the patient, producing several complications, such as weight loss that can lead to anorexia, feeding apraxia, and dysphagia [7]." },
    { pmid := 39882370, year := 2024, kind := .observational, polarity := .supports, note := "This difficulty in swallowing is not only attributable to the dementia itself but also to anorexia and various other associated pathophysiological and behavioral problems (24–26)." },
    { pmid := 41779180, year := 2026, kind := .observational, polarity := .supports, note := "It was recognised that the inclusion of some comorbidities which are known causes of dysphagia, such as PD, dementia and delirium, may introduce confounding." },
    { pmid := 42600202, year := 2026, kind := .observational, polarity := .supports, note := "Advanced dementia causes dysphagia, while tube insertion also precipitates delirium and may accelerate cognitive decline [55]." }
  ]

def st_memoryLoss_languageImpairment : Statement where
  id := "st_memoryLoss_languageImpairment"
  text := "memory impairment raises language impairment"
  claim := .effect p_memoryLoss .pos (.phenotype p_languageImpairment)
  evidence := [
    { pmid := 22298328, year := 2012, kind := .review, polarity := .supports, note := "This review focuses on language dysfunction in Alzheimer's disease and the contribution of semantic memory impairment." },
    { pmid := 26595641, year := 2015, kind := .review, polarity := .supports, note := "Semantic loss causes anomia for people, places, and objects; word-finding difficulties; and impaired word comprehension." },
    { pmid := 35522006, year := 2022, kind := .observational, polarity := .supports, note := "Background Picture-naming tests (PNTs) evaluate linguistic impairment in dementia due to semantic memory impairment, impaired lexical retrieval or perceptual deficits." },
    { pmid := 42799385, year := 2026, kind := .review, polarity := .supports, note := "Difficulties in repetition may be intensified by phonological short-term memory deficits, with greater impairments for longer sentences (Gil-Navarro et al., 2013)." }
  ]

def st_memoryLoss_anomicAphasia : Statement where
  id := "st_memoryLoss_anomicAphasia"
  text := "memory impairment raises anomic aphasia"
  claim := .effect p_memoryLoss .pos (.phenotype p_anomicAphasia)
  evidence := [
    { pmid := 26595641, year := 2015, kind := .review, polarity := .supports, note := "Semantic loss causes anomia for people, places, and objects; word-finding difficulties; and impaired word comprehension." },
    { pmid := 42270143, year := 2026, kind := .observational, polarity := .supports, note := "Semantic memory is affected early on in Alzheimer's disease (AD), leading to language difficulties such as anomia." },
    { pmid := 42968820, year := 2026, kind := .review, polarity := .supports, note := "Clinically, lvPPA is characterized by impaired single-word retrieval and impaired sentence repetition due to phonological working memory decay, with relative sparing of single-word comprehension and motor grammar." },
    { pmid := 43011190, year := 2026, kind := .observational, polarity := .supports, note := "The underlying basis for language breakdown in AD is disruption of the semantic memory system. Degradation of semantic representations directly compromises conceptual access, naming, and word-meaning processes.56 This accounts for the anomia and verbal fluency deficits that are neuropathologically linked to early temporoparietal involvement.7" }
  ]

def st_agitation_agitationAndAggression : Statement where
  id := "st_agitation_agitationAndAggression"
  text := "agitation raises aggressive behavior"
  claim := .effect p_agitation .pos (.phenotype p_agitationAndAggression)
  evidence := [
    { pmid := 40244274, year := 2025, kind := .review, polarity := .supports, note := "Using the same context, agitation is then defined as verbal non-aggression and agitation, which, by itself, can escalate into aggressive behaviors [31]." },
    { pmid := 40265437, year := 2025, kind := .review, polarity := .supports, note := "Psychomotor agitation is a syndrome characterized by abnormal psychic and motor activation, with a concrete possibility of escalation to aggression or violence." },
    { pmid := 40801444, year := 2025, kind := .review, polarity := .supports, note := "There is evidence for a sequence of agitated behavior progressing to verbal and physical aggression (Crowner et al., 2005; Hankin et al., 2011; Powell et al., 1994)." },
    { pmid := 41281504, year := 2025, kind := .review, polarity := .supports, note := "Additionally, a change in caregivers can also trigger agitation, sometimes resulting in aggressive behavior." }
  ]

def st_sleepWakeCycleDisturbance_hallucinations : Statement where
  id := "st_sleepWakeCycleDisturbance_hallucinations"
  text := "sleep-wake cycle disturbance raises hallucinations"
  claim := .effect p_sleepWakeCycleDisturbance .pos (.phenotype p_hallucinations)
  evidence := [
    { pmid := 41096196, year := 2025, kind := .review, polarity := .supports, note := "Disrupted sleep may directly aggravate neuropsychiatric symptoms, like depression, anxiety, agitation, and hallucinations, and conversely, such symptoms can make sleeping more difficult." },
    { pmid := 41322726, year := 2025, kind := .observational, polarity := .supports, note := "Psychotic features from sleep loss, such as auditory hallucinations, paranoia, and anxiety, are typically transient, resolving with restoration of normal sleep cycles, distinguishing them from primary psychiatric disorders [3]." },
    { pmid := 42496485, year := 2026, kind := .observational, polarity := .supports, note := "Chronic lack of sleep over extended periods can also produce a range of altered perceptual experiences, which include hallucinations [32,33]." },
    { pmid := 42496485, year := 2026, kind := .observational, polarity := .refutes, note := "In contrast, no significant association was identified between hallucination frequency and sleep disruption or insomnia." }
  ]

def st_cognitiveImpairment_dysphagia : Statement where
  id := "st_cognitiveImpairment_dysphagia"
  text := "cognitive impairment raises dysphagia"
  claim := .effect p_cognitiveImpairment .pos (.phenotype p_dysphagia)
  evidence := [
    { pmid := 40560259, year := 2026, kind := .observational, polarity := .supports, note := "A very recent study has shown that cognitive impairment has a causal effect on dysphagia from a genetic perspective and it has been pointed out that individuals with a history of cognitive impairment require special clinical attention to prevent the development of dysphagia [24]." },
    { pmid := 42007347, year := 2026, kind := .review, polarity := .supports, note := "Declines in cognitive function can lead to progressive deterioration of motor abilities and muscle function, thereby increasing the likelihood of swallowing difficulties." },
    { pmid := 42135376, year := 2026, kind := .observational, polarity := .refutes, note := "These anatomically shared substrates suggest that both dysphagia and cognitive deficits may arise concomitantly from a common lesion rather than through a primary cognitive mechanism that causes swallowing dysfunction." }
  ]

def st_complementMediatedMicroglialSynapseElimination_cognitiveImpairment : Statement where
  id := "st_complementMediatedMicroglialSynapseElimination_cognitiveImpairment"
  text := "complement-mediated microglial synapse elimination raises cognitive impairment"
  claim := .effect s_complementMediatedMicroglialSynapseElimination .pos (.phenotype p_cognitiveImpairment)
  evidence := [
    { pmid := 40675947, year := 2025, kind := .observational, polarity := .supports, note := "C1q-mediated synaptic pruning by microglia leads to synaptic loss and exacerbates cognitive dysfunction [57]." },
    { pmid := 41254914, year := 2025, kind := .review, polarity := .supports, note := "56 , 57 However, when it is overactivated by neuroinflammation, complement indiscriminately tags synapses for elimination, leading to excessive synaptic loss that disrupts connectivity and contributes to cognitive decline and neurodegeneration." },
    { pmid := 40873277, year := 2026, kind := .review, polarity := .supports, note := "Complement-dependent synaptic pruning represents a critical mechanism underlying the excessive elimination of synapses and cognitive impairments in AD [48]." },
    { pmid := 41715138, year := 2026, kind := .mechanistic, polarity := .supports, note := "By assessing the neuroinflammatory response, microglial phagocytic function, and the expression changes of pre- and postsynaptic markers, we confirmed that C3 activation of microglia led to abnormal phagocytosis of excitatory synapses, resulting in synaptic loss and cognitive dysfunction." },
    { pmid := 41757354, year := 2026, kind := .review, polarity := .supports, note := "The prolonged reactive state often exacerbates the pathology of AD, 83 manifesting as abnormally pruned synapses by activating the complement cascade, which results in inappropriate synaptic loss and cognitive impairment.87,102" },
    { pmid := 42737563, year := 2026, kind := .review, polarity := .supports, note := "This complement-mediated synaptic pruning contributes to early cognitive deficits and may represent one of the earliest immune-driven changes in AD pathology." }
  ]

end BioLean.Diseases.Alzheimers
