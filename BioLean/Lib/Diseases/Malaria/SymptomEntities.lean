import BioLean.Lib.Diseases.Malaria

/-! Checklist symptoms the DisMech skeleton does not name, placed under a step by HPO's is_a hierarchy or by
anatomy (or by a person, `symptom_placement.HAND`). Rendered by `scripts/diseases/symptom_placement.py links`. Do not edit by hand. -/

namespace BioLean.Diseases.Malaria

def p_abnormalityOfBloodAndBloodFormingTissues : Entity .phenotype := ⟨"HP:0001871", "Abnormality of blood and blood-forming tissues"⟩
def p_acuteKidneyInjury : Entity .phenotype := ⟨"HP:0001919", "Acute kidney injury"⟩
def p_morphologicalCentralNervousSystemAbnormality : Entity .phenotype := ⟨"HP:0002011", "Morphological central nervous system abnormality"⟩
def p_nauseaAndVomiting : Entity .phenotype := ⟨"HP:0002017", "Nausea and vomiting"⟩
def p_respiratoryDistress : Entity .phenotype := ⟨"HP:0002098", "Respiratory distress"⟩
def p_gaitImbalance : Entity .phenotype := ⟨"HP:0002141", "Gait imbalance"⟩
def p_hyperbilirubinemia : Entity .phenotype := ⟨"HP:0002904", "Hyperbilirubinemia"⟩
def p_reducedConsciousness : Entity .phenotype := ⟨"HP:0004372", "Reduced consciousness"⟩
def p_elevatedCirculatingCReactiveProteinConcentration : Entity .phenotype := ⟨"HP:0011227", "Elevated circulating C-reactive protein concentration"⟩
def p_cognitiveImpairment : Entity .phenotype := ⟨"HP:0100543", "Cognitive impairment"⟩

end BioLean.Diseases.Malaria
