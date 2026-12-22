import BioLean.Stress.Parkinsons.SymptomStatements
import BioLean.Stress.Parkinsons.Statements

/-! Rendered by `scripts/diseases/render_joins.py` from `data/evidence/parkinsons_symptom_links.json`. Do not edit by hand.
One derivation per checklist gene, treatment or symptom whose link has a statement (tasks G3.8, G3.13). -/

namespace BioLean.Stress.Parkinsons
open Derivation

def join_circuit_parkinsonism :=
  viaPhenotype (viaProcess (lit neuronLoss_dopamine) (lit dopamine_circuit)) (lit circuit_parkinsonism)
def join_circuit_dystonia :=
  viaPhenotype (viaProcess (lit neuronLoss_dopamine) (lit dopamine_circuit)) (lit circuit_dystonia)
def join_circuit_anyTremor :=
  viaPhenotype (viaProcess (lit neuronLoss_dopamine) (lit dopamine_circuit)) (lit circuit_anyTremor)
def join_circuit_dysarthria :=
  viaPhenotype (viaProcess (lit neuronLoss_dopamine) (lit dopamine_circuit)) (lit circuit_dysarthria)
def join_circuit_gaitDisturbance :=
  viaPhenotype (viaProcess (lit neuronLoss_dopamine) (lit dopamine_circuit)) (lit circuit_gaitDisturbance)
def join_circuit_hypomimicFace :=
  viaPhenotype (viaProcess (lit neuronLoss_dopamine) (lit dopamine_circuit)) (lit circuit_hypomimicFace)
def join_circuit_shufflingGait :=
  viaPhenotype (viaProcess (lit neuronLoss_dopamine) (lit dopamine_circuit)) (lit circuit_shufflingGait)
def join_circuit_akinesia :=
  viaPhenotype (viaProcess (lit neuronLoss_dopamine) (lit dopamine_circuit)) (lit circuit_akinesia)
def join_circuit_hypokinesia :=
  viaPhenotype (viaProcess (lit neuronLoss_dopamine) (lit dopamine_circuit)) (lit circuit_hypokinesia)
-- circuit_pillRollingTremor: no statement, no join.
def join_circuit_monotonicSpeech :=
  viaPhenotype (viaProcess (lit neuronLoss_dopamine) (lit dopamine_circuit)) (lit circuit_monotonicSpeech)
def join_circuit_micrographia :=
  viaPhenotype (viaProcess (lit neuronLoss_dopamine) (lit dopamine_circuit)) (lit circuit_micrographia)
def join_circuit_freezingOfGait :=
  viaPhenotype (viaProcess (lit neuronLoss_dopamine) (lit dopamine_circuit)) (lit circuit_freezingOfGait)
-- circuit_stoopedPosture: no statement, no join.
-- circuit_maskLikeFacies: no statement, no join.
def join_circuit_weakVoice :=
  viaPhenotype (viaProcess (lit neuronLoss_dopamine) (lit dopamine_circuit)) (lit circuit_weakVoice)
-- circuit_cogwheelRigidity: no statement, no join.
-- dopamine_dopaResponsiveParkinsonism: no statement, no join.
def join_dopamine_apathy :=
  viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy)
def join_dopamine_urinaryUrgency :=
  viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency)
def join_aggregation_lewyBodies : Derivation (.effect inclusionAssembly .pos (.phenotype lewyBodies)) := lit aggregation_lewyBodies
def join_aggregation_dementia : Derivation (.effect inclusionAssembly .pos (.phenotype dementia)) := lit aggregation_dementia
def join_aggregation_hallucinations : Derivation (.effect inclusionAssembly .pos (.phenotype hallucinations)) := lit aggregation_hallucinations
def join_aggregation_visualHallucination : Derivation (.effect inclusionAssembly .pos (.phenotype visualHallucination)) := lit aggregation_visualHallucination
def join_aggregation_cognitiveImpairment : Derivation (.effect inclusionAssembly .pos (.phenotype cognitiveImpairment)) := lit aggregation_cognitiveImpairment
def join_aggregation_mentalDeterioration : Derivation (.effect inclusionAssembly .pos (.phenotype mentalDeterioration)) := lit aggregation_mentalDeterioration
def join_aggregation_hyposmia : Derivation (.effect inclusionAssembly .pos (.phenotype hyposmia)) := lit aggregation_hyposmia
-- aggregation_anosmia: no statement, no join.
-- aggregation_constipation: no statement, no join.
def join_aggregation_dysphagia : Derivation (.effect inclusionAssembly .pos (.phenotype dysphagia)) := lit aggregation_dysphagia
-- aggregation_autonomicDysfunction: no statement, no join.
def join_inflammation_nigralGliosis : Derivation (.effect neuroinflammation .pos (.phenotype nigralGliosis)) := lit inflammation_nigralGliosis
-- inflammation_depression: no statement, no join.
def join_serotonin_depression : Derivation (.effect serotonergicTransmission .neg (.phenotype depression)) := lit serotonin_depression
def join_aggregation_sleepDisturbance : Derivation (.effect inclusionAssembly .pos (.phenotype sleepDisturbance)) := lit aggregation_sleepDisturbance
def join_serotonin_anxiety : Derivation (.effect serotonergicTransmission .neg (.phenotype anxiety)) := lit serotonin_anxiety
def join_serotonin_fatigue : Derivation (.effect serotonergicTransmission .neg (.phenotype fatigue)) := lit serotonin_fatigue
def join_levodopa_dyskinesia : Derivation (.effect levodopa .pos (.phenotype dyskinesia)) := lit levodopa_dyskinesia
-- circuit_falls: no statement, no join.
-- circuit_axialDystonia: no statement, no join.
-- circuit_limbDystonia: no statement, no join.
-- circuit_legDystonia: no statement, no join.
def join_circuit_hypometricSaccades :=
  viaPhenotype (viaProcess (lit neuronLoss_dopamine) (lit dopamine_circuit)) (lit circuit_hypometricSaccades)
