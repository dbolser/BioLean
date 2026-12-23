import BioLean
import BioLean.Lib.Diseases.HuntingtonDisease
import BioLean.Lib.Diseases.HuntingtonDisease.HandEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/huntington_disease/links/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.HuntingtonDisease

def st_httCAGRepeatExpansion_mutantHuntingtinProteinAggregation : Statement where
  id := "st_httCAGRepeatExpansion_mutantHuntingtinProteinAggregation"
  text := "htt cag repeat expansion raises mutant huntingtin protein aggregation"
  claim := .effect s_httCAGRepeatExpansion .pos (.process s_mutantHuntingtinProteinAggregation)
  evidence := [
    { pmid := 14978262, year := 2004, kind := .mechanistic, polarity := .supports, note := "Huntington's disease is an autosomal dominant neurodegenerative disorder caused by expansion of a polyglutamine tract in the huntingtin protein that results in intracellular aggregate formation and neurodegeneration." },
    { pmid := 42817626, year := 2026, kind := .review, polarity := .supports, note := "Huntington's disease is caused by the trinucleotide repeat CAG expansion in the huntingtin gene, resulting in an N-terminal polyglutamine (polyQ) tract that renders the huntingtin protein (HTT) prone to misfolding and aggregation." },
    { pmid := 42852943, year := 2026, kind := .review, polarity := .supports, note := "Huntington's Disease (HD) is a progressive neurodegenerative disease that is caused by a CAG-repeat expansion in the exon 1 of the huntingtin ( HTT ) gene, which results in the formation of toxic mutant HTT (mHTT) exon 1 fragments with expanded polyglutamine (polyQ) stretch. These mHTT fragments are prone to misfolding and aggregation, causing cytotoxicity, particularly in the striatal neurons." }
  ]

def st_httCAGRepeatExpansion_somaticCAGRepeatExpansion : Statement where
  id := "st_httCAGRepeatExpansion_somaticCAGRepeatExpansion"
  text := "htt cag repeat expansion raises somatic cag repeat expansion"
  claim := .effect s_httCAGRepeatExpansion .pos (.phenotype s_somaticCAGRepeatExpansion)
  evidence := [
    { pmid := 33983118, year := 2021, kind := .observational, polarity := .supports, note := "Somatic instability in blood increased with age, despite blood cells being short-lived compared to neurons, and was driven mostly by CAG repeat length, then by age at sampling and by interaction between these two variables." },
    { pmid := 39824182, year := 2025, kind := .observational, polarity := .supports, note := "A potential interpretation is that the apparent threshold for an inherited HTT allele to be disease-causing (36–40 CAGs) reflects not that such alleles encode toxic RNAs or proteins, but that such alleles are sufficiently unstable as to be likely to expand beyond 150 repeats within a human lifetime." },
    { pmid := 42186428, year := 2026, kind := .mechanistic, polarity := .supports, note := "Huntington's disease is caused by a CAG expansion in the HTT gene, leading to somatic repeat instability, alternative processing of HTT pre-mRNA, and mutant huntingtin protein production." },
    { pmid := 42951910, year := 2026, kind := .mechanistic, polarity := .supports, note := "The expanded CAG repeat is unstable and undergoes further expansion over a patient’s lifetime through somatic instability (SI) – particularly in vulnerable neuronal populations." },
    { pmid := 43125853, year := 2026, kind := .review, polarity := .supports, note := "First, expanded repeats are inherently unstable during both germline transmission and throughout life in somatic tissues, resulting in a progressive increase in repeat length across generations and within tissues [2]." }
  ]

-- st_httCAGRepeatExpansion_mhttSuppressionOfNonHomologousEndJoining: no sound quote, no statement.

-- st_httCAGRepeatExpansion_uninterruptedCAGTractLengthAndLossOfCAAInterruption: no sound quote, no statement.

-- st_httCAGRepeatExpansion_sphingolipidDysregulation: no sound quote, no statement.

def st_uninterruptedCAGTractLengthAndLossOfCAAInterruption_somaticCAGRepeatExpansion : Statement where
  id := "st_uninterruptedCAGTractLengthAndLossOfCAAInterruption_somaticCAGRepeatExpansion"
  text := "maintenance of DNA trinucleotide repeats lowers somatic cag repeat expansion"
  claim := .effect s_uninterruptedCAGTractLengthAndLossOfCAAInterruption .neg (.phenotype s_somaticCAGRepeatExpansion)
  evidence := [
    { pmid := 31398342, year := 2019, kind := .observational, polarity := .supports, note := "The timing of onset shows no significant association with HTT cis-eQTLs but is influenced, sometimes in a sex-specific manner, by polymorphic variation at multiple DNA maintenance genes, suggesting that the special onset-determining property of the uninterrupted CAG repeat is a propensity for length instability that leads to its somatic expansion." },
    { pmid := 43091925, year := 2026, kind := .review, polarity := .supports, note := "CAA interruptions encode glutamine, as does CAG, but shorten the uninterrupted CAG sequence implicated in somatic instability [7,47]. Matuszek and colleagues introduced them with a cytosine base editor in patient-derived cells and Htt.Q111 mice, reducing subsequent somatic expansion in cortex and striatum [43]." },
    { pmid := 43125853, year := 2026, kind := .review, polarity := .supports, note := "These effects are thought to arise through increased repeat instability: the LOI variant has been shown to increase both germline instability and somatic instability in blood, with growing evidence suggesting that a similar mechanism operates in vulnerable neuronal populations [65]." }
  ]

def st_somaticCAGRepeatExpansion_mediumSpinyNeuronDegeneration : Statement where
  id := "st_somaticCAGRepeatExpansion_mediumSpinyNeuronDegeneration"
  text := "somatic cag repeat expansion raises medium spiny neuron degeneration"
  claim := .effect s_somaticCAGRepeatExpansion .pos (.phenotype s_mediumSpinyNeuronDegeneration)
  evidence := [
    { pmid := 39824182, year := 2025, kind := .observational, polarity := .supports, note := "Our results suggest that somatic repeat expansion beyond 150 CAGs causes SPNs to degenerate quickly and asynchronously." }
  ]

def st_paternalGermlineCAGRepeatInstabilityAndAnticipation_juvenileRangeCAGExpansion : Statement where
  id := "st_paternalGermlineCAGRepeatInstabilityAndAnticipation_juvenileRangeCAGExpansion"
  text := "paternal germline cag repeat instability and anticipation raises juvenile-range cag expansion"
  claim := .effect s_paternalGermlineCAGRepeatInstabilityAndAnticipation .pos (.phenotype s_juvenileRangeCAGExpansion)
  evidence := [
    { pmid := 21907094, year := 2011, kind := .review, polarity := .supports, note := "However, on occasion, paternal transmissions lead to large intergenerational expansions, causing the phenomenon of anticipation, where the age of onset tends to decrease in successive generations (Vonsattel and DiFiglia, 1998). Hence, juvenile-onset HD is associated with paternal transmission in 80–90% of the cases." }
  ]

def st_juvenileRangeCAGExpansion_mutantHuntingtinProteinAggregation : Statement where
  id := "st_juvenileRangeCAGExpansion_mutantHuntingtinProteinAggregation"
  text := "juvenile-range cag expansion raises mutant huntingtin protein aggregation"
  claim := .effect s_juvenileRangeCAGExpansion .pos (.process s_mutantHuntingtinProteinAggregation)
  evidence := [
    { pmid := 10699173, year := 2000, kind := .mechanistic, polarity := .supports, note := "In precise genetic models of juvenile HD, HdhQ92 and HdhQ111 knock-in mice, long polyglutamine segments change huntingtin's physical properties, producing HD-like in vivo correlates in the striatum, including nuclear localization of a version of the full-length protein predominant in medium spiny neurons, and subsequent formation of N-terminal inclusions and insoluble aggregate." }
  ]

