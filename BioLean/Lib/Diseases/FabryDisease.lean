import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `Fabry_Disease.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.FabryDisease
open BioLean.Disease

/-! ## Steps -/

def s_alphaGalactosidaseADeficiency : Entity .phenotype := ⟨"BIOLEAN:fabry_disease.alpha_galactosidase_a_deficiency", "Alpha-galactosidase A deficiency"⟩
def s_lysosomalGb3AndLysoGb3Accumulation : Entity .phenotype := ⟨"BIOLEAN:fabry_disease.lysosomal_gb3_and_lyso_gb3_accumulation", "Lysosomal Gb3 and lyso-Gb3 accumulation"⟩
def s_tissueSpecificGlycosphingolipidStorage : Entity .phenotype := ⟨"BIOLEAN:fabry_disease.tissue_specific_glycosphingolipid_storage", "Tissue-specific glycosphingolipid storage"⟩
def s_renalGlycosphingolipidStorageAndPodocyteInjury : Entity .phenotype := ⟨"BIOLEAN:fabry_disease.renal_glycosphingolipid_storage_and_podocyte_injury", "Renal glycosphingolipid storage and podocyte injury"⟩
def s_renalMicrovascularEndothelialGlycosphingolipidStorage : Entity .phenotype := ⟨"BIOLEAN:fabry_disease.renal_microvascular_endothelial_glycosphingolipid_storage", "Renal microvascular endothelial glycosphingolipid storage"⟩
def s_cardiomyocyteGlycosphingolipidStorage : Entity .phenotype := ⟨"BIOLEAN:fabry_disease.cardiomyocyte_glycosphingolipid_storage", "Cardiomyocyte glycosphingolipid storage"⟩
def s_myocardialHypertrophicAndFibroticRemodeling : Entity .phenotype := ⟨"BIOLEAN:fabry_disease.myocardial_hypertrophic_and_fibrotic_remodeling", "Myocardial hypertrophic and fibrotic remodeling"⟩
def s_cardiomyocyteAutophagyImpairmentAndOxidativeStress : Entity .phenotype := ⟨"BIOLEAN:fabry_disease.cardiomyocyte_autophagy_impairment_and_oxidative_stress", "Cardiomyocyte autophagy impairment and oxidative stress"⟩
def s_atrialCardiomyocyteElectrophysiologicalRemodeling : Entity .phenotype := ⟨"BIOLEAN:fabry_disease.atrial_cardiomyocyte_electrophysiological_remodeling", "Atrial cardiomyocyte electrophysiological remodeling"⟩
def s_vascularEndothelialGlycosphingolipidStorageAndDysfunction : Entity .phenotype := ⟨"BIOLEAN:fabry_disease.vascular_endothelial_glycosphingolipid_storage_and_dysfunction", "Vascular endothelial glycosphingolipid storage and dysfunction"⟩
def s_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage : Entity .phenotype := ⟨"BIOLEAN:fabry_disease.peripheral_small_fiber_and_autonomic_glycosphingolipid_storage", "Peripheral small-fiber and autonomic glycosphingolipid storage"⟩
def s_ocularGlycosphingolipidDeposition : Entity .phenotype := ⟨"BIOLEAN:fabry_disease.ocular_glycosphingolipid_deposition", "Ocular glycosphingolipid deposition"⟩
def s_cutaneousVascularGlycosphingolipidStorage : Entity .phenotype := ⟨"BIOLEAN:fabry_disease.cutaneous_vascular_glycosphingolipid_storage", "Cutaneous vascular glycosphingolipid storage"⟩
def s_endoplasmicReticulumStressAndUnfoldedProteinResponse : Entity .phenotype := ⟨"BIOLEAN:fabry_disease.endoplasmic_reticulum_stress_and_unfolded_protein_response", "Endoplasmic reticulum stress and unfolded protein response"⟩
def s_mitochondrialDysfunctionAndOxidativeStress : Entity .phenotype := ⟨"BIOLEAN:fabry_disease.mitochondrial_dysfunction_and_oxidative_stress", "Mitochondrial dysfunction and oxidative stress"⟩
def s_autophagyImpairment : Entity .process := (⟨"GO:0006914", "autophagy"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0000653", "podocyte"⟩ : Entity .cellType) }
def s_innateImmuneActivationAndInflammation : Entity .phenotype := ⟨"BIOLEAN:fabry_disease.innate_immune_activation_and_inflammation", "Innate immune activation and inflammation"⟩
def s_fibrosisAndExtracellularMatrixRemodeling : Entity .phenotype := ⟨"BIOLEAN:fabry_disease.fibrosis_and_extracellular_matrix_remodeling", "Fibrosis and extracellular matrix remodeling"⟩

/-! ## Symptoms and other link targets -/

def p_acroparesthesia : Entity .phenotype := ⟨"HP:0031006", "Acroparesthesia"⟩
def p_neuropathicPain : Entity .phenotype := ⟨"HP:0012531", "Pain"⟩
def p_hypohidrosis : Entity .phenotype := ⟨"HP:0000966", "Hypohidrosis"⟩
def p_heatIntolerance : Entity .phenotype := ⟨"HP:0002046", "Heat intolerance"⟩
def p_abdominalPain : Entity .phenotype := ⟨"HP:0002027", "Abdominal pain"⟩
def p_nauseaAndVomiting : Entity .phenotype := ⟨"HP:0002017", "Nausea and vomiting"⟩
def p_angiokeratomas : Entity .phenotype := ⟨"HP:0001014", "Angiokeratoma"⟩
def p_proteinuria : Entity .phenotype := ⟨"HP:0000093", "proteinuria"⟩
def p_chronicKidneyDisease : Entity .phenotype := ⟨"HP:0012622", "Chronic kidney disease"⟩
def p_leftVentricularHypertrophy : Entity .phenotype := ⟨"HP:0001712", "Left ventricular hypertrophy"⟩
def p_cardiacArrhythmia : Entity .phenotype := ⟨"HP:0011675", "Arrhythmia"⟩
def p_earlyAtrialECGChanges : Entity .phenotype := ⟨"HP:0003115", "Abnormal EKG"⟩
def p_stroke : Entity .phenotype := ⟨"HP:0001297", "stroke"⟩
def p_transientIschemicAttack : Entity .phenotype := ⟨"HP:0002326", "Transient ischemic attack"⟩
def p_hearingImpairment : Entity .phenotype := ⟨"HP:0000365", "Hearing impairment"⟩
def p_tinnitus : Entity .phenotype := ⟨"HP:0000360", "Tinnitus"⟩
def p_corneaVerticillata : Entity .phenotype := ⟨"HP:0500008", "Cornea verticillata"⟩
def p_cornealOpacity : Entity .phenotype := ⟨"HP:0007957", "Corneal opacity"⟩
def p_cataract : Entity .phenotype := ⟨"HP:0000518", "Cataract"⟩
def p_elevatedCirculatingGlobotriaosylceramideConcentration : Entity .phenotype := ⟨"HP:0033595", "Elevated circulating globotriaosylceramide concentration"⟩
def p_reducedAlphaGalactosidaseAEnzymaticActivity : Entity .phenotype := ⟨"HP:0034864", "Decreased alpha-galactosidase A activity"⟩
def p_nephroticSyndrome : Entity .phenotype := ⟨"HP:0000100", "Nephrotic syndrome"⟩
def p_congestiveHeartFailure : Entity .phenotype := ⟨"HP:0001635", "Congestive heart failure"⟩
def p_conjunctivalTelangiectasia : Entity .phenotype := ⟨"HP:0000524", "Conjunctival telangiectasia"⟩
def o_lysoGb3 : Entity .phenotype := ⟨"NCIT:C209601", "Globotriaosylsphingosine Measurement"⟩
def o_renalGlobotriaosylceramideInclusions : Entity .phenotype := ⟨"NCIT:C209593", "Globotriaosylceramide Measurement"⟩

/-! ## Genes -/

def g_gla : Entity .gene := ⟨"HGNC:4296", "GLA"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "Alpha-galactosidase A deficiency", target := .phenotype s_alphaGalactosidaseADeficiency, curie := s_alphaGalactosidaseADeficiency.curie,
    grounding := .severalTerms, annotations := [{ slot := "molecular_functions", curie := "GO:0004557", label := "alpha-galactosidase activity" }, { slot := "biological_processes", curie := "GO:0019377", label := "glycolipid catabolic process" }, { slot := "genes", curie := "hgnc:4296", label := "GLA" }] },
  { name := "Lysosomal Gb3 and lyso-Gb3 accumulation", target := .phenotype s_lysosomalGb3AndLysoGb3Accumulation, curie := s_lysosomalGb3AndLysoGb3Accumulation.curie,
    grounding := .severalTerms, annotations := [{ slot := "chemical_entities", curie := "CHEBI:18313", label := "alpha-D-galactosyl-(1->4)-beta-D-galactosyl-(1->4)-beta-D-glucosylceramide" }, { slot := "biological_processes", curie := "GO:0006687", label := "glycosphingolipid metabolic process" }, { slot := "cellular_components", curie := "GO:0005764", label := "lysosome" }] },
  { name := "Tissue-specific glycosphingolipid storage", target := .phenotype s_tissueSpecificGlycosphingolipidStorage, curie := s_tissueSpecificGlycosphingolipidStorage.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Renal glycosphingolipid storage and podocyte injury", target := .phenotype s_renalGlycosphingolipidStorageAndPodocyteInjury, curie := s_renalGlycosphingolipidStorageAndPodocyteInjury.curie,
    grounding := .noTerm, annotations := [{ slot := "cell_types", curie := "CL:0000653", label := "podocyte" }, { slot := "locations", curie := "UBERON:0002113", label := "kidney" }] },
  { name := "Renal microvascular endothelial glycosphingolipid storage", target := .phenotype s_renalMicrovascularEndothelialGlycosphingolipidStorage, curie := s_renalMicrovascularEndothelialGlycosphingolipidStorage.curie,
    grounding := .noTerm, annotations := [{ slot := "cell_types", curie := "CL:1001033", label := "peritubular capillary endothelial cell" }, { slot := "locations", curie := "UBERON:0005272", label := "peritubular capillary" }] },
  { name := "Cardiomyocyte glycosphingolipid storage", target := .phenotype s_cardiomyocyteGlycosphingolipidStorage, curie := s_cardiomyocyteGlycosphingolipidStorage.curie,
    grounding := .noTerm, annotations := [{ slot := "cell_types", curie := "CL:0000746", label := "cardiac muscle cell" }, { slot := "locations", curie := "UBERON:0000948", label := "heart" }] },
  { name := "Myocardial hypertrophic and fibrotic remodeling", target := .phenotype s_myocardialHypertrophicAndFibroticRemodeling, curie := s_myocardialHypertrophicAndFibroticRemodeling.curie,
    grounding := .noTerm, annotations := [{ slot := "locations", curie := "UBERON:0000948", label := "heart" }] },
  { name := "Cardiomyocyte autophagy impairment and oxidative stress", target := .phenotype s_cardiomyocyteAutophagyImpairmentAndOxidativeStress, curie := s_cardiomyocyteAutophagyImpairmentAndOxidativeStress.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000746", label := "cardiac muscle cell" }, { slot := "locations", curie := "UBERON:0000948", label := "heart" }, { slot := "biological_processes", curie := "GO:0006914", label := "autophagy", modifier := "DYSREGULATED" }, { slot := "biological_processes", curie := "GO:0072593", label := "reactive oxygen species metabolic process", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0006915", label := "apoptotic process", modifier := "INCREASED" }] },
  { name := "Atrial cardiomyocyte electrophysiological remodeling", target := .phenotype s_atrialCardiomyocyteElectrophysiologicalRemodeling, curie := s_atrialCardiomyocyteElectrophysiologicalRemodeling.curie,
    grounding := .undirectedTerm, annotations := [{ slot := "cell_types", curie := "CL:0002129", label := "regular atrial cardiac myocyte" }, { slot := "locations", curie := "UBERON:0002081", label := "cardiac atrium" }, { slot := "biological_processes", curie := "GO:0086001", label := "cardiac muscle cell action potential", modifier := "DYSREGULATED" }] },
  { name := "Vascular endothelial glycosphingolipid storage and dysfunction", target := .phenotype s_vascularEndothelialGlycosphingolipidStorageAndDysfunction, curie := s_vascularEndothelialGlycosphingolipidStorageAndDysfunction.curie,
    grounding := .relatedTerm, annotations := [{ slot := "cell_types", curie := "CL:0000115", label := "endothelial cell" }, { slot := "cell_types", curie := "CL:0000192", label := "smooth muscle cell" }, { slot := "locations", curie := "UBERON:0001981", label := "blood vessel" }, { slot := "biological_processes", curie := "GO:0061756", label := "leukocyte adhesion to vascular endothelial cell" }] },
  { name := "Peripheral small-fiber and autonomic glycosphingolipid storage", target := .phenotype s_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage, curie := s_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage.curie,
    grounding := .relatedTerm, annotations := [{ slot := "cell_types", curie := "CL:0000101", label := "sensory neuron" }, { slot := "cell_types", curie := "CL:0000107", label := "autonomic neuron" }, { slot := "locations", curie := "UBERON:0000010", label := "peripheral nervous system" }, { slot := "biological_processes", curie := "GO:0160269", label := "sweat secretion", modifier := "DECREASED" }] },
  { name := "Ocular glycosphingolipid deposition", target := .phenotype s_ocularGlycosphingolipidDeposition, curie := s_ocularGlycosphingolipidDeposition.curie,
    grounding := .noTerm, annotations := [{ slot := "cell_types", curie := "CL:0000076", label := "squamous epithelial cell" }, { slot := "locations", curie := "UBERON:0001772", label := "corneal epithelium" }, { slot := "locations", curie := "UBERON:0000965", label := "lens of camera-type eye" }] },
  { name := "Cutaneous vascular glycosphingolipid storage", target := .phenotype s_cutaneousVascularGlycosphingolipidStorage, curie := s_cutaneousVascularGlycosphingolipidStorage.curie,
    grounding := .noTerm, annotations := [{ slot := "cell_types", curie := "CL:0000115", label := "endothelial cell" }, { slot := "locations", curie := "UBERON:0002097", label := "skin of body" }] },
  { name := "Endoplasmic reticulum stress and unfolded protein response", target := .phenotype s_endoplasmicReticulumStressAndUnfoldedProteinResponse, curie := s_endoplasmicReticulumStressAndUnfoldedProteinResponse.curie,
    grounding := .severalTerms, annotations := [{ slot := "biological_processes", curie := "GO:0006986", label := "response to unfolded protein" }, { slot := "biological_processes", curie := "GO:0007249", label := "canonical NF-kappaB signal transduction" }] },
  { name := "Mitochondrial dysfunction and oxidative stress", target := .phenotype s_mitochondrialDysfunctionAndOxidativeStress, curie := s_mitochondrialDysfunctionAndOxidativeStress.curie,
    grounding := .severalTerms, annotations := [{ slot := "biological_processes", curie := "GO:0072593", label := "reactive oxygen species metabolic process" }, { slot := "biological_processes", curie := "GO:0051881", label := "regulation of mitochondrial membrane potential" }] },
  { name := "Autophagy impairment", target := .process s_autophagyImpairment, curie := s_autophagyImpairment.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000653", label := "podocyte" }, { slot := "biological_processes", curie := "GO:0006914", label := "autophagy", modifier := "DECREASED" }, { slot := "genes", curie := "hgnc:11138", label := "SNCA" }] },
  { name := "Innate immune activation and inflammation", target := .phenotype s_innateImmuneActivationAndInflammation, curie := s_innateImmuneActivationAndInflammation.curie,
    grounding := .severalTerms, annotations := [{ slot := "biological_processes", curie := "GO:0006956", label := "complement activation" }, { slot := "biological_processes", curie := "GO:0006954", label := "inflammatory response" }] },
  { name := "Fibrosis and extracellular matrix remodeling", target := .phenotype s_fibrosisAndExtracellularMatrixRemodeling, curie := s_fibrosisAndExtracellularMatrixRemodeling.curie,
    grounding := .severalTerms, annotations := [{ slot := "biological_processes", curie := "GO:0030198", label := "extracellular matrix organization" }, { slot := "biological_processes", curie := "GO:0007179", label := "transforming growth factor beta receptor signaling pathway" }, { slot := "genes", curie := "hgnc:11766", label := "TGFB1" }] }
]

def links : List UnsignedLink := [
  { id := "alphaGalactosidaseADeficiency__lysosomalGb3AndLysoGb3Accumulation", agent := s_alphaGalactosidaseADeficiency, target := .phenotype s_lysosomalGb3AndLysoGb3Accumulation, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 36334424, polarity := .supports, snippet := "Fabry disease (FD) is a rare lysosomal storage disorder, characterized by a reduction in α-galactosidase A enzyme activity and the progressive accumulation of globotriaosylceramide (GL3) and its metabolites in the cells of various organs." }] },
  { id := "alphaGalactosidaseADeficiency__endoplasmicReticulumStressAndUnfoldedProteinResponse", agent := s_alphaGalactosidaseADeficiency, target := .phenotype s_endoplasmicReticulumStressAndUnfoldedProteinResponse, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 39978321, polarity := .supports, snippet := "Missense variants in the coding sequence of the GLA gene would generate the misfolding of the altered protein alpha-galactosidase A. Emergence of misfolded proteins may generate stress of the endoplasmic reticulum, leading to induction of the unfolded protein response (UPR)" }] },
  { id := "lysosomalGb3AndLysoGb3Accumulation__lysoGb3", agent := s_lysosomalGb3AndLysoGb3Accumulation, target := .phenotype o_lysoGb3, targetKind := .other, linkType := "DIRECT",
    candidates := [
      { pmid := 20716442, polarity := .supports, snippet := "BACKGROUND: Fabry disease is characterized by accumulation of glycosphingolipids, such as globotriaosylceramide (Gb(3)), in many tissues and body fluids. A novel plasma biomarker, globotriaosylsphingosine (lyso-Gb(3)), is increased in patients with the disease." }] },
  { id := "lysosomalGb3AndLysoGb3Accumulation__elevatedCirculatingGlobotriaosylceramideConcentration", agent := s_lysosomalGb3AndLysoGb3Accumulation, target := .phenotype p_elevatedCirculatingGlobotriaosylceramideConcentration, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:324"] },
  { id := "lysosomalGb3AndLysoGb3Accumulation__tissueSpecificGlycosphingolipidStorage", agent := s_lysosomalGb3AndLysoGb3Accumulation, target := .phenotype s_tissueSpecificGlycosphingolipidStorage, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 36334424, polarity := .supports, snippet := "Accumulation of GL3 in the kidney, heart, vasculature, neurons, skin, gastrointestinal tract and auditory system correlates to cellular damage and irreversible organ damage" }] },
  { id := "lysosomalGb3AndLysoGb3Accumulation__innateImmuneActivationAndInflammation", agent := s_lysosomalGb3AndLysoGb3Accumulation, target := .phenotype s_innateImmuneActivationAndInflammation, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 39978321, polarity := .supports, snippet := "It has been demonstrated that intralysosomal accumulation of Gb3 and LysoGb3 triggers an inflammatory response." }] },
  { id := "tissueSpecificGlycosphingolipidStorage__renalGlycosphingolipidStorageAndPodocyteInjury", agent := s_tissueSpecificGlycosphingolipidStorage, target := .phenotype s_renalGlycosphingolipidStorageAndPodocyteInjury, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 27129690, polarity := .supports, snippet := "Despite normal renal function and urinalysis, renal biopsy showed abnormal structure, with marked accumulation of GL-3 in podocytes, partial effacement of foot processes and irregularly reduced expression of nephrin in the slit diaphragm." }] },
  { id := "tissueSpecificGlycosphingolipidStorage__renalMicrovascularEndothelialGlycosphingolipidStorage", agent := s_tissueSpecificGlycosphingolipidStorage, target := .phenotype s_renalMicrovascularEndothelialGlycosphingolipidStorage, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 11439963, polarity := .supports, snippet := "In the double-blind study, 20 of the 29 patients in the recombinant alpha-galactosidase A group (69 percent) had no microvascular endothelial deposits of globotriaosylceramide after 20 weeks, as compared with none of the 29 patients in the placebo group" }] },
  { id := "tissueSpecificGlycosphingolipidStorage__cardiomyocyteGlycosphingolipidStorage", agent := s_tissueSpecificGlycosphingolipidStorage, target := .phenotype s_cardiomyocyteGlycosphingolipidStorage, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 33602475, polarity := .supports, snippet := "Fabry disease (FD) is a rare X-linked inherited lysosomal storage disorder caused by deficient α-galactosidase A activity that leads to an accumulation of globotriasylceramide (Gb3) in affected tissues, including the heart." }] },
  { id := "tissueSpecificGlycosphingolipidStorage__vascularEndothelialGlycosphingolipidStorageAndDysfunction", agent := s_tissueSpecificGlycosphingolipidStorage, target := .phenotype s_vascularEndothelialGlycosphingolipidStorageAndDysfunction, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 36334424, polarity := .supports, snippet := "Accumulation of GL3 in the kidney, heart, vasculature, neurons, skin, gastrointestinal tract and auditory system correlates to cellular damage and irreversible organ damage" }] },
  { id := "tissueSpecificGlycosphingolipidStorage__peripheralSmallFiberAndAutonomicGlycosphingolipidStorage", agent := s_tissueSpecificGlycosphingolipidStorage, target := .phenotype s_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 36334424, polarity := .supports, snippet := "Accumulation of GL3 in the kidney, heart, vasculature, neurons, skin, gastrointestinal tract and auditory system correlates to cellular damage and irreversible organ damage" }] },
  { id := "tissueSpecificGlycosphingolipidStorage__ocularGlycosphingolipidDeposition", agent := s_tissueSpecificGlycosphingolipidStorage, target := .phenotype s_ocularGlycosphingolipidDeposition, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 31939530, polarity := .supports, snippet := "Gb3 accumulates in lysosomes of different types of cells of the heart, kidneys, skin, eyes, central nervous system, and gastrointestinal system" }] },
  { id := "tissueSpecificGlycosphingolipidStorage__cutaneousVascularGlycosphingolipidStorage", agent := s_tissueSpecificGlycosphingolipidStorage, target := .phenotype s_cutaneousVascularGlycosphingolipidStorage, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 36334424, polarity := .supports, snippet := "Accumulation of GL3 in the kidney, heart, vasculature, neurons, skin, gastrointestinal tract and auditory system correlates to cellular damage and irreversible organ damage" }] },
  { id := "renalGlycosphingolipidStorageAndPodocyteInjury__autophagyImpairment", agent := s_renalGlycosphingolipidStorageAndPodocyteInjury, target := .process s_autophagyImpairment, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 39100494, polarity := .supports, snippet := "The complex pathogenesis of FD involves lysosomal dysfunction, altered autophagy, and mitochondrial abnormalities." }] },
  { id := "renalGlycosphingolipidStorageAndPodocyteInjury__mitochondrialDysfunctionAndOxidativeStress", agent := s_renalGlycosphingolipidStorageAndPodocyteInjury, target := .phenotype s_mitochondrialDysfunctionAndOxidativeStress, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 39100494, polarity := .supports, snippet := "Functional analysis of differentially expressed genes showed their involvement in various pathways related to oxidative stress, inflammation, fatty acid metabolism, collagen and extracellular matrix homeostasis, kidney injury, apoptosis, autophagy, and cellular stress response." }] },
  { id := "renalGlycosphingolipidStorageAndPodocyteInjury__proteinuria", agent := s_renalGlycosphingolipidStorageAndPodocyteInjury, target := .phenotype p_proteinuria, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 28613767, polarity := .supports, snippet := "Ocular involvement includes corneal and lenticular abnormalities, while progressive renal involvement leads to proteinuria and eventual end-stage renal disease." }] },
  { id := "renalGlycosphingolipidStorageAndPodocyteInjury__chronicKidneyDisease", agent := s_renalGlycosphingolipidStorageAndPodocyteInjury, target := .phenotype p_chronicKidneyDisease, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 36334424, polarity := .supports, snippet := "Damage leads to renal dysfunction and end-stage renal disease" }] },
  { id := "renalGlycosphingolipidStorageAndPodocyteInjury__nephroticSyndrome", agent := s_renalGlycosphingolipidStorageAndPodocyteInjury, target := .phenotype p_nephroticSyndrome, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:324"] },
  { id := "renalGlycosphingolipidStorageAndPodocyteInjury__renalGlobotriaosylceramideInclusions", agent := s_renalGlycosphingolipidStorageAndPodocyteInjury, target := .phenotype o_renalGlobotriaosylceramideInclusions, targetKind := .other, linkType := "DIRECT",
    candidates := [
      { pmid := 27129690, polarity := .supports, snippet := "Despite normal renal function and urinalysis, renal biopsy showed abnormal structure, with marked accumulation of GL-3 in podocytes, partial effacement of foot processes and irregularly reduced expression of nephrin in the slit diaphragm." }] },
  { id := "renalMicrovascularEndothelialGlycosphingolipidStorage__renalGlobotriaosylceramideInclusions", agent := s_renalMicrovascularEndothelialGlycosphingolipidStorage, target := .phenotype o_renalGlobotriaosylceramideInclusions, targetKind := .other, linkType := "DIRECT",
    candidates := [
      { pmid := 11439963, polarity := .supports, snippet := "After six months of open-label therapy, all patients in the former placebo group and 98 percent of patients in the former recombinant alpha-galactosidase A group who had biopsies had clearance of microvascular endothelial deposits of globotriaosylceramide." }] },
  { id := "cardiomyocyteGlycosphingolipidStorage__cardiomyocyteAutophagyImpairmentAndOxidativeStress", agent := s_cardiomyocyteGlycosphingolipidStorage, target := .phenotype s_cardiomyocyteAutophagyImpairmentAndOxidativeStress, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 30965672, polarity := .supports, snippet := "This caused impairment of autophagic flux and protein turnover, resulting in an increase of reactive oxygen species and apoptosis." }] },
  { id := "cardiomyocyteGlycosphingolipidStorage__atrialCardiomyocyteElectrophysiologicalRemodeling", agent := s_cardiomyocyteGlycosphingolipidStorage, target := .phenotype s_atrialCardiomyocyteElectrophysiologicalRemodeling, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 40557493, polarity := .supports, snippet := "GLA p.N215S iPSC-CMs were deficient in α-Gal A and exhibited globotriaosylceramide accumulation. Atrial GLA p.N215S iPSC-CMs demonstrated a more positive diastolic membrane potential, faster action potential upstroke velocity, greater incidence of delayed afterdepolarizations, greater contraction force, and alterations in calcium handling compared with wild-type iPSC-CMs." }] },
  { id := "cardiomyocyteGlycosphingolipidStorage__myocardialHypertrophicAndFibroticRemodeling", agent := s_cardiomyocyteGlycosphingolipidStorage, target := .phenotype s_myocardialHypertrophicAndFibroticRemodeling, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 33602475, polarity := .supports, snippet := "Recent advances in the understanding of FD pathophysiology suggest that in addition to Gb3 accumulation, other mechanisms contribute to the development of Fabry cardiomyopathy." }] },
  { id := "myocardialHypertrophicAndFibroticRemodeling__fibrosisAndExtracellularMatrixRemodeling", agent := s_myocardialHypertrophicAndFibroticRemodeling, target := .phenotype s_fibrosisAndExtracellularMatrixRemodeling, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 33602475, polarity := .supports, snippet := "Cardiovascular involvement usually manifests as left ventricular hypertrophy, myocardial fibrosis, heart failure, and arrhythmias, which limit quality of life and represent the most common causes of death" }] },
  { id := "myocardialHypertrophicAndFibroticRemodeling__congestiveHeartFailure", agent := s_myocardialHypertrophicAndFibroticRemodeling, target := .phenotype p_congestiveHeartFailure, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:324"] },
  { id := "cardiomyocyteAutophagyImpairmentAndOxidativeStress__leftVentricularHypertrophy", agent := s_cardiomyocyteAutophagyImpairmentAndOxidativeStress, target := .phenotype p_leftVentricularHypertrophy, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 30965672, polarity := .supports, snippet := "cardiomyocytes differentiated from these hESCs (GLA-null CMs) were characterized by the accumulation of Gb3 and significant increases of cell surface area, the landmarks of FD-associated cardiomyopathy." }] },
  { id := "atrialCardiomyocyteElectrophysiologicalRemodeling__earlyAtrialECGChanges", agent := s_atrialCardiomyocyteElectrophysiologicalRemodeling, target := .phenotype p_earlyAtrialECGChanges, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 40557493, polarity := .supports, snippet := "ECG analysis demonstrated P-wave duration and PQ interval shortening in FD adults before the onset of cardiomyopathy." }] },
  { id := "atrialCardiomyocyteElectrophysiologicalRemodeling__cardiacArrhythmia", agent := s_atrialCardiomyocyteElectrophysiologicalRemodeling, target := .phenotype p_cardiacArrhythmia, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 40557493, polarity := .supports, snippet := "Simulations with these changes in the in silico models resulted in similar P-wave morphology changes to those seen in early FD cardiomyopathy and increased atrial fibrillation vulnerability." }] },
  { id := "vascularEndothelialGlycosphingolipidStorageAndDysfunction__stroke", agent := s_vascularEndothelialGlycosphingolipidStorageAndDysfunction, target := .phenotype p_stroke, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 36334424, polarity := .supports, snippet := "Damage leads to renal dysfunction and end-stage renal disease; myocardial hypertrophy with heart failure and arrhythmias; ischemic stroke; neuropathic pain; skin lesions; intestinal ischemia and dysmotility; and hearing loss." }] },
  { id := "vascularEndothelialGlycosphingolipidStorageAndDysfunction__transientIschemicAttack", agent := s_vascularEndothelialGlycosphingolipidStorageAndDysfunction, target := .phenotype p_transientIschemicAttack, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 21290706, polarity := .supports, snippet := "Thus, 13.2% (15.1% males, 11.5% females) have suffered an ischaemic stroke or transient ischaemic attack, usually at an early age." }] },
  { id := "vascularEndothelialGlycosphingolipidStorageAndDysfunction__hearingImpairment", agent := s_vascularEndothelialGlycosphingolipidStorageAndDysfunction, target := .phenotype p_hearingImpairment, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 36334424, polarity := .supports, snippet := "Damage leads to renal dysfunction and end-stage renal disease; myocardial hypertrophy with heart failure and arrhythmias; ischemic stroke; neuropathic pain; skin lesions; intestinal ischemia and dysmotility; and hearing loss." }] },
  { id := "vascularEndothelialGlycosphingolipidStorageAndDysfunction__tinnitus", agent := s_vascularEndothelialGlycosphingolipidStorageAndDysfunction, target := .phenotype p_tinnitus, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:324"] },
  { id := "peripheralSmallFiberAndAutonomicGlycosphingolipidStorage__acroparesthesia", agent := s_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage, target := .phenotype p_acroparesthesia, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 31939530, polarity := .supports, snippet := "The onset of symptoms occurs during childhood, with acroparesthesia, heat intolerance, and gastrointestinal symptoms, such as nausea, vomiting, abdominal pain, and neuropathic pain" }] },
  { id := "peripheralSmallFiberAndAutonomicGlycosphingolipidStorage__neuropathicPain", agent := s_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage, target := .phenotype p_neuropathicPain, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 21290706, polarity := .supports, snippet := "FOS has confirmed a very high frequency of neuropathic pain (76% males, 64% females), beginning in childhood or adolescence." }] },
  { id := "peripheralSmallFiberAndAutonomicGlycosphingolipidStorage__hypohidrosis", agent := s_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage, target := .phenotype p_hypohidrosis, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:324"] },
  { id := "peripheralSmallFiberAndAutonomicGlycosphingolipidStorage__heatIntolerance", agent := s_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage, target := .phenotype p_heatIntolerance, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 31939530, polarity := .supports, snippet := "The onset of symptoms occurs during childhood, with acroparesthesia, heat intolerance, and gastrointestinal symptoms, such as nausea, vomiting, abdominal pain, and neuropathic pain" }] },
  { id := "peripheralSmallFiberAndAutonomicGlycosphingolipidStorage__abdominalPain", agent := s_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage, target := .phenotype p_abdominalPain, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 31939530, polarity := .supports, snippet := "The onset of symptoms occurs during childhood, with acroparesthesia, heat intolerance, and gastrointestinal symptoms, such as nausea, vomiting, abdominal pain, and neuropathic pain" }] },
  { id := "peripheralSmallFiberAndAutonomicGlycosphingolipidStorage__nauseaAndVomiting", agent := s_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage, target := .phenotype p_nauseaAndVomiting, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 31939530, polarity := .supports, snippet := "The onset of symptoms occurs during childhood, with acroparesthesia, heat intolerance, and gastrointestinal symptoms, such as nausea, vomiting, abdominal pain, and neuropathic pain" }] },
  { id := "ocularGlycosphingolipidDeposition__corneaVerticillata", agent := s_ocularGlycosphingolipidDeposition, target := .phenotype p_corneaVerticillata, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 31939530, polarity := .supports, snippet := "Subsequently, symptoms related to progressive impairment appear, such as angiokeratomas, cornea verticillata, left ventricular hypertrophy, myocardial fibrosis, proteinuria, and renal insufficiency" }] },
  { id := "ocularGlycosphingolipidDeposition__cornealOpacity", agent := s_ocularGlycosphingolipidDeposition, target := .phenotype p_cornealOpacity, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:324"] },
  { id := "ocularGlycosphingolipidDeposition__cataract", agent := s_ocularGlycosphingolipidDeposition, target := .phenotype p_cataract, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:324"] },
  { id := "ocularGlycosphingolipidDeposition__conjunctivalTelangiectasia", agent := s_ocularGlycosphingolipidDeposition, target := .phenotype p_conjunctivalTelangiectasia, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:324"] },
  { id := "cutaneousVascularGlycosphingolipidStorage__angiokeratomas", agent := s_cutaneousVascularGlycosphingolipidStorage, target := .phenotype p_angiokeratomas, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 28613767, polarity := .supports, snippet := "Common presenting features include severe episodic pain in the extremities consistent with acroparesthesia, microvascular skin lesions, eg, angiokeratomas, and abnormalities of sweating that may manifest as anhidrosis, hypohidrosis, or hyperhidrosis." }] },
  { id := "endoplasmicReticulumStressAndUnfoldedProteinResponse__innateImmuneActivationAndInflammation", agent := s_endoplasmicReticulumStressAndUnfoldedProteinResponse, target := .phenotype s_innateImmuneActivationAndInflammation, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 39978321, polarity := .supports, snippet := "The UPR causes the release of pro-inflammatory cytokines and contributes to inflammatory status." }] },
  { id := "autophagyImpairment__proteinuria", agent := s_autophagyImpairment, target := .phenotype p_proteinuria, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 39100494, polarity := .supports, snippet := "Functional analysis of differentially expressed genes showed their involvement in various pathways related to oxidative stress, inflammation, fatty acid metabolism, collagen and extracellular matrix homeostasis, kidney injury, apoptosis, autophagy, and cellular stress response." }] },
  { id := "autophagyImpairment__chronicKidneyDisease", agent := s_autophagyImpairment, target := .phenotype p_chronicKidneyDisease, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 37014703, polarity := .supports, snippet := "Current therapies for Fabry disease are based on reversing intracellular accumulation of globotriaosylceramide (Gb3) by enzyme replacement therapy (ERT) or chaperone-mediated stabilization of the defective enzyme, thereby alleviating lysosomal dysfunction. However, their effect in the reversal of end-organ damage, like kidney injury and chronic kidney disease, remains unclear." }] },
  { id := "innateImmuneActivationAndInflammation__renalGlycosphingolipidStorageAndPodocyteInjury", agent := s_innateImmuneActivationAndInflammation, target := .phenotype s_renalGlycosphingolipidStorageAndPodocyteInjury, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 39100494, polarity := .supports, snippet := "Functional analysis of differentially expressed genes showed their involvement in various pathways related to oxidative stress, inflammation, fatty acid metabolism, collagen and extracellular matrix homeostasis, kidney injury, apoptosis, autophagy, and cellular stress response." }] },
  { id := "innateImmuneActivationAndInflammation__vascularEndothelialGlycosphingolipidStorageAndDysfunction", agent := s_innateImmuneActivationAndInflammation, target := .phenotype s_vascularEndothelialGlycosphingolipidStorageAndDysfunction, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 39408658, polarity := .supports, snippet := "are the accumulation of sphingolipids and subsequent inflammatory events, mainly at the endothelial level. The outcomes include different nervous system manifestations as well as multiple organ damage." }] },
  { id := "innateImmuneActivationAndInflammation__fibrosisAndExtracellularMatrixRemodeling", agent := s_innateImmuneActivationAndInflammation, target := .phenotype s_fibrosisAndExtracellularMatrixRemodeling, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 39978321, polarity := .supports, snippet := "These processes determine the activation of inflammation processes associated with chronic inflammation and tissue fibrosis." }] },
  { id := "fibrosisAndExtracellularMatrixRemodeling__chronicKidneyDisease", agent := s_fibrosisAndExtracellularMatrixRemodeling, target := .phenotype p_chronicKidneyDisease, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 36334424, polarity := .supports, snippet := "Accumulation of GL3 in the kidney, heart, vasculature, neurons, skin, gastrointestinal tract and auditory system correlates to cellular damage and irreversible organ damage, as a result of sclerosis, fibrosis, apoptosis, inflammation, and endothelial dysfunction. Damage leads to renal dysfunction and end-stage renal disease" }] },
  { id := "fibrosisAndExtracellularMatrixRemodeling__leftVentricularHypertrophy", agent := s_fibrosisAndExtracellularMatrixRemodeling, target := .phenotype p_leftVentricularHypertrophy, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 33602475, polarity := .supports, snippet := "Cardiovascular involvement usually manifests as left ventricular hypertrophy, myocardial fibrosis, heart failure, and arrhythmias, which limit quality of life and represent the most common causes of death" }] },
  { id := "fibrosisAndExtracellularMatrixRemodeling__cardiacArrhythmia", agent := s_fibrosisAndExtracellularMatrixRemodeling, target := .phenotype p_cardiacArrhythmia, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 33602475, polarity := .supports, snippet := "Cardiovascular involvement usually manifests as left ventricular hypertrophy, myocardial fibrosis, heart failure, and arrhythmias" }] }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0010526", "Fabry disease"⟩
  source := "DisMech Fabry_Disease.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_acroparesthesia, p_neuropathicPain, p_hypohidrosis, p_heatIntolerance, p_abdominalPain, p_nauseaAndVomiting, p_angiokeratomas, p_proteinuria, p_chronicKidneyDisease, p_leftVentricularHypertrophy, p_cardiacArrhythmia, p_earlyAtrialECGChanges, p_stroke, p_transientIschemicAttack, p_hearingImpairment, p_tinnitus, p_corneaVerticillata, p_cornealOpacity, p_cataract, p_elevatedCirculatingGlobotriaosylceramideConcentration, p_reducedAlphaGalactosidaseAEnzymaticActivity, p_nephroticSyndrome, p_congestiveHeartFailure, p_conjunctivalTelangiectasia]
  genes := [g_gla]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.stepsWith .relatedTerm,
    skeleton.sharedIds, skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==
  (18, 1, 7, 7, 1, 2, 0, 24, 0, 1)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (52, 21, 28, 3, 0, 44, 8)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.FabryDisease
