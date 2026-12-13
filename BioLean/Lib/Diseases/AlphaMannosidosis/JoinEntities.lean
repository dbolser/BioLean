import BioLean
import BioLean.Lib.Diseases.AlphaMannosidosis

/-!
# Entities for joining alpha-mannosidosis's checklist items to its model (task G3.15i)

The checklist drug with its ChEMBL compound id, for `data/evidence/alpha_mannosidosis_join_links.json`. The coverage
script finds a drug by its ChEMBL id. Steps, symptoms and MAN2B1 come from
`BioLean/Lib/Diseases/AlphaMannosidosis.lean`.
-/

namespace BioLean.Diseases.AlphaMannosidosis

def velmanase : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL4298010", "velmanase alfa"⟩

end BioLean.Diseases.AlphaMannosidosis
