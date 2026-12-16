import BioLean.Lib.Diseases.HemophiliaA.JoinStatements

/-! Rendered by `scripts/diseases/render_joins.py` from `data/evidence/hemophilia_a_join_links.json`. Do not edit by hand.
One derivation per checklist gene, treatment or symptom whose link has a statement (tasks G3.8, G3.13). -/

namespace BioLean.Diseases.HemophiliaA
open Derivation

def join_gene_F8 : Derivation (.effect g_f8 .neg (.phenotype s_factorVIIIDeficiency)) := lit gene_F8
-- drug_antihemophilicFactorPegylated: a treatment stated directly on its target; the statement is the join.
-- drug_damoctocogAlfaPegol: a treatment stated directly on its target; the statement is the join.
-- drug_efanesoctocogAlfa: a treatment stated directly on its target; the statement is the join.
-- drug_efmoroctocogAlfa: a treatment stated directly on its target; the statement is the join.
-- drug_humanCoagulationFactorVIII: a treatment stated directly on its target; the statement is the join.
-- drug_lonoctocogAlfa: a treatment stated directly on its target; the statement is the join.
-- drug_moroctocogAlfa: a treatment stated directly on its target; the statement is the join.
-- drug_octocogAlfa: no statement, no join.
-- drug_simoctocogAlfa: a treatment stated directly on its target; the statement is the join.
-- drug_susoctocogAlfa: a treatment stated directly on its target; the statement is the join.
-- drug_turoctocogAlfa: a treatment stated directly on its target; the statement is the join.
-- drug_turoctocogAlfaPegol: a treatment stated directly on its target; the statement is the join.
-- drug_valoctocogeneRoxaparvovec: a treatment stated directly on its target; the statement is the join.
-- drug_vonWillebrandFactorHuman: a treatment stated directly on its target; the statement is the join.
-- drug_emicizumab: a treatment stated directly on its target; the statement is the join.
-- drug_eptacogAlfaActivated: a treatment stated directly on its target; the statement is the join.
-- drug_eptacogBetaActivated: no statement, no join.
-- drug_marstacimab: a treatment stated directly on its target; the statement is the join.
-- drug_tranexamicAcid: a treatment stated directly on its target; the statement is the join.

end BioLean.Diseases.HemophiliaA
