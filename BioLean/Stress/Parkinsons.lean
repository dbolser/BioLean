import BioLean.Stress.Parkinsons.Statements

/-!
# Program 12: a Parkinson's chain from cell biology to symptoms

Twelve statements (`Parkinsons/Statements.lean`, rendered from the checked quotes) and the chains
they give on the core of 2026-12-08, using `viaProcess` and `viaPhenotype`. Nothing here is
imported by `BioLean.lean`. Check with `lake env lean BioLean/Stress/Parkinsons.lean`.

The chain:

    vesicle trafficking → autophagy → alpha-synuclein aggregation → neuroinflammation →
    nigral dopaminergic neuron loss → striatal dopamine → basal ganglia circuit dysfunction → motor signs

Each pin records what the core does, not what it should do. What the file shows:

* the chain derives end to end with the right sign: trafficking lowers bradykinesia (`toBradykinesia`);
  flipping the sign of one link flips the conclusion (`flipped`);
* its belief is 0.19, `unsupported`. `chain` multiplies belief, and two upstream links are weak:
  autophagy to aggregation is `contested` (one mouse study against), neuroinflammation to neuron
  loss is `unsupported` (one study against). After those two links belief is already 0.26;
* the downstream half alone, from neuron loss to bradykinesia, has belief 0.74. Each of its three
  links is `established`, and the chain of them is not: three links at 0.83 to 0.94 multiply to
  below the 0.8 threshold;
* tremor is the weakest motor sign (belief 0.67, one study against), as the field says;
* oxidative stress to mitochondria to the synaptic vesicle cycle derives as a side branch. No
  statement joins the synaptic vesicle cycle to vesicle trafficking, so the branch does not reach
  the chain. That is the gap recorded in `docs/programs/12-disease-pathophysiology.md`, section 13.
-/

namespace BioLean.Stress.Parkinsons
open Derivation

/-! ## The chain, one link at a time -/

def toAutophagy := lit trafficking_autophagy
def toAggregation := viaProcess toAutophagy (lit autophagy_aggregation)
def toInflammation := viaProcess toAggregation (lit aggregation_inflammation)
def toNeuronLoss := viaProcess toInflammation (lit inflammation_neuronLoss)
def toDopamine := viaPhenotype toNeuronLoss (lit neuronLoss_dopamine)
def toCircuit := viaProcess toDopamine (lit dopamine_circuit)

/-- Vesicle trafficking lowers bradykinesia: seven links, signs `+ − + + − − +`. -/
def toBradykinesia : Derivation (.effect vesicleTransport .neg (.phenotype bradykinesia)) :=
  viaPhenotype toCircuit (lit circuit_bradykinesia)
def toRigidity : Derivation (.effect vesicleTransport .neg (.phenotype rigidity)) :=
  viaPhenotype toCircuit (lit circuit_rigidity)
def toTremor : Derivation (.effect vesicleTransport .neg (.phenotype restingTremor)) :=
  viaPhenotype toCircuit (lit circuit_tremor)
def toInstability : Derivation (.effect vesicleTransport .neg (.phenotype posturalInstability)) :=
  viaPhenotype toCircuit (lit circuit_instability)

/-- The downstream half: neuron loss raises bradykinesia. -/
def neuronLossToBradykinesia : Derivation (.effect nigralNeuronLoss .pos (.phenotype bradykinesia)) :=
  viaPhenotype (viaProcess (lit neuronLoss_dopamine) (lit dopamine_circuit)) (lit circuit_bradykinesia)

/-- The side branch: oxidative stress lowers the synaptic vesicle cycle. -/
def stressToVesicles : Derivation (.effect oxidativeStress .neg (.process synapticVesicleCycle)) :=
  viaProcess (lit stress_mitochondria) (lit mitochondria_vesicles)

/-- The same chain with one link's sign flipped: the conclusion flips, in the type. -/
def flipped : Derivation (.effect vesicleTransport .pos (.phenotype bradykinesia)) :=
  viaPhenotype
    (viaProcess (viaPhenotype (viaProcess (viaProcess
      (viaProcess toAutophagy (lit { autophagy_aggregation with
        claim := .effect autophagy .pos (.process inclusionAssembly) }))
      (lit aggregation_inflammation)) (lit inflammation_neuronLoss)) (lit neuronLoss_dopamine))
      (lit dopamine_circuit))
    (lit circuit_bradykinesia)

