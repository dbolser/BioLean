import BioLean.Lib.Diseases.CysticFibrosis

/-! Checklist symptoms the DisMech skeleton does not name, placed under a step by HPO's is_a hierarchy or by
anatomy (or by a person, `symptom_placement.HAND`). Rendered by `scripts/diseases/symptom_placement.py links`. Do not edit by hand. -/

namespace BioLean.Diseases.CysticFibrosis

def p_diarrhea : Entity .phenotype := ⟨"HP:0002014", "Diarrhea"⟩
def p_hypercalciuria : Entity .phenotype := ⟨"HP:0002150", "Hypercalciuria"⟩
def p_chronicLungDisease : Entity .phenotype := ⟨"HP:0006528", "Chronic lung disease"⟩
def p_recurrentPneumonia : Entity .phenotype := ⟨"HP:0006532", "Recurrent pneumonia"⟩
def p_recurrentBronchopulmonaryInfections : Entity .phenotype := ⟨"HP:0006538", "Recurrent bronchopulmonary infections"⟩
def p_elevatedSweatChloride : Entity .phenotype := ⟨"HP:0012236", "Elevated sweat chloride"⟩
def p_reducedForcedExpiratoryVolumeInOneSecond : Entity .phenotype := ⟨"HP:0032342", "Reduced forced expiratory volume in one second"⟩
def p_decreasedForcedExpiratoryFlow2575 : Entity .phenotype := ⟨"HP:0032359", "Decreased forced expiratory flow 25-75%"⟩
def p_clubbingOfFingers : Entity .phenotype := ⟨"HP:0100759", "Clubbing of fingers"⟩
def p_hyperpolarizedTransepithelialNasalPotentialDifference : Entity .phenotype := ⟨"HP:6000100", "Hyperpolarized transepithelial nasal potential difference"⟩
def p_saltyTastingSkin : Entity .phenotype := ⟨"HP:6000725", "Salty tasting skin"⟩

end BioLean.Diseases.CysticFibrosis
