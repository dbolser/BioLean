import BioLean
import BioLean.Lib.Diseases.HuntingtonDisease.SymptomEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/huntington_disease/symptoms/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.HuntingtonDisease

def st_httCAGRepeatExpansion_cerebellarAtrophy : Statement where
  id := "st_httCAGRepeatExpansion_cerebellarAtrophy"
  text := "htt cag repeat expansion raises cerebellar atrophy"
  claim := .effect s_httCAGRepeatExpansion .pos (.phenotype p_cerebellarAtrophy)
  evidence := [
    { pmid := 23195593, year := 2013, kind := .mechanistic, polarity := .supports, note := "Stereological analysis revealed an overall reduction in the PC population in HdhQ200/Q200 mice by nearly 40%, and loose patch electrophysiology of remaining PCs indicated a reduction in firing rate in HD mice compared to control littermates." },
    { pmid := 30971481, year := 2019, kind := .mechanistic, polarity := .refutes, note := "In the zQ175 model, striatum was drastically smaller in HD mice, yet cerebellum was also significantly larger. Finally, for HdhQ250 mice, cerebellum was again enlarged since the age of 6 months in addition to a striatal volume decrease." },
    { pmid := 32033588, year := 2020, kind := .mechanistic, polarity := .supports, note := "Furthermore, models which have a severe clasping phenotype such as R6/2 and Hdh100 HD mice also demonstrate a loss of Purkinje cells at late timepoints [139, 140]." },
    { pmid := 32317916, year := 2020, kind := .mechanistic, polarity := .supports, note := "The studies on R6/2 transgenic murine model of HD have revealed a reduction in the expression levels of the calcium-binding proteins and cerebellar Purkinje cells (PCs) markers parvalbumin and calbindin that mostly occurred in the cerebellar PCs layer, PC loss was observed as well, and the decrease in the PC firing rate was detected in presymptomatic R6/2 mice (Dougherty et al., 2012)." },
    { pmid := 39457479, year := 2024, kind := .observational, polarity := .supports, note := "Results: The analysis of brain volumes according to CAG repeat expansion shows that individuals with ≥40 repeats evidence significant increases in cerebrospinal fluid (CSF) volume and subcortical structures such as the amygdalae and left caudate nucleus, along with marked reductions in cerebral white matter, the cerebellum, brainstem, and left pallidum." },
    { pmid := 39457479, year := 2024, kind := .observational, polarity := .refutes, note := "The results presented in Table 6 indicate that CAG triplet expansion does not reveal a statistically significant impact on the volumes of infratentorial structures, including cerebellar white and gray matter and the brainstem, in individuals at risk for developing Huntington’s disease." },
    { pmid := 40607262, year := 2025, kind := .mechanistic, polarity := .supports, note := "Cerebral cortex, sleep and circadian (SCN) circuits, cerebellum, hypothalamus, and hippocampus further show prominent changes and degeneration in presence of mutant HTT protein [4,5]." },
    { pmid := 41049089, year := 2025, kind := .mechanistic, polarity := .refutes, note := "To adjust for this global volume reduction, we additionally normalized regional volumes to cerebellar volume, a structure that is relatively spared in both YAC128 mice at this age93 and in persons with HD.96 This approach revealed robust reductions in the striatum (q = 0.001), fimbria (q = 0.002), globus pallidus (q = 0.002), thalamus (q = 0.007), internal capsule (q = 0.008), hippocampus (q = 0.008), and cortex (q = 0.007), as well as the amygdala (q = 0.022), anterior commissure (q = 0.037), and ventricles (q = 0.007) in YAC128 mice (Figure 2F)." },
    { pmid := 42091595, year := 2026, kind := .mechanistic, polarity := .refutes, note := "CAG expansions are prominent in medium spiny neurons of the striatum (STR) and in cholinergic interneurons and cerebellar Purkinje cells (PC), but only striatal projection neurons are lost61." },
    { pmid := 42865012, year := 2026, kind := .observational, polarity := .refutes, note := "In a neuropathologically examined father‐son pair, the adult‐onset father (54 repeats) had striatal degeneration with an uninvolved cerebellum, whereas the juvenile‐onset son (169 repeats) showed Vonsattel Grade 3 striatal atrophy together with marked cerebellar cortical atrophy, Purkinje‐cell loss, and huntingtin‐positive cerebellar inclusions [7]." }
  ]

-- st_transcriptionalDysregulation_behaviouralDisturbanceMimickingNeurodevelopmentalDisorder: no sound quote, no statement.

-- st_mediumSpinyNeuronDegeneration_dementia: no sound quote, no statement.

