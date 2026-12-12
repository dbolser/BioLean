import BioLean.Lib.Diseases.AtypicalHemolyticUremicSyndrome.JoinStatements

/-! Rendered by `scripts/diseases/render_joins.py` from `data/evidence/atypical_hemolytic_uremic_syndrome_join_links.json`. Do not edit by hand.
One derivation per checklist gene, treatment or symptom whose link has a statement (tasks G3.8, G3.13). -/

namespace BioLean.Diseases.AtypicalHemolyticUremicSyndrome
open Derivation

def join_gene_CFH_lossOfSurfaceComplementRegulation : Derivation (.effect g_cfh .pos (.process s_lossOfSurfaceComplementRegulation)) := lit gene_CFH_lossOfSurfaceComplementRegulation
def join_gene_CD46_lossOfSurfaceComplementRegulation : Derivation (.effect g_cd46 .pos (.process s_lossOfSurfaceComplementRegulation)) := lit gene_CD46_lossOfSurfaceComplementRegulation
def join_gene_CFI_lossOfSurfaceComplementRegulation : Derivation (.effect g_cfi .pos (.process s_lossOfSurfaceComplementRegulation)) := lit gene_CFI_lossOfSurfaceComplementRegulation
def join_gene_THBD_lossOfSurfaceComplementRegulation : Derivation (.effect g_thbd .pos (.process s_lossOfSurfaceComplementRegulation)) := lit gene_THBD_lossOfSurfaceComplementRegulation
def join_gene_CFB_gainOfFunctionC3ConvertaseActivity : Derivation (.effect g_cfb .pos (.process s_gainOfFunctionC3ConvertaseActivity)) := lit gene_CFB_gainOfFunctionC3ConvertaseActivity
def join_gene_C3_gainOfFunctionC3ConvertaseActivity : Derivation (.effect g_c3 .pos (.process s_gainOfFunctionC3ConvertaseActivity)) := lit gene_C3_gainOfFunctionC3ConvertaseActivity
def join_gene_DGKE_dgkeLossAndProthromboticEndothelialSignaling : Derivation (.effect g_dgke .pos (.activity s_dgkeLossAndProthromboticEndothelialSignaling)) := lit gene_DGKE_dgkeLossAndProthromboticEndothelialSignaling
-- drug_eculizumab_macMediatedEndothelialActivation: a treatment stated directly on its target; the statement is the join.

end BioLean.Diseases.AtypicalHemolyticUremicSyndrome
