import BioLean
import BioLean.Lib.Diseases.Malaria

/-!
# Entities for joining malaria's checklist treatments to its model (task G3.12r-a)

One chemical entity per checklist drug, carrying its ChEMBL compound id as
`CHEMBL.COMPOUND:<id>` (as G3.8, G3.12h and G3.15z), for the links in
`data/evidence/malaria_join_links.json`. The coverage script finds a drug by its ChEMBL id. The
checklist gene ABO (`g_abo`) and the DisMech steps come from `BioLean/Lib/Diseases/Malaria.lean`.
-/

namespace BioLean.Diseases.Malaria

def amodiaquine : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL682", "amodiaquine"⟩
def chloroquine : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL76", "chloroquine"⟩
def hydroxychloroquine : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1535", "hydroxychloroquine"⟩
def halofantrine : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1107", "halofantrine"⟩
def lumefantrine : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL38827", "lumefantrine"⟩
def mefloquine : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL416956", "mefloquine"⟩
def quinine : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL170", "quinine"⟩
def artemisinin : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL269671", "artemisinin"⟩
def artemether : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL566534", "artemether"⟩
def artemotil : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL301267", "artemotil"⟩
def artenimol : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL307261", "artenimol"⟩
def artesunate : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL361497", "artesunate"⟩
def pyrimethamine : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL36", "pyrimethamine"⟩
def proguanil : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1377", "proguanil"⟩
def atovaquone : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1450", "atovaquone"⟩
def doxycycline : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1433", "doxycycline"⟩
def primaquine : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL506", "primaquine"⟩
def tafenoquine : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL298470", "tafenoquine"⟩

end BioLean.Diseases.Malaria
