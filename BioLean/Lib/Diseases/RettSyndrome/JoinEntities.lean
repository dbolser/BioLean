import BioLean
import BioLean.Lib.Diseases.RettSyndrome

/-!
# Entities for joining Rett syndrome's checklist items to its model (tasks G3.17m, G3.15aa)

One entity per linked checklist gene or drug the DisMech skeleton lacks, for
`data/evidence/rett_syndrome_join_links.json`. Steps, symptoms and the skeleton's genes come from
`BioLean/Lib/Diseases/RettSyndrome.lean`.
-/

namespace BioLean.Diseases.RettSyndrome

/-- The checklist drug (G3.15aa); the coverage script finds a drug by its ChEMBL id. -/
def trofinetide : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL197084", "trofinetide"⟩

end BioLean.Diseases.RettSyndrome
