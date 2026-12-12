import BioLean.Stress.Parkinsons.JoinStatements

/-! Rendered by `scripts/diseases/render_joins.py` from `data/evidence/parkinsons_join_links.json`. Do not edit by hand.
One derivation per checklist gene or treatment whose link has a statement (task G3.8). -/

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
-- drug_istradefylline_circuitDysfunction: no statement, no join.
-- drug_trihexyphenidyl_restingTremor: no statement, no join.
-- drug_benztropine_restingTremor: no statement, no join.
-- drug_biperiden_restingTremor: a treatment stated directly on its target; the statement is the join.
-- drug_pimavanserin_hallucinations: a treatment stated directly on its target; the statement is the join.
-- drug_rivastigmine_dementia: a treatment stated directly on its target; the statement is the join.

end BioLean.Stress.Parkinsons
