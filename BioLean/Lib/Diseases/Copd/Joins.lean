import BioLean.Lib.Diseases.Copd.JoinStatements

/-! Rendered by `scripts/diseases/render_joins.py` from `data/evidence/copd_join_links.json`. Do not edit by hand.
One derivation per checklist gene, treatment or symptom whose link has a statement (tasks G3.8, G3.13). -/

namespace BioLean.Diseases.Copd
open Derivation

-- drug_albuterol_beta2Receptor: a treatment stated directly on its target; the statement is the join.
-- drug_arformoterol_beta2Receptor: a treatment stated directly on its target; the statement is the join.
-- drug_formoterol_beta2Receptor: a treatment stated directly on its target; the statement is the join.
-- drug_indacaterol_beta2Receptor: a treatment stated directly on its target; the statement is the join.
-- drug_salmeterol_beta2Receptor: a treatment stated directly on its target; the statement is the join.
-- drug_vilanterol_beta2Receptor: a treatment stated directly on its target; the statement is the join.
-- drug_aclidinium_m3Receptor: a treatment stated directly on its target; the statement is the join.
-- drug_glycopyrronium_m3Receptor: a treatment stated directly on its target; the statement is the join.
-- drug_ipratropium_m3Receptor: a treatment stated directly on its target; the statement is the join.
-- drug_revefenacin_m3Receptor: a treatment stated directly on its target; the statement is the join.
-- drug_tiotropium_m3Receptor: a treatment stated directly on its target; the statement is the join.
-- drug_umeclidinium_m3Receptor: a treatment stated directly on its target; the statement is the join.
-- drug_budesonide_chronicInflammation: a treatment stated directly on its target; the statement is the join.
-- drug_fluticasoneFuroate_chronicInflammation: a treatment stated directly on its target; the statement is the join.
-- drug_fluticasonePropionate_chronicInflammation: a treatment stated directly on its target; the statement is the join.
-- drug_prednisolone_chronicInflammation: no statement, no join.
-- drug_roflumilast_chronicInflammation: a treatment stated directly on its target; the statement is the join.
-- drug_ensifentrine_chronicInflammation: a treatment stated directly on its target; the statement is the join.
-- drug_azithromycin_chronicInflammation: a treatment stated directly on its target; the statement is the join.
def join_gene_SERPINA1_alveolarDestruction : Derivation (.effect g_serpina1 .neg (.phenotype s_alveolarDestruction)) := lit gene_SERPINA1_alveolarDestruction
def join_gene_SCNN1B_mucusHypersecretion : Derivation (.effect g_scnn1b .pos (.phenotype s_mucusHypersecretion)) := lit gene_SCNN1B_mucusHypersecretion
def join_gene_HHIP_alveolarDestruction : Derivation (.effect g_hhip .neg (.phenotype s_alveolarDestruction)) := lit gene_HHIP_alveolarDestruction
def join_gene_FAM13A_alveolarDestruction : Derivation (.effect g_fam13a .pos (.phenotype s_alveolarDestruction)) := lit gene_FAM13A_alveolarDestruction
def join_gene_CHRNA5_alveolarDestruction : Derivation (.effect g_chrna5 .neg (.phenotype s_alveolarDestruction)) := lit gene_CHRNA5_alveolarDestruction
def join_gene_APOE_alveolarDestruction : Derivation (.effect g_apoe .neg (.phenotype s_alveolarDestruction)) := lit gene_APOE_alveolarDestruction
def join_gene_CFTR_mucusHypersecretion : Derivation (.effect g_cftr .neg (.phenotype s_mucusHypersecretion)) := lit gene_CFTR_mucusHypersecretion
def join_gene_HSPA1A_oxidativeStress : Derivation (.effect g_hspa1a .neg (.phenotype s_oxidativeStressAndMitochondrialDysfunction)) := lit gene_HSPA1A_oxidativeStress
def join_gene_NPNT_cellularSenescence : Derivation (.effect g_npnt .neg (.phenotype s_cellularSenescence)) := lit gene_NPNT_cellularSenescence
def join_gene_CHRNA4_chronicInflammation : Derivation (.effect g_chrna4 .pos (.phenotype s_chronicInflammation)) := lit gene_CHRNA4_chronicInflammation

end BioLean.Diseases.Copd
