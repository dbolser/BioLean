import BioLean.Stress.Parkinsons.Statements
import BioLean.Stress.Parkinsons.StepStatements
import BioLean.Stress.Parkinsons.SymptomStatements
import BioLean.Stress.Parkinsons.JoinStatements

/-! Rendered by `scripts/diseases/render_step_chains.py` from `data/evidence/parkinsons_links.json`, `data/evidence/parkinsons_step_links.json`, `data/evidence/parkinsons_symptom_links.json`, `data/evidence/parkinsons_join_links.json`. Do not edit by hand.
Step-to-step statements (task G3.10c) chained onto the symptom and gene joins: one derivation per path
of stated links that ends at a symptom. -/

namespace BioLean.Stress.Parkinsons
open Derivation

def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism))))))
def chain_st_bloodBrainBarrierDysfunction_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaProcess (lit st_bloodBrainBarrierDysfunction_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism))))
def chain_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism)))
def chain_gene_PINK1_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaProcess (lit gene_PINK1_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism))))
def chain_gene_PRKN_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaProcess (lit gene_PRKN_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism))))
def chain_gene_CHCHD2_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism))))
def chain_gene_FBXO7_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism))))
def chain_gene_PLA2G6_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism))))
def chain_gene_HIP1R_mitochondrialDysfunction_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaProcess (lit gene_HIP1R_mitochondrialDysfunction) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism))))
def chain_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism)))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism)))))
def chain_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism)))
def chain_gene_PARK7_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism))))
def chain_gene_FYN_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism))))
def chain_st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaPhenotype (lit st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism)))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia))))))
def chain_st_bloodBrainBarrierDysfunction_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaProcess (lit st_bloodBrainBarrierDysfunction_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia))))
def chain_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia)))
def chain_gene_PINK1_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaProcess (lit gene_PINK1_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia))))
def chain_gene_PRKN_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaProcess (lit gene_PRKN_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia))))
def chain_gene_CHCHD2_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia))))
def chain_gene_FBXO7_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia))))
def chain_gene_PLA2G6_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia))))
def chain_gene_HIP1R_mitochondrialDysfunction_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaProcess (lit gene_HIP1R_mitochondrialDysfunction) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia))))
def chain_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia)))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia)))))
def chain_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia)))
def chain_gene_PARK7_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia))))
def chain_gene_FYN_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia))))
def chain_st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaPhenotype (lit st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia)))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor))))))
def chain_st_bloodBrainBarrierDysfunction_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaProcess (lit st_bloodBrainBarrierDysfunction_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor))))
def chain_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor)))
def chain_gene_PINK1_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaProcess (lit gene_PINK1_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor))))
def chain_gene_PRKN_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaProcess (lit gene_PRKN_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor))))
def chain_gene_CHCHD2_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor))))
def chain_gene_FBXO7_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor))))
def chain_gene_PLA2G6_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor))))
def chain_gene_HIP1R_mitochondrialDysfunction_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaProcess (lit gene_HIP1R_mitochondrialDysfunction) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor))))
def chain_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor)))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor)))))
def chain_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor)))
def chain_gene_PARK7_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor))))
def chain_gene_FYN_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor))))
def chain_st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaPhenotype (lit st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor)))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria))))))
def chain_st_bloodBrainBarrierDysfunction_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaProcess (lit st_bloodBrainBarrierDysfunction_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria))))
def chain_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria)))
def chain_gene_PINK1_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaProcess (lit gene_PINK1_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria))))
def chain_gene_PRKN_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaProcess (lit gene_PRKN_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria))))
def chain_gene_CHCHD2_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria))))
def chain_gene_FBXO7_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria))))
def chain_gene_PLA2G6_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria))))
def chain_gene_HIP1R_mitochondrialDysfunction_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaProcess (lit gene_HIP1R_mitochondrialDysfunction) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria))))
def chain_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria)))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria)))))
def chain_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria)))
def chain_gene_PARK7_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria))))
def chain_gene_FYN_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria))))
def chain_st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaPhenotype (lit st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria)))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance))))))
def chain_st_bloodBrainBarrierDysfunction_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaProcess (lit st_bloodBrainBarrierDysfunction_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance))))
def chain_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance)))
def chain_gene_PINK1_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaProcess (lit gene_PINK1_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance))))
def chain_gene_PRKN_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaProcess (lit gene_PRKN_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance))))
def chain_gene_CHCHD2_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance))))
def chain_gene_FBXO7_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance))))
def chain_gene_PLA2G6_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance))))
def chain_gene_HIP1R_mitochondrialDysfunction_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaProcess (lit gene_HIP1R_mitochondrialDysfunction) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance))))
def chain_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance)))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance)))))
def chain_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance)))
def chain_gene_PARK7_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance))))
def chain_gene_FYN_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance))))
def chain_st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaPhenotype (lit st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance)))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace))))))
def chain_st_bloodBrainBarrierDysfunction_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaProcess (lit st_bloodBrainBarrierDysfunction_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace))))
def chain_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace)))
def chain_gene_PINK1_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaProcess (lit gene_PINK1_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace))))
def chain_gene_PRKN_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaProcess (lit gene_PRKN_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace))))
def chain_gene_CHCHD2_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace))))
def chain_gene_FBXO7_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace))))
def chain_gene_PLA2G6_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace))))
def chain_gene_HIP1R_mitochondrialDysfunction_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaProcess (lit gene_HIP1R_mitochondrialDysfunction) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace))))
def chain_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace)))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace)))))
def chain_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace)))
def chain_gene_PARK7_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace))))
def chain_gene_FYN_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace))))
def chain_st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaPhenotype (lit st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace)))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait))))))
def chain_st_bloodBrainBarrierDysfunction_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaProcess (lit st_bloodBrainBarrierDysfunction_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait))))
def chain_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait)))
def chain_gene_PINK1_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaProcess (lit gene_PINK1_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait))))
def chain_gene_PRKN_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaProcess (lit gene_PRKN_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait))))
def chain_gene_CHCHD2_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait))))
def chain_gene_FBXO7_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait))))
def chain_gene_PLA2G6_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait))))
def chain_gene_HIP1R_mitochondrialDysfunction_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaProcess (lit gene_HIP1R_mitochondrialDysfunction) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait))))
def chain_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait)))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait)))))
def chain_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait)))
def chain_gene_PARK7_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait))))
def chain_gene_FYN_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait))))
def chain_st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaPhenotype (lit st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait)))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia))))))
def chain_st_bloodBrainBarrierDysfunction_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaProcess (lit st_bloodBrainBarrierDysfunction_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia))))
def chain_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia)))
def chain_gene_PINK1_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaProcess (lit gene_PINK1_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia))))
def chain_gene_PRKN_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaProcess (lit gene_PRKN_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia))))
def chain_gene_CHCHD2_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia))))
def chain_gene_FBXO7_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia))))
def chain_gene_PLA2G6_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia))))
def chain_gene_HIP1R_mitochondrialDysfunction_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaProcess (lit gene_HIP1R_mitochondrialDysfunction) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia))))
def chain_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia)))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia)))))
def chain_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia)))
def chain_gene_PARK7_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia))))
def chain_gene_FYN_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia))))
def chain_st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaPhenotype (lit st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia)))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia))))))
def chain_st_bloodBrainBarrierDysfunction_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaProcess (lit st_bloodBrainBarrierDysfunction_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia))))
def chain_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia)))
def chain_gene_PINK1_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaProcess (lit gene_PINK1_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia))))
def chain_gene_PRKN_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaProcess (lit gene_PRKN_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia))))
def chain_gene_CHCHD2_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia))))
def chain_gene_FBXO7_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia))))
def chain_gene_PLA2G6_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia))))
def chain_gene_HIP1R_mitochondrialDysfunction_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaProcess (lit gene_HIP1R_mitochondrialDysfunction) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia))))
def chain_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia)))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia)))))
def chain_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia)))
def chain_gene_PARK7_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia))))
def chain_gene_FYN_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia))))
def chain_st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaPhenotype (lit st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia)))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_pillRollingTremor :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_pillRollingTremor))))))
def chain_st_bloodBrainBarrierDysfunction_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_pillRollingTremor :=
  viaProcess (lit st_bloodBrainBarrierDysfunction_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_pillRollingTremor))))
