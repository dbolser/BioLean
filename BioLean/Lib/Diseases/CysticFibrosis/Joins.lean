import BioLean.Lib.Diseases.CysticFibrosis.JoinStatements

/-! Rendered by `scripts/diseases/render_joins.py` from `data/evidence/cystic_fibrosis_join_links.json`. Do not edit by hand.
One derivation per checklist gene, treatment or symptom whose link has a statement (tasks G3.8, G3.13). -/

namespace BioLean.Diseases.CysticFibrosis
open Derivation

def join_gene_CFTR_pancreaticDuctObstruction : Derivation (.effect g_cftr .pos (.process s_pancreaticDuctObstruction)) := lit gene_CFTR_pancreaticDuctObstruction
-- drug_ivacaftor_cftrDysfunction: a treatment stated directly on its target; the statement is the join.
-- drug_lumacaftor_cftrDysfunction: a treatment stated directly on its target; the statement is the join.
-- drug_tezacaftor_cftrDysfunction: a treatment stated directly on its target; the statement is the join.
-- drug_dornaseAlfa_mucusPlugging: a treatment stated directly on its target; the statement is the join.
-- drug_acetylcysteine_mucusPlugging: a treatment stated directly on its target; the statement is the join.
-- drug_mannitol_airwaySurfaceLiquidDepletion: a treatment stated directly on its target; the statement is the join.
-- drug_tobramycin_chronicBacterialInfection: a treatment stated directly on its target; the statement is the join.
-- drug_aztreonam_chronicBacterialInfection: a treatment stated directly on its target; the statement is the join.
-- drug_colistimethate_chronicBacterialInfection: a treatment stated directly on its target; the statement is the join.
-- drug_levofloxacin_chronicBacterialInfection: a treatment stated directly on its target; the statement is the join.
-- drug_azithromycin_neutrophilicAirwayInflammation: a treatment stated directly on its target; the statement is the join.

end BioLean.Diseases.CysticFibrosis