-- st_juvenileRangeCAGExpansion_juvenileOnsetBrainMorphometricDivergence: no sound quote, no statement.

-- st_juvenileRangeCAGExpansion_somaticCAGRepeatExpansion: no sound quote, no statement.

-- st_juvenileRangeCAGExpansion_highlyExpandedPediatricHDCerebralHypometabolicState: no sound quote, no statement.

-- st_juvenileOnsetBrainMorphometricDivergence_mediumSpinyNeuronDegeneration: no sound quote, no statement.

def st_highlyExpandedPediatricHDCerebralHypometabolicState_developmentalRegressionAndDelay : Statement where
  id := "st_highlyExpandedPediatricHDCerebralHypometabolicState_developmentalRegressionAndDelay"
  text := "D-glucose transmembrane transport lowers developmental regression"
  claim := .effect s_highlyExpandedPediatricHDCerebralHypometabolicState .neg (.phenotype p_developmentalRegressionAndDelay)
  evidence := [
    { pmid := 11136715, year := 2001, kind := .observational, polarity := .supports, note := "Impaired glucose transport across brain tissue barriers is reflected by hypoglycorrhachia and results in an epileptic encephalopathy with developmental delay and motor disorders." },
    { pmid := 16217704, year := 2005, kind := .observational, polarity := .supports, note := "Background GLUT1 deficiency syndrome is caused by impaired glucose transport into the brain resulting in an epileptic encephalopathy, developmental delay, and a complex motor disorder." },
    { pmid := 40290041, year := 2025, kind := .review, polarity := .supports, note := "The glucose transporter type 1 deficiency syndrome (Glut1DS) is caused by mutations in the solute carrier family 2 member 1 (SLC2A1) gene, which encodes the GLUT1 protein that is responsible for glucose transport across the blood–brain barrier. The resulting energy deficit can lead to seizures, developmental delays, and movement disorders [38]." },
    { pmid := 40365712, year := 2025, kind := .review, polarity := .supports, note := "Disorders such as glucose transporter 1 (GLUT1) deficiency syndrome highlight the consequences of impaired glucose transport across the blood–brain barrier (BBB), leading to developmental delay and epileptic encephalopathy [5]." },
    { pmid := 40405536, year := 2025, kind := .review, polarity := .supports, note := "In 1991, Darryl De Vivo described the defective glucose transport across the blood–brain barrier (BBB) as a cause of persistent hypoglycorrhachia, seizures, and developmental delay, a condition now recognized as Glut1 Deficiency Syndrome (Glut1DS) [1]." },
    { pmid := 41274961, year := 2025, kind := .review, polarity := .supports, note := "Glucose transporter type 1 (GLUT1) deficiency results in deficient glucose transport over the blood-brain barrier due to mutations in the SLC2A1 gene, leading to reduced glucose availability in the brain and thus causing movement disorders, cognitive impairment, DD, and early onset epilepsy.83 In the absence of glucose in the brain, ketones serve as the only alternative energy source." }
  ]

def st_highlyExpandedPediatricHDCerebralHypometabolicState_seizures : Statement where
  id := "st_highlyExpandedPediatricHDCerebralHypometabolicState_seizures"
  text := "D-glucose transmembrane transport lowers seizure"
  claim := .effect s_highlyExpandedPediatricHDCerebralHypometabolicState .neg (.phenotype p_seizures)
  evidence := [
    { pmid := 11136715, year := 2001, kind := .observational, polarity := .supports, note := "Impaired glucose transport across brain tissue barriers is reflected by hypoglycorrhachia and results in an epileptic encephalopathy with developmental delay and motor disorders." },
    { pmid := 16217704, year := 2005, kind := .observational, polarity := .supports, note := "Background GLUT1 deficiency syndrome is caused by impaired glucose transport into the brain resulting in an epileptic encephalopathy, developmental delay, and a complex motor disorder." },
    { pmid := 21384913, year := 2011, kind := .inVitro, polarity := .supports, note := "Any one of several mutations in GLUT1 results in GLUT1 Deficiency Syndrome (GLUT1DS) in which reduced glucose transport into the brain leads to developmental defects and seizures (6)." },
    { pmid := 34169513, year := 2021, kind := .review, polarity := .supports, note := "We recently summarized findings regarding oxidative energy metabolism in epilepsy (Figure 2).20 In several rodent chronic epilepsy models, there were shortages of glucose‐derived intermediates and metabolites of the TCA cycle,21, 22, 23, 24, 25, 26 which correlated with reduced PDH activity in extracts from hippocampal tissue from mice with spontaneous seizures.26, 27 This is likely to result in deficits in the production of ATP via oxidative phosphorylation and a decreased ability for amino acid and lipid turnover, including glutamate–glutamine shuttling.20, 28 In addition, in people with epilepsy, impaired oxidative glucose metabolism, mitochondrial dysfunction, and mutations within mitochondrial constituents have been described,29, 30, 31, 32, 33 which can also add to energetic imbalances contributing to seizures." },
    { pmid := 34295297, year := 2021, kind := .review, polarity := .supports, note := "Glucose is the main energy source for the brain; therefore, diseases that cause hypoglycemia (e.g., fatty acid oxidation defects) or impair brain glucose transport [e.g., glucose transporter type 1 (GLUT-1) deficiency] can cause brain energy deficiency leading to seizures." },
    { pmid := 37317106, year := 2023, kind := .mechanistic, polarity := .supports, note := "Impaired cerebral glucose uptake due to glucose transporter type 1 deficiency has been reported to result in clinical symptoms such as seizures, movement disorders, and cognitive impairments [109]." },
    { pmid := 40365712, year := 2025, kind := .review, polarity := .supports, note := "Disorders such as glucose transporter 1 (GLUT1) deficiency syndrome highlight the consequences of impaired glucose transport across the blood–brain barrier (BBB), leading to developmental delay and epileptic encephalopathy [5]." },
    { pmid := 40405536, year := 2025, kind := .review, polarity := .supports, note := "In 1991, Darryl De Vivo described the defective glucose transport across the blood–brain barrier (BBB) as a cause of persistent hypoglycorrhachia, seizures, and developmental delay, a condition now recognized as Glut1 Deficiency Syndrome (Glut1DS) [1]." },
    { pmid := 41274961, year := 2025, kind := .review, polarity := .supports, note := "Glucose transporter type 1 (GLUT1) deficiency results in deficient glucose transport over the blood-brain barrier due to mutations in the SLC2A1 gene, leading to reduced glucose availability in the brain and thus causing movement disorders, cognitive impairment, DD, and early onset epilepsy.83 In the absence of glucose in the brain, ketones serve as the only alternative energy source." }
  ]

-- st_mutantHuntingtinProteinAggregation_mediumSpinyNeuronDegeneration: no sound quote, no statement.

def st_mutantHuntingtinProteinAggregation_transcriptionalDysregulation : Statement where
  id := "st_mutantHuntingtinProteinAggregation_transcriptionalDysregulation"
  text := "mutant huntingtin protein aggregation raises transcriptional dysregulation"
  claim := .effect s_mutantHuntingtinProteinAggregation .pos (.phenotype s_transcriptionalDysregulation)
  evidence := [
    { pmid := 41622913, year := 2026, kind := .mechanistic, polarity := .supports, note := "Therefore, there was sufficient HTT1a, probably together with small HTT proteolytic fragments, to initiate the aggregation process, resulting in some transcriptional dysregulation." },
    { pmid := 42512450, year := 2026, kind := .review, polarity := .supports, note := "In HD, an abnormal expansion of the cytosine–adenine–guanine (CAG) trinucleotide repeat in the huntingtin (HTT) gene produces mutant huntingtin protein (mHTT) with an elongated polyglutamine (polyQ) tract that causes it to misfold and aggregate into nuclear and cytoplasmic inclusions. These inclusions sequester transcription factors like cyclic adenosine monophosphate response element-binding protein (CREB), CREB-binding protein (CBP), and specificity protein 1 (SP1), which disrupt gene expression and neuronal function (Figure 1D) [33,34]." },
    { pmid := 43091925, year := 2026, kind := .review, polarity := .supports, note := "At the protein level, elongated polyQ tracts favor huntingtin misfolding, oligomerisation and aggregation, potentially impairing proteostasis, transcription and synaptic function [19,20]." }
  ]