def chain_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_pillRollingTremor :=
  viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_pillRollingTremor)))
def chain_gene_PINK1_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_pillRollingTremor :=
  viaProcess (lit gene_PINK1_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_pillRollingTremor))))
def chain_gene_PRKN_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_pillRollingTremor :=
  viaProcess (lit gene_PRKN_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_pillRollingTremor))))
def chain_gene_CHCHD2_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_pillRollingTremor :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_pillRollingTremor))))
def chain_gene_FBXO7_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_pillRollingTremor :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_pillRollingTremor))))
def chain_gene_PLA2G6_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_pillRollingTremor :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_pillRollingTremor))))
def chain_gene_HIP1R_mitochondrialDysfunction_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_pillRollingTremor :=
  viaProcess (lit gene_HIP1R_mitochondrialDysfunction) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_pillRollingTremor))))
def chain_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_pillRollingTremor :=
  viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_pillRollingTremor))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_pillRollingTremor :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_pillRollingTremor)))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_pillRollingTremor :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_pillRollingTremor)))))
def chain_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_pillRollingTremor :=
  viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_pillRollingTremor)))
def chain_gene_PARK7_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_pillRollingTremor :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_pillRollingTremor))))
def chain_gene_FYN_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_pillRollingTremor :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_pillRollingTremor))))
def chain_st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_pillRollingTremor :=
  viaPhenotype (lit st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_pillRollingTremor)))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech))))))
