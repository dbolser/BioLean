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

G3.21a-j re-anchors the two symptoms the direct step-1 link could never reach (abdominal pain, fatigue), because
every quote merely listed them among CRC's presenting symptoms rather than stating a cause (G3.21a-h). It adds a
mechanistic intermediate node — intestinal (bowel) obstruction — so abdominal pain hangs off the obstruction the
tumour causes, not off the tumour directly; fatigue hangs off the carcinoma's anaemia (`p_anemia`, already joined off
step 1 by chronic occult blood loss); and change-of-bowel-habit constipation hangs off the same obstruction. Intestinal
obstruction is occasional (not frequent-or-more) in the checklist, so it is a chaining intermediate only, counted as
neither a symptom nor a step. Constipation (HP:0002019) is frequent-or-more.

G3.21a-l adds the next frequent-or-more checklist symptoms off the same intermediates. Nausea and vomiting
(HP:0002017) and anorexia (HP:0002039) hang off the intestinal obstruction node (the obstructed, distended bowel
causes them); ascites (HP:0001541) hangs off a new intermediate node, peritoneal metastasis — the EMT-linked
invasive dissemination of the tumour (step 6) spreads to the peritoneum, and peritoneal carcinomatosis causes
malignant ascites. Peritoneal metastasis is not a frequent-or-more checklist symptom (a local id), so it is a
chaining intermediate only, counted as neither a symptom nor a step.
-/

namespace BioLean.Diseases.ColorectalCancer

def p_lymphadenopathy : Entity .phenotype := ⟨"HP:0002716", "Lymphadenopathy"⟩
def p_intestinalObstruction : Entity .phenotype := ⟨"HP:0005214", "Intestinal obstruction"⟩
def p_constipation : Entity .phenotype := ⟨"HP:0002019", "Constipation"⟩
def p_nauseaVomiting : Entity .phenotype := ⟨"HP:0002017", "Nausea and vomiting"⟩
def p_anorexia : Entity .phenotype := ⟨"HP:0002039", "Anorexia"⟩
def p_ascites : Entity .phenotype := ⟨"HP:0001541", "Ascites"⟩
def p_peritonealMetastasis : Entity .phenotype := ⟨"BIOLEAN:colorectal_cancer.peritoneal_metastasis", "Peritoneal metastasis"⟩

end BioLean.Diseases.ColorectalCancer
