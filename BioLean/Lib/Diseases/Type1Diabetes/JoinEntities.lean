import BioLean
import BioLean.Lib.Diseases.Type1Diabetes

/-!
# Entities for joining type 1 diabetes's checklist items to its model (task G3.17m)

One entity per linked checklist gene or drug the DisMech skeleton lacks, for
`data/evidence/type_1_diabetes_join_links.json`. Steps, symptoms and the skeleton's genes come from
`BioLean/Lib/Diseases/Type1Diabetes.lean`.
-/

namespace BioLean.Diseases.Type1Diabetes

-- Checklist genes placed on a step by curated GO (scripts/diseases/gene_steps.py links).
def g_ctsh : Entity .gene := ⟨"HGNC:2535", "CTSH"⟩
def g_il10 : Entity .gene := ⟨"HGNC:5962", "IL10"⟩
def g_ptpn2 : Entity .gene := ⟨"HGNC:9650", "PTPN2"⟩

-- Checklist genes joined on step 8 (hyperglycemia) through an MGI knockout's phenotype, task G3.21a-d-i-t-d-b.
def g_hnf1a : Entity .gene := ⟨"HGNC:11621", "HNF1A"⟩
def g_glis3 : Entity .gene := ⟨"HGNC:28510", "GLIS3"⟩
def g_tcf7l2 : Entity .gene := ⟨"HGNC:11641", "TCF7L2"⟩

-- Checklist genes placed by hand on step 6 (autoimmune destruction of beta cells), task G3.17h-a-next-2-genes.
def g_ubash3a : Entity .gene := ⟨"HGNC:12462", "UBASH3A"⟩
def g_cd226 : Entity .gene := ⟨"HGNC:16961", "CD226"⟩
def g_sh2b3 : Entity .gene := ⟨"HGNC:29605", "SH2B3"⟩
def g_icos : Entity .gene := ⟨"HGNC:5351", "ICOS"⟩

-- IL2RA (HGNC:6008) is placed by hand on step 6 (autoimmune destruction of beta cells),
-- task G3.17h-a-next-2-genes-a; its entity g_il2ra comes from the skeleton (BioLean.Lib.Diseases.Type1Diabetes).

-- Checklist genes placed by hand on a step, task G3.17h-a-next-2-genes-b: GATA3 and SIRPG on step 6
-- (autoimmune destruction of beta cells), FTO on step 3 (persistent low-grade islet enteroviral infection).
def g_gata3 : Entity .gene := ⟨"HGNC:4172", "GATA3"⟩
def g_sirpg : Entity .gene := ⟨"HGNC:15757", "SIRPG"⟩
def g_fto : Entity .gene := ⟨"HGNC:24678", "FTO"⟩

-- Checklist treatments, step and sign from ChEMBL mechanism of action
-- (data/diseases/joins/type_1_diabetes_treatment_mechanisms.tsv), task G3.17h-a-next-2.
def insulinGlargine : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1201497", "insulin glargine"⟩
def insulinDetemir : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL2104391", "insulin detemir"⟩
def insulinIcodec : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL4594581", "insulin icodec"⟩
def teplizumab : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1743078", "teplizumab"⟩
def sotagliflozin : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL3039507", "sotagliflozin"⟩
def dasiglucagon : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL4650274", "dasiglucagon"⟩

end BioLean.Diseases.Type1Diabetes
