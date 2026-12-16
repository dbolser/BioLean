import BioLean
import BioLean.Lib.Diseases.SickleCellDisease

/-!
# Entities for joining sickle cell disease's checklist treatments to its model (task G3.12h)

One chemical entity per checklist drug, carrying its ChEMBL compound id as
`CHEMBL.COMPOUND:<id>` (as G3.8 and G3.12e), for the links in
`data/evidence/sickle_cell_disease_join_links.json`. The coverage script finds a drug by its
ChEMBL id. The gene HBB and the seven DisMech steps come from
`BioLean/Lib/Diseases/SickleCellDisease.lean`.
-/

namespace BioLean.Diseases.SickleCellDisease

def voxelotor : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL4101807", "voxelotor"⟩
def hydroxyurea : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL467", "hydroxyurea"⟩
def lovotibeglogeneAutotemcel : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL4650269", "lovotibeglogene autotemcel"⟩
def exagamglogeneAutotemcel : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL5095474", "exagamglogene autotemcel"⟩
def crizanlizumab : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL4297734", "crizanlizumab"⟩
def lGlutamine : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL930", "L-glutamine"⟩
def deferiprone : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL70927", "deferiprone"⟩

end BioLean.Diseases.SickleCellDisease
