import BioLean.Lib.Diseases.AlphaMannosidosis.JoinStatements

/-! Rendered by `scripts/diseases/render_joins.py` from `data/evidence/alpha_mannosidosis_join_links.json`. Do not edit by hand.
One derivation per checklist gene, treatment or symptom whose link has a statement (tasks G3.8, G3.13). -/

namespace BioLean.Diseases.AlphaMannosidosis
open Derivation

-- drug_velmanase_man2b1LysosomalAlphaMannosidaseDeficiency: a treatment stated directly on its target; the statement is the join.
def join_gene_MAN2B1_mannoseRichOligosaccharideLysosomalStorage : Derivation (.effect g_man2b1 .pos (.process s_mannoseRichOligosaccharideLysosomalStorage)) := lit gene_MAN2B1_mannoseRichOligosaccharideLysosomalStorage
def join_gene_MAN2B1_man2b1LysosomalAlphaMannosidaseDeficiency : Derivation (.effect g_man2b1 .neg (.phenotype s_man2b1LysosomalAlphaMannosidaseDeficiency)) := lit gene_MAN2B1_man2b1LysosomalAlphaMannosidaseDeficiency

end BioLean.Diseases.AlphaMannosidosis
