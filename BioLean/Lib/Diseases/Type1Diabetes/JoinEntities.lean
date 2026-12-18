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

end BioLean.Diseases.Type1Diabetes
