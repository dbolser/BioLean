import BioLean.Lib.Diseases.Alzheimers

/-! Checklist symptoms the DisMech skeleton does not name, placed under a step by HPO's is_a hierarchy or by
anatomy (or by a person, `symptom_placement.HAND`). Rendered by `scripts/diseases/symptom_placement.py links`. Do not edit by hand. -/

namespace BioLean.Diseases.Alzheimers

def p_dementia : Entity .phenotype := ⟨"HP:0000726", "Dementia"⟩
def p_myoclonus : Entity .phenotype := ⟨"HP:0001336", "Myoclonus"⟩
def p_cerebralCorticalAtrophy : Entity .phenotype := ⟨"HP:0002120", "Cerebral cortical atrophy"⟩
def p_abnormalSpeechPattern : Entity .phenotype := ⟨"HP:0002167", "Abnormal speech pattern"⟩
def p_neurofibrillaryTangles : Entity .phenotype := ⟨"HP:0002185", "Neurofibrillary tangles"⟩
def p_generalizedOnsetSeizure : Entity .phenotype := ⟨"HP:0002197", "Generalized-onset seizure"⟩
def p_babinskiSign : Entity .phenotype := ⟨"HP:0003487", "Babinski sign"⟩
def p_depositsImmunoreactiveToBetaAmyloidProtein : Entity .phenotype := ⟨"HP:0003791", "Deposits immunoreactive to beta-amyloid protein"⟩
def p_cerebralCortexWithSpongiformChanges : Entity .phenotype := ⟨"HP:0006790", "Cerebral cortex with spongiform changes"⟩
def p_temporalCorticalAtrophy : Entity .phenotype := ⟨"HP:0007112", "Temporal cortical atrophy"⟩
def p_cerebralAmyloidAngiopathy : Entity .phenotype := ⟨"HP:0011970", "Cerebral amyloid angiopathy"⟩
def p_parietalHypometabolismInFDGPET : Entity .phenotype := ⟨"HP:0012662", "Parietal hypometabolism in FDG PET"⟩
def p_anomicAphasia : Entity .phenotype := ⟨"HP:0030784", "Anomic aphasia"⟩
def p_senilePlaques : Entity .phenotype := ⟨"HP:0100256", "Senile plaques"⟩
def p_cognitiveImpairment : Entity .phenotype := ⟨"HP:0100543", "Cognitive impairment"⟩

end BioLean.Diseases.Alzheimers
