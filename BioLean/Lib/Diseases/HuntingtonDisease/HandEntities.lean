import BioLean
import BioLean.Lib.Diseases.HuntingtonDisease

/-!
# Hand nodes for Huntington disease that its DisMech skeleton lacks (task G3.41-a-a-b)

The DisMech skeleton (`BioLean/Lib/Diseases/HuntingtonDisease.lean`) has one neuron-loss step, medium spiny neuron
degeneration, in the striatum. Hyperreflexia (HP:0001347) and oral-pharyngeal dysphagia (HP:0200136) found no
sentence tying them to striatal loss (G3.41-a-a-a): HD hyperreflexia is an upper motor neuron (corticospinal) sign,
and 34077591 puts HD swallowing-safety atrophy in parietal, thalamic and cerebellar areas, "notably excluding
striatum". Huntington disease also kills cortical pyramidal neurons, deep layers V and VI included (1840078), in
motor cortex among other areas (20375136).

`s_corticalNeuronDegeneration` is that loss. It is a chaining node, not a checklist step: the link
"HTT CAG repeat expansion raises cortical neuron degeneration" in `Statements.lean` reaches it, and its links on to
the signs hang them off it. It counts as neither a symptom nor a step.
-/

namespace BioLean.Diseases.HuntingtonDisease

def s_corticalNeuronDegeneration : Entity .phenotype :=
  ⟨"BIOLEAN:huntington_disease.cortical_neuron_degeneration", "Cortical Neuron Degeneration"⟩

end BioLean.Diseases.HuntingtonDisease
