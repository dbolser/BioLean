import BioLean
import BioLean.Lib.Diseases.Cystinosis

/-!
# Entities for joining cystinosis's checklist items to its model (tasks G3.17m, G3.15z)

One entity per linked checklist gene or drug the DisMech skeleton lacks, for
`data/evidence/cystinosis_join_links.json`. Steps, symptoms and the skeleton's genes come from
`BioLean/Lib/Diseases/Cystinosis.lean`.
-/

namespace BioLean.Diseases.Cystinosis

/-- The checklist drug (G3.15z); the coverage script finds a drug by its ChEMBL id. -/
def cysteamine : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL602", "cysteamine"⟩

end BioLean.Diseases.Cystinosis
