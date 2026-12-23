import BioLean.Stress.Parkinsons.Statements
import BioLean.Stress.Parkinsons.StepStatements
import BioLean.Stress.Parkinsons.SymptomStatements
import BioLean.Stress.Parkinsons.JoinStatements

/-! Rendered by `scripts/diseases/render_step_chains.py` from `data/evidence/parkinsons_links.json`, `data/evidence/parkinsons_step_links.json`, `data/evidence/parkinsons_symptom_links.json`, `data/evidence/parkinsons_join_links.json`. Do not edit by hand.
Step-to-step statements (task G3.10c) chained onto the symptom and gene joins: one derivation per path
of stated links that ends at a symptom. -/

namespace BioLean.Stress.Parkinsons
open Derivation

def chain_st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaProcess (lit st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism))))))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism))))))
def chain_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism)))))
def chain_gene_RIT2_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaPhenotype (lit gene_RIT2_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism))))))
def chain_gene_STK39_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaPhenotype (lit gene_STK39_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism))))))
def chain_gene_GPNMB_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaPhenotype (lit gene_GPNMB_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism))))))
def chain_st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaProcess (lit st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism)))))
def chain_st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaProcess (lit st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism)))))
def chain_st_nigralCellularSenescence_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaProcess (lit st_nigralCellularSenescence_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism))))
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
def chain_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism)))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism)))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism))))
def chain_st_reactiveAstrogliosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaPhenotype (lit st_reactiveAstrogliosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism)))
def chain_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism)))
def chain_gene_PARK7_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism))))
def chain_gene_FYN_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism))))
def chain_st_calciumDysregulation_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaPhenotype (lit st_calciumDysregulation_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism)))
def chain_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism)))
def chain_gene_DNAJC6_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaProcess (lit gene_DNAJC6_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism))))
def chain_gene_SYNJ1_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaProcess (lit gene_SYNJ1_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism))))
def chain_gene_SH3GL2_synapticDysfunction_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaProcess (lit gene_SH3GL2_synapticDysfunction) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism))))
def chain_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism))))
def chain_gene_PINK1_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaProcess (lit gene_PINK1_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism)))))
def chain_gene_PRKN_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaProcess (lit gene_PRKN_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism)))))
def chain_gene_CHCHD2_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism)))))
def chain_gene_FBXO7_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism)))))
def chain_gene_PLA2G6_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism)))))
def chain_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism)))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism))))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism))))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism)))))
def chain_st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_parkinsonism :=
  viaPhenotype (lit st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism)))
def chain_st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency_dopamine_circuit_circuit_parkinsonism :=
  viaProcess (lit st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency) (viaPhenotype (lit dopamine_circuit) (lit circuit_parkinsonism))
def chain_st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaProcess (lit st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia))))))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia))))))
def chain_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia)))))
def chain_gene_RIT2_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaPhenotype (lit gene_RIT2_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia))))))
def chain_gene_STK39_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaPhenotype (lit gene_STK39_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia))))))
def chain_gene_GPNMB_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaPhenotype (lit gene_GPNMB_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia))))))
def chain_st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaProcess (lit st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia)))))
def chain_st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaProcess (lit st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia)))))
def chain_st_nigralCellularSenescence_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaProcess (lit st_nigralCellularSenescence_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia))))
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
def chain_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia)))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia)))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia))))
def chain_st_reactiveAstrogliosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaPhenotype (lit st_reactiveAstrogliosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia)))
def chain_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia)))
def chain_gene_PARK7_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia))))
def chain_gene_FYN_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia))))
def chain_st_calciumDysregulation_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaPhenotype (lit st_calciumDysregulation_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia)))
def chain_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia)))
def chain_gene_DNAJC6_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaProcess (lit gene_DNAJC6_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia))))
def chain_gene_SYNJ1_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaProcess (lit gene_SYNJ1_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia))))
def chain_gene_SH3GL2_synapticDysfunction_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaProcess (lit gene_SH3GL2_synapticDysfunction) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia))))
def chain_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia))))
def chain_gene_PINK1_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaProcess (lit gene_PINK1_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia)))))
def chain_gene_PRKN_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaProcess (lit gene_PRKN_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia)))))
def chain_gene_CHCHD2_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia)))))
def chain_gene_FBXO7_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia)))))
def chain_gene_PLA2G6_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia)))))
def chain_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia)))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia))))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia))))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia)))))
def chain_st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dystonia :=
  viaPhenotype (lit st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia)))
def chain_st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency_dopamine_circuit_circuit_dystonia :=
  viaProcess (lit st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency) (viaPhenotype (lit dopamine_circuit) (lit circuit_dystonia))
def chain_st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaProcess (lit st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor))))))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor))))))
def chain_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor)))))
def chain_gene_RIT2_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaPhenotype (lit gene_RIT2_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor))))))
def chain_gene_STK39_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaPhenotype (lit gene_STK39_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor))))))
def chain_gene_GPNMB_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaPhenotype (lit gene_GPNMB_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor))))))
def chain_st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaProcess (lit st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor)))))
def chain_st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaProcess (lit st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor)))))
def chain_st_nigralCellularSenescence_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaProcess (lit st_nigralCellularSenescence_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor))))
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
def chain_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor)))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor)))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor))))
def chain_st_reactiveAstrogliosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaPhenotype (lit st_reactiveAstrogliosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor)))
def chain_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor)))
def chain_gene_PARK7_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor))))
def chain_gene_FYN_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor))))
def chain_st_calciumDysregulation_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaPhenotype (lit st_calciumDysregulation_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor)))
def chain_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor)))
def chain_gene_DNAJC6_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaProcess (lit gene_DNAJC6_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor))))
def chain_gene_SYNJ1_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaProcess (lit gene_SYNJ1_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor))))
def chain_gene_SH3GL2_synapticDysfunction_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaProcess (lit gene_SH3GL2_synapticDysfunction) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor))))
def chain_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor))))
def chain_gene_PINK1_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaProcess (lit gene_PINK1_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor)))))
def chain_gene_PRKN_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaProcess (lit gene_PRKN_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor)))))
def chain_gene_CHCHD2_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor)))))
def chain_gene_FBXO7_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor)))))
def chain_gene_PLA2G6_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor)))))
def chain_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor)))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor))))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor))))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor)))))
def chain_st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor :=
  viaPhenotype (lit st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor)))
def chain_st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency_dopamine_circuit_circuit_anyTremor :=
  viaProcess (lit st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency) (viaPhenotype (lit dopamine_circuit) (lit circuit_anyTremor))
def chain_st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaProcess (lit st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria))))))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria))))))
def chain_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria)))))
def chain_gene_RIT2_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaPhenotype (lit gene_RIT2_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria))))))
def chain_gene_STK39_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaPhenotype (lit gene_STK39_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria))))))
def chain_gene_GPNMB_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaPhenotype (lit gene_GPNMB_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria))))))
def chain_st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaProcess (lit st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria)))))
def chain_st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaProcess (lit st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria)))))
def chain_st_nigralCellularSenescence_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaProcess (lit st_nigralCellularSenescence_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria))))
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
def chain_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria)))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria)))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria))))
def chain_st_reactiveAstrogliosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaPhenotype (lit st_reactiveAstrogliosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria)))
def chain_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria)))
def chain_gene_PARK7_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria))))
def chain_gene_FYN_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria))))
def chain_st_calciumDysregulation_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaPhenotype (lit st_calciumDysregulation_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria)))
def chain_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria)))
def chain_gene_DNAJC6_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaProcess (lit gene_DNAJC6_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria))))
def chain_gene_SYNJ1_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaProcess (lit gene_SYNJ1_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria))))
def chain_gene_SH3GL2_synapticDysfunction_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaProcess (lit gene_SH3GL2_synapticDysfunction) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria))))
def chain_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria))))
def chain_gene_PINK1_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaProcess (lit gene_PINK1_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria)))))
def chain_gene_PRKN_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaProcess (lit gene_PRKN_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria)))))
def chain_gene_CHCHD2_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria)))))
def chain_gene_FBXO7_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria)))))
def chain_gene_PLA2G6_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria)))))
def chain_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria)))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria))))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria))))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria)))))
def chain_st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_dysarthria :=
  viaPhenotype (lit st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria)))
def chain_st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency_dopamine_circuit_circuit_dysarthria :=
  viaProcess (lit st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency) (viaPhenotype (lit dopamine_circuit) (lit circuit_dysarthria))
def chain_st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaProcess (lit st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance))))))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance))))))
def chain_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance)))))
def chain_gene_RIT2_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaPhenotype (lit gene_RIT2_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance))))))
def chain_gene_STK39_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaPhenotype (lit gene_STK39_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance))))))
def chain_gene_GPNMB_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaPhenotype (lit gene_GPNMB_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance))))))
def chain_st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaProcess (lit st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance)))))
def chain_st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaProcess (lit st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance)))))
def chain_st_nigralCellularSenescence_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaProcess (lit st_nigralCellularSenescence_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance))))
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
def chain_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance)))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance)))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance))))
def chain_st_reactiveAstrogliosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaPhenotype (lit st_reactiveAstrogliosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance)))
def chain_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance)))
def chain_gene_PARK7_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance))))
def chain_gene_FYN_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance))))
def chain_st_calciumDysregulation_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaPhenotype (lit st_calciumDysregulation_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance)))
def chain_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance)))
def chain_gene_DNAJC6_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaProcess (lit gene_DNAJC6_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance))))
def chain_gene_SYNJ1_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaProcess (lit gene_SYNJ1_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance))))
def chain_gene_SH3GL2_synapticDysfunction_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaProcess (lit gene_SH3GL2_synapticDysfunction) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance))))
def chain_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance))))
def chain_gene_PINK1_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaProcess (lit gene_PINK1_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance)))))
def chain_gene_PRKN_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaProcess (lit gene_PRKN_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance)))))
def chain_gene_CHCHD2_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance)))))
def chain_gene_FBXO7_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance)))))
def chain_gene_PLA2G6_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance)))))
def chain_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance)))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance))))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance))))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance)))))
def chain_st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_gaitDisturbance :=
  viaPhenotype (lit st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance)))
def chain_st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency_dopamine_circuit_circuit_gaitDisturbance :=
  viaProcess (lit st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency) (viaPhenotype (lit dopamine_circuit) (lit circuit_gaitDisturbance))
def chain_st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaProcess (lit st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace))))))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace))))))
def chain_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace)))))
def chain_gene_RIT2_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaPhenotype (lit gene_RIT2_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace))))))
def chain_gene_STK39_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaPhenotype (lit gene_STK39_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace))))))
def chain_gene_GPNMB_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaPhenotype (lit gene_GPNMB_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace))))))
def chain_st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaProcess (lit st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace)))))
def chain_st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaProcess (lit st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace)))))
def chain_st_nigralCellularSenescence_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaProcess (lit st_nigralCellularSenescence_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace))))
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
def chain_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace)))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace)))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace))))
def chain_st_reactiveAstrogliosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaPhenotype (lit st_reactiveAstrogliosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace)))
def chain_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace)))
def chain_gene_PARK7_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace))))
def chain_gene_FYN_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace))))
def chain_st_calciumDysregulation_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaPhenotype (lit st_calciumDysregulation_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace)))
def chain_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace)))
def chain_gene_DNAJC6_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaProcess (lit gene_DNAJC6_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace))))
def chain_gene_SYNJ1_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaProcess (lit gene_SYNJ1_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace))))
def chain_gene_SH3GL2_synapticDysfunction_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaProcess (lit gene_SH3GL2_synapticDysfunction) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace))))
def chain_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace))))
def chain_gene_PINK1_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaProcess (lit gene_PINK1_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace)))))
def chain_gene_PRKN_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaProcess (lit gene_PRKN_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace)))))
def chain_gene_CHCHD2_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace)))))
def chain_gene_FBXO7_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace)))))
def chain_gene_PLA2G6_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace)))))
def chain_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace)))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace))))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace))))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace)))))
def chain_st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypomimicFace :=
  viaPhenotype (lit st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace)))
def chain_st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency_dopamine_circuit_circuit_hypomimicFace :=
  viaProcess (lit st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypomimicFace))
def chain_st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaProcess (lit st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait))))))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait))))))
def chain_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait)))))
def chain_gene_RIT2_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaPhenotype (lit gene_RIT2_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait))))))
def chain_gene_STK39_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaPhenotype (lit gene_STK39_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait))))))
def chain_gene_GPNMB_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaPhenotype (lit gene_GPNMB_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait))))))
def chain_st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaProcess (lit st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait)))))
def chain_st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaProcess (lit st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait)))))
def chain_st_nigralCellularSenescence_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaProcess (lit st_nigralCellularSenescence_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait))))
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
def chain_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait)))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait)))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait))))
def chain_st_reactiveAstrogliosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaPhenotype (lit st_reactiveAstrogliosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait)))
def chain_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait)))
def chain_gene_PARK7_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait))))
def chain_gene_FYN_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait))))
def chain_st_calciumDysregulation_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaPhenotype (lit st_calciumDysregulation_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait)))
def chain_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait)))
def chain_gene_DNAJC6_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaProcess (lit gene_DNAJC6_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait))))
def chain_gene_SYNJ1_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaProcess (lit gene_SYNJ1_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait))))
def chain_gene_SH3GL2_synapticDysfunction_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaProcess (lit gene_SH3GL2_synapticDysfunction) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait))))
def chain_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait))))
def chain_gene_PINK1_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaProcess (lit gene_PINK1_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait)))))
def chain_gene_PRKN_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaProcess (lit gene_PRKN_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait)))))
def chain_gene_CHCHD2_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait)))))
def chain_gene_FBXO7_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait)))))
def chain_gene_PLA2G6_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait)))))
def chain_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait)))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait))))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait))))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait)))))
def chain_st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_shufflingGait :=
  viaPhenotype (lit st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait)))
