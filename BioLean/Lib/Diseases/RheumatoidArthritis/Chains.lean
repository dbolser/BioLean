import BioLean.Lib.Diseases.RheumatoidArthritis.StepStatements
import BioLean.Lib.Diseases.RheumatoidArthritis.SymptomStatements
import BioLean.Lib.Diseases.RheumatoidArthritis.JoinStatements

/-! Rendered by `scripts/diseases/render_step_chains.py` from `data/evidence/rheumatoid_arthritis_step_links.json`, `data/evidence/rheumatoid_arthritis_symptom_links.json`, `data/evidence/rheumatoid_arthritis_join_links.json`. Do not edit by hand.
Step-to-step statements (task G3.10c) chained onto the symptom and gene joins: one derivation per path
of stated links that ends at a symptom. -/

namespace BioLean.Diseases.RheumatoidArthritis
open Derivation

def chain_gene_LBH_synovialHyperplasia_synovium_jointSwelling :=
  viaPhenotype (lit gene_LBH_synovialHyperplasia) (lit synovium_jointSwelling)
def chain_step_lactate_hyperplasia_synovium_jointSwelling :=
  viaPhenotype (lit step_lactate_hyperplasia) (lit synovium_jointSwelling)
def chain_step_glycolysis_lactate_step_lactate_hyperplasia_synovium_jointSwelling :=
  viaPhenotype (lit step_glycolysis_lactate) (viaPhenotype (lit step_lactate_hyperplasia) (lit synovium_jointSwelling))
def chain_step_hypoxia_glycolysis_step_glycolysis_lactate_step_lactate_hyperplasia_synovium_jointSwelling :=
  viaProcess (lit step_hypoxia_glycolysis) (viaPhenotype (lit step_glycolysis_lactate) (viaPhenotype (lit step_lactate_hyperplasia) (lit synovium_jointSwelling)))
def chain_gene_IL12B_cytokines_cytokines_arthritis :=
  viaProcess (lit gene_IL12B_cytokines) (lit cytokines_arthritis)
def chain_gene_IL23R_cytokines_cytokines_arthritis :=
  viaProcess (lit gene_IL23R_cytokines) (lit cytokines_arthritis)
def chain_gene_IL12RB2_cytokines_cytokines_arthritis :=
  viaProcess (lit gene_IL12RB2_cytokines) (lit cytokines_arthritis)
def chain_gene_GATA3_cytokines_cytokines_arthritis :=
  viaProcess (lit gene_GATA3_cytokines) (lit cytokines_arthritis)
def chain_gene_IRF5_cytokines_cytokines_arthritis :=
  viaProcess (lit gene_IRF5_cytokines) (lit cytokines_arthritis)
def chain_gene_TNFSF4_cytokines_cytokines_arthritis :=
  viaProcess (lit gene_TNFSF4_cytokines) (lit cytokines_arthritis)
def chain_gene_CCN4_cytokines_cytokines_arthritis :=
  viaProcess (lit gene_CCN4_cytokines) (lit cytokines_arthritis)
def chain_gene_EOMES_cytokines_cytokines_arthritis :=
  viaProcess (lit gene_EOMES_cytokines) (lit cytokines_arthritis)
def chain_gene_FCGR2A_cytokines_cytokines_arthritis :=
  viaProcess (lit gene_FCGR2A_cytokines) (lit cytokines_arthritis)
def chain_gene_IL13_cytokines_cytokines_arthritis :=
  viaProcess (lit gene_IL13_cytokines) (lit cytokines_arthritis)
def chain_gene_MACIR_cytokines_cytokines_arthritis :=
  viaProcess (lit gene_MACIR_cytokines) (lit cytokines_arthritis)
def chain_gene_TRAF3IP2_cytokines_cytokines_arthritis :=
  viaProcess (lit gene_TRAF3IP2_cytokines) (lit cytokines_arthritis)
def chain_gene_RUNX1_cytokines_cytokines_arthritis :=
  viaProcess (lit gene_RUNX1_cytokines) (lit cytokines_arthritis)
def chain_gene_REL_cytokines_cytokines_arthritis :=
  viaProcess (lit gene_REL_cytokines) (lit cytokines_arthritis)
def chain_gene_TNFSF15_cytokineProduction_cytokines_arthritis :=
  viaProcess (lit gene_TNFSF15_cytokineProduction) (lit cytokines_arthritis)
def chain_gene_CCL21_cytokineProduction_cytokines_arthritis :=
  viaProcess (lit gene_CCL21_cytokineProduction) (lit cytokines_arthritis)
def chain_gene_FLT3_cytokines_cytokines_arthritis :=
  viaProcess (lit gene_FLT3_cytokines) (lit cytokines_arthritis)
def chain_gene_SPRED2_cytokines_cytokines_arthritis :=
  viaProcess (lit gene_SPRED2_cytokines) (lit cytokines_arthritis)
def chain_gene_ARID5B_cytokines_cytokines_arthritis :=
  viaProcess (lit gene_ARID5B_cytokines) (lit cytokines_arthritis)
def chain_step_glycolysis_cytokines_cytokines_arthritis :=
  viaProcess (lit step_glycolysis_cytokines) (lit cytokines_arthritis)
def chain_step_hypoxia_glycolysis_step_glycolysis_cytokines_cytokines_arthritis :=
  viaProcess (lit step_hypoxia_glycolysis) (viaProcess (lit step_glycolysis_cytokines) (lit cytokines_arthritis))
def chain_gene_MACIR_cartilageAndBoneDestruction_destruction_jointDeformity :=
  viaPhenotype (lit gene_MACIR_cartilageAndBoneDestruction) (lit destruction_jointDeformity)
def chain_step_lactate_destruction_destruction_jointDeformity :=
  viaPhenotype (lit step_lactate_destruction) (lit destruction_jointDeformity)
def chain_step_glycolysis_lactate_step_lactate_destruction_destruction_jointDeformity :=
  viaPhenotype (lit step_glycolysis_lactate) (viaPhenotype (lit step_lactate_destruction) (lit destruction_jointDeformity))
def chain_step_hypoxia_glycolysis_step_glycolysis_lactate_step_lactate_destruction_destruction_jointDeformity :=
  viaProcess (lit step_hypoxia_glycolysis) (viaPhenotype (lit step_glycolysis_lactate) (viaPhenotype (lit step_lactate_destruction) (lit destruction_jointDeformity)))
def chain_step_hyperplasia_destruction_destruction_jointDeformity :=
  viaPhenotype (lit step_hyperplasia_destruction) (lit destruction_jointDeformity)
def chain_gene_LBH_synovialHyperplasia_step_hyperplasia_destruction_destruction_jointDeformity :=
  viaPhenotype (lit gene_LBH_synovialHyperplasia) (viaPhenotype (lit step_hyperplasia_destruction) (lit destruction_jointDeformity))
def chain_step_lactate_hyperplasia_step_hyperplasia_destruction_destruction_jointDeformity :=
  viaPhenotype (lit step_lactate_hyperplasia) (viaPhenotype (lit step_hyperplasia_destruction) (lit destruction_jointDeformity))
def chain_step_glycolysis_lactate_step_lactate_hyperplasia_step_hyperplasia_destruction_destruction_jointDeformity :=
  viaPhenotype (lit step_glycolysis_lactate) (viaPhenotype (lit step_lactate_hyperplasia) (viaPhenotype (lit step_hyperplasia_destruction) (lit destruction_jointDeformity)))
def chain_step_hypoxia_glycolysis_step_glycolysis_lactate_step_lactate_hyperplasia_step_hyperplasia_destruction_destruction_jointDeformity :=
  viaProcess (lit step_hypoxia_glycolysis) (viaPhenotype (lit step_glycolysis_lactate) (viaPhenotype (lit step_lactate_hyperplasia) (viaPhenotype (lit step_hyperplasia_destruction) (lit destruction_jointDeformity))))
def chain_step_heterogeneity_destruction_destruction_jointDeformity :=
  viaPhenotype (lit step_heterogeneity_destruction) (lit destruction_jointDeformity)
def chain_gene_IL12B_cytokines_cytokines_anemia :=
  viaProcess (lit gene_IL12B_cytokines) (lit cytokines_anemia)
def chain_gene_IL23R_cytokines_cytokines_anemia :=
  viaProcess (lit gene_IL23R_cytokines) (lit cytokines_anemia)
def chain_gene_IL12RB2_cytokines_cytokines_anemia :=
  viaProcess (lit gene_IL12RB2_cytokines) (lit cytokines_anemia)
def chain_gene_GATA3_cytokines_cytokines_anemia :=
  viaProcess (lit gene_GATA3_cytokines) (lit cytokines_anemia)
def chain_gene_IRF5_cytokines_cytokines_anemia :=
  viaProcess (lit gene_IRF5_cytokines) (lit cytokines_anemia)
def chain_gene_TNFSF4_cytokines_cytokines_anemia :=
  viaProcess (lit gene_TNFSF4_cytokines) (lit cytokines_anemia)
def chain_gene_CCN4_cytokines_cytokines_anemia :=
  viaProcess (lit gene_CCN4_cytokines) (lit cytokines_anemia)
def chain_gene_EOMES_cytokines_cytokines_anemia :=
  viaProcess (lit gene_EOMES_cytokines) (lit cytokines_anemia)
def chain_gene_FCGR2A_cytokines_cytokines_anemia :=
  viaProcess (lit gene_FCGR2A_cytokines) (lit cytokines_anemia)
def chain_gene_IL13_cytokines_cytokines_anemia :=
  viaProcess (lit gene_IL13_cytokines) (lit cytokines_anemia)
def chain_gene_MACIR_cytokines_cytokines_anemia :=
  viaProcess (lit gene_MACIR_cytokines) (lit cytokines_anemia)
def chain_gene_TRAF3IP2_cytokines_cytokines_anemia :=
  viaProcess (lit gene_TRAF3IP2_cytokines) (lit cytokines_anemia)
def chain_gene_RUNX1_cytokines_cytokines_anemia :=
  viaProcess (lit gene_RUNX1_cytokines) (lit cytokines_anemia)
def chain_gene_REL_cytokines_cytokines_anemia :=
  viaProcess (lit gene_REL_cytokines) (lit cytokines_anemia)
def chain_gene_TNFSF15_cytokineProduction_cytokines_anemia :=
  viaProcess (lit gene_TNFSF15_cytokineProduction) (lit cytokines_anemia)
def chain_gene_CCL21_cytokineProduction_cytokines_anemia :=
  viaProcess (lit gene_CCL21_cytokineProduction) (lit cytokines_anemia)
def chain_gene_FLT3_cytokines_cytokines_anemia :=
  viaProcess (lit gene_FLT3_cytokines) (lit cytokines_anemia)
def chain_gene_SPRED2_cytokines_cytokines_anemia :=
  viaProcess (lit gene_SPRED2_cytokines) (lit cytokines_anemia)
def chain_gene_ARID5B_cytokines_cytokines_anemia :=
  viaProcess (lit gene_ARID5B_cytokines) (lit cytokines_anemia)
def chain_step_glycolysis_cytokines_cytokines_anemia :=
  viaProcess (lit step_glycolysis_cytokines) (lit cytokines_anemia)
def chain_step_hypoxia_glycolysis_step_glycolysis_cytokines_cytokines_anemia :=
  viaProcess (lit step_hypoxia_glycolysis) (viaProcess (lit step_glycolysis_cytokines) (lit cytokines_anemia))
def chain_gene_IRF4_bCells_bCells_vasculitis :=
  viaPhenotype (lit gene_IRF4_bCells) (lit bCells_vasculitis)
def chain_gene_ETS1_bCells_bCells_vasculitis :=
  viaPhenotype (lit gene_ETS1_bCells) (lit bCells_vasculitis)
def chain_gene_BLK_bCellResponses_bCells_vasculitis :=
  viaPhenotype (lit gene_BLK_bCellResponses) (lit bCells_vasculitis)
