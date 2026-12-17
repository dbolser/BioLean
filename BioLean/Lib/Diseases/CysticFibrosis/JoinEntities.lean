import BioLean
import BioLean.Lib.Diseases.CysticFibrosis

/-!
# Entities for joining cystic fibrosis's checklist items to its model (tasks G3.17m, G3.12r-a)

One entity per linked checklist gene or drug the DisMech skeleton lacks, for
`data/evidence/cystic_fibrosis_join_links.json`. Steps, symptoms and the skeleton's genes come from
`BioLean/Lib/Diseases/CysticFibrosis.lean`.
-/

namespace BioLean.Diseases.CysticFibrosis

/-- The 11 checklist drugs (G3.12r-a); the coverage script finds a drug by its ChEMBL id. -/
def ivacaftor : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL2010601", "ivacaftor"⟩
def lumacaftor : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL2103870", "lumacaftor"⟩
def tezacaftor : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL3544914", "tezacaftor"⟩
def dornaseAlfa : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1201431", "dornase alfa"⟩
def acetylcysteine : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL600", "acetylcysteine"⟩
def mannitol : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL689", "mannitol"⟩
def tobramycin : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1747", "tobramycin"⟩
def aztreonam : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL158", "aztreonam"⟩
def colistimethate : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL6067483", "colistimethate"⟩
def levofloxacin : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL33", "levofloxacin"⟩
def azithromycin : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL529", "azithromycin"⟩

end BioLean.Diseases.CysticFibrosis
