import BioLean
import BioLean.Lib.Diseases.Phenylketonuria

/-!
# Entities for joining phenylketonuria's checklist items to its model (tasks G3.17m, G3.12w)

One entity per linked checklist gene or drug the DisMech skeleton lacks, for
`data/evidence/phenylketonuria_join_links.json`. Steps, symptoms and the skeleton's genes come from
`BioLean/Lib/Diseases/Phenylketonuria.lean`.
-/

namespace BioLean.Diseases.Phenylketonuria

/-- The checklist drugs (G3.12w); the coverage script finds a drug by its ChEMBL id. -/
def sapropterin : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1201774", "sapropterin"⟩
def pegvaliase : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL4297802", "pegvaliase"⟩

end BioLean.Diseases.Phenylketonuria