def chain_st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency_dopamine_circuit_circuit_shufflingGait :=
  viaProcess (lit st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency) (viaPhenotype (lit dopamine_circuit) (lit circuit_shufflingGait))
def chain_st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaProcess (lit st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia))))))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia))))))
def chain_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia)))))
def chain_gene_RIT2_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaPhenotype (lit gene_RIT2_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia))))))
def chain_gene_STK39_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaPhenotype (lit gene_STK39_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia))))))
def chain_gene_GPNMB_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaPhenotype (lit gene_GPNMB_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia))))))
def chain_st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaProcess (lit st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia)))))
def chain_st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaProcess (lit st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia)))))
def chain_st_nigralCellularSenescence_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaProcess (lit st_nigralCellularSenescence_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia))))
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
def chain_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia)))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia)))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia))))
def chain_st_reactiveAstrogliosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaPhenotype (lit st_reactiveAstrogliosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia)))
def chain_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia)))
def chain_gene_PARK7_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia))))
def chain_gene_FYN_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia))))
def chain_st_calciumDysregulation_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaPhenotype (lit st_calciumDysregulation_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia)))
def chain_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia)))
def chain_gene_DNAJC6_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaProcess (lit gene_DNAJC6_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia))))
def chain_gene_SYNJ1_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaProcess (lit gene_SYNJ1_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia))))
def chain_gene_SH3GL2_synapticDysfunction_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaProcess (lit gene_SH3GL2_synapticDysfunction) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia))))
def chain_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia))))
def chain_gene_PINK1_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaProcess (lit gene_PINK1_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia)))))
def chain_gene_PRKN_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaProcess (lit gene_PRKN_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia)))))
def chain_gene_CHCHD2_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia)))))
def chain_gene_FBXO7_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia)))))
def chain_gene_PLA2G6_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia)))))
def chain_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia)))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia))))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia))))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia)))))
def chain_st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_akinesia :=
  viaPhenotype (lit st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia)))
def chain_st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency_dopamine_circuit_circuit_akinesia :=
  viaProcess (lit st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency) (viaPhenotype (lit dopamine_circuit) (lit circuit_akinesia))
def chain_st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaProcess (lit st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia))))))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia))))))
def chain_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia)))))
def chain_gene_RIT2_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaPhenotype (lit gene_RIT2_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia))))))
def chain_gene_STK39_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaPhenotype (lit gene_STK39_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia))))))
def chain_gene_GPNMB_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaPhenotype (lit gene_GPNMB_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia))))))
def chain_st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaProcess (lit st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia)))))
def chain_st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaProcess (lit st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia)))))
def chain_st_nigralCellularSenescence_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaProcess (lit st_nigralCellularSenescence_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia))))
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
def chain_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia)))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia)))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia))))
def chain_st_reactiveAstrogliosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaPhenotype (lit st_reactiveAstrogliosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia)))
def chain_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia)))
def chain_gene_PARK7_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia))))
def chain_gene_FYN_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia))))
def chain_st_calciumDysregulation_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaPhenotype (lit st_calciumDysregulation_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia)))
def chain_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia)))
def chain_gene_DNAJC6_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaProcess (lit gene_DNAJC6_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia))))
def chain_gene_SYNJ1_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaProcess (lit gene_SYNJ1_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia))))
def chain_gene_SH3GL2_synapticDysfunction_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaProcess (lit gene_SH3GL2_synapticDysfunction) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia))))
def chain_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia))))
def chain_gene_PINK1_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaProcess (lit gene_PINK1_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia)))))
def chain_gene_PRKN_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaProcess (lit gene_PRKN_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia)))))
def chain_gene_CHCHD2_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia)))))
def chain_gene_FBXO7_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia)))))
def chain_gene_PLA2G6_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia)))))
def chain_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia)))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia))))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia))))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia)))))
def chain_st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypokinesia :=
  viaPhenotype (lit st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia)))
def chain_st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency_dopamine_circuit_circuit_hypokinesia :=
  viaProcess (lit st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypokinesia))
def chain_st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaProcess (lit st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech))))))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech))))))
def chain_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech)))))
def chain_gene_RIT2_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaPhenotype (lit gene_RIT2_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech))))))
def chain_gene_STK39_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaPhenotype (lit gene_STK39_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech))))))
def chain_gene_GPNMB_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaPhenotype (lit gene_GPNMB_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech))))))
def chain_st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaProcess (lit st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech)))))
def chain_st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaProcess (lit st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech)))))
def chain_st_nigralCellularSenescence_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaProcess (lit st_nigralCellularSenescence_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech))))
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
def chain_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech)))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech)))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech))))
def chain_st_reactiveAstrogliosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaPhenotype (lit st_reactiveAstrogliosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech)))
def chain_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech)))
def chain_gene_PARK7_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech))))
def chain_gene_FYN_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech))))
def chain_st_calciumDysregulation_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaPhenotype (lit st_calciumDysregulation_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech)))
def chain_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech)))
def chain_gene_DNAJC6_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaProcess (lit gene_DNAJC6_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech))))
def chain_gene_SYNJ1_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaProcess (lit gene_SYNJ1_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech))))
def chain_gene_SH3GL2_synapticDysfunction_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaProcess (lit gene_SH3GL2_synapticDysfunction) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech))))
def chain_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech))))
def chain_gene_PINK1_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaProcess (lit gene_PINK1_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech)))))
def chain_gene_PRKN_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaProcess (lit gene_PRKN_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech)))))
def chain_gene_CHCHD2_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech)))))
def chain_gene_FBXO7_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech)))))
def chain_gene_PLA2G6_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech)))))
def chain_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech)))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech))))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech))))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech)))))
def chain_st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_monotonicSpeech :=
  viaPhenotype (lit st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech)))
def chain_st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency_dopamine_circuit_circuit_monotonicSpeech :=
  viaProcess (lit st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency) (viaPhenotype (lit dopamine_circuit) (lit circuit_monotonicSpeech))
def chain_st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaProcess (lit st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia))))))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia))))))
def chain_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia)))))
def chain_gene_RIT2_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaPhenotype (lit gene_RIT2_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia))))))
def chain_gene_STK39_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaPhenotype (lit gene_STK39_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia))))))
def chain_gene_GPNMB_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaPhenotype (lit gene_GPNMB_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia))))))
def chain_st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaProcess (lit st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia)))))
def chain_st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaProcess (lit st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia)))))
def chain_st_nigralCellularSenescence_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaProcess (lit st_nigralCellularSenescence_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia))))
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
def chain_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia)))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia)))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia))))
def chain_st_reactiveAstrogliosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaPhenotype (lit st_reactiveAstrogliosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia)))
def chain_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia)))
def chain_gene_PARK7_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia))))
def chain_gene_FYN_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia))))
def chain_st_calciumDysregulation_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaPhenotype (lit st_calciumDysregulation_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia)))
def chain_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia)))
def chain_gene_DNAJC6_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaProcess (lit gene_DNAJC6_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia))))
def chain_gene_SYNJ1_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaProcess (lit gene_SYNJ1_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia))))
def chain_gene_SH3GL2_synapticDysfunction_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaProcess (lit gene_SH3GL2_synapticDysfunction) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia))))
def chain_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia))))
def chain_gene_PINK1_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaProcess (lit gene_PINK1_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia)))))
def chain_gene_PRKN_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaProcess (lit gene_PRKN_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia)))))
def chain_gene_CHCHD2_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia)))))
def chain_gene_FBXO7_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia)))))
def chain_gene_PLA2G6_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia)))))
def chain_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia)))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia))))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia))))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia)))))
def chain_st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_micrographia :=
  viaPhenotype (lit st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia)))
def chain_st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency_dopamine_circuit_circuit_micrographia :=
  viaProcess (lit st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency) (viaPhenotype (lit dopamine_circuit) (lit circuit_micrographia))
def chain_st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaProcess (lit st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait))))))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait))))))
def chain_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait)))))
def chain_gene_RIT2_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaPhenotype (lit gene_RIT2_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait))))))
def chain_gene_STK39_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaPhenotype (lit gene_STK39_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait))))))
def chain_gene_GPNMB_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaPhenotype (lit gene_GPNMB_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait))))))
def chain_st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaProcess (lit st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait)))))
def chain_st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaProcess (lit st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait)))))
def chain_st_nigralCellularSenescence_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaProcess (lit st_nigralCellularSenescence_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait))))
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
def chain_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait)))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait)))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait))))
def chain_st_reactiveAstrogliosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaPhenotype (lit st_reactiveAstrogliosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait)))
def chain_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait)))
def chain_gene_PARK7_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait))))
def chain_gene_FYN_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait))))
def chain_st_calciumDysregulation_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaPhenotype (lit st_calciumDysregulation_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait)))
def chain_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait)))
def chain_gene_DNAJC6_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaProcess (lit gene_DNAJC6_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait))))
def chain_gene_SYNJ1_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaProcess (lit gene_SYNJ1_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait))))
def chain_gene_SH3GL2_synapticDysfunction_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaProcess (lit gene_SH3GL2_synapticDysfunction) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait))))
def chain_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait))))
def chain_gene_PINK1_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaProcess (lit gene_PINK1_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait)))))
def chain_gene_PRKN_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaProcess (lit gene_PRKN_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait)))))
def chain_gene_CHCHD2_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait)))))
def chain_gene_FBXO7_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait)))))
def chain_gene_PLA2G6_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait)))))
def chain_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait)))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait))))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait))))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait)))))
def chain_st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait :=
  viaPhenotype (lit st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait)))
def chain_st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency_dopamine_circuit_circuit_freezingOfGait :=
  viaProcess (lit st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency) (viaPhenotype (lit dopamine_circuit) (lit circuit_freezingOfGait))
def chain_st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaProcess (lit st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice))))))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice))))))
def chain_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice)))))
def chain_gene_RIT2_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaPhenotype (lit gene_RIT2_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice))))))
def chain_gene_STK39_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaPhenotype (lit gene_STK39_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice))))))
def chain_gene_GPNMB_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaPhenotype (lit gene_GPNMB_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice))))))
def chain_st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaProcess (lit st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice)))))
def chain_st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaProcess (lit st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice)))))
def chain_st_nigralCellularSenescence_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaProcess (lit st_nigralCellularSenescence_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice))))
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
def chain_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice)))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice)))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice))))
def chain_st_reactiveAstrogliosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaPhenotype (lit st_reactiveAstrogliosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice)))
def chain_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice)))
def chain_gene_PARK7_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice))))
def chain_gene_FYN_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice))))
def chain_st_calciumDysregulation_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaPhenotype (lit st_calciumDysregulation_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice)))
def chain_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice)))
def chain_gene_DNAJC6_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaProcess (lit gene_DNAJC6_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice))))
def chain_gene_SYNJ1_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaProcess (lit gene_SYNJ1_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice))))
def chain_gene_SH3GL2_synapticDysfunction_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaProcess (lit gene_SH3GL2_synapticDysfunction) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice))))
def chain_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice))))
def chain_gene_PINK1_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaProcess (lit gene_PINK1_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice)))))
def chain_gene_PRKN_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaProcess (lit gene_PRKN_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice)))))
def chain_gene_CHCHD2_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice)))))
def chain_gene_FBXO7_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice)))))
def chain_gene_PLA2G6_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice)))))
def chain_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice)))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice))))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice))))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice)))))
def chain_st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_weakVoice :=
  viaPhenotype (lit st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice)))
def chain_st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency_dopamine_circuit_circuit_weakVoice :=
  viaProcess (lit st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency) (viaPhenotype (lit dopamine_circuit) (lit circuit_weakVoice))
def chain_st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaProcess (lit st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy)))))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy)))))
def chain_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy))))
def chain_gene_RIT2_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaPhenotype (lit gene_RIT2_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy)))))
def chain_gene_STK39_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaPhenotype (lit gene_STK39_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy)))))
def chain_gene_GPNMB_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaPhenotype (lit gene_GPNMB_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy)))))
def chain_st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaProcess (lit st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy))))
def chain_st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaProcess (lit st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy))))
def chain_st_nigralCellularSenescence_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaProcess (lit st_nigralCellularSenescence_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy)))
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
def chain_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy)))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy)))
def chain_st_reactiveAstrogliosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaPhenotype (lit st_reactiveAstrogliosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy))
def chain_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy))
def chain_gene_PARK7_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy)))
def chain_gene_FYN_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy)))
def chain_st_calciumDysregulation_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaPhenotype (lit st_calciumDysregulation_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy))
def chain_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy))
def chain_gene_DNAJC6_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaProcess (lit gene_DNAJC6_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy)))
def chain_gene_SYNJ1_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaProcess (lit gene_SYNJ1_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy)))
def chain_gene_SH3GL2_synapticDysfunction_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaProcess (lit gene_SH3GL2_synapticDysfunction) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy)))
def chain_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy)))
def chain_gene_PINK1_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaProcess (lit gene_PINK1_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy))))
def chain_gene_PRKN_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaProcess (lit gene_PRKN_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy))))
def chain_gene_CHCHD2_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy))))
def chain_gene_FBXO7_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy))))
def chain_gene_PLA2G6_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy))))
def chain_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy)))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy)))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy))))
def chain_st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_apathy :=
  viaPhenotype (lit st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_apathy))
