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

/-! Checklist genes placed by hand in G3.43-a-a (free sentence searches). -/

/-- HHIP, hedgehog interacting protein. -/
def g_hhip : Entity .gene := ⟨"HGNC:14866", "HHIP"⟩
/-- FAM13A, family with sequence similarity 13 member A. -/
def g_fam13a : Entity .gene := ⟨"HGNC:19367", "FAM13A"⟩
/-- CHRNA5, nicotinic acetylcholine receptor alpha5 subunit. -/
def g_chrna5 : Entity .gene := ⟨"HGNC:1959", "CHRNA5"⟩
/-- APOE, apolipoprotein E. -/
def g_apoe : Entity .gene := ⟨"HGNC:613", "APOE"⟩
/-- CFTR, cystic fibrosis transmembrane conductance regulator. -/
def g_cftr : Entity .gene := ⟨"HGNC:1884", "CFTR"⟩
/-- HSPA1A, inducible heat shock protein 70 (Hsp72). -/
def g_hspa1a : Entity .gene := ⟨"HGNC:5232", "HSPA1A"⟩
/-- NPNT, nephronectin. -/
def g_npnt : Entity .gene := ⟨"HGNC:27405", "NPNT"⟩

/-! Checklist gene placed by hand in G3.43-a-a-a (citation-sorted title search). -/

/-- CHRNA4, nicotinic acetylcholine receptor alpha4 subunit. -/
def g_chrna4 : Entity .gene := ⟨"HGNC:1958", "CHRNA4"⟩

end BioLean.Diseases.Copd
