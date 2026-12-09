import BioLean

/-!
# Entities for the Parkinson's chain (program 12)

Identifiers checked against the EBI Ontology Lookup Service on 2026-12-09. Processes are named in
their normal sense, so a failing step is a negative effect on the process.

Two steps have no exact term:

* "basal ganglia circuit dysfunction": HP and MP have only morphology terms for the basal ganglia,
  so it gets a local id. An earlier draft wrote it as raised GABAergic transmission in the basal
  ganglion (DisMech's grounding). The quotes do not support that: several speak of dysfunction,
  beta synchrony or failed reinforcement, not of raised inhibitory output (review of pull
  request 7). What the dysfunction is, in terms of the circuit, is not stated.
* "alpha-synuclein aggregation": written as inclusion body assembly, which does not name the protein.
-/

namespace BioLean.Stress.Parkinsons

def vesicleTransport : Entity .process := ⟨"GO:0016192", "vesicle-mediated transport"⟩
def autophagy : Entity .process := ⟨"GO:0006914", "autophagy"⟩
def inclusionAssembly : Entity .process := ⟨"GO:0070841", "inclusion body assembly"⟩
def neuroinflammation : Entity .process := ⟨"GO:0150076", "neuroinflammatory response"⟩
def oxPhos : Entity .process := ⟨"GO:0006119", "oxidative phosphorylation"⟩
def synapticVesicleCycle : Entity .process := ⟨"GO:0099504", "synaptic vesicle cycle"⟩

def striatum : Entity .anatomy := ⟨"UBERON:0002435", "striatum"⟩

def striatalDopamine : Entity .process :=
  (⟨"GO:0001963", "synaptic transmission, dopaminergic"⟩ : Entity .process).inCtx { anatomy := striatum }

def oxidativeStress : Entity .phenotype := ⟨"HP:0025464", "Increased reactive oxygen species production"⟩
def circuitDysfunction : Entity .phenotype :=
  ⟨"BIOLEAN:basal_ganglia_circuit_dysfunction", "basal ganglia circuit dysfunction (no HP term)"⟩
def nigralNeuronLoss : Entity .phenotype := ⟨"HP:0034694", "Substantia nigra dopaminergic neuron loss"⟩
def bradykinesia : Entity .phenotype := ⟨"HP:0002067", "Bradykinesia"⟩
def rigidity : Entity .phenotype := ⟨"HP:0002063", "Rigidity"⟩
def restingTremor : Entity .phenotype := ⟨"HP:0002322", "Resting tremor"⟩
def posturalInstability : Entity .phenotype := ⟨"HP:0002172", "Postural instability"⟩

end BioLean.Stress.Parkinsons
