import BioLean.Lib.Diseases.ColorectalCancer.Statements

/-! Rendered by `scripts/diseases/skeleton_chains.py` from `data/evidence/colorectal_cancer_links.json`. Do not edit by hand.
One derivation per stated link to a symptom and per first stated step (root) that leads to it. -/

namespace BioLean.Diseases.ColorectalCancer
open Derivation

def chain_st_liverTropismAndHepaticColonization_jaundice := viaPhenotype (viaPhenotype (viaPhenotype (viaPhenotype (lit st_apcLossInIntestinalStemCells_wntAndRASPathwayCooperation) (lit st_wntAndRASPathwayCooperation_emtLinkedInvasiveDissemination)) (lit st_emtLinkedInvasiveDissemination_anoikisEscape)) (lit st_anoikisEscape_liverTropismAndHepaticColonization)) (lit st_liverTropismAndHepaticColonization_jaundice)
def chain_st_adenomaCarcinomaSequence_hematochezia := viaPhenotype (lit st_gucy2cTumorSuppressiveAxisSilencing_adenomaCarcinomaSequence) (lit st_adenomaCarcinomaSequence_hematochezia)
def chain_st_adenomaCarcinomaSequence_anemia := viaPhenotype (lit st_gucy2cTumorSuppressiveAxisSilencing_adenomaCarcinomaSequence) (lit st_adenomaCarcinomaSequence_anemia)
def chain_st_adenomaCarcinomaSequence_weightLoss := viaPhenotype (lit st_gucy2cTumorSuppressiveAxisSilencing_adenomaCarcinomaSequence) (lit st_adenomaCarcinomaSequence_weightLoss)
def chain_st_emtLinkedInvasiveDissemination_lymphadenopathy := viaPhenotype (viaPhenotype (lit st_apcLossInIntestinalStemCells_wntAndRASPathwayCooperation) (lit st_wntAndRASPathwayCooperation_emtLinkedInvasiveDissemination)) (lit st_emtLinkedInvasiveDissemination_lymphadenopathy)

end BioLean.Diseases.ColorectalCancer
