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

-- G3.17a: checklist genes placed on a step by curated GO (the skeleton has TCF7L2, PPARG, KCNJ11, SLC30A8).
def g_abcc8 : Entity .gene := ⟨"HGNC:59", "ABCC8"⟩
def g_acsl1 : Entity .gene := ⟨"HGNC:3569", "ACSL1"⟩
def g_adcy5 : Entity .gene := ⟨"HGNC:236", "ADCY5"⟩
def g_akt2 : Entity .gene := ⟨"HGNC:392", "AKT2"⟩
def g_enpp1 : Entity .gene := ⟨"HGNC:3356", "ENPP1"⟩
def g_fbxw7 : Entity .gene := ⟨"HGNC:16712", "FBXW7"⟩
def g_fgfr4 : Entity .gene := ⟨"HGNC:3691", "FGFR4"⟩
def g_gckr : Entity .gene := ⟨"HGNC:4196", "GCKR"⟩
def g_grb10 : Entity .gene := ⟨"HGNC:4564", "GRB10"⟩
def g_grb14 : Entity .gene := ⟨"HGNC:4565", "GRB14"⟩
def g_hnf1a : Entity .gene := ⟨"HGNC:11621", "HNF1A"⟩
def g_hnf4a : Entity .gene := ⟨"HGNC:5024", "HNF4A"⟩
def g_igf1r : Entity .gene := ⟨"HGNC:5465", "IGF1R"⟩
def g_il12b : Entity .gene := ⟨"HGNC:5970", "IL12B"⟩
def g_inhbb : Entity .gene := ⟨"HGNC:6067", "INHBB"⟩
def g_ins : Entity .gene := ⟨"HGNC:6081", "INS"⟩
def g_irs1 : Entity .gene := ⟨"HGNC:6125", "IRS1"⟩
def g_irs2 : Entity .gene := ⟨"HGNC:6126", "IRS2"⟩
def g_lepr : Entity .gene := ⟨"HGNC:6554", "LEPR"⟩
def g_lpl : Entity .gene := ⟨"HGNC:6677", "LPL"⟩
def g_mtnr1b : Entity .gene := ⟨"HGNC:7464", "MTNR1B"⟩
def g_nkx61 : Entity .gene := ⟨"HGNC:7839", "NKX6-1"⟩
def g_pde3a : Entity .gene := ⟨"HGNC:8778", "PDE3A"⟩
def g_pgm1 : Entity .gene := ⟨"HGNC:8905", "PGM1"⟩
def g_pim3 : Entity .gene := ⟨"HGNC:19310", "PIM3"⟩
def g_pnpla3 : Entity .gene := ⟨"HGNC:18590", "PNPLA3"⟩
def g_ptpn22 : Entity .gene := ⟨"HGNC:9652", "PTPN22"⟩
def g_rfx6 : Entity .gene := ⟨"HGNC:21478", "RFX6"⟩
def g_vps13c : Entity .gene := ⟨"HGNC:23594", "VPS13C"⟩
def g_wfs1 : Entity .gene := ⟨"HGNC:12762", "WFS1"⟩
def g_wipi1 : Entity .gene := ⟨"HGNC:25471", "WIPI1"⟩
-- G3.17n: three genes curated GO misses but the other routes place (IEA GO, Reactome, GO-CAM).
def g_slc2a2 : Entity .gene := ⟨"HGNC:11006", "SLC2A2"⟩
def g_hnf1b : Entity .gene := ⟨"HGNC:11630", "HNF1B"⟩
def g_glp1r : Entity .gene := ⟨"HGNC:4324", "GLP1R"⟩
-- G3.21a-d-i-t-a-b: two genes placed through their mouse ortholog's MGI rows (Acvr1c, Mc4r).
def g_acvr1c : Entity .gene := ⟨"HGNC:18123", "ACVR1C"⟩
def g_mc4r : Entity .gene := ⟨"HGNC:6932", "MC4R"⟩

end BioLean.Diseases.Type2Diabetes