def chain_st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency_dopamine_apathy :=
  viaProcess (lit st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency) (lit dopamine_apathy)
def chain_st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaProcess (lit st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency)))))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency)))))
def chain_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency))))
def chain_gene_RIT2_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaPhenotype (lit gene_RIT2_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency)))))
def chain_gene_STK39_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaPhenotype (lit gene_STK39_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency)))))
def chain_gene_GPNMB_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaPhenotype (lit gene_GPNMB_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency)))))
def chain_st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaProcess (lit st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency))))
def chain_st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaProcess (lit st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency))))
def chain_st_nigralCellularSenescence_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaProcess (lit st_nigralCellularSenescence_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency)))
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
def chain_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency)))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency)))
def chain_st_reactiveAstrogliosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaPhenotype (lit st_reactiveAstrogliosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency))
def chain_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency))
def chain_gene_PARK7_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency)))
def chain_gene_FYN_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency)))
def chain_st_calciumDysregulation_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaPhenotype (lit st_calciumDysregulation_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency))
def chain_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency))
def chain_gene_DNAJC6_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaProcess (lit gene_DNAJC6_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency)))
def chain_gene_SYNJ1_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaProcess (lit gene_SYNJ1_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency)))
def chain_gene_SH3GL2_synapticDysfunction_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaProcess (lit gene_SH3GL2_synapticDysfunction) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency)))
def chain_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency)))
def chain_gene_PINK1_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaProcess (lit gene_PINK1_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency))))
def chain_gene_PRKN_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaProcess (lit gene_PRKN_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency))))
def chain_gene_CHCHD2_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency))))
def chain_gene_FBXO7_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency))))
def chain_gene_PLA2G6_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency))))
def chain_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency)))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency)))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency))))
def chain_st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_urinaryUrgency :=
  viaPhenotype (lit st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_urinaryUrgency))
def chain_st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency_dopamine_urinaryUrgency :=
  viaProcess (lit st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency) (lit dopamine_urinaryUrgency)
def chain_st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_lewyBodies :=
  viaProcess (lit st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (lit aggregation_lewyBodies))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_lewyBodies :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (lit aggregation_lewyBodies))
def chain_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_lewyBodies :=
  viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_lewyBodies)
def chain_gene_RIT2_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_lewyBodies :=
  viaPhenotype (lit gene_RIT2_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_lewyBodies))
def chain_gene_STK39_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_lewyBodies :=
  viaPhenotype (lit gene_STK39_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_lewyBodies))
def chain_gene_GPNMB_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_lewyBodies :=
  viaPhenotype (lit gene_GPNMB_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_lewyBodies))
def chain_st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation_aggregation_lewyBodies :=
  viaProcess (lit st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation) (lit aggregation_lewyBodies)
def chain_st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation_aggregation_lewyBodies :=
  viaProcess (lit st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation) (lit aggregation_lewyBodies)
def chain_st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_dementia :=
  viaProcess (lit st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (lit aggregation_dementia))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_dementia :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (lit aggregation_dementia))
def chain_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_dementia :=
  viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_dementia)
def chain_gene_RIT2_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_dementia :=
  viaPhenotype (lit gene_RIT2_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_dementia))
def chain_gene_STK39_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_dementia :=
  viaPhenotype (lit gene_STK39_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_dementia))
def chain_gene_GPNMB_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_dementia :=
  viaPhenotype (lit gene_GPNMB_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_dementia))
def chain_st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation_aggregation_dementia :=
  viaProcess (lit st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation) (lit aggregation_dementia)
def chain_st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation_aggregation_dementia :=
  viaProcess (lit st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation) (lit aggregation_dementia)
def chain_st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_hallucinations :=
  viaProcess (lit st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (lit aggregation_hallucinations))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_hallucinations :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (lit aggregation_hallucinations))
def chain_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_hallucinations :=
  viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_hallucinations)
def chain_gene_RIT2_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_hallucinations :=
  viaPhenotype (lit gene_RIT2_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_hallucinations))
def chain_gene_STK39_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_hallucinations :=
  viaPhenotype (lit gene_STK39_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_hallucinations))
def chain_gene_GPNMB_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_hallucinations :=
  viaPhenotype (lit gene_GPNMB_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_hallucinations))
def chain_st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation_aggregation_hallucinations :=
  viaProcess (lit st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation) (lit aggregation_hallucinations)
def chain_st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation_aggregation_hallucinations :=
  viaProcess (lit st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation) (lit aggregation_hallucinations)
def chain_st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_visualHallucination :=
  viaProcess (lit st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (lit aggregation_visualHallucination))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_visualHallucination :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (lit aggregation_visualHallucination))
def chain_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_visualHallucination :=
  viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_visualHallucination)
def chain_gene_RIT2_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_visualHallucination :=
  viaPhenotype (lit gene_RIT2_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_visualHallucination))
def chain_gene_STK39_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_visualHallucination :=
  viaPhenotype (lit gene_STK39_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_visualHallucination))
def chain_gene_GPNMB_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_visualHallucination :=
  viaPhenotype (lit gene_GPNMB_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_visualHallucination))
def chain_st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation_aggregation_visualHallucination :=
  viaProcess (lit st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation) (lit aggregation_visualHallucination)
def chain_st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation_aggregation_visualHallucination :=
  viaProcess (lit st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation) (lit aggregation_visualHallucination)
def chain_st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_cognitiveImpairment :=
  viaProcess (lit st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (lit aggregation_cognitiveImpairment))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_cognitiveImpairment :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (lit aggregation_cognitiveImpairment))
def chain_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_cognitiveImpairment :=
  viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_cognitiveImpairment)
def chain_gene_RIT2_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_cognitiveImpairment :=
  viaPhenotype (lit gene_RIT2_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_cognitiveImpairment))
def chain_gene_STK39_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_cognitiveImpairment :=
  viaPhenotype (lit gene_STK39_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_cognitiveImpairment))
def chain_gene_GPNMB_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_cognitiveImpairment :=
  viaPhenotype (lit gene_GPNMB_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_cognitiveImpairment))
def chain_st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation_aggregation_cognitiveImpairment :=
  viaProcess (lit st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation) (lit aggregation_cognitiveImpairment)
def chain_st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation_aggregation_cognitiveImpairment :=
  viaProcess (lit st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation) (lit aggregation_cognitiveImpairment)
def chain_st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_mentalDeterioration :=
  viaProcess (lit st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (lit aggregation_mentalDeterioration))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_mentalDeterioration :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (lit aggregation_mentalDeterioration))
def chain_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_mentalDeterioration :=
  viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_mentalDeterioration)
def chain_gene_RIT2_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_mentalDeterioration :=
  viaPhenotype (lit gene_RIT2_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_mentalDeterioration))
def chain_gene_STK39_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_mentalDeterioration :=
  viaPhenotype (lit gene_STK39_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_mentalDeterioration))
def chain_gene_GPNMB_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_mentalDeterioration :=
  viaPhenotype (lit gene_GPNMB_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_mentalDeterioration))
def chain_st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation_aggregation_mentalDeterioration :=
  viaProcess (lit st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation) (lit aggregation_mentalDeterioration)
def chain_st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation_aggregation_mentalDeterioration :=
  viaProcess (lit st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation) (lit aggregation_mentalDeterioration)
def chain_st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_hyposmia :=
  viaProcess (lit st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (lit aggregation_hyposmia))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_hyposmia :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (lit aggregation_hyposmia))
def chain_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_hyposmia :=
  viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_hyposmia)
def chain_gene_RIT2_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_hyposmia :=
  viaPhenotype (lit gene_RIT2_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_hyposmia))
def chain_gene_STK39_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_hyposmia :=
  viaPhenotype (lit gene_STK39_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_hyposmia))
def chain_gene_GPNMB_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_hyposmia :=
  viaPhenotype (lit gene_GPNMB_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_hyposmia))
def chain_st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation_aggregation_hyposmia :=
  viaProcess (lit st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation) (lit aggregation_hyposmia)
def chain_st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation_aggregation_hyposmia :=
  viaProcess (lit st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation) (lit aggregation_hyposmia)
def chain_st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_dysphagia :=
  viaProcess (lit st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (lit aggregation_dysphagia))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_dysphagia :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (lit aggregation_dysphagia))
def chain_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_dysphagia :=
  viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_dysphagia)
def chain_gene_RIT2_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_dysphagia :=
  viaPhenotype (lit gene_RIT2_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_dysphagia))
def chain_gene_STK39_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_dysphagia :=
  viaPhenotype (lit gene_STK39_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_dysphagia))
def chain_gene_GPNMB_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_dysphagia :=
  viaPhenotype (lit gene_GPNMB_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_dysphagia))
def chain_st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation_aggregation_dysphagia :=
  viaProcess (lit st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation) (lit aggregation_dysphagia)
def chain_st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation_aggregation_dysphagia :=
  viaProcess (lit st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation) (lit aggregation_dysphagia)
def chain_st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_nigralGliosis :=
  viaProcess (lit st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (lit inflammation_nigralGliosis)))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_nigralGliosis :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (lit inflammation_nigralGliosis)))
def chain_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_nigralGliosis :=
  viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (lit inflammation_nigralGliosis))
def chain_gene_RIT2_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_nigralGliosis :=
  viaPhenotype (lit gene_RIT2_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (lit inflammation_nigralGliosis)))
def chain_gene_STK39_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_nigralGliosis :=
  viaPhenotype (lit gene_STK39_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (lit inflammation_nigralGliosis)))
def chain_gene_GPNMB_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_nigralGliosis :=
  viaPhenotype (lit gene_GPNMB_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (lit inflammation_nigralGliosis)))
def chain_st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_nigralGliosis :=
  viaProcess (lit st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (lit inflammation_nigralGliosis))
def chain_st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_nigralGliosis :=
  viaProcess (lit st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (lit inflammation_nigralGliosis))
def chain_st_nigralCellularSenescence_neuroinflammation_inflammation_nigralGliosis :=
  viaProcess (lit st_nigralCellularSenescence_neuroinflammation) (lit inflammation_nigralGliosis)
def chain_st_bloodBrainBarrierDysfunction_neuroinflammation_inflammation_nigralGliosis :=
  viaProcess (lit st_bloodBrainBarrierDysfunction_neuroinflammation) (lit inflammation_nigralGliosis)
def chain_st_serotonergicRapheNeuronLoss_serotonergicTransmission_serotonin_depression :=
  viaProcess (lit st_serotonergicRapheNeuronLoss_serotonergicTransmission) (lit serotonin_depression)
def chain_st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_sleepDisturbance :=
  viaProcess (lit st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (lit aggregation_sleepDisturbance))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_sleepDisturbance :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (lit aggregation_sleepDisturbance))
def chain_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_sleepDisturbance :=
  viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_sleepDisturbance)
def chain_gene_RIT2_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_sleepDisturbance :=
  viaPhenotype (lit gene_RIT2_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_sleepDisturbance))
def chain_gene_STK39_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_sleepDisturbance :=
  viaPhenotype (lit gene_STK39_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_sleepDisturbance))
def chain_gene_GPNMB_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_sleepDisturbance :=
  viaPhenotype (lit gene_GPNMB_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_sleepDisturbance))
def chain_st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation_aggregation_sleepDisturbance :=
  viaProcess (lit st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation) (lit aggregation_sleepDisturbance)
def chain_st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation_aggregation_sleepDisturbance :=
  viaProcess (lit st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation) (lit aggregation_sleepDisturbance)
def chain_st_serotonergicRapheNeuronLoss_serotonergicTransmission_serotonin_anxiety :=
  viaProcess (lit st_serotonergicRapheNeuronLoss_serotonergicTransmission) (lit serotonin_anxiety)
def chain_st_serotonergicRapheNeuronLoss_serotonergicTransmission_serotonin_fatigue :=
  viaProcess (lit st_serotonergicRapheNeuronLoss_serotonergicTransmission) (lit serotonin_fatigue)
def chain_st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaProcess (lit st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades))))))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades))))))
def chain_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades)))))
def chain_gene_RIT2_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaPhenotype (lit gene_RIT2_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades))))))
def chain_gene_STK39_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaPhenotype (lit gene_STK39_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades))))))
def chain_gene_GPNMB_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaPhenotype (lit gene_GPNMB_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades))))))
def chain_st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaProcess (lit st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades)))))
def chain_st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaProcess (lit st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades)))))
def chain_st_nigralCellularSenescence_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaProcess (lit st_nigralCellularSenescence_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades))))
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
def chain_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades)))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades)))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades))))
def chain_st_reactiveAstrogliosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaPhenotype (lit st_reactiveAstrogliosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades)))
def chain_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades)))
def chain_gene_PARK7_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades))))
def chain_gene_FYN_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades))))
def chain_st_calciumDysregulation_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaPhenotype (lit st_calciumDysregulation_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades)))
def chain_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades)))
def chain_gene_DNAJC6_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaProcess (lit gene_DNAJC6_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades))))
def chain_gene_SYNJ1_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaProcess (lit gene_SYNJ1_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades))))
def chain_gene_SH3GL2_synapticDysfunction_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaProcess (lit gene_SH3GL2_synapticDysfunction) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades))))
def chain_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades))))
def chain_gene_PINK1_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaProcess (lit gene_PINK1_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades)))))
def chain_gene_PRKN_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaProcess (lit gene_PRKN_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades)))))
def chain_gene_CHCHD2_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades)))))
def chain_gene_FBXO7_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades)))))
def chain_gene_PLA2G6_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades)))))
def chain_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades)))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades))))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades))))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades)))))
def chain_st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_hypometricSaccades :=
  viaPhenotype (lit st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades)))
