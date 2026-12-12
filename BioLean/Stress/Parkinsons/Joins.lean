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
-- gene_VPS35_autophagy: no statement, no join.
-- gene_ATP13A2_autophagy: no statement, no join.
-- gene_CHCHD2_oxPhos: no statement, no join.
-- gene_FBXO7_oxPhos: no statement, no join.
-- gene_PLA2G6_oxPhos: no statement, no join.
-- gene_DNAJC6_synapticVesicleCycle: no statement, no join.
def join_gene_SYNJ1_synapticVesicleCycle : Derivation (.effect g_SYNJ1 .pos (.process synapticVesicleCycle)) := lit gene_SYNJ1_synapticVesicleCycle
-- gene_VPS13C_autophagy: no statement, no join.
-- gene_MAPT_nigralNeuronLoss: no statement, no join.
-- drug_levodopa_dopaminergicTransmission: no statement, no join.
-- drug_apomorphine_dopaminergicTransmission: no statement, no join.
-- drug_bromocriptine_dopaminergicTransmission: no statement, no join.
-- drug_cabergoline_dopaminergicTransmission: no statement, no join.
-- drug_pergolide_dopaminergicTransmission: no statement, no join.
-- drug_piribedil_dopaminergicTransmission: no statement, no join.
-- drug_pramipexole_dopaminergicTransmission: no statement, no join.
-- drug_ropinirole_dopaminergicTransmission: no statement, no join.
-- drug_rotigotine_dopaminergicTransmission: no statement, no join.
-- drug_rasagiline_dopaminergicTransmission: no statement, no join.
-- drug_selegiline_dopaminergicTransmission: no statement, no join.
-- drug_safinamide_dopaminergicTransmission: no statement, no join.
-- drug_amantadine_dopaminergicTransmission: no statement, no join.
-- drug_entacapone_levodopa: no statement, no join.
-- drug_opicapone_levodopa: no statement, no join.
-- drug_tolcapone_levodopa: no statement, no join.
-- drug_carbidopa_levodopa: no statement, no join.
-- drug_istradefylline_circuitDysfunction: no statement, no join.
-- drug_trihexyphenidyl_restingTremor: no statement, no join.
-- drug_benztropine_restingTremor: no statement, no join.
-- drug_biperiden_restingTremor: a treatment stated directly on its target; the statement is the join.
-- drug_pimavanserin_hallucinations: a treatment stated directly on its target; the statement is the join.
-- drug_rivastigmine_dementia: a treatment stated directly on its target; the statement is the join.

end BioLean.Stress.Parkinsons