def chain_st_bloodBrainBarrierDysfunction_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaProcess (lit st_bloodBrainBarrierDysfunction_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech))))
def chain_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech)))
def chain_gene_PINK1_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaProcess (lit gene_PINK1_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech))))
def chain_gene_PRKN_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaProcess (lit gene_PRKN_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech))))
def chain_gene_CHCHD2_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech))))
def chain_gene_FBXO7_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech))))
def chain_gene_PLA2G6_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech))))
def chain_gene_HIP1R_mitochondrialDysfunction_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaProcess (lit gene_HIP1R_mitochondrialDysfunction) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech))))
def chain_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech)))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech)))))
def chain_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech)))
def chain_gene_PARK7_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech))))
def chain_gene_FYN_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech))))
def chain_st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaPhenotype (lit st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech)))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia))))))
def chain_st_bloodBrainBarrierDysfunction_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaProcess (lit st_bloodBrainBarrierDysfunction_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia))))
def chain_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia)))
def chain_gene_PINK1_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaProcess (lit gene_PINK1_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia))))
def chain_gene_PRKN_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaProcess (lit gene_PRKN_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia))))
def chain_gene_CHCHD2_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia))))
def chain_gene_FBXO7_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia))))
def chain_gene_PLA2G6_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia))))
def chain_gene_HIP1R_mitochondrialDysfunction_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaProcess (lit gene_HIP1R_mitochondrialDysfunction) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia))))
def chain_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia)))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia)))))
def chain_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia)))
def chain_gene_PARK7_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia))))
def chain_gene_FYN_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia))))
def chain_st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaPhenotype (lit st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia)))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait))))))
def chain_st_bloodBrainBarrierDysfunction_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaProcess (lit st_bloodBrainBarrierDysfunction_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait))))
def chain_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait)))
def chain_gene_PINK1_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaProcess (lit gene_PINK1_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait))))
def chain_gene_PRKN_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaProcess (lit gene_PRKN_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait))))
def chain_gene_CHCHD2_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait))))
def chain_gene_FBXO7_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait))))
def chain_gene_PLA2G6_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait))))
def chain_gene_HIP1R_mitochondrialDysfunction_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaProcess (lit gene_HIP1R_mitochondrialDysfunction) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait))))
def chain_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait)))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait)))))
def chain_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait)))
def chain_gene_PARK7_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait))))
def chain_gene_FYN_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait))))
def chain_st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaPhenotype (lit st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait)))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice))))))
def chain_st_bloodBrainBarrierDysfunction_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaProcess (lit st_bloodBrainBarrierDysfunction_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice))))
def chain_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice)))
def chain_gene_PINK1_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaProcess (lit gene_PINK1_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice))))
def chain_gene_PRKN_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaProcess (lit gene_PRKN_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice))))
def chain_gene_CHCHD2_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice))))
def chain_gene_FBXO7_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice))))
def chain_gene_PLA2G6_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice))))
def chain_gene_HIP1R_mitochondrialDysfunction_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaProcess (lit gene_HIP1R_mitochondrialDysfunction) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice))))
def chain_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice)))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice)))))
def chain_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice)))
def chain_gene_PARK7_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice))))
def chain_gene_FYN_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice))))
def chain_st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaPhenotype (lit st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice)))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy)))))
def chain_st_bloodBrainBarrierDysfunction_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaProcess (lit st_bloodBrainBarrierDysfunction_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy)))
def chain_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy))
def chain_gene_PINK1_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaProcess (lit gene_PINK1_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy)))
def chain_gene_PRKN_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaProcess (lit gene_PRKN_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy)))
def chain_gene_CHCHD2_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy)))
def chain_gene_FBXO7_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy)))
def chain_gene_PLA2G6_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy)))
def chain_gene_HIP1R_mitochondrialDysfunction_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaProcess (lit gene_HIP1R_mitochondrialDysfunction) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy)))
def chain_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy)))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy))))
def chain_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy))
def chain_gene_PARK7_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy)))
def chain_gene_FYN_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy)))
def chain_st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaPhenotype (lit st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency)))))
def chain_st_bloodBrainBarrierDysfunction_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaProcess (lit st_bloodBrainBarrierDysfunction_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency)))
def chain_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency))
def chain_gene_PINK1_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaProcess (lit gene_PINK1_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency)))
def chain_gene_PRKN_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaProcess (lit gene_PRKN_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency)))
def chain_gene_CHCHD2_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency)))
def chain_gene_FBXO7_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency)))
def chain_gene_PLA2G6_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency)))
def chain_gene_HIP1R_mitochondrialDysfunction_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaProcess (lit gene_HIP1R_mitochondrialDysfunction) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency)))
def chain_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency)))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency))))
def chain_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency))
def chain_gene_PARK7_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency)))
def chain_gene_FYN_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency)))
def chain_st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaPhenotype (lit st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_lewyBodies :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (lit aggregation_lewyBodies))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_dementia :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (lit aggregation_dementia))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_hallucinations :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (lit aggregation_hallucinations))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_cognitiveImpairment :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (lit aggregation_cognitiveImpairment))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_mentalDeterioration :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (lit aggregation_mentalDeterioration))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_hyposmia :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (lit aggregation_hyposmia))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_dysphagia :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (lit aggregation_dysphagia))
def chain_st_serotonergicRapheNeuronLoss_serotonergicTransmission_serotonin_depression :=
  viaProcess (lit st_serotonergicRapheNeuronLoss_serotonergicTransmission) (lit serotonin_depression)
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_sleepDisturbance :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (lit aggregation_sleepDisturbance))
def chain_st_serotonergicRapheNeuronLoss_serotonergicTransmission_serotonin_anxiety :=
  viaProcess (lit st_serotonergicRapheNeuronLoss_serotonergicTransmission) (lit serotonin_anxiety)
