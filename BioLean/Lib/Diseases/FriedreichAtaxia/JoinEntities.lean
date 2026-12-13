import BioLean
import BioLean.Lib.Diseases.FriedreichAtaxia

/-!
# Entities for joining Friedreich ataxia's checklist items to its model (task G3.15d)

Omaveloxolone, the one checklist drug, with its ChEMBL compound id, for
`data/evidence/friedreich_ataxia_join_links.json`. The coverage script finds a drug by its ChEMBL id. Steps, symptoms
and FXN come from `BioLean/Lib/Diseases/FriedreichAtaxia.lean`.
-/

namespace BioLean.Diseases.FriedreichAtaxia

def omaveloxolone : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL4303525", "omaveloxolone"⟩

end BioLean.Diseases.FriedreichAtaxia
