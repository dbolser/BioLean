import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `Alpha_Mannosidosis.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.AlphaMannosidosis
open BioLean.Disease

/-! ## Steps -/

def s_man2b1LysosomalAlphaMannosidaseDeficiency : Entity .phenotype := ⟨"BIOLEAN:alpha_mannosidosis.man2b1_lysosomal_alpha_mannosidase_deficiency", "MAN2B1 lysosomal alpha-mannosidase deficiency"⟩
def s_mannoseRichOligosaccharideLysosomalStorage : Entity .process := ⟨"GO:0006516", "glycoprotein catabolic process"⟩
def s_neurodevelopmentalAndMotorImpairment : Entity .phenotype := ⟨"BIOLEAN:alpha_mannosidosis.neurodevelopmental_and_motor_impairment", "Neurodevelopmental and motor impairment"⟩
def s_immuneDeficiencyAndRecurrentInfections : Entity .phenotype := ⟨"BIOLEAN:alpha_mannosidosis.immune_deficiency_and_recurrent_infections", "Immune deficiency and recurrent infections"⟩
def s_skeletalAndCraniofacialStorageManifestations : Entity .phenotype := ⟨"BIOLEAN:alpha_mannosidosis.skeletal_and_craniofacial_storage_manifestations", "Skeletal and craniofacial storage manifestations"⟩

/-! ## Symptoms and other link targets -/

def p_inguinalHernia : Entity .phenotype := ⟨"HP:0000023", "Inguinal hernia"⟩
def p_macroglossia : Entity .phenotype := ⟨"HP:0000158", "Macroglossia"⟩
def p_narrowPalate : Entity .phenotype := ⟨"HP:0000189", "Narrow palate"⟩
def p_gingivalOvergrowth : Entity .phenotype := ⟨"HP:0000212", "Gingival overgrowth"⟩
def p_macrocephaly : Entity .phenotype := ⟨"HP:0000256", "Macrocephaly"⟩
def p_coarseFacialFeatures : Entity .phenotype := ⟨"HP:0000280", "Coarse facial features"⟩
def p_mandibularPrognathia : Entity .phenotype := ⟨"HP:0000303", "Mandibular prognathia"⟩
def p_hypertelorism : Entity .phenotype := ⟨"HP:0000316", "Hypertelorism"⟩
def p_prominentSupraorbitalRidges : Entity .phenotype := ⟨"HP:0000336", "Prominent supraorbital ridges"⟩
def p_hearingImpairment : Entity .phenotype := ⟨"HP:0000365", "Hearing impairment"⟩
def p_chronicOtitisMedia : Entity .phenotype := ⟨"HP:0000389", "Chronic otitis media"⟩
def p_macrotia : Entity .phenotype := ⟨"HP:0000400", "Macrotia"⟩
def p_shortNeck : Entity .phenotype := ⟨"HP:0000470", "Short neck"⟩
def p_cataract : Entity .phenotype := ⟨"HP:0000518", "Cataract"⟩
def p_widelySpacedTeeth : Entity .phenotype := ⟨"HP:0000687", "Widely spaced teeth"⟩
def p_dentalMalocclusion : Entity .phenotype := ⟨"HP:0000689", "Dental malocclusion"⟩
def p_atypicalBehavior : Entity .phenotype := ⟨"HP:0000708", "Atypical behavior"⟩
def p_hallucinations : Entity .phenotype := ⟨"HP:0000738", "Hallucinations"⟩
def p_intellectualDisability : Entity .phenotype := ⟨"HP:0001249", "Intellectual disability"⟩
def p_hypotonia : Entity .phenotype := ⟨"HP:0001252", "Hypotonia"⟩
def p_globalDevelopmentalDelay : Entity .phenotype := ⟨"HP:0001263", "Global developmental delay"⟩
def p_arthritis : Entity .phenotype := ⟨"HP:0001369", "Arthritis"⟩
def p_hipDysplasia : Entity .phenotype := ⟨"HP:0001385", "Hip dysplasia"⟩
def p_splenomegaly : Entity .phenotype := ⟨"HP:0001744", "Splenomegaly"⟩
def p_recurrentRespiratoryInfections : Entity .phenotype := ⟨"HP:0002205", "Recurrent respiratory infections"⟩
def p_hepatomegaly : Entity .phenotype := ⟨"HP:0002240", "Hepatomegaly"⟩
def p_increasedIntracranialPressure : Entity .phenotype := ⟨"HP:0002516", "Increased intracranial pressure"⟩
def p_scoliosis : Entity .phenotype := ⟨"HP:0002650", "Scoliosis"⟩
def p_skeletalDysplasia : Entity .phenotype := ⟨"HP:0002652", "Skeletal dysplasia"⟩
def p_delayedSkeletalMaturation : Entity .phenotype := ⟨"HP:0002750", "Delayed skeletal maturation"⟩
def p_kyphosis : Entity .phenotype := ⟨"HP:0002808", "Kyphosis"⟩
def p_craniofacialHyperostosis : Entity .phenotype := ⟨"HP:0004493", "Craniofacial hyperostosis"⟩
def p_depressedNasalBridge : Entity .phenotype := ⟨"HP:0005280", "Depressed nasal bridge"⟩
def p_bowingOfTheLongBones : Entity .phenotype := ⟨"HP:0006487", "Bowing of the long bones"⟩
def p_cornealOpacity : Entity .phenotype := ⟨"HP:0007957", "Corneal opacity"⟩
def p_hypoplasticInferiorIlia : Entity .phenotype := ⟨"HP:0008821", "Hypoplastic inferior ilia"⟩
def p_openBite : Entity .phenotype := ⟨"HP:0010807", "Open bite"⟩
def p_avascularNecrosis : Entity .phenotype := ⟨"HP:0010885", "Avascular necrosis"⟩
def p_abnormalityOfTheHelix : Entity .phenotype := ⟨"HP:0011039", "Abnormal helix morphology"⟩
def p_generalizedAbnormalityOfSkin : Entity .phenotype := ⟨"HP:0011354", "Generalized abnormality of skin"⟩
def p_synostosisOfJoints : Entity .phenotype := ⟨"HP:0100240", "Synostosis of joints"⟩
def p_infantileFormCoarseFacialFeatures : Entity .phenotype := ⟨"HP:0000280", "Coarse facial features"⟩
def p_infantileFormHypertelorism : Entity .phenotype := ⟨"HP:0000316", "Hypertelorism"⟩
def p_infantileFormCataract : Entity .phenotype := ⟨"HP:0000518", "Cataract"⟩
def p_infantileFormIntellectualDisability : Entity .phenotype := ⟨"HP:0001249", "Intellectual disability"⟩
def p_infantileFormHypotonia : Entity .phenotype := ⟨"HP:0001252", "Hypotonia"⟩
def p_infantileFormOtitisMedia : Entity .phenotype := ⟨"HP:0000388", "Otitis media"⟩
def p_infantileFormMixedHearingImpairment : Entity .phenotype := ⟨"HP:0000410", "Mixed hearing impairment"⟩
def p_infantileFormStrabismus : Entity .phenotype := ⟨"HP:0000486", "Strabismus"⟩
def p_infantileFormHypermetropia : Entity .phenotype := ⟨"HP:0000540", "Hypermetropia"⟩
def p_infantileFormMyopia : Entity .phenotype := ⟨"HP:0000545", "Myopia"⟩
def p_infantileFormShortAttentionSpan : Entity .phenotype := ⟨"HP:0000736", "Short attention span"⟩
def p_infantileFormDelayedSpeechAndLanguageDevelopment : Entity .phenotype := ⟨"HP:0000750", "Delayed speech and language development"⟩
def p_infantileFormDysostosisMultiplex : Entity .phenotype := ⟨"HP:0000943", "Dysostosis multiplex"⟩
def p_ataxiaInAlphaMannosidosisSubtypes : Entity .phenotype := ⟨"HP:0001251", "Ataxia"⟩
def p_infantileFormMildIntellectualDisability : Entity .phenotype := ⟨"HP:0001256", "Mild intellectual disability"⟩
def p_adultFormMildIntellectualDisability : Entity .phenotype := ⟨"HP:0001256", "Mild intellectual disability"⟩
def p_infantileFormMotorDelay : Entity .phenotype := ⟨"HP:0001270", "Motor delay"⟩
def p_infantileFormSpecificLearningDisability : Entity .phenotype := ⟨"HP:0001328", "Specific learning disability"⟩
def p_infantileFormHepatosplenomegaly : Entity .phenotype := ⟨"HP:0001433", "Hepatosplenomegaly"⟩
def p_infantileFormPneumonia : Entity .phenotype := ⟨"HP:0002090", "Pneumonia"⟩
def p_infantileFormRecurrentInfections : Entity .phenotype := ⟨"HP:0002719", "Recurrent infections"⟩
def p_adultFormRecurrentInfections : Entity .phenotype := ⟨"HP:0002719", "Recurrent infections"⟩
def p_infantileFormImmunodeficiency : Entity .phenotype := ⟨"HP:0002721", "Immunodeficiency"⟩
def p_infantileFormMyopathy : Entity .phenotype := ⟨"HP:0003198", "Myopathy"⟩
def p_oligosacchariduriaInAlphaMannosidosisSubtypes : Entity .phenotype := ⟨"HP:0010471", "Oligosacchariduria"⟩
def p_infantileFormFacialShapeDeformation : Entity .phenotype := ⟨"HP:0011334", "Facial shape deformation"⟩
def p_infantileFormAbnormalSkeletalMorphology : Entity .phenotype := ⟨"HP:0011842", "Abnormal skeletal morphology"⟩
def p_infantileFormAbnormalCirculatingEnzymeConcentrationOrActivity : Entity .phenotype := ⟨"HP:0012379", "Abnormal circulating enzyme concentration or activity"⟩
def p_astheniaInAlphaMannosidosisSubtypes : Entity .phenotype := ⟨"HP:0025406", "Asthenia"⟩
def p_infantileFormRecurrentGastroenteritis : Entity .phenotype := ⟨"HP:0031123", "Recurrent gastroenteritis"⟩
def o_reducedAcidAlphaMannosidaseActivity : Entity .phenotype := ⟨"BIOLEAN:alpha_mannosidosis.biochemical.reduced_acid_alpha_mannosidase_activity", "Reduced acid alpha-mannosidase activity"⟩
def o_increasedUrinaryMannoseRichOligosaccharides : Entity .phenotype := ⟨"BIOLEAN:alpha_mannosidosis.biochemical.increased_urinary_mannose_rich_oligosaccharides", "Increased urinary mannose-rich oligosaccharides"⟩

/-! ## Genes -/

def g_man2b1 : Entity .gene := ⟨"HGNC:6826", "MAN2B1"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "MAN2B1 lysosomal alpha-mannosidase deficiency", target := .phenotype s_man2b1LysosomalAlphaMannosidaseDeficiency, curie := s_man2b1LysosomalAlphaMannosidaseDeficiency.curie,
    grounding := .severalTerms, annotations := [{ slot := "genes", curie := "hgnc:6826", label := "MAN2B1" }, { slot := "molecular_functions", curie := "GO:0004559", label := "alpha-mannosidase activity", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0006516", label := "glycoprotein catabolic process", modifier := "DECREASED" }, { slot := "cellular_components", curie := "GO:0005764", label := "lysosome" }] },
  { name := "Mannose-rich oligosaccharide lysosomal storage", target := .process s_mannoseRichOligosaccharideLysosomalStorage, curie := s_mannoseRichOligosaccharideLysosomalStorage.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0006516", label := "glycoprotein catabolic process", modifier := "DECREASED" }, { slot := "cellular_components", curie := "GO:0005764", label := "lysosome" }] },
  { name := "Neurodevelopmental and motor impairment", target := .phenotype s_neurodevelopmentalAndMotorImpairment, curie := s_neurodevelopmentalAndMotorImpairment.curie,
    grounding := .undirectedTerm, annotations := [{ slot := "locations", curie := "UBERON:0000955", label := "brain" }, { slot := "biological_processes", curie := "GO:0007417", label := "central nervous system development", modifier := "ABNORMAL" }] },
  { name := "Immune deficiency and recurrent infections", target := .phenotype s_immuneDeficiencyAndRecurrentInfections, curie := s_immuneDeficiencyAndRecurrentInfections.curie,
    grounding := .relatedTerm, annotations := [{ slot := "biological_processes", curie := "GO:0045087", label := "innate immune response", modifier := "DECREASED" }] },
  { name := "Skeletal and craniofacial storage manifestations", target := .phenotype s_skeletalAndCraniofacialStorageManifestations, curie := s_skeletalAndCraniofacialStorageManifestations.curie,
    grounding := .undirectedTerm, annotations := [{ slot := "locations", curie := "UBERON:0001434", label := "skeletal system" }, { slot := "biological_processes", curie := "GO:0001501", label := "skeletal system development", modifier := "ABNORMAL" }] }
]

def links : List UnsignedLink := [
  { id := "man2b1LysosomalAlphaMannosidaseDeficiency__mannoseRichOligosaccharideLysosomalStorage", agent := s_man2b1LysosomalAlphaMannosidaseDeficiency, target := .process s_mannoseRichOligosaccharideLysosomalStorage, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 36849760, polarity := .supports, snippet := "alpha-mannosidase deficiency that leads to the accumulation" }] },
  { id := "man2b1LysosomalAlphaMannosidaseDeficiency__reducedAcidAlphaMannosidaseActivity", agent := s_man2b1LysosomalAlphaMannosidaseDeficiency, target := .phenotype o_reducedAcidAlphaMannosidaseActivity, targetKind := .other, linkType := "DIRECT",
    candidates := [
      { pmid := 18651971, polarity := .supports, snippet := "Diagnosis is made by measuring acid alpha-mannosidase activity in leukocytes or" }] },
  { id := "man2b1LysosomalAlphaMannosidaseDeficiency__infantileFormAbnormalCirculatingEnzymeConcentrationOrActivity", agent := s_man2b1LysosomalAlphaMannosidaseDeficiency, target := .phenotype p_infantileFormAbnormalCirculatingEnzymeConcentrationOrActivity, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:309282"] },
  { id := "mannoseRichOligosaccharideLysosomalStorage__neurodevelopmentalAndMotorImpairment", agent := s_mannoseRichOligosaccharideLysosomalStorage, target := .phenotype s_neurodevelopmentalAndMotorImpairment, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 26048034, polarity := .supports, snippet := "Symptoms include intellectual disabilities, hearing impairment, motor function disturbances, facial coarsening and musculoskeletal abnormalities." }] },
  { id := "mannoseRichOligosaccharideLysosomalStorage__immuneDeficiencyAndRecurrentInfections", agent := s_mannoseRichOligosaccharideLysosomalStorage, target := .phenotype s_immuneDeficiencyAndRecurrentInfections, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 18651971, polarity := .supports, snippet := "Main features are immune deficiency (manifested by recurrent infections, especially in the first decade of life)," }] },
  { id := "mannoseRichOligosaccharideLysosomalStorage__skeletalAndCraniofacialStorageManifestations", agent := s_mannoseRichOligosaccharideLysosomalStorage, target := .phenotype s_skeletalAndCraniofacialStorageManifestations, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 18651971, polarity := .supports, snippet := "skeletal abnormalities (mild-to-moderate dysostosis multiplex, scoliosis and deformation of the sternum)" }] },
  { id := "mannoseRichOligosaccharideLysosomalStorage__increasedUrinaryMannoseRichOligosaccharides", agent := s_mannoseRichOligosaccharideLysosomalStorage, target := .phenotype o_increasedUrinaryMannoseRichOligosaccharides, targetKind := .other, linkType := "DIRECT",
    candidates := [
      { pmid := 18651971, polarity := .supports, snippet := "secretion of mannose-rich oligosaccharides is suggestive, but not diagnostic." }] },
  { id := "mannoseRichOligosaccharideLysosomalStorage__oligosacchariduriaInAlphaMannosidosisSubtypes", agent := s_mannoseRichOligosaccharideLysosomalStorage, target := .phenotype p_oligosacchariduriaInAlphaMannosidosisSubtypes, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:309282"] },
  { id := "mannoseRichOligosaccharideLysosomalStorage__hearingImpairment", agent := s_mannoseRichOligosaccharideLysosomalStorage, target := .phenotype p_hearingImpairment, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 18651971, polarity := .supports, snippet := "hearing impairment (moderate-to-severe sensorineural hearing loss)" }] },
  { id := "mannoseRichOligosaccharideLysosomalStorage__cataract", agent := s_mannoseRichOligosaccharideLysosomalStorage, target := .phenotype p_cataract, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:61"] },
  { id := "mannoseRichOligosaccharideLysosomalStorage__cornealOpacity", agent := s_mannoseRichOligosaccharideLysosomalStorage, target := .phenotype p_cornealOpacity, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:61"] },
  { id := "mannoseRichOligosaccharideLysosomalStorage__infantileFormCataract", agent := s_mannoseRichOligosaccharideLysosomalStorage, target := .phenotype p_infantileFormCataract, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:309282"] },
  { id := "mannoseRichOligosaccharideLysosomalStorage__infantileFormStrabismus", agent := s_mannoseRichOligosaccharideLysosomalStorage, target := .phenotype p_infantileFormStrabismus, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:309282"] },
  { id := "mannoseRichOligosaccharideLysosomalStorage__infantileFormHypermetropia", agent := s_mannoseRichOligosaccharideLysosomalStorage, target := .phenotype p_infantileFormHypermetropia, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:309282"] },
  { id := "mannoseRichOligosaccharideLysosomalStorage__infantileFormMyopia", agent := s_mannoseRichOligosaccharideLysosomalStorage, target := .phenotype p_infantileFormMyopia, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:309282"] },
  { id := "mannoseRichOligosaccharideLysosomalStorage__splenomegaly", agent := s_mannoseRichOligosaccharideLysosomalStorage, target := .phenotype p_splenomegaly, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:61"] },
  { id := "mannoseRichOligosaccharideLysosomalStorage__hepatomegaly", agent := s_mannoseRichOligosaccharideLysosomalStorage, target := .phenotype p_hepatomegaly, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:61"] },
  { id := "mannoseRichOligosaccharideLysosomalStorage__infantileFormHepatosplenomegaly", agent := s_mannoseRichOligosaccharideLysosomalStorage, target := .phenotype p_infantileFormHepatosplenomegaly, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:309282"] },
  { id := "mannoseRichOligosaccharideLysosomalStorage__generalizedAbnormalityOfSkin", agent := s_mannoseRichOligosaccharideLysosomalStorage, target := .phenotype p_generalizedAbnormalityOfSkin, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:61"] },
  { id := "mannoseRichOligosaccharideLysosomalStorage__inguinalHernia", agent := s_mannoseRichOligosaccharideLysosomalStorage, target := .phenotype p_inguinalHernia, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:61"] },
  { id := "neurodevelopmentalAndMotorImpairment__intellectualDisability", agent := s_neurodevelopmentalAndMotorImpairment, target := .phenotype p_intellectualDisability, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 26048034, polarity := .supports, snippet := "Symptoms include intellectual disabilities, hearing impairment, motor function disturbances, facial coarsening and musculoskeletal abnormalities." }] },
  { id := "neurodevelopmentalAndMotorImpairment__globalDevelopmentalDelay", agent := s_neurodevelopmentalAndMotorImpairment, target := .phenotype p_globalDevelopmentalDelay, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:61"] },
  { id := "neurodevelopmentalAndMotorImpairment__hypotonia", agent := s_neurodevelopmentalAndMotorImpairment, target := .phenotype p_hypotonia, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:61"] },
  { id := "neurodevelopmentalAndMotorImpairment__atypicalBehavior", agent := s_neurodevelopmentalAndMotorImpairment, target := .phenotype p_atypicalBehavior, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:61"] },
  { id := "neurodevelopmentalAndMotorImpairment__hallucinations", agent := s_neurodevelopmentalAndMotorImpairment, target := .phenotype p_hallucinations, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:61"] },
  { id := "neurodevelopmentalAndMotorImpairment__increasedIntracranialPressure", agent := s_neurodevelopmentalAndMotorImpairment, target := .phenotype p_increasedIntracranialPressure, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:61"] },
  { id := "neurodevelopmentalAndMotorImpairment__infantileFormIntellectualDisability", agent := s_neurodevelopmentalAndMotorImpairment, target := .phenotype p_infantileFormIntellectualDisability, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:309282"] },
  { id := "neurodevelopmentalAndMotorImpairment__infantileFormHypotonia", agent := s_neurodevelopmentalAndMotorImpairment, target := .phenotype p_infantileFormHypotonia, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:309282"] },
  { id := "neurodevelopmentalAndMotorImpairment__infantileFormShortAttentionSpan", agent := s_neurodevelopmentalAndMotorImpairment, target := .phenotype p_infantileFormShortAttentionSpan, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:309282"] },
  { id := "neurodevelopmentalAndMotorImpairment__infantileFormDelayedSpeechAndLanguageDevelopment", agent := s_neurodevelopmentalAndMotorImpairment, target := .phenotype p_infantileFormDelayedSpeechAndLanguageDevelopment, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:309282"] },
  { id := "neurodevelopmentalAndMotorImpairment__ataxiaInAlphaMannosidosisSubtypes", agent := s_neurodevelopmentalAndMotorImpairment, target := .phenotype p_ataxiaInAlphaMannosidosisSubtypes, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:309282"] },
  { id := "neurodevelopmentalAndMotorImpairment__infantileFormMildIntellectualDisability", agent := s_neurodevelopmentalAndMotorImpairment, target := .phenotype p_infantileFormMildIntellectualDisability, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:309282"] },
  { id := "neurodevelopmentalAndMotorImpairment__adultFormMildIntellectualDisability", agent := s_neurodevelopmentalAndMotorImpairment, target := .phenotype p_adultFormMildIntellectualDisability, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:309288"] },
  { id := "neurodevelopmentalAndMotorImpairment__infantileFormMotorDelay", agent := s_neurodevelopmentalAndMotorImpairment, target := .phenotype p_infantileFormMotorDelay, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:309282"] },
  { id := "neurodevelopmentalAndMotorImpairment__infantileFormSpecificLearningDisability", agent := s_neurodevelopmentalAndMotorImpairment, target := .phenotype p_infantileFormSpecificLearningDisability, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:309282"] },
  { id := "neurodevelopmentalAndMotorImpairment__infantileFormMyopathy", agent := s_neurodevelopmentalAndMotorImpairment, target := .phenotype p_infantileFormMyopathy, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:309282"] },
  { id := "neurodevelopmentalAndMotorImpairment__astheniaInAlphaMannosidosisSubtypes", agent := s_neurodevelopmentalAndMotorImpairment, target := .phenotype p_astheniaInAlphaMannosidosisSubtypes, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:309282"] },
  { id := "immuneDeficiencyAndRecurrentInfections__recurrentRespiratoryInfections", agent := s_immuneDeficiencyAndRecurrentInfections, target := .phenotype p_recurrentRespiratoryInfections, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 18651971, polarity := .supports, snippet := "Main features are immune deficiency (manifested by recurrent infections, especially in the first decade of life)," }] },
  { id := "immuneDeficiencyAndRecurrentInfections__chronicOtitisMedia", agent := s_immuneDeficiencyAndRecurrentInfections, target := .phenotype p_chronicOtitisMedia, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:61"] },
  { id := "immuneDeficiencyAndRecurrentInfections__infantileFormOtitisMedia", agent := s_immuneDeficiencyAndRecurrentInfections, target := .phenotype p_infantileFormOtitisMedia, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:309282"] },
  { id := "immuneDeficiencyAndRecurrentInfections__infantileFormMixedHearingImpairment", agent := s_immuneDeficiencyAndRecurrentInfections, target := .phenotype p_infantileFormMixedHearingImpairment, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:309282"] },
  { id := "immuneDeficiencyAndRecurrentInfections__infantileFormPneumonia", agent := s_immuneDeficiencyAndRecurrentInfections, target := .phenotype p_infantileFormPneumonia, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:309282"] },
  { id := "immuneDeficiencyAndRecurrentInfections__infantileFormRecurrentInfections", agent := s_immuneDeficiencyAndRecurrentInfections, target := .phenotype p_infantileFormRecurrentInfections, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:309282"] },
  { id := "immuneDeficiencyAndRecurrentInfections__adultFormRecurrentInfections", agent := s_immuneDeficiencyAndRecurrentInfections, target := .phenotype p_adultFormRecurrentInfections, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:309288"] },
  { id := "immuneDeficiencyAndRecurrentInfections__infantileFormImmunodeficiency", agent := s_immuneDeficiencyAndRecurrentInfections, target := .phenotype p_infantileFormImmunodeficiency, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:309282"] },
  { id := "immuneDeficiencyAndRecurrentInfections__infantileFormRecurrentGastroenteritis", agent := s_immuneDeficiencyAndRecurrentInfections, target := .phenotype p_infantileFormRecurrentGastroenteritis, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:309282"] },
  { id := "skeletalAndCraniofacialStorageManifestations__coarseFacialFeatures", agent := s_skeletalAndCraniofacialStorageManifestations, target := .phenotype p_coarseFacialFeatures, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 26048034, polarity := .supports, snippet := "Symptoms include intellectual disabilities, hearing impairment, motor function disturbances, facial coarsening and musculoskeletal abnormalities." }] },
  { id := "skeletalAndCraniofacialStorageManifestations__skeletalDysplasia", agent := s_skeletalAndCraniofacialStorageManifestations, target := .phenotype p_skeletalDysplasia, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:61"] },
  { id := "skeletalAndCraniofacialStorageManifestations__scoliosis", agent := s_skeletalAndCraniofacialStorageManifestations, target := .phenotype p_scoliosis, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 18651971, polarity := .supports, snippet := "skeletal abnormalities (mild-to-moderate dysostosis multiplex, scoliosis and deformation of the sternum)" }] },
  { id := "skeletalAndCraniofacialStorageManifestations__macroglossia", agent := s_skeletalAndCraniofacialStorageManifestations, target := .phenotype p_macroglossia, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:61"] },
  { id := "skeletalAndCraniofacialStorageManifestations__narrowPalate", agent := s_skeletalAndCraniofacialStorageManifestations, target := .phenotype p_narrowPalate, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:61"] },
  { id := "skeletalAndCraniofacialStorageManifestations__gingivalOvergrowth", agent := s_skeletalAndCraniofacialStorageManifestations, target := .phenotype p_gingivalOvergrowth, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:61"] },
  { id := "skeletalAndCraniofacialStorageManifestations__macrocephaly", agent := s_skeletalAndCraniofacialStorageManifestations, target := .phenotype p_macrocephaly, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:61"] },
  { id := "skeletalAndCraniofacialStorageManifestations__mandibularPrognathia", agent := s_skeletalAndCraniofacialStorageManifestations, target := .phenotype p_mandibularPrognathia, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:61"] },
  { id := "skeletalAndCraniofacialStorageManifestations__hypertelorism", agent := s_skeletalAndCraniofacialStorageManifestations, target := .phenotype p_hypertelorism, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:61"] },
  { id := "skeletalAndCraniofacialStorageManifestations__prominentSupraorbitalRidges", agent := s_skeletalAndCraniofacialStorageManifestations, target := .phenotype p_prominentSupraorbitalRidges, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:61"] },
  { id := "skeletalAndCraniofacialStorageManifestations__macrotia", agent := s_skeletalAndCraniofacialStorageManifestations, target := .phenotype p_macrotia, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:61"] },
  { id := "skeletalAndCraniofacialStorageManifestations__shortNeck", agent := s_skeletalAndCraniofacialStorageManifestations, target := .phenotype p_shortNeck, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:61"] },
  { id := "skeletalAndCraniofacialStorageManifestations__widelySpacedTeeth", agent := s_skeletalAndCraniofacialStorageManifestations, target := .phenotype p_widelySpacedTeeth, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:61"] },
  { id := "skeletalAndCraniofacialStorageManifestations__dentalMalocclusion", agent := s_skeletalAndCraniofacialStorageManifestations, target := .phenotype p_dentalMalocclusion, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:61"] },
  { id := "skeletalAndCraniofacialStorageManifestations__arthritis", agent := s_skeletalAndCraniofacialStorageManifestations, target := .phenotype p_arthritis, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:61"] },
  { id := "skeletalAndCraniofacialStorageManifestations__hipDysplasia", agent := s_skeletalAndCraniofacialStorageManifestations, target := .phenotype p_hipDysplasia, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:61"] },
  { id := "skeletalAndCraniofacialStorageManifestations__delayedSkeletalMaturation", agent := s_skeletalAndCraniofacialStorageManifestations, target := .phenotype p_delayedSkeletalMaturation, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:61"] },
  { id := "skeletalAndCraniofacialStorageManifestations__kyphosis", agent := s_skeletalAndCraniofacialStorageManifestations, target := .phenotype p_kyphosis, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:61"] },
  { id := "skeletalAndCraniofacialStorageManifestations__craniofacialHyperostosis", agent := s_skeletalAndCraniofacialStorageManifestations, target := .phenotype p_craniofacialHyperostosis, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:61"] },
  { id := "skeletalAndCraniofacialStorageManifestations__depressedNasalBridge", agent := s_skeletalAndCraniofacialStorageManifestations, target := .phenotype p_depressedNasalBridge, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:61"] },
  { id := "skeletalAndCraniofacialStorageManifestations__bowingOfTheLongBones", agent := s_skeletalAndCraniofacialStorageManifestations, target := .phenotype p_bowingOfTheLongBones, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:61"] },
  { id := "skeletalAndCraniofacialStorageManifestations__hypoplasticInferiorIlia", agent := s_skeletalAndCraniofacialStorageManifestations, target := .phenotype p_hypoplasticInferiorIlia, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:61"] },
  { id := "skeletalAndCraniofacialStorageManifestations__openBite", agent := s_skeletalAndCraniofacialStorageManifestations, target := .phenotype p_openBite, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:61"] },
  { id := "skeletalAndCraniofacialStorageManifestations__avascularNecrosis", agent := s_skeletalAndCraniofacialStorageManifestations, target := .phenotype p_avascularNecrosis, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:61"] },
  { id := "skeletalAndCraniofacialStorageManifestations__abnormalityOfTheHelix", agent := s_skeletalAndCraniofacialStorageManifestations, target := .phenotype p_abnormalityOfTheHelix, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:61"] },
  { id := "skeletalAndCraniofacialStorageManifestations__synostosisOfJoints", agent := s_skeletalAndCraniofacialStorageManifestations, target := .phenotype p_synostosisOfJoints, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:61"] },
  { id := "skeletalAndCraniofacialStorageManifestations__infantileFormCoarseFacialFeatures", agent := s_skeletalAndCraniofacialStorageManifestations, target := .phenotype p_infantileFormCoarseFacialFeatures, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:309282"] },
  { id := "skeletalAndCraniofacialStorageManifestations__infantileFormHypertelorism", agent := s_skeletalAndCraniofacialStorageManifestations, target := .phenotype p_infantileFormHypertelorism, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:309282"] },
  { id := "skeletalAndCraniofacialStorageManifestations__infantileFormDysostosisMultiplex", agent := s_skeletalAndCraniofacialStorageManifestations, target := .phenotype p_infantileFormDysostosisMultiplex, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:309282"] },
  { id := "skeletalAndCraniofacialStorageManifestations__infantileFormFacialShapeDeformation", agent := s_skeletalAndCraniofacialStorageManifestations, target := .phenotype p_infantileFormFacialShapeDeformation, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:309282"] },
  { id := "skeletalAndCraniofacialStorageManifestations__infantileFormAbnormalSkeletalMorphology", agent := s_skeletalAndCraniofacialStorageManifestations, target := .phenotype p_infantileFormAbnormalSkeletalMorphology, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:309282"] }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0009561", "alpha-mannosidosis"⟩
  source := "DisMech Alpha_Mannosidosis.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_inguinalHernia, p_macroglossia, p_narrowPalate, p_gingivalOvergrowth, p_macrocephaly, p_coarseFacialFeatures, p_mandibularPrognathia, p_hypertelorism, p_prominentSupraorbitalRidges, p_hearingImpairment, p_chronicOtitisMedia, p_macrotia, p_shortNeck, p_cataract, p_widelySpacedTeeth, p_dentalMalocclusion, p_atypicalBehavior, p_hallucinations, p_intellectualDisability, p_hypotonia, p_globalDevelopmentalDelay, p_arthritis, p_hipDysplasia, p_splenomegaly, p_recurrentRespiratoryInfections, p_hepatomegaly, p_increasedIntracranialPressure, p_scoliosis, p_skeletalDysplasia, p_delayedSkeletalMaturation, p_kyphosis, p_craniofacialHyperostosis, p_depressedNasalBridge, p_bowingOfTheLongBones, p_cornealOpacity, p_hypoplasticInferiorIlia, p_openBite, p_avascularNecrosis, p_abnormalityOfTheHelix, p_generalizedAbnormalityOfSkin, p_synostosisOfJoints, p_infantileFormCoarseFacialFeatures, p_infantileFormHypertelorism, p_infantileFormCataract, p_infantileFormIntellectualDisability, p_infantileFormHypotonia, p_infantileFormOtitisMedia, p_infantileFormMixedHearingImpairment, p_infantileFormStrabismus, p_infantileFormHypermetropia, p_infantileFormMyopia, p_infantileFormShortAttentionSpan, p_infantileFormDelayedSpeechAndLanguageDevelopment, p_infantileFormDysostosisMultiplex, p_ataxiaInAlphaMannosidosisSubtypes, p_infantileFormMildIntellectualDisability, p_adultFormMildIntellectualDisability, p_infantileFormMotorDelay, p_infantileFormSpecificLearningDisability, p_infantileFormHepatosplenomegaly, p_infantileFormPneumonia, p_infantileFormRecurrentInfections, p_adultFormRecurrentInfections, p_infantileFormImmunodeficiency, p_infantileFormMyopathy, p_oligosacchariduriaInAlphaMannosidosisSubtypes, p_infantileFormFacialShapeDeformation, p_infantileFormAbnormalSkeletalMorphology, p_infantileFormAbnormalCirculatingEnzymeConcentrationOrActivity, p_astheniaInAlphaMannosidosisSubtypes, p_infantileFormRecurrentGastroenteritis]
  genes := [g_man2b1]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.stepsWith .relatedTerm,
    skeleton.sharedIds, skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==
  (5, 1, 0, 1, 2, 1, 0, 71, 0, 1)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (77, 4, 71, 2, 0, 11, 66)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.AlphaMannosidosis