def st_mutantHuntingtinProteinAggregation_dementia : Statement where
  id := "st_mutantHuntingtinProteinAggregation_dementia"
  text := "mutant huntingtin protein aggregation raises dementia"
  claim := .effect s_mutantHuntingtinProteinAggregation .pos (.phenotype p_dementia)
  evidence := [
    { pmid := 40537007, year := 2026, kind := .review, polarity := .supports, note := "This mutation leads to the aggregation of misfolded mutant huntingtin protein in the striatum and cortex, causing a range of symptoms, including dystonia, involuntary movements, dementia, cognitive impairment, personality changes, and behavioral issues." }
  ]

-- st_mediumSpinyNeuronDegeneration_personalityChanges: no sound quote, no statement.

def st_mutantHuntingtinProteinAggregation_personalityChanges : Statement where
  id := "st_mutantHuntingtinProteinAggregation_personalityChanges"
  text := "mutant huntingtin protein aggregation raises personality changes"
  claim := .effect s_mutantHuntingtinProteinAggregation .pos (.phenotype p_personalityChanges)
  evidence := [
    { pmid := 40537007, year := 2026, kind := .review, polarity := .supports, note := "This mutation leads to the aggregation of misfolded mutant huntingtin protein in the striatum and cortex, causing a range of symptoms, including dystonia, involuntary movements, dementia, cognitive impairment, personality changes, and behavioral issues." }
  ]

def st_cerebellarAtrophy_ataxia : Statement where
  id := "st_cerebellarAtrophy_ataxia"
  text := "cerebellar atrophy raises ataxia"
  claim := .effect p_cerebellarAtrophy .pos (.phenotype p_ataxia)
  evidence := [
    { pmid := 22925167, year := 2013, kind := .observational, polarity := .supports, note := "Degeneration of the cerebellum might contribute significantly to poorly understood symptoms occurring in HD such as impaired rapid alternating movements and fine motor skills, dysarthria, ataxia and postural instability, gait and stance imbalance, broad-based gait and stance, while the morphological alterations (ie ballooned neurons, torpedo-like axonal inclusions) observed in the majority of surviving nerve cells may represent a gateway to the unknown mechanisms of the pathological process of HD." },
    { pmid := 32317916, year := 2020, kind := .mechanistic, polarity := .supports, note := "Recent studies of HD patients revealed that the degeneration of cerebellum is also observed independently from the striatal atrophy during early HD stage and may contribute to the motor impairment and ataxia observed in HD." },
    { pmid := 33343504, year := 2020, kind := .observational, polarity := .supports, note := "Clinically, several symptoms of HD could be attributed to cerebellar damage, comprising dysarthria, ataxia, gait disturbances and abnormal oculomotor function." },
    { pmid := 37599593, year := 2023, kind := .review, polarity := .supports, note := "For example, all six polyQ SCAs involve ataxia as a consequence of cerebellar degeneration, while chorea is observed in HD, resulting from basal ganglia function decline (2, 6, 7)." }
  ]

def st_mediumSpinyNeuronDegeneration_rigidity : Statement where
  id := "st_mediumSpinyNeuronDegeneration_rigidity"
  text := "medium spiny neuron degeneration raises rigidity"
  claim := .effect s_mediumSpinyNeuronDegeneration .pos (.phenotype p_rigidity)
  evidence := [
    { pmid := 1972318, year := 1990, kind := .observational, polarity := .supports, note := "These results are consistent with the hypothesis that chorea results from preferential loss of striatal neurons projecting to the lateral globus pallidus and that rigid-akinetic HD is a consequence of the additional loss of striatal neurons projecting to the medial segment of the pallidum." },
    { pmid := 33642998, year := 2021, kind := .review, polarity := .supports, note := "Nevertheless, in the latest stages, GPi-targeting MSNs of the direct pathway undergo marked decline, resulting in akinetic movements and rigidity (Deng et al., 2004; Lanciego et al., 2012)." },
    { pmid := 35095429, year := 2021, kind := .review, polarity := .supports, note := "At late stages of the disease, MSNs of the direct pathway which primarily express the D1 dopamine receptor (D1-MSNs) also degenerate leading to rigidity and hypokinesia (Thompson et al., 1988)." },
    { pmid := 35651462, year := 2022, kind := .review, polarity := .supports, note := "As Huntington’s disease progresses to Grade Four, there is a near-complete loss of all the direct and indirect medium-sized densely spiny neurons in the striatum which causes a complete loss of voluntary movement control, rigidity, dysarthria, and dysphagia [11]." },
    { pmid := 39500579, year := 2024, kind := .mechanistic, polarity := .supports, note := "At late stages of the disease, MSNs of the direct pathway which primarily express the D1 dopamine receptor (D1 MSNs) also degenerate, which ultimately leads to rigidity and a hypokinetic state (Thompson et al., 1988)." },
    { pmid := 40123457, year := 2025, kind := .review, polarity := .supports, note := "The dysfunction and death of striatal neurons serve as the primary causes of the motor disorders associated with HD, including dystonia, chorea, bradykinesia, loss of postural reflexes, and rigidity." },
    { pmid := 42644714, year := 2026, kind := .mechanistic, polarity := .supports, note := "However, D1R‐MSNs decline follows the initial D2R MSNs degeneration, impacting the GPi within the direct pathway and resulting in akinetic movements and rigidity that replaces the initial chorea [1, 13]." }
  ]