def chain_gene_PLCL2_bCellResponses_bCells_vasculitis :=
  viaPhenotype (lit gene_PLCL2_bCellResponses) (lit bCells_vasculitis)
def chain_step_periodontal_bCells_bCells_vasculitis :=
  viaPhenotype (lit step_periodontal_bCells) (lit bCells_vasculitis)
def chain_step_mucosa_periodontal_step_periodontal_bCells_bCells_vasculitis :=
  viaActivity (lit step_mucosa_periodontal) (viaPhenotype (lit step_periodontal_bCells) (lit bCells_vasculitis))
def chain_gene_PADI2_mucosa_step_mucosa_periodontal_step_periodontal_bCells_bCells_vasculitis :=
  viaPhenotype (lit gene_PADI2_mucosa) (viaActivity (lit step_mucosa_periodontal) (viaPhenotype (lit step_periodontal_bCells) (lit bCells_vasculitis)))
def chain_gene_IRF4_bCells_bCells_lymphadenopathy :=
  viaPhenotype (lit gene_IRF4_bCells) (lit bCells_lymphadenopathy)
def chain_gene_ETS1_bCells_bCells_lymphadenopathy :=
  viaPhenotype (lit gene_ETS1_bCells) (lit bCells_lymphadenopathy)
def chain_gene_BLK_bCellResponses_bCells_lymphadenopathy :=
  viaPhenotype (lit gene_BLK_bCellResponses) (lit bCells_lymphadenopathy)
def chain_gene_PLCL2_bCellResponses_bCells_lymphadenopathy :=
  viaPhenotype (lit gene_PLCL2_bCellResponses) (lit bCells_lymphadenopathy)
def chain_step_periodontal_bCells_bCells_lymphadenopathy :=
  viaPhenotype (lit step_periodontal_bCells) (lit bCells_lymphadenopathy)
def chain_step_mucosa_periodontal_step_periodontal_bCells_bCells_lymphadenopathy :=
  viaActivity (lit step_mucosa_periodontal) (viaPhenotype (lit step_periodontal_bCells) (lit bCells_lymphadenopathy))
def chain_gene_PADI2_mucosa_step_mucosa_periodontal_step_periodontal_bCells_bCells_lymphadenopathy :=
  viaPhenotype (lit gene_PADI2_mucosa) (viaActivity (lit step_mucosa_periodontal) (viaPhenotype (lit step_periodontal_bCells) (lit bCells_lymphadenopathy)))
def chain_gene_STAT4_cytokineSignalling_jakStat_crp :=
  viaProcess (lit gene_STAT4_cytokineSignalling) (lit jakStat_crp)
def chain_gene_IL6R_cytokineSignalling_jakStat_crp :=
  viaProcess (lit gene_IL6R_cytokineSignalling) (lit jakStat_crp)
def chain_gene_TYK2_cytokineSignalling_jakStat_crp :=
  viaProcess (lit gene_TYK2_cytokineSignalling) (lit jakStat_crp)
def chain_gene_PTPN2_cytokineSignalling_jakStat_crp :=
  viaProcess (lit gene_PTPN2_cytokineSignalling) (lit jakStat_crp)
def chain_gene_IFNGR2_cytokineSignalling_jakStat_crp :=
  viaProcess (lit gene_IFNGR2_cytokineSignalling) (lit jakStat_crp)
def chain_gene_IFNAR2_cytokineSignalling_jakStat_crp :=
  viaProcess (lit gene_IFNAR2_cytokineSignalling) (lit jakStat_crp)
def chain_gene_SH2B3_cytokineSignalling_jakStat_crp :=
  viaProcess (lit gene_SH2B3_cytokineSignalling) (lit jakStat_crp)
def chain_gene_IL12B_cytokines_cytokines_crp :=
  viaProcess (lit gene_IL12B_cytokines) (lit cytokines_crp)
def chain_gene_IL23R_cytokines_cytokines_crp :=
  viaProcess (lit gene_IL23R_cytokines) (lit cytokines_crp)
def chain_gene_IL12RB2_cytokines_cytokines_crp :=
  viaProcess (lit gene_IL12RB2_cytokines) (lit cytokines_crp)
def chain_gene_GATA3_cytokines_cytokines_crp :=
  viaProcess (lit gene_GATA3_cytokines) (lit cytokines_crp)
def chain_gene_IRF5_cytokines_cytokines_crp :=
  viaProcess (lit gene_IRF5_cytokines) (lit cytokines_crp)
def chain_gene_TNFSF4_cytokines_cytokines_crp :=
  viaProcess (lit gene_TNFSF4_cytokines) (lit cytokines_crp)
def chain_gene_CCN4_cytokines_cytokines_crp :=
  viaProcess (lit gene_CCN4_cytokines) (lit cytokines_crp)
def chain_gene_EOMES_cytokines_cytokines_crp :=
  viaProcess (lit gene_EOMES_cytokines) (lit cytokines_crp)
def chain_gene_FCGR2A_cytokines_cytokines_crp :=
  viaProcess (lit gene_FCGR2A_cytokines) (lit cytokines_crp)
def chain_gene_IL13_cytokines_cytokines_crp :=
  viaProcess (lit gene_IL13_cytokines) (lit cytokines_crp)
def chain_gene_MACIR_cytokines_cytokines_crp :=
  viaProcess (lit gene_MACIR_cytokines) (lit cytokines_crp)
def chain_gene_TRAF3IP2_cytokines_cytokines_crp :=
  viaProcess (lit gene_TRAF3IP2_cytokines) (lit cytokines_crp)
def chain_gene_RUNX1_cytokines_cytokines_crp :=
  viaProcess (lit gene_RUNX1_cytokines) (lit cytokines_crp)
def chain_gene_REL_cytokines_cytokines_crp :=
  viaProcess (lit gene_REL_cytokines) (lit cytokines_crp)
def chain_gene_TNFSF15_cytokineProduction_cytokines_crp :=
  viaProcess (lit gene_TNFSF15_cytokineProduction) (lit cytokines_crp)
def chain_gene_CCL21_cytokineProduction_cytokines_crp :=
  viaProcess (lit gene_CCL21_cytokineProduction) (lit cytokines_crp)
def chain_gene_FLT3_cytokines_cytokines_crp :=
  viaProcess (lit gene_FLT3_cytokines) (lit cytokines_crp)
def chain_gene_SPRED2_cytokines_cytokines_crp :=
  viaProcess (lit gene_SPRED2_cytokines) (lit cytokines_crp)
def chain_gene_ARID5B_cytokines_cytokines_crp :=
  viaProcess (lit gene_ARID5B_cytokines) (lit cytokines_crp)
def chain_step_glycolysis_cytokines_cytokines_crp :=
  viaProcess (lit step_glycolysis_cytokines) (lit cytokines_crp)
def chain_step_hypoxia_glycolysis_step_glycolysis_cytokines_cytokines_crp :=
  viaProcess (lit step_hypoxia_glycolysis) (viaProcess (lit step_glycolysis_cytokines) (lit cytokines_crp))
def chain_gene_PADI4_nets_nets_acpa :=
  viaPhenotype (lit gene_PADI4_nets) (lit nets_acpa)
def chain_gene_NCF2_netFormation_nets_acpa :=
  viaPhenotype (lit gene_NCF2_netFormation) (lit nets_acpa)
def chain_step_periodontal_nets_nets_acpa :=
  viaPhenotype (lit step_periodontal_nets) (lit nets_acpa)
def chain_step_mucosa_periodontal_step_periodontal_nets_nets_acpa :=
  viaActivity (lit step_mucosa_periodontal) (viaPhenotype (lit step_periodontal_nets) (lit nets_acpa))
def chain_gene_PADI2_mucosa_step_mucosa_periodontal_step_periodontal_nets_nets_acpa :=
  viaPhenotype (lit gene_PADI2_mucosa) (viaActivity (lit step_mucosa_periodontal) (viaPhenotype (lit step_periodontal_nets) (lit nets_acpa)))
def chain_gene_IRF4_bCells_bCells_rf :=
  viaPhenotype (lit gene_IRF4_bCells) (lit bCells_rf)
def chain_gene_ETS1_bCells_bCells_rf :=
  viaPhenotype (lit gene_ETS1_bCells) (lit bCells_rf)
def chain_gene_BLK_bCellResponses_bCells_rf :=
  viaPhenotype (lit gene_BLK_bCellResponses) (lit bCells_rf)
def chain_gene_PLCL2_bCellResponses_bCells_rf :=
  viaPhenotype (lit gene_PLCL2_bCellResponses) (lit bCells_rf)
def chain_step_periodontal_bCells_bCells_rf :=
  viaPhenotype (lit step_periodontal_bCells) (lit bCells_rf)
def chain_step_mucosa_periodontal_step_periodontal_bCells_bCells_rf :=
  viaActivity (lit step_mucosa_periodontal) (viaPhenotype (lit step_periodontal_bCells) (lit bCells_rf))
def chain_gene_PADI2_mucosa_step_mucosa_periodontal_step_periodontal_bCells_bCells_rf :=
  viaPhenotype (lit gene_PADI2_mucosa) (viaActivity (lit step_mucosa_periodontal) (viaPhenotype (lit step_periodontal_bCells) (lit bCells_rf)))
def chain_gene_IL12B_cytokines_cytokines_jointStiffness :=
  viaProcess (lit gene_IL12B_cytokines) (lit cytokines_jointStiffness)
def chain_gene_IL23R_cytokines_cytokines_jointStiffness :=
  viaProcess (lit gene_IL23R_cytokines) (lit cytokines_jointStiffness)
def chain_gene_IL12RB2_cytokines_cytokines_jointStiffness :=
  viaProcess (lit gene_IL12RB2_cytokines) (lit cytokines_jointStiffness)
def chain_gene_GATA3_cytokines_cytokines_jointStiffness :=
  viaProcess (lit gene_GATA3_cytokines) (lit cytokines_jointStiffness)
def chain_gene_IRF5_cytokines_cytokines_jointStiffness :=
  viaProcess (lit gene_IRF5_cytokines) (lit cytokines_jointStiffness)
def chain_gene_TNFSF4_cytokines_cytokines_jointStiffness :=
  viaProcess (lit gene_TNFSF4_cytokines) (lit cytokines_jointStiffness)
def chain_gene_CCN4_cytokines_cytokines_jointStiffness :=
  viaProcess (lit gene_CCN4_cytokines) (lit cytokines_jointStiffness)
def chain_gene_EOMES_cytokines_cytokines_jointStiffness :=
  viaProcess (lit gene_EOMES_cytokines) (lit cytokines_jointStiffness)
def chain_gene_FCGR2A_cytokines_cytokines_jointStiffness :=
  viaProcess (lit gene_FCGR2A_cytokines) (lit cytokines_jointStiffness)
def chain_gene_IL13_cytokines_cytokines_jointStiffness :=
  viaProcess (lit gene_IL13_cytokines) (lit cytokines_jointStiffness)
def chain_gene_MACIR_cytokines_cytokines_jointStiffness :=
  viaProcess (lit gene_MACIR_cytokines) (lit cytokines_jointStiffness)
def chain_gene_TRAF3IP2_cytokines_cytokines_jointStiffness :=
  viaProcess (lit gene_TRAF3IP2_cytokines) (lit cytokines_jointStiffness)
def chain_gene_RUNX1_cytokines_cytokines_jointStiffness :=
  viaProcess (lit gene_RUNX1_cytokines) (lit cytokines_jointStiffness)
def chain_gene_REL_cytokines_cytokines_jointStiffness :=
  viaProcess (lit gene_REL_cytokines) (lit cytokines_jointStiffness)
def chain_gene_TNFSF15_cytokineProduction_cytokines_jointStiffness :=
  viaProcess (lit gene_TNFSF15_cytokineProduction) (lit cytokines_jointStiffness)
def chain_gene_CCL21_cytokineProduction_cytokines_jointStiffness :=
  viaProcess (lit gene_CCL21_cytokineProduction) (lit cytokines_jointStiffness)