def chain_st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency_dopamine_circuit_circuit_hypometricSaccades :=
  viaProcess (lit st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency) (viaPhenotype (lit dopamine_circuit) (lit circuit_hypometricSaccades))
def chain_st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaProcess (lit st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder)))))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder)))))
def chain_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder))))
def chain_gene_RIT2_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaPhenotype (lit gene_RIT2_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder)))))
def chain_gene_STK39_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaPhenotype (lit gene_STK39_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder)))))
def chain_gene_GPNMB_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaPhenotype (lit gene_GPNMB_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder)))))
def chain_st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaProcess (lit st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder))))
def chain_st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaProcess (lit st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder))))
def chain_st_nigralCellularSenescence_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaProcess (lit st_nigralCellularSenescence_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder)))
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
def chain_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder)))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder)))
def chain_st_reactiveAstrogliosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaPhenotype (lit st_reactiveAstrogliosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder))
def chain_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder))
def chain_gene_PARK7_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder)))
def chain_gene_FYN_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder)))
def chain_st_calciumDysregulation_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaPhenotype (lit st_calciumDysregulation_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder))
def chain_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder))
def chain_gene_DNAJC6_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaProcess (lit gene_DNAJC6_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder)))
def chain_gene_SYNJ1_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaProcess (lit gene_SYNJ1_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder)))
def chain_gene_SH3GL2_synapticDysfunction_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaProcess (lit gene_SH3GL2_synapticDysfunction) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder)))
def chain_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder)))
def chain_gene_PINK1_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaProcess (lit gene_PINK1_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder))))
def chain_gene_PRKN_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaProcess (lit gene_PRKN_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder))))
def chain_gene_CHCHD2_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder))))
def chain_gene_FBXO7_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder))))
def chain_gene_PLA2G6_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder))))
def chain_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder)))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder)))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder))))
def chain_st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_neurogenicBladder :=
  viaPhenotype (lit st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_neurogenicBladder))
def chain_st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency_dopamine_neurogenicBladder :=
  viaProcess (lit st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency) (lit dopamine_neurogenicBladder)
def chain_st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_hyperactiveBladder :=
  viaProcess (lit st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_hyperactiveBladder)))))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_hyperactiveBladder :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_hyperactiveBladder)))))
def chain_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_hyperactiveBladder :=
  viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_hyperactiveBladder))))
def chain_gene_RIT2_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_hyperactiveBladder :=
  viaPhenotype (lit gene_RIT2_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_hyperactiveBladder)))))
def chain_gene_STK39_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_hyperactiveBladder :=
  viaPhenotype (lit gene_STK39_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_hyperactiveBladder)))))
def chain_gene_GPNMB_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_hyperactiveBladder :=
  viaPhenotype (lit gene_GPNMB_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_hyperactiveBladder)))))
def chain_st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_hyperactiveBladder :=
  viaProcess (lit st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_hyperactiveBladder))))
def chain_st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_hyperactiveBladder :=
  viaProcess (lit st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_hyperactiveBladder))))
def chain_st_nigralCellularSenescence_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_hyperactiveBladder :=
  viaProcess (lit st_nigralCellularSenescence_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_hyperactiveBladder)))
def chain_st_bloodBrainBarrierDysfunction_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_hyperactiveBladder :=
  viaProcess (lit st_bloodBrainBarrierDysfunction_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_hyperactiveBladder)))
def chain_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_hyperactiveBladder :=
  viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_hyperactiveBladder))
def chain_gene_PINK1_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_hyperactiveBladder :=
  viaProcess (lit gene_PINK1_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_hyperactiveBladder)))
def chain_gene_PRKN_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_hyperactiveBladder :=
  viaProcess (lit gene_PRKN_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_hyperactiveBladder)))
def chain_gene_CHCHD2_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_hyperactiveBladder :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_hyperactiveBladder)))
def chain_gene_FBXO7_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_hyperactiveBladder :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_hyperactiveBladder)))
def chain_gene_PLA2G6_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_hyperactiveBladder :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_hyperactiveBladder)))
def chain_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_hyperactiveBladder :=
  viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_hyperactiveBladder)))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_hyperactiveBladder :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_hyperactiveBladder))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_hyperactiveBladder :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_hyperactiveBladder))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_hyperactiveBladder :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_hyperactiveBladder)))
def chain_st_reactiveAstrogliosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_hyperactiveBladder :=
  viaPhenotype (lit st_reactiveAstrogliosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_hyperactiveBladder))
def chain_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_hyperactiveBladder :=
  viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_hyperactiveBladder))
def chain_gene_PARK7_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_hyperactiveBladder :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_hyperactiveBladder)))
def chain_gene_FYN_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_hyperactiveBladder :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_hyperactiveBladder)))
def chain_st_calciumDysregulation_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_hyperactiveBladder :=
  viaPhenotype (lit st_calciumDysregulation_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_hyperactiveBladder))
def chain_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_hyperactiveBladder :=
  viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_hyperactiveBladder))
def chain_gene_DNAJC6_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_hyperactiveBladder :=
  viaProcess (lit gene_DNAJC6_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_hyperactiveBladder)))
def chain_gene_SYNJ1_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_hyperactiveBladder :=
  viaProcess (lit gene_SYNJ1_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_hyperactiveBladder)))
def chain_gene_SH3GL2_synapticDysfunction_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_hyperactiveBladder :=
  viaProcess (lit gene_SH3GL2_synapticDysfunction) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_hyperactiveBladder)))
def chain_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_hyperactiveBladder :=
  viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_hyperactiveBladder)))
def chain_gene_PINK1_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_hyperactiveBladder :=
  viaProcess (lit gene_PINK1_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_hyperactiveBladder))))
def chain_gene_PRKN_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_hyperactiveBladder :=
  viaProcess (lit gene_PRKN_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_hyperactiveBladder))))
def chain_gene_CHCHD2_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_hyperactiveBladder :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_hyperactiveBladder))))
def chain_gene_FBXO7_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_hyperactiveBladder :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_hyperactiveBladder))))
def chain_gene_PLA2G6_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_hyperactiveBladder :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_hyperactiveBladder))))
def chain_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_hyperactiveBladder :=
  viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_hyperactiveBladder))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_hyperactiveBladder :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_hyperactiveBladder)))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_hyperactiveBladder :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_hyperactiveBladder)))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_hyperactiveBladder :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_hyperactiveBladder))))
def chain_st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_hyperactiveBladder :=
  viaPhenotype (lit st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_hyperactiveBladder))
def chain_st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency_dopamine_hyperactiveBladder :=
  viaProcess (lit st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency) (lit dopamine_hyperactiveBladder)
def chain_st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_posturalTremor :=
  viaProcess (lit st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_posturalTremor))))))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_posturalTremor :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_posturalTremor))))))
def chain_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_posturalTremor :=
  viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_posturalTremor)))))
def chain_gene_RIT2_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_posturalTremor :=
  viaPhenotype (lit gene_RIT2_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_posturalTremor))))))
def chain_gene_STK39_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_posturalTremor :=
  viaPhenotype (lit gene_STK39_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_posturalTremor))))))
def chain_gene_GPNMB_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_posturalTremor :=
  viaPhenotype (lit gene_GPNMB_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_posturalTremor))))))
def chain_st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_posturalTremor :=
  viaProcess (lit st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_posturalTremor)))))
def chain_st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_posturalTremor :=
  viaProcess (lit st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_posturalTremor)))))
def chain_st_nigralCellularSenescence_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_posturalTremor :=
  viaProcess (lit st_nigralCellularSenescence_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_posturalTremor))))
def chain_st_bloodBrainBarrierDysfunction_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_posturalTremor :=
  viaProcess (lit st_bloodBrainBarrierDysfunction_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_posturalTremor))))
def chain_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_posturalTremor :=
  viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_posturalTremor)))
def chain_gene_PINK1_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_posturalTremor :=
  viaProcess (lit gene_PINK1_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_posturalTremor))))
def chain_gene_PRKN_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_posturalTremor :=
  viaProcess (lit gene_PRKN_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_posturalTremor))))
def chain_gene_CHCHD2_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_posturalTremor :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_posturalTremor))))
def chain_gene_FBXO7_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_posturalTremor :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_posturalTremor))))
def chain_gene_PLA2G6_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_posturalTremor :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_posturalTremor))))
def chain_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_posturalTremor :=
  viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_posturalTremor))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_posturalTremor :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_posturalTremor)))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_posturalTremor :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_posturalTremor)))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_posturalTremor :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_posturalTremor))))
def chain_st_reactiveAstrogliosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_posturalTremor :=
  viaPhenotype (lit st_reactiveAstrogliosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_posturalTremor)))
def chain_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_posturalTremor :=
  viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_posturalTremor)))
def chain_gene_PARK7_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_posturalTremor :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_posturalTremor))))
def chain_gene_FYN_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_posturalTremor :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_posturalTremor))))
def chain_st_calciumDysregulation_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_posturalTremor :=
  viaPhenotype (lit st_calciumDysregulation_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_posturalTremor)))
def chain_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_posturalTremor :=
  viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_posturalTremor)))
def chain_gene_DNAJC6_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_posturalTremor :=
  viaProcess (lit gene_DNAJC6_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_posturalTremor))))
def chain_gene_SYNJ1_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_posturalTremor :=
  viaProcess (lit gene_SYNJ1_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_posturalTremor))))
def chain_gene_SH3GL2_synapticDysfunction_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_posturalTremor :=
  viaProcess (lit gene_SH3GL2_synapticDysfunction) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_posturalTremor))))
def chain_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_posturalTremor :=
  viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_posturalTremor))))
def chain_gene_PINK1_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_posturalTremor :=
  viaProcess (lit gene_PINK1_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_posturalTremor)))))
def chain_gene_PRKN_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_posturalTremor :=
  viaProcess (lit gene_PRKN_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_posturalTremor)))))
def chain_gene_CHCHD2_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_posturalTremor :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_posturalTremor)))))
def chain_gene_FBXO7_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_posturalTremor :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_posturalTremor)))))
def chain_gene_PLA2G6_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_posturalTremor :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_posturalTremor)))))
def chain_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_posturalTremor :=
  viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_posturalTremor)))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_posturalTremor :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_posturalTremor))))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_posturalTremor :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_posturalTremor))))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_posturalTremor :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_posturalTremor)))))
def chain_st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_posturalTremor :=
  viaPhenotype (lit st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_posturalTremor)))
def chain_st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency_dopamine_circuit_circuit_posturalTremor :=
  viaProcess (lit st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency) (viaPhenotype (lit dopamine_circuit) (lit circuit_posturalTremor))
def chain_st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_neuronLossCNS :=
  viaProcess (lit st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (lit aggregation_neuronLossCNS))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_neuronLossCNS :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (lit aggregation_neuronLossCNS))
def chain_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_neuronLossCNS :=
  viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_neuronLossCNS)
def chain_gene_RIT2_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_neuronLossCNS :=
  viaPhenotype (lit gene_RIT2_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_neuronLossCNS))
def chain_gene_STK39_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_neuronLossCNS :=
  viaPhenotype (lit gene_STK39_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_neuronLossCNS))
def chain_gene_GPNMB_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_neuronLossCNS :=
  viaPhenotype (lit gene_GPNMB_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_neuronLossCNS))
def chain_st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation_aggregation_neuronLossCNS :=
  viaProcess (lit st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation) (lit aggregation_neuronLossCNS)
def chain_st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation_aggregation_neuronLossCNS :=
  viaProcess (lit st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation) (lit aggregation_neuronLossCNS)
def chain_st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_corticalAtrophy :=
  viaProcess (lit st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (lit aggregation_corticalAtrophy))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_corticalAtrophy :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (lit aggregation_corticalAtrophy))
def chain_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_corticalAtrophy :=
  viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_corticalAtrophy)
def chain_gene_RIT2_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_corticalAtrophy :=
  viaPhenotype (lit gene_RIT2_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_corticalAtrophy))
def chain_gene_STK39_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_corticalAtrophy :=
  viaPhenotype (lit gene_STK39_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_corticalAtrophy))
def chain_gene_GPNMB_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_corticalAtrophy :=
  viaPhenotype (lit gene_GPNMB_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_corticalAtrophy))
def chain_st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation_aggregation_corticalAtrophy :=
  viaProcess (lit st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation) (lit aggregation_corticalAtrophy)
def chain_st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation_aggregation_corticalAtrophy :=
  viaProcess (lit st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation) (lit aggregation_corticalAtrophy)
def chain_st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_frequentFalls :=
  viaProcess (lit st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_frequentFalls)))))))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_frequentFalls :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_frequentFalls)))))))
def chain_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_frequentFalls :=
  viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_frequentFalls))))))
def chain_gene_RIT2_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_frequentFalls :=
  viaPhenotype (lit gene_RIT2_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_frequentFalls)))))))
def chain_gene_STK39_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_frequentFalls :=
  viaPhenotype (lit gene_STK39_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_frequentFalls)))))))
