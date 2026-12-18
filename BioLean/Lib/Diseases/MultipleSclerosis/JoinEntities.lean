import BioLean
import BioLean.Lib.Diseases.MultipleSclerosis

/-!
# Entities for joining multiple sclerosis's checklist items to its model (task G3.17m)

One entity per linked checklist gene or drug the DisMech skeleton lacks, for
`data/evidence/multiple_sclerosis_join_links.json`. Steps, symptoms and the skeleton's genes come from
`BioLean/Lib/Diseases/MultipleSclerosis.lean`.
-/

namespace BioLean.Diseases.MultipleSclerosis

-- Checklist genes placed on a step by curated GO (scripts/diseases/gene_steps.py links).
def g_cblb : Entity .gene := ⟨"HGNC:1542", "CBLB"⟩
def g_cd5 : Entity .gene := ⟨"HGNC:1685", "CD5"⟩
def g_cd86 : Entity .gene := ⟨"HGNC:1705", "CD86"⟩
def g_gata3 : Entity .gene := ⟨"HGNC:4172", "GATA3"⟩
def g_il12a : Entity .gene := ⟨"HGNC:5969", "IL12A"⟩
def g_tnfsf14 : Entity .gene := ⟨"HGNC:11930", "TNFSF14"⟩

end BioLean.Diseases.MultipleSclerosis
