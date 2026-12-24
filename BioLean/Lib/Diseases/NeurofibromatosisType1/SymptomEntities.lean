import BioLean.Lib.Diseases.NeurofibromatosisType1

/-! Checklist symptoms the DisMech skeleton does not name, placed under a step by HPO's is_a hierarchy or by
anatomy (or by a person, `symptom_placement.HAND`). Rendered by `scripts/diseases/symptom_placement.py links`. Do not edit by hand. -/

namespace BioLean.Diseases.NeurofibromatosisType1

def v_contiguousGeneDeletionAt17q112 : Entity .variant := ⟨"BIOLEAN:neurofibromatosis_type_1.contiguous_gene_deletion_17q11_2", "Contiguous-Gene Deletion at 17q11.2"⟩
def p_nf1Vasculopathy : Entity .phenotype := ⟨"BIOLEAN:neurofibromatosis_type_1.vasculopathy", "NF1 vasculopathy"⟩
def p_dopaminergicDeficit : Entity .phenotype := ⟨"BIOLEAN:neurofibromatosis_type_1.dopaminergic_deficit", "Dopaminergic deficit"⟩
def p_tallStature : Entity .phenotype := ⟨"HP:0000098", "Tall stature"⟩
def p_hearingImpairment : Entity .phenotype := ⟨"HP:0000365", "Hearing impairment"⟩
def p_abnormalityOfVision : Entity .phenotype := ⟨"HP:0000504", "Abnormality of vision"⟩
def p_proptosis : Entity .phenotype := ⟨"HP:0000520", "Proptosis"⟩
def p_pectusExcavatum : Entity .phenotype := ⟨"HP:0000767", "Pectus excavatum"⟩
def p_hypertension : Entity .phenotype := ⟨"HP:0000822", "Hypertension"⟩
def p_cafeAuLaitSpot : Entity .phenotype := ⟨"HP:0000957", "Cafe-au-lait spot"⟩
def p_largeHands : Entity .phenotype := ⟨"HP:0001176", "Large hands"⟩
def p_intellectualDisability : Entity .phenotype := ⟨"HP:0001249", "Intellectual disability"⟩
def p_ataxia : Entity .phenotype := ⟨"HP:0001251", "Ataxia"⟩
def p_hypotonia : Entity .phenotype := ⟨"HP:0001252", "Hypotonia"⟩
def p_mildIntellectualDisability : Entity .phenotype := ⟨"HP:0001256", "Mild intellectual disability"⟩
def p_globalDevelopmentalDelay : Entity .phenotype := ⟨"HP:0001263", "Global developmental delay"⟩
def p_jointHypermobility : Entity .phenotype := ⟨"HP:0001382", "Joint hypermobility"⟩
def p_freckling : Entity .phenotype := ⟨"HP:0001480", "Freckling"⟩
def p_overgrowth : Entity .phenotype := ⟨"HP:0001548", "Overgrowth"⟩
def p_abnormalFacialShape : Entity .phenotype := ⟨"HP:0001999", "Abnormal facial shape"⟩
def p_headache : Entity .phenotype := ⟨"HP:0002315", "Headache"⟩
def p_memoryImpairment : Entity .phenotype := ⟨"HP:0002354", "Memory impairment"⟩
def p_paraparesis : Entity .phenotype := ⟨"HP:0002385", "Paraparesis"⟩
def p_aqueductalStenosis : Entity .phenotype := ⟨"HP:0002410", "Aqueductal stenosis"⟩
def p_skeletalDysplasia : Entity .phenotype := ⟨"HP:0002652", "Skeletal dysplasia"⟩
def p_recurrentFractures : Entity .phenotype := ⟨"HP:0002757", "Recurrent fractures"⟩
def p_genuValgum : Entity .phenotype := ⟨"HP:0002857", "Genu valgum"⟩
def p_slenderLongBone : Entity .phenotype := ⟨"HP:0003100", "Slender long bone"⟩
def p_paresthesia : Entity .phenotype := ⟨"HP:0003401", "Paresthesia"⟩
def p_symmetricSpinalNerveRootNeurofibromas : Entity .phenotype := ⟨"HP:0006851", "Symmetric spinal nerve root neurofibromas"⟩
def p_lowerLimbMuscleWeakness : Entity .phenotype := ⟨"HP:0007340", "Lower limb muscle weakness"⟩
def p_fewCafeAuLaitSpots : Entity .phenotype := ⟨"HP:0007429", "Few cafe-au-lait spots"⟩
def p_generalizedHyperpigmentation : Entity .phenotype := ⟨"HP:0007440", "Generalized hyperpigmentation"⟩
def p_astrocytoma : Entity .phenotype := ⟨"HP:0009592", "Astrocytoma"⟩
def p_glioma : Entity .phenotype := ⟨"HP:0009733", "Glioma"⟩
def p_spinalNeurofibroma : Entity .phenotype := ⟨"HP:0009735", "Spinal neurofibroma"⟩
def p_boneCyst : Entity .phenotype := ⟨"HP:0012062", "Bone cyst"⟩
def p_neurodevelopmentalDelay : Entity .phenotype := ⟨"HP:0012758", "Neurodevelopmental delay"⟩
def p_inguinalFreckling : Entity .phenotype := ⟨"HP:0030052", "Inguinal freckling"⟩
def p_subcutaneousNeurofibroma : Entity .phenotype := ⟨"HP:0100698", "Subcutaneous neurofibroma"⟩
def p_sphenoidWingDysplasia : Entity .phenotype := ⟨"HP:6001124", "Sphenoid wing dysplasia"⟩

end BioLean.Diseases.NeurofibromatosisType1
