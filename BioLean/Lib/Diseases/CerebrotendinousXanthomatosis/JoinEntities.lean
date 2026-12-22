import BioLean
import BioLean.Lib.Diseases.CerebrotendinousXanthomatosis

/-!
# Entities for joining cerebrotendinous xanthomatosis's checklist items to its model (tasks G3.17m, G3.12w)

One entity per linked checklist gene or drug the DisMech skeleton lacks, for
`data/evidence/cerebrotendinous_xanthomatosis_join_links.json`. Steps, symptoms and the skeleton's genes come from
`BioLean/Lib/Diseases/CerebrotendinousXanthomatosis.lean`.
-/

namespace BioLean.Diseases.CerebrotendinousXanthomatosis

/-- The checklist drug (G3.12w); the coverage script finds a drug by its ChEMBL id. -/
def chenodiol : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL240597", "chenodiol"⟩

end BioLean.Diseases.CerebrotendinousXanthomatosis