-- dopamine_urinaryIncontinence: no statement, no join.
-- dopamine_nocturia: no statement, no join.
def join_dopamine_neurogenicBladder :=
  viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder)
def join_dopamine_hyperactiveBladder :=
  viaProcess (lit neuronLoss_dopamine) (lit dopamine_hyperactiveBladder)
-- circuit_gaitImbalance: no statement, no join.
def join_circuit_posturalTremor :=
  viaPhenotype (viaProcess (lit neuronLoss_dopamine) (lit dopamine_circuit)) (lit circuit_posturalTremor)
-- circuit_focalDystonia: no statement, no join.
def join_aggregation_neuronLossCNS : Derivation (.effect inclusionAssembly .pos (.phenotype neuronLossCNS)) := lit aggregation_neuronLossCNS
def join_aggregation_corticalAtrophy : Derivation (.effect inclusionAssembly .pos (.phenotype corticalAtrophy)) := lit aggregation_corticalAtrophy
-- aggregation_globalBrainAtrophy: no statement, no join.
def join_instability_frequentFalls :=
  viaPhenotype (viaPhenotype (viaProcess (lit neuronLoss_dopamine) (lit dopamine_circuit)) (lit circuit_instability)) (lit instability_frequentFalls)
def join_instability_lossOfAmbulation :=
  viaPhenotype (viaPhenotype (viaProcess (lit neuronLoss_dopamine) (lit dopamine_circuit)) (lit circuit_instability)) (lit instability_lossOfAmbulation)
def join_levodopa_myoclonus : Derivation (.effect levodopa .pos (.phenotype myoclonus)) := lit levodopa_myoclonus
-- circuit_diplopia: no statement, no join.
def join_circuit_impairedConvergence :=
  viaPhenotype (viaProcess (lit neuronLoss_dopamine) (lit dopamine_circuit)) (lit circuit_impairedConvergence)
def join_convergence_diplopia :=
  viaPhenotype (viaPhenotype (viaProcess (lit neuronLoss_dopamine) (lit dopamine_circuit)) (lit circuit_impairedConvergence)) (lit convergence_diplopia)
def join_bradykinesia_hypomimicFace :=
  viaPhenotype (viaPhenotype (viaProcess (lit neuronLoss_dopamine) (lit dopamine_circuit)) (lit circuit_bradykinesia)) (lit bradykinesia_hypomimicFace)
def join_bradykinesia_maskLikeFacies :=
  viaPhenotype (viaPhenotype (viaProcess (lit neuronLoss_dopamine) (lit dopamine_circuit)) (lit circuit_bradykinesia)) (lit bradykinesia_maskLikeFacies)
-- bradykinesia_shufflingGait: no statement, no join.
-- hypokinesia_shufflingGait: no statement, no join.
def join_rigidity_cogwheelRigidity :=
  viaPhenotype (viaPhenotype (viaProcess (lit neuronLoss_dopamine) (lit dopamine_circuit)) (lit circuit_rigidity)) (lit rigidity_cogwheelRigidity)
def join_tremor_cogwheelRigidity :=
  viaPhenotype (viaPhenotype (viaProcess (lit neuronLoss_dopamine) (lit dopamine_circuit)) (lit circuit_anyTremor)) (lit tremor_cogwheelRigidity)
-- instability_gaitImbalance: no statement, no join.
def join_freezing_frequentFalls :=
  viaPhenotype (viaPhenotype (viaProcess (lit neuronLoss_dopamine) (lit dopamine_circuit)) (lit circuit_freezingOfGait)) (lit freezing_frequentFalls)
def join_aggregation_myoclonus : Derivation (.effect inclusionAssembly .pos (.phenotype myoclonus)) := lit aggregation_myoclonus
def join_dopamine_personalityChanges :=
  viaProcess (lit neuronLoss_dopamine) (lit dopamine_personalityChanges)

end BioLean.Stress.Parkinsons