def chain_st_serotonergicRapheNeuronLoss_serotonergicTransmission_serotonin_fatigue :=
  viaProcess (lit st_serotonergicRapheNeuronLoss_serotonergicTransmission) (lit serotonin_fatigue)
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades))))))
def chain_st_bloodBrainBarrierDysfunction_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaProcess (lit st_bloodBrainBarrierDysfunction_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades))))
def chain_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades)))
def chain_gene_PINK1_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaProcess (lit gene_PINK1_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades))))
def chain_gene_PRKN_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaProcess (lit gene_PRKN_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades))))
def chain_gene_CHCHD2_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades))))
def chain_gene_FBXO7_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades))))
def chain_gene_PLA2G6_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades))))
def chain_gene_HIP1R_mitochondrialDysfunction_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaProcess (lit gene_HIP1R_mitochondrialDysfunction) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades))))
def chain_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades)))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades)))))
def chain_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades)))
def chain_gene_PARK7_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades))))
def chain_gene_FYN_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades))))
def chain_st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaPhenotype (lit st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades)))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder)))))
def chain_st_bloodBrainBarrierDysfunction_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaProcess (lit st_bloodBrainBarrierDysfunction_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder)))
def chain_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder))
def chain_gene_PINK1_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaProcess (lit gene_PINK1_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder)))
def chain_gene_PRKN_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaProcess (lit gene_PRKN_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder)))
def chain_gene_CHCHD2_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder)))
def chain_gene_FBXO7_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder)))
def chain_gene_PLA2G6_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder)))
def chain_gene_HIP1R_mitochondrialDysfunction_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaProcess (lit gene_HIP1R_mitochondrialDysfunction) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder)))
def chain_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder)))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder))))
def chain_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder))
def chain_gene_PARK7_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder)))
def chain_gene_FYN_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder)))
def chain_st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaPhenotype (lit st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder))
def chain_st_entericAlphaSynucleinSeeding_constipation :=
  lit st_entericAlphaSynucleinSeeding_constipation
