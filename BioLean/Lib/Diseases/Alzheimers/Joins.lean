import BioLean.Lib.Diseases.Alzheimers.JoinStatements

/-! Rendered by `scripts/diseases/render_joins.py` from `data/evidence/alzheimers_join_links.json`. Do not edit by hand.
One derivation per checklist gene, treatment or symptom whose link has a statement (tasks G3.8, G3.13). -/

namespace BioLean.Diseases.Alzheimers
open Derivation

-- gene_ABCA1_oligodendrocyteAndMyelinDysfunction: no statement, no join.
def join_gene_ABCA7_amyloidPlaqueFormation : Derivation (.effect g_abca7 .neg (.phenotype s_amyloidPlaqueFormation)) := lit gene_ABCA7_amyloidPlaqueFormation
def join_gene_ABI3_senescentCellAccumulation : Derivation (.effect g_abi3 .pos (.process s_senescentCellAccumulation)) := lit gene_ABI3_senescentCellAccumulation
-- gene_ACE_synapticDysfunction: no statement, no join.
def join_gene_ADAM10_amyloidPlaqueFormation : Derivation (.effect g_adam10 .neg (.phenotype s_amyloidPlaqueFormation)) := lit gene_ADAM10_amyloidPlaqueFormation
def join_gene_APH1B_amyloidPlaqueFormation : Derivation (.effect g_aph1b .pos (.phenotype s_amyloidPlaqueFormation)) := lit gene_APH1B_amyloidPlaqueFormation
-- gene_APOE_basalForebrainCholinergicNeuronDegeneration: no statement, no join.
-- gene_APP_basalForebrainCholinergicNeuronDegeneration: no statement, no join.
def join_gene_BIN1_amyloidPlaqueFormation : Derivation (.effect g_bin1 .neg (.phenotype s_amyloidPlaqueFormation)) := lit gene_BIN1_amyloidPlaqueFormation
-- gene_CASS4_neurofibrillaryTangleFormation: no statement, no join.
-- gene_CD2AP_intercellularTauTransmissionViaExtracellularVesicles: no statement, no join.
def join_gene_CD33_neuroinflammation : Derivation (.effect g_cd33 .neg (.phenotype s_neuroinflammation)) := lit gene_CD33_neuroinflammation
-- gene_CLU_neurofibrillaryTangleFormation: no statement, no join.
-- gene_CR1_adaptiveImmuneTCellResponseToTauPathology: no statement, no join.
-- gene_CTSH_adaptiveImmuneTCellResponseToTauPathology: no statement, no join.
def join_gene_GRN_neuronalEndosomalLysosomalAcidificationFailure : Derivation (.effect g_grn .neg (.phenotype s_neuronalEndosomalLysosomalAcidificationFailure)) := lit gene_GRN_neuronalEndosomalLysosomalAcidificationFailure
-- gene_HFE_neuroinflammation: no statement, no join.
-- gene_IL34_neurofibrillaryTangleFormation: no statement, no join.
def join_gene_MME_vascularDysfunction : Derivation (.effect g_mme .neg (.phenotype s_vascularDysfunction)) := lit gene_MME_vascularDysfunction
-- gene_NECTIN2_adaptiveImmuneTCellResponseToTauPathology: no statement, no join.
def join_gene_PICALM_amyloidPlaqueFormation : Derivation (.effect g_picalm .pos (.phenotype s_amyloidPlaqueFormation)) := lit gene_PICALM_amyloidPlaqueFormation
def join_gene_PLCG2_neuroinflammation : Derivation (.effect g_plcg2 .pos (.phenotype s_neuroinflammation)) := lit gene_PLCG2_neuroinflammation
def join_gene_PSEN1_amyloidPlaqueFormation : Derivation (.effect g_psen1 .pos (.phenotype s_amyloidPlaqueFormation)) := lit gene_PSEN1_amyloidPlaqueFormation
def join_gene_PSEN2_amyloidPlaqueFormation : Derivation (.effect g_psen2 .pos (.phenotype s_amyloidPlaqueFormation)) := lit gene_PSEN2_amyloidPlaqueFormation
-- gene_PTK2B_neurofibrillaryTangleFormation: no statement, no join.
def join_gene_SORL1_amyloidPlaqueFormation : Derivation (.effect g_sorl1 .neg (.phenotype s_amyloidPlaqueFormation)) := lit gene_SORL1_amyloidPlaqueFormation
-- gene_TREM2_vascularDysfunction: no statement, no join.
-- gene_TSPOAP1_synapticDysfunction: no statement, no join.

end BioLean.Diseases.Alzheimers
