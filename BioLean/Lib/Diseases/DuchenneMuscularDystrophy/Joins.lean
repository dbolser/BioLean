import BioLean.Lib.Diseases.DuchenneMuscularDystrophy.JoinStatements

/-! Rendered by `scripts/diseases/render_joins.py` from `data/evidence/duchenne_muscular_dystrophy_join_links.json`. Do not edit by hand.
One derivation per checklist gene, treatment or symptom whose link has a statement (tasks G3.8, G3.13). -/

namespace BioLean.Diseases.DuchenneMuscularDystrophy
open Derivation

def join_gene_DMD_cardiacMyocyteInjury : Derivation (.effect g_dmd .neg (.phenotype s_cardiacMyocyteInjury)) := lit gene_DMD_cardiacMyocyteInjury
def join_gene_DMD_sarcolemmalFragility : Derivation (.effect g_dmd .pos (.process s_sarcolemmalFragility)) := lit gene_DMD_sarcolemmalFragility
-- drug_deflazacort_chronicMuscleInflammation: a treatment stated directly on its target; the statement is the join.
-- drug_vamorolone_chronicMuscleInflammation: a treatment stated directly on its target; the statement is the join.
-- drug_eteplirsen_exonSkipping: a treatment stated directly on its target; the statement is the join.
-- drug_golodirsen_exonSkipping: a treatment stated directly on its target; the statement is the join.
-- drug_viltolarsen_exonSkipping: a treatment stated directly on its target; the statement is the join.
-- drug_casimersen_exonSkipping: a treatment stated directly on its target; the statement is the join.
-- drug_ataluren_dystrophinExpression: a treatment stated directly on its target; the statement is the join.
-- drug_givinostat_fibrofattyMuscleReplacement: a treatment stated directly on its target; the statement is the join.
-- drug_delandistrogene_dystrophinDeficiency: a treatment stated directly on its target; the statement is the join.

end BioLean.Diseases.DuchenneMuscularDystrophy
