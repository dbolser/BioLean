import BioLean
import BioLean.Lib.Diseases.ChronicGranulomatousDisease

/-!
# Entities for joining chronic granulomatous disease's checklist items to its model (task G3.43-b)

One entity per linked checklist drug the DisMech skeleton lacks, for
`data/evidence/chronic_granulomatous_disease_join_links.json`. Steps, symptoms and the skeleton's genes (the six NADPH
oxidase genes) come from `BioLean/Lib/Diseases/ChronicGranulomatousDisease.lean`; the coverage script finds a drug by
its ChEMBL id.
-/

namespace BioLean.Diseases.ChronicGranulomatousDisease

def interferonGamma1b : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1201564", "interferon gamma-1b"⟩

end BioLean.Diseases.ChronicGranulomatousDisease
