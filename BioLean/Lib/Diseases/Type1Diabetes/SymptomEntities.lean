import BioLean.Lib.Diseases.Type1Diabetes

/-! Checklist symptoms the DisMech skeleton does not name, placed under a step by HPO's is_a hierarchy or by
anatomy (or by a person, `symptom_placement.HAND`). Rendered by `scripts/diseases/symptom_placement.py links`. Do not edit by hand. -/

namespace BioLean.Diseases.Type1Diabetes

def p_polyphagia : Entity .phenotype := ⟨"HP:0002591", "Polyphagia"⟩
def p_decreasedCirculating15AnhydroglucitolConcentration : Entity .phenotype := ⟨"HP:0410050", "Decreased circulating 1,5 anhydroglucitol concentration"⟩

end BioLean.Diseases.Type1Diabetes