-- st_mutantHuntingtinProteinAggregation_excitotoxicity: no sound quote, no statement.

-- st_mutantHuntingtinProteinAggregation_extrasynapticGluN2BNMDAReceptorRedistribution: no sound quote, no statement.

def st_mutantHuntingtinProteinAggregation_mitochondrialDysfunction : Statement where
  id := "st_mutantHuntingtinProteinAggregation_mitochondrialDysfunction"
  text := "mutant huntingtin protein aggregation raises mitochondrial dysfunction"
  claim := .effect s_mutantHuntingtinProteinAggregation .pos (.phenotype s_mitochondrialDysfunction)
  evidence := [
    { pmid := 42553297, year := 2026, kind := .review, polarity := .supports, note := "Mutant huntingtin and its aggregates can localize to the outer mitochondrial membrane, where they promote abnormal opening of the mPTP, resulting in membrane depolarization and mitochondrial swelling (Carmo et al., 2018; Yablonska et al., 2019)." },
    { pmid := 42819037, year := 2026, kind := .review, polarity := .supports, note := "The mHTT protein misfolds and aggregates, and toxic buildup of these aggregates can impair functionality, such as blood-brain barrier (BBB) maintenance and protein homeostasis [10,11]. Broader literature suggests that the downstream impacts of this include mitochondrial dysfunction, and the resulting energy deficiency in young neurons can exacerbate failure of mitophagy and worsen oxidative stress [12]." }
  ]

def st_mediumSpinyNeuronDegeneration_chorea : Statement where
  id := "st_mediumSpinyNeuronDegeneration_chorea"
  text := "medium spiny neuron degeneration raises chorea"
  claim := .effect s_mediumSpinyNeuronDegeneration .pos (.phenotype p_chorea)
  evidence := [
    { pmid := 1972318, year := 1990, kind := .observational, polarity := .supports, note := "These results are consistent with the hypothesis that chorea results from preferential loss of striatal neurons projecting to the lateral globus pallidus and that rigid-akinetic HD is a consequence of the additional loss of striatal neurons projecting to the medial segment of the pallidum." },
    { pmid := 41918910, year := 2026, kind := .review, polarity := .supports, note := "Early degeneration of D2-MSNs reduces inhibitory control over thalamocortical activity, resulting in motor disinhibition and choreiform movements, whereas later involvement of direct-pathway neurons contributes to the progression toward hypokinetic symptoms." }
  ]

def st_mediumSpinyNeuronDegeneration_cognitiveDecline : Statement where
  id := "st_mediumSpinyNeuronDegeneration_cognitiveDecline"
  text := "medium spiny neuron degeneration raises mental deterioration"
  claim := .effect s_mediumSpinyNeuronDegeneration .pos (.phenotype p_cognitiveDecline)
  evidence := [
    { pmid := 36671323, year := 2023, kind := .review, polarity := .supports, note := "Neuropathologically HD is characterized by severe cortical atrophy, striatal degeneration, and astrogliosis [106,107], resulting in motor impairment, cognitive decline, psychiatric symptoms, and death by about 15–20 years from its onset [108]." }
  ]

def st_mediumSpinyNeuronDegeneration_memoryImpairment : Statement where
  id := "st_mediumSpinyNeuronDegeneration_memoryImpairment"
  text := "medium spiny neuron degeneration raises memory impairment"
  claim := .effect s_mediumSpinyNeuronDegeneration .pos (.phenotype p_memoryImpairment)
  evidence := [
    { pmid := 42386504, year := 2026, kind := .observational, polarity := .supports, note := "Our findings support a hierarchical model of network breakdown in HD. Early degeneration of striatal and cortical regions impairs spatial location memory, followed by associative binding deficits as hippocampal involvement increases." }
  ]

-- st_mediumSpinyNeuronDegeneration_bradyphrenia: no sound quote, no statement.

def st_mediumSpinyNeuronDegeneration_gaitDisturbance : Statement where
  id := "st_mediumSpinyNeuronDegeneration_gaitDisturbance"
  text := "medium spiny neuron degeneration raises gait disturbance"
  claim := .effect s_mediumSpinyNeuronDegeneration .pos (.phenotype p_gaitDisturbance)
  evidence := [
    { pmid := 28590448, year := 2017, kind := .review, polarity := .supports, note := "In HD, striking neuropathological changes occur in the striatum, including loss of medium spiny neurons and parvalbumin-expressing interneurons accompanied by neurodegeneration of the striosome and matrix compartments, leading to progressive impairment of reasoning, walking and speaking abilities." }
  ]

def st_mediumSpinyNeuronDegeneration_gaitImbalance : Statement where
  id := "st_mediumSpinyNeuronDegeneration_gaitImbalance"
  text := "medium spiny neuron degeneration raises gait imbalance"
  claim := .effect s_mediumSpinyNeuronDegeneration .pos (.phenotype p_gaitImbalance)
  evidence := [
    { pmid := 24135007, year := 2014, kind := .mechanistic, polarity := .supports, note := "These data suggest that striatal D1-cell-ablation alone may account for the involuntary movements and locomotor, balance and orofacial deficits seen not only in HD but also in HD phenocopy syndromes with striatal atrophy." }
  ]

def st_mediumSpinyNeuronDegeneration_clumsiness : Statement where
  id := "st_mediumSpinyNeuronDegeneration_clumsiness"
  text := "medium spiny neuron degeneration raises clumsiness"
  claim := .effect s_mediumSpinyNeuronDegeneration .pos (.phenotype p_clumsiness)
  evidence := [
    { pmid := 42550254, year := 2026, kind := .review, polarity := .supports, note := "Later clinical signs include more severe cognitive impairment and jerky movements or clumsiness, which are largely attributed to the preferential destruction of neurons projecting from the DS to the GPe (and therefore degeneration of the indirect ‘no go’ signal of the motor loop) (Fig. 4) (Walker 2007)." }
  ]

-- st_mediumSpinyNeuronDegeneration_poorFineMotorCoordination: no sound quote, no statement.

def st_mediumSpinyNeuronDegeneration_abnormalityOfEyeMovement : Statement where
  id := "st_mediumSpinyNeuronDegeneration_abnormalityOfEyeMovement"
  text := "medium spiny neuron degeneration raises abnormality of eye movement"
  claim := .effect s_mediumSpinyNeuronDegeneration .pos (.phenotype p_abnormalityOfEyeMovement)
  evidence := [
    { pmid := 11391734, year := 2001, kind := .review, polarity := .supports, note := "According to this account, the degeneration of a direct and several indirect pathways arising from the associative striatum leads to impaired functioning of: (1) the motor circuit, resulting in chorea and bradykinesia, (2) the associative circuit, resulting in abnormal eye movements, 'frontal-like' cognitive deficits and 'cognitive disinhibition,' and (3) the limbic circuit, resulting in affective and psychiatric symptoms." },
    { pmid := 21907094, year := 2011, kind := .review, polarity := .supports, note := "Loss of striato-SNr neurons by Grade 1 may cause the saccade abnormalities in early HD since SNr plays a role in saccadic eye movements (Hikosaka, 1989)." },
    { pmid := 28649493, year := 2017, kind := .observational, polarity := .supports, note := "According to an influential basal ganglia model (DeLong, 1990), the inhibitory anti-saccade deficits in HD patients could be attributed to the degeneration of the striatal medium spiny neurons in the indirect-pathway through the basal ganglia arising from the putamen and caudate nuclei (Albin et al., 1990, DeLong, 1990)." }
  ]

