import BioLean.Lib.Diseases.HemophiliaA

/-! Checklist symptoms the DisMech skeleton does not name, placed under a step by HPO's is_a hierarchy or by
anatomy (or by a person, `symptom_placement.HAND`). Rendered by `scripts/diseases/symptom_placement.py links`. Do not edit by hand. -/

namespace BioLean.Diseases.HemophiliaA

def p_gingivalBleeding : Entity .phenotype := ⟨"HP:0000225", "Gingival bleeding"⟩
def p_jointSwelling : Entity .phenotype := ⟨"HP:0001386", "Joint swelling"⟩
def p_subcutaneousHemorrhage : Entity .phenotype := ⟨"HP:0001933", "Subcutaneous hemorrhage"⟩
def p_persistentBleedingAfterTrauma : Entity .phenotype := ⟨"HP:0001934", "Persistent bleeding after trauma"⟩
def p_osteoarthritis : Entity .phenotype := ⟨"HP:0002758", "Osteoarthritis"⟩
def p_arthralgia : Entity .phenotype := ⟨"HP:0002829", "Arthralgia"⟩
def p_spontaneousHematomas : Entity .phenotype := ⟨"HP:0007420", "Spontaneous hematomas"⟩
def p_bleedingWithMinorOrNoTrauma : Entity .phenotype := ⟨"HP:0011889", "Bleeding with minor or no trauma"⟩
def p_prolongedBleedingFollowingProcedure : Entity .phenotype := ⟨"HP:0011890", "Prolonged bleeding following procedure"⟩
def p_muscleHemorrhage : Entity .phenotype := ⟨"HP:0040242", "Muscle hemorrhage"⟩

end BioLean.Diseases.HemophiliaA
