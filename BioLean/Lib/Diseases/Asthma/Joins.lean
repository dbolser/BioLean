import BioLean.Lib.Diseases.Asthma.JoinStatements

/-! Rendered by `scripts/diseases/render_joins.py` from `data/evidence/asthma_join_links.json`. Do not edit by hand.
One derivation per checklist gene, treatment or symptom whose link has a statement (tasks G3.8, G3.13). -/

namespace BioLean.Diseases.Asthma
open Derivation

-- drug_albuterol_bronchoconstriction: a treatment stated directly on its target; the statement is the join.
-- drug_pirbuterol_bronchoconstriction: no statement, no join.
-- drug_formoterol_bronchoconstriction: a treatment stated directly on its target; the statement is the join.
-- drug_salmeterol_bronchoconstriction: a treatment stated directly on its target; the statement is the join.
-- drug_vilanterol_bronchoconstriction: a treatment stated directly on its target; the statement is the join.
-- drug_epinephrine_bronchoconstriction: a treatment stated directly on its target; the statement is the join.
-- drug_tiotropium_bronchoconstriction: a treatment stated directly on its target; the statement is the join.
-- drug_theophylline_bronchoconstriction: a treatment stated directly on its target; the statement is the join.
-- drug_montelukast_bronchoconstriction: a treatment stated directly on its target; the statement is the join.
-- drug_zileuton_bronchoconstriction: no statement, no join.
-- drug_cromolyn_bronchoconstriction: no statement, no join.
-- drug_methacholine_bronchoconstriction: a treatment stated directly on its target; the statement is the join.
-- drug_omalizumab_type2Response: a treatment stated directly on its target; the statement is the join.
-- drug_mepolizumab_type2Response: a treatment stated directly on its target; the statement is the join.
-- drug_reslizumab_type2Response: a treatment stated directly on its target; the statement is the join.
-- drug_benralizumab_type2Response: a treatment stated directly on its target; the statement is the join.
-- drug_dupilumab_type2Response: a treatment stated directly on its target; the statement is the join.
-- drug_tezepelumab_type2Response: a treatment stated directly on its target; the statement is the join.
-- drug_beclomethasoneDipropionate_airwayInflammation: no statement, no join.
-- drug_budesonide_airwayInflammation: a treatment stated directly on its target; the statement is the join.
-- drug_ciclesonide_airwayInflammation: no statement, no join.
-- drug_dexamethasone_airwayInflammation: a treatment stated directly on its target; the statement is the join.
-- drug_dexamethasonePhosphate_airwayInflammation: a treatment stated directly on its target; the statement is the join.
-- drug_flunisolide_airwayInflammation: no statement, no join.
-- drug_fluticasoneFuroate_airwayInflammation: no statement, no join.
-- drug_fluticasonePropionate_airwayInflammation: a treatment stated directly on its target; the statement is the join.
-- drug_hydrocortisone_airwayInflammation: no statement, no join.
-- drug_hydrocortisoneHemisuccinate_airwayInflammation: no statement, no join.
-- drug_methylprednisolone_airwayInflammation: a treatment stated directly on its target; the statement is the join.
-- drug_methylprednisoloneHemisuccinate_airwayInflammation: no statement, no join.
-- drug_mometasoneFuroate_airwayInflammation: no statement, no join.
-- drug_prednisolone_airwayInflammation: no statement, no join.
-- drug_prednisolonePhosphate_airwayInflammation: no statement, no join.
-- drug_prednisone_airwayInflammation: no statement, no join.
-- drug_triamcinoloneAcetonide_airwayInflammation: no statement, no join.
def join_gene_IL4_type2Response : Derivation (.effect g_il4 .pos (.phenotype s_type2ImmuneResponseTh2Signaling)) := lit gene_IL4_type2Response
def join_gene_IL13_type2Response : Derivation (.effect g_il13 .pos (.phenotype s_type2ImmuneResponseTh2Signaling)) := lit gene_IL13_type2Response
def join_gene_IL4R_type2Response : Derivation (.effect g_il4r .pos (.phenotype s_type2ImmuneResponseTh2Signaling)) := lit gene_IL4R_type2Response
def join_gene_STAT6_type2Response : Derivation (.effect g_stat6 .pos (.phenotype s_type2ImmuneResponseTh2Signaling)) := lit gene_STAT6_type2Response
def join_gene_IL5_type2Response : Derivation (.effect g_il5 .pos (.phenotype s_type2ImmuneResponseTh2Signaling)) := lit gene_IL5_type2Response
def join_gene_GATA3_type2Response : Derivation (.effect g_gata3 .pos (.phenotype s_type2ImmuneResponseTh2Signaling)) := lit gene_GATA3_type2Response
def join_gene_IRF4_type2Response : Derivation (.effect g_irf4 .pos (.phenotype s_type2ImmuneResponseTh2Signaling)) := lit gene_IRF4_type2Response
def join_gene_TNFSF4_type2Response : Derivation (.effect g_tnfsf4 .pos (.phenotype s_type2ImmuneResponseTh2Signaling)) := lit gene_TNFSF4_type2Response
def join_gene_IL33_type2Response : Derivation (.effect g_il33 .pos (.phenotype s_type2ImmuneResponseTh2Signaling)) := lit gene_IL33_type2Response
def join_gene_CD28_type2Response : Derivation (.effect g_cd28 .pos (.phenotype s_type2ImmuneResponseTh2Signaling)) := lit gene_CD28_type2Response
def join_gene_FCER1G_type2Response : Derivation (.effect g_fcer1g .pos (.phenotype s_type2ImmuneResponseTh2Signaling)) := lit gene_FCER1G_type2Response
def join_gene_PRKCQ_type2Response : Derivation (.effect g_prkcq .pos (.phenotype s_type2ImmuneResponseTh2Signaling)) := lit gene_PRKCQ_type2Response
def join_gene_RORA_type2Response : Derivation (.effect g_rora .pos (.phenotype s_type2ImmuneResponseTh2Signaling)) := lit gene_RORA_type2Response
def join_gene_NOD2_type2Response : Derivation (.effect g_nod2 .pos (.phenotype s_type2ImmuneResponseTh2Signaling)) := lit gene_NOD2_type2Response
def join_gene_IL6_type2Response : Derivation (.effect g_il6 .pos (.phenotype s_type2ImmuneResponseTh2Signaling)) := lit gene_IL6_type2Response
def join_gene_TBX21_type2Response : Derivation (.effect g_tbx21 .neg (.phenotype s_type2ImmuneResponseTh2Signaling)) := lit gene_TBX21_type2Response
def join_gene_PTPRC_type2Response : Derivation (.effect g_ptprc .neg (.phenotype s_type2ImmuneResponseTh2Signaling)) := lit gene_PTPRC_type2Response
def join_gene_ADORA1_bronchoconstriction : Derivation (.effect g_adora1 .pos (.process s_bronchoconstriction)) := lit gene_ADORA1_bronchoconstriction
-- gene_TPCN2_bronchoconstriction: no statement, no join.
-- gene_IL2RA_airwayInflammation: no statement, no join.
-- gene_IL18R1_airwayInflammation: no statement, no join.
def join_gene_APOE_airwayInflammation : Derivation (.effect g_apoe .neg (.phenotype s_airwayInflammation)) := lit gene_APOE_airwayInflammation
def join_gene_SHARPIN_airwayInflammation : Derivation (.effect g_sharpin .neg (.phenotype s_airwayInflammation)) := lit gene_SHARPIN_airwayInflammation
-- gene_SLC39A8_airwayInflammation: no statement, no join.
def join_gene_SMAD3_airwayRemodeling : Derivation (.effect g_smad3 .pos (.process s_airwayRemodeling)) := lit gene_SMAD3_airwayRemodeling
def join_gene_PPARG_airwayRemodeling : Derivation (.effect g_pparg .neg (.process s_airwayRemodeling)) := lit gene_PPARG_airwayRemodeling
-- gene_IL2_airwayRemodeling: no statement, no join.
-- gene_HDAC7_deacetylation: no statement, no join.
def join_gene_CDHR3_rhinovirusWheeze : Derivation (.effect g_cdhr3 .pos (.phenotype s_earlyLifeRhinovirusWheezingIllnessAndAsthmaInception)) := lit gene_CDHR3_rhinovirusWheeze
def join_gene_IRF1_rhinovirusWheeze : Derivation (.effect g_irf1 .neg (.phenotype s_earlyLifeRhinovirusWheezingIllnessAndAsthmaInception)) := lit gene_IRF1_rhinovirusWheeze
def join_gene_TRAF3_rhinovirusWheeze : Derivation (.effect g_traf3 .neg (.phenotype s_earlyLifeRhinovirusWheezingIllnessAndAsthmaInception)) := lit gene_TRAF3_rhinovirusWheeze
-- gene_RUNX1_airwayRemodeling: no statement, no join.
def join_gene_IL2_type2Response : Derivation (.effect g_il2 .pos (.phenotype s_type2ImmuneResponseTh2Signaling)) := lit gene_IL2_type2Response
def join_gene_RUNX1_type2Response : Derivation (.effect g_runx1 .neg (.phenotype s_type2ImmuneResponseTh2Signaling)) := lit gene_RUNX1_type2Response
def join_gene_TNFRSF11A_airwayRemodeling : Derivation (.effect g_tnfrsf11a .pos (.process s_airwayRemodeling)) := lit gene_TNFRSF11A_airwayRemodeling
def join_gene_NDFIP1_type2Response : Derivation (.effect g_ndfip1 .neg (.phenotype s_type2ImmuneResponseTh2Signaling)) := lit gene_NDFIP1_type2Response
def join_gene_TSLP_type2Response : Derivation (.effect g_tslp .pos (.phenotype s_type2ImmuneResponseTh2Signaling)) := lit gene_TSLP_type2Response
def join_gene_IL33R_type2Response : Derivation (.effect g_il33r .pos (.phenotype s_type2ImmuneResponseTh2Signaling)) := lit gene_IL33R_type2Response
def join_gene_BACH2_type2Response : Derivation (.effect g_bach2 .neg (.phenotype s_type2ImmuneResponseTh2Signaling)) := lit gene_BACH2_type2Response
def join_gene_RUNX3_type2Response : Derivation (.effect g_runx3 .neg (.phenotype s_type2ImmuneResponseTh2Signaling)) := lit gene_RUNX3_type2Response
def join_gene_GSDMB_airwayRemodeling : Derivation (.effect g_gsdmb .pos (.process s_airwayRemodeling)) := lit gene_GSDMB_airwayRemodeling
def join_gene_ALOX15_mucusOverproduction : Derivation (.effect g_alox15 .pos (.process s_mucusOverproduction)) := lit gene_ALOX15_mucusOverproduction

end BioLean.Diseases.Asthma