-- st_mediumSpinyNeuronDegeneration_staringGaze: no sound quote, no statement.

def st_mediumSpinyNeuronDegeneration_bradykinesia : Statement where
  id := "st_mediumSpinyNeuronDegeneration_bradykinesia"
  text := "medium spiny neuron degeneration raises bradykinesia"
  claim := .effect s_mediumSpinyNeuronDegeneration .pos (.phenotype p_bradykinesia)
  evidence := [
    { pmid := 11391734, year := 2001, kind := .review, polarity := .supports, note := "According to this account, the degeneration of a direct and several indirect pathways arising from the associative striatum leads to impaired functioning of: (1) the motor circuit, resulting in chorea and bradykinesia, (2) the associative circuit, resulting in abnormal eye movements, 'frontal-like' cognitive deficits and 'cognitive disinhibition,' and (3) the limbic circuit, resulting in affective and psychiatric symptoms." },
    { pmid := 22937345, year := 2011, kind := .observational, polarity := .supports, note := "Early studies suggested that bradykinesia in HD results from a massive degeneration of the striatal neurons (expressing the D1 receptor) projecting to the globus pallidus interna (the so-called “direct pathway”), associated with relative preservation of the nigrostriatal pathway [8]." },
    { pmid := 27589813, year := 2016, kind := .review, polarity := .supports, note := "Even though cellular pathology is evident in the whole body, medium spiny neurons in the circumscribed area of the striatum are considered to selectively degenerate in the course of HD and thereby lead to motor symptoms [3], typically including chorea, dystonia and bradykinesia." }
  ]

def st_mediumSpinyNeuronDegeneration_hypokinesia : Statement where
  id := "st_mediumSpinyNeuronDegeneration_hypokinesia"
  text := "medium spiny neuron degeneration raises hypokinesia"
  claim := .effect s_mediumSpinyNeuronDegeneration .pos (.phenotype p_hypokinesia)
  evidence := [
    { pmid := 32427942, year := 2020, kind := .mechanistic, polarity := .supports, note := "Hyperkinetic movement with increased locomotor activity is observed in the early stage after 3-NP injection, but hypokinetic movement or even akinesia commonly follows, chiefly determined by the extent and duration of striatal neuronal loss21,22." }
  ]

-- st_mediumSpinyNeuronDegeneration_hyperreflexia: no sound quote, no statement.

def st_mediumSpinyNeuronDegeneration_involuntaryMovements : Statement where
  id := "st_mediumSpinyNeuronDegeneration_involuntaryMovements"
  text := "medium spiny neuron degeneration raises involuntary movements"
  claim := .effect s_mediumSpinyNeuronDegeneration .pos (.phenotype p_involuntaryMovements)
  evidence := [
    { pmid := 42550254, year := 2026, kind := .review, polarity := .supports, note := "Later clinical signs include more severe cognitive impairment and jerky movements or clumsiness, which are largely attributed to the preferential destruction of neurons projecting from the DS to the GPe (and therefore degeneration of the indirect ‘no go’ signal of the motor loop) (Fig. 4) (Walker 2007)." }
  ]

-- st_mediumSpinyNeuronDegeneration_speechArticulationDifficulties: no sound quote, no statement.

def st_mediumSpinyNeuronDegeneration_oralPharyngealDysphagia : Statement where
  id := "st_mediumSpinyNeuronDegeneration_oralPharyngealDysphagia"
  text := "medium spiny neuron degeneration raises oral-pharyngeal dysphagia"
  claim := .effect s_mediumSpinyNeuronDegeneration .pos (.phenotype p_oralPharyngealDysphagia)
  evidence := [
    { pmid := 40772438, year := 2025, kind := .observational, polarity := .supports, note := "It has been hypothesized that impaired initiation of the pharyngeal phase of swallowing, a critical component of swallowing, may be a consequence of atrophy of the caudate and putamen, a hallmark feature of Stage 1 in the HD‐ISS." }
  ]

-- st_neuroinflammation_mediumSpinyNeuronDegeneration: no sound quote, no statement.

def st_neuroinflammation_abnormalityOfTheSenseOfSmell : Statement where
  id := "st_neuroinflammation_abnormalityOfTheSenseOfSmell"
  text := "neuroinflammation raises abnormality of the sense of smell"
  claim := .effect s_neuroinflammation .pos (.phenotype p_abnormalityOfTheSenseOfSmell)
  evidence := [
    { pmid := 42518751, year := 2026, kind := .review, polarity := .supports, note := "Excessive microglial activation promotes synaptic loss in OSNs and degeneration of LC axons, thereby contributing to olfactory dysfunction, including impaired odor responsiveness and discrimination (Meller and Greer, 2025; Meyer et al., 2025)." }
  ]

-- st_neuronalInnateImmuneActivationByReleasedMitochondrialRNA_neuroinflammation: no sound quote, no statement.

-- st_neuronalInnateImmuneActivationByReleasedMitochondrialRNA_mediumSpinyNeuronDegeneration: no sound quote, no statement.

def st_expandedCAGRepeatRNAToxicity_transcriptionalDysregulation : Statement where
  id := "st_expandedCAGRepeatRNAToxicity_transcriptionalDysregulation"
  text := "expanded cag repeat rna toxicity raises transcriptional dysregulation"
  claim := .effect s_expandedCAGRepeatRNAToxicity .pos (.phenotype s_transcriptionalDysregulation)
  evidence := [
    { pmid := 42817623, year := 2026, kind := .review, polarity := .supports, note := "Expanded repeat RNAs interfere with RBPs, transcriptional regulation, energy metabolism and stress signalling, creating a cascade of dysfunction that compromises protein quality control systems (figure 4)." }
  ]

-- st_extrasynapticGluN2BNMDAReceptorRedistribution_excitotoxicity: no sound quote, no statement.

def st_excitotoxicity_mediumSpinyNeuronDegeneration : Statement where
  id := "st_excitotoxicity_mediumSpinyNeuronDegeneration"
  text := "excitotoxicity raises medium spiny neuron degeneration"
  claim := .effect s_excitotoxicity .pos (.phenotype s_mediumSpinyNeuronDegeneration)
  evidence := [
    { pmid := 41757336, year := 2026, kind := .review, polarity := .supports, note := "MSNs are also prone to excitotoxicity because they also demonstrate glutamate receptors. The build-up of mutant huntingtin (mHTT) protein disrupts the activity of glutamate receptors, causing calcium influx and death of neurons." },
    { pmid := 42090468, year := 2026, kind := .inVitro, polarity := .supports, note := "In addition to the role mHTT aggregation plays in HD pathology, mHTT affects a large number of cellular pathways that are all thought to culminate in the degeneration of MSNs including neuroinflammation, protein aggregation, mitochondrial dysfunction, glutamate excitotoxicity, vesicle trafficking, impaired autophagy, dysfunction of the ubiquitin-proteasome system and reduced levels of brain-derived neurotrophic factor (BDNF).8" }
  ]

def st_excitotoxicity_seizures : Statement where
  id := "st_excitotoxicity_seizures"
  text := "excitotoxicity raises seizure"
  claim := .effect s_excitotoxicity .pos (.phenotype p_seizures)
  evidence := [
    { pmid := 42042752, year := 2026, kind := .review, polarity := .supports, note := "In this phase, seizure activity depends on the perpetuation of cholinergic overstimulation; over time, excessive neuronal firing leads to involvement of other neurotransmitter systems [15], characterized by a progressive increase in synaptic glutamate, NMDA receptor overactivation, increased calcium influx, and progressive failure of GABAergic inhibition, which together promote seizure activity [15]." },
    { pmid := 42793332, year := 2026, kind := .review, polarity := .supports, note := "These seizures are believed to reflect acute metabolic and electrophysiological consequences of ischemic injury, including cytotoxic edema, glutamate-mediated excitotoxicity, ionic imbalance, and acute disruption of cortical networks." }
  ]

