import BioLean.Lib.Diseases.Alzheimers

/-! Checklist symptoms the DisMech skeleton does not name, placed under a step by HPO's is_a hierarchy or by
anatomy (or by a person, `symptom_placement.HAND`). Rendered by `scripts/diseases/symptom_placement.py links`. Do not edit by hand. -/

namespace BioLean.Diseases.Alzheimers

def p_substantiaNigraDopaminergicNeuronLoss : Entity .phenotype := ⟨"HP:0034694", "Substantia nigra dopaminergic neuron loss"⟩
def p_agitation : Entity .phenotype := ⟨"HP:0000713", "Agitation"⟩
def p_dementia : Entity .phenotype := ⟨"HP:0000726", "Dementia"⟩
def p_disinhibition : Entity .phenotype := ⟨"HP:0000734", "Disinhibition"⟩
def p_personalityChanges : Entity .phenotype := ⟨"HP:0000751", "Personality changes"⟩
def p_dysarthria : Entity .phenotype := ⟨"HP:0001260", "Dysarthria"⟩
def p_hypertonia : Entity .phenotype := ⟨"HP:0001276", "Hypertonia"⟩
def p_spasticTetraparesis : Entity .phenotype := ⟨"HP:0001285", "Spastic tetraparesis"⟩
def p_gaitDisturbance : Entity .phenotype := ⟨"HP:0001288", "Gait disturbance"⟩
def p_confusion : Entity .phenotype := ⟨"HP:0001289", "Confusion"⟩
def p_parkinsonism : Entity .phenotype := ⟨"HP:0001300", "Parkinsonism"⟩
def p_dystonia : Entity .phenotype := ⟨"HP:0001332", "Dystonia"⟩
def p_myoclonus : Entity .phenotype := ⟨"HP:0001336", "Myoclonus"⟩
def p_dysphagia : Entity .phenotype := ⟨"HP:0002015", "Dysphagia"⟩
def p_abnormalityOfExtrapyramidalMotorFunction : Entity .phenotype := ⟨"HP:0002071", "Abnormality of extrapyramidal motor function"⟩
def p_cerebralCorticalAtrophy : Entity .phenotype := ⟨"HP:0002120", "Cerebral cortical atrophy"⟩
def p_abnormalSpeechPattern : Entity .phenotype := ⟨"HP:0002167", "Abnormal speech pattern"⟩
def p_neurofibrillaryTangles : Entity .phenotype := ⟨"HP:0002185", "Neurofibrillary tangles"⟩
def p_generalizedOnsetSeizure : Entity .phenotype := ⟨"HP:0002197", "Generalized-onset seizure"⟩
def p_lowerLimbHyperreflexia : Entity .phenotype := ⟨"HP:0002395", "Lower limb hyperreflexia"⟩
def p_longTractSign : Entity .phenotype := ⟨"HP:0002423", "Long-tract sign"⟩
def p_languageImpairment : Entity .phenotype := ⟨"HP:0002463", "Language impairment"⟩
def p_babinskiSign : Entity .phenotype := ⟨"HP:0003487", "Babinski sign"⟩
def p_depositsImmunoreactiveToBetaAmyloidProtein : Entity .phenotype := ⟨"HP:0003791", "Deposits immunoreactive to beta-amyloid protein"⟩
def p_cerebralCortexWithSpongiformChanges : Entity .phenotype := ⟨"HP:0006790", "Cerebral cortex with spongiform changes"⟩
def p_sleepWakeCycleDisturbance : Entity .phenotype := ⟨"HP:0006979", "Sleep-wake cycle disturbance"⟩
def p_temporalCorticalAtrophy : Entity .phenotype := ⟨"HP:0007112", "Temporal cortical atrophy"⟩
def p_cerebralAmyloidAngiopathy : Entity .phenotype := ⟨"HP:0011970", "Cerebral amyloid angiopathy"⟩
def p_abnormalSocialBehavior : Entity .phenotype := ⟨"HP:0012433", "Abnormal social behavior"⟩
def p_parietalHypometabolismInFDGPET : Entity .phenotype := ⟨"HP:0012662", "Parietal hypometabolism in FDG PET"⟩
def p_anomicAphasia : Entity .phenotype := ⟨"HP:0030784", "Anomic aphasia"⟩
def p_impairmentOfActivitiesOfDailyLiving : Entity .phenotype := ⟨"HP:0031058", "Impairment of activities of daily living"⟩
def p_senilePlaques : Entity .phenotype := ⟨"HP:0100256", "Senile plaques"⟩
def p_cognitiveImpairment : Entity .phenotype := ⟨"HP:0100543", "Cognitive impairment"⟩

end BioLean.Diseases.Alzheimers
