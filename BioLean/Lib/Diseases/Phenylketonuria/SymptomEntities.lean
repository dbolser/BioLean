import BioLean.Lib.Diseases.Phenylketonuria

/-! Checklist symptoms the DisMech skeleton does not name, placed under a step by HPO's is_a hierarchy or by
anatomy (or by a person, `symptom_placement.HAND`). Rendered by `scripts/diseases/symptom_placement.py links`. Do not edit by hand. -/

namespace BioLean.Diseases.Phenylketonuria

def p_blueIrides : Entity .phenotype := ⟨"HP:0000635", "Blue irides"⟩
def p_psychosis : Entity .phenotype := ⟨"HP:0000709", "Psychosis"⟩
def p_aggressiveBehavior : Entity .phenotype := ⟨"HP:0000718", "Aggressive behavior"⟩
def p_compulsiveBehaviors : Entity .phenotype := ⟨"HP:0000722", "Compulsive behaviors"⟩
def p_irritability : Entity .phenotype := ⟨"HP:0000737", "Irritability"⟩
def p_selfMutilation : Entity .phenotype := ⟨"HP:0000742", "Self-mutilation"⟩
def p_hyperactivity : Entity .phenotype := ⟨"HP:0000752", "Hyperactivity"⟩
def p_hyperreflexia : Entity .phenotype := ⟨"HP:0001347", "Hyperreflexia"⟩
def p_fairHair : Entity .phenotype := ⟨"HP:0002286", "Fair hair"⟩
def p_cerebralCalcification : Entity .phenotype := ⟨"HP:0002514", "Cerebral calcification"⟩
def p_phenylpyruvicAcidemia : Entity .phenotype := ⟨"HP:0004920", "Phenylpyruvic acidemia"⟩
def p_reducedPhenylalanineHydroxylaseLevel : Entity .phenotype := ⟨"HP:0005982", "Reduced phenylalanine hydroxylase level"⟩
def p_attentionDeficitHyperactivityDisorder : Entity .phenotype := ⟨"HP:0007018", "Attention deficit hyperactivity disorder"⟩
def p_generalizedHypopigmentation : Entity .phenotype := ⟨"HP:0007513", "Generalized hypopigmentation"⟩
def p_severeIntellectualDisability : Entity .phenotype := ⟨"HP:0010864", "Severe intellectual disability"⟩
def p_elevatedUrinaryPhenylpyruvicAcidLevel : Entity .phenotype := ⟨"HP:0034458", "Elevated urinary phenylpyruvic acid level"⟩
def p_scleroderma : Entity .phenotype := ⟨"HP:0100324", "Scleroderma"⟩
def p_increasedLevelOfHippuricAcidInUrine : Entity .phenotype := ⟨"HP:0410066", "Increased level of hippuric acid in urine"⟩
def p_elevatedUrinaryGammaGlutamylphenylalanineLevel : Entity .phenotype := ⟨"HP:6000281", "Elevated urinary gamma-glutamylphenylalanine level"⟩

end BioLean.Diseases.Phenylketonuria
