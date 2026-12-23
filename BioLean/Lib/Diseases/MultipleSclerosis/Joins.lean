import BioLean.Lib.Diseases.MultipleSclerosis.JoinStatements

/-! Rendered by `scripts/diseases/render_joins.py` from `data/evidence/multiple_sclerosis_join_links.json`. Do not edit by hand.
One derivation per checklist gene, treatment or symptom whose link has a statement (tasks G3.8, G3.13). -/

namespace BioLean.Diseases.MultipleSclerosis
open Derivation

def join_gene_CBLB_th1Th17MediatedNeuroinflammation : Derivation (.effect g_cblb .neg (.phenotype s_th1Th17MediatedNeuroinflammation)) := lit gene_CBLB_th1Th17MediatedNeuroinflammation
def join_gene_CD40_th1Th17MediatedNeuroinflammation : Derivation (.effect g_cd40 .pos (.phenotype s_th1Th17MediatedNeuroinflammation)) := lit gene_CD40_th1Th17MediatedNeuroinflammation
def join_gene_CD5_th1Th17MediatedNeuroinflammation : Derivation (.effect g_cd5 .pos (.phenotype s_th1Th17MediatedNeuroinflammation)) := lit gene_CD5_th1Th17MediatedNeuroinflammation
-- gene_CD86_demyelination: no statement, no join.
def join_gene_GATA3_demyelination : Derivation (.effect g_gata3 .pos (.phenotype s_demyelination)) := lit gene_GATA3_demyelination
def join_gene_IL12A_th1Th17MediatedNeuroinflammation : Derivation (.effect g_il12a .neg (.phenotype s_th1Th17MediatedNeuroinflammation)) := lit gene_IL12A_th1Th17MediatedNeuroinflammation
-- gene_IL2RA_demyelination: no statement, no join.
def join_gene_IL7R_demyelination : Derivation (.effect g_il7r .pos (.phenotype s_demyelination)) := lit gene_IL7R_demyelination
def join_gene_TNFSF14_demyelination : Derivation (.effect g_tnfsf14 .pos (.phenotype s_demyelination)) := lit gene_TNFSF14_demyelination
def join_gene_TAGAP_th1Th17MediatedNeuroinflammation : Derivation (.effect g_tagap .pos (.phenotype s_th1Th17MediatedNeuroinflammation)) := lit gene_TAGAP_th1Th17MediatedNeuroinflammation
def join_gene_BACH2_th1Th17MediatedNeuroinflammation : Derivation (.effect g_bach2 .neg (.phenotype s_th1Th17MediatedNeuroinflammation)) := lit gene_BACH2_th1Th17MediatedNeuroinflammation
def join_gene_TNFRSF1A_inflammatoryLesions : Derivation (.effect g_tnfrsf1a .pos (.process s_inflammatoryLesions)) := lit gene_TNFRSF1A_inflammatoryLesions
-- drug_alemtuzumab_demyelination: a treatment stated directly on its target; the statement is the join.
-- drug_cladribine_demyelination: a treatment stated directly on its target; the statement is the join.
-- drug_corticotropin_demyelination: a treatment stated directly on its target; the statement is the join.
-- drug_daclizumab_demyelination: a treatment stated directly on its target; the statement is the join.
-- drug_dexamethasone_demyelination: no statement, no join.
-- drug_dimethylFumarate_demyelination: a treatment stated directly on its target; the statement is the join.
-- drug_diroximelFumarate_demyelination: a treatment stated directly on its target; the statement is the join.
-- drug_fingolimod_demyelination: a treatment stated directly on its target; the statement is the join.
-- drug_glatiramerAcetate_demyelination: a treatment stated directly on its target; the statement is the join.
-- drug_interferonBeta1a_demyelination: a treatment stated directly on its target; the statement is the join.
-- drug_interferonBeta1b_demyelination: a treatment stated directly on its target; the statement is the join.
-- drug_methylprednisolone_demyelination: a treatment stated directly on its target; the statement is the join.
-- drug_methylprednisoloneHemisuccinate_demyelination: a treatment stated directly on its target; the statement is the join.
-- drug_mitoxantrone_demyelination: a treatment stated directly on its target; the statement is the join.
-- drug_monomethylFumarate_demyelination: a treatment stated directly on its target; the statement is the join.
-- drug_natalizumab_demyelination: a treatment stated directly on its target; the statement is the join.
-- drug_ocrelizumab_demyelination: a treatment stated directly on its target; the statement is the join.
-- drug_ofatumumab_demyelination: a treatment stated directly on its target; the statement is the join.
-- drug_ozanimod_demyelination: a treatment stated directly on its target; the statement is the join.
-- drug_peginterferonBeta1a_demyelination: a treatment stated directly on its target; the statement is the join.
-- drug_ponesimod_demyelination: a treatment stated directly on its target; the statement is the join.
-- drug_prednisolone_demyelination: no statement, no join.
-- drug_prednisone_demyelination: a treatment stated directly on its target; the statement is the join.
-- drug_siponimod_demyelination: a treatment stated directly on its target; the statement is the join.
-- drug_teriflunomide_demyelination: a treatment stated directly on its target; the statement is the join.

end BioLean.Diseases.MultipleSclerosis
