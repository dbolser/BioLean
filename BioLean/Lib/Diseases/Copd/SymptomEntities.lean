import BioLean.Lib.Diseases.Copd

/-! Checklist symptoms the DisMech skeleton does not name, placed under a step by HPO's is_a hierarchy or by
anatomy (or by a person, `symptom_placement.HAND`). Rendered by `scripts/diseases/symptom_placement.py links`. Do not edit by hand. -/

namespace BioLean.Diseases.Copd

def p_emphysema : Entity .phenotype := ⟨"HP:0002097", "Emphysema"⟩
def p_hemoptysis : Entity .phenotype := ⟨"HP:0002105", "Hemoptysis"⟩
def p_bronchiectasis : Entity .phenotype := ⟨"HP:0002110", "Bronchiectasis"⟩
def p_recurrentLowerRespiratoryTractInfections : Entity .phenotype := ⟨"HP:0002783", "Recurrent lower respiratory tract infections"⟩
def p_chronicBronchitis : Entity .phenotype := ⟨"HP:0004469", "Chronic bronchitis"⟩
def p_respiratoryTractInfection : Entity .phenotype := ⟨"HP:0011947", "Respiratory tract infection"⟩
def p_cough : Entity .phenotype := ⟨"HP:0012735", "Cough"⟩
def p_crackles : Entity .phenotype := ⟨"HP:0030830", "Crackles"⟩
def p_rhonchi : Entity .phenotype := ⟨"HP:0030831", "Rhonchi"⟩
def p_productiveCough : Entity .phenotype := ⟨"HP:0031245", "Productive cough"⟩

end BioLean.Diseases.Copd
