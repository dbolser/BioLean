import BioLean
import BioLean.Lib.Diseases.HuntingtonDisease.SymptomEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/huntington_disease/symptoms/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.HuntingtonDisease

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

-- st_mediumSpinyNeuronDegeneration_broadBasedGait: no sound quote, no statement.

def st_chorea_broadBasedGait : Statement where
  id := "st_chorea_broadBasedGait"
  text := "chorea raises broad-based gait"
  claim := .effect p_chorea .pos (.phenotype p_broadBasedGait)
  evidence := [
    { pmid := 29670796, year := 2018, kind := .observational, polarity := .supports, note := "The wide-based gait observed is a classical presentation of chorea in HD, but it is also similar to the one caused by cerebellar ataxia [14]." }
  ]

def st_httCAGRepeatExpansion_abnormalCerebralWhiteMatterMorphology : Statement where
  id := "st_httCAGRepeatExpansion_abnormalCerebralWhiteMatterMorphology"
  text := "htt cag repeat expansion raises abnormal cerebral white matter morphology"
  claim := .effect s_httCAGRepeatExpansion .pos (.phenotype p_abnormalCerebralWhiteMatterMorphology)
  evidence := [
    { pmid := 40748199, year := 2025, kind := .observational, polarity := .supports, note := "Huntington's disease (HD) is a progressive neurodegenerative disorder caused by cytosine-adenine-guanine repeat expansion in the huntingtin (HTT) gene, leading to widespread brain atrophy and white matter degeneration." }
  ]

def st_transcriptionalDysregulation_abnormalCerebralWhiteMatterMorphology : Statement where
  id := "st_transcriptionalDysregulation_abnormalCerebralWhiteMatterMorphology"
  text := "transcriptional dysregulation raises abnormal cerebral white matter morphology"
  claim := .effect s_transcriptionalDysregulation .pos (.phenotype p_abnormalCerebralWhiteMatterMorphology)
  evidence := [
    { pmid := 40772422, year := 2025, kind := .review, polarity := .supports, note := "Recent work suggests that mutant huntingtin (mHTT), the protein responsible for HD, disrupts oligodendrocyte function through multiple mechanisms (detailed below) including transcriptional and epigenetic dysregulation. These disruptions impair the expression of myelin genes, leading to early white matter abnormalities observed in both persons with HD (PwHD) and models of the disease." }
  ]

-- st_mediumSpinyNeuronDegeneration_abnormalInvoluntaryEyeMovements: no sound quote, no statement.

end BioLean.Diseases.HuntingtonDisease
