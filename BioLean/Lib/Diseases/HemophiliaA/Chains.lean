import BioLean.Lib.Diseases.HemophiliaA.Statements
import BioLean.Lib.Diseases.HemophiliaA.SymptomStatements

/-! Rendered by `scripts/diseases/skeleton_chains.py` from `data/evidence/hemophilia_a_links.json` and `data/evidence/hemophilia_a_symptom_links.json`. Do not edit by hand.
One derivation per stated link to a symptom and per first stated step (root) that leads to it. -/

namespace BioLean.Diseases.HemophiliaA
open Derivation

def chain_st_factorVIIIDeficiency_prolongedAPTT := lit st_factorVIIIDeficiency_prolongedAPTT
def chain_st_alloimmuneFVIIIInhibitorResponse_fviiiInhibitorDevelopment := lit st_alloimmuneFVIIIInhibitorResponse_fviiiInhibitorDevelopment
def chain_st_defectiveTAFIActivationAndPrematureFibrinolysis_hemarthrosis := viaPhenotype (lit st_impairedThrombinGeneration_defectiveTAFIActivationAndPrematureFibrinolysis) (lit st_defectiveTAFIActivationAndPrematureFibrinolysis_hemarthrosis)
def chain_st_hemarthrosis_jointSwelling := viaPhenotype (viaPhenotype (lit st_impairedThrombinGeneration_defectiveTAFIActivationAndPrematureFibrinolysis) (lit st_defectiveTAFIActivationAndPrematureFibrinolysis_hemarthrosis)) (lit st_hemarthrosis_jointSwelling)
def chain_st_hemarthrosis_osteoarthritis := viaPhenotype (viaPhenotype (lit st_impairedThrombinGeneration_defectiveTAFIActivationAndPrematureFibrinolysis) (lit st_defectiveTAFIActivationAndPrematureFibrinolysis_hemarthrosis)) (lit st_hemarthrosis_osteoarthritis)
def chain_st_hemarthrosis_arthralgia := viaPhenotype (viaPhenotype (lit st_impairedThrombinGeneration_defectiveTAFIActivationAndPrematureFibrinolysis) (lit st_defectiveTAFIActivationAndPrematureFibrinolysis_hemarthrosis)) (lit st_hemarthrosis_arthralgia)

end BioLean.Diseases.HemophiliaA
