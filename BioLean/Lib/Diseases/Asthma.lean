import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `Asthma.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.Asthma
open BioLean.Disease

/-! ## Steps -/

def s_airwayInflammation : Entity .phenotype := ⟨"BIOLEAN:asthma.airway_inflammation", "Airway Inflammation"⟩
def s_type2ImmuneResponseTh2Signaling : Entity .phenotype := ⟨"BIOLEAN:asthma.type_2_immune_response_th2_signaling", "Type 2 Immune Response / Th2 Signaling"⟩
def s_bronchoconstriction : Entity .process := (⟨"GO:0006939", "smooth muscle contraction"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0000192", "smooth muscle cell"⟩ : Entity .cellType) }
def s_mucusOverproduction : Entity .process := ⟨"GO:0070254", "mucus secretion"⟩
def s_airwayRemodeling : Entity .process := ⟨"GO:0048771", "tissue remodeling"⟩
def s_sirt1MediatedNADSignalingAndProtectiveDeacetylation : Entity .phenotype := ⟨"BIOLEAN:asthma.sirt1_mediated_nad_signaling_and_protective_deacetylation", "SIRT1-Mediated NAD+ Signaling and Protective Deacetylation"⟩
def s_reducedClubCellSecretoglobinCC16SCGB1A1AntiInflammatoryProtection : Entity .phenotype := ⟨"BIOLEAN:asthma.reduced_club_cell_secretoglobin_cc16_scgb1a1_anti_inflammatory_protection", "Reduced Club Cell Secretoglobin (CC16/SCGB1A1) Anti-Inflammatory Protection"⟩
def s_earlyLifeRhinovirusWheezingIllnessAndAsthmaInception : Entity .phenotype := ⟨"BIOLEAN:asthma.early_life_rhinovirus_wheezing_illness_and_asthma_inception", "Early-Life Rhinovirus Wheezing Illness and Asthma Inception"⟩
def s_houseDustMiteAllergenProteaseInducedEpithelialOxidantSignaling : Entity .phenotype := ⟨"BIOLEAN:asthma.house_dust_mite_allergen_protease_induced_epithelial_oxidant_signaling", "House Dust Mite Allergen Protease-Induced Epithelial Oxidant Signaling"⟩
def s_beta2AgonistOccupancyOfAirwaySmoothMuscleReceptors : Entity .function := (⟨"GO:0004941", "beta2-adrenergic receptor activity"⟩ : Entity .function).inCtx { anatomy := some (⟨"UBERON:0002185", "bronchus"⟩ : Entity .anatomy), cellType := some (⟨"CL:0002598", "bronchial smooth muscle cell"⟩ : Entity .cellType) }

/-! ## Symptoms and other link targets -/

def p_wheezing : Entity .phenotype := ⟨"HP:0030828", "Wheezing"⟩
def p_coughing : Entity .phenotype := ⟨"HP:0012735", "Cough"⟩
def p_breathlessness : Entity .phenotype := ⟨"BIOLEAN:asthma.symptom.breathlessness", "Breathlessness"⟩
def p_chestTightness : Entity .phenotype := ⟨"HP:0031352", "Chest tightness"⟩
def p_rapidBreathing : Entity .phenotype := ⟨"HP:0002883", "Hyperventilation"⟩
def p_cyanosis : Entity .phenotype := ⟨"HP:0000961", "Cyanosis"⟩
def p_fatigue : Entity .phenotype := ⟨"HP:0012378", "Fatigue"⟩
def p_exerciseIntolerance : Entity .phenotype := ⟨"HP:0003546", "Exercise intolerance"⟩
def p_sleepDisturbance : Entity .phenotype := ⟨"HP:0002360", "Sleep disturbance"⟩
def p_anxiety : Entity .phenotype := ⟨"HP:0000739", "Anxiety"⟩
def p_respiratoryDistress : Entity .phenotype := ⟨"HP:0002098", "Respiratory distress"⟩
def p_reducedExerciseTolerance : Entity .phenotype := ⟨"HP:0003546", "Exercise intolerance"⟩

/-! ## Genes -/

def g_il4 : Entity .gene := ⟨"HGNC:6014", "IL4"⟩
def g_il13 : Entity .gene := ⟨"HGNC:5973", "IL13"⟩
def g_adam33 : Entity .gene := ⟨"HGNC:15478", "ADAM33"⟩
def g_gsdmb : Entity .gene := ⟨"HGNC:23690", "GSDMB"⟩
def g_hlaDRB1 : Entity .gene := ⟨"HGNC:4948", "HLA-DRB1"⟩
def g_ormdl3 : Entity .gene := ⟨"HGNC:16038", "ORMDL3"⟩
def g_bach2 : Entity .gene := ⟨"HGNC:14078", "BACH2"⟩
def g_tnfaip3 : Entity .gene := ⟨"HGNC:11896", "TNFAIP3"⟩
def g_stat3 : Entity .gene := ⟨"HGNC:11364", "STAT3"⟩
def g_cd28 : Entity .gene := ⟨"HGNC:1653", "CD28"⟩
def g_egr2 : Entity .gene := ⟨"HGNC:3239", "EGR2"⟩
def g_ets1 : Entity .gene := ⟨"HGNC:3488", "ETS1"⟩
def g_irf4 : Entity .gene := ⟨"HGNC:6119", "IRF4"⟩
def g_satb1 : Entity .gene := ⟨"HGNC:10541", "SATB1"⟩
def g_smad3 : Entity .gene := ⟨"HGNC:6769", "SMAD3"⟩
def g_il21r : Entity .gene := ⟨"HGNC:6006", "IL21R"⟩
def g_cdhr3 : Entity .gene := ⟨"HGNC:26308", "CDHR3"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "Airway Inflammation", target := .phenotype s_airwayInflammation, curie := s_airwayInflammation.curie,
    grounding := .severalTerms, annotations := [{ slot := "biological_processes", curie := "GO:0006954", label := "inflammatory response" }, { slot := "biological_processes", curie := "GO:0002437", label := "inflammatory response to antigenic stimulus" }, { slot := "cell_types", curie := "CL:0000097", label := "mast cell" }, { slot := "cell_types", curie := "CL:0000771", label := "eosinophil" }, { slot := "cell_types", curie := "CL:0000084", label := "T cell" }, { slot := "cell_types", curie := "CL:0002328", label := "bronchial epithelial cell" }, { slot := "cell_types", curie := "CL:0000767", label := "basophil" }, { slot := "cell_types", curie := "CL:0000775", label := "neutrophil" }] },
  { name := "Type 2 Immune Response / Th2 Signaling", target := .phenotype s_type2ImmuneResponseTh2Signaling, curie := s_type2ImmuneResponseTh2Signaling.curie,
    grounding := .severalTerms, annotations := [{ slot := "genes", curie := "hgnc:6014", label := "IL4" }, { slot := "genes", curie := "hgnc:5973", label := "IL13" }, { slot := "genes", curie := "hgnc:6015", label := "IL4R" }, { slot := "genes", curie := "hgnc:11368", label := "STAT6" }, { slot := "genes", curie := "hgnc:6016", label := "IL5" }, { slot := "genes", curie := "hgnc:4172", label := "GATA3" }, { slot := "biological_processes", curie := "GO:0042092", label := "type 2 immune response" }, { slot := "biological_processes", curie := "GO:0045064", label := "T-helper 2 cell differentiation" }, { slot := "biological_processes", curie := "GO:0035771", label := "interleukin-4-mediated signaling pathway" }, { slot := "biological_processes", curie := "GO:0038043", label := "interleukin-5-mediated signaling pathway" }, { slot := "biological_processes", curie := "GO:0030222", label := "eosinophil differentiation" }, { slot := "biological_processes", curie := "GO:0035708", label := "interleukin-4-dependent isotype switching to IgE isotypes" }, { slot := "biological_processes", curie := "GO:0032633", label := "interleukin-4 production" }, { slot := "cell_types", curie := "CL:0000546", label := "T-helper 2 cell" }, { slot := "cell_types", curie := "CL:0001069", label := "group 2 innate lymphoid cell" }, { slot := "cell_types", curie := "CL:0000097", label := "mast cell" }, { slot := "cell_types", curie := "CL:0000771", label := "eosinophil" }] },
  { name := "Bronchoconstriction", target := .process s_bronchoconstriction, curie := s_bronchoconstriction.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0006939", label := "smooth muscle contraction" }, { slot := "cell_types", curie := "CL:0000192", label := "smooth muscle cell" }] },
  { name := "Mucus Overproduction", target := .process s_mucusOverproduction, curie := s_mucusOverproduction.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0070254", label := "mucus secretion" }, { slot := "cell_types", curie := "CL:0000160", label := "goblet cell" }, { slot := "cell_types", curie := "CL:0002328", label := "bronchial epithelial cell" }, { slot := "cell_types", curie := "CL:0002202", label := "epithelial cell of tracheobronchial tree" }] },
  { name := "Airway Remodeling", target := .process s_airwayRemodeling, curie := s_airwayRemodeling.curie,
    grounding := .term, annotations := [{ slot := "genes", curie := "hgnc:15478", label := "ADAM33" }, { slot := "biological_processes", curie := "GO:0048771", label := "tissue remodeling" }, { slot := "cell_types", curie := "CL:0000057", label := "fibroblast" }, { slot := "cell_types", curie := "CL:0000192", label := "smooth muscle cell" }, { slot := "cell_types", curie := "CL:0002328", label := "bronchial epithelial cell" }] },
  { name := "SIRT1-Mediated NAD+ Signaling and Protective Deacetylation", target := .phenotype s_sirt1MediatedNADSignalingAndProtectiveDeacetylation, curie := s_sirt1MediatedNADSignalingAndProtectiveDeacetylation.curie,
    grounding := .severalTerms, annotations := [{ slot := "biological_processes", curie := "GO:0006476", label := "protein deacetylation" }, { slot := "biological_processes", curie := "GO:0006979", label := "response to oxidative stress" }, { slot := "biological_processes", curie := "GO:0006355", label := "regulation of DNA-templated transcription" }, { slot := "cell_types", curie := "CL:0002598", label := "bronchial smooth muscle cell" }, { slot := "cell_types", curie := "CL:0000160", label := "goblet cell" }, { slot := "cell_types", curie := "CL:0000546", label := "T-helper 2 cell" }, { slot := "genes", curie := "hgnc:14929", label := "SIRT1" }, { slot := "genes", curie := "hgnc:7794", label := "NFKB1" }, { slot := "genes", curie := "hgnc:11364", label := "STAT3" }, { slot := "genes", curie := "hgnc:7782", label := "NFE2L2" }, { slot := "genes", curie := "hgnc:3821", label := "FOXO3" }, { slot := "genes", curie := "hgnc:11766", label := "TGFB1" }] },
  { name := "Reduced Club Cell Secretoglobin (CC16/SCGB1A1) Anti-Inflammatory Protection", target := .phenotype s_reducedClubCellSecretoglobinCC16SCGB1A1AntiInflammatoryProtection, curie := s_reducedClubCellSecretoglobinCC16SCGB1A1AntiInflammatoryProtection.curie,
    grounding := .severalTerms, annotations := [{ slot := "molecular_functions", curie := "GO:0019834", label := "phospholipase A2 inhibitor activity", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0050728", label := "negative regulation of inflammatory response", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0002829", label := "negative regulation of type 2 immune response", modifier := "DECREASED" }, { slot := "cell_types", curie := "CL:0000158", label := "club cell" }, { slot := "genes", curie := "hgnc:12523", label := "SCGB1A1" }] },
  { name := "Early-Life Rhinovirus Wheezing Illness and Asthma Inception", target := .phenotype s_earlyLifeRhinovirusWheezingIllnessAndAsthmaInception, curie := s_earlyLifeRhinovirusWheezingIllnessAndAsthmaInception.curie,
    grounding := .severalTerms, annotations := [{ slot := "genes", curie := "hgnc:26308", label := "CDHR3" }, { slot := "cell_types", curie := "CL:0002328", label := "bronchial epithelial cell" }, { slot := "biological_processes", curie := "GO:0051607", label := "defense response to virus" }, { slot := "biological_processes", curie := "GO:0042092", label := "type 2 immune response", modifier := "INCREASED" }, { slot := "locations", curie := "UBERON:0002048", label := "lung" }] },
  { name := "House Dust Mite Allergen Protease-Induced Epithelial Oxidant Signaling", target := .phenotype s_houseDustMiteAllergenProteaseInducedEpithelialOxidantSignaling, curie := s_houseDustMiteAllergenProteaseInducedEpithelialOxidantSignaling.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0002328", label := "bronchial epithelial cell" }, { slot := "biological_processes", curie := "GO:1903409", label := "reactive oxygen species biosynthetic process", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0006509", label := "membrane protein ectodomain proteolysis", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0035589", label := "G protein-coupled purinergic nucleotide receptor signaling pathway", modifier := "INCREASED" }, { slot := "locations", curie := "UBERON:0002048", label := "lung" }] },
  { name := "Beta2 Agonist Occupancy of Airway Smooth Muscle Receptors", target := .activity s_beta2AgonistOccupancyOfAirwaySmoothMuscleReceptors, curie := s_beta2AgonistOccupancyOfAirwaySmoothMuscleReceptors.curie,
    grounding := .term, annotations := [{ slot := "molecular_functions", curie := "GO:0004941", label := "beta2-adrenergic receptor activity", modifier := "INCREASED" }, { slot := "cell_types", curie := "CL:0002598", label := "bronchial smooth muscle cell" }, { slot := "locations", curie := "UBERON:0002185", label := "bronchus" }, { slot := "genes", curie := "hgnc:286", label := "ADRB2" }] }
]

def links : List UnsignedLink := [
  { id := "airwayInflammation__bronchoconstriction", agent := s_airwayInflammation, target := .process s_bronchoconstriction, targetKind := .step,
    candidates := [
      { pmid := 38395082, polarity := .supports, snippet := "Airway hyperresponsiveness (AHR) is a key clinical feature of asthma. The presence of AHR in people with asthma provides the substrate for bronchoconstriction in response to numerous diverse stimuli, contributing to airflow limitation and symptoms including breathlessness, wheeze, and chest tightness." }] },
  { id := "type2ImmuneResponseTh2Signaling__airwayInflammation", agent := s_type2ImmuneResponseTh2Signaling, target := .phenotype s_airwayInflammation, targetKind := .step },
  { id := "type2ImmuneResponseTh2Signaling__mucusOverproduction", agent := s_type2ImmuneResponseTh2Signaling, target := .process s_mucusOverproduction, targetKind := .step },
  { id := "bronchoconstriction__wheezing", agent := s_bronchoconstriction, target := .phenotype p_wheezing, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 38395082, polarity := .supports, snippet := "contributing to airflow limitation and symptoms including breathlessness, wheeze, and chest tightness." }] },
  { id := "bronchoconstriction__chestTightness", agent := s_bronchoconstriction, target := .phenotype p_chestTightness, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 38395082, polarity := .supports, snippet := "contributing to airflow limitation and symptoms including breathlessness, wheeze, and chest tightness." }] },
  { id := "bronchoconstriction__rapidBreathing", agent := s_bronchoconstriction, target := .phenotype p_rapidBreathing, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 17906597, polarity := .supports, snippet := "increasing rate and depth of breathing during treatment of acute asthma may be a manifestation of metabolic acidosis with hyperventilation rather than worsening airway obstruction" }] },
  { id := "bronchoconstriction__respiratoryDistress", agent := s_bronchoconstriction, target := .phenotype p_respiratoryDistress, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 23798903, polarity := .supports, snippet := "severe acute asthma exacerbations, often leading to respiratory distress, progressive hypoxia, and respiratory failure." }] },
  { id := "bronchoconstriction__cyanosis", agent := s_bronchoconstriction, target := .phenotype p_cyanosis, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 23798903, polarity := .supports, snippet := "severe acute asthma exacerbations, often leading to respiratory distress, progressive hypoxia, and respiratory failure." }] },
  { id := "bronchoconstriction__exerciseIntolerance", agent := s_bronchoconstriction, target := .phenotype p_exerciseIntolerance, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 32280032, polarity := .supports, snippet := "Asthma symptoms can be triggered or magnified during exertion, while physical activity limitation is often present among asthmatic patients." }] },
  { id := "bronchoconstriction__reducedExerciseTolerance", agent := s_bronchoconstriction, target := .phenotype p_reducedExerciseTolerance, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 32280032, polarity := .supports, snippet := "Asthma symptoms can be triggered or magnified during exertion, while physical activity limitation is often present among asthmatic patients." }] },
  { id := "bronchoconstriction__fatigue", agent := s_bronchoconstriction, target := .phenotype p_fatigue, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 33783133, polarity := .supports, snippet := "Fatigue as a symptom is common in asthmatic patients and correlates with asthma-related quality of life, asthma control, dyspnea, depression and anxiety." }] },
  { id := "bronchoconstriction__anxiety", agent := s_bronchoconstriction, target := .phenotype p_anxiety, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 10868701, polarity := .supports, snippet := "Both the attacks themselves and the prospect of attacks generate much anxiety amongst patients." }] },
  { id := "mucusOverproduction__coughing", agent := s_mucusOverproduction, target := .phenotype p_coughing, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 24914235, polarity := .supports, snippet := "The principal clinical manifestations of asthma are repeated episodes of shortness of breath and wheezing that are at least partially reversible, recurrent cough, and excess airway mucus production." }] },
  { id := "mucusOverproduction__sleepDisturbance", agent := s_mucusOverproduction, target := .phenotype p_sleepDisturbance, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 11990234, polarity := .supports, snippet := "Nocturnal airway narrowing in asthma is often associated with sleep disorders, such as episodes of nocturnal and early morning awakening, difficulty in maintaining sleep, and day time sleepiness." }] },
  { id := "sirt1MediatedNADSignalingAndProtectiveDeacetylation__type2ImmuneResponseTh2Signaling", agent := s_sirt1MediatedNADSignalingAndProtectiveDeacetylation, target := .phenotype s_type2ImmuneResponseTh2Signaling, targetKind := .step },
  { id := "sirt1MediatedNADSignalingAndProtectiveDeacetylation__mucusOverproduction", agent := s_sirt1MediatedNADSignalingAndProtectiveDeacetylation, target := .process s_mucusOverproduction, targetKind := .step },
  { id := "sirt1MediatedNADSignalingAndProtectiveDeacetylation__airwayRemodeling", agent := s_sirt1MediatedNADSignalingAndProtectiveDeacetylation, target := .process s_airwayRemodeling, targetKind := .step },
  { id := "sirt1MediatedNADSignalingAndProtectiveDeacetylation__bronchoconstriction", agent := s_sirt1MediatedNADSignalingAndProtectiveDeacetylation, target := .process s_bronchoconstriction, targetKind := .step },
  { id := "reducedClubCellSecretoglobinCC16SCGB1A1AntiInflammatoryProtection__type2ImmuneResponseTh2Signaling", agent := s_reducedClubCellSecretoglobinCC16SCGB1A1AntiInflammatoryProtection, target := .phenotype s_type2ImmuneResponseTh2Signaling, targetKind := .step,
    candidates := [
      { pmid := 15356574, polarity := .supports, snippet := "In vivo, reconstitution of the CC10 gene in CC10-deficient mice resulted in significantly lower levels of T(H)2 cytokines, concomitant with a decrease in GATA-3 expression, after challenge with Ag compared with those seen in mock-transduced mice, which are associated with reduced levels of pulmonary eosinophilia." }] },
  { id := "reducedClubCellSecretoglobinCC16SCGB1A1AntiInflammatoryProtection__airwayRemodeling", agent := s_reducedClubCellSecretoglobinCC16SCGB1A1AntiInflammatoryProtection, target := .process s_airwayRemodeling, targetKind := .step,
    candidates := [
      { pmid := 30543455, polarity := .supports, snippet := "CC16-/- mice had significantly elevated gene expression of procollagen type I, procollagen type III, and α-smooth muscle actin, areas of pronounced collagen deposition and significantly enhanced smooth muscle thickness" }] },
  { id := "earlyLifeRhinovirusWheezingIllnessAndAsthmaInception__type2ImmuneResponseTh2Signaling", agent := s_earlyLifeRhinovirusWheezingIllnessAndAsthmaInception, target := .phenotype s_type2ImmuneResponseTh2Signaling, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "houseDustMiteAllergenProteaseInducedEpithelialOxidantSignaling__airwayInflammation", agent := s_houseDustMiteAllergenProteaseInducedEpithelialOxidantSignaling, target := .phenotype s_airwayInflammation, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0004979", "asthma"⟩
  source := "DisMech Asthma.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_wheezing, p_coughing, p_breathlessness, p_chestTightness, p_rapidBreathing, p_cyanosis, p_fatigue, p_exerciseIntolerance, p_sleepDisturbance, p_anxiety, p_respiratoryDistress, p_reducedExerciseTolerance]
  genes := [g_il4, g_il13, g_adam33, g_gsdmb, g_hlaDRB1, g_ormdl3, g_bach2, g_tnfaip3, g_stat3, g_cd28, g_egr2, g_ets1, g_irf4, g_satb1, g_smad3, g_il21r, g_cdhr3]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.stepsWith .relatedTerm,
    skeleton.sharedIds, skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==
  (10, 4, 0, 6, 0, 0, 0, 12, 1, 17)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (22, 11, 11, 0, 0, 14, 8)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.Asthma