def chain_gene_FLT3_cytokines_cytokines_jointStiffness :=
  viaProcess (lit gene_FLT3_cytokines) (lit cytokines_jointStiffness)
def chain_gene_SPRED2_cytokines_cytokines_jointStiffness :=
  viaProcess (lit gene_SPRED2_cytokines) (lit cytokines_jointStiffness)
def chain_gene_ARID5B_cytokines_cytokines_jointStiffness :=
  viaProcess (lit gene_ARID5B_cytokines) (lit cytokines_jointStiffness)
def chain_step_glycolysis_cytokines_cytokines_jointStiffness :=
  viaProcess (lit step_glycolysis_cytokines) (lit cytokines_jointStiffness)
def chain_step_hypoxia_glycolysis_step_glycolysis_cytokines_cytokines_jointStiffness :=
  viaProcess (lit step_hypoxia_glycolysis) (viaProcess (lit step_glycolysis_cytokines) (lit cytokines_jointStiffness))
def chain_gene_IL12B_cytokines_cytokines_weightLoss :=
  viaProcess (lit gene_IL12B_cytokines) (lit cytokines_weightLoss)
def chain_gene_IL23R_cytokines_cytokines_weightLoss :=
  viaProcess (lit gene_IL23R_cytokines) (lit cytokines_weightLoss)
def chain_gene_IL12RB2_cytokines_cytokines_weightLoss :=
  viaProcess (lit gene_IL12RB2_cytokines) (lit cytokines_weightLoss)
def chain_gene_GATA3_cytokines_cytokines_weightLoss :=
  viaProcess (lit gene_GATA3_cytokines) (lit cytokines_weightLoss)
def chain_gene_IRF5_cytokines_cytokines_weightLoss :=
  viaProcess (lit gene_IRF5_cytokines) (lit cytokines_weightLoss)
def chain_gene_TNFSF4_cytokines_cytokines_weightLoss :=
  viaProcess (lit gene_TNFSF4_cytokines) (lit cytokines_weightLoss)
def chain_gene_CCN4_cytokines_cytokines_weightLoss :=
  viaProcess (lit gene_CCN4_cytokines) (lit cytokines_weightLoss)
def chain_gene_EOMES_cytokines_cytokines_weightLoss :=
  viaProcess (lit gene_EOMES_cytokines) (lit cytokines_weightLoss)
def chain_gene_FCGR2A_cytokines_cytokines_weightLoss :=
  viaProcess (lit gene_FCGR2A_cytokines) (lit cytokines_weightLoss)
def chain_gene_IL13_cytokines_cytokines_weightLoss :=
  viaProcess (lit gene_IL13_cytokines) (lit cytokines_weightLoss)
def chain_gene_MACIR_cytokines_cytokines_weightLoss :=
  viaProcess (lit gene_MACIR_cytokines) (lit cytokines_weightLoss)
def chain_gene_TRAF3IP2_cytokines_cytokines_weightLoss :=
  viaProcess (lit gene_TRAF3IP2_cytokines) (lit cytokines_weightLoss)
def chain_gene_RUNX1_cytokines_cytokines_weightLoss :=
  viaProcess (lit gene_RUNX1_cytokines) (lit cytokines_weightLoss)
def chain_gene_REL_cytokines_cytokines_weightLoss :=
  viaProcess (lit gene_REL_cytokines) (lit cytokines_weightLoss)
def chain_gene_TNFSF15_cytokineProduction_cytokines_weightLoss :=
  viaProcess (lit gene_TNFSF15_cytokineProduction) (lit cytokines_weightLoss)
def chain_gene_CCL21_cytokineProduction_cytokines_weightLoss :=
  viaProcess (lit gene_CCL21_cytokineProduction) (lit cytokines_weightLoss)
def chain_gene_FLT3_cytokines_cytokines_weightLoss :=
  viaProcess (lit gene_FLT3_cytokines) (lit cytokines_weightLoss)
def chain_gene_SPRED2_cytokines_cytokines_weightLoss :=
  viaProcess (lit gene_SPRED2_cytokines) (lit cytokines_weightLoss)
def chain_gene_ARID5B_cytokines_cytokines_weightLoss :=
  viaProcess (lit gene_ARID5B_cytokines) (lit cytokines_weightLoss)
def chain_step_glycolysis_cytokines_cytokines_weightLoss :=
  viaProcess (lit step_glycolysis_cytokines) (lit cytokines_weightLoss)
def chain_step_hypoxia_glycolysis_step_glycolysis_cytokines_cytokines_weightLoss :=
  viaProcess (lit step_hypoxia_glycolysis) (viaProcess (lit step_glycolysis_cytokines) (lit cytokines_weightLoss))
def chain_gene_IL12B_cytokines_cytokines_fever :=
  viaProcess (lit gene_IL12B_cytokines) (lit cytokines_fever)
def chain_gene_IL23R_cytokines_cytokines_fever :=
  viaProcess (lit gene_IL23R_cytokines) (lit cytokines_fever)
def chain_gene_IL12RB2_cytokines_cytokines_fever :=
  viaProcess (lit gene_IL12RB2_cytokines) (lit cytokines_fever)
def chain_gene_GATA3_cytokines_cytokines_fever :=
  viaProcess (lit gene_GATA3_cytokines) (lit cytokines_fever)
def chain_gene_IRF5_cytokines_cytokines_fever :=
  viaProcess (lit gene_IRF5_cytokines) (lit cytokines_fever)
def chain_gene_TNFSF4_cytokines_cytokines_fever :=
  viaProcess (lit gene_TNFSF4_cytokines) (lit cytokines_fever)
def chain_gene_CCN4_cytokines_cytokines_fever :=
  viaProcess (lit gene_CCN4_cytokines) (lit cytokines_fever)
def chain_gene_EOMES_cytokines_cytokines_fever :=
  viaProcess (lit gene_EOMES_cytokines) (lit cytokines_fever)
def chain_gene_FCGR2A_cytokines_cytokines_fever :=
  viaProcess (lit gene_FCGR2A_cytokines) (lit cytokines_fever)
def chain_gene_IL13_cytokines_cytokines_fever :=
  viaProcess (lit gene_IL13_cytokines) (lit cytokines_fever)
def chain_gene_MACIR_cytokines_cytokines_fever :=
  viaProcess (lit gene_MACIR_cytokines) (lit cytokines_fever)
def chain_gene_TRAF3IP2_cytokines_cytokines_fever :=
  viaProcess (lit gene_TRAF3IP2_cytokines) (lit cytokines_fever)
def chain_gene_RUNX1_cytokines_cytokines_fever :=
  viaProcess (lit gene_RUNX1_cytokines) (lit cytokines_fever)
def chain_gene_REL_cytokines_cytokines_fever :=
  viaProcess (lit gene_REL_cytokines) (lit cytokines_fever)
def chain_gene_TNFSF15_cytokineProduction_cytokines_fever :=
  viaProcess (lit gene_TNFSF15_cytokineProduction) (lit cytokines_fever)
def chain_gene_CCL21_cytokineProduction_cytokines_fever :=
  viaProcess (lit gene_CCL21_cytokineProduction) (lit cytokines_fever)
def chain_gene_FLT3_cytokines_cytokines_fever :=
  viaProcess (lit gene_FLT3_cytokines) (lit cytokines_fever)
def chain_gene_SPRED2_cytokines_cytokines_fever :=
  viaProcess (lit gene_SPRED2_cytokines) (lit cytokines_fever)
def chain_gene_ARID5B_cytokines_cytokines_fever :=
  viaProcess (lit gene_ARID5B_cytokines) (lit cytokines_fever)
def chain_step_glycolysis_cytokines_cytokines_fever :=
  viaProcess (lit step_glycolysis_cytokines) (lit cytokines_fever)
def chain_step_hypoxia_glycolysis_step_glycolysis_cytokines_cytokines_fever :=
  viaProcess (lit step_hypoxia_glycolysis) (viaProcess (lit step_glycolysis_cytokines) (lit cytokines_fever))
def chain_gene_IL12B_cytokines_cytokines_esr :=
  viaProcess (lit gene_IL12B_cytokines) (lit cytokines_esr)
def chain_gene_IL23R_cytokines_cytokines_esr :=
  viaProcess (lit gene_IL23R_cytokines) (lit cytokines_esr)
def chain_gene_IL12RB2_cytokines_cytokines_esr :=
  viaProcess (lit gene_IL12RB2_cytokines) (lit cytokines_esr)
def chain_gene_GATA3_cytokines_cytokines_esr :=
  viaProcess (lit gene_GATA3_cytokines) (lit cytokines_esr)
def chain_gene_IRF5_cytokines_cytokines_esr :=
  viaProcess (lit gene_IRF5_cytokines) (lit cytokines_esr)
def chain_gene_TNFSF4_cytokines_cytokines_esr :=
  viaProcess (lit gene_TNFSF4_cytokines) (lit cytokines_esr)
def chain_gene_CCN4_cytokines_cytokines_esr :=
  viaProcess (lit gene_CCN4_cytokines) (lit cytokines_esr)
def chain_gene_EOMES_cytokines_cytokines_esr :=
  viaProcess (lit gene_EOMES_cytokines) (lit cytokines_esr)
def chain_gene_FCGR2A_cytokines_cytokines_esr :=
  viaProcess (lit gene_FCGR2A_cytokines) (lit cytokines_esr)
def chain_gene_IL13_cytokines_cytokines_esr :=
  viaProcess (lit gene_IL13_cytokines) (lit cytokines_esr)
def chain_gene_MACIR_cytokines_cytokines_esr :=
  viaProcess (lit gene_MACIR_cytokines) (lit cytokines_esr)
def chain_gene_TRAF3IP2_cytokines_cytokines_esr :=
  viaProcess (lit gene_TRAF3IP2_cytokines) (lit cytokines_esr)
def chain_gene_RUNX1_cytokines_cytokines_esr :=
  viaProcess (lit gene_RUNX1_cytokines) (lit cytokines_esr)
def chain_gene_REL_cytokines_cytokines_esr :=
  viaProcess (lit gene_REL_cytokines) (lit cytokines_esr)
def chain_gene_TNFSF15_cytokineProduction_cytokines_esr :=
  viaProcess (lit gene_TNFSF15_cytokineProduction) (lit cytokines_esr)
def chain_gene_CCL21_cytokineProduction_cytokines_esr :=
  viaProcess (lit gene_CCL21_cytokineProduction) (lit cytokines_esr)
def chain_gene_FLT3_cytokines_cytokines_esr :=
  viaProcess (lit gene_FLT3_cytokines) (lit cytokines_esr)
def chain_gene_SPRED2_cytokines_cytokines_esr :=
  viaProcess (lit gene_SPRED2_cytokines) (lit cytokines_esr)
def chain_gene_ARID5B_cytokines_cytokines_esr :=
  viaProcess (lit gene_ARID5B_cytokines) (lit cytokines_esr)
def chain_step_glycolysis_cytokines_cytokines_esr :=
  viaProcess (lit step_glycolysis_cytokines) (lit cytokines_esr)
def chain_step_hypoxia_glycolysis_step_glycolysis_cytokines_cytokines_esr :=
  viaProcess (lit step_hypoxia_glycolysis) (viaProcess (lit step_glycolysis_cytokines) (lit cytokines_esr))
def chain_autoimmune_polyarthritis :=
  lit autoimmune_polyarthritis
def chain_gene_PTPN22_autoimmuneResponse_autoimmune_polyarthritis :=
  viaPhenotype (lit gene_PTPN22_autoimmuneResponse) (lit autoimmune_polyarthritis)
def chain_gene_CTLA4_autoimmuneResponse_autoimmune_polyarthritis :=
  viaPhenotype (lit gene_CTLA4_autoimmuneResponse) (lit autoimmune_polyarthritis)
def chain_gene_ETS1_autoimmuneResponse_autoimmune_polyarthritis :=
  viaPhenotype (lit gene_ETS1_autoimmuneResponse) (lit autoimmune_polyarthritis)