/-! ## Pins -/

private def bd (o : Opinion) : ℚ × ℚ := (o.belief, o.disbelief)

-- Each statement on its own: belief, disbelief, verdict.
#guard [trafficking_autophagy, autophagy_aggregation, aggregation_inflammation, inflammation_neuronLoss,
    neuronLoss_dopamine, dopamine_circuit].map (fun s => (bd s.opinion, s.opinion.verdict)) ==
  [((3/4, 0), .unsupported), ((27/47, 14/47), .contested), ((25/28, 0), .established),
   ((43/63, 2/9), .unsupported), ((101/107, 0), .established), ((97/103, 0), .established)]
#guard [circuit_bradykinesia, circuit_rigidity, circuit_tremor, circuit_instability].map
    (fun s => (bd s.opinion, s.opinion.verdict)) ==
  [((29/35, 0), .established), ((11/13, 0), .established), ((2/3, 1/6), .unsupported), ((9/11, 0), .established)]
#guard [stress_mitochondria, mitochondria_vesicles].map (fun s => (bd s.opinion, s.opinion.verdict)) ==
  [((13/19, 3/19), .unsupported), ((43/49, 0), .established)]

-- Belief after each link of the chain: 0.75, 0.43, 0.38, 0.26, 0.25, 0.23, 0.19. Disbelief is 0
-- throughout: the studies against two upstream links lower belief and then leave no trace.
#guard [toAutophagy.opinion, toAggregation.opinion, toInflammation.opinion, toNeuronLoss.opinion,
    toDopamine.opinion, toCircuit.opinion, toBradykinesia.opinion].map bd ==
  [(3/4, 0), (81/188, 0), (2025/5264, 0), (9675/36848, 0), (977175/3942736, 0),
   (94785975/406101808, 0), (549758655/2842712656, 0)]

-- The four motor signs from the top of the chain, the downstream half, and the side branch.
#guard [toBradykinesia.opinion, toRigidity.opinion, toTremor.opinion, toInstability.opinion,
    neuronLossToBradykinesia.opinion, stressToVesicles.opinion].map (fun o => (bd o, o.verdict)) ==
  [((549758655/2842712656, 0), .unsupported), ((1042645725/5279323504, 0), .unsupported),
   ((31595325/203050904, 0), .unsupported), ((853073775/4467119888, 0), .unsupported),
   ((284113/385735, 0), .unsupported), ((559/931, 0), .unsupported)]

-- Seven statements, 39 papers, no statement used twice.
#guard toBradykinesia.axioms.length == 7 && toBradykinesia.pmids.length == 39 && toBradykinesia.sharedAxioms.isEmpty
-- The flipped chain has the same strength: the sign lives in the type, not in the opinion.
#guard bd flipped.opinion == bd toBradykinesia.opinion

-- Read-outs beside the opinion (`Derivation.links`, `weakestLink`, `strongestAgainst`, `opposed`).
-- The full chain: seven multiplying links, the weakest is autophagy to aggregation (0.57), which also
-- has the most against it (0.30), above the dispute floor, so the chain is flagged as opposed.
#guard (toBradykinesia.links, toBradykinesia.weakestLink, toBradykinesia.strongestAgainst,
    toBradykinesia.opposed) ==
  (7, some ("autophagy_aggregation", 27/47), some ("autophagy_aggregation", 14/47), true)
-- The downstream half: three links, the weakest still established (0.83), nothing against. Its 0.74
-- reads as unsupported only because three beliefs multiply; the read-outs show that.
#guard (neuronLossToBradykinesia.links, neuronLossToBradykinesia.weakestLink,
    neuronLossToBradykinesia.strongestAgainst, neuronLossToBradykinesia.opposed) ==
  (3, some ("circuit_bradykinesia", 29/35), none, false)
-- Tremor: the one study against tremor (1/6) is below the floor; the upstream link still dominates.
#guard (toTremor.strongestAgainst, toTremor.opposed) == (some ("autophagy_aggregation", 14/47), true)
-- The side branch: one study against (3/19), below the floor, so not flagged.
#guard (stressToVesicles.links, stressToVesicles.strongestAgainst, stressToVesicles.opposed) ==
  (2, some ("stress_mitochondria", 3/19), false)

end BioLean.Stress.Parkinsons
