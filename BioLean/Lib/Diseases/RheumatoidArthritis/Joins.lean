import BioLean.Lib.Diseases.RheumatoidArthritis.JoinStatements

/-! Rendered by `scripts/diseases/render_joins.py` from `data/evidence/rheumatoid_arthritis_join_links.json`. Do not edit by hand.
One derivation per checklist gene, treatment or symptom whose link has a statement (tasks G3.8, G3.13). -/

namespace BioLean.Diseases.RheumatoidArthritis
open Derivation

-- drug_tolmetin_arthralgia: a treatment stated directly on its target; the statement is the join.
-- drug_nabumetone_arthralgia: a treatment stated directly on its target; the statement is the join.
-- drug_oxaprozin_arthralgia: a treatment stated directly on its target; the statement is the join.
-- drug_celecoxib_arthralgia: a treatment stated directly on its target; the statement is the join.
-- drug_diclofenac_arthralgia: no statement, no join.
-- drug_fenoprofen_arthralgia: a treatment stated directly on its target; the statement is the join.
-- drug_naproxen_arthralgia: a treatment stated directly on its target; the statement is the join.
-- drug_sulindac_arthralgia: no statement, no join.
-- drug_meclofenamicAcid_arthralgia: no statement, no join.
-- drug_ibuprofen_arthralgia: a treatment stated directly on its target; the statement is the join.
-- drug_piroxicam_arthralgia: a treatment stated directly on its target; the statement is the join.
-- drug_ketoprofen_arthralgia: a treatment stated directly on its target; the statement is the join.
-- drug_meloxicam_arthralgia: no statement, no join.
-- drug_indomethacin_arthralgia: no statement, no join.
-- drug_etodolac_arthralgia: a treatment stated directly on its target; the statement is the join.
-- drug_valdecoxib_arthralgia: no statement, no join.
-- drug_diflunisal_arthralgia: a treatment stated directly on its target; the statement is the join.
-- drug_aceclofenac_arthralgia: a treatment stated directly on its target; the statement is the join.
-- drug_methylprednisoloneHemisuccinate_cytokineProduction: a treatment stated directly on its target; the statement is the join.
-- drug_dexamethasonePhosphoricAcid_cytokineProduction: a treatment stated directly on its target; the statement is the join.
-- drug_prednisolone_cytokineProduction: a treatment stated directly on its target; the statement is the join.
-- drug_methylprednisoloneAcetate_cytokineProduction: a treatment stated directly on its target; the statement is the join.
-- drug_triamcinoloneAcetonide_cytokineProduction: no statement, no join.
-- drug_cortisoneAcetate_cytokineProduction: no statement, no join.
-- drug_dexamethasone_cytokineProduction: a treatment stated directly on its target; the statement is the join.
-- drug_hydrocortisone_cytokineProduction: a treatment stated directly on its target; the statement is the join.
-- drug_prednisone_cytokineProduction: no statement, no join.
-- drug_methylprednisolone_cytokineProduction: no statement, no join.
-- drug_etanercept_cytokineSignalling: a treatment stated directly on its target; the statement is the join.
-- drug_adalimumab_cytokineSignalling: a treatment stated directly on its target; the statement is the join.
-- drug_infliximab_cytokineSignalling: a treatment stated directly on its target; the statement is the join.
-- drug_certolizumabPegol_cytokineSignalling: a treatment stated directly on its target; the statement is the join.
-- drug_golimumab_cytokineSignalling: a treatment stated directly on its target; the statement is the join.
-- drug_tocilizumab_cytokineSignalling: a treatment stated directly on its target; the statement is the join.
-- drug_sarilumab_cytokineSignalling: a treatment stated directly on its target; the statement is the join.
-- drug_anakinra_cytokineSignalling: a treatment stated directly on its target; the statement is the join.
-- drug_baricitinib_cytokineSignalling: a treatment stated directly on its target; the statement is the join.
-- drug_tofacitinib_cytokineSignalling: a treatment stated directly on its target; the statement is the join.
-- drug_filgotinib_cytokineSignalling: a treatment stated directly on its target; the statement is the join.
-- drug_upadacitinib_cytokineSignalling: a treatment stated directly on its target; the statement is the join.
-- drug_hydroxychloroquine_cytokineProduction: a treatment stated directly on its target; the statement is the join.
-- drug_methotrexate_cytokineProduction: a treatment stated directly on its target; the statement is the join.
-- drug_sulfasalazine_cytokineProduction: a treatment stated directly on its target; the statement is the join.
-- drug_auranofin_cytokineProduction: a treatment stated directly on its target; the statement is the join.
-- drug_abatacept_autoimmuneResponse: a treatment stated directly on its target; the statement is the join.
-- drug_leflunomide_autoimmuneResponse: a treatment stated directly on its target; the statement is the join.
-- drug_azathioprine_autoimmuneResponse: a treatment stated directly on its target; the statement is the join.
-- drug_cyclosporine_autoimmuneResponse: a treatment stated directly on its target; the statement is the join.
-- drug_rituximab_bCells: a treatment stated directly on its target; the statement is the join.
-- drug_penicillamine_rheumatoidFactor: no statement, no join.
def join_gene_PTPN22_autoimmuneResponse : Derivation (.effect g_ptpn22 .neg (.phenotype s_autoimmuneResponse)) := lit gene_PTPN22_autoimmuneResponse
def join_gene_CTLA4_autoimmuneResponse : Derivation (.effect g_ctla4 .neg (.phenotype s_autoimmuneResponse)) := lit gene_CTLA4_autoimmuneResponse
def join_gene_ETS1_autoimmuneResponse : Derivation (.effect g_ets1 .neg (.phenotype s_autoimmuneResponse)) := lit gene_ETS1_autoimmuneResponse
def join_gene_BACH2_autoimmuneResponse : Derivation (.effect g_bach2 .neg (.phenotype s_autoimmuneResponse)) := lit gene_BACH2_autoimmuneResponse
def join_gene_STAT4_cytokineSignalling : Derivation (.effect g_stat4 .pos (.process s_jakSTATSignaling)) := lit gene_STAT4_cytokineSignalling
def join_gene_IL6R_cytokineSignalling : Derivation (.effect g_il6r .pos (.process s_jakSTATSignaling)) := lit gene_IL6R_cytokineSignalling
def join_gene_TYK2_cytokineSignalling : Derivation (.effect g_tyk2 .pos (.process s_jakSTATSignaling)) := lit gene_TYK2_cytokineSignalling
def join_gene_TNFAIP3_nfkb : Derivation (.effect g_tnfaip3 .neg (.phenotype s_nfBActivation)) := lit gene_TNFAIP3_nfkb
-- gene_REL_nfkb: no statement, no join.
def join_gene_PADI4_nets : Derivation (.effect g_padi4 .pos (.phenotype s_neutrophilExtracellularTrapFormation)) := lit gene_PADI4_nets
def join_gene_PADI2_mucosa : Derivation (.effect g_padi2 .pos (.phenotype s_mucosalOriginsAndDysbiosis)) := lit gene_PADI2_mucosa
def join_gene_IRF4_bCells : Derivation (.effect g_irf4 .pos (.phenotype s_bCellAndPlasmaCellResponses)) := lit gene_IRF4_bCells
def join_gene_IL12B_cytokines : Derivation (.effect g_il12b .pos (.process s_inflammatoryCytokineProduction)) := lit gene_IL12B_cytokines
def join_gene_IL23R_cytokines : Derivation (.effect g_il23r .pos (.process s_inflammatoryCytokineProduction)) := lit gene_IL23R_cytokines
def join_gene_IL12RB2_cytokines : Derivation (.effect g_il12rb2 .pos (.process s_inflammatoryCytokineProduction)) := lit gene_IL12RB2_cytokines
def join_gene_GATA3_cytokines : Derivation (.effect g_gata3 .pos (.process s_inflammatoryCytokineProduction)) := lit gene_GATA3_cytokines
def join_gene_IRF5_cytokines : Derivation (.effect g_irf5 .pos (.process s_inflammatoryCytokineProduction)) := lit gene_IRF5_cytokines
def join_gene_TNFSF4_cytokines : Derivation (.effect g_tnfsf4 .pos (.process s_inflammatoryCytokineProduction)) := lit gene_TNFSF4_cytokines
def join_gene_CCN4_cytokines : Derivation (.effect g_ccn4 .pos (.process s_inflammatoryCytokineProduction)) := lit gene_CCN4_cytokines
def join_gene_ICOS_autoimmuneResponse : Derivation (.effect g_icos .pos (.phenotype s_autoimmuneResponse)) := lit gene_ICOS_autoimmuneResponse
def join_gene_NFKBIA_nfkb : Derivation (.effect g_nfkbia .neg (.phenotype s_nfBActivation)) := lit gene_NFKBIA_nfkb
def join_gene_EOMES_cytokines : Derivation (.effect g_eomes .pos (.process s_inflammatoryCytokineProduction)) := lit gene_EOMES_cytokines
def join_gene_AIRE_autoimmuneResponse : Derivation (.effect g_aire .neg (.phenotype s_autoimmuneResponse)) := lit gene_AIRE_autoimmuneResponse
def join_gene_CCR6_autoimmuneResponse : Derivation (.effect g_ccr6 .pos (.phenotype s_autoimmuneResponse)) := lit gene_CCR6_autoimmuneResponse
def join_gene_FCGR2A_cytokines : Derivation (.effect g_fcgr2a .pos (.process s_inflammatoryCytokineProduction)) := lit gene_FCGR2A_cytokines
def join_gene_IL13_cytokines : Derivation (.effect g_il13 .neg (.process s_inflammatoryCytokineProduction)) := lit gene_IL13_cytokines
def join_gene_MACIR_cytokines : Derivation (.effect g_macir .neg (.process s_inflammatoryCytokineProduction)) := lit gene_MACIR_cytokines
def join_gene_PTPN2_cytokineSignalling : Derivation (.effect g_ptpn2 .neg (.process s_jakSTATSignaling)) := lit gene_PTPN2_cytokineSignalling
def join_gene_TRAF3IP2_cytokines : Derivation (.effect g_traf3ip2 .pos (.process s_inflammatoryCytokineProduction)) := lit gene_TRAF3IP2_cytokines
def join_gene_RUNX1_cytokines : Derivation (.effect g_runx1 .pos (.process s_inflammatoryCytokineProduction)) := lit gene_RUNX1_cytokines
def join_gene_IL12B_autoimmuneResponse : Derivation (.effect g_il12b .pos (.phenotype s_autoimmuneResponse)) := lit gene_IL12B_autoimmuneResponse
def join_gene_IL23R_autoimmuneResponse : Derivation (.effect g_il23r .pos (.phenotype s_autoimmuneResponse)) := lit gene_IL23R_autoimmuneResponse
def join_gene_REL_cytokines : Derivation (.effect g_rel .pos (.process s_inflammatoryCytokineProduction)) := lit gene_REL_cytokines
def join_gene_ETS1_bCells : Derivation (.effect g_ets1 .neg (.phenotype s_bCellAndPlasmaCellResponses)) := lit gene_ETS1_bCells
def join_gene_TNFRSF1A_nfkb : Derivation (.effect g_tnfrsf1a .pos (.phenotype s_nfBActivation)) := lit gene_TNFRSF1A_nfkb
def join_gene_CD40_nfkb : Derivation (.effect g_cd40 .pos (.phenotype s_nfBActivation)) := lit gene_CD40_nfkb
def join_gene_NFKBIE_nfkb : Derivation (.effect g_nfkbie .neg (.phenotype s_nfBActivation)) := lit gene_NFKBIE_nfkb
def join_gene_TNIP1_nfkb : Derivation (.effect g_tnip1 .neg (.phenotype s_nfBActivation)) := lit gene_TNIP1_nfkb
def join_gene_IFNGR2_cytokineSignalling : Derivation (.effect g_ifngr2 .pos (.process s_jakSTATSignaling)) := lit gene_IFNGR2_cytokineSignalling
def join_gene_IFNAR2_cytokineSignalling : Derivation (.effect g_ifnar2 .pos (.process s_jakSTATSignaling)) := lit gene_IFNAR2_cytokineSignalling
def join_gene_SH2B3_cytokineSignalling : Derivation (.effect g_sh2b3 .neg (.process s_jakSTATSignaling)) := lit gene_SH2B3_cytokineSignalling
def join_gene_IL2RA_autoimmuneResponse : Derivation (.effect g_il2ra .neg (.phenotype s_autoimmuneResponse)) := lit gene_IL2RA_autoimmuneResponse
def join_gene_BCL2L11_autoimmuneResponse : Derivation (.effect g_bcl2l11 .neg (.phenotype s_autoimmuneResponse)) := lit gene_BCL2L11_autoimmuneResponse
def join_gene_TAGAP_autoimmuneResponse : Derivation (.effect g_tagap .pos (.phenotype s_autoimmuneResponse)) := lit gene_TAGAP_autoimmuneResponse
def join_gene_UBASH3A_autoimmuneResponse : Derivation (.effect g_ubash3a .neg (.phenotype s_autoimmuneResponse)) := lit gene_UBASH3A_autoimmuneResponse
def join_gene_CD226_autoimmuneResponse : Derivation (.effect g_cd226 .pos (.phenotype s_autoimmuneResponse)) := lit gene_CD226_autoimmuneResponse
def join_gene_BLK_bCellResponses : Derivation (.effect g_blk .pos (.phenotype s_bCellAndPlasmaCellResponses)) := lit gene_BLK_bCellResponses
def join_gene_BLK_autoimmuneResponse : Derivation (.effect g_blk .neg (.phenotype s_autoimmuneResponse)) := lit gene_BLK_autoimmuneResponse
def join_gene_PLCL2_bCellResponses : Derivation (.effect g_plcl2 .neg (.phenotype s_bCellAndPlasmaCellResponses)) := lit gene_PLCL2_bCellResponses
def join_gene_TNFSF15_cytokineProduction : Derivation (.effect g_tnfsf15 .pos (.process s_inflammatoryCytokineProduction)) := lit gene_TNFSF15_cytokineProduction
def join_gene_CCL21_cytokineProduction : Derivation (.effect g_ccl21 .pos (.process s_inflammatoryCytokineProduction)) := lit gene_CCL21_cytokineProduction
def join_gene_NCF2_netFormation : Derivation (.effect g_ncf2 .pos (.phenotype s_neutrophilExtracellularTrapFormation)) := lit gene_NCF2_netFormation
def join_gene_LBH_synovialHyperplasia : Derivation (.effect g_lbh .neg (.phenotype s_synovialHyperplasia)) := lit gene_LBH_synovialHyperplasia
-- gene_CLNK_autoimmuneResponse: no statement, no join.
def join_gene_RASGRP1_autoimmuneResponse : Derivation (.effect g_rasgrp1 .neg (.phenotype s_autoimmuneResponse)) := lit gene_RASGRP1_autoimmuneResponse
def join_gene_CD83_autoimmuneResponse : Derivation (.effect g_cd83 .neg (.phenotype s_autoimmuneResponse)) := lit gene_CD83_autoimmuneResponse
def join_gene_FCRL3_autoimmuneResponse : Derivation (.effect g_fcrl3 .pos (.phenotype s_autoimmuneResponse)) := lit gene_FCRL3_autoimmuneResponse
def join_gene_FLT3_cytokines : Derivation (.effect g_flt3 .neg (.process s_inflammatoryCytokineProduction)) := lit gene_FLT3_cytokines
def join_gene_ANKRD55_autoimmuneResponse : Derivation (.effect g_ankrd55 .pos (.phenotype s_autoimmuneResponse)) := lit gene_ANKRD55_autoimmuneResponse
def join_gene_SPRED2_cytokines : Derivation (.effect g_spred2 .neg (.process s_inflammatoryCytokineProduction)) := lit gene_SPRED2_cytokines
def join_gene_ARID5B_cytokines : Derivation (.effect g_arid5b .neg (.process s_inflammatoryCytokineProduction)) := lit gene_ARID5B_cytokines
def join_gene_MACIR_cartilageAndBoneDestruction : Derivation (.effect g_macir .neg (.phenotype s_cartilageAndBoneDestruction)) := lit gene_MACIR_cartilageAndBoneDestruction

end BioLean.Diseases.RheumatoidArthritis
