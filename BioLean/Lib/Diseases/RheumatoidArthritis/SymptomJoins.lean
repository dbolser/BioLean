import BioLean.Lib.Diseases.RheumatoidArthritis.SymptomStatements

/-! Rendered by `scripts/diseases/render_joins.py` from `data/evidence/rheumatoid_arthritis_symptom_links.json`. Do not edit by hand.
One derivation per checklist gene, treatment or symptom whose link has a statement (tasks G3.8, G3.13). -/

namespace BioLean.Diseases.RheumatoidArthritis
open Derivation

-- synovium_jointSwelling: no statement, no join.
def join_cytokines_arthritis : Derivation (.effect s_inflammatoryCytokineProduction .pos (.phenotype p_erosiveArthritis)) := lit cytokines_arthritis
-- destruction_jointDeformity: no statement, no join.
-- synovium_swanNeck: no statement, no join.
-- cytokines_fatigue: no statement, no join.
def join_cytokines_anemia : Derivation (.effect s_inflammatoryCytokineProduction .pos (.phenotype p_anemiaOfChronicDisease)) := lit cytokines_anemia
def join_bCells_vasculitis : Derivation (.effect s_bCellAndPlasmaCellResponses .pos (.phenotype p_vasculitis)) := lit bCells_vasculitis
-- autoimmune_lymphadenopathy: no statement, no join.
-- centralPain_arthralgia: no statement, no join.
-- jakStat_crp: no statement, no join.
def join_nets_acpa : Derivation (.effect s_neutrophilExtracellularTrapFormation .pos (.phenotype acpaPositivity)) := lit nets_acpa
def join_bCells_rf : Derivation (.effect s_bCellAndPlasmaCellResponses .pos (.phenotype rheumatoidFactorPositive)) := lit bCells_rf
-- cytokines_jointStiffness: no statement, no join.
-- cytokines_weightLoss: no statement, no join.
-- cytokines_fever: no statement, no join.
-- cytokines_esr: no statement, no join.
-- autoimmune_polyarthritis: no statement, no join.
-- autoimmune_synovitis: no statement, no join.
-- synovium_ipErosions: no statement, no join.
-- synovium_tenosynovitis: no statement, no join.
-- synovium_osteolysis: no statement, no join.
-- destruction_limitedMobility: no statement, no join.
-- bCells_nodule: no statement, no join.
-- bCells_neutropenia: no statement, no join.

end BioLean.Diseases.RheumatoidArthritis