-- st_mediumSpinyNeuronDegeneration_gaitAtaxia: no sound quote, no statement.

def st_cerebellarAtrophy_gaitAtaxia : Statement where
  id := "st_cerebellarAtrophy_gaitAtaxia"
  text := "cerebellar atrophy raises gait ataxia"
  claim := .effect p_cerebellarAtrophy .pos (.phenotype p_gaitAtaxia)
  evidence := [
    { pmid := 25009490, year := 2014, kind := .review, polarity := .supports, note := "It follows that cerebellar gait ataxia due to cerebellar atrophy might be the result of erroneous cerebellar predictions." },
    { pmid := 34385803, year := 2021, kind := .observational, polarity := .supports, note := "We are reporting an unusual presentation of breast cancer patients, i.e., gait ataxia with dysarthria due to paraneoplastic cerebellar atrophy, without any symptoms of Parkinsonism, cognitive and behavioral changes, and sensorineural deficits." },
    { pmid := 41035751, year := 2025, kind := .observational, polarity := .supports, note := "Cerebellar atrophy, observed in CS patients, often results in gait ataxia and balance issues, contributing to the tremors and motor dysfunction seen clinically." },
    { pmid := 41094832, year := 2025, kind := .observational, polarity := .supports, note := "Spinocerebellar ataxia type 2 (SCA2) is a neurodegenerative disorder marked by progressive brainstem and cerebellar atrophy, leading to gait ataxia." },
    { pmid := 41660408, year := 2026, kind := .observational, polarity := .supports, note := "In the disease (i.e., ET), as demonstrated here, upper limb action tremor severity is correlated with gait ataxia because presumably both are due to cerebellar degeneration." },
    { pmid := 42033631, year := 2026, kind := .observational, polarity := .supports, note := "The hereditary cerebellar ataxias (SCAs) are a clinically and genetically heterogeneous group of neurological disorders characterized by progressive gait ataxia, limb incoordination, and dysarthria due to degeneration of the cerebellum and its connections [1, 2]." }
  ]

-- st_mediumSpinyNeuronDegeneration_broadBasedGait: no sound quote, no statement.

-- st_chorea_broadBasedGait: no sound quote, no statement.

def st_cerebellarAtrophy_broadBasedGait : Statement where
  id := "st_cerebellarAtrophy_broadBasedGait"
  text := "cerebellar atrophy raises broad-based gait"
  claim := .effect p_cerebellarAtrophy .pos (.phenotype p_broadBasedGait)
  evidence := [
    { pmid := 22925167, year := 2013, kind := .observational, polarity := .supports, note := "Degeneration of the cerebellum might contribute significantly to poorly understood symptoms occurring in HD such as impaired rapid alternating movements and fine motor skills, dysarthria, ataxia and postural instability, gait and stance imbalance, broad-based gait and stance, while the morphological alterations (ie ballooned neurons, torpedo-like axonal inclusions) observed in the majority of surviving nerve cells may represent a gateway to the unknown mechanisms of the pathological process of HD." }
  ]

def st_httCAGRepeatExpansion_abnormalCerebralWhiteMatterMorphology : Statement where
  id := "st_httCAGRepeatExpansion_abnormalCerebralWhiteMatterMorphology"
  text := "htt cag repeat expansion raises abnormal cerebral white matter morphology"
  claim := .effect s_httCAGRepeatExpansion .pos (.phenotype p_abnormalCerebralWhiteMatterMorphology)
  evidence := [
    { pmid := 40748199, year := 2025, kind := .observational, polarity := .supports, note := "Huntington's disease (HD) is a progressive neurodegenerative disorder caused by cytosine-adenine-guanine repeat expansion in the huntingtin (HTT) gene, leading to widespread brain atrophy and white matter degeneration." }
  ]

-- st_transcriptionalDysregulation_abnormalCerebralWhiteMatterMorphology: no sound quote, no statement.

-- st_mediumSpinyNeuronDegeneration_abnormalInvoluntaryEyeMovements: no sound quote, no statement.

end BioLean.Diseases.HuntingtonDisease
