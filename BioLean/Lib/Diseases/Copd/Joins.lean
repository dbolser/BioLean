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
-- drug_budesonide_chronicInflammation: no statement, no join.
-- drug_fluticasoneFuroate_chronicInflammation: no statement, no join.
-- drug_fluticasonePropionate_chronicInflammation: no statement, no join.
-- drug_prednisolone_chronicInflammation: no statement, no join.
-- drug_roflumilast_chronicInflammation: a treatment stated directly on its target; the statement is the join.
-- drug_ensifentrine_chronicInflammation: a treatment stated directly on its target; the statement is the join.
-- drug_azithromycin_chronicInflammation: a treatment stated directly on its target; the statement is the join.
def join_gene_SERPINA1_alveolarDestruction : Derivation (.effect g_serpina1 .neg (.phenotype s_alveolarDestruction)) := lit gene_SERPINA1_alveolarDestruction
def join_gene_SCNN1B_mucusHypersecretion : Derivation (.effect g_scnn1b .pos (.phenotype s_mucusHypersecretion)) := lit gene_SCNN1B_mucusHypersecretion

end BioLean.Diseases.Copd