def chain_st_intestinalInflammationAndBarrierDysfunction_entericAlphaSynucleinSeeding_st_entericAlphaSynucleinSeeding_constipation :=
  viaPhenotype (lit st_intestinalInflammationAndBarrierDysfunction_entericAlphaSynucleinSeeding) (lit st_entericAlphaSynucleinSeeding_constipation)
def chain_st_gutMicrobiomeDysbiosis_intestinalInflammationAndBarrierDysfunction_st_intestinalInflammationAndBarrierDysfunction_entericAlphaSynucleinSeeding_st_entericAlphaSynucleinSeeding_constipation :=
  viaPhenotype (lit st_gutMicrobiomeDysbiosis_intestinalInflammationAndBarrierDysfunction) (viaPhenotype (lit st_intestinalInflammationAndBarrierDysfunction_entericAlphaSynucleinSeeding) (lit st_entericAlphaSynucleinSeeding_constipation))
def chain_st_remSleepMuscleAtoniaLoss_sleepDisturbance :=
  lit st_remSleepMuscleAtoniaLoss_sleepDisturbance
def chain_st_lossOfDescendingDriveToInhibitoryPremotorNeurons_remSleepMuscleAtoniaLoss_st_remSleepMuscleAtoniaLoss_sleepDisturbance :=
  viaPhenotype (lit st_lossOfDescendingDriveToInhibitoryPremotorNeurons_remSleepMuscleAtoniaLoss) (lit st_remSleepMuscleAtoniaLoss_sleepDisturbance)
def chain_st_pontineTegmentalAlphaSynucleinPathology_remSleepMuscleAtoniaLoss_st_remSleepMuscleAtoniaLoss_sleepDisturbance :=
  viaPhenotype (lit st_pontineTegmentalAlphaSynucleinPathology_remSleepMuscleAtoniaLoss) (lit st_remSleepMuscleAtoniaLoss_sleepDisturbance)
def chain_st_failureOfBaroreflexMediatedVasoconstriction_autonomicDysfunction :=
  lit st_failureOfBaroreflexMediatedVasoconstriction_autonomicDysfunction
def chain_st_deficientNorepinephrineReleaseOnStanding_failureOfBaroreflexMediatedVasoconstriction_st_failureOfBaroreflexMediatedVasoconstriction_autonomicDysfunction :=
  viaProcess (lit st_deficientNorepinephrineReleaseOnStanding_failureOfBaroreflexMediatedVasoconstriction) (lit st_failureOfBaroreflexMediatedVasoconstriction_autonomicDysfunction)
def chain_st_cardiacAndVascularSympatheticNoradrenergicDenervation_deficientNorepinephrineReleaseOnStanding_st_deficientNorepinephrineReleaseOnStanding_failureOfBaroreflexMediatedVasoconstriction_st_failureOfBaroreflexMediatedVasoconstriction_autonomicDysfunction :=
  viaProcess (lit st_cardiacAndVascularSympatheticNoradrenergicDenervation_deficientNorepinephrineReleaseOnStanding) (viaProcess (lit st_deficientNorepinephrineReleaseOnStanding_failureOfBaroreflexMediatedVasoconstriction) (lit st_failureOfBaroreflexMediatedVasoconstriction_autonomicDysfunction))

end BioLean.Stress.Parkinsons
