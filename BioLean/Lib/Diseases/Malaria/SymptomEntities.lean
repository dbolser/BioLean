import BioLean.Lib.Diseases.Malaria

/-! Checklist symptoms the DisMech skeleton does not name, placed under a step by HPO's is_a hierarchy or by
anatomy (or by a person, `symptom_placement.HAND`). Rendered by `scripts/diseases/symptom_placement.py links`. Do not edit by hand. -/

namespace BioLean.Diseases.Malaria

def p_abnormalityOfBloodAndBloodFormingTissues : Entity .phenotype := ⟨"HP:0001871", "Abnormality of blood and blood-forming tissues"⟩
def p_acuteKidneyInjury : Entity .phenotype := ⟨"HP:0001919", "Acute kidney injury"⟩
def p_respiratoryDistress : Entity .phenotype := ⟨"HP:0002098", "Respiratory distress"⟩
def p_reducedConsciousness : Entity .phenotype := ⟨"HP:0004372", "Reduced consciousness"⟩

end BioLean.Diseases.Malaria
