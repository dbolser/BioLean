import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `Achondroplasia.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.Achondroplasia
open BioLean.Disease

/-! ## Steps -/

def s_fgfr3PGly380ArgGainOfFunctionWithImpairedReceptorDownRegulation : Entity .phenotype := ⟨"BIOLEAN:achondroplasia.fgfr3_p_gly380arg_gain_of_function_with_impaired_receptor_down_regulation", "FGFR3 p.Gly380Arg gain-of-function with impaired receptor down-regulation"⟩
def s_prolongedFGFR3SignalingInGrowthPlateChondrocytes : Entity .phenotype := ⟨"BIOLEAN:achondroplasia.prolonged_fgfr3_signaling_in_growth_plate_chondrocytes", "Prolonged FGFR3 signaling in growth-plate chondrocytes"⟩
def s_primaryCiliumShorteningAndDisruptedCiliarySignaling : Entity .phenotype := ⟨"BIOLEAN:achondroplasia.primary_cilium_shortening_and_disrupted_ciliary_signaling", "Primary cilium shortening and disrupted ciliary signaling"⟩
def s_growthPlateChondrocyteDysregulation : Entity .phenotype := ⟨"BIOLEAN:achondroplasia.growth_plate_chondrocyte_dysregulation", "Growth-plate chondrocyte dysregulation"⟩
def s_impairedEndochondralOssificationAndChondrodysplasia : Entity .phenotype := ⟨"BIOLEAN:achondroplasia.impaired_endochondral_ossification_and_chondrodysplasia", "Impaired endochondral ossification and chondrodysplasia"⟩
def s_reducedLongitudinalGrowthOfEndochondralBones : Entity .phenotype := ⟨"BIOLEAN:achondroplasia.reduced_longitudinal_growth_of_endochondral_bones", "Reduced longitudinal growth of endochondral bones"⟩
def s_cranialBaseAndVertebralSynchondrosisDysplasia : Entity .phenotype := ⟨"BIOLEAN:achondroplasia.cranial_base_and_vertebral_synchondrosis_dysplasia", "Cranial-base and vertebral synchondrosis dysplasia"⟩
def s_jugularForamenVenousOutflowImpairment : Entity .phenotype := ⟨"BIOLEAN:achondroplasia.jugular_foramen_venous_outflow_impairment", "Jugular-foramen venous outflow impairment"⟩
def s_craniofacialAndUpperAirwayRestriction : Entity .phenotype := ⟨"BIOLEAN:achondroplasia.craniofacial_and_upper_airway_restriction", "Craniofacial and upper-airway restriction"⟩
def s_congenitalSpinalCanalConstraintWithSuperimposedDegeneration : Entity .phenotype := ⟨"BIOLEAN:achondroplasia.congenital_spinal_canal_constraint_with_superimposed_degeneration", "Congenital spinal-canal constraint with superimposed degeneration"⟩
def s_cnpNPR2CounterRegulationOfFGFR3MAPKSignaling : Entity .phenotype := ⟨"BIOLEAN:achondroplasia.cnp_npr2_counter_regulation_of_fgfr3_mapk_signaling", "CNP-NPR2 counter-regulation of FGFR3-MAPK signaling"⟩

/-! ## Symptoms and other link targets -/

def p_disproportionateShortStature : Entity .phenotype := ⟨"HP:0008873", "Disproportionate short-limb short stature"⟩
def p_rhizomelia : Entity .phenotype := ⟨"HP:0008905", "Rhizomelia"⟩
def p_macrocephaly : Entity .phenotype := ⟨"HP:0000256", "Macrocephaly"⟩
def p_parietalBossing : Entity .phenotype := ⟨"HP:0000242", "Parietal bossing"⟩
def p_wideAnteriorFontanel : Entity .phenotype := ⟨"HP:0000260", "Wide anterior fontanel"⟩
def p_prominentForehead : Entity .phenotype := ⟨"HP:0011220", "Prominent forehead"⟩
def p_midfaceRetrusion : Entity .phenotype := ⟨"HP:0011800", "Midface retrusion"⟩
def p_antevertedNares : Entity .phenotype := ⟨"HP:0000463", "Anteverted nares"⟩
def p_tridentHand : Entity .phenotype := ⟨"HP:0004060", "Trident hand"⟩
def p_bowingOfTheLegs : Entity .phenotype := ⟨"HP:0002979", "Bowing of the legs"⟩
def p_thoracolumbarKyphosis : Entity .phenotype := ⟨"HP:0005619", "Thoracolumbar kyphosis"⟩
def p_scoliosis : Entity .phenotype := ⟨"HP:0002650", "Scoliosis"⟩
def p_foramenMagnumStenosis : Entity .phenotype := ⟨"HP:0002677", "Small foramen magnum"⟩
def p_spinalCanalStenosis : Entity .phenotype := ⟨"HP:0003416", "Spinal canal stenosis"⟩
def p_cervicalSpinalCanalStenosis : Entity .phenotype := ⟨"HP:0008445", "Cervical spinal canal stenosis"⟩
def p_obstructiveSleepApnea : Entity .phenotype := ⟨"HP:0002870", "Obstructive sleep apnea"⟩
def p_centralSleepApnea : Entity .phenotype := ⟨"HP:0010536", "Central sleep apnea"⟩
def p_functionalAbnormalityOfTheMiddleEar : Entity .phenotype := ⟨"HP:0011452", "Functional abnormality of the middle ear"⟩
def p_otitisMediaWithEffusion : Entity .phenotype := ⟨"HP:0031353", "Otitis media with effusion"⟩
def p_conductiveHearingImpairment : Entity .phenotype := ⟨"HP:0000405", "Conductive hearing impairment"⟩
def p_obesity : Entity .phenotype := ⟨"HP:0001513", "Obesity"⟩
def p_hydrocephalus : Entity .phenotype := ⟨"HP:0000238", "Hydrocephalus"⟩
def p_delayedGrossMotorDevelopment : Entity .phenotype := ⟨"HP:0002194", "Delayed gross motor development"⟩
def p_delayedSpeechAndLanguageDevelopment : Entity .phenotype := ⟨"HP:0000750", "Delayed speech and language development"⟩
def p_elbowContracture : Entity .phenotype := ⟨"HP:0034391", "Elbow contracture"⟩
def p_radialHeadDislocation : Entity .phenotype := ⟨"HP:0003083", "Dislocated radial head"⟩
def p_lumbarHyperlordosis : Entity .phenotype := ⟨"HP:0002938", "Lumbar hyperlordosis"⟩
def p_brachydactyly : Entity .phenotype := ⟨"HP:0001156", "Brachydactyly"⟩
def p_shortMiddlePhalanxOfFinger : Entity .phenotype := ⟨"HP:0005819", "Short middle phalanx of finger"⟩
def p_shortProximalPhalanxOfFinger : Entity .phenotype := ⟨"HP:0010241", "Short proximal phalanx of finger"⟩
def p_limitedElbowExtension : Entity .phenotype := ⟨"HP:0001377", "Limited elbow extension"⟩
def p_floppyInfant : Entity .phenotype := ⟨"HP:0008947", "Floppy infant"⟩
def p_depressedNasalBridge : Entity .phenotype := ⟨"HP:0005280", "Depressed nasal bridge"⟩
def p_frontalBossing : Entity .phenotype := ⟨"HP:0002007", "Frontal bossing"⟩
def p_restrictiveVentilatoryDefect : Entity .phenotype := ⟨"HP:0002091", "Restrictive ventilatory defect"⟩
def p_thoracicHypoplasia : Entity .phenotype := ⟨"HP:0005257", "Thoracic hypoplasia"⟩
def p_acanthosisNigricans : Entity .phenotype := ⟨"HP:0000956", "Acanthosis nigricans"⟩
def p_kneeJointHypermobility : Entity .phenotype := ⟨"HP:0045086", "Knee joint hypermobility"⟩
def p_hipJointHypermobility : Entity .phenotype := ⟨"HP:0045087", "Hip joint hypermobility"⟩
def p_limbUndergrowth : Entity .phenotype := ⟨"HP:0009826", "Limb undergrowth"⟩
def p_cervicalMyelopathy : Entity .phenotype := ⟨"HP:0002318", "Cervical myelopathy"⟩
def p_caudalInterpedicularNarrowing : Entity .phenotype := ⟨"HP:0008457", "Caudal interpedicular narrowing"⟩
def p_limbPain : Entity .phenotype := ⟨"HP:0009763", "Limb pain"⟩

/-! ## Genes -/

def g_fgfr3 : Entity .gene := ⟨"HGNC:3690", "FGFR3"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "FGFR3 p.Gly380Arg gain-of-function with impaired receptor down-regulation", target := .phenotype s_fgfr3PGly380ArgGainOfFunctionWithImpairedReceptorDownRegulation, curie := s_fgfr3PGly380ArgGainOfFunctionWithImpairedReceptorDownRegulation.curie,
    grounding := .severalTerms, annotations := [{ slot := "gene", curie := "hgnc:3690", label := "FGFR3" }, { slot := "molecular_functions", curie := "GO:0004714", label := "transmembrane receptor protein tyrosine kinase activity", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0008543", label := "fibroblast growth factor receptor signaling pathway", modifier := "INCREASED" }] },
  { name := "Prolonged FGFR3 signaling in growth-plate chondrocytes", target := .phenotype s_prolongedFGFR3SignalingInGrowthPlateChondrocytes, curie := s_prolongedFGFR3SignalingInGrowthPlateChondrocytes.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:1000217", label := "growth plate cartilage chondrocyte" }, { slot := "biological_processes", curie := "GO:0000165", label := "MAPK cascade", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0070371", label := "ERK1 and ERK2 cascade", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0097696", label := "cell surface receptor signaling pathway via STAT", modifier := "INCREASED" }] },
  { name := "Primary cilium shortening and disrupted ciliary signaling", target := .phenotype s_primaryCiliumShorteningAndDisruptedCiliarySignaling, curie := s_primaryCiliumShorteningAndDisruptedCiliarySignaling.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:1000217", label := "growth plate cartilage chondrocyte" }, { slot := "biological_processes", curie := "GO:0060271", label := "cilium assembly", modifier := "DYSREGULATED" }, { slot := "biological_processes", curie := "GO:0042073", label := "intraciliary transport", modifier := "DYSREGULATED" }, { slot := "biological_processes", curie := "GO:0007224", label := "smoothened signaling pathway", modifier := "DYSREGULATED" }] },
  { name := "Growth-plate chondrocyte dysregulation", target := .phenotype s_growthPlateChondrocyteDysregulation, curie := s_growthPlateChondrocyteDysregulation.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:1000217", label := "growth plate cartilage chondrocyte" }, { slot := "cell_types", curie := "CL:0020022", label := "prehypertrophic chondrocyte" }, { slot := "biological_processes", curie := "GO:0000165", label := "MAPK cascade", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0002062", label := "chondrocyte differentiation", modifier := "DYSREGULATED" }, { slot := "biological_processes", curie := "GO:0008283", label := "cell population proliferation", modifier := "DECREASED" }] },
  { name := "Impaired endochondral ossification and chondrodysplasia", target := .phenotype s_impairedEndochondralOssificationAndChondrodysplasia, curie := s_impairedEndochondralOssificationAndChondrodysplasia.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000743", label := "hypertrophic chondrocyte" }, { slot := "cell_types", curie := "CL:0000744", label := "columnar chondrocyte" }, { slot := "biological_processes", curie := "GO:0001958", label := "endochondral ossification", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0003417", label := "growth plate cartilage development", modifier := "DYSREGULATED" }] },
  { name := "Reduced longitudinal growth of endochondral bones", target := .phenotype s_reducedLongitudinalGrowthOfEndochondralBones, curie := s_reducedLongitudinalGrowthOfEndochondralBones.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Cranial-base and vertebral synchondrosis dysplasia", target := .phenotype s_cranialBaseAndVertebralSynchondrosisDysplasia, curie := s_cranialBaseAndVertebralSynchondrosisDysplasia.curie,
    grounding := .noTerm, annotations := [{ slot := "cell_types", curie := "CL:1000217", label := "growth plate cartilage chondrocyte" }] },
  { name := "Jugular-foramen venous outflow impairment", target := .phenotype s_jugularForamenVenousOutflowImpairment, curie := s_jugularForamenVenousOutflowImpairment.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Craniofacial and upper-airway restriction", target := .phenotype s_craniofacialAndUpperAirwayRestriction, curie := s_craniofacialAndUpperAirwayRestriction.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Congenital spinal-canal constraint with superimposed degeneration", target := .phenotype s_congenitalSpinalCanalConstraintWithSuperimposedDegeneration, curie := s_congenitalSpinalCanalConstraintWithSuperimposedDegeneration.curie,
    grounding := .noTerm, annotations := [] },
  { name := "CNP-NPR2 counter-regulation of FGFR3-MAPK signaling", target := .phenotype s_cnpNPR2CounterRegulationOfFGFR3MAPKSignaling, curie := s_cnpNPR2CounterRegulationOfFGFR3MAPKSignaling.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:1000217", label := "growth plate cartilage chondrocyte" }, { slot := "biological_processes", curie := "GO:0007168", label := "receptor guanylyl cyclase signaling pathway" }, { slot := "biological_processes", curie := "GO:0000165", label := "MAPK cascade", modifier := "DECREASED" }] }
]

def links : List UnsignedLink := [
  { id := "fgfr3PGly380ArgGainOfFunctionWithImpairedReceptorDownRegulation__prolongedFGFR3SignalingInGrowthPlateChondrocytes", agent := s_fgfr3PGly380ArgGainOfFunctionWithImpairedReceptorDownRegulation, target := .phenotype s_prolongedFGFR3SignalingInGrowthPlateChondrocytes, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 10611230, polarity := .supports, snippet := "transgenic mice expressing the human G380R mutant receptor under the mouse receptor transcriptional control demonstrated a markedly expanded area of FGFR3 immunoreactivity within their epiphyseal growth plates, compatible with an in vivo defect in receptor down-regulation." }] },
  { id := "prolongedFGFR3SignalingInGrowthPlateChondrocytes__growthPlateChondrocyteDysregulation", agent := s_prolongedFGFR3SignalingInGrowthPlateChondrocytes, target := .phenotype s_growthPlateChondrocyteDysregulation, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 14871928, polarity := .supports, snippet := "These observations suggest a model in which Fgfr3 signaling inhibits bone growth by inhibiting chondrocyte differentiation through the MAPK pathway and by inhibiting chondrocyte proliferation through Stat1." }] },
  { id := "prolongedFGFR3SignalingInGrowthPlateChondrocytes__primaryCiliumShorteningAndDisruptedCiliarySignaling", agent := s_prolongedFGFR3SignalingInGrowthPlateChondrocytes, target := .phenotype s_primaryCiliumShorteningAndDisruptedCiliarySignaling, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 29040558, polarity := .supports, snippet := "We demonstrated that inhibiting FGFR3 with FGFR inhibitor, PD173074, rescued both PC length and IFT20 trafficking." }] },
  { id := "primaryCiliumShorteningAndDisruptedCiliarySignaling__growthPlateChondrocyteDysregulation", agent := s_primaryCiliumShorteningAndDisruptedCiliarySignaling, target := .phenotype s_growthPlateChondrocyteDysregulation, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 35078974, polarity := .supports, snippet := "In vivo, we confirmed that daily subcutaneous injections of (-)-epicatechin to Fgfr3Y367C/+ mice increased bone elongation and rescued the primary cilium defects observed in chondrocytes." }] },
  { id := "growthPlateChondrocyteDysregulation__impairedEndochondralOssificationAndChondrodysplasia", agent := s_growthPlateChondrocyteDysregulation, target := .phenotype s_impairedEndochondralOssificationAndChondrodysplasia, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 14871928, polarity := .supports, snippet := "These observations indicate that the MAPK pathway inhibits hypertrophic differentiation of chondrocytes and negatively regulates bone growth without inhibiting chondrocyte proliferation." },
      { pmid := 14751560, polarity := .supports, snippet := "Immunohistochemical analysis of fetal growth plates showed a phenotype-related reduction of the collagen type X-positive hypertrophic zone." }] },
  { id := "impairedEndochondralOssificationAndChondrodysplasia__reducedLongitudinalGrowthOfEndochondralBones", agent := s_impairedEndochondralOssificationAndChondrodysplasia, target := .phenotype s_reducedLongitudinalGrowthOfEndochondralBones, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 14871928, polarity := .supports, snippet := "These observations indicate that the MAPK pathway inhibits hypertrophic differentiation of chondrocytes and negatively regulates bone growth without inhibiting chondrocyte proliferation." }] },
  { id := "impairedEndochondralOssificationAndChondrodysplasia__cranialBaseAndVertebralSynchondrosisDysplasia", agent := s_impairedEndochondralOssificationAndChondrodysplasia, target := .phenotype s_cranialBaseAndVertebralSynchondrosisDysplasia, targetKind := .step, linkType := "UNKNOWN",
    candidates := [
      { pmid := 18923003, polarity := .supports, snippet := "We observed premature synchondrosis closure in the spine and cranial base in human cases of homozygous achondroplasia and thanatophoric dysplasia" },
      { pmid := 18923003, polarity := .supports, snippet := "Chondrocyte-specific activation of Fgfr3 in mice induced premature synchondrosis closure and enhanced osteoblast differentiation around synchondroses." }] },
  { id := "impairedEndochondralOssificationAndChondrodysplasia__congenitalSpinalCanalConstraintWithSuperimposedDegeneration", agent := s_impairedEndochondralOssificationAndChondrodysplasia, target := .phenotype s_congenitalSpinalCanalConstraintWithSuperimposedDegeneration, targetKind := .step, linkType := "UNKNOWN",
    candidates := [
      { pmid := 32864841, polarity := .supports, snippet := "Cervical and lumbar stenosis were diagnosed in children and adults while, genu varum, elbow contractures, and radial head dislocations were identified during childhood." }] },
  { id := "impairedEndochondralOssificationAndChondrodysplasia__elbowContracture", agent := s_impairedEndochondralOssificationAndChondrodysplasia, target := .phenotype p_elbowContracture, targetKind := .symptom, linkType := "UNKNOWN",
    candidates := [
      { pmid := 32864841, polarity := .supports, snippet := "Cervical and lumbar stenosis were diagnosed in children and adults while, genu varum, elbow contractures, and radial head dislocations were identified during childhood." }] },
  { id := "impairedEndochondralOssificationAndChondrodysplasia__radialHeadDislocation", agent := s_impairedEndochondralOssificationAndChondrodysplasia, target := .phenotype p_radialHeadDislocation, targetKind := .symptom, linkType := "UNKNOWN",
    candidates := [
      { pmid := 32864841, polarity := .supports, snippet := "Cervical and lumbar stenosis were diagnosed in children and adults while, genu varum, elbow contractures, and radial head dislocations were identified during childhood." }] },
  { id := "impairedEndochondralOssificationAndChondrodysplasia__limitedElbowExtension", agent := s_impairedEndochondralOssificationAndChondrodysplasia, target := .phenotype p_limitedElbowExtension, targetKind := .symptom, linkType := "UNKNOWN",
    otherRefs := ["url:https://www.ncbi.nlm.nih.gov/books/NBK1152/"] },
  { id := "impairedEndochondralOssificationAndChondrodysplasia__thoracicHypoplasia", agent := s_impairedEndochondralOssificationAndChondrodysplasia, target := .phenotype p_thoracicHypoplasia, targetKind := .symptom, linkType := "UNKNOWN",
    otherRefs := ["ORPHA:15"] },
  { id := "impairedEndochondralOssificationAndChondrodysplasia__restrictiveVentilatoryDefect", agent := s_impairedEndochondralOssificationAndChondrodysplasia, target := .phenotype p_restrictiveVentilatoryDefect, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    otherRefs := ["url:https://www.ncbi.nlm.nih.gov/books/NBK1152/"] },
  { id := "impairedEndochondralOssificationAndChondrodysplasia__bowingOfTheLegs", agent := s_impairedEndochondralOssificationAndChondrodysplasia, target := .phenotype p_bowingOfTheLegs, targetKind := .symptom, linkType := "UNKNOWN",
    candidates := [
      { pmid := 32864841, polarity := .supports, snippet := "Cervical and lumbar stenosis were diagnosed in children and adults while, genu varum, elbow contractures, and radial head dislocations were identified during childhood." }] },
  { id := "reducedLongitudinalGrowthOfEndochondralBones__disproportionateShortStature", agent := s_reducedLongitudinalGrowthOfEndochondralBones, target := .phenotype p_disproportionateShortStature, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 32803853, polarity := .supports, snippet := "Achondroplasia is a genetic disorder that results in disproportionate short stature." }] },
  { id := "reducedLongitudinalGrowthOfEndochondralBones__rhizomelia", agent := s_reducedLongitudinalGrowthOfEndochondralBones, target := .phenotype p_rhizomelia, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 29972438, polarity := .supports, snippet := "The most prevalent radiographic findings were rhizomelic shortening of the long bones and narrowing of the interpediculate distance of the caudal spine." }] },
  { id := "reducedLongitudinalGrowthOfEndochondralBones__limbUndergrowth", agent := s_reducedLongitudinalGrowthOfEndochondralBones, target := .phenotype p_limbUndergrowth, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:15"] },
  { id := "reducedLongitudinalGrowthOfEndochondralBones__brachydactyly", agent := s_reducedLongitudinalGrowthOfEndochondralBones, target := .phenotype p_brachydactyly, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    otherRefs := ["url:https://www.ncbi.nlm.nih.gov/books/NBK1152/"] },
  { id := "reducedLongitudinalGrowthOfEndochondralBones__tridentHand", agent := s_reducedLongitudinalGrowthOfEndochondralBones, target := .phenotype p_tridentHand, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    otherRefs := ["url:https://www.ncbi.nlm.nih.gov/books/NBK1152/"] },
  { id := "reducedLongitudinalGrowthOfEndochondralBones__shortMiddlePhalanxOfFinger", agent := s_reducedLongitudinalGrowthOfEndochondralBones, target := .phenotype p_shortMiddlePhalanxOfFinger, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:15"] },
  { id := "reducedLongitudinalGrowthOfEndochondralBones__shortProximalPhalanxOfFinger", agent := s_reducedLongitudinalGrowthOfEndochondralBones, target := .phenotype p_shortProximalPhalanxOfFinger, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:15"] },
  { id := "reducedLongitudinalGrowthOfEndochondralBones__delayedGrossMotorDevelopment", agent := s_reducedLongitudinalGrowthOfEndochondralBones, target := .phenotype p_delayedGrossMotorDevelopment, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    otherRefs := ["url:https://www.ncbi.nlm.nih.gov/books/NBK1152/", "url:https://www.ncbi.nlm.nih.gov/books/NBK1152/"] },
  { id := "cranialBaseAndVertebralSynchondrosisDysplasia__foramenMagnumStenosis", agent := s_cranialBaseAndVertebralSynchondrosisDysplasia, target := .phenotype p_foramenMagnumStenosis, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 32883660, polarity := .supports, snippet := "Of 36 infants (M:F, 18:18), 2 (5.6%) did not have FMS (AFMS0); 13 (36.1%) had FMS with preservation of the cerebrospinal fluid (CSF) spaces (AFMS1); 3 (8.3%) had FMS with loss of the CSF space but no spinal cord distortion (AFMS2); 13 (36.1%) had FMS with flattening of the cervical cord without signal change (AFMS3); and 5 (13.9%) had FMS resulting in cervical cord signal change (AFMS4)." }] },
  { id := "cranialBaseAndVertebralSynchondrosisDysplasia__jugularForamenVenousOutflowImpairment", agent := s_cranialBaseAndVertebralSynchondrosisDysplasia, target := .phenotype s_jugularForamenVenousOutflowImpairment, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 33579320, polarity := .supports, snippet := "the size of the cranial base, which is formed by endochondral ossification, is smaller, and the jugular foramen is also smaller. This condition causes a partial obstruction of venous flow, which increases intracranial venous pressure and causes problems with the venous resorption of cerebrospinal fluid (CSF)" }] },
  { id := "cranialBaseAndVertebralSynchondrosisDysplasia__craniofacialAndUpperAirwayRestriction", agent := s_cranialBaseAndVertebralSynchondrosisDysplasia, target := .phenotype s_craniofacialAndUpperAirwayRestriction, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 37072824, polarity := .supports, snippet := "Gradual premature fusion of skull base synchondro- ses contributes to anteroposterior facial growth restric - tion and subsequent maxillary and midfacial retrusion" },
      { pmid := 37072824, polarity := .supports, snippet := "3D morphometric analyses showed more severe craniofacial phenotypes associated with increasing patient age, predominantly regarding the midface-with increased maxillary retrusion in older patients-and the skull base-with closure of the spheno-occipital angle." }] },
  { id := "cranialBaseAndVertebralSynchondrosisDysplasia__depressedNasalBridge", agent := s_cranialBaseAndVertebralSynchondrosisDysplasia, target := .phenotype p_depressedNasalBridge, targetKind := .symptom, linkType := "UNKNOWN",
    candidates := [
      { pmid := 37072824, polarity := .supports, snippet := "excessive frontal convexity is also accentuated by the presence of a nasal root depression at the nasofrontal junction, associated with the restricted anteroposterior growth of the skull base." }] },
  { id := "cranialBaseAndVertebralSynchondrosisDysplasia__cervicalMyelopathy", agent := s_cranialBaseAndVertebralSynchondrosisDysplasia, target := .phenotype p_cervicalMyelopathy, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 33579320, polarity := .supports, snippet := "The group with cervical myelopathy showed foramen magnum parameters that indicated significantly lower cord thickness than in the group without cervical myelopathy" },
      { pmid := 33579320, polarity := .supports, snippet := "the small size of the foramen magnum does not change, which may increase the likelihood of insidious or accidental cord injury" }] },
  { id := "cranialBaseAndVertebralSynchondrosisDysplasia__centralSleepApnea", agent := s_cranialBaseAndVertebralSynchondrosisDysplasia, target := .phenotype p_centralSleepApnea, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 33579320, polarity := .supports, snippet := "Cervical myelopathy was diagnosed when there were (1) neurological abnormalities, including long tract sign, apnea, or a history of respiratory arrest" }],
    otherRefs := ["url:https://www.ncbi.nlm.nih.gov/books/NBK1152/"] },
  { id := "cranialBaseAndVertebralSynchondrosisDysplasia__caudalInterpedicularNarrowing", agent := s_cranialBaseAndVertebralSynchondrosisDysplasia, target := .phenotype p_caudalInterpedicularNarrowing, targetKind := .symptom, linkType := "UNKNOWN",
    candidates := [
      { pmid := 29972438, polarity := .supports, snippet := "The most prevalent radiographic findings were rhizomelic shortening of the long bones and narrowing of the interpediculate distance of the caudal spine." }] },
  { id := "jugularForamenVenousOutflowImpairment__hydrocephalus", agent := s_jugularForamenVenousOutflowImpairment, target := .phenotype p_hydrocephalus, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 33579320, polarity := .supports, snippet := "Unlike other hydrocephalus patients, the size of the cranial base, which is formed by endochondral ossification, is smaller, and the jugular foramen is also smaller. This condition causes a partial obstruction of venous flow, which increases intracranial venous pressure and causes problems with the venous resorption of cerebrospinal fluid (CSF)" }] },
  { id := "craniofacialAndUpperAirwayRestriction__midfaceRetrusion", agent := s_craniofacialAndUpperAirwayRestriction, target := .phenotype p_midfaceRetrusion, targetKind := .symptom, linkType := "UNKNOWN",
    candidates := [
      { pmid := 37072824, polarity := .supports, snippet := "Craniofacial phenotype was characterized by maxillo-zygomatic retrusion, deep nasal root, and prominent forehead." }] },
  { id := "craniofacialAndUpperAirwayRestriction__obstructiveSleepApnea", agent := s_craniofacialAndUpperAirwayRestriction, target := .phenotype p_obstructiveSleepApnea, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 37072824, polarity := .supports, snippet := "We report a significant correlation between the severity of maxillo-mandibular retrusion and obstructive sleep apnea syndrome (p < 0.01)." }],
    otherRefs := ["url:https://www.ncbi.nlm.nih.gov/books/NBK1152/"] },
  { id := "craniofacialAndUpperAirwayRestriction__functionalAbnormalityOfTheMiddleEar", agent := s_craniofacialAndUpperAirwayRestriction, target := .phenotype p_functionalAbnormalityOfTheMiddleEar, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 34736503, polarity := .supports, snippet := "midface hypoplasia, short Eustachian tubes, small pharynx, and the relative enlargement of tonsils and/or adenoids, are predisposing factors for recurrent upper airway infections and chronic middle ear effusion" }] },
  { id := "craniofacialAndUpperAirwayRestriction__otitisMediaWithEffusion", agent := s_craniofacialAndUpperAirwayRestriction, target := .phenotype p_otitisMediaWithEffusion, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 34736503, polarity := .supports, snippet := "midface hypoplasia, short Eustachian tubes, small pharynx, and the relative enlargement of tonsils and/or adenoids, are predisposing factors for recurrent upper airway infections and chronic middle ear effusion" }] },
  { id := "craniofacialAndUpperAirwayRestriction__conductiveHearingImpairment", agent := s_craniofacialAndUpperAirwayRestriction, target := .phenotype p_conductiveHearingImpairment, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 34736503, polarity := .supports, snippet := "Conductive hearing loss is commonly caused by middle ear effusion due to Eustachian tube dysfunction" }],
    otherRefs := ["url:https://www.ncbi.nlm.nih.gov/books/NBK1152/"] },
  { id := "craniofacialAndUpperAirwayRestriction__delayedSpeechAndLanguageDevelopment", agent := s_craniofacialAndUpperAirwayRestriction, target := .phenotype p_delayedSpeechAndLanguageDevelopment, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    otherRefs := ["url:https://www.ncbi.nlm.nih.gov/books/NBK1152/", "url:https://www.ncbi.nlm.nih.gov/books/NBK1152/"] },
  { id := "congenitalSpinalCanalConstraintWithSuperimposedDegeneration__spinalCanalStenosis", agent := s_congenitalSpinalCanalConstraintWithSuperimposedDegeneration, target := .phenotype p_spinalCanalStenosis, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 32864841, polarity := .supports, snippet := "Cervical and lumbar stenosis were diagnosed in children and adults while, genu varum, elbow contractures, and radial head dislocations were identified during childhood." }] },
  { id := "congenitalSpinalCanalConstraintWithSuperimposedDegeneration__cervicalSpinalCanalStenosis", agent := s_congenitalSpinalCanalConstraintWithSuperimposedDegeneration, target := .phenotype p_cervicalSpinalCanalStenosis, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 32864841, polarity := .supports, snippet := "Cervical and lumbar stenosis were diagnosed in children and adults while, genu varum, elbow contractures, and radial head dislocations were identified during childhood." }] }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0007037", "achondroplasia"⟩
  source := "DisMech Achondroplasia.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_disproportionateShortStature, p_rhizomelia, p_macrocephaly, p_parietalBossing, p_wideAnteriorFontanel, p_prominentForehead, p_midfaceRetrusion, p_antevertedNares, p_tridentHand, p_bowingOfTheLegs, p_thoracolumbarKyphosis, p_scoliosis, p_foramenMagnumStenosis, p_spinalCanalStenosis, p_cervicalSpinalCanalStenosis, p_obstructiveSleepApnea, p_centralSleepApnea, p_functionalAbnormalityOfTheMiddleEar, p_otitisMediaWithEffusion, p_conductiveHearingImpairment, p_obesity, p_hydrocephalus, p_delayedGrossMotorDevelopment, p_delayedSpeechAndLanguageDevelopment, p_elbowContracture, p_radialHeadDislocation, p_lumbarHyperlordosis, p_brachydactyly, p_shortMiddlePhalanxOfFinger, p_shortProximalPhalanxOfFinger, p_limitedElbowExtension, p_floppyInfant, p_depressedNasalBridge, p_frontalBossing, p_restrictiveVentilatoryDefect, p_thoracicHypoplasia, p_acanthosisNigricans, p_kneeJointHypermobility, p_hipJointHypermobility, p_limbUndergrowth, p_cervicalMyelopathy, p_caudalInterpedicularNarrowing, p_limbPain]
  genes := [g_fgfr3]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.stepsWith .relatedTerm,
    skeleton.sharedIds, skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==
  (11, 0, 5, 6, 0, 0, 0, 43, 0, 1)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (38, 10, 28, 0, 0, 32, 10)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.Achondroplasia
