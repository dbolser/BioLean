import BioLean.Lib.Diseases.FriedreichAtaxia

/-! Checklist symptoms the DisMech skeleton does not name, placed under a step by HPO's is_a hierarchy or by
anatomy (or by a person, `symptom_placement.HAND`). Rendered by `scripts/diseases/symptom_placement.py links`. Do not edit by hand. -/

namespace BioLean.Diseases.FriedreichAtaxia

def p_sensoryNeuropathy : Entity .phenotype := ⟨"HP:0000763", "Sensory neuropathy"⟩
def p_visualFieldDefect : Entity .phenotype := ⟨"HP:0001123", "Visual field defect"⟩
def p_dysmetria : Entity .phenotype := ⟨"HP:0001310", "Dysmetria"⟩
def p_diminishedDeepTendonReflex : Entity .phenotype := ⟨"HP:0001315", "Diminished deep tendon reflex"⟩
def p_abnormalityOfTheCardiovascularSystem : Entity .phenotype := ⟨"HP:0001626", "Abnormality of the cardiovascular system"⟩
def p_congestiveHeartFailure : Entity .phenotype := ⟨"HP:0001635", "Congestive heart failure"⟩
def p_cardiomyopathy : Entity .phenotype := ⟨"HP:0001638", "Cardiomyopathy"⟩
def p_muscularSubvalvularAorticStenosis : Entity .phenotype := ⟨"HP:0001691", "Muscular subvalvular aortic stenosis"⟩
def p_abnormalFootMorphology : Entity .phenotype := ⟨"HP:0001760", "Abnormal foot morphology"⟩
def p_hammertoe : Entity .phenotype := ⟨"HP:0001765", "Hammertoe"⟩
def p_diabeticKetoacidosis : Entity .phenotype := ⟨"HP:0001953", "Diabetic ketoacidosis"⟩
def p_gaitAtaxia : Entity .phenotype := ⟨"HP:0002066", "Gait ataxia"⟩
def p_limbAtaxia : Entity .phenotype := ⟨"HP:0002070", "Limb ataxia"⟩
def p_intentionTremor : Entity .phenotype := ⟨"HP:0002080", "Intention tremor"⟩
def p_gaitImbalance : Entity .phenotype := ⟨"HP:0002141", "Gait imbalance"⟩
def p_clumsiness : Entity .phenotype := ⟨"HP:0002312", "Clumsiness"⟩
def p_falls : Entity .phenotype := ⟨"HP:0002527", "Falls"⟩
def p_abnormalEKG : Entity .phenotype := ⟨"HP:0003115", "Abnormal EKG"⟩
def p_abnormalityOfPeripheralNerveConduction : Entity .phenotype := ⟨"HP:0003134", "Abnormality of peripheral nerve conduction"⟩
def p_sensoryAxonalNeuropathy : Entity .phenotype := ⟨"HP:0003390", "Sensory axonal neuropathy"⟩
def p_decreasedSensoryNerveConductionVelocity : Entity .phenotype := ⟨"HP:0003448", "Decreased sensory nerve conduction velocity"⟩
def p_concentricHypertrophicCardiomyopathy : Entity .phenotype := ⟨"HP:0005157", "Concentric hypertrophic cardiomyopathy"⟩
def p_poorFineMotorCoordination : Entity .phenotype := ⟨"HP:0007010", "Poor fine motor coordination"⟩
def p_decreasedAmplitudeOfSensoryActionPotentials : Entity .phenotype := ⟨"HP:0007078", "Decreased amplitude of sensory action potentials"⟩
def p_cervicalSpinalCordAtrophy : Entity .phenotype := ⟨"HP:0010873", "Cervical spinal cord atrophy"⟩
def p_abnormalSpinalCordDorsalColumnMorphology : Entity .phenotype := ⟨"HP:0011397", "Abnormal spinal cord dorsal column morphology"⟩

end BioLean.Diseases.FriedreichAtaxia
