import BioLean
import BioLean.Lib.Diseases.Achondroplasia

/-!
# Entities for joining achondroplasia's checklist items to its model (task G3.15b)

Vosoritide, the one checklist drug, with its ChEMBL compound id, for `data/evidence/achondroplasia_join_links.json`.
The coverage script finds a drug by its ChEMBL id. Steps, symptoms and FGFR3 come from
`BioLean/Lib/Diseases/Achondroplasia.lean`.
-/

namespace BioLean.Diseases.Achondroplasia

def vosoritide : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL3707276", "vosoritide"⟩

end BioLean.Diseases.Achondroplasia
