import BioLean
import BioLean.Lib.Diseases.FabryDisease

/-!
# Entities for joining Fabry disease's checklist items to its model (task G3.15h)

The four checklist drugs with their ChEMBL compound ids, for `data/evidence/fabry_disease_join_links.json`. The
coverage script finds a drug by its ChEMBL id. Steps, symptoms and GLA come from
`BioLean/Lib/Diseases/FabryDisease.lean`.
-/

namespace BioLean.Diseases.FabryDisease

def agalsidaseAlfa : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL2108214", "agalsidase alfa"⟩
def agalsidaseBeta : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL2108888", "agalsidase beta"⟩
def migalastat : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL110458", "migalastat"⟩
def pegunigalsidaseAlfa : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL4297801", "pegunigalsidase alfa"⟩

end BioLean.Diseases.FabryDisease
