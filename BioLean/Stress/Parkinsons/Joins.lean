import BioLean.Stress.Parkinsons.JoinStatements

/-! Rendered by `scripts/diseases/render_joins.py` from `data/evidence/parkinsons_join_links.json`. Do not edit by hand.
One derivation per checklist gene, treatment or symptom whose link has a statement (tasks G3.8, G3.13). -/

namespace BioLean.Stress.Parkinsons
open Derivation

def join_gene_SNCA_inclusionAssembly : Derivation (.effect g_SNCA .pos (.process inclusionAssembly)) := lit gene_SNCA_inclusionAssembly
def join_gene_GBA1_autophagy : Derivation (.effect g_GBA1 .pos (.process autophagy)) := lit gene_GBA1_autophagy
def join_gene_LRRK2_autophagy : Derivation (.effect g_LRRK2 .neg (.process autophagy)) := lit gene_LRRK2_autophagy
def join_gene_PINK1_oxPhos : Derivation (.effect g_PINK1 .pos (.process oxPhos)) := lit gene_PINK1_oxPhos
def join_gene_PRKN_oxPhos : Derivation (.effect g_PRKN .pos (.process oxPhos)) := lit gene_PRKN_oxPhos
def join_gene_PARK7_oxidativeStress : Derivation (.effect g_PARK7 .neg (.phenotype oxidativeStress)) := lit gene_PARK7_oxidativeStress
def join_gene_VPS35_autophagy : Derivation (.effect g_VPS35 .pos (.process autophagy)) := lit gene_VPS35_autophagy
def join_gene_ATP13A2_autophagy : Derivation (.effect g_ATP13A2 .pos (.process autophagy)) := lit gene_ATP13A2_autophagy
def join_gene_CHCHD2_oxPhos : Derivation (.effect g_CHCHD2 .pos (.process oxPhos)) := lit gene_CHCHD2_oxPhos
def join_gene_FBXO7_oxPhos : Derivation (.effect g_FBXO7 .pos (.process oxPhos)) := lit gene_FBXO7_oxPhos
def join_gene_PLA2G6_oxPhos : Derivation (.effect g_PLA2G6 .pos (.process oxPhos)) := lit gene_PLA2G6_oxPhos
def join_gene_DNAJC6_synapticVesicleCycle : Derivation (.effect g_DNAJC6 .pos (.process synapticVesicleCycle)) := lit gene_DNAJC6_synapticVesicleCycle
def join_gene_SYNJ1_synapticVesicleCycle : Derivation (.effect g_SYNJ1 .pos (.process synapticVesicleCycle)) := lit gene_SYNJ1_synapticVesicleCycle
def join_gene_VPS13C_autophagy : Derivation (.effect g_VPS13C .pos (.process autophagy)) := lit gene_VPS13C_autophagy
def join_gene_MAPT_nigralNeuronLoss : Derivation (.effect g_MAPT .pos (.phenotype nigralNeuronLoss)) := lit gene_MAPT_nigralNeuronLoss
-- drug_levodopa_dopaminergicTransmission: a treatment stated directly on its target; the statement is the join.
-- drug_apomorphine_dopaminergicTransmission: a treatment stated directly on its target; the statement is the join.
-- drug_bromocriptine_dopaminergicTransmission: a treatment stated directly on its target; the statement is the join.
-- drug_cabergoline_dopaminergicTransmission: a treatment stated directly on its target; the statement is the join.
-- drug_pergolide_dopaminergicTransmission: a treatment stated directly on its target; the statement is the join.
-- drug_piribedil_dopaminergicTransmission: a treatment stated directly on its target; the statement is the join.
-- drug_pramipexole_dopaminergicTransmission: a treatment stated directly on its target; the statement is the join.
-- drug_ropinirole_dopaminergicTransmission: a treatment stated directly on its target; the statement is the join.
-- drug_rotigotine_dopaminergicTransmission: a treatment stated directly on its target; the statement is the join.
-- drug_rasagiline_dopaminergicTransmission: a treatment stated directly on its target; the statement is the join.
-- drug_selegiline_dopaminergicTransmission: a treatment stated directly on its target; the statement is the join.
-- drug_safinamide_dopaminergicTransmission: a treatment stated directly on its target; the statement is the join.
-- drug_amantadine_dopaminergicTransmission: a treatment stated directly on its target; the statement is the join.
def join_drug_entacapone_levodopa : Derivation (.effect entacapone .pos (.process dopaminergicTransmission)) :=
  viaAmount (lit drug_entacapone_levodopa) (lit drug_levodopa_dopaminergicTransmission)
