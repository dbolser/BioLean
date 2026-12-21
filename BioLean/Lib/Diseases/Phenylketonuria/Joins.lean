import BioLean.Lib.Diseases.Phenylketonuria.JoinStatements

/-! Rendered by `scripts/diseases/render_joins.py` from `data/evidence/phenylketonuria_join_links.json`. Do not edit by hand.
One derivation per checklist gene, treatment or symptom whose link has a statement (tasks G3.8, G3.13). -/

namespace BioLean.Diseases.Phenylketonuria
open Derivation

-- drug_sapropterin_hepaticPAHEnzymeDeficiency: a treatment stated directly on its target; the statement is the join.
-- drug_pegvaliase_hyperphenylalaninemia: a treatment stated directly on its target; the statement is the join.
def join_gene_PAH_hepaticPAHEnzymeDeficiency : Derivation (.effect g_pah .neg (.phenotype s_hepaticPAHEnzymeDeficiency)) := lit gene_PAH_hepaticPAHEnzymeDeficiency

end BioLean.Diseases.Phenylketonuria
