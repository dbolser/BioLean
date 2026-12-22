import BioLean.Lib.Diseases.SmithMagenisSyndrome

/-! Checklist symptoms the DisMech skeleton does not name, placed under a step by HPO's is_a hierarchy or by
anatomy (or by a person, `symptom_placement.HAND`). Rendered by `scripts/diseases/symptom_placement.py links`. Do not edit by hand. -/

namespace BioLean.Diseases.SmithMagenisSyndrome

def p_hypertelorism : Entity .phenotype := ⟨"HP:0000316", "Hypertelorism"⟩
def p_chronicOtitisMedia : Entity .phenotype := ⟨"HP:0000389", "Chronic otitis media"⟩
def p_recurrentOtitisMedia : Entity .phenotype := ⟨"HP:0000403", "Recurrent otitis media"⟩
def p_conductiveHearingImpairment : Entity .phenotype := ⟨"HP:0000405", "Conductive hearing impairment"⟩
def p_microcornea : Entity .phenotype := ⟨"HP:0000482", "Microcornea"⟩
def p_strabismus : Entity .phenotype := ⟨"HP:0000486", "Strabismus"⟩
def p_deeplySetEye : Entity .phenotype := ⟨"HP:0000490", "Deeply set eye"⟩
def p_myopia : Entity .phenotype := ⟨"HP:0000545", "Myopia"⟩
def p_atypicalBehavior : Entity .phenotype := ⟨"HP:0000708", "Atypical behavior"⟩
def p_selfMutilation : Entity .phenotype := ⟨"HP:0000742", "Self-mutilation"⟩
def p_abnormalityOfTheThyroidGland : Entity .phenotype := ⟨"HP:0000820", "Abnormality of the thyroid gland"⟩
def p_hypotonia : Entity .phenotype := ⟨"HP:0001252", "Hypotonia"⟩
def p_motorDelay : Entity .phenotype := ⟨"HP:0001270", "Motor delay"⟩
def p_truncalObesity : Entity .phenotype := ⟨"HP:0001956", "Truncal obesity"⟩
def p_generalizedNonMotorAbsenceSeizure : Entity .phenotype := ⟨"HP:0002121", "Generalized non-motor (absence) seizure"⟩
def p_hypertriglyceridemia : Entity .phenotype := ⟨"HP:0002155", "Hypertriglyceridemia"⟩
def p_abnormalSpeechPattern : Entity .phenotype := ⟨"HP:0002167", "Abnormal speech pattern"⟩
def p_abnormalityOfTheImmuneSystem : Entity .phenotype := ⟨"HP:0002715", "Abnormality of the immune system"⟩
def p_shortStature : Entity .phenotype := ⟨"HP:0004322", "Short stature"⟩
def p_increasedBodyWeight : Entity .phenotype := ⟨"HP:0004324", "Increased body weight"⟩
def p_sleepWakeCycleDisturbance : Entity .phenotype := ⟨"HP:0006979", "Sleep-wake cycle disturbance"⟩
def p_attentionDeficitHyperactivityDisorder : Entity .phenotype := ⟨"HP:0007018", "Attention deficit hyperactivity disorder"⟩
def p_abnormalMiddleEarMorphology : Entity .phenotype := ⟨"HP:0008609", "Abnormal middle ear morphology"⟩
def p_peripheralNeuropathy : Entity .phenotype := ⟨"HP:0009830", "Peripheral neuropathy"⟩
def p_mildGlobalDevelopmentalDelay : Entity .phenotype := ⟨"HP:0011342", "Mild global developmental delay"⟩
def p_midfaceRetrusion : Entity .phenotype := ⟨"HP:0011800", "Midface retrusion"⟩
def p_headBanging : Entity .phenotype := ⟨"HP:0012168", "Head-banging"⟩
def p_abnormalCardiovascularSystemMorphology : Entity .phenotype := ⟨"HP:0030680", "Abnormal cardiovascular system morphology"⟩
def p_sleepWakeInversion : Entity .phenotype := ⟨"HP:0031849", "Sleep-wake inversion"⟩
def p_selfHugging : Entity .phenotype := ⟨"HP:0032521", "Self hugging"⟩
def p_cognitiveImpairment : Entity .phenotype := ⟨"HP:0100543", "Cognitive impairment"⟩
def p_impulsivity : Entity .phenotype := ⟨"HP:0100710", "Impulsivity"⟩
def p_shortREMSleep : Entity .phenotype := ⟨"HP:5200360", "Short REM sleep"⟩

end BioLean.Diseases.SmithMagenisSyndrome