def chain_gene_BACH2_autoimmuneResponse_autoimmune_polyarthritis :=
  viaPhenotype (lit gene_BACH2_autoimmuneResponse) (lit autoimmune_polyarthritis)
def chain_gene_ICOS_autoimmuneResponse_autoimmune_polyarthritis :=
  viaPhenotype (lit gene_ICOS_autoimmuneResponse) (lit autoimmune_polyarthritis)
def chain_gene_AIRE_autoimmuneResponse_autoimmune_polyarthritis :=
  viaPhenotype (lit gene_AIRE_autoimmuneResponse) (lit autoimmune_polyarthritis)
def chain_gene_CCR6_autoimmuneResponse_autoimmune_polyarthritis :=
  viaPhenotype (lit gene_CCR6_autoimmuneResponse) (lit autoimmune_polyarthritis)
def chain_gene_IL12B_autoimmuneResponse_autoimmune_polyarthritis :=
  viaPhenotype (lit gene_IL12B_autoimmuneResponse) (lit autoimmune_polyarthritis)
def chain_gene_IL23R_autoimmuneResponse_autoimmune_polyarthritis :=
  viaPhenotype (lit gene_IL23R_autoimmuneResponse) (lit autoimmune_polyarthritis)
def chain_gene_IL2RA_autoimmuneResponse_autoimmune_polyarthritis :=
  viaPhenotype (lit gene_IL2RA_autoimmuneResponse) (lit autoimmune_polyarthritis)
def chain_gene_BCL2L11_autoimmuneResponse_autoimmune_polyarthritis :=
  viaPhenotype (lit gene_BCL2L11_autoimmuneResponse) (lit autoimmune_polyarthritis)
def chain_gene_TAGAP_autoimmuneResponse_autoimmune_polyarthritis :=
  viaPhenotype (lit gene_TAGAP_autoimmuneResponse) (lit autoimmune_polyarthritis)
def chain_gene_UBASH3A_autoimmuneResponse_autoimmune_polyarthritis :=
  viaPhenotype (lit gene_UBASH3A_autoimmuneResponse) (lit autoimmune_polyarthritis)
def chain_gene_CD226_autoimmuneResponse_autoimmune_polyarthritis :=
  viaPhenotype (lit gene_CD226_autoimmuneResponse) (lit autoimmune_polyarthritis)
def chain_gene_BLK_autoimmuneResponse_autoimmune_polyarthritis :=
  viaPhenotype (lit gene_BLK_autoimmuneResponse) (lit autoimmune_polyarthritis)
def chain_gene_RASGRP1_autoimmuneResponse_autoimmune_polyarthritis :=
  viaPhenotype (lit gene_RASGRP1_autoimmuneResponse) (lit autoimmune_polyarthritis)
def chain_gene_CD83_autoimmuneResponse_autoimmune_polyarthritis :=
  viaPhenotype (lit gene_CD83_autoimmuneResponse) (lit autoimmune_polyarthritis)
def chain_gene_FCRL3_autoimmuneResponse_autoimmune_polyarthritis :=
  viaPhenotype (lit gene_FCRL3_autoimmuneResponse) (lit autoimmune_polyarthritis)
def chain_gene_ANKRD55_autoimmuneResponse_autoimmune_polyarthritis :=
  viaPhenotype (lit gene_ANKRD55_autoimmuneResponse) (lit autoimmune_polyarthritis)
def chain_gene_PTPN22_autoimmuneResponse_autoimmune_synovitis :=
  viaPhenotype (lit gene_PTPN22_autoimmuneResponse) (lit autoimmune_synovitis)
def chain_gene_CTLA4_autoimmuneResponse_autoimmune_synovitis :=
  viaPhenotype (lit gene_CTLA4_autoimmuneResponse) (lit autoimmune_synovitis)
def chain_gene_ETS1_autoimmuneResponse_autoimmune_synovitis :=
  viaPhenotype (lit gene_ETS1_autoimmuneResponse) (lit autoimmune_synovitis)
def chain_gene_BACH2_autoimmuneResponse_autoimmune_synovitis :=
  viaPhenotype (lit gene_BACH2_autoimmuneResponse) (lit autoimmune_synovitis)
def chain_gene_ICOS_autoimmuneResponse_autoimmune_synovitis :=
  viaPhenotype (lit gene_ICOS_autoimmuneResponse) (lit autoimmune_synovitis)
def chain_gene_AIRE_autoimmuneResponse_autoimmune_synovitis :=
  viaPhenotype (lit gene_AIRE_autoimmuneResponse) (lit autoimmune_synovitis)
def chain_gene_CCR6_autoimmuneResponse_autoimmune_synovitis :=
  viaPhenotype (lit gene_CCR6_autoimmuneResponse) (lit autoimmune_synovitis)
def chain_gene_IL12B_autoimmuneResponse_autoimmune_synovitis :=
  viaPhenotype (lit gene_IL12B_autoimmuneResponse) (lit autoimmune_synovitis)
def chain_gene_IL23R_autoimmuneResponse_autoimmune_synovitis :=
  viaPhenotype (lit gene_IL23R_autoimmuneResponse) (lit autoimmune_synovitis)
def chain_gene_IL2RA_autoimmuneResponse_autoimmune_synovitis :=
  viaPhenotype (lit gene_IL2RA_autoimmuneResponse) (lit autoimmune_synovitis)
def chain_gene_BCL2L11_autoimmuneResponse_autoimmune_synovitis :=
  viaPhenotype (lit gene_BCL2L11_autoimmuneResponse) (lit autoimmune_synovitis)
def chain_gene_TAGAP_autoimmuneResponse_autoimmune_synovitis :=
  viaPhenotype (lit gene_TAGAP_autoimmuneResponse) (lit autoimmune_synovitis)
def chain_gene_UBASH3A_autoimmuneResponse_autoimmune_synovitis :=
  viaPhenotype (lit gene_UBASH3A_autoimmuneResponse) (lit autoimmune_synovitis)
def chain_gene_CD226_autoimmuneResponse_autoimmune_synovitis :=
  viaPhenotype (lit gene_CD226_autoimmuneResponse) (lit autoimmune_synovitis)
def chain_gene_BLK_autoimmuneResponse_autoimmune_synovitis :=
  viaPhenotype (lit gene_BLK_autoimmuneResponse) (lit autoimmune_synovitis)
def chain_gene_RASGRP1_autoimmuneResponse_autoimmune_synovitis :=
  viaPhenotype (lit gene_RASGRP1_autoimmuneResponse) (lit autoimmune_synovitis)
def chain_gene_CD83_autoimmuneResponse_autoimmune_synovitis :=
  viaPhenotype (lit gene_CD83_autoimmuneResponse) (lit autoimmune_synovitis)
def chain_gene_FCRL3_autoimmuneResponse_autoimmune_synovitis :=
  viaPhenotype (lit gene_FCRL3_autoimmuneResponse) (lit autoimmune_synovitis)
def chain_gene_ANKRD55_autoimmuneResponse_autoimmune_synovitis :=
  viaPhenotype (lit gene_ANKRD55_autoimmuneResponse) (lit autoimmune_synovitis)
def chain_gene_LBH_synovialHyperplasia_synovium_osteolysis :=
  viaPhenotype (lit gene_LBH_synovialHyperplasia) (lit synovium_osteolysis)
def chain_step_lactate_hyperplasia_synovium_osteolysis :=
  viaPhenotype (lit step_lactate_hyperplasia) (lit synovium_osteolysis)
def chain_step_glycolysis_lactate_step_lactate_hyperplasia_synovium_osteolysis :=
  viaPhenotype (lit step_glycolysis_lactate) (viaPhenotype (lit step_lactate_hyperplasia) (lit synovium_osteolysis))
def chain_step_hypoxia_glycolysis_step_glycolysis_lactate_step_lactate_hyperplasia_synovium_osteolysis :=
  viaProcess (lit step_hypoxia_glycolysis) (viaPhenotype (lit step_glycolysis_lactate) (viaPhenotype (lit step_lactate_hyperplasia) (lit synovium_osteolysis)))
def chain_gene_MACIR_cartilageAndBoneDestruction_destruction_limitedMobility :=
  viaPhenotype (lit gene_MACIR_cartilageAndBoneDestruction) (lit destruction_limitedMobility)
def chain_step_lactate_destruction_destruction_limitedMobility :=
  viaPhenotype (lit step_lactate_destruction) (lit destruction_limitedMobility)
def chain_step_glycolysis_lactate_step_lactate_destruction_destruction_limitedMobility :=
  viaPhenotype (lit step_glycolysis_lactate) (viaPhenotype (lit step_lactate_destruction) (lit destruction_limitedMobility))
def chain_step_hypoxia_glycolysis_step_glycolysis_lactate_step_lactate_destruction_destruction_limitedMobility :=
  viaProcess (lit step_hypoxia_glycolysis) (viaPhenotype (lit step_glycolysis_lactate) (viaPhenotype (lit step_lactate_destruction) (lit destruction_limitedMobility)))
def chain_step_hyperplasia_destruction_destruction_limitedMobility :=
  viaPhenotype (lit step_hyperplasia_destruction) (lit destruction_limitedMobility)
def chain_gene_LBH_synovialHyperplasia_step_hyperplasia_destruction_destruction_limitedMobility :=
  viaPhenotype (lit gene_LBH_synovialHyperplasia) (viaPhenotype (lit step_hyperplasia_destruction) (lit destruction_limitedMobility))
def chain_step_lactate_hyperplasia_step_hyperplasia_destruction_destruction_limitedMobility :=
  viaPhenotype (lit step_lactate_hyperplasia) (viaPhenotype (lit step_hyperplasia_destruction) (lit destruction_limitedMobility))
def chain_step_glycolysis_lactate_step_lactate_hyperplasia_step_hyperplasia_destruction_destruction_limitedMobility :=
  viaPhenotype (lit step_glycolysis_lactate) (viaPhenotype (lit step_lactate_hyperplasia) (viaPhenotype (lit step_hyperplasia_destruction) (lit destruction_limitedMobility)))
def chain_step_hypoxia_glycolysis_step_glycolysis_lactate_step_lactate_hyperplasia_step_hyperplasia_destruction_destruction_limitedMobility :=
  viaProcess (lit step_hypoxia_glycolysis) (viaPhenotype (lit step_glycolysis_lactate) (viaPhenotype (lit step_lactate_hyperplasia) (viaPhenotype (lit step_hyperplasia_destruction) (lit destruction_limitedMobility))))
def chain_step_heterogeneity_destruction_destruction_limitedMobility :=
  viaPhenotype (lit step_heterogeneity_destruction) (lit destruction_limitedMobility)
def chain_gene_IRF4_bCells_bCells_nodule :=
  viaPhenotype (lit gene_IRF4_bCells) (lit bCells_nodule)
def chain_gene_ETS1_bCells_bCells_nodule :=
  viaPhenotype (lit gene_ETS1_bCells) (lit bCells_nodule)
def chain_gene_BLK_bCellResponses_bCells_nodule :=
  viaPhenotype (lit gene_BLK_bCellResponses) (lit bCells_nodule)
def chain_gene_PLCL2_bCellResponses_bCells_nodule :=
  viaPhenotype (lit gene_PLCL2_bCellResponses) (lit bCells_nodule)
def chain_step_periodontal_bCells_bCells_nodule :=
  viaPhenotype (lit step_periodontal_bCells) (lit bCells_nodule)
def chain_step_mucosa_periodontal_step_periodontal_bCells_bCells_nodule :=
  viaActivity (lit step_mucosa_periodontal) (viaPhenotype (lit step_periodontal_bCells) (lit bCells_nodule))
def chain_gene_PADI2_mucosa_step_mucosa_periodontal_step_periodontal_bCells_bCells_nodule :=
  viaPhenotype (lit gene_PADI2_mucosa) (viaActivity (lit step_mucosa_periodontal) (viaPhenotype (lit step_periodontal_bCells) (lit bCells_nodule)))
def chain_gene_IRF4_bCells_bCells_neutropenia :=
  viaPhenotype (lit gene_IRF4_bCells) (lit bCells_neutropenia)
