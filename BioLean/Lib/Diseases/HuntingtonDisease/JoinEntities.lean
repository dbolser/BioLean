import BioLean
import BioLean.Lib.Diseases.HuntingtonDisease

/-!
# Entities for joining Huntington disease's checklist items to its model (task G3.41)

One entity per linked checklist drug the DisMech skeleton lacks, for
`data/evidence/huntington_disease_join_links.json`. Steps, symptoms and the skeleton's genes (HTT among them)
come from `BioLean/Lib/Diseases/HuntingtonDisease.lean`.
-/

namespace BioLean.Diseases.HuntingtonDisease

/-- The checklist drug (G3.41); the coverage script finds a drug by its ChEMBL id. -/
def tetrabenazine : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL117785", "tetrabenazine"⟩

end BioLean.Diseases.HuntingtonDisease
