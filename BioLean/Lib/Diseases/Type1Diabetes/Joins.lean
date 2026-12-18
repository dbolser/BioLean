import BioLean.Lib.Diseases.Type1Diabetes.JoinStatements

/-! Rendered by `scripts/diseases/render_joins.py` from `data/evidence/type_1_diabetes_join_links.json`. Do not edit by hand.
One derivation per checklist gene, treatment or symptom whose link has a statement (tasks G3.8, G3.13). -/

namespace BioLean.Diseases.Type1Diabetes
open Derivation

-- gene_CTSH_autoimmuneDestructionOfBetaCells: no statement, no join.
def join_gene_IFIH1_interferonDrivenBetaCellResponse : Derivation (.effect g_ifih1 .pos (.phenotype s_interferonDrivenBetaCellResponse)) := lit gene_IFIH1_interferonDrivenBetaCellResponse
-- gene_IL10_autoimmuneDestructionOfBetaCells: no statement, no join.
-- gene_PTPN2_interferonDrivenBetaCellResponse: no statement, no join.
def join_gene_TYK2_interferonDrivenBetaCellResponse : Derivation (.effect g_tyk2 .pos (.phenotype s_interferonDrivenBetaCellResponse)) := lit gene_TYK2_interferonDrivenBetaCellResponse

end BioLean.Diseases.Type1Diabetes
