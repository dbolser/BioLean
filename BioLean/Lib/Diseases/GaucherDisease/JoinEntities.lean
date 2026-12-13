import BioLean
import BioLean.Lib.Diseases.GaucherDisease

/-!
# Entities for joining Gaucher disease's checklist items to its model (task G3.15f)

The five checklist drugs with their ChEMBL compound ids, for `data/evidence/gaucher_disease_join_links.json`. The
coverage script finds a drug by its ChEMBL id. Steps, symptoms and GBA come from
`BioLean/Lib/Diseases/GaucherDisease.lean`.
-/

namespace BioLean.Diseases.GaucherDisease

def imiglucerase : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1201632", "imiglucerase"⟩
def velaglucerase : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1201865", "velaglucerase alfa"⟩
def taliglucerase : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1964120", "taliglucerase alfa"⟩
def eliglustat : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL2110588", "eliglustat"⟩
def miglustat : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1029", "miglustat"⟩

end BioLean.Diseases.GaucherDisease