def join_drug_opicapone_levodopa : Derivation (.effect opicapone .pos (.process dopaminergicTransmission)) :=
  viaAmount (lit drug_opicapone_levodopa) (lit drug_levodopa_dopaminergicTransmission)
def join_drug_tolcapone_levodopa : Derivation (.effect tolcapone .pos (.process dopaminergicTransmission)) :=
  viaAmount (lit drug_tolcapone_levodopa) (lit drug_levodopa_dopaminergicTransmission)
def join_drug_carbidopa_levodopa : Derivation (.effect carbidopa .pos (.process dopaminergicTransmission)) :=
  viaAmount (lit drug_carbidopa_levodopa) (lit drug_levodopa_dopaminergicTransmission)
-- drug_istradefylline_circuitDysfunction: a treatment stated directly on its target; the statement is the join.
-- drug_trihexyphenidyl_restingTremor: a treatment stated directly on its target; the statement is the join.
-- drug_benztropine_restingTremor: a treatment stated directly on its target; the statement is the join.
-- drug_biperiden_restingTremor: a treatment stated directly on its target; the statement is the join.
-- drug_pimavanserin_hallucinations: a treatment stated directly on its target; the statement is the join.
-- drug_rivastigmine_dementia: a treatment stated directly on its target; the statement is the join.
def join_gene_APOE_alphaSynucleinAggregation : Derivation (.effect g_apoe .pos (.process inclusionAssembly)) := lit gene_APOE_alphaSynucleinAggregation
def join_gene_FYN_oxidativeStress : Derivation (.effect g_fyn .pos (.phenotype oxidativeStress)) := lit gene_FYN_oxidativeStress
-- gene_GAK_synapticDysfunction: no statement, no join.
def join_gene_RAB29_autophagyLysosomePathwayDysfunction : Derivation (.effect g_rab29 .pos (.process autophagy)) := lit gene_RAB29_autophagyLysosomePathwayDysfunction
def join_gene_RIT2_mapkDysregulation : Derivation (.effect g_rit2 .pos (.phenotype mapkDysregulation)) := lit gene_RIT2_mapkDysregulation
def join_gene_SH3GL2_synapticDysfunction : Derivation (.effect g_sh3gl2 .pos (.process synapticVesicleCycle)) := lit gene_SH3GL2_synapticDysfunction
def join_gene_STK39_mapkDysregulation : Derivation (.effect g_stk39 .pos (.phenotype mapkDysregulation)) := lit gene_STK39_mapkDysregulation
def join_gene_GPNMB_mapkDysregulation : Derivation (.effect g_gpnmb .neg (.phenotype mapkDysregulation)) := lit gene_GPNMB_mapkDysregulation
def join_gene_NR4A2_nigralNeuronLoss : Derivation (.effect g_nr4a2 .neg (.phenotype nigralNeuronLoss)) := lit gene_NR4A2_nigralNeuronLoss
def join_gene_TMEM175_autophagyLysosomePathwayDysfunction : Derivation (.effect g_tmem175 .pos (.process autophagy)) := lit gene_TMEM175_autophagyLysosomePathwayDysfunction
def join_gene_CTSB_autophagyLysosomePathwayDysfunction : Derivation (.effect g_ctsb .pos (.process autophagy)) := lit gene_CTSB_autophagyLysosomePathwayDysfunction
def join_gene_ITPKB_alphaSynucleinAggregation : Derivation (.effect g_itpkb .neg (.process inclusionAssembly)) := lit gene_ITPKB_alphaSynucleinAggregation
def join_gene_CD38_neuroinflammation : Derivation (.effect g_cd38 .pos (.process neuroinflammation)) := lit gene_CD38_neuroinflammation
def join_gene_PACRG_endoplasmicReticulumStress : Derivation (.effect g_pacrg .neg (.phenotype endoplasmicReticulumStress)) := lit gene_PACRG_endoplasmicReticulumStress
-- gene_BST1_intestinalInflammation: no statement, no join.

end BioLean.Stress.Parkinsons
