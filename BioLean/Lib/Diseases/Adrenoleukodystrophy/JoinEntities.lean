import BioLean
import BioLean.Lib.Diseases.Adrenoleukodystrophy

/-!
# Entities for joining adrenoleukodystrophy's checklist items to its model (task G3.15d)

Elivaldogene autotemcel, the one checklist treatment, with its ChEMBL compound id, for
`data/evidence/adrenoleukodystrophy_join_links.json`. It is a cell-based gene therapy, not a small molecule; it is a
`.chemical` entity as eculizumab is, because the coverage script finds a treatment by its ChEMBL id. Steps, symptoms
and ABCD1 come from `BioLean/Lib/Diseases/Adrenoleukodystrophy.lean`.
-/

namespace BioLean.Diseases.Adrenoleukodystrophy

def elivaldogeneAutotemcel : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL4594333", "elivaldogene autotemcel"⟩

end BioLean.Diseases.Adrenoleukodystrophy