def st_mitochondrialDysfunction_mediumSpinyNeuronDegeneration : Statement where
  id := "st_mitochondrialDysfunction_mediumSpinyNeuronDegeneration"
  text := "mitochondrial dysfunction raises medium spiny neuron degeneration"
  claim := .effect s_mitochondrialDysfunction .pos (.phenotype s_mediumSpinyNeuronDegeneration)
  evidence := [
    { pmid := 42413168, year := 2026, kind := .review, polarity := .supports, note := "Pathophysiologically, HD involves CAG instability, age-dependent somatic expansion in vulnerable neurons, transcriptional dysregulation, proteostasis failure, mitochondrial dysfunction, excitotoxicity, and neuroinflammation, leading primarily to degeneration of striatal medium spiny neurons and later cortical involvement." },
    { pmid := 42553297, year := 2026, kind := .review, polarity := .supports, note := "Mitochondria derived from HD neurons display increased sensitivity to calcium, undergoing rapid depolarization in response to calcium challenge (Choo et al., 2004). This impaired buffering capacity, combined with excessive activation of glutamatergic receptors such as NMDA receptors, drives excitotoxic stress and contributes to the selective degeneration of medium spiny neurons (Heng et al., 2009)." }
  ]

def st_mitochondrialDysfunction_excitotoxicity : Statement where
  id := "st_mitochondrialDysfunction_excitotoxicity"
  text := "mitochondrial dysfunction raises excitotoxicity"
  claim := .effect s_mitochondrialDysfunction .pos (.phenotype s_excitotoxicity)
  evidence := [
    { pmid := 8971131, year := 1996, kind := .review, polarity := .supports, note := "Studies in rodents using mitochondrial respiratory chain toxins, such as aminooxyacetic acid, 1-methyl-4-phenylpyridinium ion, malonic acid, and 3-nitropropionic acid, suggest that these agents do induce CNS degeneration by a process involving an excitotoxic mechanism." }
  ]

-- st_mitochondrialDysfunction_oxidativeSingleStrandToDoubleStrandBreakConversion: no sound quote, no statement.

def st_mitochondrialDysfunction_weightLoss : Statement where
  id := "st_mitochondrialDysfunction_weightLoss"
  text := "mitochondrial dysfunction raises weight loss"
  claim := .effect s_mitochondrialDysfunction .pos (.phenotype p_weightLoss)
  evidence := [
    { pmid := 42777966, year := 2026, kind := .review, polarity := .supports, note := "Mutant HTT protein promotes excessive mitochondrial fission through increased Drp1 activity, resulting in mitochondrial fragmentation and reduced energetic efficiency, which may contribute to early weight loss in HD patients (Djoussé et al., 2002)." }
  ]

-- st_mitochondrialDysfunction_generalizedMuscleWeakness: no sound quote, no statement.

-- st_sphingolipidDysregulation_mediumSpinyNeuronDegeneration: no sound quote, no statement.

def st_d2ReceptorMediumSpinyNeuronSelectiveVulnerability_mediumSpinyNeuronDegeneration : Statement where
  id := "st_d2ReceptorMediumSpinyNeuronSelectiveVulnerability_mediumSpinyNeuronDegeneration"
  text := "d2 receptor medium spiny neuron selective vulnerability raises medium spiny neuron degeneration"
  claim := .effect s_d2ReceptorMediumSpinyNeuronSelectiveVulnerability .pos (.phenotype s_mediumSpinyNeuronDegeneration)
  evidence := [
    { pmid := 40081335, year := 2025, kind := .review, polarity := .supports, note := "iSPNs are the most vulnerable to this process, which potentially explains their early degeneration in HD." }
  ]

-- st_d2ReceptorMediumSpinyNeuronSelectiveVulnerability_dystonia: no sound quote, no statement.

-- st_d2ReceptorMediumSpinyNeuronSelectiveVulnerability_myoclonus: no sound quote, no statement.

def st_transcriptionalDysregulation_mitochondrialDysfunction : Statement where
  id := "st_transcriptionalDysregulation_mitochondrialDysfunction"
  text := "transcriptional dysregulation raises mitochondrial dysfunction"
  claim := .effect s_transcriptionalDysregulation .pos (.phenotype s_mitochondrialDysfunction)
  evidence := [
    { pmid := 23602910, year := 2013, kind := .review, polarity := .supports, note := "Studies over the past few years have implicated an impaired function of peroxisome proliferator-activated receptor (PPAR)-γ coactivator-1α (PGC-1α), a transcriptional master coregulator of mitochondrial biogenesis, metabolism, and antioxidant defenses, in causing mitochondrial dysfunction in HD." },
    { pmid := 41226707, year := 2025, kind := .inVitro, polarity := .supports, note := "Other transcriptional changes include alterations to the Peroxisome proliferator-activated receptor gamma coactivator (PGC1-α), a master regulator of mitochondrial function [15]. Decreased expression of PGC1-α mRNA in post-mortem brain samples of HD patients, as well as in striatal and animal models of HD, has been implicated in contributing to mitochondrial dysfunction and the progression of striatal neuron degeneration [15,16,17,18]." }
  ]

def st_transcriptionalDysregulation_mediumSpinyNeuronDegeneration : Statement where
  id := "st_transcriptionalDysregulation_mediumSpinyNeuronDegeneration"
  text := "transcriptional dysregulation raises medium spiny neuron degeneration"
  claim := .effect s_transcriptionalDysregulation .pos (.phenotype s_mediumSpinyNeuronDegeneration)
  evidence := [
    { pmid := 32499373, year := 2020, kind := .mechanistic, polarity := .supports, note := "Results from previous studies have suggested that transcriptional dysregulation is one of the key mechanisms underlying striatal medium spiny neuron (MSN) degeneration in HD." },
    { pmid := 42090468, year := 2026, kind := .review, polarity := .supports, note := "Due to the significant role BDNF plays in maintaining striatal plasticity and support of striatal neuron development and function, disruption of BDNF gene transcription or vesicle transport by mHTT has been acknowledged as a key player in the selective loss of MSNs in HD.9–13" },
    { pmid := 42413168, year := 2026, kind := .review, polarity := .supports, note := "Pathophysiologically, HD involves CAG instability, age-dependent somatic expansion in vulnerable neurons, transcriptional dysregulation, proteostasis failure, mitochondrial dysfunction, excitotoxicity, and neuroinflammation, leading primarily to degeneration of striatal medium spiny neurons and later cortical involvement." }
  ]

-- st_transcriptionalDysregulation_depression: no sound quote, no statement.

-- st_transcriptionalDysregulation_anxiety: no sound quote, no statement.

-- st_transcriptionalDysregulation_agitation: no sound quote, no statement.

-- st_transcriptionalDysregulation_aggressiveBehavior: no sound quote, no statement.

-- st_transcriptionalDysregulation_compulsiveBehaviors: no sound quote, no statement.

-- st_transcriptionalDysregulation_disinhibition: no sound quote, no statement.

-- st_transcriptionalDysregulation_irritability: no sound quote, no statement.

-- st_transcriptionalDysregulation_hallucinations: no sound quote, no statement.

-- st_transcriptionalDysregulation_apathy: no sound quote, no statement.

-- st_transcriptionalDysregulation_delusion: no sound quote, no statement.

-- st_transcriptionalDysregulation_hostility: no sound quote, no statement.

