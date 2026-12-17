import BioLean
import BioLean.Lib.Diseases.ColorectalCancer

/-!
# Entities for joining colorectal cancer's checklist symptoms its DisMech skeleton lacks (task G3.21a-h)

The DisMech skeleton names six symptoms (anaemia, hematochezia, abdominal pain, weight loss, fatigue, jaundice; in
`BioLean/Lib/Diseases/ColorectalCancer.lean`). A frequent-or-more checklist symptom the skeleton lacks is defined here
so a step-to-symptom link in `data/evidence/colorectal_cancer_links.json` can hang it off a step and
`scripts/coverage/g3.py` can count it (it finds a symptom by its HPO id). `BioLean.Lib.Diseases.ColorectalCancer`
holds the DisMech symptom entities.

G3.21a-h adds lymphadenopathy (HP:0002716, very frequent in the checklist) to light the dark
`APC -> WNT/RAS -> EMT` chain: EMT-linked invasive dissemination spreads tumour to regional lymph nodes, so
lymphadenopathy hangs off the EMT step (`s_emtLinkedInvasiveDissemination`).
-/

namespace BioLean.Diseases.ColorectalCancer

def p_lymphadenopathy : Entity .phenotype := ⟨"HP:0002716", "Lymphadenopathy"⟩

end BioLean.Diseases.ColorectalCancer
