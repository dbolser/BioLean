import BioLean.Lib.Diseases.RettSyndrome

/-! Checklist symptoms the DisMech skeleton does not name, placed under a step by HPO's is_a hierarchy or by
anatomy (or by a person, `symptom_placement.HAND`). Rendered by `scripts/diseases/symptom_placement.py links`. Do not edit by hand. -/

namespace BioLean.Diseases.RettSyndrome

def p_dopaminergicDeficit : Entity .phenotype := ⟨"BIOLEAN:rett_syndrome.dopaminergic_deficit", "Dopaminergic deficit"⟩
def p_progressiveMicrocephaly : Entity .phenotype := ⟨"HP:0000253", "Progressive microcephaly"⟩
def p_motorStereotypy : Entity .phenotype := ⟨"HP:0000733", "Motor stereotypy"⟩
def p_dystonia : Entity .phenotype := ⟨"HP:0001332", "Dystonia"⟩
def p_growthDelay : Entity .phenotype := ⟨"HP:0001510", "Growth delay"⟩
def p_gastroesophagealReflux : Entity .phenotype := ⟨"HP:0002020", "Gastroesophageal reflux"⟩
def p_gaitAtaxia : Entity .phenotype := ⟨"HP:0002066", "Gait ataxia"⟩
def p_bradykinesia : Entity .phenotype := ⟨"HP:0002067", "Bradykinesia"⟩
def p_apnea : Entity .phenotype := ⟨"HP:0002104", "Apnea"⟩
def p_cerebralCorticalAtrophy : Entity .phenotype := ⟨"HP:0002120", "Cerebral cortical atrophy"⟩
def p_profoundIntellectualDisability : Entity .phenotype := ⟨"HP:0002187", "Profound intellectual disability"⟩
def p_motorDeterioration : Entity .phenotype := ⟨"HP:0002333", "Motor deterioration"⟩
def p_eegAbnormality : Entity .phenotype := ⟨"HP:0002353", "EEG abnormality"⟩
def p_kyphosis : Entity .phenotype := ⟨"HP:0002808", "Kyphosis"⟩
def p_skeletalMuscleAtrophy : Entity .phenotype := ⟨"HP:0003202", "Skeletal muscle atrophy"⟩
def p_shortStature : Entity .phenotype := ⟨"HP:0004322", "Short stature"⟩
def p_intermittentHyperventilation : Entity .phenotype := ⟨"HP:0004879", "Intermittent hyperventilation"⟩
def p_prolongedQTcInterval : Entity .phenotype := ⟨"HP:0005184", "Prolonged QTc interval"⟩
def p_gaitApraxia : Entity .phenotype := ⟨"HP:0010521", "Gait apraxia"⟩
def p_lossOfAcquiredPurposefulHandSkills : Entity .phenotype := ⟨"HP:6001482", "Loss of acquired purposeful hand skills"⟩
def p_lossOfAcquiredSpokenLanguage : Entity .phenotype := ⟨"HP:6001483", "Loss of acquired spoken language"⟩

end BioLean.Diseases.RettSyndrome
