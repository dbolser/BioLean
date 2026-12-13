import BioLean.Lib.Diseases.Adrenoleukodystrophy.JoinStatements

/-! Rendered by `scripts/diseases/render_joins.py` from `data/evidence/adrenoleukodystrophy_join_links.json`. Do not edit by hand.
One derivation per checklist gene, treatment or symptom whose link has a statement (tasks G3.8, G3.13). -/

namespace BioLean.Diseases.Adrenoleukodystrophy
open Derivation

-- drug_elivaldogeneAutotemcel_abcd1MediatedPeroxisomalFattyAcidTransportDefect: a treatment stated directly on its target; the statement is the join.
def join_gene_ABCD1_abcd1MediatedPeroxisomalFattyAcidTransportDefect : Derivation (.effect g_abcd1 .neg (.phenotype s_abcd1MediatedPeroxisomalFattyAcidTransportDefect)) := lit gene_ABCD1_abcd1MediatedPeroxisomalFattyAcidTransportDefect

end BioLean.Diseases.Adrenoleukodystrophy
