import BioLean
import BioLean.Lib.Diseases.Type2Diabetes

/-!
# Entities for joining type 2 diabetes's checklist treatments and genes to its model (task G3.8c)

One chemical entity per checklist drug with a link in `data/evidence/type_2_diabetes_join_links.json`,
carrying its ChEMBL compound id (`data/diseases/checklists/type_2_diabetes/treatments.tsv`), and GCK, the
one checklist gene, which the DisMech skeleton lacks. The coverage script finds a treatment by that id.
Steps and symptoms come from `Type2Diabetes.lean`.
-/

namespace BioLean.Diseases.Type2Diabetes

def glipizide : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1073", "glipizide"⟩
def glimepiride : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1481", "glimepiride"⟩
def glyburide : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL472", "glyburide"⟩
def repaglinide : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1272", "repaglinide"⟩
def nateglinide : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL783", "nateglinide"⟩
def albiglutide : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL2107841", "albiglutide"⟩
def dulaglutide : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL2108027", "dulaglutide"⟩
def lixisenatide : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL2108336", "lixisenatide"⟩
def semaglutide : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL2108724", "semaglutide"⟩
def liraglutide : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL4084119", "liraglutide"⟩
def exenatide : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL414357", "exenatide"⟩
def tirzepatide : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL4297839", "tirzepatide"⟩
def sitagliptin : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1422", "sitagliptin"⟩
def vildagliptin : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL142703", "vildagliptin"⟩
def linagliptin : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL237500", "linagliptin"⟩
def alogliptin : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL376359", "alogliptin"⟩
def saxagliptin : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL385517", "saxagliptin"⟩
def ertugliflozin : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1770248", "ertugliflozin"⟩
def bexagliflozin : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1808388", "bexagliflozin"⟩
def canagliflozin : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL2048484", "canagliflozin"⟩
def empagliflozin : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL2107830", "empagliflozin"⟩
def dapagliflozin : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL429910", "dapagliflozin"⟩
def sotagliflozin : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL3039507", "sotagliflozin"⟩
def acarbose : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL404271", "acarbose"⟩
def miglitol : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1561", "miglitol"⟩
def insulinGlargine : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1201497", "insulin glargine"⟩
def insulinHuman : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1201631", "insulin human"⟩
def insulinDetemir : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL2104391", "insulin detemir"⟩
def insulinIcodec : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL4594581", "insulin icodec"⟩
def rosiglitazone : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL121", "rosiglitazone"⟩
def pioglitazone : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL595", "pioglitazone"⟩
def metformin : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1431", "metformin"⟩
def bromocriptine : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL493", "bromocriptine"⟩
def colesevelam : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL6068331", "colesevelam"⟩
def g_gck : Entity .gene := ⟨"HGNC:4195", "GCK"⟩

end BioLean.Diseases.Type2Diabetes
