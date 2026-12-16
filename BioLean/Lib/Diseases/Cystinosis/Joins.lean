import BioLean.Lib.Diseases.Cystinosis.JoinStatements

/-! Rendered by `scripts/diseases/render_joins.py` from `data/evidence/cystinosis_join_links.json`. Do not edit by hand.
One derivation per checklist gene, treatment or symptom whose link has a statement (tasks G3.8, G3.13). -/

namespace BioLean.Diseases.Cystinosis
open Derivation

-- drug_cysteamine_intralysosomalCystineAccumulationAndLysosomalDysfunction: a treatment stated directly on its target; the statement is the join.
def join_gene_CTNS_ctnsLysosomalCystineTransporterDeficiency : Derivation (.effect g_ctns .neg (.phenotype s_ctnsLysosomalCystineTransporterDeficiency)) := lit gene_CTNS_ctnsLysosomalCystineTransporterDeficiency

end BioLean.Diseases.Cystinosis