def chain_gene_ETS1_bCells_bCells_neutropenia :=
  viaPhenotype (lit gene_ETS1_bCells) (lit bCells_neutropenia)
def chain_gene_BLK_bCellResponses_bCells_neutropenia :=
  viaPhenotype (lit gene_BLK_bCellResponses) (lit bCells_neutropenia)
def chain_gene_PLCL2_bCellResponses_bCells_neutropenia :=
  viaPhenotype (lit gene_PLCL2_bCellResponses) (lit bCells_neutropenia)
def chain_step_periodontal_bCells_bCells_neutropenia :=
  viaPhenotype (lit step_periodontal_bCells) (lit bCells_neutropenia)
def chain_step_mucosa_periodontal_step_periodontal_bCells_bCells_neutropenia :=
  viaActivity (lit step_mucosa_periodontal) (viaPhenotype (lit step_periodontal_bCells) (lit bCells_neutropenia))
def chain_gene_PADI2_mucosa_step_mucosa_periodontal_step_periodontal_bCells_bCells_neutropenia :=
  viaPhenotype (lit gene_PADI2_mucosa) (viaActivity (lit step_mucosa_periodontal) (viaPhenotype (lit step_periodontal_bCells) (lit bCells_neutropenia)))
def chain_neutropenia_recurrentInfections :=
  lit neutropenia_recurrentInfections
def chain_bCells_neutropenia_neutropenia_recurrentInfections :=
  viaPhenotype (lit bCells_neutropenia) (lit neutropenia_recurrentInfections)
def chain_gene_IRF4_bCells_bCells_neutropenia_neutropenia_recurrentInfections :=
  viaPhenotype (lit gene_IRF4_bCells) (viaPhenotype (lit bCells_neutropenia) (lit neutropenia_recurrentInfections))
def chain_gene_ETS1_bCells_bCells_neutropenia_neutropenia_recurrentInfections :=
  viaPhenotype (lit gene_ETS1_bCells) (viaPhenotype (lit bCells_neutropenia) (lit neutropenia_recurrentInfections))
def chain_gene_BLK_bCellResponses_bCells_neutropenia_neutropenia_recurrentInfections :=
  viaPhenotype (lit gene_BLK_bCellResponses) (viaPhenotype (lit bCells_neutropenia) (lit neutropenia_recurrentInfections))
def chain_gene_PLCL2_bCellResponses_bCells_neutropenia_neutropenia_recurrentInfections :=
  viaPhenotype (lit gene_PLCL2_bCellResponses) (viaPhenotype (lit bCells_neutropenia) (lit neutropenia_recurrentInfections))
def chain_step_periodontal_bCells_bCells_neutropenia_neutropenia_recurrentInfections :=
  viaPhenotype (lit step_periodontal_bCells) (viaPhenotype (lit bCells_neutropenia) (lit neutropenia_recurrentInfections))
def chain_step_mucosa_periodontal_step_periodontal_bCells_bCells_neutropenia_neutropenia_recurrentInfections :=
  viaActivity (lit step_mucosa_periodontal) (viaPhenotype (lit step_periodontal_bCells) (viaPhenotype (lit bCells_neutropenia) (lit neutropenia_recurrentInfections)))
def chain_gene_PADI2_mucosa_step_mucosa_periodontal_step_periodontal_bCells_bCells_neutropenia_neutropenia_recurrentInfections :=
  viaPhenotype (lit gene_PADI2_mucosa) (viaActivity (lit step_mucosa_periodontal) (viaPhenotype (lit step_periodontal_bCells) (viaPhenotype (lit bCells_neutropenia) (lit neutropenia_recurrentInfections))))
def chain_neutropenia_recurrentRespiratoryInfections :=
  lit neutropenia_recurrentRespiratoryInfections
def chain_bCells_neutropenia_neutropenia_recurrentRespiratoryInfections :=
  viaPhenotype (lit bCells_neutropenia) (lit neutropenia_recurrentRespiratoryInfections)
def chain_gene_IRF4_bCells_bCells_neutropenia_neutropenia_recurrentRespiratoryInfections :=
  viaPhenotype (lit gene_IRF4_bCells) (viaPhenotype (lit bCells_neutropenia) (lit neutropenia_recurrentRespiratoryInfections))
def chain_gene_ETS1_bCells_bCells_neutropenia_neutropenia_recurrentRespiratoryInfections :=
  viaPhenotype (lit gene_ETS1_bCells) (viaPhenotype (lit bCells_neutropenia) (lit neutropenia_recurrentRespiratoryInfections))
def chain_gene_BLK_bCellResponses_bCells_neutropenia_neutropenia_recurrentRespiratoryInfections :=
  viaPhenotype (lit gene_BLK_bCellResponses) (viaPhenotype (lit bCells_neutropenia) (lit neutropenia_recurrentRespiratoryInfections))
def chain_gene_PLCL2_bCellResponses_bCells_neutropenia_neutropenia_recurrentRespiratoryInfections :=
  viaPhenotype (lit gene_PLCL2_bCellResponses) (viaPhenotype (lit bCells_neutropenia) (lit neutropenia_recurrentRespiratoryInfections))
def chain_step_periodontal_bCells_bCells_neutropenia_neutropenia_recurrentRespiratoryInfections :=
  viaPhenotype (lit step_periodontal_bCells) (viaPhenotype (lit bCells_neutropenia) (lit neutropenia_recurrentRespiratoryInfections))
def chain_step_mucosa_periodontal_step_periodontal_bCells_bCells_neutropenia_neutropenia_recurrentRespiratoryInfections :=
  viaActivity (lit step_mucosa_periodontal) (viaPhenotype (lit step_periodontal_bCells) (viaPhenotype (lit bCells_neutropenia) (lit neutropenia_recurrentRespiratoryInfections)))
def chain_gene_PADI2_mucosa_step_mucosa_periodontal_step_periodontal_bCells_bCells_neutropenia_neutropenia_recurrentRespiratoryInfections :=
  viaPhenotype (lit gene_PADI2_mucosa) (viaActivity (lit step_mucosa_periodontal) (viaPhenotype (lit step_periodontal_bCells) (viaPhenotype (lit bCells_neutropenia) (lit neutropenia_recurrentRespiratoryInfections))))
def chain_neutropenia_recurrentPneumonia :=
  lit neutropenia_recurrentPneumonia
def chain_bCells_neutropenia_neutropenia_recurrentPneumonia :=
  viaPhenotype (lit bCells_neutropenia) (lit neutropenia_recurrentPneumonia)
def chain_gene_IRF4_bCells_bCells_neutropenia_neutropenia_recurrentPneumonia :=
  viaPhenotype (lit gene_IRF4_bCells) (viaPhenotype (lit bCells_neutropenia) (lit neutropenia_recurrentPneumonia))
def chain_gene_ETS1_bCells_bCells_neutropenia_neutropenia_recurrentPneumonia :=
  viaPhenotype (lit gene_ETS1_bCells) (viaPhenotype (lit bCells_neutropenia) (lit neutropenia_recurrentPneumonia))
def chain_gene_BLK_bCellResponses_bCells_neutropenia_neutropenia_recurrentPneumonia :=
  viaPhenotype (lit gene_BLK_bCellResponses) (viaPhenotype (lit bCells_neutropenia) (lit neutropenia_recurrentPneumonia))
def chain_gene_PLCL2_bCellResponses_bCells_neutropenia_neutropenia_recurrentPneumonia :=
  viaPhenotype (lit gene_PLCL2_bCellResponses) (viaPhenotype (lit bCells_neutropenia) (lit neutropenia_recurrentPneumonia))
def chain_step_periodontal_bCells_bCells_neutropenia_neutropenia_recurrentPneumonia :=
  viaPhenotype (lit step_periodontal_bCells) (viaPhenotype (lit bCells_neutropenia) (lit neutropenia_recurrentPneumonia))
def chain_step_mucosa_periodontal_step_periodontal_bCells_bCells_neutropenia_neutropenia_recurrentPneumonia :=
  viaActivity (lit step_mucosa_periodontal) (viaPhenotype (lit step_periodontal_bCells) (viaPhenotype (lit bCells_neutropenia) (lit neutropenia_recurrentPneumonia)))
def chain_gene_PADI2_mucosa_step_mucosa_periodontal_step_periodontal_bCells_bCells_neutropenia_neutropenia_recurrentPneumonia :=
  viaPhenotype (lit gene_PADI2_mucosa) (viaActivity (lit step_mucosa_periodontal) (viaPhenotype (lit step_periodontal_bCells) (viaPhenotype (lit bCells_neutropenia) (lit neutropenia_recurrentPneumonia))))
def chain_neutropenia_sinusitis :=
  lit neutropenia_sinusitis
def chain_bCells_neutropenia_neutropenia_sinusitis :=
  viaPhenotype (lit bCells_neutropenia) (lit neutropenia_sinusitis)
def chain_gene_IRF4_bCells_bCells_neutropenia_neutropenia_sinusitis :=
  viaPhenotype (lit gene_IRF4_bCells) (viaPhenotype (lit bCells_neutropenia) (lit neutropenia_sinusitis))
def chain_gene_ETS1_bCells_bCells_neutropenia_neutropenia_sinusitis :=
  viaPhenotype (lit gene_ETS1_bCells) (viaPhenotype (lit bCells_neutropenia) (lit neutropenia_sinusitis))
def chain_gene_BLK_bCellResponses_bCells_neutropenia_neutropenia_sinusitis :=
  viaPhenotype (lit gene_BLK_bCellResponses) (viaPhenotype (lit bCells_neutropenia) (lit neutropenia_sinusitis))
def chain_gene_PLCL2_bCellResponses_bCells_neutropenia_neutropenia_sinusitis :=
  viaPhenotype (lit gene_PLCL2_bCellResponses) (viaPhenotype (lit bCells_neutropenia) (lit neutropenia_sinusitis))
def chain_step_periodontal_bCells_bCells_neutropenia_neutropenia_sinusitis :=
  viaPhenotype (lit step_periodontal_bCells) (viaPhenotype (lit bCells_neutropenia) (lit neutropenia_sinusitis))
def chain_step_mucosa_periodontal_step_periodontal_bCells_bCells_neutropenia_neutropenia_sinusitis :=
  viaActivity (lit step_mucosa_periodontal) (viaPhenotype (lit step_periodontal_bCells) (viaPhenotype (lit bCells_neutropenia) (lit neutropenia_sinusitis)))
def chain_gene_PADI2_mucosa_step_mucosa_periodontal_step_periodontal_bCells_bCells_neutropenia_neutropenia_sinusitis :=
  viaPhenotype (lit gene_PADI2_mucosa) (viaActivity (lit step_mucosa_periodontal) (viaPhenotype (lit step_periodontal_bCells) (viaPhenotype (lit bCells_neutropenia) (lit neutropenia_sinusitis))))
def chain_neutropenia_immunodeficiency :=
  lit neutropenia_immunodeficiency
def chain_bCells_neutropenia_neutropenia_immunodeficiency :=
  viaPhenotype (lit bCells_neutropenia) (lit neutropenia_immunodeficiency)
def chain_gene_IRF4_bCells_bCells_neutropenia_neutropenia_immunodeficiency :=
  viaPhenotype (lit gene_IRF4_bCells) (viaPhenotype (lit bCells_neutropenia) (lit neutropenia_immunodeficiency))
def chain_gene_ETS1_bCells_bCells_neutropenia_neutropenia_immunodeficiency :=
  viaPhenotype (lit gene_ETS1_bCells) (viaPhenotype (lit bCells_neutropenia) (lit neutropenia_immunodeficiency))
def chain_gene_BLK_bCellResponses_bCells_neutropenia_neutropenia_immunodeficiency :=
  viaPhenotype (lit gene_BLK_bCellResponses) (viaPhenotype (lit bCells_neutropenia) (lit neutropenia_immunodeficiency))