def chain_gene_GPNMB_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_frequentFalls :=
  viaPhenotype (lit gene_GPNMB_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_frequentFalls)))))))
def chain_st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_frequentFalls :=
  viaProcess (lit st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_frequentFalls))))))
def chain_st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_frequentFalls :=
  viaProcess (lit st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_frequentFalls))))))
def chain_st_nigralCellularSenescence_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_frequentFalls :=
  viaProcess (lit st_nigralCellularSenescence_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_frequentFalls)))))
def chain_st_bloodBrainBarrierDysfunction_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_frequentFalls :=
  viaProcess (lit st_bloodBrainBarrierDysfunction_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_frequentFalls)))))
def chain_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_frequentFalls :=
  viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_frequentFalls))))
def chain_gene_PINK1_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_frequentFalls :=
  viaProcess (lit gene_PINK1_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_frequentFalls)))))
def chain_gene_PRKN_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_frequentFalls :=
  viaProcess (lit gene_PRKN_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_frequentFalls)))))
def chain_gene_CHCHD2_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_frequentFalls :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_frequentFalls)))))
def chain_gene_FBXO7_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_frequentFalls :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_frequentFalls)))))
def chain_gene_PLA2G6_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_frequentFalls :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_frequentFalls)))))
def chain_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_frequentFalls :=
  viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_frequentFalls)))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_frequentFalls :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_frequentFalls))))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_frequentFalls :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_frequentFalls))))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_frequentFalls :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_frequentFalls)))))
def chain_st_reactiveAstrogliosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_frequentFalls :=
  viaPhenotype (lit st_reactiveAstrogliosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_frequentFalls))))
def chain_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_frequentFalls :=
  viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_frequentFalls))))
def chain_gene_PARK7_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_frequentFalls :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_frequentFalls)))))
def chain_gene_FYN_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_frequentFalls :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_frequentFalls)))))
def chain_st_calciumDysregulation_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_frequentFalls :=
  viaPhenotype (lit st_calciumDysregulation_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_frequentFalls))))
def chain_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_frequentFalls :=
  viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_frequentFalls))))
def chain_gene_DNAJC6_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_frequentFalls :=
  viaProcess (lit gene_DNAJC6_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_frequentFalls)))))
def chain_gene_SYNJ1_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_frequentFalls :=
  viaProcess (lit gene_SYNJ1_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_frequentFalls)))))
def chain_gene_SH3GL2_synapticDysfunction_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_frequentFalls :=
  viaProcess (lit gene_SH3GL2_synapticDysfunction) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_frequentFalls)))))
def chain_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_frequentFalls :=
  viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_frequentFalls)))))
def chain_gene_PINK1_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_frequentFalls :=
  viaProcess (lit gene_PINK1_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_frequentFalls))))))
def chain_gene_PRKN_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_frequentFalls :=
  viaProcess (lit gene_PRKN_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_frequentFalls))))))
def chain_gene_CHCHD2_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_frequentFalls :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_frequentFalls))))))
def chain_gene_FBXO7_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_frequentFalls :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_frequentFalls))))))
def chain_gene_PLA2G6_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_frequentFalls :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_frequentFalls))))))
def chain_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_frequentFalls :=
  viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_frequentFalls))))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_frequentFalls :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_frequentFalls)))))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_frequentFalls :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_frequentFalls)))))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_frequentFalls :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_frequentFalls))))))
def chain_st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_frequentFalls :=
  viaPhenotype (lit st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_frequentFalls))))
def chain_st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency_dopamine_circuit_circuit_instability_instability_frequentFalls :=
  viaProcess (lit st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_frequentFalls)))
def chain_st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_lossOfAmbulation :=
  viaProcess (lit st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_lossOfAmbulation)))))))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_lossOfAmbulation :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_lossOfAmbulation)))))))
def chain_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_lossOfAmbulation :=
  viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_lossOfAmbulation))))))
def chain_gene_RIT2_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_lossOfAmbulation :=
  viaPhenotype (lit gene_RIT2_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_lossOfAmbulation)))))))
def chain_gene_STK39_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_lossOfAmbulation :=
  viaPhenotype (lit gene_STK39_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_lossOfAmbulation)))))))
def chain_gene_GPNMB_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_lossOfAmbulation :=
  viaPhenotype (lit gene_GPNMB_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_lossOfAmbulation)))))))
def chain_st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_lossOfAmbulation :=
  viaProcess (lit st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_lossOfAmbulation))))))
def chain_st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_lossOfAmbulation :=
  viaProcess (lit st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_lossOfAmbulation))))))
def chain_st_nigralCellularSenescence_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_lossOfAmbulation :=
  viaProcess (lit st_nigralCellularSenescence_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_lossOfAmbulation)))))
def chain_st_bloodBrainBarrierDysfunction_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_lossOfAmbulation :=
  viaProcess (lit st_bloodBrainBarrierDysfunction_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_lossOfAmbulation)))))
def chain_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_lossOfAmbulation :=
  viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_lossOfAmbulation))))
def chain_gene_PINK1_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_lossOfAmbulation :=
  viaProcess (lit gene_PINK1_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_lossOfAmbulation)))))
def chain_gene_PRKN_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_lossOfAmbulation :=
  viaProcess (lit gene_PRKN_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_lossOfAmbulation)))))
def chain_gene_CHCHD2_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_lossOfAmbulation :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_lossOfAmbulation)))))
def chain_gene_FBXO7_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_lossOfAmbulation :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_lossOfAmbulation)))))
def chain_gene_PLA2G6_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_lossOfAmbulation :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_lossOfAmbulation)))))
def chain_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_lossOfAmbulation :=
  viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_lossOfAmbulation)))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_lossOfAmbulation :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_lossOfAmbulation))))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_lossOfAmbulation :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_lossOfAmbulation))))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_lossOfAmbulation :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_lossOfAmbulation)))))
def chain_st_reactiveAstrogliosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_lossOfAmbulation :=
  viaPhenotype (lit st_reactiveAstrogliosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_lossOfAmbulation))))
def chain_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_lossOfAmbulation :=
  viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_lossOfAmbulation))))
def chain_gene_PARK7_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_lossOfAmbulation :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_lossOfAmbulation)))))
def chain_gene_FYN_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_lossOfAmbulation :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_lossOfAmbulation)))))
def chain_st_calciumDysregulation_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_lossOfAmbulation :=
  viaPhenotype (lit st_calciumDysregulation_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_lossOfAmbulation))))
def chain_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_lossOfAmbulation :=
  viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_lossOfAmbulation))))
def chain_gene_DNAJC6_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_lossOfAmbulation :=
  viaProcess (lit gene_DNAJC6_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_lossOfAmbulation)))))
def chain_gene_SYNJ1_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_lossOfAmbulation :=
  viaProcess (lit gene_SYNJ1_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_lossOfAmbulation)))))
def chain_gene_SH3GL2_synapticDysfunction_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_lossOfAmbulation :=
  viaProcess (lit gene_SH3GL2_synapticDysfunction) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_lossOfAmbulation)))))
def chain_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_lossOfAmbulation :=
  viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_lossOfAmbulation)))))
def chain_gene_PINK1_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_lossOfAmbulation :=
  viaProcess (lit gene_PINK1_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_lossOfAmbulation))))))
def chain_gene_PRKN_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_lossOfAmbulation :=
  viaProcess (lit gene_PRKN_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_lossOfAmbulation))))))
def chain_gene_CHCHD2_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_lossOfAmbulation :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_lossOfAmbulation))))))
def chain_gene_FBXO7_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_lossOfAmbulation :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_lossOfAmbulation))))))
def chain_gene_PLA2G6_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_lossOfAmbulation :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_lossOfAmbulation))))))
def chain_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_lossOfAmbulation :=
  viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_lossOfAmbulation))))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_lossOfAmbulation :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_lossOfAmbulation)))))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_lossOfAmbulation :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_lossOfAmbulation)))))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_lossOfAmbulation :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_lossOfAmbulation))))))
def chain_st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_instability_instability_lossOfAmbulation :=
  viaPhenotype (lit st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_lossOfAmbulation))))
def chain_st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency_dopamine_circuit_circuit_instability_instability_lossOfAmbulation :=
  viaProcess (lit st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_instability) (lit instability_lossOfAmbulation)))
def chain_st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence :=
  viaProcess (lit st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_impairedConvergence))))))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_impairedConvergence))))))
def chain_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence :=
  viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_impairedConvergence)))))
def chain_gene_RIT2_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence :=
  viaPhenotype (lit gene_RIT2_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_impairedConvergence))))))
def chain_gene_STK39_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence :=
  viaPhenotype (lit gene_STK39_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_impairedConvergence))))))
def chain_gene_GPNMB_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence :=
  viaPhenotype (lit gene_GPNMB_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_impairedConvergence))))))
def chain_st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence :=
  viaProcess (lit st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_impairedConvergence)))))
def chain_st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence :=
  viaProcess (lit st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_impairedConvergence)))))
def chain_st_nigralCellularSenescence_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence :=
  viaProcess (lit st_nigralCellularSenescence_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_impairedConvergence))))
def chain_st_bloodBrainBarrierDysfunction_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence :=
  viaProcess (lit st_bloodBrainBarrierDysfunction_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_impairedConvergence))))
def chain_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence :=
  viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_impairedConvergence)))
def chain_gene_PINK1_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence :=
  viaProcess (lit gene_PINK1_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_impairedConvergence))))
def chain_gene_PRKN_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence :=
  viaProcess (lit gene_PRKN_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_impairedConvergence))))
def chain_gene_CHCHD2_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_impairedConvergence))))
def chain_gene_FBXO7_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_impairedConvergence))))
def chain_gene_PLA2G6_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_impairedConvergence))))
def chain_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence :=
  viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_impairedConvergence))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_impairedConvergence)))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_impairedConvergence)))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_impairedConvergence))))
def chain_st_reactiveAstrogliosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence :=
  viaPhenotype (lit st_reactiveAstrogliosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_impairedConvergence)))
def chain_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence :=
  viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_impairedConvergence)))
def chain_gene_PARK7_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_impairedConvergence))))
def chain_gene_FYN_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_impairedConvergence))))
def chain_st_calciumDysregulation_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence :=
  viaPhenotype (lit st_calciumDysregulation_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_impairedConvergence)))
def chain_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence :=
  viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_impairedConvergence)))
def chain_gene_DNAJC6_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence :=
  viaProcess (lit gene_DNAJC6_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_impairedConvergence))))
def chain_gene_SYNJ1_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence :=
  viaProcess (lit gene_SYNJ1_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_impairedConvergence))))
def chain_gene_SH3GL2_synapticDysfunction_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence :=
  viaProcess (lit gene_SH3GL2_synapticDysfunction) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_impairedConvergence))))
def chain_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence :=
  viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_impairedConvergence))))
def chain_gene_PINK1_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence :=
  viaProcess (lit gene_PINK1_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_impairedConvergence)))))
def chain_gene_PRKN_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence :=
  viaProcess (lit gene_PRKN_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_impairedConvergence)))))
def chain_gene_CHCHD2_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_impairedConvergence)))))
def chain_gene_FBXO7_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_impairedConvergence)))))
def chain_gene_PLA2G6_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_impairedConvergence)))))
def chain_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence :=
  viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_impairedConvergence)))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_impairedConvergence))))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_impairedConvergence))))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_impairedConvergence)))))
def chain_st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence :=
  viaPhenotype (lit st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (lit circuit_impairedConvergence)))
def chain_st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency_dopamine_circuit_circuit_impairedConvergence :=
  viaProcess (lit st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency) (viaPhenotype (lit dopamine_circuit) (lit circuit_impairedConvergence))
def chain_st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence_convergence_diplopia :=
  viaProcess (lit st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_impairedConvergence) (lit convergence_diplopia)))))))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence_convergence_diplopia :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_impairedConvergence) (lit convergence_diplopia)))))))
def chain_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence_convergence_diplopia :=
  viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_impairedConvergence) (lit convergence_diplopia))))))
def chain_gene_RIT2_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence_convergence_diplopia :=
  viaPhenotype (lit gene_RIT2_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_impairedConvergence) (lit convergence_diplopia)))))))
def chain_gene_STK39_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence_convergence_diplopia :=
  viaPhenotype (lit gene_STK39_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_impairedConvergence) (lit convergence_diplopia)))))))
def chain_gene_GPNMB_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence_convergence_diplopia :=
  viaPhenotype (lit gene_GPNMB_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_impairedConvergence) (lit convergence_diplopia)))))))
def chain_st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence_convergence_diplopia :=
  viaProcess (lit st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_impairedConvergence) (lit convergence_diplopia))))))
def chain_st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence_convergence_diplopia :=
  viaProcess (lit st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_impairedConvergence) (lit convergence_diplopia))))))
def chain_st_nigralCellularSenescence_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence_convergence_diplopia :=
  viaProcess (lit st_nigralCellularSenescence_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_impairedConvergence) (lit convergence_diplopia)))))
def chain_st_bloodBrainBarrierDysfunction_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence_convergence_diplopia :=
  viaProcess (lit st_bloodBrainBarrierDysfunction_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_impairedConvergence) (lit convergence_diplopia)))))
def chain_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence_convergence_diplopia :=
  viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_impairedConvergence) (lit convergence_diplopia))))
def chain_gene_PINK1_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence_convergence_diplopia :=
  viaProcess (lit gene_PINK1_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_impairedConvergence) (lit convergence_diplopia)))))
def chain_gene_PRKN_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence_convergence_diplopia :=
  viaProcess (lit gene_PRKN_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_impairedConvergence) (lit convergence_diplopia)))))
