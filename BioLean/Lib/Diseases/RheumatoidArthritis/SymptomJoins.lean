import BioLean.Lib.Diseases.RheumatoidArthritis.SymptomStatements

/-! Rendered by `scripts/diseases/render_joins.py` from `data/evidence/rheumatoid_arthritis_symptom_links.json`. Do not edit by hand.
One derivation per checklist gene, treatment or symptom whose link has a statement (tasks G3.8, G3.13). -/

namespace BioLean.Diseases.RheumatoidArthritis
open Derivation

def join_synovium_jointSwelling : Derivation (.effect s_synovialHyperplasia .pos (.phenotype p_jointSwelling)) := lit synovium_jointSwelling
def join_cytokines_arthritis : Derivation (.effect s_inflammatoryCytokineProduction .pos (.phenotype p_erosiveArthritis)) := lit cytokines_arthritis
def join_destruction_jointDeformity : Derivation (.effect s_cartilageAndBoneDestruction .pos (.phenotype p_jointDeformity)) := lit destruction_jointDeformity
-- synovium_swanNeck: no statement, no join.
-- cytokines_fatigue: no statement, no join.
def join_cytokines_anemia : Derivation (.effect s_inflammatoryCytokineProduction .pos (.phenotype p_anemiaOfChronicDisease)) := lit cytokines_anemia
def join_bCells_vasculitis : Derivation (.effect s_bCellAndPlasmaCellResponses .pos (.phenotype p_vasculitis)) := lit bCells_vasculitis
-- autoimmune_lymphadenopathy: no statement, no join.
def join_bCells_lymphadenopathy : Derivation (.effect s_bCellAndPlasmaCellResponses .pos (.phenotype p_lymphadenopathy)) := lit bCells_lymphadenopathy
-- centralPain_arthralgia: no statement, no join.
def join_jakStat_crp : Derivation (.effect s_jakSTATSignaling .pos (.phenotype elevatedCRP)) := lit jakStat_crp
def join_cytokines_crp : Derivation (.effect s_inflammatoryCytokineProduction .pos (.phenotype elevatedCRP)) := lit cytokines_crp
def join_nets_acpa : Derivation (.effect s_neutrophilExtracellularTrapFormation .pos (.phenotype acpaPositivity)) := lit nets_acpa
def join_bCells_rf : Derivation (.effect s_bCellAndPlasmaCellResponses .pos (.phenotype rheumatoidFactorPositive)) := lit bCells_rf
def join_cytokines_jointStiffness : Derivation (.effect s_inflammatoryCytokineProduction .pos (.phenotype jointStiffness)) := lit cytokines_jointStiffness
def join_cytokines_weightLoss : Derivation (.effect s_inflammatoryCytokineProduction .pos (.phenotype weightLoss)) := lit cytokines_weightLoss
def join_cytokines_fever : Derivation (.effect s_inflammatoryCytokineProduction .pos (.phenotype fever)) := lit cytokines_fever
def join_cytokines_esr : Derivation (.effect s_inflammatoryCytokineProduction .pos (.phenotype elevatedESR)) := lit cytokines_esr
-- jakStat_esr: no statement, no join.
-- autoimmune_polyarthritis: no statement, no join.
def join_autoimmune_synovitis : Derivation (.effect s_autoimmuneResponse .pos (.phenotype synovitis)) := lit autoimmune_synovitis
-- synovium_ipErosions: no statement, no join.
-- synovium_tenosynovitis: no statement, no join.
def join_synovium_osteolysis : Derivation (.effect s_synovialHyperplasia .pos (.phenotype osteolysis)) := lit synovium_osteolysis
def join_destruction_limitedMobility : Derivation (.effect s_cartilageAndBoneDestruction .pos (.phenotype limitationOfJointMobility)) := lit destruction_limitedMobility
def join_bCells_nodule : Derivation (.effect s_bCellAndPlasmaCellResponses .pos (.phenotype subcutaneousNodule)) := lit bCells_nodule
def join_bCells_neutropenia : Derivation (.effect s_bCellAndPlasmaCellResponses .pos (.phenotype neutropenia)) := lit bCells_neutropenia
def join_neutropenia_recurrentInfections :=
  viaPhenotype (join_bCells_neutropenia) (lit neutropenia_recurrentInfections)
def join_neutropenia_recurrentRespiratoryInfections :=
  viaPhenotype (join_bCells_neutropenia) (lit neutropenia_recurrentRespiratoryInfections)
def join_neutropenia_recurrentPneumonia :=
  viaPhenotype (join_bCells_neutropenia) (lit neutropenia_recurrentPneumonia)
def join_neutropenia_sinusitis :=
  viaPhenotype (join_bCells_neutropenia) (lit neutropenia_sinusitis)
-- neutropenia_chronicOtitisMedia: no statement, no join.
-- neutropenia_recurrentPharyngitis: no statement, no join.
-- neutropenia_rhinitis: no statement, no join.
def join_neutropenia_immunodeficiency :=
  viaPhenotype (join_bCells_neutropenia) (lit neutropenia_immunodeficiency)
def join_synovium_limitedMobility : Derivation (.effect s_synovialHyperplasia .pos (.phenotype limitationOfJointMobility)) := lit synovium_limitedMobility
def join_autoimmune_nodule : Derivation (.effect s_autoimmuneResponse .pos (.phenotype subcutaneousNodule)) := lit autoimmune_nodule
-- cytokines_jointSwelling: no statement, no join.
def join_bCells_esr : Derivation (.effect s_bCellAndPlasmaCellResponses .pos (.phenotype elevatedESR)) := lit bCells_esr
def join_anemia_fatigue :=
  viaPhenotype (join_cytokines_anemia) (lit anemia_fatigue)
def join_arthritis_arthralgia :=
  viaPhenotype (join_cytokines_arthritis) (lit arthritis_arthralgia)
def join_synovitis_swanNeck :=
  viaPhenotype (join_autoimmune_synovitis) (lit synovitis_swanNeck)
def join_autoimmune_abnormalLymphocytes : Derivation (.effect s_autoimmuneResponse .pos (.phenotype abnormalLymphocyteMorphology)) := lit autoimmune_abnormalLymphocytes
def join_bCells_splenomegaly : Derivation (.effect s_bCellAndPlasmaCellResponses .pos (.phenotype splenomegaly)) := lit bCells_splenomegaly
def join_abnormalLymphocytes_splenomegaly :=
  viaPhenotype (join_autoimmune_abnormalLymphocytes) (lit abnormalLymphocytes_splenomegaly)

end BioLean.Diseases.RheumatoidArthritis