def chain_gene_PLCL2_bCellResponses_bCells_neutropenia_neutropenia_immunodeficiency :=
  viaPhenotype (lit gene_PLCL2_bCellResponses) (viaPhenotype (lit bCells_neutropenia) (lit neutropenia_immunodeficiency))
def chain_step_periodontal_bCells_bCells_neutropenia_neutropenia_immunodeficiency :=
  viaPhenotype (lit step_periodontal_bCells) (viaPhenotype (lit bCells_neutropenia) (lit neutropenia_immunodeficiency))
def chain_step_mucosa_periodontal_step_periodontal_bCells_bCells_neutropenia_neutropenia_immunodeficiency :=
  viaActivity (lit step_mucosa_periodontal) (viaPhenotype (lit step_periodontal_bCells) (viaPhenotype (lit bCells_neutropenia) (lit neutropenia_immunodeficiency)))
def chain_gene_PADI2_mucosa_step_mucosa_periodontal_step_periodontal_bCells_bCells_neutropenia_neutropenia_immunodeficiency :=
  viaPhenotype (lit gene_PADI2_mucosa) (viaActivity (lit step_mucosa_periodontal) (viaPhenotype (lit step_periodontal_bCells) (viaPhenotype (lit bCells_neutropenia) (lit neutropenia_immunodeficiency))))
def chain_gene_LBH_synovialHyperplasia_synovium_limitedMobility :=
  viaPhenotype (lit gene_LBH_synovialHyperplasia) (lit synovium_limitedMobility)
def chain_step_lactate_hyperplasia_synovium_limitedMobility :=
  viaPhenotype (lit step_lactate_hyperplasia) (lit synovium_limitedMobility)
def chain_step_glycolysis_lactate_step_lactate_hyperplasia_synovium_limitedMobility :=
  viaPhenotype (lit step_glycolysis_lactate) (viaPhenotype (lit step_lactate_hyperplasia) (lit synovium_limitedMobility))
def chain_step_hypoxia_glycolysis_step_glycolysis_lactate_step_lactate_hyperplasia_synovium_limitedMobility :=
  viaProcess (lit step_hypoxia_glycolysis) (viaPhenotype (lit step_glycolysis_lactate) (viaPhenotype (lit step_lactate_hyperplasia) (lit synovium_limitedMobility)))
def chain_gene_PTPN22_autoimmuneResponse_autoimmune_nodule :=
  viaPhenotype (lit gene_PTPN22_autoimmuneResponse) (lit autoimmune_nodule)
def chain_gene_CTLA4_autoimmuneResponse_autoimmune_nodule :=
  viaPhenotype (lit gene_CTLA4_autoimmuneResponse) (lit autoimmune_nodule)
def chain_gene_ETS1_autoimmuneResponse_autoimmune_nodule :=
  viaPhenotype (lit gene_ETS1_autoimmuneResponse) (lit autoimmune_nodule)
def chain_gene_BACH2_autoimmuneResponse_autoimmune_nodule :=
  viaPhenotype (lit gene_BACH2_autoimmuneResponse) (lit autoimmune_nodule)
def chain_gene_ICOS_autoimmuneResponse_autoimmune_nodule :=
  viaPhenotype (lit gene_ICOS_autoimmuneResponse) (lit autoimmune_nodule)
def chain_gene_AIRE_autoimmuneResponse_autoimmune_nodule :=
  viaPhenotype (lit gene_AIRE_autoimmuneResponse) (lit autoimmune_nodule)
def chain_gene_CCR6_autoimmuneResponse_autoimmune_nodule :=
  viaPhenotype (lit gene_CCR6_autoimmuneResponse) (lit autoimmune_nodule)
def chain_gene_IL12B_autoimmuneResponse_autoimmune_nodule :=
  viaPhenotype (lit gene_IL12B_autoimmuneResponse) (lit autoimmune_nodule)
def chain_gene_IL23R_autoimmuneResponse_autoimmune_nodule :=
  viaPhenotype (lit gene_IL23R_autoimmuneResponse) (lit autoimmune_nodule)
def chain_gene_IL2RA_autoimmuneResponse_autoimmune_nodule :=
  viaPhenotype (lit gene_IL2RA_autoimmuneResponse) (lit autoimmune_nodule)
def chain_gene_BCL2L11_autoimmuneResponse_autoimmune_nodule :=
  viaPhenotype (lit gene_BCL2L11_autoimmuneResponse) (lit autoimmune_nodule)
def chain_gene_TAGAP_autoimmuneResponse_autoimmune_nodule :=
  viaPhenotype (lit gene_TAGAP_autoimmuneResponse) (lit autoimmune_nodule)
def chain_gene_UBASH3A_autoimmuneResponse_autoimmune_nodule :=
  viaPhenotype (lit gene_UBASH3A_autoimmuneResponse) (lit autoimmune_nodule)
def chain_gene_CD226_autoimmuneResponse_autoimmune_nodule :=
  viaPhenotype (lit gene_CD226_autoimmuneResponse) (lit autoimmune_nodule)
def chain_gene_BLK_autoimmuneResponse_autoimmune_nodule :=
  viaPhenotype (lit gene_BLK_autoimmuneResponse) (lit autoimmune_nodule)
def chain_gene_RASGRP1_autoimmuneResponse_autoimmune_nodule :=
  viaPhenotype (lit gene_RASGRP1_autoimmuneResponse) (lit autoimmune_nodule)
def chain_gene_CD83_autoimmuneResponse_autoimmune_nodule :=
  viaPhenotype (lit gene_CD83_autoimmuneResponse) (lit autoimmune_nodule)
def chain_gene_FCRL3_autoimmuneResponse_autoimmune_nodule :=
  viaPhenotype (lit gene_FCRL3_autoimmuneResponse) (lit autoimmune_nodule)
def chain_gene_ANKRD55_autoimmuneResponse_autoimmune_nodule :=
  viaPhenotype (lit gene_ANKRD55_autoimmuneResponse) (lit autoimmune_nodule)
def chain_gene_IRF4_bCells_bCells_esr :=
  viaPhenotype (lit gene_IRF4_bCells) (lit bCells_esr)
def chain_gene_ETS1_bCells_bCells_esr :=
  viaPhenotype (lit gene_ETS1_bCells) (lit bCells_esr)
def chain_gene_BLK_bCellResponses_bCells_esr :=
  viaPhenotype (lit gene_BLK_bCellResponses) (lit bCells_esr)
def chain_gene_PLCL2_bCellResponses_bCells_esr :=
  viaPhenotype (lit gene_PLCL2_bCellResponses) (lit bCells_esr)
def chain_step_periodontal_bCells_bCells_esr :=
  viaPhenotype (lit step_periodontal_bCells) (lit bCells_esr)
def chain_step_mucosa_periodontal_step_periodontal_bCells_bCells_esr :=
  viaActivity (lit step_mucosa_periodontal) (viaPhenotype (lit step_periodontal_bCells) (lit bCells_esr))
def chain_gene_PADI2_mucosa_step_mucosa_periodontal_step_periodontal_bCells_bCells_esr :=
  viaPhenotype (lit gene_PADI2_mucosa) (viaActivity (lit step_mucosa_periodontal) (viaPhenotype (lit step_periodontal_bCells) (lit bCells_esr)))
def chain_anemia_fatigue :=
  lit anemia_fatigue
def chain_cytokines_anemia_anemia_fatigue :=
  viaPhenotype (lit cytokines_anemia) (lit anemia_fatigue)
def chain_gene_IL12B_cytokines_cytokines_anemia_anemia_fatigue :=
  viaProcess (lit gene_IL12B_cytokines) (viaPhenotype (lit cytokines_anemia) (lit anemia_fatigue))
def chain_gene_IL23R_cytokines_cytokines_anemia_anemia_fatigue :=
  viaProcess (lit gene_IL23R_cytokines) (viaPhenotype (lit cytokines_anemia) (lit anemia_fatigue))
def chain_gene_IL12RB2_cytokines_cytokines_anemia_anemia_fatigue :=
  viaProcess (lit gene_IL12RB2_cytokines) (viaPhenotype (lit cytokines_anemia) (lit anemia_fatigue))
def chain_gene_GATA3_cytokines_cytokines_anemia_anemia_fatigue :=
  viaProcess (lit gene_GATA3_cytokines) (viaPhenotype (lit cytokines_anemia) (lit anemia_fatigue))
def chain_gene_IRF5_cytokines_cytokines_anemia_anemia_fatigue :=
  viaProcess (lit gene_IRF5_cytokines) (viaPhenotype (lit cytokines_anemia) (lit anemia_fatigue))
def chain_gene_TNFSF4_cytokines_cytokines_anemia_anemia_fatigue :=
  viaProcess (lit gene_TNFSF4_cytokines) (viaPhenotype (lit cytokines_anemia) (lit anemia_fatigue))
def chain_gene_CCN4_cytokines_cytokines_anemia_anemia_fatigue :=
  viaProcess (lit gene_CCN4_cytokines) (viaPhenotype (lit cytokines_anemia) (lit anemia_fatigue))
def chain_gene_EOMES_cytokines_cytokines_anemia_anemia_fatigue :=
  viaProcess (lit gene_EOMES_cytokines) (viaPhenotype (lit cytokines_anemia) (lit anemia_fatigue))
def chain_gene_FCGR2A_cytokines_cytokines_anemia_anemia_fatigue :=
  viaProcess (lit gene_FCGR2A_cytokines) (viaPhenotype (lit cytokines_anemia) (lit anemia_fatigue))
def chain_gene_IL13_cytokines_cytokines_anemia_anemia_fatigue :=
  viaProcess (lit gene_IL13_cytokines) (viaPhenotype (lit cytokines_anemia) (lit anemia_fatigue))
def chain_gene_MACIR_cytokines_cytokines_anemia_anemia_fatigue :=
  viaProcess (lit gene_MACIR_cytokines) (viaPhenotype (lit cytokines_anemia) (lit anemia_fatigue))
def chain_gene_TRAF3IP2_cytokines_cytokines_anemia_anemia_fatigue :=
  viaProcess (lit gene_TRAF3IP2_cytokines) (viaPhenotype (lit cytokines_anemia) (lit anemia_fatigue))
def chain_gene_RUNX1_cytokines_cytokines_anemia_anemia_fatigue :=
  viaProcess (lit gene_RUNX1_cytokines) (viaPhenotype (lit cytokines_anemia) (lit anemia_fatigue))
def chain_gene_REL_cytokines_cytokines_anemia_anemia_fatigue :=
  viaProcess (lit gene_REL_cytokines) (viaPhenotype (lit cytokines_anemia) (lit anemia_fatigue))
def chain_gene_TNFSF15_cytokineProduction_cytokines_anemia_anemia_fatigue :=
  viaProcess (lit gene_TNFSF15_cytokineProduction) (viaPhenotype (lit cytokines_anemia) (lit anemia_fatigue))
def chain_gene_CCL21_cytokineProduction_cytokines_anemia_anemia_fatigue :=
  viaProcess (lit gene_CCL21_cytokineProduction) (viaPhenotype (lit cytokines_anemia) (lit anemia_fatigue))
def chain_gene_FLT3_cytokines_cytokines_anemia_anemia_fatigue :=
  viaProcess (lit gene_FLT3_cytokines) (viaPhenotype (lit cytokines_anemia) (lit anemia_fatigue))
def chain_gene_SPRED2_cytokines_cytokines_anemia_anemia_fatigue :=
  viaProcess (lit gene_SPRED2_cytokines) (viaPhenotype (lit cytokines_anemia) (lit anemia_fatigue))
def chain_gene_ARID5B_cytokines_cytokines_anemia_anemia_fatigue :=
  viaProcess (lit gene_ARID5B_cytokines) (viaPhenotype (lit cytokines_anemia) (lit anemia_fatigue))
def chain_step_glycolysis_cytokines_cytokines_anemia_anemia_fatigue :=
  viaProcess (lit step_glycolysis_cytokines) (viaPhenotype (lit cytokines_anemia) (lit anemia_fatigue))
