import BioLean
import BioLean.Lib.Diseases.Copd

/-!
# Entities for joining COPD's checklist items to its model (task G3.43-a)

One entity per linked checklist drug or gene the DisMech skeleton lacks, for `data/evidence/copd_join_links.json`.
Steps, symptoms and the skeleton's genes (SERPINA1 among them) come from `BioLean/Lib/Diseases/Copd.lean`.
-/

namespace BioLean.Diseases.Copd

/-! The checklist drugs; the coverage script finds a drug by its ChEMBL id. -/

def albuterol : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL714", "albuterol"⟩
def arformoterol : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1363", "arformoterol"⟩
def formoterol : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1256786", "formoterol"⟩
def indacaterol : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1095777", "indacaterol"⟩
def salmeterol : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1263", "salmeterol"⟩
def vilanterol : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1198857", "vilanterol"⟩
def aclidinium : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1194325", "aclidinium"⟩
def glycopyrronium : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1201335", "glycopyrronium"⟩
def ipratropium : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1621597", "ipratropium"⟩
def revefenacin : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL3833319", "revefenacin"⟩
def tiotropium : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1900528", "tiotropium"⟩
def umeclidinium : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1187833", "umeclidinium"⟩
def budesonide : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1370", "budesonide"⟩
def fluticasoneFuroate : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1676", "fluticasone furoate"⟩
def fluticasonePropionate : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1473", "fluticasone propionate"⟩
def prednisolone : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1201231", "prednisolone"⟩
def roflumilast : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL193240", "roflumilast"⟩
def ensifentrine : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL4594287", "ensifentrine"⟩
def azithromycin : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL529", "azithromycin"⟩

/-- SCNN1B, beta subunit of the epithelial sodium channel (G3.43-a). -/
def g_scnn1b : Entity .gene := ⟨"HGNC:10600", "SCNN1B"⟩

end BioLean.Diseases.Copd
