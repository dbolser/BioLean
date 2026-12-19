import BioLean.Lib.Diseases.CoronaryArteryDisease

/-! Checklist symptoms the DisMech skeleton does not name, placed under a step by HPO's is_a hierarchy or by
anatomy (or by a person, `symptom_placement.HAND`). Rendered by `scripts/diseases/symptom_placement.py links`. Do not edit by hand. -/

namespace BioLean.Diseases.CoronaryArteryDisease

def p_suddenCardiacDeath : Entity .phenotype := ⟨"HP:0001645", "Sudden cardiac death"⟩
def p_prematureCoronaryArteryAtherosclerosis : Entity .phenotype := ⟨"HP:0005181", "Premature coronary artery atherosclerosis"⟩
def p_chestPain : Entity .phenotype := ⟨"HP:0100749", "Chest pain"⟩

end BioLean.Diseases.CoronaryArteryDisease
