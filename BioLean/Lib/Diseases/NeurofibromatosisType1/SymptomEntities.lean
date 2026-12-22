import BioLean.Lib.Diseases.NeurofibromatosisType1

/-! Checklist symptoms the DisMech skeleton does not name, placed under a step by HPO's is_a hierarchy or by
anatomy (or by a person, `symptom_placement.HAND`). Rendered by `scripts/diseases/symptom_placement.py links`. Do not edit by hand. -/

namespace BioLean.Diseases.NeurofibromatosisType1

def p_abnormalityOfTheEye : Entity .phenotype := ⟨"HP:0000478", "Abnormality of the eye"⟩
def p_abnormalityOfTheNervousSystem : Entity .phenotype := ⟨"HP:0000707", "Abnormality of the nervous system"⟩
def p_pectusExcavatum : Entity .phenotype := ⟨"HP:0000767", "Pectus excavatum"⟩
def p_abnormalityOfTheSkeletalSystem : Entity .phenotype := ⟨"HP:0000924", "Abnormality of the skeletal system"⟩
def p_cafeAuLaitSpot : Entity .phenotype := ⟨"HP:0000957", "Cafe-au-lait spot"⟩
def p_intellectualDisability : Entity .phenotype := ⟨"HP:0001249", "Intellectual disability"⟩
def p_hypotonia : Entity .phenotype := ⟨"HP:0001252", "Hypotonia"⟩
def p_mildIntellectualDisability : Entity .phenotype := ⟨"HP:0001256", "Mild intellectual disability"⟩
def p_globalDevelopmentalDelay : Entity .phenotype := ⟨"HP:0001263", "Global developmental delay"⟩
def p_freckling : Entity .phenotype := ⟨"HP:0001480", "Freckling"⟩
def p_memoryImpairment : Entity .phenotype := ⟨"HP:0002354", "Memory impairment"⟩
def p_skeletalDysplasia : Entity .phenotype := ⟨"HP:0002652", "Skeletal dysplasia"⟩
def p_recurrentFractures : Entity .phenotype := ⟨"HP:0002757", "Recurrent fractures"⟩
def p_genuValgum : Entity .phenotype := ⟨"HP:0002857", "Genu valgum"⟩
def p_slenderLongBone : Entity .phenotype := ⟨"HP:0003100", "Slender long bone"⟩
def p_symmetricSpinalNerveRootNeurofibromas : Entity .phenotype := ⟨"HP:0006851", "Symmetric spinal nerve root neurofibromas"⟩
def p_fewCafeAuLaitSpots : Entity .phenotype := ⟨"HP:0007429", "Few cafe-au-lait spots"⟩
def p_generalizedHyperpigmentation : Entity .phenotype := ⟨"HP:0007440", "Generalized hyperpigmentation"⟩
def p_neoplasmOfTheSkin : Entity .phenotype := ⟨"HP:0008069", "Neoplasm of the skin"⟩
def p_astrocytoma : Entity .phenotype := ⟨"HP:0009592", "Astrocytoma"⟩
def p_glioma : Entity .phenotype := ⟨"HP:0009733", "Glioma"⟩
def p_spinalNeurofibroma : Entity .phenotype := ⟨"HP:0009735", "Spinal neurofibroma"⟩
def p_boneCyst : Entity .phenotype := ⟨"HP:0012062", "Bone cyst"⟩
def p_macule : Entity .phenotype := ⟨"HP:0012733", "Macule"⟩
def p_neurodevelopmentalDelay : Entity .phenotype := ⟨"HP:0012758", "Neurodevelopmental delay"⟩
def p_inguinalFreckling : Entity .phenotype := ⟨"HP:0030052", "Inguinal freckling"⟩
def p_subcutaneousNeurofibroma : Entity .phenotype := ⟨"HP:0100698", "Subcutaneous neurofibroma"⟩
def p_sphenoidWingDysplasia : Entity .phenotype := ⟨"HP:6001124", "Sphenoid wing dysplasia"⟩

end BioLean.Diseases.NeurofibromatosisType1
