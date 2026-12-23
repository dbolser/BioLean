import BioLean.Lib.Diseases.HuntingtonDisease

/-! Checklist symptoms the DisMech skeleton does not name, placed under a step by HPO's is_a hierarchy or by
anatomy (or by a person, `symptom_placement.HAND`). Rendered by `scripts/diseases/symptom_placement.py links`. Do not edit by hand. -/

namespace BioLean.Diseases.HuntingtonDisease

def p_cerebellarAtrophy : Entity .phenotype := ⟨"HP:0001272", "Cerebellar atrophy"⟩
def p_dementia : Entity .phenotype := ⟨"HP:0000726", "Dementia"⟩
def p_personalityChanges : Entity .phenotype := ⟨"HP:0000751", "Personality changes"⟩
def p_rigidity : Entity .phenotype := ⟨"HP:0002063", "Rigidity"⟩
def p_gaitAtaxia : Entity .phenotype := ⟨"HP:0002066", "Gait ataxia"⟩
def p_broadBasedGait : Entity .phenotype := ⟨"HP:0002136", "Broad-based gait"⟩
def p_abnormalCerebralWhiteMatterMorphology : Entity .phenotype := ⟨"HP:0002500", "Abnormal cerebral white matter morphology"⟩
def p_abnormalInvoluntaryEyeMovements : Entity .phenotype := ⟨"HP:0012547", "Abnormal involuntary eye movements"⟩

end BioLean.Diseases.HuntingtonDisease
