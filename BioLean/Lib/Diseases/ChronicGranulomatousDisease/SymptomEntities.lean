import BioLean.Lib.Diseases.ChronicGranulomatousDisease

/-! Checklist symptoms the DisMech skeleton does not name, placed under a step by HPO's is_a hierarchy or by
anatomy (or by a person, `symptom_placement.HAND`). Rendered by `scripts/diseases/symptom_placement.py links`. Do not edit by hand. -/

namespace BioLean.Diseases.ChronicGranulomatousDisease

def p_alteredHaematopoiesis : Entity .phenotype := ⟨"BIOLEAN:chronic_granulomatous_disease.altered_haematopoiesis", "Altered haematopoiesis"⟩
def p_sinusitis : Entity .phenotype := ⟨"HP:0000246", "Sinusitis"⟩
def p_otitisMedia : Entity .phenotype := ⟨"HP:0000388", "Otitis media"⟩
def p_ascites : Entity .phenotype := ⟨"HP:0001541", "Ascites"⟩
def p_splenomegaly : Entity .phenotype := ⟨"HP:0001744", "Splenomegaly"⟩
def p_fever : Entity .phenotype := ⟨"HP:0001945", "Fever"⟩
def p_diarrhea : Entity .phenotype := ⟨"HP:0002014", "Diarrhea"⟩
def p_abdominalPain : Entity .phenotype := ⟨"HP:0002027", "Abdominal pain"⟩
def p_inflammationOfTheLargeIntestine : Entity .phenotype := ⟨"HP:0002037", "Inflammation of the large intestine"⟩
def p_pleuralEffusion : Entity .phenotype := ⟨"HP:0002202", "Pleural effusion"⟩
def p_recurrentRespiratoryInfections : Entity .phenotype := ⟨"HP:0002205", "Recurrent respiratory infections"⟩
def p_hepatomegaly : Entity .phenotype := ⟨"HP:0002240", "Hepatomegaly"⟩
def p_lymphadenopathy : Entity .phenotype := ⟨"HP:0002716", "Lymphadenopathy"⟩
def p_recurrentAspergillusInfection : Entity .phenotype := ⟨"HP:0002724", "Recurrent Aspergillus infection"⟩
def p_recurrentStaphylococcusAureusInfection : Entity .phenotype := ⟨"HP:0002726", "Recurrent Staphylococcus aureus infection"⟩
def p_recurrentEscherichiaColiInfection : Entity .phenotype := ⟨"HP:0002740", "Recurrent Escherichia coli infection"⟩
def p_recurrentSerratiaInfection : Entity .phenotype := ⟨"HP:0002741", "Recurrent Serratia infection"⟩
def p_recurrentKlebsiellaInfection : Entity .phenotype := ⟨"HP:0002742", "Recurrent Klebsiella infection"⟩
def p_recurrentBurkholderiaCepaciaInfection : Entity .phenotype := ⟨"HP:0002842", "Recurrent Burkholderia cepacia infection"⟩
def p_elevatedErythrocyteSedimentationRate : Entity .phenotype := ⟨"HP:0003565", "Elevated erythrocyte sedimentation rate"⟩
def p_shortStature : Entity .phenotype := ⟨"HP:0004322", "Short stature"⟩
def p_anoperinealFistula : Entity .phenotype := ⟨"HP:0005218", "Anoperineal fistula"⟩
def p_rectalAbscess : Entity .phenotype := ⟨"HP:0005224", "Rectal abscess"⟩
def p_recurrentPneumonia : Entity .phenotype := ⟨"HP:0006532", "Recurrent pneumonia"⟩
def p_recurrentAphthousStomatitis : Entity .phenotype := ⟨"HP:0011107", "Recurrent aphthous stomatitis"⟩
def p_recurrentSinusitis : Entity .phenotype := ⟨"HP:0011108", "Recurrent sinusitis"⟩
def p_recurrentTonsillitis : Entity .phenotype := ⟨"HP:0011110", "Recurrent tonsillitis"⟩
def p_elevatedCirculatingCReactiveProteinConcentration : Entity .phenotype := ⟨"HP:0011227", "Elevated circulating C-reactive protein concentration"⟩
def p_cervicalLymphadenopathy : Entity .phenotype := ⟨"HP:0025289", "Cervical lymphadenopathy"⟩
def p_abscess : Entity .phenotype := ⟨"HP:0025615", "Abscess"⟩
def p_pulmonaryNodule : Entity .phenotype := ⟨"HP:0033608", "Pulmonary nodule"⟩
def p_axillaryLymphadenopathy : Entity .phenotype := ⟨"HP:0034752", "Axillary lymphadenopathy"⟩
def p_crohnSDisease : Entity .phenotype := ⟨"HP:0100280", "Crohn's disease"⟩
def p_cellulitis : Entity .phenotype := ⟨"HP:0100658", "Cellulitis"⟩
def p_mediastinalLymphadenopathy : Entity .phenotype := ⟨"HP:0100721", "Mediastinal lymphadenopathy"⟩
def p_atelectasis : Entity .phenotype := ⟨"HP:0100750", "Atelectasis"⟩

end BioLean.Diseases.ChronicGranulomatousDisease
