import BioLean
import BioLean.Stress.Parkinsons.JoinEntities

/-!
# Entities for joining Parkinson's checklist symptoms to the model (task G3.13)

One phenotype entity per checklist symptom (HPO id and label from
`data/diseases/checklists/parkinsons/symptoms.tsv`), for the links in
`data/evidence/parkinsons_symptom_links.json`. Dementia and hallucinations are already in
`JoinEntities.lean` (G3.8). The coverage script finds a symptom by its HPO id (`docs/g3-joins.md`).
-/

namespace BioLean.Stress.Parkinsons

def parkinsonism : Entity .phenotype := ⟨"HP:0001300", "Parkinsonism"⟩
def dystonia : Entity .phenotype := ⟨"HP:0001332", "Dystonia"⟩
def tremor : Entity .phenotype := ⟨"HP:0001337", "Tremor"⟩
def dysarthria : Entity .phenotype := ⟨"HP:0001260", "Dysarthria"⟩
def gaitDisturbance : Entity .phenotype := ⟨"HP:0001288", "Gait disturbance"⟩
def hypomimicFace : Entity .phenotype := ⟨"HP:0000338", "Hypomimic face"⟩
def shufflingGait : Entity .phenotype := ⟨"HP:0002362", "Shuffling gait"⟩
def akinesia : Entity .phenotype := ⟨"HP:0002304", "Akinesia"⟩
def hypokinesia : Entity .phenotype := ⟨"HP:0002375", "Hypokinesia"⟩
def pillRollingTremor : Entity .phenotype := ⟨"HP:0025387", "Pill-rolling tremor"⟩
def monotonicSpeech : Entity .phenotype := ⟨"HP:0031435", "Monotonic speech"⟩
def micrographia : Entity .phenotype := ⟨"HP:0031908", "Micrographia"⟩
def freezingOfGait : Entity .phenotype := ⟨"HP:0031825", "Freezing of gait"⟩
def stoopedPosture : Entity .phenotype := ⟨"HP:0025403", "Stooped posture"⟩
def maskLikeFacies : Entity .phenotype := ⟨"HP:0000298", "Mask-like facies"⟩
def weakVoice : Entity .phenotype := ⟨"HP:0001621", "Weak voice"⟩
def cogwheelRigidity : Entity .phenotype := ⟨"HP:0002396", "Cogwheel rigidity"⟩
def dopaResponsiveParkinsonism : Entity .phenotype := ⟨"HP:0002548", "Parkinsonism with favorable response to dopaminergic medication"⟩
def apathy : Entity .phenotype := ⟨"HP:0000741", "Apathy"⟩
def urinaryUrgency : Entity .phenotype := ⟨"HP:0000012", "Urinary urgency"⟩
def lewyBodies : Entity .phenotype := ⟨"HP:0100315", "Lewy bodies"⟩
def visualHallucination : Entity .phenotype := ⟨"HP:0002367", "Visual hallucination"⟩
def cognitiveImpairment : Entity .phenotype := ⟨"HP:0100543", "Cognitive impairment"⟩
def mentalDeterioration : Entity .phenotype := ⟨"HP:0001268", "Mental deterioration"⟩
def hyposmia : Entity .phenotype := ⟨"HP:0004409", "Hyposmia"⟩
def anosmia : Entity .phenotype := ⟨"HP:0000458", "Anosmia"⟩
def constipation : Entity .phenotype := ⟨"HP:0002019", "Constipation"⟩
def dysphagia : Entity .phenotype := ⟨"HP:0002015", "Dysphagia"⟩
def autonomicDysfunction : Entity .phenotype := ⟨"HP:0012332", "Abnormal autonomic nervous system physiology"⟩
def nigralGliosis : Entity .phenotype := ⟨"HP:0011960", "Substantia nigra gliosis"⟩
def depression : Entity .phenotype := ⟨"HP:0000716", "Depression"⟩
def sleepDisturbance : Entity .phenotype := ⟨"HP:0002360", "Sleep disturbance"⟩
def anxiety : Entity .phenotype := ⟨"HP:0000739", "Anxiety"⟩
def fatigue : Entity .phenotype := ⟨"HP:0012378", "Fatigue"⟩
def dyskinesia : Entity .phenotype := ⟨"HP:0100660", "Dyskinesia"⟩
-- G3.13d
def falls : Entity .phenotype := ⟨"HP:0002527", "Falls"⟩
def axialDystonia : Entity .phenotype := ⟨"HP:0002530", "Axial dystonia"⟩
def limbDystonia : Entity .phenotype := ⟨"HP:0002451", "Limb dystonia"⟩
def legDystonia : Entity .phenotype := ⟨"HP:0031959", "Leg dystonia"⟩
def hypometricSaccades : Entity .phenotype := ⟨"HP:0000571", "Hypometric saccades"⟩
def urinaryIncontinence : Entity .phenotype := ⟨"HP:0000020", "Urinary incontinence"⟩
def nocturia : Entity .phenotype := ⟨"HP:0000017", "Nocturia"⟩
def neurogenicBladder : Entity .phenotype := ⟨"HP:0000011", "Neurogenic bladder"⟩
-- G3.13i
def hyperactiveBladder : Entity .phenotype := ⟨"HP:0005340", "Spastic/hyperactive bladder"⟩
def gaitImbalance : Entity .phenotype := ⟨"HP:0002141", "Gait imbalance"⟩
def posturalTremor : Entity .phenotype := ⟨"HP:0002174", "Postural tremor"⟩
def focalDystonia : Entity .phenotype := ⟨"HP:0004373", "Focal dystonia"⟩
def neuronLossCNS : Entity .phenotype := ⟨"HP:0002529", "Neuronal loss in central nervous system"⟩
def corticalAtrophy : Entity .phenotype := ⟨"HP:0002120", "Cerebral cortical atrophy"⟩
def globalBrainAtrophy : Entity .phenotype := ⟨"HP:0002283", "Global brain atrophy"⟩
def chronicConstipation : Entity .phenotype := ⟨"HP:0012450", "Chronic constipation"⟩

/-- The cause of anxiety and fatigue here (G3.13c), in its normal sense, as `striatalDopamine` is: the quotes
measure serotonergic function (transporter binding), not the raphe neuron loss of DisMech's step 11. -/
def serotonergicTransmission : Entity .process := ⟨"GO:0099153", "synaptic transmission, serotonergic"⟩

/-- G3.13n: four checklist symptoms that had no link. -/
def frequentFalls : Entity .phenotype := ⟨"HP:0002359", "Frequent falls"⟩
def lossOfAmbulation : Entity .phenotype := ⟨"HP:0002505", "Loss of ambulation"⟩
def myoclonus : Entity .phenotype := ⟨"HP:0001336", "Myoclonus"⟩
def diplopia : Entity .phenotype := ⟨"HP:0000651", "Diplopia"⟩

/-- G3.13n-b: the intermediate on diplopia's route (basal ganglia circuit -> impaired convergence -> diplopia).
HPO's label; convergence insufficiency is its synonym. Not on the checklist. -/
def impairedConvergence : Entity .phenotype := ⟨"HP:0000619", "Impaired convergence"⟩

/-- G3.13o-b: a checklist symptom that had no link, placed off striatal dopamine deficiency (step 2). -/
def personalityChanges : Entity .phenotype := ⟨"HP:0000751", "Personality changes"⟩

end BioLean.Stress.Parkinsons
