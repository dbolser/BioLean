import BioLean.Lib.Diseases.DuchenneMuscularDystrophy

/-! Checklist symptoms the DisMech skeleton does not name, placed under a step by HPO's is_a hierarchy or by
anatomy (or by a person, `symptom_placement.HAND`). Rendered by `scripts/diseases/symptom_placement.py links`. Do not edit by hand. -/

namespace BioLean.Diseases.DuchenneMuscularDystrophy

def p_hypotonia : Entity .phenotype := ⟨"HP:0001252", "Hypotonia"⟩
def p_mildIntellectualDisability : Entity .phenotype := ⟨"HP:0001256", "Mild intellectual disability"⟩
def p_hyporeflexia : Entity .phenotype := ⟨"HP:0001265", "Hyporeflexia"⟩
def p_congestiveHeartFailure : Entity .phenotype := ⟨"HP:0001635", "Congestive heart failure"⟩
def p_achillesTendonContracture : Entity .phenotype := ⟨"HP:0001771", "Achilles tendon contracture"⟩
def p_restrictiveVentilatoryDefect : Entity .phenotype := ⟨"HP:0002091", "Restrictive ventilatory defect"⟩
def p_delayedGrossMotorDevelopment : Entity .phenotype := ⟨"HP:0002194", "Delayed gross motor development"⟩
def p_respiratoryInsufficiencyDueToMuscleWeakness : Entity .phenotype := ⟨"HP:0002747", "Respiratory insufficiency due to muscle weakness"⟩
def p_hypoventilation : Entity .phenotype := ⟨"HP:0002791", "Hypoventilation"⟩
def p_obstructiveSleepApnea : Entity .phenotype := ⟨"HP:0002870", "Obstructive sleep apnea"⟩
def p_respiratoryFailure : Entity .phenotype := ⟨"HP:0002878", "Respiratory failure"⟩
def p_hamstringContractures : Entity .phenotype := ⟨"HP:0003089", "Hamstring contractures"⟩
def p_abnormalEKG : Entity .phenotype := ⟨"HP:0003115", "Abnormal EKG"⟩
def p_hyperlordosis : Entity .phenotype := ⟨"HP:0003307", "Hyperlordosis"⟩
def p_difficultyClimbingStairs : Entity .phenotype := ⟨"HP:0003551", "Difficulty climbing stairs"⟩
def p_kneeFlexionContracture : Entity .phenotype := ⟨"HP:0006380", "Knee flexion contracture"⟩
def p_calfMuscleHypertrophy : Entity .phenotype := ⟨"HP:0008981", "Calf muscle hypertrophy"⟩
def p_arrhythmia : Entity .phenotype := ⟨"HP:0011675", "Arrhythmia"⟩
def p_tipToeGait : Entity .phenotype := ⟨"HP:0030051", "Tip-toe gait"⟩

end BioLean.Diseases.DuchenneMuscularDystrophy