-- st_transcriptionalDysregulation_abnormalLibido: no sound quote, no statement.

-- st_transcriptionalDysregulation_sleepDisturbances: no sound quote, no statement.

def st_mhttSuppressionOfNonHomologousEndJoining_genomeWideDoubleStrandBreakAccumulation : Statement where
  id := "st_mhttSuppressionOfNonHomologousEndJoining_genomeWideDoubleStrandBreakAccumulation"
  text := "double-strand break repair via nonhomologous end joining lowers genome-wide double strand break accumulation"
  claim := .effect s_mhttSuppressionOfNonHomologousEndJoining .neg (.phenotype s_genomeWideDoubleStrandBreakAccumulation)
  evidence := [
    { pmid := 39767715, year := 2024, kind := .review, polarity := .supports, note := "Mutant Htt expression in neurons was shown to cause DSBs in genomic DNA and further promote DSB formation by impairing NHEJ through direct interaction with the Ku70 protein [256,261]." },
    { pmid := 40770351, year := 2025, kind := .inVitro, polarity := .supports, note := "Furthermore, HD-iPSC-NPCs were susceptible to ZIKV-induced DNA double-strand breaks and cell apoptosis due to an impairment of the non-homologous end joining DNA repair pathway, specifically through mHTT-mediated Ku70 degradation." },
    { pmid := 42091595, year := 2026, kind := .mechanistic, polarity := .supports, note := "The site-specific increases in CAG tract length are driven by active mismatch repair (MMR), while DSBs occur genome-wide and are driven by mutant huntingtin-mediated suppression of nonhomologous joining of DNA broken ends." },
    { pmid := 42666359, year := 2026, kind := .review, polarity := .supports, note := "In Huntington’s disease, mutant huntingtin contributes to genomic instability by interfering with Ku70-mediated non-homologous end joining (NHEJ), thereby impairing DNA-PK-dependent double-strand break repair and promoting DSB accumulation in neurons (Enokido et al., 2010)." }
  ]

def st_oxidativeSingleStrandToDoubleStrandBreakConversion_genomeWideDoubleStrandBreakAccumulation : Statement where
  id := "st_oxidativeSingleStrandToDoubleStrandBreakConversion_genomeWideDoubleStrandBreakAccumulation"
  text := "oxidative single-strand to double-strand break conversion raises genome-wide double strand break accumulation"
  claim := .effect s_oxidativeSingleStrandToDoubleStrandBreakConversion .pos (.phenotype s_genomeWideDoubleStrandBreakAccumulation)
  evidence := [
    { pmid := 41300346, year := 2025, kind := .review, polarity := .supports, note := "However, as their lifelong function results in accumulation of damage from oxidative causes and high metabolism, unrepaired single-strand breaks and overwhelming oxidative damage both cause accumulation of DNA DSBs, which lead to cell death." }
  ]

-- st_genomeWideDoubleStrandBreakAccumulation_mediumSpinyNeuronDegeneration: no sound quote, no statement.

def st_genomeWideDoubleStrandBreakAccumulation_transcriptionalDysregulation : Statement where
  id := "st_genomeWideDoubleStrandBreakAccumulation_transcriptionalDysregulation"
  text := "genome-wide double strand break accumulation raises transcriptional dysregulation"
  claim := .effect s_genomeWideDoubleStrandBreakAccumulation .pos (.phenotype s_transcriptionalDysregulation)
  evidence := [
    { pmid := 42091595, year := 2026, kind := .mechanistic, polarity := .supports, note := "Elevated DSBs, when repaired under disease conditions, may alter or disrupt transcription, which contributes to neuronal abnormalities (Fig. 9, transcriptional dysfunction) or lead to neuronal death if DSBs in key genes are not repaired (Fig. 9, no repair)." }
  ]

def st_mediumSpinyNeuronDegeneration_depression : Statement where
  id := "st_mediumSpinyNeuronDegeneration_depression"
  text := "medium spiny neuron degeneration raises depression"
  claim := .effect s_mediumSpinyNeuronDegeneration .pos (.phenotype p_depression)
  evidence := [
    { pmid := 26401371, year := 2014, kind := .mechanistic, polarity := .supports, note := "Further, it produces depression and anxiety via energy impairment and striatal lesion." },
    { pmid := 30120672, year := 2018, kind := .inVitro, polarity := .supports, note := "Selective and progressive wasting of the medium spiny neurons in the striatum and cortex of the brain leads to the appearance of spectrum of symptoms, including motor abnormalities (e.g. chorea movements), psychiatric disturbances (e.g. apathy, depression), and cognitive impairments (e.g. memory impairment, dementia)." }
  ]

def st_mediumSpinyNeuronDegeneration_apathy : Statement where
  id := "st_mediumSpinyNeuronDegeneration_apathy"
  text := "medium spiny neuron degeneration raises apathy"
  claim := .effect s_mediumSpinyNeuronDegeneration .pos (.phenotype p_apathy)
  evidence := [
    { pmid := 26863152, year := 2016, kind := .other, polarity := .supports, note := "Huntington disease (HD) is a dominantly inherited neurodegenerative condition that affects the brain, causing dysfunction and death of medium spiny striatal projection neurons and thus disruption of corticostriatal pathways, with resultant gradual impairment of cognition and motor function, along with behavioral problems including apathy, anxiety, and irritability.1 Currently there is no disease-modifying treatment available for this condition, and very little known regarding effective symptomatic treatment." },
    { pmid := 30120672, year := 2018, kind := .inVitro, polarity := .supports, note := "Selective and progressive wasting of the medium spiny neurons in the striatum and cortex of the brain leads to the appearance of spectrum of symptoms, including motor abnormalities (e.g. chorea movements), psychiatric disturbances (e.g. apathy, depression), and cognitive impairments (e.g. memory impairment, dementia)." }
  ]

def st_mediumSpinyNeuronDegeneration_anxiety : Statement where
  id := "st_mediumSpinyNeuronDegeneration_anxiety"
  text := "medium spiny neuron degeneration raises anxiety"
  claim := .effect s_mediumSpinyNeuronDegeneration .pos (.phenotype p_anxiety)
  evidence := [
    { pmid := 26401371, year := 2014, kind := .mechanistic, polarity := .supports, note := "Further, it produces depression and anxiety via energy impairment and striatal lesion." },
    { pmid := 26863152, year := 2016, kind := .observational, polarity := .supports, note := "Huntington disease (HD) is a dominantly inherited neurodegenerative condition that affects the brain, causing dysfunction and death of medium spiny striatal projection neurons and thus disruption of corticostriatal pathways, with resultant gradual impairment of cognition and motor function, along with behavioral problems including apathy, anxiety, and irritability.1 Currently there is no disease-modifying treatment available for this condition, and very little known regarding effective symptomatic treatment." }
  ]

def st_mediumSpinyNeuronDegeneration_irritability : Statement where
  id := "st_mediumSpinyNeuronDegeneration_irritability"
  text := "medium spiny neuron degeneration raises irritability"
  claim := .effect s_mediumSpinyNeuronDegeneration .pos (.phenotype p_irritability)
  evidence := [
    { pmid := 26863152, year := 2016, kind := .other, polarity := .supports, note := "Huntington disease (HD) is a dominantly inherited neurodegenerative condition that affects the brain, causing dysfunction and death of medium spiny striatal projection neurons and thus disruption of corticostriatal pathways, with resultant gradual impairment of cognition and motor function, along with behavioral problems including apathy, anxiety, and irritability.1 Currently there is no disease-modifying treatment available for this condition, and very little known regarding effective symptomatic treatment." },
    { pmid := 27703866, year := 2016, kind := .observational, polarity := .supports, note := "In HD, damage to the striatum primarily results in extensive semi-directed, non-rhythmic movements termed chorea, dementia and psychiatric manifestations encompassing behavioral difficulties connected with lower emotional control and intense irritability (Jankovic, 2008; Walker, 2007)." }
  ]

