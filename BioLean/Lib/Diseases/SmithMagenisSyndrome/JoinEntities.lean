import BioLean
import BioLean.Lib.Diseases.SmithMagenisSyndrome

/-!
# Entities for joining Smith-Magenis syndrome's checklist items to its model (task G3.43-d)

One entity per linked checklist drug the DisMech skeleton lacks, for
`data/evidence/smith_magenis_syndrome_join_links.json`. Steps, symptoms and the skeleton's gene (RAI1) come from
`BioLean/Lib/Diseases/SmithMagenisSyndrome.lean`; the coverage script finds a drug by its ChEMBL id.
-/

namespace BioLean.Diseases.SmithMagenisSyndrome

def tasimelteon : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL2103822", "tasimelteon"⟩

end BioLean.Diseases.SmithMagenisSyndrome
