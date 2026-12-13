import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `Netherton_Syndrome.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.NethertonSyndrome
open BioLean.Disease

/-! ## Steps -/

def s_spink5LossOfFunctionVariants : Entity .phenotype := ⟨"BIOLEAN:netherton_syndrome.spink5_loss_of_function_variants", "SPINK5 loss-of-function variants"⟩
def s_lektiProteinDeficiency : Entity .phenotype := ⟨"BIOLEAN:netherton_syndrome.lekti_protein_deficiency", "LEKTI protein deficiency"⟩
def s_uncheckedEpidermalKallikreinProteaseActivity : Entity .process := (⟨"GO:0006508", "proteolysis"⟩ : Entity .process).inCtx { anatomy := some (⟨"UBERON:0002027", "stratum corneum of epidermis"⟩ : Entity .anatomy), cellType := some (⟨"CL:0000312", "keratinocyte"⟩ : Entity .cellType) }
def s_corneodesmosomeDegradationAndAcceleratedDesquamation : Entity .phenotype := ⟨"BIOLEAN:netherton_syndrome.corneodesmosome_degradation_and_accelerated_desquamation", "Corneodesmosome degradation and accelerated desquamation"⟩
def s_epidermalBarrierBreakdownAndIncreasedTransepidermalWaterLoss : Entity .phenotype := ⟨"BIOLEAN:netherton_syndrome.epidermal_barrier_breakdown_and_increased_transepidermal_water_loss", "Epidermal barrier breakdown and increased transepidermal water loss"⟩
def s_klkMediatedIL36CytokineProcessing : Entity .phenotype := ⟨"BIOLEAN:netherton_syndrome.klk_mediated_il_36_cytokine_processing", "KLK-mediated IL-36 cytokine processing"⟩
def s_enhancedCutaneousEntryOfAllergensAndMicrobes : Entity .phenotype := ⟨"BIOLEAN:netherton_syndrome.enhanced_cutaneous_entry_of_allergens_and_microbes", "Enhanced cutaneous entry of allergens and microbes"⟩
def s_il17IL36InflammatoryAmplification : Entity .phenotype := ⟨"BIOLEAN:netherton_syndrome.il_17_il_36_inflammatory_amplification", "IL-17/IL-36 inflammatory amplification"⟩
def s_hairShaftStructuralFragilityFromFollicularProteaseImbalance : Entity .phenotype := ⟨"BIOLEAN:netherton_syndrome.hair_shaft_structural_fragility_from_follicular_protease_imbalance", "Hair shaft structural fragility from follicular protease imbalance"⟩

/-! ## Symptoms and other link targets -/

def p_ichthyosis : Entity .phenotype := ⟨"HP:0008064", "Ichthyosis"⟩
def p_erythroderma : Entity .phenotype := ⟨"HP:0001019", "Erythroderma"⟩
def p_hairShaftAbnormality : Entity .phenotype := ⟨"HP:0003328", "Abnormal hairshaft morphology"⟩
def p_atopicDermatitis : Entity .phenotype := ⟨"HP:0001047", "Atopic dermatitis"⟩
def p_pruritus : Entity .phenotype := ⟨"HP:0000989", "Pruritus"⟩
def p_recurrentInfections : Entity .phenotype := ⟨"HP:0002719", "Recurrent infections"⟩
def p_failureToThrive : Entity .phenotype := ⟨"HP:0001508", "Failure to thrive"⟩
def p_ichthyosisLinearisCircumflexa : Entity .phenotype := ⟨"HP:0025810", "Ichthyosis linearis circumflexa"⟩
def p_trichorrhexisInvaginata : Entity .phenotype := ⟨"HP:0025811", "Trichorrhexis invaginata"⟩
def p_sparseEyebrows : Entity .phenotype := ⟨"HP:0045075", "Sparse eyebrow"⟩
def p_sparseEyelashes : Entity .phenotype := ⟨"HP:0000653", "Sparse eyelashes"⟩
def p_ectropion : Entity .phenotype := ⟨"HP:0000656", "Ectropion"⟩
def p_hypernatremicDehydration : Entity .phenotype := ⟨"HP:0004906", "Hypernatremic dehydration"⟩
def p_hypothermia : Entity .phenotype := ⟨"HP:0002045", "Hypothermia"⟩
def p_sepsis : Entity .phenotype := ⟨"HP:0100806", "Sepsis"⟩
def p_foodAllergy : Entity .phenotype := ⟨"HP:0500093", "Food allergy"⟩
def p_asthma : Entity .phenotype := ⟨"HP:0002099", "Asthma"⟩
def p_allergicRhinitis : Entity .phenotype := ⟨"HP:0003193", "Allergic rhinitis"⟩
def p_urticaria : Entity .phenotype := ⟨"HP:0001025", "Urticaria"⟩
def p_angioedema : Entity .phenotype := ⟨"HP:0100665", "Angioedema"⟩
def p_increasedCirculatingIgEConcentration : Entity .phenotype := ⟨"HP:0003212", "Increased circulating IgE concentration"⟩
def p_eosinophilia : Entity .phenotype := ⟨"HP:0001880", "Increased total eosinophil count"⟩
def p_shortStature : Entity .phenotype := ⟨"HP:0004322", "Short stature"⟩
def p_chronicDiarrhea : Entity .phenotype := ⟨"HP:0002028", "Chronic diarrhea"⟩
def p_hypoalbuminemia : Entity .phenotype := ⟨"HP:0003073", "Hypoalbuminemia"⟩
def p_generalizedAminoaciduria : Entity .phenotype := ⟨"HP:0002909", "Generalized aminoaciduria"⟩
def p_cutaneousSquamousCellCarcinoma : Entity .phenotype := ⟨"HP:0006739", "Squamous cell carcinoma of the skin"⟩

/-! ## Genes -/

def g_spink5 : Entity .gene := ⟨"HGNC:15464", "SPINK5"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "SPINK5 loss-of-function variants", target := .phenotype s_spink5LossOfFunctionVariants, curie := s_spink5LossOfFunctionVariants.curie,
    grounding := .noTerm, annotations := [{ slot := "genes", curie := "hgnc:15464", label := "SPINK5" }, { slot := "cell_types", curie := "CL:0000312", label := "keratinocyte" }, { slot := "locations", curie := "UBERON:0001003", label := "skin epidermis" }] },
  { name := "LEKTI protein deficiency", target := .phenotype s_lektiProteinDeficiency, curie := s_lektiProteinDeficiency.curie,
    grounding := .noTerm, annotations := [{ slot := "cell_types", curie := "CL:0000312", label := "keratinocyte" }, { slot := "locations", curie := "UBERON:0001003", label := "skin epidermis" }] },
  { name := "Unchecked epidermal kallikrein protease activity", target := .process s_uncheckedEpidermalKallikreinProteaseActivity, curie := s_uncheckedEpidermalKallikreinProteaseActivity.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000312", label := "keratinocyte" }, { slot := "biological_processes", curie := "GO:0006508", label := "proteolysis" }, { slot := "locations", curie := "UBERON:0002027", label := "stratum corneum of epidermis" }] },
  { name := "Corneodesmosome degradation and accelerated desquamation", target := .phenotype s_corneodesmosomeDegradationAndAcceleratedDesquamation, curie := s_corneodesmosomeDegradationAndAcceleratedDesquamation.curie,
    grounding := .severalTerms, annotations := [{ slot := "biological_processes", curie := "GO:0006508", label := "proteolysis" }, { slot := "biological_processes", curie := "GO:0031424", label := "keratinization" }, { slot := "locations", curie := "UBERON:0002027", label := "stratum corneum of epidermis" }] },
  { name := "Epidermal barrier breakdown and increased transepidermal water loss", target := .phenotype s_epidermalBarrierBreakdownAndIncreasedTransepidermalWaterLoss, curie := s_epidermalBarrierBreakdownAndIncreasedTransepidermalWaterLoss.curie,
    grounding := .relatedTerm, annotations := [{ slot := "cell_types", curie := "CL:0000312", label := "keratinocyte" }, { slot := "biological_processes", curie := "GO:0031424", label := "keratinization" }, { slot := "locations", curie := "UBERON:0001003", label := "skin epidermis" }] },
  { name := "KLK-mediated IL-36 cytokine processing", target := .phenotype s_klkMediatedIL36CytokineProcessing, curie := s_klkMediatedIL36CytokineProcessing.curie,
    grounding := .relatedTerm, annotations := [{ slot := "biological_processes", curie := "GO:0006954", label := "inflammatory response" }] },
  { name := "Enhanced cutaneous entry of allergens and microbes", target := .phenotype s_enhancedCutaneousEntryOfAllergensAndMicrobes, curie := s_enhancedCutaneousEntryOfAllergensAndMicrobes.curie,
    grounding := .relatedTerm, annotations := [{ slot := "biological_processes", curie := "GO:0006954", label := "inflammatory response" }] },
  { name := "IL-17/IL-36 inflammatory amplification", target := .phenotype s_il17IL36InflammatoryAmplification, curie := s_il17IL36InflammatoryAmplification.curie,
    grounding := .severalTerms, annotations := [{ slot := "biological_processes", curie := "GO:0006954", label := "inflammatory response" }, { slot := "biological_processes", curie := "GO:0097400", label := "interleukin-17-mediated signaling pathway" }] },
  { name := "Hair shaft structural fragility from follicular protease imbalance", target := .phenotype s_hairShaftStructuralFragilityFromFollicularProteaseImbalance, curie := s_hairShaftStructuralFragilityFromFollicularProteaseImbalance.curie,
    grounding := .severalTerms, annotations := [{ slot := "genes", curie := "hgnc:15464", label := "SPINK5" }, { slot := "cell_types", curie := "CL:0000312", label := "keratinocyte" }, { slot := "molecular_functions", curie := "GO:0004867", label := "serine-type endopeptidase inhibitor activity", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0031424", label := "keratinization" }] }
]

def links : List UnsignedLink := [
  { id := "spink5LossOfFunctionVariants__lektiProteinDeficiency", agent := s_spink5LossOfFunctionVariants, target := .phenotype s_lektiProteinDeficiency, targetKind := .step },
  { id := "lektiProteinDeficiency__uncheckedEpidermalKallikreinProteaseActivity", agent := s_lektiProteinDeficiency, target := .process s_uncheckedEpidermalKallikreinProteaseActivity, targetKind := .step },
  { id := "lektiProteinDeficiency__hairShaftStructuralFragilityFromFollicularProteaseImbalance", agent := s_lektiProteinDeficiency, target := .phenotype s_hairShaftStructuralFragilityFromFollicularProteaseImbalance, targetKind := .step },
  { id := "uncheckedEpidermalKallikreinProteaseActivity__corneodesmosomeDegradationAndAcceleratedDesquamation", agent := s_uncheckedEpidermalKallikreinProteaseActivity, target := .phenotype s_corneodesmosomeDegradationAndAcceleratedDesquamation, targetKind := .step },
  { id := "uncheckedEpidermalKallikreinProteaseActivity__klkMediatedIL36CytokineProcessing", agent := s_uncheckedEpidermalKallikreinProteaseActivity, target := .phenotype s_klkMediatedIL36CytokineProcessing, targetKind := .step },
  { id := "corneodesmosomeDegradationAndAcceleratedDesquamation__epidermalBarrierBreakdownAndIncreasedTransepidermalWaterLoss", agent := s_corneodesmosomeDegradationAndAcceleratedDesquamation, target := .phenotype s_epidermalBarrierBreakdownAndIncreasedTransepidermalWaterLoss, targetKind := .step },
  { id := "corneodesmosomeDegradationAndAcceleratedDesquamation__ichthyosis", agent := s_corneodesmosomeDegradationAndAcceleratedDesquamation, target := .phenotype p_ichthyosis, targetKind := .symptom },
  { id := "corneodesmosomeDegradationAndAcceleratedDesquamation__ichthyosisLinearisCircumflexa", agent := s_corneodesmosomeDegradationAndAcceleratedDesquamation, target := .phenotype p_ichthyosisLinearisCircumflexa, targetKind := .symptom },
  { id := "epidermalBarrierBreakdownAndIncreasedTransepidermalWaterLoss__enhancedCutaneousEntryOfAllergensAndMicrobes", agent := s_epidermalBarrierBreakdownAndIncreasedTransepidermalWaterLoss, target := .phenotype s_enhancedCutaneousEntryOfAllergensAndMicrobes, targetKind := .step },
  { id := "epidermalBarrierBreakdownAndIncreasedTransepidermalWaterLoss__recurrentInfections", agent := s_epidermalBarrierBreakdownAndIncreasedTransepidermalWaterLoss, target := .phenotype p_recurrentInfections, targetKind := .symptom },
  { id := "epidermalBarrierBreakdownAndIncreasedTransepidermalWaterLoss__pruritus", agent := s_epidermalBarrierBreakdownAndIncreasedTransepidermalWaterLoss, target := .phenotype p_pruritus, targetKind := .symptom },
  { id := "epidermalBarrierBreakdownAndIncreasedTransepidermalWaterLoss__hypernatremicDehydration", agent := s_epidermalBarrierBreakdownAndIncreasedTransepidermalWaterLoss, target := .phenotype p_hypernatremicDehydration, targetKind := .symptom },
  { id := "epidermalBarrierBreakdownAndIncreasedTransepidermalWaterLoss__hypothermia", agent := s_epidermalBarrierBreakdownAndIncreasedTransepidermalWaterLoss, target := .phenotype p_hypothermia, targetKind := .symptom },
  { id := "klkMediatedIL36CytokineProcessing__il17IL36InflammatoryAmplification", agent := s_klkMediatedIL36CytokineProcessing, target := .phenotype s_il17IL36InflammatoryAmplification, targetKind := .step },
  { id := "enhancedCutaneousEntryOfAllergensAndMicrobes__il17IL36InflammatoryAmplification", agent := s_enhancedCutaneousEntryOfAllergensAndMicrobes, target := .phenotype s_il17IL36InflammatoryAmplification, targetKind := .step },
  { id := "enhancedCutaneousEntryOfAllergensAndMicrobes__atopicDermatitis", agent := s_enhancedCutaneousEntryOfAllergensAndMicrobes, target := .phenotype p_atopicDermatitis, targetKind := .symptom },
  { id := "enhancedCutaneousEntryOfAllergensAndMicrobes__recurrentInfections", agent := s_enhancedCutaneousEntryOfAllergensAndMicrobes, target := .phenotype p_recurrentInfections, targetKind := .symptom },
  { id := "enhancedCutaneousEntryOfAllergensAndMicrobes__sepsis", agent := s_enhancedCutaneousEntryOfAllergensAndMicrobes, target := .phenotype p_sepsis, targetKind := .symptom },
  { id := "enhancedCutaneousEntryOfAllergensAndMicrobes__foodAllergy", agent := s_enhancedCutaneousEntryOfAllergensAndMicrobes, target := .phenotype p_foodAllergy, targetKind := .symptom },
  { id := "il17IL36InflammatoryAmplification__erythroderma", agent := s_il17IL36InflammatoryAmplification, target := .phenotype p_erythroderma, targetKind := .symptom },
  { id := "il17IL36InflammatoryAmplification__atopicDermatitis", agent := s_il17IL36InflammatoryAmplification, target := .phenotype p_atopicDermatitis, targetKind := .symptom },
  { id := "il17IL36InflammatoryAmplification__pruritus", agent := s_il17IL36InflammatoryAmplification, target := .phenotype p_pruritus, targetKind := .symptom },
  { id := "il17IL36InflammatoryAmplification__failureToThrive", agent := s_il17IL36InflammatoryAmplification, target := .phenotype p_failureToThrive, targetKind := .symptom },
  { id := "hairShaftStructuralFragilityFromFollicularProteaseImbalance__hairShaftAbnormality", agent := s_hairShaftStructuralFragilityFromFollicularProteaseImbalance, target := .phenotype p_hairShaftAbnormality, targetKind := .symptom },
  { id := "hairShaftStructuralFragilityFromFollicularProteaseImbalance__trichorrhexisInvaginata", agent := s_hairShaftStructuralFragilityFromFollicularProteaseImbalance, target := .phenotype p_trichorrhexisInvaginata, targetKind := .symptom },
  { id := "hairShaftStructuralFragilityFromFollicularProteaseImbalance__sparseEyebrows", agent := s_hairShaftStructuralFragilityFromFollicularProteaseImbalance, target := .phenotype p_sparseEyebrows, targetKind := .symptom },
  { id := "hairShaftStructuralFragilityFromFollicularProteaseImbalance__sparseEyelashes", agent := s_hairShaftStructuralFragilityFromFollicularProteaseImbalance, target := .phenotype p_sparseEyelashes, targetKind := .symptom }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0009735", "Netherton syndrome"⟩
  source := "DisMech Netherton_Syndrome.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_ichthyosis, p_erythroderma, p_hairShaftAbnormality, p_atopicDermatitis, p_pruritus, p_recurrentInfections, p_failureToThrive, p_ichthyosisLinearisCircumflexa, p_trichorrhexisInvaginata, p_sparseEyebrows, p_sparseEyelashes, p_ectropion, p_hypernatremicDehydration, p_hypothermia, p_sepsis, p_foodAllergy, p_asthma, p_allergicRhinitis, p_urticaria, p_angioedema, p_increasedCirculatingIgEConcentration, p_eosinophilia, p_shortStature, p_chronicDiarrhea, p_hypoalbuminemia, p_generalizedAminoaciduria, p_cutaneousSquamousCellCarcinoma]
  genes := [g_spink5]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.stepsWith .relatedTerm,
    skeleton.sharedIds, skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==
  (9, 1, 2, 3, 0, 3, 0, 27, 0, 1)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (27, 9, 18, 0, 0, 0, 27)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.NethertonSyndrome
