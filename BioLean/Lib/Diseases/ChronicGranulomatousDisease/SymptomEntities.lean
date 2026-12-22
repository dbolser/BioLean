import BioLean.Lib.Diseases.ChronicGranulomatousDisease

/-! Checklist symptoms the DisMech skeleton does not name, placed under a step by HPO's is_a hierarchy or by
anatomy (or by a person, `symptom_placement.HAND`). Rendered by `scripts/diseases/symptom_placement.py links`. Do not edit by hand. -/

namespace BioLean.Diseases.ChronicGranulomatousDisease

def p_alteredHaematopoiesis : Entity .phenotype := ⟨"BIOLEAN:chronic_granulomatous_disease.altered_haematopoiesis", "Altered haematopoiesis"⟩
def p_splenomegaly : Entity .phenotype := ⟨"HP:0001744", "Splenomegaly"⟩
def p_inflammationOfTheLargeIntestine : Entity .phenotype := ⟨"HP:0002037", "Inflammation of the large intestine"⟩
def p_recurrentRespiratoryInfections : Entity .phenotype := ⟨"HP:0002205", "Recurrent respiratory infections"⟩
def p_hepatomegaly : Entity .phenotype := ⟨"HP:0002240", "Hepatomegaly"⟩
def p_lymphadenopathy : Entity .phenotype := ⟨"HP:0002716", "Lymphadenopathy"⟩
def p_recurrentAspergillusInfection : Entity .phenotype := ⟨"HP:0002724", "Recurrent Aspergillus infection"⟩
def p_recurrentStaphylococcusAureusInfection : Entity .phenotype := ⟨"HP:0002726", "Recurrent Staphylococcus aureus infection"⟩
def p_recurrentEscherichiaColiInfection : Entity .phenotype := ⟨"HP:0002740", "Recurrent Escherichia coli infection"⟩
def p_recurrentSerratiaInfection : Entity .phenotype := ⟨"HP:0002741", "Recurrent Serratia infection"⟩
def p_recurrentKlebsiellaInfection : Entity .phenotype := ⟨"HP:0002742", "Recurrent Klebsiella infection"⟩
def p_recurrentBurkholderiaCepaciaInfection : Entity .phenotype := ⟨"HP:0002842", "Recurrent Burkholderia cepacia infection"⟩
def p_recurrentPneumonia : Entity .phenotype := ⟨"HP:0006532", "Recurrent pneumonia"⟩
def p_abscess : Entity .phenotype := ⟨"HP:0025615", "Abscess"⟩
def p_crohnSDisease : Entity .phenotype := ⟨"HP:0100280", "Crohn's disease"⟩
def p_cellulitis : Entity .phenotype := ⟨"HP:0100658", "Cellulitis"⟩

end BioLean.Diseases.ChronicGranulomatousDisease
