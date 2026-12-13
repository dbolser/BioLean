import BioLean.Lib.Diseases.HemophiliaA.Statements

/-! Rendered by `scripts/diseases/skeleton_chains.py` from `data/evidence/hemophilia_a_links.json`. Do not edit by hand.
One derivation per stated link to a symptom and per first stated step (root) that leads to it. -/

namespace BioLean.Diseases.HemophiliaA
open Derivation

def chain_st_factorVIIIDeficiency_prolongedAPTT := lit st_factorVIIIDeficiency_prolongedAPTT
def chain_st_alloimmuneFVIIIInhibitorResponse_fviiiInhibitorDevelopment := lit st_alloimmuneFVIIIInhibitorResponse_fviiiInhibitorDevelopment
def chain_st_defectiveTAFIActivationAndPrematureFibrinolysis_hemarthrosis := viaPhenotype (lit st_impairedThrombinGeneration_defectiveTAFIActivationAndPrematureFibrinolysis) (lit st_defectiveTAFIActivationAndPrematureFibrinolysis_hemarthrosis)

end BioLean.Diseases.HemophiliaA