def chain_gene_CHCHD2_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence_convergence_diplopia :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_impairedConvergence) (lit convergence_diplopia)))))
def chain_gene_FBXO7_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence_convergence_diplopia :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_impairedConvergence) (lit convergence_diplopia)))))
def chain_gene_PLA2G6_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence_convergence_diplopia :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_impairedConvergence) (lit convergence_diplopia)))))
def chain_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence_convergence_diplopia :=
  viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_impairedConvergence) (lit convergence_diplopia)))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence_convergence_diplopia :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_impairedConvergence) (lit convergence_diplopia))))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence_convergence_diplopia :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_impairedConvergence) (lit convergence_diplopia))))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence_convergence_diplopia :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_impairedConvergence) (lit convergence_diplopia)))))
def chain_st_reactiveAstrogliosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence_convergence_diplopia :=
  viaPhenotype (lit st_reactiveAstrogliosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_impairedConvergence) (lit convergence_diplopia))))
def chain_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence_convergence_diplopia :=
  viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_impairedConvergence) (lit convergence_diplopia))))
def chain_gene_PARK7_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence_convergence_diplopia :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_impairedConvergence) (lit convergence_diplopia)))))
def chain_gene_FYN_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence_convergence_diplopia :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_impairedConvergence) (lit convergence_diplopia)))))
def chain_st_calciumDysregulation_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence_convergence_diplopia :=
  viaPhenotype (lit st_calciumDysregulation_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_impairedConvergence) (lit convergence_diplopia))))
def chain_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence_convergence_diplopia :=
  viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_impairedConvergence) (lit convergence_diplopia))))
def chain_gene_DNAJC6_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence_convergence_diplopia :=
  viaProcess (lit gene_DNAJC6_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_impairedConvergence) (lit convergence_diplopia)))))
def chain_gene_SYNJ1_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence_convergence_diplopia :=
  viaProcess (lit gene_SYNJ1_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_impairedConvergence) (lit convergence_diplopia)))))
def chain_gene_SH3GL2_synapticDysfunction_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence_convergence_diplopia :=
  viaProcess (lit gene_SH3GL2_synapticDysfunction) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_impairedConvergence) (lit convergence_diplopia)))))
def chain_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence_convergence_diplopia :=
  viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_impairedConvergence) (lit convergence_diplopia)))))
def chain_gene_PINK1_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence_convergence_diplopia :=
  viaProcess (lit gene_PINK1_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_impairedConvergence) (lit convergence_diplopia))))))
def chain_gene_PRKN_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence_convergence_diplopia :=
  viaProcess (lit gene_PRKN_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_impairedConvergence) (lit convergence_diplopia))))))
def chain_gene_CHCHD2_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence_convergence_diplopia :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_impairedConvergence) (lit convergence_diplopia))))))
def chain_gene_FBXO7_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence_convergence_diplopia :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_impairedConvergence) (lit convergence_diplopia))))))
def chain_gene_PLA2G6_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence_convergence_diplopia :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_impairedConvergence) (lit convergence_diplopia))))))
def chain_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence_convergence_diplopia :=
  viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_impairedConvergence) (lit convergence_diplopia))))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence_convergence_diplopia :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_impairedConvergence) (lit convergence_diplopia)))))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence_convergence_diplopia :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_impairedConvergence) (lit convergence_diplopia)))))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence_convergence_diplopia :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_impairedConvergence) (lit convergence_diplopia))))))
def chain_st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_impairedConvergence_convergence_diplopia :=
  viaPhenotype (lit st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_impairedConvergence) (lit convergence_diplopia))))
def chain_st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency_dopamine_circuit_circuit_impairedConvergence_convergence_diplopia :=
  viaProcess (lit st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_impairedConvergence) (lit convergence_diplopia)))
def chain_st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_hypomimicFace :=
  viaProcess (lit st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_hypomimicFace)))))))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_hypomimicFace :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_hypomimicFace)))))))
def chain_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_hypomimicFace :=
  viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_hypomimicFace))))))
def chain_gene_RIT2_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_hypomimicFace :=
  viaPhenotype (lit gene_RIT2_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_hypomimicFace)))))))
def chain_gene_STK39_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_hypomimicFace :=
  viaPhenotype (lit gene_STK39_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_hypomimicFace)))))))
def chain_gene_GPNMB_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_hypomimicFace :=
  viaPhenotype (lit gene_GPNMB_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_hypomimicFace)))))))
def chain_st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_hypomimicFace :=
  viaProcess (lit st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_hypomimicFace))))))
def chain_st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_hypomimicFace :=
  viaProcess (lit st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_hypomimicFace))))))
def chain_st_nigralCellularSenescence_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_hypomimicFace :=
  viaProcess (lit st_nigralCellularSenescence_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_hypomimicFace)))))
def chain_st_bloodBrainBarrierDysfunction_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_hypomimicFace :=
  viaProcess (lit st_bloodBrainBarrierDysfunction_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_hypomimicFace)))))
def chain_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_hypomimicFace :=
  viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_hypomimicFace))))
def chain_gene_PINK1_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_hypomimicFace :=
  viaProcess (lit gene_PINK1_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_hypomimicFace)))))
def chain_gene_PRKN_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_hypomimicFace :=
  viaProcess (lit gene_PRKN_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_hypomimicFace)))))
def chain_gene_CHCHD2_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_hypomimicFace :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_hypomimicFace)))))
def chain_gene_FBXO7_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_hypomimicFace :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_hypomimicFace)))))
def chain_gene_PLA2G6_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_hypomimicFace :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_hypomimicFace)))))
def chain_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_hypomimicFace :=
  viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_hypomimicFace)))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_hypomimicFace :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_hypomimicFace))))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_hypomimicFace :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_hypomimicFace))))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_hypomimicFace :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_hypomimicFace)))))
def chain_st_reactiveAstrogliosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_hypomimicFace :=
  viaPhenotype (lit st_reactiveAstrogliosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_hypomimicFace))))
def chain_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_hypomimicFace :=
  viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_hypomimicFace))))
def chain_gene_PARK7_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_hypomimicFace :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_hypomimicFace)))))
def chain_gene_FYN_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_hypomimicFace :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_hypomimicFace)))))
def chain_st_calciumDysregulation_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_hypomimicFace :=
  viaPhenotype (lit st_calciumDysregulation_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_hypomimicFace))))
def chain_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_hypomimicFace :=
  viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_hypomimicFace))))
def chain_gene_DNAJC6_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_hypomimicFace :=
  viaProcess (lit gene_DNAJC6_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_hypomimicFace)))))
def chain_gene_SYNJ1_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_hypomimicFace :=
  viaProcess (lit gene_SYNJ1_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_hypomimicFace)))))
def chain_gene_SH3GL2_synapticDysfunction_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_hypomimicFace :=
  viaProcess (lit gene_SH3GL2_synapticDysfunction) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_hypomimicFace)))))
def chain_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_hypomimicFace :=
  viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_hypomimicFace)))))
def chain_gene_PINK1_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_hypomimicFace :=
  viaProcess (lit gene_PINK1_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_hypomimicFace))))))
def chain_gene_PRKN_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_hypomimicFace :=
  viaProcess (lit gene_PRKN_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_hypomimicFace))))))
def chain_gene_CHCHD2_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_hypomimicFace :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_hypomimicFace))))))
def chain_gene_FBXO7_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_hypomimicFace :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_hypomimicFace))))))
def chain_gene_PLA2G6_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_hypomimicFace :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_hypomimicFace))))))
def chain_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_hypomimicFace :=
  viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_hypomimicFace))))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_hypomimicFace :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_hypomimicFace)))))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_hypomimicFace :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_hypomimicFace)))))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_hypomimicFace :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_hypomimicFace))))))
def chain_st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_hypomimicFace :=
  viaPhenotype (lit st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_hypomimicFace))))
def chain_st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency_dopamine_circuit_circuit_bradykinesia_bradykinesia_hypomimicFace :=
  viaProcess (lit st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_hypomimicFace)))
def chain_st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_maskLikeFacies :=
  viaProcess (lit st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_maskLikeFacies)))))))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_maskLikeFacies :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_maskLikeFacies)))))))
def chain_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_maskLikeFacies :=
  viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_maskLikeFacies))))))
def chain_gene_RIT2_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_maskLikeFacies :=
  viaPhenotype (lit gene_RIT2_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_maskLikeFacies)))))))
def chain_gene_STK39_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_maskLikeFacies :=
  viaPhenotype (lit gene_STK39_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_maskLikeFacies)))))))
def chain_gene_GPNMB_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_maskLikeFacies :=
  viaPhenotype (lit gene_GPNMB_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_maskLikeFacies)))))))
def chain_st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_maskLikeFacies :=
  viaProcess (lit st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_maskLikeFacies))))))
def chain_st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_maskLikeFacies :=
  viaProcess (lit st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_maskLikeFacies))))))
def chain_st_nigralCellularSenescence_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_maskLikeFacies :=
  viaProcess (lit st_nigralCellularSenescence_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_maskLikeFacies)))))
def chain_st_bloodBrainBarrierDysfunction_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_maskLikeFacies :=
  viaProcess (lit st_bloodBrainBarrierDysfunction_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_maskLikeFacies)))))
def chain_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_maskLikeFacies :=
  viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_maskLikeFacies))))
def chain_gene_PINK1_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_maskLikeFacies :=
  viaProcess (lit gene_PINK1_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_maskLikeFacies)))))
def chain_gene_PRKN_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_maskLikeFacies :=
  viaProcess (lit gene_PRKN_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_maskLikeFacies)))))
def chain_gene_CHCHD2_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_maskLikeFacies :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_maskLikeFacies)))))
def chain_gene_FBXO7_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_maskLikeFacies :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_maskLikeFacies)))))
def chain_gene_PLA2G6_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_maskLikeFacies :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_maskLikeFacies)))))
def chain_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_maskLikeFacies :=
  viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_maskLikeFacies)))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_maskLikeFacies :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_maskLikeFacies))))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_maskLikeFacies :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_maskLikeFacies))))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_maskLikeFacies :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_maskLikeFacies)))))
def chain_st_reactiveAstrogliosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_maskLikeFacies :=
  viaPhenotype (lit st_reactiveAstrogliosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_maskLikeFacies))))
def chain_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_maskLikeFacies :=
  viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_maskLikeFacies))))
def chain_gene_PARK7_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_maskLikeFacies :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_maskLikeFacies)))))
def chain_gene_FYN_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_maskLikeFacies :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_maskLikeFacies)))))
def chain_st_calciumDysregulation_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_maskLikeFacies :=
  viaPhenotype (lit st_calciumDysregulation_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_maskLikeFacies))))
def chain_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_maskLikeFacies :=
  viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_maskLikeFacies))))
def chain_gene_DNAJC6_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_maskLikeFacies :=
  viaProcess (lit gene_DNAJC6_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_maskLikeFacies)))))
def chain_gene_SYNJ1_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_maskLikeFacies :=
  viaProcess (lit gene_SYNJ1_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_maskLikeFacies)))))
def chain_gene_SH3GL2_synapticDysfunction_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_maskLikeFacies :=
  viaProcess (lit gene_SH3GL2_synapticDysfunction) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_maskLikeFacies)))))
def chain_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_maskLikeFacies :=
  viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_maskLikeFacies)))))
def chain_gene_PINK1_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_maskLikeFacies :=
  viaProcess (lit gene_PINK1_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_maskLikeFacies))))))
def chain_gene_PRKN_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_maskLikeFacies :=
  viaProcess (lit gene_PRKN_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_maskLikeFacies))))))
def chain_gene_CHCHD2_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_maskLikeFacies :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_maskLikeFacies))))))
def chain_gene_FBXO7_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_maskLikeFacies :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_maskLikeFacies))))))
def chain_gene_PLA2G6_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_maskLikeFacies :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_maskLikeFacies))))))
def chain_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_maskLikeFacies :=
  viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_maskLikeFacies))))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_maskLikeFacies :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_maskLikeFacies)))))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_maskLikeFacies :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_maskLikeFacies)))))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_maskLikeFacies :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_maskLikeFacies))))))
def chain_st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_bradykinesia_bradykinesia_maskLikeFacies :=
  viaPhenotype (lit st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_maskLikeFacies))))
def chain_st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency_dopamine_circuit_circuit_bradykinesia_bradykinesia_maskLikeFacies :=
  viaProcess (lit st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_bradykinesia) (lit bradykinesia_maskLikeFacies)))
def chain_st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_rigidity_rigidity_cogwheelRigidity :=
  viaProcess (lit st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_rigidity) (lit rigidity_cogwheelRigidity)))))))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_rigidity_rigidity_cogwheelRigidity :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_rigidity) (lit rigidity_cogwheelRigidity)))))))
def chain_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_rigidity_rigidity_cogwheelRigidity :=
  viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_rigidity) (lit rigidity_cogwheelRigidity))))))
def chain_gene_RIT2_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_rigidity_rigidity_cogwheelRigidity :=
  viaPhenotype (lit gene_RIT2_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_rigidity) (lit rigidity_cogwheelRigidity)))))))
def chain_gene_STK39_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_rigidity_rigidity_cogwheelRigidity :=
  viaPhenotype (lit gene_STK39_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_rigidity) (lit rigidity_cogwheelRigidity)))))))
def chain_gene_GPNMB_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_rigidity_rigidity_cogwheelRigidity :=
  viaPhenotype (lit gene_GPNMB_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_rigidity) (lit rigidity_cogwheelRigidity)))))))
def chain_st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_rigidity_rigidity_cogwheelRigidity :=
  viaProcess (lit st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_rigidity) (lit rigidity_cogwheelRigidity))))))
