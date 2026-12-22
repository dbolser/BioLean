import BioLean.Lib.Diseases.SmithMagenisSyndrome.JoinStatements

/-! Rendered by `scripts/diseases/render_joins.py` from `data/evidence/smith_magenis_syndrome_join_links.json`. Do not edit by hand.
One derivation per checklist gene, treatment or symptom whose link has a statement (tasks G3.8, G3.13). -/

namespace BioLean.Diseases.SmithMagenisSyndrome
open Derivation

def join_gene_RAI1_circadianClockDysregulation : Derivation (.effect g_rai1 .neg (.phenotype s_circadianClockTranscriptionalDysregulation)) := lit gene_RAI1_circadianClockDysregulation
-- drug_tasimelteon_circadianClockDysregulation: a treatment stated directly on its target; the statement is the join.

end BioLean.Diseases.SmithMagenisSyndrome
