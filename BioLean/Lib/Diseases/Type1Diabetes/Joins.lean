import BioLean.Lib.Diseases.Type1Diabetes.JoinStatements

/-! Rendered by `scripts/diseases/render_joins.py` from `data/evidence/type_1_diabetes_join_links.json`. Do not edit by hand.
One derivation per checklist gene, treatment or symptom whose link has a statement (tasks G3.8, G3.13). -/

namespace BioLean.Diseases.Type1Diabetes
open Derivation

def join_gene_CTSH_autoimmuneDestructionOfBetaCells : Derivation (.effect g_ctsh .neg (.phenotype s_autoimmuneDestructionOfBetaCells)) := lit gene_CTSH_autoimmuneDestructionOfBetaCells
def join_gene_IFIH1_interferonDrivenBetaCellResponse : Derivation (.effect g_ifih1 .pos (.phenotype s_interferonDrivenBetaCellResponse)) := lit gene_IFIH1_interferonDrivenBetaCellResponse
def join_gene_IL10_autoimmuneDestructionOfBetaCells : Derivation (.effect g_il10 .neg (.phenotype s_autoimmuneDestructionOfBetaCells)) := lit gene_IL10_autoimmuneDestructionOfBetaCells
def join_gene_PTPN2_interferonDrivenBetaCellResponse : Derivation (.effect g_ptpn2 .neg (.phenotype s_interferonDrivenBetaCellResponse)) := lit gene_PTPN2_interferonDrivenBetaCellResponse
def join_gene_TYK2_interferonDrivenBetaCellResponse : Derivation (.effect g_tyk2 .pos (.phenotype s_interferonDrivenBetaCellResponse)) := lit gene_TYK2_interferonDrivenBetaCellResponse
-- drug_insulinGlargine_insulinDeficiency: a treatment stated directly on its target; the statement is the join.
-- drug_insulinDetemir_insulinDeficiency: a treatment stated directly on its target; the statement is the join.
-- drug_insulinIcodec_insulinDeficiency: a treatment stated directly on its target; the statement is the join.
-- drug_teplizumab_autoimmuneDestruction: a treatment stated directly on its target; the statement is the join.
-- drug_sotagliflozin_hyperglycemia: a treatment stated directly on its target; the statement is the join.
-- drug_dasiglucagon_hyperglycemia: a treatment stated directly on its target; the statement is the join.
def join_gene_HNF1A_hyperglycemia : Derivation (.effect g_hnf1a .neg (.phenotype s_hyperglycemia)) := lit gene_HNF1A_hyperglycemia
def join_gene_GLIS3_hyperglycemia : Derivation (.effect g_glis3 .neg (.phenotype s_hyperglycemia)) := lit gene_GLIS3_hyperglycemia
def join_gene_TCF7L2_hyperglycemia : Derivation (.effect g_tcf7l2 .neg (.phenotype s_hyperglycemia)) := lit gene_TCF7L2_hyperglycemia
def join_gene_UBASH3A_autoimmuneDestructionOfBetaCells : Derivation (.effect g_ubash3a .neg (.phenotype s_autoimmuneDestructionOfBetaCells)) := lit gene_UBASH3A_autoimmuneDestructionOfBetaCells
def join_gene_CD226_autoimmuneDestructionOfBetaCells : Derivation (.effect g_cd226 .pos (.phenotype s_autoimmuneDestructionOfBetaCells)) := lit gene_CD226_autoimmuneDestructionOfBetaCells
def join_gene_SH2B3_autoimmuneDestructionOfBetaCells : Derivation (.effect g_sh2b3 .neg (.phenotype s_autoimmuneDestructionOfBetaCells)) := lit gene_SH2B3_autoimmuneDestructionOfBetaCells
def join_gene_ICOS_autoimmuneDestructionOfBetaCells : Derivation (.effect g_icos .pos (.phenotype s_autoimmuneDestructionOfBetaCells)) := lit gene_ICOS_autoimmuneDestructionOfBetaCells
def join_gene_CTLA4_autoimmuneDestructionOfBetaCells : Derivation (.effect g_ctla4 .neg (.phenotype s_autoimmuneDestructionOfBetaCells)) := lit gene_CTLA4_autoimmuneDestructionOfBetaCells
def join_gene_INS_hyperglycemia : Derivation (.effect g_ins .neg (.phenotype s_hyperglycemia)) := lit gene_INS_hyperglycemia
def join_gene_IL2RA_autoimmuneDestructionOfBetaCells : Derivation (.effect g_il2ra .neg (.phenotype s_autoimmuneDestructionOfBetaCells)) := lit gene_IL2RA_autoimmuneDestructionOfBetaCells
-- gene_BACH2_autoimmuneDestructionOfBetaCells: no statement, no join.
def join_gene_GATA3_autoimmuneDestructionOfBetaCells : Derivation (.effect g_gata3 .neg (.phenotype s_autoimmuneDestructionOfBetaCells)) := lit gene_GATA3_autoimmuneDestructionOfBetaCells
def join_gene_SIRPG_autoimmuneDestructionOfBetaCells : Derivation (.effect g_sirpg .neg (.phenotype s_autoimmuneDestructionOfBetaCells)) := lit gene_SIRPG_autoimmuneDestructionOfBetaCells
def join_gene_FTO_persistentLowGradeIsletEnteroviralInfection : Derivation (.effect g_fto .pos (.phenotype s_persistentLowGradeIsletEnteroviralInfection)) := lit gene_FTO_persistentLowGradeIsletEnteroviralInfection

end BioLean.Diseases.Type1Diabetes