def chain_st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_rigidity_rigidity_cogwheelRigidity :=
  viaProcess (lit st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_rigidity) (lit rigidity_cogwheelRigidity))))))
def chain_st_nigralCellularSenescence_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_rigidity_rigidity_cogwheelRigidity :=
  viaProcess (lit st_nigralCellularSenescence_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_rigidity) (lit rigidity_cogwheelRigidity)))))
def chain_st_bloodBrainBarrierDysfunction_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_rigidity_rigidity_cogwheelRigidity :=
  viaProcess (lit st_bloodBrainBarrierDysfunction_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_rigidity) (lit rigidity_cogwheelRigidity)))))
def chain_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_rigidity_rigidity_cogwheelRigidity :=
  viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_rigidity) (lit rigidity_cogwheelRigidity))))
def chain_gene_PINK1_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_rigidity_rigidity_cogwheelRigidity :=
  viaProcess (lit gene_PINK1_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_rigidity) (lit rigidity_cogwheelRigidity)))))
def chain_gene_PRKN_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_rigidity_rigidity_cogwheelRigidity :=
  viaProcess (lit gene_PRKN_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_rigidity) (lit rigidity_cogwheelRigidity)))))
def chain_gene_CHCHD2_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_rigidity_rigidity_cogwheelRigidity :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_rigidity) (lit rigidity_cogwheelRigidity)))))
def chain_gene_FBXO7_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_rigidity_rigidity_cogwheelRigidity :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_rigidity) (lit rigidity_cogwheelRigidity)))))
def chain_gene_PLA2G6_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_rigidity_rigidity_cogwheelRigidity :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_rigidity) (lit rigidity_cogwheelRigidity)))))
def chain_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_rigidity_rigidity_cogwheelRigidity :=
  viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_rigidity) (lit rigidity_cogwheelRigidity)))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_rigidity_rigidity_cogwheelRigidity :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_rigidity) (lit rigidity_cogwheelRigidity))))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_rigidity_rigidity_cogwheelRigidity :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_rigidity) (lit rigidity_cogwheelRigidity))))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_rigidity_rigidity_cogwheelRigidity :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_rigidity) (lit rigidity_cogwheelRigidity)))))
def chain_st_reactiveAstrogliosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_rigidity_rigidity_cogwheelRigidity :=
  viaPhenotype (lit st_reactiveAstrogliosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_rigidity) (lit rigidity_cogwheelRigidity))))
def chain_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_rigidity_rigidity_cogwheelRigidity :=
  viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_rigidity) (lit rigidity_cogwheelRigidity))))
def chain_gene_PARK7_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_rigidity_rigidity_cogwheelRigidity :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_rigidity) (lit rigidity_cogwheelRigidity)))))
def chain_gene_FYN_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_rigidity_rigidity_cogwheelRigidity :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_rigidity) (lit rigidity_cogwheelRigidity)))))
def chain_st_calciumDysregulation_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_rigidity_rigidity_cogwheelRigidity :=
  viaPhenotype (lit st_calciumDysregulation_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_rigidity) (lit rigidity_cogwheelRigidity))))
def chain_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_rigidity_rigidity_cogwheelRigidity :=
  viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_rigidity) (lit rigidity_cogwheelRigidity))))
def chain_gene_DNAJC6_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_rigidity_rigidity_cogwheelRigidity :=
  viaProcess (lit gene_DNAJC6_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_rigidity) (lit rigidity_cogwheelRigidity)))))
def chain_gene_SYNJ1_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_rigidity_rigidity_cogwheelRigidity :=
  viaProcess (lit gene_SYNJ1_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_rigidity) (lit rigidity_cogwheelRigidity)))))
def chain_gene_SH3GL2_synapticDysfunction_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_rigidity_rigidity_cogwheelRigidity :=
  viaProcess (lit gene_SH3GL2_synapticDysfunction) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_rigidity) (lit rigidity_cogwheelRigidity)))))
def chain_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_rigidity_rigidity_cogwheelRigidity :=
  viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_rigidity) (lit rigidity_cogwheelRigidity)))))
def chain_gene_PINK1_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_rigidity_rigidity_cogwheelRigidity :=
  viaProcess (lit gene_PINK1_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_rigidity) (lit rigidity_cogwheelRigidity))))))
def chain_gene_PRKN_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_rigidity_rigidity_cogwheelRigidity :=
  viaProcess (lit gene_PRKN_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_rigidity) (lit rigidity_cogwheelRigidity))))))
def chain_gene_CHCHD2_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_rigidity_rigidity_cogwheelRigidity :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_rigidity) (lit rigidity_cogwheelRigidity))))))
def chain_gene_FBXO7_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_rigidity_rigidity_cogwheelRigidity :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_rigidity) (lit rigidity_cogwheelRigidity))))))
def chain_gene_PLA2G6_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_rigidity_rigidity_cogwheelRigidity :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_rigidity) (lit rigidity_cogwheelRigidity))))))
def chain_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_rigidity_rigidity_cogwheelRigidity :=
  viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_rigidity) (lit rigidity_cogwheelRigidity))))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_rigidity_rigidity_cogwheelRigidity :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_rigidity) (lit rigidity_cogwheelRigidity)))))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_rigidity_rigidity_cogwheelRigidity :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_rigidity) (lit rigidity_cogwheelRigidity)))))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_rigidity_rigidity_cogwheelRigidity :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_rigidity) (lit rigidity_cogwheelRigidity))))))
def chain_st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_rigidity_rigidity_cogwheelRigidity :=
  viaPhenotype (lit st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_rigidity) (lit rigidity_cogwheelRigidity))))
def chain_st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency_dopamine_circuit_circuit_rigidity_rigidity_cogwheelRigidity :=
  viaProcess (lit st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_rigidity) (lit rigidity_cogwheelRigidity)))
def chain_st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor_tremor_cogwheelRigidity :=
  viaProcess (lit st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_anyTremor) (lit tremor_cogwheelRigidity)))))))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor_tremor_cogwheelRigidity :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_anyTremor) (lit tremor_cogwheelRigidity)))))))
def chain_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor_tremor_cogwheelRigidity :=
  viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_anyTremor) (lit tremor_cogwheelRigidity))))))
def chain_gene_RIT2_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor_tremor_cogwheelRigidity :=
  viaPhenotype (lit gene_RIT2_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_anyTremor) (lit tremor_cogwheelRigidity)))))))
def chain_gene_STK39_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor_tremor_cogwheelRigidity :=
  viaPhenotype (lit gene_STK39_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_anyTremor) (lit tremor_cogwheelRigidity)))))))
def chain_gene_GPNMB_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor_tremor_cogwheelRigidity :=
  viaPhenotype (lit gene_GPNMB_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_anyTremor) (lit tremor_cogwheelRigidity)))))))
def chain_st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor_tremor_cogwheelRigidity :=
  viaProcess (lit st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_anyTremor) (lit tremor_cogwheelRigidity))))))
def chain_st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor_tremor_cogwheelRigidity :=
  viaProcess (lit st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_anyTremor) (lit tremor_cogwheelRigidity))))))
def chain_st_nigralCellularSenescence_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor_tremor_cogwheelRigidity :=
  viaProcess (lit st_nigralCellularSenescence_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_anyTremor) (lit tremor_cogwheelRigidity)))))
def chain_st_bloodBrainBarrierDysfunction_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor_tremor_cogwheelRigidity :=
  viaProcess (lit st_bloodBrainBarrierDysfunction_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_anyTremor) (lit tremor_cogwheelRigidity)))))
def chain_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor_tremor_cogwheelRigidity :=
  viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_anyTremor) (lit tremor_cogwheelRigidity))))
def chain_gene_PINK1_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor_tremor_cogwheelRigidity :=
  viaProcess (lit gene_PINK1_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_anyTremor) (lit tremor_cogwheelRigidity)))))
def chain_gene_PRKN_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor_tremor_cogwheelRigidity :=
  viaProcess (lit gene_PRKN_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_anyTremor) (lit tremor_cogwheelRigidity)))))
def chain_gene_CHCHD2_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor_tremor_cogwheelRigidity :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_anyTremor) (lit tremor_cogwheelRigidity)))))
def chain_gene_FBXO7_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor_tremor_cogwheelRigidity :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_anyTremor) (lit tremor_cogwheelRigidity)))))
def chain_gene_PLA2G6_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor_tremor_cogwheelRigidity :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_anyTremor) (lit tremor_cogwheelRigidity)))))
def chain_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor_tremor_cogwheelRigidity :=
  viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_anyTremor) (lit tremor_cogwheelRigidity)))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor_tremor_cogwheelRigidity :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_anyTremor) (lit tremor_cogwheelRigidity))))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor_tremor_cogwheelRigidity :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_anyTremor) (lit tremor_cogwheelRigidity))))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor_tremor_cogwheelRigidity :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_anyTremor) (lit tremor_cogwheelRigidity)))))
def chain_st_reactiveAstrogliosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor_tremor_cogwheelRigidity :=
  viaPhenotype (lit st_reactiveAstrogliosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_anyTremor) (lit tremor_cogwheelRigidity))))
def chain_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor_tremor_cogwheelRigidity :=
  viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_anyTremor) (lit tremor_cogwheelRigidity))))
def chain_gene_PARK7_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor_tremor_cogwheelRigidity :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_anyTremor) (lit tremor_cogwheelRigidity)))))
def chain_gene_FYN_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor_tremor_cogwheelRigidity :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_anyTremor) (lit tremor_cogwheelRigidity)))))
def chain_st_calciumDysregulation_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor_tremor_cogwheelRigidity :=
  viaPhenotype (lit st_calciumDysregulation_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_anyTremor) (lit tremor_cogwheelRigidity))))
def chain_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor_tremor_cogwheelRigidity :=
  viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_anyTremor) (lit tremor_cogwheelRigidity))))
def chain_gene_DNAJC6_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor_tremor_cogwheelRigidity :=
  viaProcess (lit gene_DNAJC6_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_anyTremor) (lit tremor_cogwheelRigidity)))))
def chain_gene_SYNJ1_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor_tremor_cogwheelRigidity :=
  viaProcess (lit gene_SYNJ1_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_anyTremor) (lit tremor_cogwheelRigidity)))))
def chain_gene_SH3GL2_synapticDysfunction_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor_tremor_cogwheelRigidity :=
  viaProcess (lit gene_SH3GL2_synapticDysfunction) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_anyTremor) (lit tremor_cogwheelRigidity)))))
def chain_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor_tremor_cogwheelRigidity :=
  viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_anyTremor) (lit tremor_cogwheelRigidity)))))
def chain_gene_PINK1_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor_tremor_cogwheelRigidity :=
  viaProcess (lit gene_PINK1_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_anyTremor) (lit tremor_cogwheelRigidity))))))
def chain_gene_PRKN_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor_tremor_cogwheelRigidity :=
  viaProcess (lit gene_PRKN_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_anyTremor) (lit tremor_cogwheelRigidity))))))
def chain_gene_CHCHD2_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor_tremor_cogwheelRigidity :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_anyTremor) (lit tremor_cogwheelRigidity))))))
def chain_gene_FBXO7_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor_tremor_cogwheelRigidity :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_anyTremor) (lit tremor_cogwheelRigidity))))))
def chain_gene_PLA2G6_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor_tremor_cogwheelRigidity :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_anyTremor) (lit tremor_cogwheelRigidity))))))
def chain_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor_tremor_cogwheelRigidity :=
  viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_anyTremor) (lit tremor_cogwheelRigidity))))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor_tremor_cogwheelRigidity :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_anyTremor) (lit tremor_cogwheelRigidity)))))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor_tremor_cogwheelRigidity :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_anyTremor) (lit tremor_cogwheelRigidity)))))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor_tremor_cogwheelRigidity :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_anyTremor) (lit tremor_cogwheelRigidity))))))
def chain_st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_anyTremor_tremor_cogwheelRigidity :=
  viaPhenotype (lit st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_anyTremor) (lit tremor_cogwheelRigidity))))
def chain_st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency_dopamine_circuit_circuit_anyTremor_tremor_cogwheelRigidity :=
  viaProcess (lit st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_anyTremor) (lit tremor_cogwheelRigidity)))
def chain_st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait_freezing_frequentFalls :=
  viaProcess (lit st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_freezingOfGait) (lit freezing_frequentFalls)))))))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait_freezing_frequentFalls :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_freezingOfGait) (lit freezing_frequentFalls)))))))
def chain_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait_freezing_frequentFalls :=
  viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_freezingOfGait) (lit freezing_frequentFalls))))))
def chain_gene_RIT2_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait_freezing_frequentFalls :=
  viaPhenotype (lit gene_RIT2_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_freezingOfGait) (lit freezing_frequentFalls)))))))
def chain_gene_STK39_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait_freezing_frequentFalls :=
  viaPhenotype (lit gene_STK39_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_freezingOfGait) (lit freezing_frequentFalls)))))))
def chain_gene_GPNMB_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait_freezing_frequentFalls :=
  viaPhenotype (lit gene_GPNMB_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_freezingOfGait) (lit freezing_frequentFalls)))))))
def chain_st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait_freezing_frequentFalls :=
  viaProcess (lit st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_freezingOfGait) (lit freezing_frequentFalls))))))
def chain_st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait_freezing_frequentFalls :=
  viaProcess (lit st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_freezingOfGait) (lit freezing_frequentFalls))))))
def chain_st_nigralCellularSenescence_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait_freezing_frequentFalls :=
  viaProcess (lit st_nigralCellularSenescence_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_freezingOfGait) (lit freezing_frequentFalls)))))
