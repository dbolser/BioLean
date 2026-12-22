import BioLean.Lib.Diseases.HuntingtonDisease.JoinStatements

/-! Rendered by `scripts/diseases/render_joins.py` from `data/evidence/huntington_disease_join_links.json`. Do not edit by hand.
One derivation per checklist gene, treatment or symptom whose link has a statement (tasks G3.8, G3.13). -/

namespace BioLean.Diseases.HuntingtonDisease
open Derivation

-- drug_tetrabenazine_chorea: a treatment stated directly on its target; the statement is the join.
def join_gene_HTT_mutantHuntingtinProteinAggregation : Derivation (.effect g_htt .pos (.process s_mutantHuntingtinProteinAggregation)) := lit gene_HTT_mutantHuntingtinProteinAggregation
def join_gene_HTT_mitochondrialDysfunction : Derivation (.effect g_htt .neg (.phenotype s_mitochondrialDysfunction)) := lit gene_HTT_mitochondrialDysfunction

end BioLean.Diseases.HuntingtonDisease