def chain_step_hypoxia_glycolysis_step_glycolysis_cytokines_cytokines_anemia_anemia_fatigue :=
  viaProcess (lit step_hypoxia_glycolysis) (viaProcess (lit step_glycolysis_cytokines) (viaPhenotype (lit cytokines_anemia) (lit anemia_fatigue)))
def chain_arthritis_arthralgia :=
  lit arthritis_arthralgia
def chain_cytokines_arthritis_arthritis_arthralgia :=
  viaPhenotype (lit cytokines_arthritis) (lit arthritis_arthralgia)
def chain_gene_IL12B_cytokines_cytokines_arthritis_arthritis_arthralgia :=
  viaProcess (lit gene_IL12B_cytokines) (viaPhenotype (lit cytokines_arthritis) (lit arthritis_arthralgia))
def chain_gene_IL23R_cytokines_cytokines_arthritis_arthritis_arthralgia :=
  viaProcess (lit gene_IL23R_cytokines) (viaPhenotype (lit cytokines_arthritis) (lit arthritis_arthralgia))
def chain_gene_IL12RB2_cytokines_cytokines_arthritis_arthritis_arthralgia :=
  viaProcess (lit gene_IL12RB2_cytokines) (viaPhenotype (lit cytokines_arthritis) (lit arthritis_arthralgia))
def chain_gene_GATA3_cytokines_cytokines_arthritis_arthritis_arthralgia :=
  viaProcess (lit gene_GATA3_cytokines) (viaPhenotype (lit cytokines_arthritis) (lit arthritis_arthralgia))
def chain_gene_IRF5_cytokines_cytokines_arthritis_arthritis_arthralgia :=
  viaProcess (lit gene_IRF5_cytokines) (viaPhenotype (lit cytokines_arthritis) (lit arthritis_arthralgia))
def chain_gene_TNFSF4_cytokines_cytokines_arthritis_arthritis_arthralgia :=
  viaProcess (lit gene_TNFSF4_cytokines) (viaPhenotype (lit cytokines_arthritis) (lit arthritis_arthralgia))
def chain_gene_CCN4_cytokines_cytokines_arthritis_arthritis_arthralgia :=
  viaProcess (lit gene_CCN4_cytokines) (viaPhenotype (lit cytokines_arthritis) (lit arthritis_arthralgia))
def chain_gene_EOMES_cytokines_cytokines_arthritis_arthritis_arthralgia :=
  viaProcess (lit gene_EOMES_cytokines) (viaPhenotype (lit cytokines_arthritis) (lit arthritis_arthralgia))
def chain_gene_FCGR2A_cytokines_cytokines_arthritis_arthritis_arthralgia :=
  viaProcess (lit gene_FCGR2A_cytokines) (viaPhenotype (lit cytokines_arthritis) (lit arthritis_arthralgia))
def chain_gene_IL13_cytokines_cytokines_arthritis_arthritis_arthralgia :=
  viaProcess (lit gene_IL13_cytokines) (viaPhenotype (lit cytokines_arthritis) (lit arthritis_arthralgia))
def chain_gene_MACIR_cytokines_cytokines_arthritis_arthritis_arthralgia :=
  viaProcess (lit gene_MACIR_cytokines) (viaPhenotype (lit cytokines_arthritis) (lit arthritis_arthralgia))
def chain_gene_TRAF3IP2_cytokines_cytokines_arthritis_arthritis_arthralgia :=
  viaProcess (lit gene_TRAF3IP2_cytokines) (viaPhenotype (lit cytokines_arthritis) (lit arthritis_arthralgia))
def chain_gene_RUNX1_cytokines_cytokines_arthritis_arthritis_arthralgia :=
  viaProcess (lit gene_RUNX1_cytokines) (viaPhenotype (lit cytokines_arthritis) (lit arthritis_arthralgia))
def chain_gene_REL_cytokines_cytokines_arthritis_arthritis_arthralgia :=
  viaProcess (lit gene_REL_cytokines) (viaPhenotype (lit cytokines_arthritis) (lit arthritis_arthralgia))
def chain_gene_TNFSF15_cytokineProduction_cytokines_arthritis_arthritis_arthralgia :=
  viaProcess (lit gene_TNFSF15_cytokineProduction) (viaPhenotype (lit cytokines_arthritis) (lit arthritis_arthralgia))
def chain_gene_CCL21_cytokineProduction_cytokines_arthritis_arthritis_arthralgia :=
  viaProcess (lit gene_CCL21_cytokineProduction) (viaPhenotype (lit cytokines_arthritis) (lit arthritis_arthralgia))
def chain_gene_FLT3_cytokines_cytokines_arthritis_arthritis_arthralgia :=
  viaProcess (lit gene_FLT3_cytokines) (viaPhenotype (lit cytokines_arthritis) (lit arthritis_arthralgia))
def chain_gene_SPRED2_cytokines_cytokines_arthritis_arthritis_arthralgia :=
  viaProcess (lit gene_SPRED2_cytokines) (viaPhenotype (lit cytokines_arthritis) (lit arthritis_arthralgia))
def chain_gene_ARID5B_cytokines_cytokines_arthritis_arthritis_arthralgia :=
  viaProcess (lit gene_ARID5B_cytokines) (viaPhenotype (lit cytokines_arthritis) (lit arthritis_arthralgia))
def chain_step_glycolysis_cytokines_cytokines_arthritis_arthritis_arthralgia :=
  viaProcess (lit step_glycolysis_cytokines) (viaPhenotype (lit cytokines_arthritis) (lit arthritis_arthralgia))
def chain_step_hypoxia_glycolysis_step_glycolysis_cytokines_cytokines_arthritis_arthritis_arthralgia :=
  viaProcess (lit step_hypoxia_glycolysis) (viaProcess (lit step_glycolysis_cytokines) (viaPhenotype (lit cytokines_arthritis) (lit arthritis_arthralgia)))
def chain_synovitis_swanNeck :=
  lit synovitis_swanNeck
def chain_autoimmune_synovitis_synovitis_swanNeck :=
  viaPhenotype (lit autoimmune_synovitis) (lit synovitis_swanNeck)
def chain_gene_PTPN22_autoimmuneResponse_autoimmune_synovitis_synovitis_swanNeck :=
  viaPhenotype (lit gene_PTPN22_autoimmuneResponse) (viaPhenotype (lit autoimmune_synovitis) (lit synovitis_swanNeck))
def chain_gene_CTLA4_autoimmuneResponse_autoimmune_synovitis_synovitis_swanNeck :=
  viaPhenotype (lit gene_CTLA4_autoimmuneResponse) (viaPhenotype (lit autoimmune_synovitis) (lit synovitis_swanNeck))
def chain_gene_ETS1_autoimmuneResponse_autoimmune_synovitis_synovitis_swanNeck :=
  viaPhenotype (lit gene_ETS1_autoimmuneResponse) (viaPhenotype (lit autoimmune_synovitis) (lit synovitis_swanNeck))
def chain_gene_BACH2_autoimmuneResponse_autoimmune_synovitis_synovitis_swanNeck :=
  viaPhenotype (lit gene_BACH2_autoimmuneResponse) (viaPhenotype (lit autoimmune_synovitis) (lit synovitis_swanNeck))
def chain_gene_ICOS_autoimmuneResponse_autoimmune_synovitis_synovitis_swanNeck :=
  viaPhenotype (lit gene_ICOS_autoimmuneResponse) (viaPhenotype (lit autoimmune_synovitis) (lit synovitis_swanNeck))
def chain_gene_AIRE_autoimmuneResponse_autoimmune_synovitis_synovitis_swanNeck :=
  viaPhenotype (lit gene_AIRE_autoimmuneResponse) (viaPhenotype (lit autoimmune_synovitis) (lit synovitis_swanNeck))
def chain_gene_CCR6_autoimmuneResponse_autoimmune_synovitis_synovitis_swanNeck :=
  viaPhenotype (lit gene_CCR6_autoimmuneResponse) (viaPhenotype (lit autoimmune_synovitis) (lit synovitis_swanNeck))
def chain_gene_IL12B_autoimmuneResponse_autoimmune_synovitis_synovitis_swanNeck :=
  viaPhenotype (lit gene_IL12B_autoimmuneResponse) (viaPhenotype (lit autoimmune_synovitis) (lit synovitis_swanNeck))
def chain_gene_IL23R_autoimmuneResponse_autoimmune_synovitis_synovitis_swanNeck :=
  viaPhenotype (lit gene_IL23R_autoimmuneResponse) (viaPhenotype (lit autoimmune_synovitis) (lit synovitis_swanNeck))
def chain_gene_IL2RA_autoimmuneResponse_autoimmune_synovitis_synovitis_swanNeck :=
  viaPhenotype (lit gene_IL2RA_autoimmuneResponse) (viaPhenotype (lit autoimmune_synovitis) (lit synovitis_swanNeck))
def chain_gene_BCL2L11_autoimmuneResponse_autoimmune_synovitis_synovitis_swanNeck :=
  viaPhenotype (lit gene_BCL2L11_autoimmuneResponse) (viaPhenotype (lit autoimmune_synovitis) (lit synovitis_swanNeck))
def chain_gene_TAGAP_autoimmuneResponse_autoimmune_synovitis_synovitis_swanNeck :=
  viaPhenotype (lit gene_TAGAP_autoimmuneResponse) (viaPhenotype (lit autoimmune_synovitis) (lit synovitis_swanNeck))
def chain_gene_UBASH3A_autoimmuneResponse_autoimmune_synovitis_synovitis_swanNeck :=
  viaPhenotype (lit gene_UBASH3A_autoimmuneResponse) (viaPhenotype (lit autoimmune_synovitis) (lit synovitis_swanNeck))
def chain_gene_CD226_autoimmuneResponse_autoimmune_synovitis_synovitis_swanNeck :=
  viaPhenotype (lit gene_CD226_autoimmuneResponse) (viaPhenotype (lit autoimmune_synovitis) (lit synovitis_swanNeck))
def chain_gene_BLK_autoimmuneResponse_autoimmune_synovitis_synovitis_swanNeck :=
  viaPhenotype (lit gene_BLK_autoimmuneResponse) (viaPhenotype (lit autoimmune_synovitis) (lit synovitis_swanNeck))
def chain_gene_RASGRP1_autoimmuneResponse_autoimmune_synovitis_synovitis_swanNeck :=
  viaPhenotype (lit gene_RASGRP1_autoimmuneResponse) (viaPhenotype (lit autoimmune_synovitis) (lit synovitis_swanNeck))
def chain_gene_CD83_autoimmuneResponse_autoimmune_synovitis_synovitis_swanNeck :=
  viaPhenotype (lit gene_CD83_autoimmuneResponse) (viaPhenotype (lit autoimmune_synovitis) (lit synovitis_swanNeck))
def chain_gene_FCRL3_autoimmuneResponse_autoimmune_synovitis_synovitis_swanNeck :=
  viaPhenotype (lit gene_FCRL3_autoimmuneResponse) (viaPhenotype (lit autoimmune_synovitis) (lit synovitis_swanNeck))
def chain_gene_ANKRD55_autoimmuneResponse_autoimmune_synovitis_synovitis_swanNeck :=
  viaPhenotype (lit gene_ANKRD55_autoimmuneResponse) (viaPhenotype (lit autoimmune_synovitis) (lit synovitis_swanNeck))
def chain_gene_PTPN22_autoimmuneResponse_autoimmune_abnormalLymphocytes :=
  viaPhenotype (lit gene_PTPN22_autoimmuneResponse) (lit autoimmune_abnormalLymphocytes)
def chain_gene_CTLA4_autoimmuneResponse_autoimmune_abnormalLymphocytes :=
  viaPhenotype (lit gene_CTLA4_autoimmuneResponse) (lit autoimmune_abnormalLymphocytes)
def chain_gene_ETS1_autoimmuneResponse_autoimmune_abnormalLymphocytes :=
  viaPhenotype (lit gene_ETS1_autoimmuneResponse) (lit autoimmune_abnormalLymphocytes)