def st_mediumSpinyNeuronDegeneration_disinhibition : Statement where
  id := "st_mediumSpinyNeuronDegeneration_disinhibition"
  text := "medium spiny neuron degeneration raises disinhibition"
  claim := .effect s_mediumSpinyNeuronDegeneration .pos (.phenotype p_disinhibition)
  evidence := [
    { pmid := 27069383, year := 2016, kind := .review, polarity := .supports, note := "These frontal lobe symptoms (disinhibition and abulia) of HD are a likely manifestation of the frontostriatal pathology of degeneration." }
  ]

def st_mediumSpinyNeuronDegeneration_dystonia : Statement where
  id := "st_mediumSpinyNeuronDegeneration_dystonia"
  text := "medium spiny neuron degeneration raises dystonia"
  claim := .effect s_mediumSpinyNeuronDegeneration .pos (.phenotype p_dystonia)
  evidence := [
    { pmid := 32427942, year := 2020, kind := .mechanistic, polarity := .supports, note := "The acute damage caused by the direct injection of 3-NP into the bilateral striatum can produce hyperkinetic movement, bilateral dystonia, general incoordination, or even cognitive deficits in animals21,22." }
  ]

def st_irritability_aggressiveBehavior : Statement where
  id := "st_irritability_aggressiveBehavior"
  text := "irritability raises aggressive behavior"
  claim := .effect p_irritability .pos (.phenotype p_aggressiveBehavior)
  evidence := [
    { pmid := 27069383, year := 2016, kind := .review, polarity := .supports, note := "The irritability associated with HD can be severe, and results in outbursts of anger and aggression, with prevalence recently reported as being as high as between 22% and 66% of patients.10 Later in the disease, the symptoms often take on more of a frontal abulic constellation of symptoms, with prominent apathy or loss of initiative, creativity, and curiosity." },
    { pmid := 29867384, year := 2018, kind := .mechanistic, polarity := .supports, note := "In HD patients, pathological emotional behaviors can include personality changes, with agitation and hyper-anxiety, but also irritability, possibly leading to aggressiveness (Litvan et al., 1998), often associated with depression and/or apathy (Paradiso et al., 2008)." }
  ]

def st_irritability_hostility : Statement where
  id := "st_irritability_hostility"
  text := "irritability raises anger"
  claim := .effect p_irritability .pos (.phenotype p_hostility)
  evidence := [
    { pmid := 27069383, year := 2016, kind := .review, polarity := .supports, note := "The irritability associated with HD can be severe, and results in outbursts of anger and aggression, with prevalence recently reported as being as high as between 22% and 66% of patients.10 Later in the disease, the symptoms often take on more of a frontal abulic constellation of symptoms, with prominent apathy or loss of initiative, creativity, and curiosity." }
  ]

def st_mediumSpinyNeuronDegeneration_compulsiveBehaviors : Statement where
  id := "st_mediumSpinyNeuronDegeneration_compulsiveBehaviors"
  text := "medium spiny neuron degeneration raises compulsive behaviors"
  claim := .effect s_mediumSpinyNeuronDegeneration .pos (.phenotype p_compulsiveBehaviors)
  evidence := [
    { pmid := 24032090, year := 2013, kind := .review, polarity := .supports, note := "For instance, it appears that early damage to the striatum strongly predisposes to OCD.54 The caudate in particular is recognized as a point of origin for the lateral orbitofrontal loop, and OCD may arise as a consequence of alterations to the normal neurodevelopment of this circuit.43 Cortico-striatal and striato-limbic circuits are similarly implicated in the pathophysiology of psychosis,178 and cortico-cerebellar circuits in the cognitive abnormalities associated with schizophrenia.156,179" }
  ]

-- st_mediumSpinyNeuronDegeneration_agitation: no sound quote, no statement.

-- st_mediumSpinyNeuronDegeneration_hallucinations: no sound quote, no statement.

def st_httCAGRepeatExpansion_corticalNeuronDegeneration : Statement where
  id := "st_httCAGRepeatExpansion_corticalNeuronDegeneration"
  text := "htt cag repeat expansion raises cortical neuron degeneration"
  claim := .effect s_httCAGRepeatExpansion .pos (.phenotype s_corticalNeuronDegeneration)
  evidence := [
    { pmid := 24303051, year := 2013, kind := .inVitro, polarity := .supports, note := "Huntington disease (HD) is a hereditary neurodegenerative disorder caused by a CAG repeat extension in the coding region of the huntingtin gene, leading to striatal atrophy which later expands to the cerebral cortex and other subcortical brain regions [1,2]." },
    { pmid := 43083417, year := 2026, kind := .review, polarity := .supports, note := "Expanded CAG repeats result in an abnormally long polyglutamine tract, promoting mutant huntingtin toxicity, protein misfolding, and progressive neurodegeneration, particularly affecting striatal and cortical neurons [1]." }
  ]

def st_corticalNeuronDegeneration_hyperreflexia : Statement where
  id := "st_corticalNeuronDegeneration_hyperreflexia"
  text := "cortical neuron degeneration raises hyperreflexia"
  claim := .effect s_corticalNeuronDegeneration .pos (.phenotype p_hyperreflexia)
  evidence := [
    { pmid := 30463376, year := 2018, kind := .review, polarity := .supports, note := "During the early stages of the disease symptoms may vary depending on dysfunction of upper motor neurons (UMN) in the motor cortex (resulting in hyperreflexia, extensor plantar response, and increased muscle tone), or lower motor neuron (LMN) in the brainstem and spinal cord (leading to generalized weakness, muscle atrophy, hyporeflexia, fasciculations, and muscle cramps) [1]." },
    { pmid := 32410944, year := 2020, kind := .review, polarity := .supports, note := "In Humans, loss of CSN, or upper motor neurons (UMN), or Betz cells, and of their projections within the CST, results in appearance of the UMN syndrome, a series of symptoms including decreased motor control, altered muscle tone and strength, hyperreflexia, spasticity, and clonus (Ivanhoe and Reistetter, 2004), and allows the diagnosis of ALS, when combined with signs of bulbar or spinal MN degeneration (muscle denervation)." },
    { pmid := 33543125, year := 2020, kind := .observational, polarity := .supports, note := "Spasticity and hyperreflexia result from upper motor neuron degeneration (Gordon, 2013), whereas fasciculations, cramps and muscle wasting result from lower motor neuron degeneration (Hardiman et al., 2017)." },
    { pmid := 37185741, year := 2023, kind := .review, polarity := .supports, note := "Additionally, due to upper motor neuron involvement, patients will present with spastic hypertonia, hyperreflexia, and Babinski’s sign." }
  ]

def st_corticalNeuronDegeneration_agitation : Statement where
  id := "st_corticalNeuronDegeneration_agitation"
  text := "cortical neuron degeneration raises agitation"
  claim := .effect s_corticalNeuronDegeneration .pos (.phenotype p_agitation)
  evidence := [
    { pmid := 37784171, year := 2023, kind := .review, polarity := .supports, note := "Pathological evidence indicates that AD is also associated with degeneration in cholinergic neuron-rich regions, such as the nucleus basalis of Meynert, frontal cortex, and anterior and posterior cingulate cortex, which can lead to the symptoms of memory impairment and agitation." }
  ]

-- st_corticalNeuronDegeneration_oralPharyngealDysphagia: no sound quote, no statement.

