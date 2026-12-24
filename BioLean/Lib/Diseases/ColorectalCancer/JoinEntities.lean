import BioLean
import BioLean.Lib.Diseases.ColorectalCancer
import BioLean.Lib.Diseases.ColorectalCancer.SymptomEntities

/-!
# Entities for joining colorectal cancer's checklist items to its model (task G3.17m)

One entity per linked checklist gene or drug the DisMech skeleton lacks, for
`data/evidence/colorectal_cancer_join_links.json`. Steps, symptoms and the skeleton's genes come from
`BioLean/Lib/Diseases/ColorectalCancer.lean`; the hand step `s_mismatchRepair` from `SymptomEntities.lean`.
-/

namespace BioLean.Diseases.ColorectalCancer

-- Checklist genes placed on a step by curated GO (scripts/diseases/gene_steps.py links).
def g_amer1 : Entity .gene := ⟨"HGNC:26837", "AMER1"⟩
def g_axin2 : Entity .gene := ⟨"HGNC:904", "AXIN2"⟩
def g_bmp2 : Entity .gene := ⟨"HGNC:1069", "BMP2"⟩
def g_bmp4 : Entity .gene := ⟨"HGNC:1071", "BMP4"⟩
def g_brca1 : Entity .gene := ⟨"HGNC:1100", "BRCA1"⟩
def g_ctnnb1 : Entity .gene := ⟨"HGNC:2514", "CTNNB1"⟩
def g_dusp10 : Entity .gene := ⟨"HGNC:3065", "DUSP10"⟩
def g_ep300 : Entity .gene := ⟨"HGNC:3373", "EP300"⟩
def g_erbb2 : Entity .gene := ⟨"HGNC:3430", "ERBB2"⟩
def g_fbxo11 : Entity .gene := ⟨"HGNC:13590", "FBXO11"⟩
def g_fgfr2 : Entity .gene := ⟨"HGNC:3689", "FGFR2"⟩
def g_fgfr3 : Entity .gene := ⟨"HGNC:3690", "FGFR3"⟩
def g_flcn : Entity .gene := ⟨"HGNC:27310", "FLCN"⟩
def g_nras : Entity .gene := ⟨"HGNC:7989", "NRAS"⟩
def g_pik3ca : Entity .gene := ⟨"HGNC:8975", "PIK3CA"⟩
def g_ptger4 : Entity .gene := ⟨"HGNC:9596", "PTGER4"⟩
def g_sh2b3 : Entity .gene := ⟨"HGNC:29605", "SH2B3"⟩
def g_smad4 : Entity .gene := ⟨"HGNC:6770", "SMAD4"⟩
def g_smad7 : Entity .gene := ⟨"HGNC:6773", "SMAD7"⟩
def g_tgfbr2 : Entity .gene := ⟨"HGNC:11773", "TGFBR2"⟩
def g_tp53 : Entity .gene := ⟨"HGNC:11998", "TP53"⟩

-- Checklist treatments placed on a step by ChEMBL mechanism (data/diseases/joins/chembl_target_steps.tsv, G3.21a).
-- Anti-angiogenics (VEGF/VEGFR) on the angiogenesis step; anti-EGFR and BRAF inhibitors on the WNT/RAS step.
def bevacizumab : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1201583", "bevacizumab"⟩
def aflibercept : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1742982", "aflibercept"⟩
def fruquintinib : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL4303214", "fruquintinib"⟩
def regorafenib : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1946170", "regorafenib"⟩
def cetuximab : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1201577", "cetuximab"⟩
def panitumumab : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1201827", "panitumumab"⟩
def encorafenib : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL3301612", "encorafenib"⟩

-- Checklist genes placed on a step by curated GO (scripts/diseases/gene_steps.py links).
def g_mlh1 : Entity .gene := ⟨"HGNC:7127", "MLH1"⟩
def g_mlh3 : Entity .gene := ⟨"HGNC:7128", "MLH3"⟩
def g_msh2 : Entity .gene := ⟨"HGNC:7325", "MSH2"⟩
def g_msh6 : Entity .gene := ⟨"HGNC:7329", "MSH6"⟩
def g_pms2 : Entity .gene := ⟨"HGNC:9122", "PMS2"⟩
def g_mutyh : Entity .gene := ⟨"HGNC:7527", "MUTYH"⟩
def g_pole : Entity .gene := ⟨"HGNC:9177", "POLE"⟩
def g_pold1 : Entity .gene := ⟨"HGNC:9175", "POLD1"⟩

-- EPCAM placed by hand on hand step H1 (Mismatch Repair): a 3' EPCAM deletion silences MSH2 (G3.26-j-a-a).
def g_epcam : Entity .gene := ⟨"HGNC:11529", "EPCAM"⟩

end BioLean.Diseases.ColorectalCancer
