import BioLean.Lib.Diseases.FriedreichAtaxia.JoinStatements

/-! Rendered by `scripts/diseases/render_joins.py` from `data/evidence/friedreich_ataxia_join_links.json`. Do not edit by hand.
One derivation per checklist gene, treatment or symptom whose link has a statement (tasks G3.8, G3.13). -/

namespace BioLean.Diseases.FriedreichAtaxia
open Derivation

-- drug_omaveloxolone_mitochondrialBioenergeticFailureAndOxidativeStress: a treatment stated directly on its target; the statement is the join.
def join_gene_FXN_frataxinDeficiencyAndIronSulfurClusterAssemblyDefect : Derivation (.effect g_fxn .neg (.phenotype s_frataxinDeficiencyAndIronSulfurClusterAssemblyDefect)) := lit gene_FXN_frataxinDeficiencyAndIronSulfurClusterAssemblyDefect

end BioLean.Diseases.FriedreichAtaxia