def chain_st_bloodBrainBarrierDysfunction_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait_freezing_frequentFalls :=
  viaProcess (lit st_bloodBrainBarrierDysfunction_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_freezingOfGait) (lit freezing_frequentFalls)))))
def chain_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait_freezing_frequentFalls :=
  viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_freezingOfGait) (lit freezing_frequentFalls))))
def chain_gene_PINK1_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait_freezing_frequentFalls :=
  viaProcess (lit gene_PINK1_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_freezingOfGait) (lit freezing_frequentFalls)))))
def chain_gene_PRKN_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait_freezing_frequentFalls :=
  viaProcess (lit gene_PRKN_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_freezingOfGait) (lit freezing_frequentFalls)))))
def chain_gene_CHCHD2_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait_freezing_frequentFalls :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_freezingOfGait) (lit freezing_frequentFalls)))))
def chain_gene_FBXO7_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait_freezing_frequentFalls :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_freezingOfGait) (lit freezing_frequentFalls)))))
def chain_gene_PLA2G6_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait_freezing_frequentFalls :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_freezingOfGait) (lit freezing_frequentFalls)))))
def chain_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait_freezing_frequentFalls :=
  viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_freezingOfGait) (lit freezing_frequentFalls)))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait_freezing_frequentFalls :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_freezingOfGait) (lit freezing_frequentFalls))))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait_freezing_frequentFalls :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_freezingOfGait) (lit freezing_frequentFalls))))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait_freezing_frequentFalls :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_freezingOfGait) (lit freezing_frequentFalls)))))
def chain_st_reactiveAstrogliosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait_freezing_frequentFalls :=
  viaPhenotype (lit st_reactiveAstrogliosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_freezingOfGait) (lit freezing_frequentFalls))))
def chain_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait_freezing_frequentFalls :=
  viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_freezingOfGait) (lit freezing_frequentFalls))))
def chain_gene_PARK7_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait_freezing_frequentFalls :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_freezingOfGait) (lit freezing_frequentFalls)))))
def chain_gene_FYN_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait_freezing_frequentFalls :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_freezingOfGait) (lit freezing_frequentFalls)))))
def chain_st_calciumDysregulation_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait_freezing_frequentFalls :=
  viaPhenotype (lit st_calciumDysregulation_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_freezingOfGait) (lit freezing_frequentFalls))))
def chain_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait_freezing_frequentFalls :=
  viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_freezingOfGait) (lit freezing_frequentFalls))))
def chain_gene_DNAJC6_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait_freezing_frequentFalls :=
  viaProcess (lit gene_DNAJC6_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_freezingOfGait) (lit freezing_frequentFalls)))))
def chain_gene_SYNJ1_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait_freezing_frequentFalls :=
  viaProcess (lit gene_SYNJ1_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_freezingOfGait) (lit freezing_frequentFalls)))))
def chain_gene_SH3GL2_synapticDysfunction_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait_freezing_frequentFalls :=
  viaProcess (lit gene_SH3GL2_synapticDysfunction) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_freezingOfGait) (lit freezing_frequentFalls)))))
def chain_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait_freezing_frequentFalls :=
  viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_freezingOfGait) (lit freezing_frequentFalls)))))
def chain_gene_PINK1_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait_freezing_frequentFalls :=
  viaProcess (lit gene_PINK1_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_freezingOfGait) (lit freezing_frequentFalls))))))
def chain_gene_PRKN_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait_freezing_frequentFalls :=
  viaProcess (lit gene_PRKN_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_freezingOfGait) (lit freezing_frequentFalls))))))
def chain_gene_CHCHD2_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait_freezing_frequentFalls :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_freezingOfGait) (lit freezing_frequentFalls))))))
def chain_gene_FBXO7_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait_freezing_frequentFalls :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_freezingOfGait) (lit freezing_frequentFalls))))))
def chain_gene_PLA2G6_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait_freezing_frequentFalls :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_freezingOfGait) (lit freezing_frequentFalls))))))
def chain_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait_freezing_frequentFalls :=
  viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_freezingOfGait) (lit freezing_frequentFalls))))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait_freezing_frequentFalls :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_freezingOfGait) (lit freezing_frequentFalls)))))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait_freezing_frequentFalls :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_freezingOfGait) (lit freezing_frequentFalls)))))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait_freezing_frequentFalls :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_freezingOfGait) (lit freezing_frequentFalls))))))
def chain_st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_circuit_circuit_freezingOfGait_freezing_frequentFalls :=
  viaPhenotype (lit st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_freezingOfGait) (lit freezing_frequentFalls))))
def chain_st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency_dopamine_circuit_circuit_freezingOfGait_freezing_frequentFalls :=
  viaProcess (lit st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency) (viaPhenotype (lit dopamine_circuit) (viaPhenotype (lit circuit_freezingOfGait) (lit freezing_frequentFalls)))
def chain_st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_myoclonus :=
  viaProcess (lit st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (lit aggregation_myoclonus))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_myoclonus :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (lit aggregation_myoclonus))
def chain_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_myoclonus :=
  viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_myoclonus)
def chain_gene_RIT2_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_myoclonus :=
  viaPhenotype (lit gene_RIT2_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_myoclonus))
def chain_gene_STK39_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_myoclonus :=
  viaPhenotype (lit gene_STK39_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_myoclonus))
def chain_gene_GPNMB_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_myoclonus :=
  viaPhenotype (lit gene_GPNMB_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (lit aggregation_myoclonus))
def chain_st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation_aggregation_myoclonus :=
  viaProcess (lit st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation) (lit aggregation_myoclonus)
def chain_st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation_aggregation_myoclonus :=
  viaProcess (lit st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation) (lit aggregation_myoclonus)
def chain_st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_personalityChanges :=
  viaProcess (lit st_lrrk2GTPaseDomainDysregulation_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_personalityChanges)))))
def chain_st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction_autophagy_aggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_personalityChanges :=
  viaProcess (lit st_endoplasmicReticulumStress_autophagyLysosomePathwayDysfunction) (viaProcess (lit autophagy_aggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_personalityChanges)))))
def chain_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_personalityChanges :=
  viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_personalityChanges))))
def chain_gene_RIT2_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_personalityChanges :=
  viaPhenotype (lit gene_RIT2_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_personalityChanges)))))
def chain_gene_STK39_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_personalityChanges :=
  viaPhenotype (lit gene_STK39_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_personalityChanges)))))
def chain_gene_GPNMB_mapkDysregulation_st_mapkDysregulation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_personalityChanges :=
  viaPhenotype (lit gene_GPNMB_mapkDysregulation) (viaProcess (lit st_mapkDysregulation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_personalityChanges)))))
def chain_st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_personalityChanges :=
  viaProcess (lit st_vagalBrainstemAlphaSynucleinPropagation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_personalityChanges))))
def chain_st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation_aggregation_inflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_personalityChanges :=
  viaProcess (lit st_centralAlphaSynucleinInitiation_alphaSynucleinAggregation) (viaProcess (lit aggregation_inflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_personalityChanges))))
def chain_st_nigralCellularSenescence_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_personalityChanges :=
  viaProcess (lit st_nigralCellularSenescence_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_personalityChanges)))
def chain_st_bloodBrainBarrierDysfunction_neuroinflammation_inflammation_neuronLoss_neuronLoss_dopamine_dopamine_personalityChanges :=
  viaProcess (lit st_bloodBrainBarrierDysfunction_neuroinflammation) (viaPhenotype (lit inflammation_neuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_personalityChanges)))
def chain_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_personalityChanges :=
  viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_personalityChanges))
def chain_gene_PINK1_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_personalityChanges :=
  viaProcess (lit gene_PINK1_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_personalityChanges)))
def chain_gene_PRKN_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_personalityChanges :=
  viaProcess (lit gene_PRKN_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_personalityChanges)))
def chain_gene_CHCHD2_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_personalityChanges :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_personalityChanges)))
def chain_gene_FBXO7_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_personalityChanges :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_personalityChanges)))
def chain_gene_PLA2G6_oxPhos_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_personalityChanges :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_personalityChanges)))
def chain_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_personalityChanges :=
  viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_personalityChanges)))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_personalityChanges :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_personalityChanges))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_personalityChanges :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_personalityChanges))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_st_mitochondrialDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_personalityChanges :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaPhenotype (lit st_mitochondrialDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_personalityChanges)))
def chain_st_reactiveAstrogliosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_personalityChanges :=
  viaPhenotype (lit st_reactiveAstrogliosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_personalityChanges))
def chain_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_personalityChanges :=
  viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_personalityChanges))
def chain_gene_PARK7_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_personalityChanges :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_personalityChanges)))
def chain_gene_FYN_oxidativeStress_st_oxidativeStress_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_personalityChanges :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaPhenotype (lit st_oxidativeStress_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_personalityChanges)))
def chain_st_calciumDysregulation_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_personalityChanges :=
  viaPhenotype (lit st_calciumDysregulation_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_personalityChanges))
def chain_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_personalityChanges :=
  viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_personalityChanges))
def chain_gene_DNAJC6_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_personalityChanges :=
  viaProcess (lit gene_DNAJC6_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_personalityChanges)))
def chain_gene_SYNJ1_synapticVesicleCycle_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_personalityChanges :=
  viaProcess (lit gene_SYNJ1_synapticVesicleCycle) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_personalityChanges)))
def chain_gene_SH3GL2_synapticDysfunction_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_personalityChanges :=
  viaProcess (lit gene_SH3GL2_synapticDysfunction) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_personalityChanges)))
def chain_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_personalityChanges :=
  viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_personalityChanges)))
def chain_gene_PINK1_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_personalityChanges :=
  viaProcess (lit gene_PINK1_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_personalityChanges))))
def chain_gene_PRKN_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_personalityChanges :=
  viaProcess (lit gene_PRKN_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_personalityChanges))))
def chain_gene_CHCHD2_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_personalityChanges :=
  viaProcess (lit gene_CHCHD2_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_personalityChanges))))
def chain_gene_FBXO7_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_personalityChanges :=
  viaProcess (lit gene_FBXO7_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_personalityChanges))))
def chain_gene_PLA2G6_oxPhos_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_personalityChanges :=
  viaProcess (lit gene_PLA2G6_oxPhos) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_personalityChanges))))
def chain_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_personalityChanges :=
  viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_personalityChanges))))
def chain_gene_PARK7_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_personalityChanges :=
  viaPhenotype (lit gene_PARK7_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_personalityChanges)))))
def chain_gene_FYN_oxidativeStress_stress_mitochondria_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_personalityChanges :=
  viaPhenotype (lit gene_FYN_oxidativeStress) (viaProcess (lit stress_mitochondria) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_personalityChanges)))))
def chain_st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction_mitochondria_vesicles_st_synapticDysfunction_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_personalityChanges :=
  viaProcess (lit st_pgc1alphaTranscriptionalProgramRepression_mitochondrialDysfunction) (viaProcess (lit mitochondria_vesicles) (viaPhenotype (lit st_synapticDysfunction_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_personalityChanges))))
def chain_st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss_neuronLoss_dopamine_dopamine_personalityChanges :=
  viaPhenotype (lit st_ironAccumulationAndFerroptosis_dopaminergicNeuronLoss) (viaProcess (lit neuronLoss_dopamine) (lit dopamine_personalityChanges))
def chain_st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency_dopamine_personalityChanges :=
  viaProcess (lit st_pp2aPhosphataseActivationFailure_striatalDopamineDeficiency) (lit dopamine_personalityChanges)
def chain_st_complementC3C3aRActivationInDepression_depression :=
  lit st_complementC3C3aRActivationInDepression_depression
def chain_st_serotonergicRapheNeuronLoss_anxiety :=
  lit st_serotonergicRapheNeuronLoss_anxiety
def chain_st_posteriorCorticalAndLimbicAtrophy_hallucinations :=
  lit st_posteriorCorticalAndLimbicAtrophy_hallucinations
def chain_st_entericAlphaSynucleinSeeding_constipation :=
  lit st_entericAlphaSynucleinSeeding_constipation
def chain_st_intestinalInflammationAndBarrierDysfunction_entericAlphaSynucleinSeeding_st_entericAlphaSynucleinSeeding_constipation :=
  viaPhenotype (lit st_intestinalInflammationAndBarrierDysfunction_entericAlphaSynucleinSeeding) (lit st_entericAlphaSynucleinSeeding_constipation)
def chain_st_gutMicrobiomeDysbiosis_intestinalInflammationAndBarrierDysfunction_st_intestinalInflammationAndBarrierDysfunction_entericAlphaSynucleinSeeding_st_entericAlphaSynucleinSeeding_constipation :=
  viaPhenotype (lit st_gutMicrobiomeDysbiosis_intestinalInflammationAndBarrierDysfunction) (viaPhenotype (lit st_intestinalInflammationAndBarrierDysfunction_entericAlphaSynucleinSeeding) (lit st_entericAlphaSynucleinSeeding_constipation))
def chain_st_intestinalTightJunctionProteinLoss_intestinalInflammationAndBarrierDysfunction_st_intestinalInflammationAndBarrierDysfunction_entericAlphaSynucleinSeeding_st_entericAlphaSynucleinSeeding_constipation :=
  viaPhenotype (lit st_intestinalTightJunctionProteinLoss_intestinalInflammationAndBarrierDysfunction) (viaPhenotype (lit st_intestinalInflammationAndBarrierDysfunction_entericAlphaSynucleinSeeding) (lit st_entericAlphaSynucleinSeeding_constipation))
def chain_st_pharyngealPeripheralNerveAlphaSynucleinPathology_dysphagia :=
  lit st_pharyngealPeripheralNerveAlphaSynucleinPathology_dysphagia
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
