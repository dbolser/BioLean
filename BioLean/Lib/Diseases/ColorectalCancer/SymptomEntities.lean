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

G3.26-c adds six frequent-or-more checklist symptoms. Hepatomegaly (HP:0002240) hangs off liver tropism and hepatic
colonisation (step 5: the metastatic tumour burden enlarges the liver). Gastrointestinal hemorrhage (HP:0002239),
intestinal bleeding (HP:0002584), tenesmus (HP:0012702), colon cancer (HP:0003003) and neoplasm of the rectum
(HP:0100743) hang off the carcinoma (step 1: the tumour bleeds or fills the rectum, and the adenoma-carcinoma sequence
gives rise to the colonic or rectal cancer).

G3.26-b-a moves the hand step `s_mismatchRepair` (G3.26-b; `data/diseases/joins/hand_steps.tsv`, H1) here from
`JoinEntities.lean`, so the step link "mismatch repair lowers the adenoma-carcinoma sequence" in
`Statements.lean` can name it, and a Lynch gene's link onto it chains on to step 1.

G3.26-f adds elevated circulating hepatic transaminase concentration (HP:0002910, frequent in the checklist), off
liver tropism and hepatic colonisation (step 5: hepatic metastases injure and replace liver tissue, raising AST and
ALT), and hangs anorexia off the carcinoma itself (step 1: tumour-induced anorexia), beside its obstruction route.

G3.26-h adds two checklist terms with a textbook mechanism: colorectal polyposis (HP:0200063) off APC loss in
intestinal stem cells (step 2: germline APC loss gives hundreds to thousands of colorectal adenomas, as in familial
adenomatous polyposis), and hereditary nonpolyposis colorectal carcinoma (HP:0006716) off the hand step mismatch
repair (its germline loss is Lynch syndrome, so the link's sign is negative).

G3.26-i adds four checklist terms. Neoplasm of the liver (HP:0002896) hangs off liver tropism and hepatic
colonisation (step 5: a colorectal liver metastasis is a secondary liver tumour); neoplasm of the lung (HP:0100526)
and neoplasm of the skeletal system (HP:0010622) off EMT-linked invasive dissemination (step 6, as peritoneal
metastasis: the metastatic lung or bone tumour); inflammation of the large intestine (HP:0002037) off intestinal
obstruction (obstructive colitis, proximal to an obstructing carcinoma).

G3.26-i-a adds three Lynch-spectrum tumours off the hand step mismatch repair, as hereditary nonpolyposis colorectal
carcinoma in G3.26-h (sign negative: germline loss of mismatch repair predisposes to them): neoplasm of the stomach
(HP:0006753), ovarian neoplasm (HP:0100615) and glioblastoma multiforme (HP:0012174, Turcot syndrome and
constitutional mismatch repair deficiency).

G3.31-a-b-a-b-a adds seizure (HP:0001250) off glioblastoma multiforme, a SemMedDB sign-to-sign pair: the tumour
irritates the surrounding cortex and gives seizures.
-/

namespace BioLean.Diseases.ColorectalCancer

def p_lymphadenopathy : Entity .phenotype := ⟨"HP:0002716", "Lymphadenopathy"⟩
def p_intestinalObstruction : Entity .phenotype := ⟨"HP:0005214", "Intestinal obstruction"⟩
def p_constipation : Entity .phenotype := ⟨"HP:0002019", "Constipation"⟩
def p_nauseaVomiting : Entity .phenotype := ⟨"HP:0002017", "Nausea and vomiting"⟩
def p_anorexia : Entity .phenotype := ⟨"HP:0002039", "Anorexia"⟩
def p_ascites : Entity .phenotype := ⟨"HP:0001541", "Ascites"⟩
def p_hepatomegaly : Entity .phenotype := ⟨"HP:0002240", "Hepatomegaly"⟩
def p_gastrointestinalHemorrhage : Entity .phenotype := ⟨"HP:0002239", "Gastrointestinal hemorrhage"⟩
def p_intestinalBleeding : Entity .phenotype := ⟨"HP:0002584", "Intestinal bleeding"⟩
def p_tenesmus : Entity .phenotype := ⟨"HP:0012702", "Tenesmus"⟩
def p_colonCancer : Entity .phenotype := ⟨"HP:0003003", "Colon cancer"⟩
def p_neoplasmOfTheRectum : Entity .phenotype := ⟨"HP:0100743", "Neoplasm of the rectum"⟩
def p_elevatedTransaminases : Entity .phenotype :=
  ⟨"HP:0002910", "Elevated circulating hepatic transaminase concentration"⟩
def p_colorectalPolyposis : Entity .phenotype := ⟨"HP:0200063", "Colorectal polyposis"⟩
def p_hereditaryNonpolyposisColorectalCarcinoma : Entity .phenotype :=
  ⟨"HP:0006716", "Hereditary nonpolyposis colorectal carcinoma"⟩
-- G3.26-b: a hand step, off the checklist. The DisMech skeleton has no mismatch-repair step; GO's term (Reactome
-- R-HSA-5358508 maps to it) is the step the Lynch genes are placed on.
def s_mismatchRepair : Entity .process := ⟨"GO:0006298", "mismatch repair"⟩
def p_peritonealMetastasis : Entity .phenotype := ⟨"BIOLEAN:colorectal_cancer.peritoneal_metastasis", "Peritoneal metastasis"⟩
def p_neoplasmOfTheLiver : Entity .phenotype := ⟨"HP:0002896", "Neoplasm of the liver"⟩
def p_neoplasmOfTheLung : Entity .phenotype := ⟨"HP:0100526", "Neoplasm of the lung"⟩
def p_neoplasmOfTheSkeletalSystem : Entity .phenotype := ⟨"HP:0010622", "Neoplasm of the skeletal system"⟩
def p_inflammationOfTheLargeIntestine : Entity .phenotype := ⟨"HP:0002037", "Inflammation of the large intestine"⟩
def p_neoplasmOfTheStomach : Entity .phenotype := ⟨"HP:0006753", "Neoplasm of the stomach"⟩
def p_ovarianNeoplasm : Entity .phenotype := ⟨"HP:0100615", "Ovarian neoplasm"⟩
def p_glioblastomaMultiforme : Entity .phenotype := ⟨"HP:0012174", "Glioblastoma multiforme"⟩
def p_seizure : Entity .phenotype := ⟨"HP:0001250", "Seizure"⟩

end BioLean.Diseases.ColorectalCancer
