import BioLean.Lib.Diseases.MultipleSclerosis.JoinStatements

/-! Rendered by `scripts/diseases/render_joins.py` from `data/evidence/multiple_sclerosis_join_links.json`. Do not edit by hand.
One derivation per checklist gene, treatment or symptom whose link has a statement (tasks G3.8, G3.13). -/

namespace BioLean.Diseases.MultipleSclerosis
open Derivation

def join_gene_CBLB_demyelination : Derivation (.effect g_cblb .neg (.phenotype s_demyelination)) := lit gene_CBLB_demyelination
-- gene_CD40_ebna1GlialCAMMolecularMimicry: no statement, no join.
-- gene_CD5_demyelination: no statement, no join.
-- gene_CD86_demyelination: no statement, no join.
def join_gene_GATA3_demyelination : Derivation (.effect g_gata3 .pos (.phenotype s_demyelination)) := lit gene_GATA3_demyelination
def join_gene_IL12A_demyelination : Derivation (.effect g_il12a .pos (.phenotype s_demyelination)) := lit gene_IL12A_demyelination
-- gene_IL2RA_demyelination: no statement, no join.
def join_gene_IL7R_demyelination : Derivation (.effect g_il7r .pos (.phenotype s_demyelination)) := lit gene_IL7R_demyelination
def join_gene_TNFSF14_demyelination : Derivation (.effect g_tnfsf14 .pos (.phenotype s_demyelination)) := lit gene_TNFSF14_demyelination

end BioLean.Diseases.MultipleSclerosis