def chain_gene_BACH2_autoimmuneResponse_autoimmune_abnormalLymphocytes :=
  viaPhenotype (lit gene_BACH2_autoimmuneResponse) (lit autoimmune_abnormalLymphocytes)
def chain_gene_ICOS_autoimmuneResponse_autoimmune_abnormalLymphocytes :=
  viaPhenotype (lit gene_ICOS_autoimmuneResponse) (lit autoimmune_abnormalLymphocytes)
def chain_gene_AIRE_autoimmuneResponse_autoimmune_abnormalLymphocytes :=
  viaPhenotype (lit gene_AIRE_autoimmuneResponse) (lit autoimmune_abnormalLymphocytes)
def chain_gene_CCR6_autoimmuneResponse_autoimmune_abnormalLymphocytes :=
  viaPhenotype (lit gene_CCR6_autoimmuneResponse) (lit autoimmune_abnormalLymphocytes)
def chain_gene_IL12B_autoimmuneResponse_autoimmune_abnormalLymphocytes :=
  viaPhenotype (lit gene_IL12B_autoimmuneResponse) (lit autoimmune_abnormalLymphocytes)
def chain_gene_IL23R_autoimmuneResponse_autoimmune_abnormalLymphocytes :=
  viaPhenotype (lit gene_IL23R_autoimmuneResponse) (lit autoimmune_abnormalLymphocytes)
def chain_gene_IL2RA_autoimmuneResponse_autoimmune_abnormalLymphocytes :=
  viaPhenotype (lit gene_IL2RA_autoimmuneResponse) (lit autoimmune_abnormalLymphocytes)
def chain_gene_BCL2L11_autoimmuneResponse_autoimmune_abnormalLymphocytes :=
  viaPhenotype (lit gene_BCL2L11_autoimmuneResponse) (lit autoimmune_abnormalLymphocytes)
def chain_gene_TAGAP_autoimmuneResponse_autoimmune_abnormalLymphocytes :=
  viaPhenotype (lit gene_TAGAP_autoimmuneResponse) (lit autoimmune_abnormalLymphocytes)
def chain_gene_UBASH3A_autoimmuneResponse_autoimmune_abnormalLymphocytes :=
  viaPhenotype (lit gene_UBASH3A_autoimmuneResponse) (lit autoimmune_abnormalLymphocytes)
def chain_gene_CD226_autoimmuneResponse_autoimmune_abnormalLymphocytes :=
  viaPhenotype (lit gene_CD226_autoimmuneResponse) (lit autoimmune_abnormalLymphocytes)
def chain_gene_BLK_autoimmuneResponse_autoimmune_abnormalLymphocytes :=
  viaPhenotype (lit gene_BLK_autoimmuneResponse) (lit autoimmune_abnormalLymphocytes)
def chain_gene_RASGRP1_autoimmuneResponse_autoimmune_abnormalLymphocytes :=
  viaPhenotype (lit gene_RASGRP1_autoimmuneResponse) (lit autoimmune_abnormalLymphocytes)
def chain_gene_CD83_autoimmuneResponse_autoimmune_abnormalLymphocytes :=
  viaPhenotype (lit gene_CD83_autoimmuneResponse) (lit autoimmune_abnormalLymphocytes)
def chain_gene_FCRL3_autoimmuneResponse_autoimmune_abnormalLymphocytes :=
  viaPhenotype (lit gene_FCRL3_autoimmuneResponse) (lit autoimmune_abnormalLymphocytes)
def chain_gene_ANKRD55_autoimmuneResponse_autoimmune_abnormalLymphocytes :=
  viaPhenotype (lit gene_ANKRD55_autoimmuneResponse) (lit autoimmune_abnormalLymphocytes)
def chain_gene_IRF4_bCells_bCells_splenomegaly :=
  viaPhenotype (lit gene_IRF4_bCells) (lit bCells_splenomegaly)
def chain_gene_ETS1_bCells_bCells_splenomegaly :=
  viaPhenotype (lit gene_ETS1_bCells) (lit bCells_splenomegaly)
def chain_gene_BLK_bCellResponses_bCells_splenomegaly :=
  viaPhenotype (lit gene_BLK_bCellResponses) (lit bCells_splenomegaly)
def chain_gene_PLCL2_bCellResponses_bCells_splenomegaly :=
  viaPhenotype (lit gene_PLCL2_bCellResponses) (lit bCells_splenomegaly)
def chain_step_periodontal_bCells_bCells_splenomegaly :=
  viaPhenotype (lit step_periodontal_bCells) (lit bCells_splenomegaly)
def chain_step_mucosa_periodontal_step_periodontal_bCells_bCells_splenomegaly :=
  viaActivity (lit step_mucosa_periodontal) (viaPhenotype (lit step_periodontal_bCells) (lit bCells_splenomegaly))
def chain_gene_PADI2_mucosa_step_mucosa_periodontal_step_periodontal_bCells_bCells_splenomegaly :=
  viaPhenotype (lit gene_PADI2_mucosa) (viaActivity (lit step_mucosa_periodontal) (viaPhenotype (lit step_periodontal_bCells) (lit bCells_splenomegaly)))
def chain_abnormalLymphocytes_splenomegaly :=
  lit abnormalLymphocytes_splenomegaly
def chain_autoimmune_abnormalLymphocytes_abnormalLymphocytes_splenomegaly :=
  viaPhenotype (lit autoimmune_abnormalLymphocytes) (lit abnormalLymphocytes_splenomegaly)
def chain_gene_PTPN22_autoimmuneResponse_autoimmune_abnormalLymphocytes_abnormalLymphocytes_splenomegaly :=
  viaPhenotype (lit gene_PTPN22_autoimmuneResponse) (viaPhenotype (lit autoimmune_abnormalLymphocytes) (lit abnormalLymphocytes_splenomegaly))
def chain_gene_CTLA4_autoimmuneResponse_autoimmune_abnormalLymphocytes_abnormalLymphocytes_splenomegaly :=
  viaPhenotype (lit gene_CTLA4_autoimmuneResponse) (viaPhenotype (lit autoimmune_abnormalLymphocytes) (lit abnormalLymphocytes_splenomegaly))
def chain_gene_ETS1_autoimmuneResponse_autoimmune_abnormalLymphocytes_abnormalLymphocytes_splenomegaly :=
  viaPhenotype (lit gene_ETS1_autoimmuneResponse) (viaPhenotype (lit autoimmune_abnormalLymphocytes) (lit abnormalLymphocytes_splenomegaly))
def chain_gene_BACH2_autoimmuneResponse_autoimmune_abnormalLymphocytes_abnormalLymphocytes_splenomegaly :=
  viaPhenotype (lit gene_BACH2_autoimmuneResponse) (viaPhenotype (lit autoimmune_abnormalLymphocytes) (lit abnormalLymphocytes_splenomegaly))
def chain_gene_ICOS_autoimmuneResponse_autoimmune_abnormalLymphocytes_abnormalLymphocytes_splenomegaly :=
  viaPhenotype (lit gene_ICOS_autoimmuneResponse) (viaPhenotype (lit autoimmune_abnormalLymphocytes) (lit abnormalLymphocytes_splenomegaly))
def chain_gene_AIRE_autoimmuneResponse_autoimmune_abnormalLymphocytes_abnormalLymphocytes_splenomegaly :=
  viaPhenotype (lit gene_AIRE_autoimmuneResponse) (viaPhenotype (lit autoimmune_abnormalLymphocytes) (lit abnormalLymphocytes_splenomegaly))
def chain_gene_CCR6_autoimmuneResponse_autoimmune_abnormalLymphocytes_abnormalLymphocytes_splenomegaly :=
  viaPhenotype (lit gene_CCR6_autoimmuneResponse) (viaPhenotype (lit autoimmune_abnormalLymphocytes) (lit abnormalLymphocytes_splenomegaly))
def chain_gene_IL12B_autoimmuneResponse_autoimmune_abnormalLymphocytes_abnormalLymphocytes_splenomegaly :=
  viaPhenotype (lit gene_IL12B_autoimmuneResponse) (viaPhenotype (lit autoimmune_abnormalLymphocytes) (lit abnormalLymphocytes_splenomegaly))
def chain_gene_IL23R_autoimmuneResponse_autoimmune_abnormalLymphocytes_abnormalLymphocytes_splenomegaly :=
  viaPhenotype (lit gene_IL23R_autoimmuneResponse) (viaPhenotype (lit autoimmune_abnormalLymphocytes) (lit abnormalLymphocytes_splenomegaly))
def chain_gene_IL2RA_autoimmuneResponse_autoimmune_abnormalLymphocytes_abnormalLymphocytes_splenomegaly :=
  viaPhenotype (lit gene_IL2RA_autoimmuneResponse) (viaPhenotype (lit autoimmune_abnormalLymphocytes) (lit abnormalLymphocytes_splenomegaly))
def chain_gene_BCL2L11_autoimmuneResponse_autoimmune_abnormalLymphocytes_abnormalLymphocytes_splenomegaly :=
  viaPhenotype (lit gene_BCL2L11_autoimmuneResponse) (viaPhenotype (lit autoimmune_abnormalLymphocytes) (lit abnormalLymphocytes_splenomegaly))
def chain_gene_TAGAP_autoimmuneResponse_autoimmune_abnormalLymphocytes_abnormalLymphocytes_splenomegaly :=
  viaPhenotype (lit gene_TAGAP_autoimmuneResponse) (viaPhenotype (lit autoimmune_abnormalLymphocytes) (lit abnormalLymphocytes_splenomegaly))
def chain_gene_UBASH3A_autoimmuneResponse_autoimmune_abnormalLymphocytes_abnormalLymphocytes_splenomegaly :=
  viaPhenotype (lit gene_UBASH3A_autoimmuneResponse) (viaPhenotype (lit autoimmune_abnormalLymphocytes) (lit abnormalLymphocytes_splenomegaly))
def chain_gene_CD226_autoimmuneResponse_autoimmune_abnormalLymphocytes_abnormalLymphocytes_splenomegaly :=
  viaPhenotype (lit gene_CD226_autoimmuneResponse) (viaPhenotype (lit autoimmune_abnormalLymphocytes) (lit abnormalLymphocytes_splenomegaly))
def chain_gene_BLK_autoimmuneResponse_autoimmune_abnormalLymphocytes_abnormalLymphocytes_splenomegaly :=
  viaPhenotype (lit gene_BLK_autoimmuneResponse) (viaPhenotype (lit autoimmune_abnormalLymphocytes) (lit abnormalLymphocytes_splenomegaly))
def chain_gene_RASGRP1_autoimmuneResponse_autoimmune_abnormalLymphocytes_abnormalLymphocytes_splenomegaly :=
  viaPhenotype (lit gene_RASGRP1_autoimmuneResponse) (viaPhenotype (lit autoimmune_abnormalLymphocytes) (lit abnormalLymphocytes_splenomegaly))
def chain_gene_CD83_autoimmuneResponse_autoimmune_abnormalLymphocytes_abnormalLymphocytes_splenomegaly :=
  viaPhenotype (lit gene_CD83_autoimmuneResponse) (viaPhenotype (lit autoimmune_abnormalLymphocytes) (lit abnormalLymphocytes_splenomegaly))
def chain_gene_FCRL3_autoimmuneResponse_autoimmune_abnormalLymphocytes_abnormalLymphocytes_splenomegaly :=
  viaPhenotype (lit gene_FCRL3_autoimmuneResponse) (viaPhenotype (lit autoimmune_abnormalLymphocytes) (lit abnormalLymphocytes_splenomegaly))
def chain_gene_ANKRD55_autoimmuneResponse_autoimmune_abnormalLymphocytes_abnormalLymphocytes_splenomegaly :=
  viaPhenotype (lit gene_ANKRD55_autoimmuneResponse) (viaPhenotype (lit autoimmune_abnormalLymphocytes) (lit abnormalLymphocytes_splenomegaly))

end BioLean.Diseases.RheumatoidArthritis
