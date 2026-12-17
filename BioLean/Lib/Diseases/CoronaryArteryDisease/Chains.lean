import BioLean.Lib.Diseases.CoronaryArteryDisease.Statements

/-! Rendered by `scripts/diseases/skeleton_chains.py` from `data/evidence/coronary_artery_disease_links.json`. Do not edit by hand.
One derivation per stated link to a symptom and per first stated step (root) that leads to it. -/

namespace BioLean.Diseases.CoronaryArteryDisease
open Derivation

def chain_st_plaqueRuptureAndThrombosis_myocardialInfarction := viaProcess (lit st_advancedAtheromaWithNecroticCoreAndFibrousCap_plaqueRuptureAndThrombosis) (lit st_plaqueRuptureAndThrombosis_myocardialInfarction)
def chain_st_plaqueRuptureAndThrombosis_myocardialInfarction_bar_from_s_plaqueRuptureAndThrombosis := lit st_plaqueRuptureAndThrombosis_myocardialInfarction

end BioLean.Diseases.CoronaryArteryDisease
