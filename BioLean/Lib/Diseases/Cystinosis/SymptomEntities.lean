import BioLean.Lib.Diseases.Cystinosis

/-! Checklist symptoms the DisMech skeleton does not name, placed under a step by HPO's is_a hierarchy or by
anatomy (or by a person, `symptom_placement.HAND`). Rendered by `scripts/diseases/symptom_placement.py links`. Do not edit by hand. -/

namespace BioLean.Diseases.Cystinosis

def p_maleHypogonadism : Entity .phenotype := ⟨"HP:0000026", "Male hypogonadism"⟩
def p_polyuria : Entity .phenotype := ⟨"HP:0000103", "Polyuria"⟩
def p_proximalTubulopathy : Entity .phenotype := ⟨"HP:0000114", "Proximal tubulopathy"⟩
def p_abnormalCorneaMorphology : Entity .phenotype := ⟨"HP:0000481", "Abnormal cornea morphology"⟩
def p_recurrentCornealErosions : Entity .phenotype := ⟨"HP:0000495", "Recurrent corneal erosions"⟩
def p_cornealCrystals : Entity .phenotype := ⟨"HP:0000531", "Corneal crystals"⟩
def p_pigmentaryRetinopathy : Entity .phenotype := ⟨"HP:0000580", "Pigmentary retinopathy"⟩
def p_blindness : Entity .phenotype := ⟨"HP:0000618", "Blindness"⟩
def p_hematuria : Entity .phenotype := ⟨"HP:0000790", "Hematuria"⟩
def p_diabetesMellitus : Entity .phenotype := ⟨"HP:0000819", "Diabetes mellitus"⟩
def p_rachiticRosary : Entity .phenotype := ⟨"HP:0000897", "Rachitic rosary"⟩
def p_hypohidrosis : Entity .phenotype := ⟨"HP:0000966", "Hypohidrosis"⟩
def p_hypopigmentationOfTheSkin : Entity .phenotype := ⟨"HP:0001010", "Hypopigmentation of the skin"⟩
def p_globalDevelopmentalDelay : Entity .phenotype := ⟨"HP:0001263", "Global developmental delay"⟩
def p_growthAbnormality : Entity .phenotype := ⟨"HP:0001507", "Growth abnormality"⟩
def p_failureToThriveInInfancy : Entity .phenotype := ⟨"HP:0001531", "Failure to thrive in infancy"⟩
def p_weightLoss : Entity .phenotype := ⟨"HP:0001824", "Weight loss"⟩
def p_acidosis : Entity .phenotype := ⟨"HP:0001941", "Acidosis"⟩
def p_abnormalTubulointerstitialMorphology : Entity .phenotype := ⟨"HP:0001969", "Abnormal tubulointerstitial morphology"⟩
def p_frontalBossing : Entity .phenotype := ⟨"HP:0002007", "Frontal bossing"⟩
def p_cerebralAtrophy : Entity .phenotype := ⟨"HP:0002059", "Cerebral atrophy"⟩
def p_progressiveNeurologicDeterioration : Entity .phenotype := ⟨"HP:0002344", "Progressive neurologic deterioration"⟩
def p_genuValgum : Entity .phenotype := ⟨"HP:0002857", "Genu valgum"⟩
def p_generalizedAminoaciduria : Entity .phenotype := ⟨"HP:0002909", "Generalized aminoaciduria"⟩
def p_hypomagnesemia : Entity .phenotype := ⟨"HP:0002917", "Hypomagnesemia"⟩
def p_abnormalityOfThyroidPhysiology : Entity .phenotype := ⟨"HP:0002926", "Abnormality of thyroid physiology"⟩
def p_metaphysealWidening : Entity .phenotype := ⟨"HP:0003016", "Metaphyseal widening"⟩
def p_abnormalCirculatingElectrolyteConcentration : Entity .phenotype := ⟨"HP:0003111", "Abnormal circulating electrolyte concentration"⟩
def p_lowMolecularWeightProteinuria : Entity .phenotype := ⟨"HP:0003126", "Low-molecular-weight proteinuria"⟩
def p_skeletalMuscleAtrophy : Entity .phenotype := ⟨"HP:0003202", "Skeletal muscle atrophy"⟩
def p_maleInfertility : Entity .phenotype := ⟨"HP:0003251", "Male infertility"⟩
def p_stage5ChronicKidneyDisease : Entity .phenotype := ⟨"HP:0003774", "Stage 5 chronic kidney disease"⟩
def p_episodicMetabolicAcidosis : Entity .phenotype := ⟨"HP:0004911", "Episodic metabolic acidosis"⟩
def p_hypophosphatemicRickets : Entity .phenotype := ⟨"HP:0004912", "Hypophosphatemic rickets"⟩
def p_hyperchloremicMetabolicAcidosis : Entity .phenotype := ⟨"HP:0004918", "Hyperchloremic metabolic acidosis"⟩
def p_hypopigmentationOfHair : Entity .phenotype := ⟨"HP:0005599", "Hypopigmentation of hair"⟩
def p_reducedVisualAcuity : Entity .phenotype := ⟨"HP:0007663", "Reduced visual acuity"⟩
def p_retinalPigmentEpithelialMottling : Entity .phenotype := ⟨"HP:0007814", "Retinal pigment epithelial mottling"⟩
def p_medullaryNephrocalcinosis : Entity .phenotype := ⟨"HP:0012408", "Medullary nephrocalcinosis"⟩
def p_oralMotorHypotonia : Entity .phenotype := ⟨"HP:0030190", "Oral motor hypotonia"⟩
def p_abnormalCirculatingVitaminDConcentration : Entity .phenotype := ⟨"HP:0100511", "Abnormal circulating vitamin D concentration"⟩
def p_ocularPain : Entity .phenotype := ⟨"HP:0200026", "Ocular pain"⟩
def p_cystineNephrolithiasis : Entity .phenotype := ⟨"HP:6001031", "Cystine nephrolithiasis"⟩
def p_hepaticCystineAccumulation : Entity .phenotype := ⟨"HP:6001032", "Hepatic cystine accumulation"⟩
def p_boneMarrowCystineAccumulation : Entity .phenotype := ⟨"HP:6001033", "Bone marrow cystine accumulation"⟩

end BioLean.Diseases.Cystinosis
