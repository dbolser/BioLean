import BioLean.Lib.Diseases.Alzheimers.JoinStatements

/-! Rendered by `scripts/diseases/render_joins.py` from `data/evidence/alzheimers_join_links.json`. Do not edit by hand.
One derivation per checklist gene, treatment or symptom whose link has a statement (tasks G3.8, G3.13). -/

namespace BioLean.Diseases.Alzheimers
open Derivation

def join_gene_ABCA1_amyloidPlaqueFormation : Derivation (.effect g_abca1 .neg (.phenotype s_amyloidPlaqueFormation)) := lit gene_ABCA1_amyloidPlaqueFormation
def join_gene_ABCA7_amyloidPlaqueFormation : Derivation (.effect g_abca7 .neg (.phenotype s_amyloidPlaqueFormation)) := lit gene_ABCA7_amyloidPlaqueFormation
def join_gene_ABI3_amyloidPlaqueFormation : Derivation (.effect g_abi3 .neg (.phenotype s_amyloidPlaqueFormation)) := lit gene_ABI3_amyloidPlaqueFormation
def join_gene_ACE_amyloidPlaqueFormation : Derivation (.effect g_ace .neg (.phenotype s_amyloidPlaqueFormation)) := lit gene_ACE_amyloidPlaqueFormation
def join_gene_ADAM10_amyloidPlaqueFormation : Derivation (.effect g_adam10 .neg (.phenotype s_amyloidPlaqueFormation)) := lit gene_ADAM10_amyloidPlaqueFormation
def join_gene_APH1B_amyloidPlaqueFormation : Derivation (.effect g_aph1b .pos (.phenotype s_amyloidPlaqueFormation)) := lit gene_APH1B_amyloidPlaqueFormation
def join_gene_BIN1_amyloidPlaqueFormation : Derivation (.effect g_bin1 .neg (.phenotype s_amyloidPlaqueFormation)) := lit gene_BIN1_amyloidPlaqueFormation
def join_gene_CASS4_amyloidPlaqueFormation : Derivation (.effect g_cass4 .neg (.phenotype s_amyloidPlaqueFormation)) := lit gene_CASS4_amyloidPlaqueFormation
def join_gene_CD2AP_neurofibrillaryTangleFormation : Derivation (.effect g_cd2ap .neg (.phenotype s_neurofibrillaryTangleFormation)) := lit gene_CD2AP_neurofibrillaryTangleFormation
def join_gene_CD33_amyloidPlaqueFormation : Derivation (.effect g_cd33 .pos (.phenotype s_amyloidPlaqueFormation)) := lit gene_CD33_amyloidPlaqueFormation
-- gene_CTSH_adaptiveImmuneTCellResponseToTauPathology: no statement, no join.
def join_gene_GRN_neuronalEndosomalLysosomalAcidificationFailure : Derivation (.effect g_grn .neg (.phenotype s_neuronalEndosomalLysosomalAcidificationFailure)) := lit gene_GRN_neuronalEndosomalLysosomalAcidificationFailure
-- gene_HFE_neuroinflammation: no statement, no join.
def join_gene_IL34_corticalAndEntorhinalNeuronalLoss : Derivation (.effect g_il34 .neg (.process s_corticalAndEntorhinalNeuronalLoss)) := lit gene_IL34_corticalAndEntorhinalNeuronalLoss
def join_gene_MME_amyloidPlaqueFormation : Derivation (.effect g_mme .neg (.phenotype s_amyloidPlaqueFormation)) := lit gene_MME_amyloidPlaqueFormation
def join_gene_NECTIN2_corticalAndEntorhinalNeuronalLoss : Derivation (.effect g_nectin2 .neg (.process s_corticalAndEntorhinalNeuronalLoss)) := lit gene_NECTIN2_corticalAndEntorhinalNeuronalLoss
def join_gene_PICALM_amyloidPlaqueFormation : Derivation (.effect g_picalm .pos (.phenotype s_amyloidPlaqueFormation)) := lit gene_PICALM_amyloidPlaqueFormation
def join_gene_PLCG2_neuroinflammation : Derivation (.effect g_plcg2 .pos (.phenotype s_neuroinflammation)) := lit gene_PLCG2_neuroinflammation
def join_gene_PSEN1_amyloidPlaqueFormation : Derivation (.effect g_psen1 .pos (.phenotype s_amyloidPlaqueFormation)) := lit gene_PSEN1_amyloidPlaqueFormation
def join_gene_PSEN2_amyloidPlaqueFormation : Derivation (.effect g_psen2 .pos (.phenotype s_amyloidPlaqueFormation)) := lit gene_PSEN2_amyloidPlaqueFormation
def join_gene_PTK2B_synapticDysfunction : Derivation (.effect g_ptk2b .pos (.phenotype s_synapticDysfunction)) := lit gene_PTK2B_synapticDysfunction
def join_gene_SORL1_amyloidPlaqueFormation : Derivation (.effect g_sorl1 .neg (.phenotype s_amyloidPlaqueFormation)) := lit gene_SORL1_amyloidPlaqueFormation
def join_gene_TSPOAP1_synapticDysfunction : Derivation (.effect g_tspoap1 .neg (.phenotype s_synapticDysfunction)) := lit gene_TSPOAP1_synapticDysfunction
def join_gene_APOC1_neuroinflammation : Derivation (.effect g_apoc1 .neg (.phenotype s_neuroinflammation)) := lit gene_APOC1_neuroinflammation
def join_gene_MS4A6A_neuroinflammation : Derivation (.effect g_ms4a6a .neg (.phenotype s_neuroinflammation)) := lit gene_MS4A6A_neuroinflammation
def join_gene_SIGLEC9_neuroinflammation : Derivation (.effect g_siglec9 .neg (.phenotype s_neuroinflammation)) := lit gene_SIGLEC9_neuroinflammation
def join_gene_SHARPIN_neuroinflammation : Derivation (.effect g_sharpin .pos (.phenotype s_neuroinflammation)) := lit gene_SHARPIN_neuroinflammation
def join_gene_EPHA1_vascularDysfunction : Derivation (.effect g_epha1 .pos (.phenotype s_vascularDysfunction)) := lit gene_EPHA1_vascularDysfunction
def join_gene_CTSB_amyloidPlaqueFormation : Derivation (.effect g_ctsb .pos (.phenotype s_amyloidPlaqueFormation)) := lit gene_CTSB_amyloidPlaqueFormation
def join_gene_PILRA_amyloidPlaqueFormation : Derivation (.effect g_pilra .pos (.phenotype s_amyloidPlaqueFormation)) := lit gene_PILRA_amyloidPlaqueFormation
def join_gene_PILRA_microglialOxidativePhosphorylationFailure : Derivation (.effect g_pilra .pos (.phenotype s_microglialOxidativePhosphorylationFailure)) := lit gene_PILRA_microglialOxidativePhosphorylationFailure
def join_gene_HFE_oxidativeStress : Derivation (.effect g_hfe .neg (.phenotype s_oxidativeStress)) := lit gene_HFE_oxidativeStress
def join_gene_MPO_oxidativeStress : Derivation (.effect g_mpo .pos (.phenotype s_oxidativeStress)) := lit gene_MPO_oxidativeStress
def join_gene_RIN3_neuronalEndosomalLysosomalAcidificationFailure : Derivation (.effect g_rin3 .pos (.phenotype s_neuronalEndosomalLysosomalAcidificationFailure)) := lit gene_RIN3_neuronalEndosomalLysosomalAcidificationFailure
def join_gene_DOCK4_synapticDysfunction : Derivation (.effect g_dock4 .neg (.phenotype s_synapticDysfunction)) := lit gene_DOCK4_synapticDysfunction
-- gene_TSPAN14_neuroinflammation: no statement, no join.
-- drug_aducanumab_amyloidPlaqueFormation: a treatment stated directly on its target; the statement is the join.
-- drug_donanemab_amyloidPlaqueFormation: a treatment stated directly on its target; the statement is the join.
-- drug_lecanemab_amyloidPlaqueFormation: a treatment stated directly on its target; the statement is the join.
-- drug_donepezil_basalForebrainCholinergicNeuronDegeneration: a treatment stated directly on its target; the statement is the join.
-- drug_galantamine_basalForebrainCholinergicNeuronDegeneration: a treatment stated directly on its target; the statement is the join.
-- drug_rivastigmine_basalForebrainCholinergicNeuronDegeneration: a treatment stated directly on its target; the statement is the join.
-- drug_memantine_synapticDysfunction: a treatment stated directly on its target; the statement is the join.
def join_gene_APOE_amyloidPlaqueFormation : Derivation (.effect g_apoe .pos (.phenotype s_amyloidPlaqueFormation)) := lit gene_APOE_amyloidPlaqueFormation
def join_gene_APP_amyloidPlaqueFormation : Derivation (.effect g_app .pos (.phenotype s_amyloidPlaqueFormation)) := lit gene_APP_amyloidPlaqueFormation
def join_gene_CR1_neuroinflammation : Derivation (.effect g_cr1 .pos (.phenotype s_neuroinflammation)) := lit gene_CR1_neuroinflammation
def join_gene_CLU_amyloidPlaqueFormation : Derivation (.effect g_clu .neg (.phenotype s_amyloidPlaqueFormation)) := lit gene_CLU_amyloidPlaqueFormation
def join_gene_TREM2_neuroinflammation : Derivation (.effect g_trem2 .neg (.phenotype s_neuroinflammation)) := lit gene_TREM2_neuroinflammation
def join_gene_USP6NL_amyloidPlaqueFormation : Derivation (.effect g_usp6nl .neg (.phenotype s_amyloidPlaqueFormation)) := lit gene_USP6NL_amyloidPlaqueFormation

end BioLean.Diseases.Alzheimers