def st_httCAGRepeatExpansion_hyperactivity : Statement where
  id := "st_httCAGRepeatExpansion_hyperactivity"
  text := "HTT CAG repeat expansion raises hyperactivity"
  claim := .effect s_httCAGRepeatExpansion .pos (.phenotype p_hyperactivity)
  evidence := [
    { pmid := 12926013, year := 2003, kind := .mechanistic, polarity := .supports, note := "We have developed a new knock-in mouse model of HD with a chimeric mouse/human exon 1 containing 140 CAG repeats inserted in the murine huntingtin gene. These mice displayed an increased locomotor activity and rearing at 1 month of age, followed by hypoactivity at 4 months and gait anomalies at 1 year." },
    { pmid := 20140187, year := 2010, kind := .mechanistic, polarity := .supports, note := "Previous analyses of Hdh140Q mice revealed that they exhibit a period of hyperactivity, followed by hypoactivity when tested at night in an activity cage [25]." },
    { pmid := 21720523, year := 2011, kind := .mechanistic, polarity := .supports, note := "YAC mice with 128 CAG repeats show a biphasic motor phenotype with hyperactivity at 3 months followed by hypoactivity in the open field at 12 months." },
    { pmid := 23284644, year := 2012, kind := .mechanistic, polarity := .refutes, note := "In both homo- and heterozygous zQ175 mice, hyperactivity was not observed in the open field, even at the earliest time point (2 months), but non-significant trends towards increased rearing activity in heterozygotes (2–4 months) and increased climbing activity in homozygotes (2 months) may indicate early hyperactivity." },
    { pmid := 24324398, year := 2013, kind := .mechanistic, polarity := .supports, note := "Our HD animal model, YAC128 transgenic mice express the full-length human HTT protein with 128 CAG repeats and display an age-dependent loss of striatal neurons, similar to those seen in human HD (Slow et al., 2003). YAC128 mice initially exhibit hyperactivity, followed by the onset of motor deficits and finally hypokinesis." },
    { pmid := 40425486, year := 2025, kind := .mechanistic, polarity := .supports, note := "The YAC128 mouse is a transgenic model of HD expressing the full‐length mutant human Htt gene, displaying an initial hyperactive phenotype starting around 2 months of age, followed by hypoactivity as the disease progresses [28]." }
  ]

def st_httCAGRepeatExpansion_gliosis : Statement where
  id := "st_httCAGRepeatExpansion_gliosis"
  text := "HTT CAG repeat expansion raises gliosis"
  claim := .effect s_httCAGRepeatExpansion .pos (.phenotype p_gliosis)
  evidence := [
    { pmid := 16365166, year := 2005, kind := .mechanistic, polarity := .supports, note := "Consistently, early neuronal injury caused by mutant htt can lead to reactive gliosis in many HD mouse models (Reddy et al., 1998; Lin et al., 2001; Yu et al., 2003) and in postmortem brains of HD patients (Myers et al., 1991; Sapp et al., 2001)." },
    { pmid := 16365166, year := 2005, kind := .mechanistic, polarity := .refutes, note := "Recent studies show that transgenic mice expressing mutant htt only in cortical neurons do not have obvious gliosis and other pathologies, suggesting that cell–cell interactions play a critical role in HD pathology (Gu et al., 2005)." },
    { pmid := 20396376, year := 2010, kind := .review, polarity := .supports, note := "The HdhQ200 mice also show regional-selective pathology in the striatum and cortex, including NIIs and gliosis, and display age-dependent weight loss beginning at approx. 70 weeks (Heng et al., 2009)." },
    { pmid := 22892315, year := 2012, kind := .mechanistic, polarity := .supports, note := "In HD mouse models and in the HD brain, reactive astrocytosis occurs as a consequence of mutant htt expression [42-44]." },
    { pmid := 29593498, year := 2018, kind := .review, polarity := .supports, note := "One possible reason might be a non-cell autonomous mechanism, by which the glial specific expression of mutant huntingtin protein can induce prolonged reactive astrocytosis and activated microgliosis (Bradford et al., 2010; Ehrlich, 2012)." },
    { pmid := 32444599, year := 2020, kind := .mechanistic, polarity := .supports, note := "Although heterozygous HD140Q KI mice showed mild neuropathologic changes, HTT aggregates and gliosis (increased Gfap) in HD KI mice have been repeatedly reported by different groups8,11,32,34–36." },
    { pmid := 34539348, year := 2021, kind := .review, polarity := .supports, note := "Moreover, these changes are largely reversed by lowering mutant Huntington protein specifically in astrocytes (Diaz-Castro et al., 2019) showing a direct effect of mutant protein on reactive astrogliosis and highlighting the potential for therapeutics targeting reactive astrocytes in HD." },
    { pmid := 34852742, year := 2022, kind := .review, polarity := .supports, note := "Astrocytes expressing mHtt exhibit many changes, such as astrogliosis, secretion of inflammatory factors, impaired glutamate and potassium homeostasis, mitochondrial dysfunction, and decreased cholesterol synthesis." },
    { pmid := 35740453, year := 2022, kind := .review, polarity := .supports, note := "In vitro, co-culturing striatal neurons with mHtt-expressing astrocytes resulted in neuronal death, while in vivo, expression of an N-terminal fragment of mHtt by astrocytes led to reduced GLT1 expression and HD pathology, including astrogliosis [289]." },
    { pmid := 38137552, year := 2023, kind := .review, polarity := .supports, note := "When CAG140 mice are 12 months old, they show reduced levels of DARPP32 in the striatum and gliosis in the cortex [103]." },
    { pmid := 38472255, year := 2024, kind := .review, polarity := .supports, note := "In other studies, mHTT in astrocytes caused astrogliosis and impaired BDNF release402 and glutamate uptake408, leading to striatal neuronal death when co-cultured with astrocytes409." },
    { pmid := 38505993, year := 2024, kind := .review, polarity := .supports, note := "This generates an elongated polyglutamine tract that causes mis-folding, aggregation and accumulation of protein in neurons and other cells in the striatum and cortex leading to neuronal loss, gliosis and brain atrophy [137]." },
    { pmid := 38594240, year := 2024, kind := .review, polarity := .supports, note := "Third, mutant HTT expression in microglial cells is sufficient to drive microgliosis and elicit neurodegeneration133." },
    { pmid := 40283130, year := 2025, kind := .review, polarity := .supports, note := "Starting from the expansion mutation, mHtt production and accumulation within neurons and beyond can trigger gliosis in the CNS." },
    { pmid := 41437984, year := 2025, kind := .review, polarity := .supports, note := "This model expresses the full-length human HTT with 226 CAG repeats under the control of the human HTT promoter (Shenoy et al., 2022). Analyses of the BAC226Q mice revealed an early onset of disease, characterized by progressive motor impairment and a gradual weight loss of 40 % by 11 months of age, leading to a shortened lifespan. These mice also exhibited cognitive deficits along with neuropathological changes in the striatum and cortex, including increased neuronal death, gliosis, atrophy, and the formation of mHTT aggregates in the brain." },
    { pmid := 41596533, year := 2026, kind := .review, polarity := .supports, note := "Regarding reactive phenotype, astrocytes expressing mHTT develop a progressive phenotype of reactive astrocytes." }
  ]

-- st_mediumSpinyNeuronDegeneration_gliosis: no sound quote, no statement.

def st_mediumSpinyNeuronDegeneration_hyperactivity : Statement where
  id := "st_mediumSpinyNeuronDegeneration_hyperactivity"
  text := "medium spiny neuron degeneration raises hyperactivity"
  claim := .effect s_mediumSpinyNeuronDegeneration .pos (.phenotype p_hyperactivity)
  evidence := [
    { pmid := 32547369, year := 2020, kind := .review, polarity := .supports, note := "On the simplest level, the locomotor hyperactivity induced by bilateral striatal lesions can be described as the removal of a tonic inhibitory control of the striatal downstream targets, exerted by the GABAergic striatal projection neurons." }
  ]

end BioLean.Diseases.HuntingtonDisease
