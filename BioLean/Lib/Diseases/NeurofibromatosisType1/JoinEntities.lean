import BioLean
import BioLean.Lib.Diseases.NeurofibromatosisType1

/-!
# Entities for joining neurofibromatosis type 1's checklist items to its model (task G3.43-c)

One entity per linked checklist drug the DisMech skeleton lacks, for
`data/evidence/neurofibromatosis_type_1_join_links.json`. Steps, symptoms and the skeleton's gene (NF1) come from
`BioLean/Lib/Diseases/NeurofibromatosisType1.lean`; the coverage script finds a drug by its ChEMBL id.
-/

namespace BioLean.Diseases.NeurofibromatosisType1

def selumetinib : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1614701", "selumetinib"⟩

end BioLean.Diseases.NeurofibromatosisType1
