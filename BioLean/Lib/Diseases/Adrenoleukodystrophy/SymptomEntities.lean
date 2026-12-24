import BioLean.Lib.Diseases.Adrenoleukodystrophy

/-! Checklist symptoms the DisMech skeleton does not name, placed under a step by HPO's is_a hierarchy or by
anatomy (or by a person, `symptom_placement.HAND`). Rendered by `scripts/diseases/symptom_placement.py links`. Do not edit by hand. -/

namespace BioLean.Diseases.Adrenoleukodystrophy

def p_neurogenicBladder : Entity .phenotype := ⟨"HP:0000011", "Neurogenic bladder"⟩
def p_dementia : Entity .phenotype := ⟨"HP:0000726", "Dementia"⟩
def p_peripheralAxonalDegeneration : Entity .phenotype := ⟨"HP:0000764", "Peripheral axonal degeneration"⟩
def p_adrenocorticalAbnormality : Entity .phenotype := ⟨"HP:0000849", "Adrenocortical abnormality"⟩
def p_abnormalSkinPigmentation : Entity .phenotype := ⟨"HP:0001000", "Abnormal skin pigmentation"⟩
def p_spasticity : Entity .phenotype := ⟨"HP:0001257", "Spasticity"⟩
def p_spasticParaplegia : Entity .phenotype := ⟨"HP:0001258", "Spastic paraplegia"⟩
def p_mentalDeterioration : Entity .phenotype := ⟨"HP:0001268", "Mental deterioration"⟩
def p_hemiparesis : Entity .phenotype := ⟨"HP:0001269", "Hemiparesis"⟩
def p_gaitDisturbance : Entity .phenotype := ⟨"HP:0001288", "Gait disturbance"⟩
def p_spasticGait : Entity .phenotype := ⟨"HP:0002064", "Spastic gait"⟩
def p_neurodegeneration : Entity .phenotype := ⟨"HP:0002180", "Neurodegeneration"⟩
def p_incoordination : Entity .phenotype := ⟨"HP:0002311", "Incoordination"⟩
def p_paraparesis : Entity .phenotype := ⟨"HP:0002385", "Paraparesis"⟩
def p_abnormalPeriventricularWhiteMatterMorphology : Entity .phenotype := ⟨"HP:0002518", "Abnormal periventricular white matter morphology"⟩
def p_bowelIncontinence : Entity .phenotype := ⟨"HP:0002607", "Bowel incontinence"⟩
def p_distalSensoryImpairment : Entity .phenotype := ⟨"HP:0002936", "Distal sensory impairment"⟩
def p_increasedCirculatingACTHLevel : Entity .phenotype := ⟨"HP:0003154", "Increased circulating ACTH level"⟩
def p_somaticSensoryDysfunction : Entity .phenotype := ⟨"HP:0003474", "Somatic sensory dysfunction"⟩
def p_atrophyOfTheSpinalCord : Entity .phenotype := ⟨"HP:0006827", "Atrophy of the spinal cord"⟩
def p_impairedVibrationSensationAtAnkles : Entity .phenotype := ⟨"HP:0006938", "Impaired vibration sensation at ankles"⟩
def p_diffuseDemyelinationOfTheCerebralWhiteMatter : Entity .phenotype := ⟨"HP:0007162", "Diffuse demyelination of the cerebral white matter"⟩
def p_cerebralDysmyelination : Entity .phenotype := ⟨"HP:0007266", "Cerebral dysmyelination"⟩
def p_decreasedCirculatingCortisolLevel : Entity .phenotype := ⟨"HP:0008163", "Decreased circulating cortisol level"⟩
def p_primaryAdrenalInsufficiency : Entity .phenotype := ⟨"HP:0008207", "Primary adrenal insufficiency"⟩
def p_legMuscleStiffness : Entity .phenotype := ⟨"HP:0008969", "Leg muscle stiffness"⟩
def p_distalLowerLimbMuscleWeakness : Entity .phenotype := ⟨"HP:0009053", "Distal lower limb muscle weakness"⟩
def p_abnormalityOfAdrenalPhysiology : Entity .phenotype := ⟨"HP:0011733", "Abnormality of adrenal physiology"⟩
def p_fatigue : Entity .phenotype := ⟨"HP:0012378", "Fatigue"⟩
def p_abnormalityOfPeripheralNervousSystemElectrophysiology : Entity .phenotype := ⟨"HP:0030177", "Abnormality of peripheral nervous system electrophysiology"⟩
def p_impairedContinence : Entity .phenotype := ⟨"HP:0031064", "Impaired continence"⟩
def p_axonalDegeneration : Entity .phenotype := ⟨"HP:0040078", "Axonal degeneration"⟩
def p_erectileDysfunction : Entity .phenotype := ⟨"HP:0100639", "Erectile dysfunction"⟩
def p_lipHyperpigmentation : Entity .phenotype := ⟨"HP:0100816", "Lip hyperpigmentation"⟩

end BioLean.Diseases.Adrenoleukodystrophy
