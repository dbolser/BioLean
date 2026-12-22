import BioLean
import BioLean.Lib.Diseases.DuchenneMuscularDystrophy

/-!
# Entities for joining Duchenne muscular dystrophy's checklist items to its model (task G3.42)

One entity per linked checklist drug the DisMech skeleton lacks, for
`data/evidence/duchenne_muscular_dystrophy_join_links.json`. Steps, symptoms and the skeleton's genes (DMD among them)
come from `BioLean/Lib/Diseases/DuchenneMuscularDystrophy.lean`; the coverage script finds a drug by its ChEMBL id.
-/

namespace BioLean.Diseases.DuchenneMuscularDystrophy

def deflazacort : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1201891", "deflazacort"⟩
def vamorolone : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL2348780", "vamorolone"⟩
def eteplirsen : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL2108278", "eteplirsen"⟩
def golodirsen : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL4297762", "golodirsen"⟩
def viltolarsen : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL4298062", "viltolarsen"⟩
def casimersen : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL4297566", "casimersen"⟩
def ataluren : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL256997", "ataluren"⟩
def givinostat : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1213492", "givinostat"⟩
def delandistrogene : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL4650241", "delandistrogene moxeparvovec"⟩

end BioLean.Diseases.DuchenneMuscularDystrophy
