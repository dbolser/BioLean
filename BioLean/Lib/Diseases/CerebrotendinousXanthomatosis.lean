import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `Cerebrotendinous_Xanthomatosis.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.CerebrotendinousXanthomatosis
open BioLean.Disease

/-! ## Steps -/

def s_cyp27a1Sterol27HydroxylaseDeficiency : Entity .phenotype := ⟨"BIOLEAN:cerebrotendinous_xanthomatosis.cyp27a1_sterol_27_hydroxylase_deficiency", "CYP27A1 sterol 27-hydroxylase deficiency"⟩
def s_chenodeoxycholicAcidDeficiencyAndDisinhibitedBileAcidPrecursorSynthesis : Entity .phenotype := ⟨"BIOLEAN:cerebrotendinous_xanthomatosis.chenodeoxycholic_acid_deficiency_and_disinhibited_bile_acid_precursor_synthesis", "Chenodeoxycholic acid deficiency and disinhibited bile acid precursor synthesis"⟩
def s_cholestanolAndBileAlcoholAccumulation : Entity .phenotype := ⟨"BIOLEAN:cerebrotendinous_xanthomatosis.cholestanol_and_bile_alcohol_accumulation", "Cholestanol and bile alcohol accumulation"⟩
def s_sterolDepositionInTendons : Entity .process := (⟨"GO:0019915", "lipid storage"⟩ : Entity .process).inCtx { anatomy := some (⟨"UBERON:0000043", "tendon"⟩ : Entity .anatomy) }
def s_skeletalBoneDensityAndAppendicularInvolvement : Entity .phenotype := ⟨"BIOLEAN:cerebrotendinous_xanthomatosis.skeletal_bone_density_and_appendicular_involvement", "Skeletal, bone-density, and appendicular involvement"⟩
def s_cnsSterolDepositionAndWhiteMatterInjury : Entity .phenotype := ⟨"BIOLEAN:cerebrotendinous_xanthomatosis.cns_sterol_deposition_and_white_matter_injury", "CNS sterol deposition and white-matter injury"⟩
def s_ocularCholestanolDepositionAndCataractogenesis : Entity .chemical := (⟨"CHEBI:86570", "(5alpha)-cholestan-3beta-ol"⟩ : Entity .chemical).inCtx { anatomy := some (⟨"UBERON:0000970", "eye"⟩ : Entity .anatomy) }
def s_cerebellarCorticospinalAndBulbarPathwayDysfunction : Entity .phenotype := ⟨"BIOLEAN:cerebrotendinous_xanthomatosis.cerebellar_corticospinal_and_bulbar_pathway_dysfunction", "Cerebellar, corticospinal, and bulbar pathway dysfunction"⟩
def s_extrapyramidalAndNeuropsychiatricInvolvement : Entity .phenotype := ⟨"BIOLEAN:cerebrotendinous_xanthomatosis.extrapyramidal_and_neuropsychiatric_involvement", "Extrapyramidal and neuropsychiatric involvement"⟩
def s_ctxNeuronalAxonopathy : Entity .phenotype := ⟨"BIOLEAN:cerebrotendinous_xanthomatosis.ctx_neuronal_axonopathy", "CTX neuronal axonopathy"⟩
def s_peripheralNerveInvolvement : Entity .process := ⟨"GO:0019226", "transmission of nerve impulse"⟩

/-! ## Symptoms and other link targets -/

def p_chronicDiarrhea : Entity .phenotype := ⟨"HP:0002028", "Chronic diarrhea"⟩
def p_prolongedNeonatalJaundice : Entity .phenotype := ⟨"HP:0006579", "Prolonged neonatal jaundice"⟩
def p_juvenileCataract : Entity .phenotype := ⟨"HP:0001118", "Juvenile cataract"⟩
def p_visualImpairment : Entity .phenotype := ⟨"HP:0000505", "Visual impairment"⟩
def p_opticNeuropathy : Entity .phenotype := ⟨"HP:0001138", "Optic neuropathy"⟩
def p_nystagmus : Entity .phenotype := ⟨"HP:0000639", "Nystagmus"⟩
def p_tendonXanthomatosis : Entity .phenotype := ⟨"HP:0010874", "Tendon xanthomatosis"⟩
def p_abnormalityOfTheAchillesTendon : Entity .phenotype := ⟨"HP:0005109", "Abnormal Achilles tendon morphology"⟩
def p_cognitiveImpairment : Entity .phenotype := ⟨"HP:0100543", "Cognitive impairment"⟩
def p_intellectualDisability : Entity .phenotype := ⟨"HP:0001249", "Intellectual disability"⟩
def p_neurodevelopmentalDelay : Entity .phenotype := ⟨"HP:0012758", "Neurodevelopmental delay"⟩
def p_ataxia : Entity .phenotype := ⟨"HP:0001251", "Ataxia"⟩
def p_gaitDisturbance : Entity .phenotype := ⟨"HP:0001288", "Gait disturbance"⟩
def p_spasticity : Entity .phenotype := ⟨"HP:0001257", "Spasticity"⟩
def p_hyperreflexia : Entity .phenotype := ⟨"HP:0001347", "Hyperreflexia"⟩
def p_dysarthria : Entity .phenotype := ⟨"HP:0001260", "Dysarthria"⟩
def p_dystonia : Entity .phenotype := ⟨"HP:0001332", "Dystonia"⟩
def p_parkinsonism : Entity .phenotype := ⟨"HP:0001300", "Parkinsonism"⟩
def p_seizure : Entity .phenotype := ⟨"HP:0001250", "Seizure"⟩
def p_peripheralNeuropathy : Entity .phenotype := ⟨"HP:0009830", "Peripheral neuropathy"⟩
def p_decreasedNerveConductionVelocity : Entity .phenotype := ⟨"HP:0000762", "Decreased nerve conduction velocity"⟩
def p_distalAmyotrophy : Entity .phenotype := ⟨"HP:0003693", "Distal amyotrophy"⟩
def p_pesCavus : Entity .phenotype := ⟨"HP:0001761", "Pes cavus"⟩
def p_hyperintensityOfCerebralWhiteMatterOnMRI : Entity .phenotype := ⟨"HP:0030890", "Hyperintensity of cerebral white matter on MRI"⟩
def p_abnormalCerebellumMorphology : Entity .phenotype := ⟨"HP:0001317", "Abnormal cerebellum morphology"⟩
def p_abnormalityOfTheDentateNucleus : Entity .phenotype := ⟨"HP:0100321", "Abnormal dentate nucleus morphology"⟩
def p_atypicalBehavior : Entity .phenotype := ⟨"HP:0000708", "Atypical behavior"⟩
def p_depression : Entity .phenotype := ⟨"HP:0000716", "Depression"⟩
def p_osteoporosis : Entity .phenotype := ⟨"HP:0000939", "Osteoporosis"⟩
def p_abnormalEnzymeCoenzymeActivity : Entity .phenotype := ⟨"HP:0012379", "Abnormal circulating enzyme concentration or activity"⟩
def p_opticDiscPallor : Entity .phenotype := ⟨"HP:0000543", "Optic disc pallor"⟩
def p_abnormalityOfVisualEvokedPotentials : Entity .phenotype := ⟨"HP:0000649", "Abnormality of visual evoked potentials"⟩
def p_abnormalRetinalVascularMorphology : Entity .phenotype := ⟨"HP:0008046", "Abnormal retinal vascular morphology"⟩
def p_specificLearningDisability : Entity .phenotype := ⟨"HP:0001328", "Specific learning disability"⟩
def p_progressivePsychomotorDeterioration : Entity .phenotype := ⟨"HP:0007272", "Progressive psychomotor deterioration"⟩
def p_abnormalityOfExtrapyramidalMotorFunction : Entity .phenotype := ⟨"HP:0002071", "Abnormality of extrapyramidal motor function"⟩
def p_orofacialDyskinesia : Entity .phenotype := ⟨"HP:0002310", "Orofacial dyskinesia"⟩
def p_paraparesis : Entity .phenotype := ⟨"HP:0002385", "Paraparesis"⟩
def p_abnormalPyramidalSign : Entity .phenotype := ⟨"HP:0007256", "Abnormal pyramidal sign"⟩
def p_babinskiSign : Entity .phenotype := ⟨"HP:0003487", "Babinski sign"⟩
def p_abnormalAuditoryEvokedPotentials : Entity .phenotype := ⟨"HP:0006958", "Abnormal auditory evoked potentials"⟩
def p_abnormalityOfSomatosensoryEvokedPotentials : Entity .phenotype := ⟨"HP:0007377", "Abnormality of somatosensory evoked potentials"⟩
def p_abnormalMotorEvokedPotentials : Entity .phenotype := ⟨"HP:0012896", "Abnormal motor evoked potentials"⟩
def p_abnormalGlobusPallidusMorphology : Entity .phenotype := ⟨"HP:0002453", "Abnormal globus pallidus morphology"⟩
def p_abnormalCerebellarPeduncleMorphology : Entity .phenotype := ⟨"HP:0011931", "Abnormal cerebellar peduncle morphology"⟩
def p_abnormalFingerMorphology : Entity .phenotype := ⟨"HP:0001167", "Abnormal finger morphology"⟩
def p_abnormalTibiaMorphology : Entity .phenotype := ⟨"HP:0002992", "Abnormal tibia morphology"⟩
def p_abnormalityOfThePlantarSkinOfFoot : Entity .phenotype := ⟨"HP:0100872", "Abnormality of the plantar skin of foot"⟩
def o_chenodeoxycholicAcid : Entity .chemical := ⟨"CHEBI:16755", "chenodeoxycholic acid"⟩
def o_plasmaAndTissueCholestanol : Entity .phenotype := ⟨"BIOLEAN:cerebrotendinous_xanthomatosis.biochemical.plasma_and_tissue_cholestanol", "Plasma and tissue cholestanol"⟩
def o_bileAlcoholsAndGlyconjugates : Entity .chemical := ⟨"CHEBI:50420", "bile alcohol"⟩

/-! ## Genes -/

def g_cyp27a1 : Entity .gene := ⟨"HGNC:2605", "CYP27A1"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "CYP27A1 sterol 27-hydroxylase deficiency", target := .phenotype s_cyp27a1Sterol27HydroxylaseDeficiency, curie := s_cyp27a1Sterol27HydroxylaseDeficiency.curie,
    grounding := .severalTerms, annotations := [{ slot := "genes", curie := "hgnc:2605", label := "CYP27A1" }, { slot := "cell_types", curie := "CL:0000182", label := "hepatocyte" }, { slot := "cellular_components", curie := "GO:0005739", label := "mitochondrion" }, { slot := "molecular_functions", curie := "GO:0008395", label := "steroid hydroxylase activity", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0006699", label := "bile acid biosynthetic process", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0006707", label := "cholesterol catabolic process", modifier := "DECREASED" }] },
  { name := "Chenodeoxycholic acid deficiency and disinhibited bile acid precursor synthesis", target := .phenotype s_chenodeoxycholicAcidDeficiencyAndDisinhibitedBileAcidPrecursorSynthesis, curie := s_chenodeoxycholicAcidDeficiencyAndDisinhibitedBileAcidPrecursorSynthesis.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000182", label := "hepatocyte" }, { slot := "biological_processes", curie := "GO:0006699", label := "bile acid biosynthetic process", modifier := "ABNORMAL" }, { slot := "chemical_entities", curie := "CHEBI:16755", label := "chenodeoxycholic acid", modifier := "DECREASED" }] },
  { name := "Cholestanol and bile alcohol accumulation", target := .phenotype s_cholestanolAndBileAlcoholAccumulation, curie := s_cholestanolAndBileAlcoholAccumulation.curie,
    grounding := .severalTerms, annotations := [{ slot := "biological_processes", curie := "GO:0008203", label := "cholesterol metabolic process", modifier := "ABNORMAL" }, { slot := "chemical_entities", curie := "CHEBI:86570", label := "(5alpha)-cholestan-3beta-ol", modifier := "INCREASED" }, { slot := "chemical_entities", curie := "CHEBI:50420", label := "bile alcohol", modifier := "INCREASED" }] },
  { name := "Sterol deposition in tendons", target := .process s_sterolDepositionInTendons, curie := s_sterolDepositionInTendons.curie,
    grounding := .term, annotations := [{ slot := "locations", curie := "UBERON:0000043", label := "tendon" }, { slot := "biological_processes", curie := "GO:0019915", label := "lipid storage", modifier := "INCREASED" }] },
  { name := "Skeletal, bone-density, and appendicular involvement", target := .phenotype s_skeletalBoneDensityAndAppendicularInvolvement, curie := s_skeletalBoneDensityAndAppendicularInvolvement.curie,
    grounding := .noTerm, annotations := [] },
  { name := "CNS sterol deposition and white-matter injury", target := .phenotype s_cnsSterolDepositionAndWhiteMatterInjury, curie := s_cnsSterolDepositionAndWhiteMatterInjury.curie,
    grounding := .undirectedTerm, annotations := [{ slot := "cell_types", curie := "CL:0000540", label := "neuron" }, { slot := "cell_types", curie := "CL:0000128", label := "oligodendrocyte" }, { slot := "locations", curie := "UBERON:0001017", label := "central nervous system" }, { slot := "biological_processes", curie := "GO:0008203", label := "cholesterol metabolic process", modifier := "ABNORMAL" }] },
  { name := "Ocular cholestanol deposition and cataractogenesis", target := .amount s_ocularCholestanolDepositionAndCataractogenesis, curie := s_ocularCholestanolDepositionAndCataractogenesis.curie,
    grounding := .term, annotations := [{ slot := "locations", curie := "UBERON:0000970", label := "eye" }, { slot := "chemical_entities", curie := "CHEBI:86570", label := "(5alpha)-cholestan-3beta-ol", modifier := "INCREASED" }] },
  { name := "Cerebellar, corticospinal, and bulbar pathway dysfunction", target := .phenotype s_cerebellarCorticospinalAndBulbarPathwayDysfunction, curie := s_cerebellarCorticospinalAndBulbarPathwayDysfunction.curie,
    grounding := .noTerm, annotations := [{ slot := "locations", curie := "UBERON:0002037", label := "cerebellum" }, { slot := "locations", curie := "UBERON:0002707", label := "corticospinal tract" }] },
  { name := "Extrapyramidal and neuropsychiatric involvement", target := .phenotype s_extrapyramidalAndNeuropsychiatricInvolvement, curie := s_extrapyramidalAndNeuropsychiatricInvolvement.curie,
    grounding := .noTerm, annotations := [{ slot := "locations", curie := "UBERON:0001017", label := "central nervous system" }] },
  { name := "CTX neuronal axonopathy", target := .phenotype s_ctxNeuronalAxonopathy, curie := s_ctxNeuronalAxonopathy.curie,
    grounding := .noTerm, annotations := [{ slot := "cell_types", curie := "CL:0010012", label := "cerebral cortex neuron" }] },
  { name := "Peripheral nerve involvement", target := .process s_peripheralNerveInvolvement, curie := s_peripheralNerveInvolvement.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000540", label := "neuron" }, { slot := "cell_types", curie := "CL:0000218", label := "myelinating Schwann cell" }, { slot := "biological_processes", curie := "GO:0019226", label := "transmission of nerve impulse", modifier := "DECREASED" }] }
]

def links : List UnsignedLink := [
  { id := "cyp27a1Sterol27HydroxylaseDeficiency__chenodeoxycholicAcidDeficiencyAndDisinhibitedBileAcidPrecursorSynthesis", agent := s_cyp27a1Sterol27HydroxylaseDeficiency, target := .phenotype s_chenodeoxycholicAcidDeficiencyAndDisinhibitedBileAcidPrecursorSynthesis, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 4031069, polarity := .supports, snippet := "depressed primary bile acid synthesis in cerebrotendinous xanthomatosis with a reduction in chenodeoxycholic acid formation" }] },
  { id := "cyp27a1Sterol27HydroxylaseDeficiency__abnormalEnzymeCoenzymeActivity", agent := s_cyp27a1Sterol27HydroxylaseDeficiency, target := .phenotype p_abnormalEnzymeCoenzymeActivity, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 4031069, polarity := .supports, snippet := "To examine the defect in side-chain oxidation during the formation of bile acids" }] },
  { id := "chenodeoxycholicAcidDeficiencyAndDisinhibitedBileAcidPrecursorSynthesis__cholestanolAndBileAlcoholAccumulation", agent := s_chenodeoxycholicAcidDeficiencyAndDisinhibitedBileAcidPrecursorSynthesis, target := .phenotype s_cholestanolAndBileAlcoholAccumulation, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 20494109, polarity := .supports, snippet := "This leads to a marked accumulation of 7alpha-hydroxylated bile acid precursors, in particular 7alpha-hydroxy-4-cholesten-3-one." }] },
  { id := "chenodeoxycholicAcidDeficiencyAndDisinhibitedBileAcidPrecursorSynthesis__chenodeoxycholicAcid", agent := s_chenodeoxycholicAcidDeficiencyAndDisinhibitedBileAcidPrecursorSynthesis, target := .amount o_chenodeoxycholicAcid, targetKind := .other, linkType := "DIRECT",
    candidates := [
      { pmid := 20301583, polarity := .supports, snippet := "decreased chenodeoxycholic acid (CDCA)" }] },
  { id := "chenodeoxycholicAcidDeficiencyAndDisinhibitedBileAcidPrecursorSynthesis__prolongedNeonatalJaundice", agent := s_chenodeoxycholicAcidDeficiencyAndDisinhibitedBileAcidPrecursorSynthesis, target := .phenotype p_prolongedNeonatalJaundice, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 20301583, polarity := .supports, snippet := "Chronic diarrhea from infancy and/or neonatal cholestasis may be the earliest clinical manifestation." }] },
  { id := "cholestanolAndBileAlcoholAccumulation__plasmaAndTissueCholestanol", agent := s_cholestanolAndBileAlcoholAccumulation, target := .phenotype o_plasmaAndTissueCholestanol, targetKind := .other, linkType := "DIRECT",
    candidates := [
      { pmid := 20301583, polarity := .supports, snippet := "high plasma and tissue cholestanol concentration" }] },
  { id := "cholestanolAndBileAlcoholAccumulation__bileAlcoholsAndGlyconjugates", agent := s_cholestanolAndBileAlcoholAccumulation, target := .amount o_bileAlcoholsAndGlyconjugates, targetKind := .other, linkType := "DIRECT",
    candidates := [
      { pmid := 20301583, polarity := .supports, snippet := "increased concentration of bile alcohols and their glyconjugates" }] },
  { id := "cholestanolAndBileAlcoholAccumulation__sterolDepositionInTendons", agent := s_cholestanolAndBileAlcoholAccumulation, target := .process s_sterolDepositionInTendons, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 23759795, polarity := .supports, snippet := "accumulation of cholesterol and cholestanol in brain and tendons caused by a mutation in the sterol 27-hydroxylase gene (CYP27A1)." }] },
  { id := "cholestanolAndBileAlcoholAccumulation__cnsSterolDepositionAndWhiteMatterInjury", agent := s_cholestanolAndBileAlcoholAccumulation, target := .phenotype s_cnsSterolDepositionAndWhiteMatterInjury, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 23759795, polarity := .supports, snippet := "CTX patients with white matter lesions and vacuolation are described." }] },
  { id := "cholestanolAndBileAlcoholAccumulation__peripheralNerveInvolvement", agent := s_cholestanolAndBileAlcoholAccumulation, target := .process s_peripheralNerveInvolvement, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 33313117, polarity := .supports, snippet := "Pooling our patients and literature review together, peripheral neuropathy was predominant sensorimotor demyelinating type in Chinese population, with an evident length dependent pattern and increased vulnerability in motor nerves." }],
    otherRefs := ["DOI:10.1186/s13023-025-03889-9"] },
  { id := "cholestanolAndBileAlcoholAccumulation__ocularCholestanolDepositionAndCataractogenesis", agent := s_cholestanolAndBileAlcoholAccumulation, target := .amount s_ocularCholestanolDepositionAndCataractogenesis, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    otherRefs := ["DOI:10.1186/s13023-025-03889-9"] },
  { id := "cholestanolAndBileAlcoholAccumulation__skeletalBoneDensityAndAppendicularInvolvement", agent := s_cholestanolAndBileAlcoholAccumulation, target := .phenotype s_skeletalBoneDensityAndAppendicularInvolvement, targetKind := .step, linkType := "UNKNOWN",
    candidates := [
      { pmid := 20301583, polarity := .supports, snippet := "Xanthomas have been reported in the lung, bones, and central nervous system." }] },
  { id := "cholestanolAndBileAlcoholAccumulation__chronicDiarrhea", agent := s_cholestanolAndBileAlcoholAccumulation, target := .phenotype p_chronicDiarrhea, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 20301583, polarity := .supports, snippet := "Chronic diarrhea from infancy and/or neonatal cholestasis may be the earliest clinical manifestation." }] },
  { id := "sterolDepositionInTendons__tendonXanthomatosis", agent := s_sterolDepositionInTendons, target := .phenotype p_tendonXanthomatosis, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 20301583, polarity := .supports, snippet := "tendon xanthomas" }] },
  { id := "sterolDepositionInTendons__abnormalityOfTheAchillesTendon", agent := s_sterolDepositionInTendons, target := .phenotype p_abnormalityOfTheAchillesTendon, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:909"] },
  { id := "skeletalBoneDensityAndAppendicularInvolvement__osteoporosis", agent := s_skeletalBoneDensityAndAppendicularInvolvement, target := .phenotype p_osteoporosis, targetKind := .symptom, linkType := "UNKNOWN",
    otherRefs := ["ORPHA:909"] },
  { id := "skeletalBoneDensityAndAppendicularInvolvement__abnormalFingerMorphology", agent := s_skeletalBoneDensityAndAppendicularInvolvement, target := .phenotype p_abnormalFingerMorphology, targetKind := .symptom, linkType := "UNKNOWN",
    otherRefs := ["ORPHA:909"] },
  { id := "skeletalBoneDensityAndAppendicularInvolvement__abnormalTibiaMorphology", agent := s_skeletalBoneDensityAndAppendicularInvolvement, target := .phenotype p_abnormalTibiaMorphology, targetKind := .symptom, linkType := "UNKNOWN",
    otherRefs := ["ORPHA:909"] },
  { id := "skeletalBoneDensityAndAppendicularInvolvement__abnormalityOfThePlantarSkinOfFoot", agent := s_skeletalBoneDensityAndAppendicularInvolvement, target := .phenotype p_abnormalityOfThePlantarSkinOfFoot, targetKind := .symptom, linkType := "UNKNOWN",
    otherRefs := ["ORPHA:909"] },
  { id := "cnsSterolDepositionAndWhiteMatterInjury__cerebellarCorticospinalAndBulbarPathwayDysfunction", agent := s_cnsSterolDepositionAndWhiteMatterInjury, target := .phenotype s_cerebellarCorticospinalAndBulbarPathwayDysfunction, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 33313117, polarity := .supports, snippet := "Cognitive decline, spastic paraplegia, cerebellar ataxia" }] },
  { id := "cnsSterolDepositionAndWhiteMatterInjury__extrapyramidalAndNeuropsychiatricInvolvement", agent := s_cnsSterolDepositionAndWhiteMatterInjury, target := .phenotype s_extrapyramidalAndNeuropsychiatricInvolvement, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 20301583, polarity := .supports, snippet := "progressive neurologic dysfunction (dementia, psychiatric disturbances, pyramidal and/or cerebellar signs, dystonia, atypical parkinsonism, peripheral neuropathy, and seizures)" }] },
  { id := "cnsSterolDepositionAndWhiteMatterInjury__ctxNeuronalAxonopathy", agent := s_cnsSterolDepositionAndWhiteMatterInjury, target := .phenotype s_ctxNeuronalAxonopathy, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    otherRefs := ["DOI:10.1186/s13023-023-02666-w"] },
  { id := "cnsSterolDepositionAndWhiteMatterInjury__cognitiveImpairment", agent := s_cnsSterolDepositionAndWhiteMatterInjury, target := .phenotype p_cognitiveImpairment, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 20301583, polarity := .supports, snippet := "dementia with slow deterioration in intellectual abilities" }] },
  { id := "cnsSterolDepositionAndWhiteMatterInjury__ataxia", agent := s_cnsSterolDepositionAndWhiteMatterInjury, target := .phenotype p_ataxia, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 33313117, polarity := .supports, snippet := "Cognitive decline, spastic paraplegia, cerebellar ataxia" }] },
  { id := "cnsSterolDepositionAndWhiteMatterInjury__spasticity", agent := s_cnsSterolDepositionAndWhiteMatterInjury, target := .phenotype p_spasticity, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 20301583, polarity := .supports, snippet := "Pyramidal signs (i.e., spasticity)" }] },
  { id := "cnsSterolDepositionAndWhiteMatterInjury__seizure", agent := s_cnsSterolDepositionAndWhiteMatterInjury, target := .phenotype p_seizure, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 20301583, polarity := .supports, snippet := "peripheral neuropathy, and seizures" }] },
  { id := "cnsSterolDepositionAndWhiteMatterInjury__hyperintensityOfCerebralWhiteMatterOnMRI", agent := s_cnsSterolDepositionAndWhiteMatterInjury, target := .phenotype p_hyperintensityOfCerebralWhiteMatterOnMRI, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 33313117, polarity := .supports, snippet := "hyperintensity with or without hyposignal is a valuable MRI hallmark." }] },
  { id := "cnsSterolDepositionAndWhiteMatterInjury__abnormalAuditoryEvokedPotentials", agent := s_cnsSterolDepositionAndWhiteMatterInjury, target := .phenotype p_abnormalAuditoryEvokedPotentials, targetKind := .symptom, linkType := "UNKNOWN",
    otherRefs := ["ORPHA:909"] },
  { id := "cnsSterolDepositionAndWhiteMatterInjury__abnormalityOfSomatosensoryEvokedPotentials", agent := s_cnsSterolDepositionAndWhiteMatterInjury, target := .phenotype p_abnormalityOfSomatosensoryEvokedPotentials, targetKind := .symptom, linkType := "UNKNOWN",
    otherRefs := ["ORPHA:909"] },
  { id := "ocularCholestanolDepositionAndCataractogenesis__juvenileCataract", agent := s_ocularCholestanolDepositionAndCataractogenesis, target := .phenotype p_juvenileCataract, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 20301583, polarity := .supports, snippet := "cataracts are the first finding, often appearing in the first decade of life." }] },
  { id := "ocularCholestanolDepositionAndCataractogenesis__visualImpairment", agent := s_ocularCholestanolDepositionAndCataractogenesis, target := .phenotype p_visualImpairment, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:909"] },
  { id := "ocularCholestanolDepositionAndCataractogenesis__opticNeuropathy", agent := s_ocularCholestanolDepositionAndCataractogenesis, target := .phenotype p_opticNeuropathy, targetKind := .symptom, linkType := "UNKNOWN",
    otherRefs := ["ORPHA:909"] },
  { id := "ocularCholestanolDepositionAndCataractogenesis__opticDiscPallor", agent := s_ocularCholestanolDepositionAndCataractogenesis, target := .phenotype p_opticDiscPallor, targetKind := .symptom, linkType := "UNKNOWN",
    otherRefs := ["ORPHA:909"] },
  { id := "ocularCholestanolDepositionAndCataractogenesis__abnormalityOfVisualEvokedPotentials", agent := s_ocularCholestanolDepositionAndCataractogenesis, target := .phenotype p_abnormalityOfVisualEvokedPotentials, targetKind := .symptom, linkType := "UNKNOWN",
    otherRefs := ["ORPHA:909"] },
  { id := "ocularCholestanolDepositionAndCataractogenesis__abnormalRetinalVascularMorphology", agent := s_ocularCholestanolDepositionAndCataractogenesis, target := .phenotype p_abnormalRetinalVascularMorphology, targetKind := .symptom, linkType := "UNKNOWN",
    otherRefs := ["ORPHA:909"] },
  { id := "cerebellarCorticospinalAndBulbarPathwayDysfunction__ataxia", agent := s_cerebellarCorticospinalAndBulbarPathwayDysfunction, target := .phenotype p_ataxia, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 33313117, polarity := .supports, snippet := "Cognitive decline, spastic paraplegia, cerebellar ataxia" }] },
  { id := "cerebellarCorticospinalAndBulbarPathwayDysfunction__nystagmus", agent := s_cerebellarCorticospinalAndBulbarPathwayDysfunction, target := .phenotype p_nystagmus, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:909"] },
  { id := "cerebellarCorticospinalAndBulbarPathwayDysfunction__gaitDisturbance", agent := s_cerebellarCorticospinalAndBulbarPathwayDysfunction, target := .phenotype p_gaitDisturbance, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:909"] },
  { id := "cerebellarCorticospinalAndBulbarPathwayDysfunction__dysarthria", agent := s_cerebellarCorticospinalAndBulbarPathwayDysfunction, target := .phenotype p_dysarthria, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:909"] },
  { id := "cerebellarCorticospinalAndBulbarPathwayDysfunction__spasticity", agent := s_cerebellarCorticospinalAndBulbarPathwayDysfunction, target := .phenotype p_spasticity, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 20301583, polarity := .supports, snippet := "Pyramidal signs (i.e., spasticity)" }] },
  { id := "cerebellarCorticospinalAndBulbarPathwayDysfunction__hyperreflexia", agent := s_cerebellarCorticospinalAndBulbarPathwayDysfunction, target := .phenotype p_hyperreflexia, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:909"] },
  { id := "cerebellarCorticospinalAndBulbarPathwayDysfunction__abnormalPyramidalSign", agent := s_cerebellarCorticospinalAndBulbarPathwayDysfunction, target := .phenotype p_abnormalPyramidalSign, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:909"] },
  { id := "cerebellarCorticospinalAndBulbarPathwayDysfunction__babinskiSign", agent := s_cerebellarCorticospinalAndBulbarPathwayDysfunction, target := .phenotype p_babinskiSign, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:909"] },
  { id := "cerebellarCorticospinalAndBulbarPathwayDysfunction__paraparesis", agent := s_cerebellarCorticospinalAndBulbarPathwayDysfunction, target := .phenotype p_paraparesis, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:909", "DOI:10.1186/s13023-023-02666-w"] },
  { id := "cerebellarCorticospinalAndBulbarPathwayDysfunction__abnormalCerebellumMorphology", agent := s_cerebellarCorticospinalAndBulbarPathwayDysfunction, target := .phenotype p_abnormalCerebellumMorphology, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:909"] },
  { id := "cerebellarCorticospinalAndBulbarPathwayDysfunction__abnormalityOfTheDentateNucleus", agent := s_cerebellarCorticospinalAndBulbarPathwayDysfunction, target := .phenotype p_abnormalityOfTheDentateNucleus, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:909"] },
  { id := "cerebellarCorticospinalAndBulbarPathwayDysfunction__abnormalCerebellarPeduncleMorphology", agent := s_cerebellarCorticospinalAndBulbarPathwayDysfunction, target := .phenotype p_abnormalCerebellarPeduncleMorphology, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:909"] },
  { id := "cerebellarCorticospinalAndBulbarPathwayDysfunction__abnormalMotorEvokedPotentials", agent := s_cerebellarCorticospinalAndBulbarPathwayDysfunction, target := .phenotype p_abnormalMotorEvokedPotentials, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:909"] },
  { id := "extrapyramidalAndNeuropsychiatricInvolvement__dystonia", agent := s_extrapyramidalAndNeuropsychiatricInvolvement, target := .phenotype p_dystonia, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:909"] },
  { id := "extrapyramidalAndNeuropsychiatricInvolvement__parkinsonism", agent := s_extrapyramidalAndNeuropsychiatricInvolvement, target := .phenotype p_parkinsonism, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 20301583, polarity := .supports, snippet := "atypical parkinsonism" }] },
  { id := "extrapyramidalAndNeuropsychiatricInvolvement__abnormalityOfExtrapyramidalMotorFunction", agent := s_extrapyramidalAndNeuropsychiatricInvolvement, target := .phenotype p_abnormalityOfExtrapyramidalMotorFunction, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:909"] },
  { id := "extrapyramidalAndNeuropsychiatricInvolvement__abnormalGlobusPallidusMorphology", agent := s_extrapyramidalAndNeuropsychiatricInvolvement, target := .phenotype p_abnormalGlobusPallidusMorphology, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:909"] },
  { id := "extrapyramidalAndNeuropsychiatricInvolvement__orofacialDyskinesia", agent := s_extrapyramidalAndNeuropsychiatricInvolvement, target := .phenotype p_orofacialDyskinesia, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:909"] },
  { id := "extrapyramidalAndNeuropsychiatricInvolvement__atypicalBehavior", agent := s_extrapyramidalAndNeuropsychiatricInvolvement, target := .phenotype p_atypicalBehavior, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:909"] },
  { id := "extrapyramidalAndNeuropsychiatricInvolvement__depression", agent := s_extrapyramidalAndNeuropsychiatricInvolvement, target := .phenotype p_depression, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:909"] },
  { id := "extrapyramidalAndNeuropsychiatricInvolvement__cognitiveImpairment", agent := s_extrapyramidalAndNeuropsychiatricInvolvement, target := .phenotype p_cognitiveImpairment, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 20301583, polarity := .supports, snippet := "dementia with slow deterioration in intellectual abilities" }] },
  { id := "extrapyramidalAndNeuropsychiatricInvolvement__intellectualDisability", agent := s_extrapyramidalAndNeuropsychiatricInvolvement, target := .phenotype p_intellectualDisability, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:909"] },
  { id := "extrapyramidalAndNeuropsychiatricInvolvement__neurodevelopmentalDelay", agent := s_extrapyramidalAndNeuropsychiatricInvolvement, target := .phenotype p_neurodevelopmentalDelay, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:909"] },
  { id := "extrapyramidalAndNeuropsychiatricInvolvement__specificLearningDisability", agent := s_extrapyramidalAndNeuropsychiatricInvolvement, target := .phenotype p_specificLearningDisability, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:909"] },
  { id := "extrapyramidalAndNeuropsychiatricInvolvement__progressivePsychomotorDeterioration", agent := s_extrapyramidalAndNeuropsychiatricInvolvement, target := .phenotype p_progressivePsychomotorDeterioration, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:909"] },
  { id := "peripheralNerveInvolvement__peripheralNeuropathy", agent := s_peripheralNerveInvolvement, target := .phenotype p_peripheralNeuropathy, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 33313117, polarity := .supports, snippet := "Peripheral neuropathy was predominant sensorimotor demyelinating type" }] },
  { id := "peripheralNerveInvolvement__decreasedNerveConductionVelocity", agent := s_peripheralNerveInvolvement, target := .phenotype p_decreasedNerveConductionVelocity, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:909"] },
  { id := "peripheralNerveInvolvement__distalAmyotrophy", agent := s_peripheralNerveInvolvement, target := .phenotype p_distalAmyotrophy, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:909"] },
  { id := "peripheralNerveInvolvement__pesCavus", agent := s_peripheralNerveInvolvement, target := .phenotype p_pesCavus, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:909"] },
  { id := "peripheralNerveInvolvement__gaitDisturbance", agent := s_peripheralNerveInvolvement, target := .phenotype p_gaitDisturbance, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:909"] }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0008948", "cerebrotendinous xanthomatosis"⟩
  source := "DisMech Cerebrotendinous_Xanthomatosis.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_chronicDiarrhea, p_prolongedNeonatalJaundice, p_juvenileCataract, p_visualImpairment, p_opticNeuropathy, p_nystagmus, p_tendonXanthomatosis, p_abnormalityOfTheAchillesTendon, p_cognitiveImpairment, p_intellectualDisability, p_neurodevelopmentalDelay, p_ataxia, p_gaitDisturbance, p_spasticity, p_hyperreflexia, p_dysarthria, p_dystonia, p_parkinsonism, p_seizure, p_peripheralNeuropathy, p_decreasedNerveConductionVelocity, p_distalAmyotrophy, p_pesCavus, p_hyperintensityOfCerebralWhiteMatterOnMRI, p_abnormalCerebellumMorphology, p_abnormalityOfTheDentateNucleus, p_atypicalBehavior, p_depression, p_osteoporosis, p_abnormalEnzymeCoenzymeActivity, p_opticDiscPallor, p_abnormalityOfVisualEvokedPotentials, p_abnormalRetinalVascularMorphology, p_specificLearningDisability, p_progressivePsychomotorDeterioration, p_abnormalityOfExtrapyramidalMotorFunction, p_orofacialDyskinesia, p_paraparesis, p_abnormalPyramidalSign, p_babinskiSign, p_abnormalAuditoryEvokedPotentials, p_abnormalityOfSomatosensoryEvokedPotentials, p_abnormalMotorEvokedPotentials, p_abnormalGlobusPallidusMorphology, p_abnormalCerebellarPeduncleMorphology, p_abnormalFingerMorphology, p_abnormalTibiaMorphology, p_abnormalityOfThePlantarSkinOfFoot]
  genes := [g_cyp27a1]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.stepsWith .relatedTerm,
    skeleton.sharedIds, skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==
  (11, 3, 4, 3, 1, 0, 0, 48, 0, 1)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (65, 10, 52, 3, 0, 26, 39)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.CerebrotendinousXanthomatosis
