import BioLean.Lib.Diseases.SickleCellDisease.JoinStatements

/-! Rendered by `scripts/diseases/render_joins.py` from `data/evidence/sickle_cell_disease_join_links.json`. Do not edit by hand.
One derivation per checklist gene, treatment or symptom whose link has a statement (tasks G3.8, G3.13). -/

namespace BioLean.Diseases.SickleCellDisease
open Derivation

def join_gene_HBB_hemoglobinPolymerization : Derivation (.effect g_hbb .pos (.phenotype s_hemoglobinPolymerization)) := lit gene_HBB_hemoglobinPolymerization
-- drug_voxelotor_hemoglobinPolymerization: a treatment stated directly on its target; the statement is the join.
-- drug_hydroxyurea_hemoglobinPolymerization: a treatment stated directly on its target; the statement is the join.
-- drug_lovotibeglogene_hemoglobinPolymerization: a treatment stated directly on its target; the statement is the join.
-- drug_exagamglogene_hemoglobinPolymerization: a treatment stated directly on its target; the statement is the join.
-- drug_crizanlizumab_endothelialActivationAndLeukocyteRecruitment: a treatment stated directly on its target; the statement is the join.
-- drug_glutamine_chronicHemolysis: a treatment stated directly on its target; the statement is the join.
-- drug_deferiprone_chronicOrganDamage: a treatment stated directly on its target; the statement is the join.

end BioLean.Diseases.SickleCellDisease
