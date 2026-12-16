import BioLean.Lib.Diseases.SickleCellDisease

/-! Checklist symptoms the DisMech skeleton does not name, placed under a step by HPO's is_a hierarchy or by
anatomy (or by a person, `symptom_placement.HAND`). Rendered by `scripts/diseases/symptom_placement.py links`. Do not edit by hand. -/

namespace BioLean.Diseases.SickleCellDisease

def p_renalInsufficiency : Entity .phenotype := ⟨"HP:0000083", "Renal insufficiency"⟩
def p_hematuria : Entity .phenotype := ⟨"HP:0000790", "Hematuria"⟩
def p_hypertension : Entity .phenotype := ⟨"HP:0000822", "Hypertension"⟩
def p_stroke_2 : Entity .phenotype := ⟨"HP:0001297", "Stroke"⟩
def p_cardiomegaly : Entity .phenotype := ⟨"HP:0001640", "Cardiomegaly"⟩
def p_hemolyticAnemia : Entity .phenotype := ⟨"HP:0001878", "Hemolytic anemia"⟩
def p_ironDeficiencyAnemia : Entity .phenotype := ⟨"HP:0001891", "Iron deficiency anemia"⟩
def p_increasedTotalLeukocyteCount : Entity .phenotype := ⟨"HP:0001974", "Increased total leukocyte count"⟩
def p_abdominalPain : Entity .phenotype := ⟨"HP:0002027", "Abdominal pain"⟩
def p_hepatomegaly : Entity .phenotype := ⟨"HP:0002240", "Hepatomegaly"⟩
def p_recurrentBacterialInfections : Entity .phenotype := ⟨"HP:0002718", "Recurrent bacterial infections"⟩
def p_increasedRedCellSicklingTendency : Entity .phenotype := ⟨"HP:0008346", "Increased red cell sickling tendency"⟩
def p_targetCells : Entity .phenotype := ⟨"HP:0034280", "Target cells"⟩

end BioLean.Diseases.SickleCellDisease
