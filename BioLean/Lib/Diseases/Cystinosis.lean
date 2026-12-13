import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `Cystinosis.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.Cystinosis
open BioLean.Disease

/-! ## Steps -/

def s_ctnsLysosomalCystineTransporterDeficiency : Entity .phenotype := ⟨"BIOLEAN:cystinosis.ctns_lysosomal_cystine_transporter_deficiency", "CTNS lysosomal cystine transporter deficiency"⟩
def s_intralysosomalCystineAccumulationAndLysosomalDysfunction : Entity .phenotype := ⟨"BIOLEAN:cystinosis.intralysosomal_cystine_accumulation_and_lysosomal_dysfunction", "Intralysosomal cystine accumulation and lysosomal dysfunction"⟩
def s_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome : Entity .phenotype := ⟨"BIOLEAN:cystinosis.proximal_tubule_cell_dysfunction_and_renal_fanconi_syndrome", "Proximal tubule cell dysfunction and renal Fanconi syndrome"⟩
def s_electrolyteWastingRicketsAndGrowthFailure : Entity .phenotype := ⟨"BIOLEAN:cystinosis.electrolyte_wasting_rickets_and_growth_failure", "Electrolyte wasting, rickets, and growth failure"⟩
def s_progressiveKidneyFailure : Entity .phenotype := ⟨"BIOLEAN:cystinosis.progressive_kidney_failure", "Progressive kidney failure"⟩
def s_cornealCystineCrystalDeposition : Entity .chemical := (⟨"CHEBI:17376", "cystine"⟩ : Entity .chemical).inCtx { anatomy := some (⟨"UBERON:0000964", "cornea"⟩ : Entity .anatomy) }
def s_extrarenalTissueCystineAccumulation : Entity .phenotype := ⟨"BIOLEAN:cystinosis.extrarenal_tissue_cystine_accumulation", "Extrarenal tissue cystine accumulation"⟩

/-! ## Symptoms and other link targets -/

def p_azoospermia : Entity .phenotype := ⟨"HP:0000027", "Azoospermia"⟩
def p_renalInsufficiency : Entity .phenotype := ⟨"HP:0000083", "Renal insufficiency"⟩
def p_proteinuria : Entity .phenotype := ⟨"HP:0000093", "Proteinuria"⟩
def p_nephropathy : Entity .phenotype := ⟨"HP:0000112", "Nephropathy"⟩
def p_nephrocalcinosis : Entity .phenotype := ⟨"HP:0000121", "Nephrocalcinosis"⟩
def p_renalTubularDysfunction : Entity .phenotype := ⟨"HP:0000124", "Renal tubular dysfunction"⟩
def p_hypogonadism : Entity .phenotype := ⟨"HP:0000135", "Hypogonadism"⟩
def p_retinopathy : Entity .phenotype := ⟨"HP:0000488", "Retinopathy"⟩
def p_visualImpairment : Entity .phenotype := ⟨"HP:0000505", "Visual impairment"⟩
def p_bandKeratopathy : Entity .phenotype := ⟨"HP:0000585", "Band keratopathy"⟩
def p_photophobia : Entity .phenotype := ⟨"HP:0000613", "Photophobia"⟩
def p_nephrolithiasis : Entity .phenotype := ⟨"HP:0000787", "Nephrolithiasis"⟩
def p_hypothyroidism : Entity .phenotype := ⟨"HP:0000821", "Hypothyroidism"⟩
def p_delayedPuberty : Entity .phenotype := ⟨"HP:0000823", "Delayed puberty"⟩
def p_hypotonia : Entity .phenotype := ⟨"HP:0001252", "Hypotonia"⟩
def p_mildIntellectualDisability : Entity .phenotype := ⟨"HP:0001256", "Mild intellectual disability"⟩
def p_gaitDisturbance : Entity .phenotype := ⟨"HP:0001288", "Gait disturbance"⟩
def p_muscleWeakness : Entity .phenotype := ⟨"HP:0001324", "Muscle weakness"⟩
def p_portalHypertension : Entity .phenotype := ⟨"HP:0001409", "Portal hypertension"⟩
def p_failureToThrive : Entity .phenotype := ⟨"HP:0001508", "Failure to thrive"⟩
def p_growthDelay : Entity .phenotype := ⟨"HP:0001510", "Growth delay"⟩
def p_exocrinePancreaticInsufficiency : Entity .phenotype := ⟨"HP:0001738", "Exocrine pancreatic insufficiency"⟩
def p_splenomegaly : Entity .phenotype := ⟨"HP:0001744", "Splenomegaly"⟩
def p_metabolicAcidosis : Entity .phenotype := ⟨"HP:0001942", "Metabolic acidosis"⟩
def p_dehydration : Entity .phenotype := ⟨"HP:0001944", "Dehydration"⟩
def p_fever : Entity .phenotype := ⟨"HP:0001945", "Fever"⟩
def p_glucoseIntolerance : Entity .phenotype := ⟨"HP:0001952", "Glucose intolerance"⟩
def p_polydipsia : Entity .phenotype := ⟨"HP:0001959", "Polydipsia"⟩
def p_renalFanconiSyndrome : Entity .phenotype := ⟨"HP:0001994", "Renal Fanconi syndrome"⟩
def p_vomiting : Entity .phenotype := ⟨"HP:0002013", "Vomiting"⟩
def p_dysphagia : Entity .phenotype := ⟨"HP:0002015", "Dysphagia"⟩
def p_constipation : Entity .phenotype := ⟨"HP:0002019", "Constipation"⟩
def p_malabsorption : Entity .phenotype := ⟨"HP:0002024", "Malabsorption"⟩
def p_hypophosphatemia : Entity .phenotype := ⟨"HP:0002148", "Hypophosphatemia"⟩
def p_hepatomegaly : Entity .phenotype := ⟨"HP:0002240", "Hepatomegaly"⟩
def p_aphasia : Entity .phenotype := ⟨"HP:0002381", "Aphasia"⟩
def p_rickets : Entity .phenotype := ⟨"HP:0002748", "Rickets"⟩
def p_osteomalacia : Entity .phenotype := ⟨"HP:0002749", "Osteomalacia"⟩
def p_hypokalemia : Entity .phenotype := ⟨"HP:0002900", "Hypokalemia"⟩
def p_hypocalcemia : Entity .phenotype := ⟨"HP:0002901", "Hypocalcemia"⟩
def p_hyponatremia : Entity .phenotype := ⟨"HP:0002902", "Hyponatremia"⟩
def p_glycosuria : Entity .phenotype := ⟨"HP:0003076", "Glycosuria"⟩
def p_hyperphosphaturia : Entity .phenotype := ⟨"HP:0003109", "Hyperphosphaturia"⟩
def p_elevatedCirculatingAlkalinePhosphataseConcentration : Entity .phenotype := ⟨"HP:0003155", "Elevated circulating alkaline phosphatase concentration"⟩
def p_myopathy : Entity .phenotype := ⟨"HP:0003198", "Myopathy"⟩
def p_decreasedCirculatingCarnitineConcentration : Entity .phenotype := ⟨"HP:0003234", "Decreased circulating carnitine concentration"⟩
def p_aminoaciduria : Entity .phenotype := ⟨"HP:0003355", "Aminoaciduria"⟩
def p_emgMyopathicAbnormalities : Entity .phenotype := ⟨"HP:0003458", "EMG: myopathic abnormalities"⟩
def p_shortStature : Entity .phenotype := ⟨"HP:0004322", "Short stature"⟩
def p_cranialNerveParalysis : Entity .phenotype := ⟨"HP:0006824", "Cranial nerve paralysis"⟩
def p_cornealOpacity : Entity .phenotype := ⟨"HP:0007957", "Corneal opacity"⟩
def p_nephrogenicDiabetesInsipidus : Entity .phenotype := ⟨"HP:0009806", "Nephrogenic diabetes insipidus"⟩
def p_feedingDifficulties : Entity .phenotype := ⟨"HP:0011968", "Feeding difficulties"⟩
def p_aciduria : Entity .phenotype := ⟨"HP:0012072", "Aciduria"⟩
def p_abnormalityOfEndocrinePancreasPhysiology : Entity .phenotype := ⟨"HP:0012093", "Abnormality of endocrine pancreas physiology"⟩
def p_fatigue : Entity .phenotype := ⟨"HP:0012378", "Fatigue"⟩
def p_typeIDiabetesMellitus : Entity .phenotype := ⟨"HP:0100651", "Type I diabetes mellitus"⟩
def o_elevatedLeukocyteCystine : Entity .chemical := ⟨"CHEBI:16283", "L-cystine"⟩
def o_renalTubularSoluteWasting : Entity .phenotype := ⟨"BIOLEAN:cystinosis.biochemical.renal_tubular_solute_wasting", "Renal tubular solute wasting"⟩

/-! ## Genes -/

def g_ctns : Entity .gene := ⟨"HGNC:2518", "CTNS"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "CTNS lysosomal cystine transporter deficiency", target := .phenotype s_ctnsLysosomalCystineTransporterDeficiency, curie := s_ctnsLysosomalCystineTransporterDeficiency.curie,
    grounding := .severalTerms, annotations := [{ slot := "genes", curie := "hgnc:2518", label := "CTNS" }, { slot := "molecular_functions", curie := "GO:0015184", label := "L-cystine transmembrane transporter activity", modifier := "DECREASED" }, { slot := "molecular_functions", curie := "GO:0022857", label := "transmembrane transporter activity", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0015811", label := "L-cystine transport", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:1904919", label := "L-cystine transmembrane transport from lysosomal lumen to cytosol", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0080145", label := "intracellular cysteine homeostasis", modifier := "DYSREGULATED" }, { slot := "cellular_components", curie := "GO:0005764", label := "lysosome" }] },
  { name := "Intralysosomal cystine accumulation and lysosomal dysfunction", target := .phenotype s_intralysosomalCystineAccumulationAndLysosomalDysfunction, curie := s_intralysosomalCystineAccumulationAndLysosomalDysfunction.curie,
    grounding := .severalTerms, annotations := [{ slot := "cellular_components", curie := "GO:0005764", label := "lysosome" }, { slot := "chemical_entities", curie := "CHEBI:17376", label := "cystine" }, { slot := "biological_processes", curie := "GO:0006914", label := "autophagy", modifier := "ABNORMAL" }] },
  { name := "Proximal tubule cell dysfunction and renal Fanconi syndrome", target := .phenotype s_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome, curie := s_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome.curie,
    grounding := .noTerm, annotations := [{ slot := "cell_types", curie := "CL:0002306", label := "epithelial cell of proximal tubule" }, { slot := "locations", curie := "UBERON:0004134", label := "proximal tubule" }, { slot := "locations", curie := "UBERON:0002113", label := "kidney" }] },
  { name := "Electrolyte wasting, rickets, and growth failure", target := .phenotype s_electrolyteWastingRicketsAndGrowthFailure, curie := s_electrolyteWastingRicketsAndGrowthFailure.curie,
    grounding := .severalTerms, annotations := [{ slot := "biological_processes", curie := "GO:0006811", label := "monoatomic ion transport", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0006817", label := "phosphate ion transport", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0015701", label := "bicarbonate transport", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0015804", label := "neutral amino acid transport", modifier := "DECREASED" }, { slot := "locations", curie := "UBERON:0004134", label := "proximal tubule" }] },
  { name := "Progressive kidney failure", target := .phenotype s_progressiveKidneyFailure, curie := s_progressiveKidneyFailure.curie,
    grounding := .noTerm, annotations := [{ slot := "locations", curie := "UBERON:0002113", label := "kidney" }] },
  { name := "Corneal cystine crystal deposition", target := .amount s_cornealCystineCrystalDeposition, curie := s_cornealCystineCrystalDeposition.curie,
    grounding := .term, annotations := [{ slot := "locations", curie := "UBERON:0000964", label := "cornea" }, { slot := "chemical_entities", curie := "CHEBI:17376", label := "cystine" }] },
  { name := "Extrarenal tissue cystine accumulation", target := .phenotype s_extrarenalTissueCystineAccumulation, curie := s_extrarenalTissueCystineAccumulation.curie,
    grounding := .relatedTerm, annotations := [{ slot := "chemical_entities", curie := "CHEBI:17376", label := "cystine" }] }
]

def links : List UnsignedLink := [
  { id := "ctnsLysosomalCystineTransporterDeficiency__intralysosomalCystineAccumulationAndLysosomalDysfunction", agent := s_ctnsLysosomalCystineTransporterDeficiency, target := .phenotype s_intralysosomalCystineAccumulationAndLysosomalDysfunction, targetKind := .step, linkType := "DIRECT",
    otherRefs := ["ORPHA:213"] },
  { id := "intralysosomalCystineAccumulationAndLysosomalDysfunction__proximalTubuleCellDysfunctionAndRenalFanconiSyndrome", agent := s_intralysosomalCystineAccumulationAndLysosomalDysfunction, target := .phenotype s_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 27990015, polarity := .supports, snippet := "renal Fanconi syndrome is often the first manifestation of cystinosis" }] },
  { id := "intralysosomalCystineAccumulationAndLysosomalDysfunction__cornealCystineCrystalDeposition", agent := s_intralysosomalCystineAccumulationAndLysosomalDysfunction, target := .amount s_cornealCystineCrystalDeposition, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 20301574, polarity := .supports, snippet := "resulting from corneal cystine crystal accumulation." }] },
  { id := "intralysosomalCystineAccumulationAndLysosomalDysfunction__extrarenalTissueCystineAccumulation", agent := s_intralysosomalCystineAccumulationAndLysosomalDysfunction, target := .phenotype s_extrarenalTissueCystineAccumulation, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 20301574, polarity := .supports, snippet := "accumulation of cystine in almost all cells, leading to cellular dysfunction" }] },
  { id := "intralysosomalCystineAccumulationAndLysosomalDysfunction__elevatedLeukocyteCystine", agent := s_intralysosomalCystineAccumulationAndLysosomalDysfunction, target := .amount o_elevatedLeukocyteCystine, targetKind := .other, linkType := "DIRECT",
    candidates := [
      { pmid := 20301574, polarity := .supports, snippet := "elevated cystine concentration in polymorphonuclear leukocytes" }] },
  { id := "proximalTubuleCellDysfunctionAndRenalFanconiSyndrome__progressiveKidneyFailure", agent := s_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome, target := .phenotype s_progressiveKidneyFailure, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 20301574, polarity := .supports, snippet := "within the first 12 years of life if untreated" }] },
  { id := "proximalTubuleCellDysfunctionAndRenalFanconiSyndrome__electrolyteWastingRicketsAndGrowthFailure", agent := s_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome, target := .phenotype s_electrolyteWastingRicketsAndGrowthFailure, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 20301574, polarity := .supports, snippet := "poor growth, hypophosphatemic/calcipenic rickets" }] },
  { id := "proximalTubuleCellDysfunctionAndRenalFanconiSyndrome__renalFanconiSyndrome", agent := s_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome, target := .phenotype p_renalFanconiSyndrome, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:213"] },
  { id := "proximalTubuleCellDysfunctionAndRenalFanconiSyndrome__renalTubularDysfunction", agent := s_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome, target := .phenotype p_renalTubularDysfunction, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:213"] },
  { id := "proximalTubuleCellDysfunctionAndRenalFanconiSyndrome__renalTubularSoluteWasting", agent := s_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome, target := .phenotype o_renalTubularSoluteWasting, targetKind := .other, linkType := "DIRECT",
    candidates := [
      { pmid := 20301574, polarity := .supports, snippet := "Nephropathic (infantile) cystinosis: Characterized in untreated infants/children by renal Fanconi syndrome ... increased urinary excretion of electrolytes (sodium, potassium, bicarbonate), minerals (calcium, phosphate, magnesium), glucose, amino acids, and tubular protein including β2-microglobulin" }] },
  { id := "proximalTubuleCellDysfunctionAndRenalFanconiSyndrome__decreasedCirculatingCarnitineConcentration", agent := s_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome, target := .phenotype p_decreasedCirculatingCarnitineConcentration, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:213"] },
  { id := "proximalTubuleCellDysfunctionAndRenalFanconiSyndrome__proteinuria", agent := s_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome, target := .phenotype p_proteinuria, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:213"] },
  { id := "proximalTubuleCellDysfunctionAndRenalFanconiSyndrome__glycosuria", agent := s_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome, target := .phenotype p_glycosuria, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:213"] },
  { id := "proximalTubuleCellDysfunctionAndRenalFanconiSyndrome__aminoaciduria", agent := s_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome, target := .phenotype p_aminoaciduria, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:213"] },
  { id := "proximalTubuleCellDysfunctionAndRenalFanconiSyndrome__hyperphosphaturia", agent := s_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome, target := .phenotype p_hyperphosphaturia, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:213"] },
  { id := "proximalTubuleCellDysfunctionAndRenalFanconiSyndrome__aciduria", agent := s_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome, target := .phenotype p_aciduria, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:213"] },
  { id := "proximalTubuleCellDysfunctionAndRenalFanconiSyndrome__nephrogenicDiabetesInsipidus", agent := s_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome, target := .phenotype p_nephrogenicDiabetesInsipidus, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:213"] },
  { id := "proximalTubuleCellDysfunctionAndRenalFanconiSyndrome__polydipsia", agent := s_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome, target := .phenotype p_polydipsia, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:213"] },
  { id := "proximalTubuleCellDysfunctionAndRenalFanconiSyndrome__dehydration", agent := s_proximalTubuleCellDysfunctionAndRenalFanconiSyndrome, target := .phenotype p_dehydration, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:213"] },
  { id := "electrolyteWastingRicketsAndGrowthFailure__rickets", agent := s_electrolyteWastingRicketsAndGrowthFailure, target := .phenotype p_rickets, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:213"] },
  { id := "electrolyteWastingRicketsAndGrowthFailure__shortStature", agent := s_electrolyteWastingRicketsAndGrowthFailure, target := .phenotype p_shortStature, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:213"] },
  { id := "electrolyteWastingRicketsAndGrowthFailure__hypophosphatemia", agent := s_electrolyteWastingRicketsAndGrowthFailure, target := .phenotype p_hypophosphatemia, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:213"] },
  { id := "electrolyteWastingRicketsAndGrowthFailure__hypokalemia", agent := s_electrolyteWastingRicketsAndGrowthFailure, target := .phenotype p_hypokalemia, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:213"] },
  { id := "electrolyteWastingRicketsAndGrowthFailure__metabolicAcidosis", agent := s_electrolyteWastingRicketsAndGrowthFailure, target := .phenotype p_metabolicAcidosis, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:213"] },
  { id := "electrolyteWastingRicketsAndGrowthFailure__hypocalcemia", agent := s_electrolyteWastingRicketsAndGrowthFailure, target := .phenotype p_hypocalcemia, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:213"] },
  { id := "electrolyteWastingRicketsAndGrowthFailure__hyponatremia", agent := s_electrolyteWastingRicketsAndGrowthFailure, target := .phenotype p_hyponatremia, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:213"] },
  { id := "electrolyteWastingRicketsAndGrowthFailure__osteomalacia", agent := s_electrolyteWastingRicketsAndGrowthFailure, target := .phenotype p_osteomalacia, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:213"] },
  { id := "electrolyteWastingRicketsAndGrowthFailure__failureToThrive", agent := s_electrolyteWastingRicketsAndGrowthFailure, target := .phenotype p_failureToThrive, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:213"] },
  { id := "electrolyteWastingRicketsAndGrowthFailure__growthDelay", agent := s_electrolyteWastingRicketsAndGrowthFailure, target := .phenotype p_growthDelay, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:213"] },
  { id := "electrolyteWastingRicketsAndGrowthFailure__nephrocalcinosis", agent := s_electrolyteWastingRicketsAndGrowthFailure, target := .phenotype p_nephrocalcinosis, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:213"] },
  { id := "electrolyteWastingRicketsAndGrowthFailure__nephrolithiasis", agent := s_electrolyteWastingRicketsAndGrowthFailure, target := .phenotype p_nephrolithiasis, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:213"] },
  { id := "progressiveKidneyFailure__renalInsufficiency", agent := s_progressiveKidneyFailure, target := .phenotype p_renalInsufficiency, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:213"] },
  { id := "progressiveKidneyFailure__nephropathy", agent := s_progressiveKidneyFailure, target := .phenotype p_nephropathy, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:213"] },
  { id := "cornealCystineCrystalDeposition__photophobia", agent := s_cornealCystineCrystalDeposition, target := .phenotype p_photophobia, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:213"] },
  { id := "cornealCystineCrystalDeposition__cornealOpacity", agent := s_cornealCystineCrystalDeposition, target := .phenotype p_cornealOpacity, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:213"] },
  { id := "cornealCystineCrystalDeposition__bandKeratopathy", agent := s_cornealCystineCrystalDeposition, target := .phenotype p_bandKeratopathy, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:213"] },
  { id := "cornealCystineCrystalDeposition__visualImpairment", agent := s_cornealCystineCrystalDeposition, target := .phenotype p_visualImpairment, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:213"] },
  { id := "extrarenalTissueCystineAccumulation__retinopathy", agent := s_extrarenalTissueCystineAccumulation, target := .phenotype p_retinopathy, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:213"] },
  { id := "extrarenalTissueCystineAccumulation__hypothyroidism", agent := s_extrarenalTissueCystineAccumulation, target := .phenotype p_hypothyroidism, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:213"] },
  { id := "extrarenalTissueCystineAccumulation__hypogonadism", agent := s_extrarenalTissueCystineAccumulation, target := .phenotype p_hypogonadism, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:213"] },
  { id := "extrarenalTissueCystineAccumulation__delayedPuberty", agent := s_extrarenalTissueCystineAccumulation, target := .phenotype p_delayedPuberty, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:213"] },
  { id := "extrarenalTissueCystineAccumulation__azoospermia", agent := s_extrarenalTissueCystineAccumulation, target := .phenotype p_azoospermia, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:213"] },
  { id := "extrarenalTissueCystineAccumulation__glucoseIntolerance", agent := s_extrarenalTissueCystineAccumulation, target := .phenotype p_glucoseIntolerance, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:213"] },
  { id := "extrarenalTissueCystineAccumulation__abnormalityOfEndocrinePancreasPhysiology", agent := s_extrarenalTissueCystineAccumulation, target := .phenotype p_abnormalityOfEndocrinePancreasPhysiology, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:213"] },
  { id := "extrarenalTissueCystineAccumulation__typeIDiabetesMellitus", agent := s_extrarenalTissueCystineAccumulation, target := .phenotype p_typeIDiabetesMellitus, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:213"] },
  { id := "extrarenalTissueCystineAccumulation__myopathy", agent := s_extrarenalTissueCystineAccumulation, target := .phenotype p_myopathy, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:213"] },
  { id := "extrarenalTissueCystineAccumulation__muscleWeakness", agent := s_extrarenalTissueCystineAccumulation, target := .phenotype p_muscleWeakness, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:213"] },
  { id := "extrarenalTissueCystineAccumulation__emgMyopathicAbnormalities", agent := s_extrarenalTissueCystineAccumulation, target := .phenotype p_emgMyopathicAbnormalities, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:213"] },
  { id := "extrarenalTissueCystineAccumulation__hypotonia", agent := s_extrarenalTissueCystineAccumulation, target := .phenotype p_hypotonia, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:213"] },
  { id := "extrarenalTissueCystineAccumulation__gaitDisturbance", agent := s_extrarenalTissueCystineAccumulation, target := .phenotype p_gaitDisturbance, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:213"] },
  { id := "extrarenalTissueCystineAccumulation__dysphagia", agent := s_extrarenalTissueCystineAccumulation, target := .phenotype p_dysphagia, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["DOI:10.1007/s00467-023-06211-6"] },
  { id := "extrarenalTissueCystineAccumulation__feedingDifficulties", agent := s_extrarenalTissueCystineAccumulation, target := .phenotype p_feedingDifficulties, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:213"] },
  { id := "extrarenalTissueCystineAccumulation__vomiting", agent := s_extrarenalTissueCystineAccumulation, target := .phenotype p_vomiting, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:213"] },
  { id := "extrarenalTissueCystineAccumulation__constipation", agent := s_extrarenalTissueCystineAccumulation, target := .phenotype p_constipation, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:213"] },
  { id := "extrarenalTissueCystineAccumulation__malabsorption", agent := s_extrarenalTissueCystineAccumulation, target := .phenotype p_malabsorption, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:213"] },
  { id := "extrarenalTissueCystineAccumulation__exocrinePancreaticInsufficiency", agent := s_extrarenalTissueCystineAccumulation, target := .phenotype p_exocrinePancreaticInsufficiency, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:213"] },
  { id := "extrarenalTissueCystineAccumulation__hepatomegaly", agent := s_extrarenalTissueCystineAccumulation, target := .phenotype p_hepatomegaly, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:213"] },
  { id := "extrarenalTissueCystineAccumulation__splenomegaly", agent := s_extrarenalTissueCystineAccumulation, target := .phenotype p_splenomegaly, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:213"] },
  { id := "extrarenalTissueCystineAccumulation__portalHypertension", agent := s_extrarenalTissueCystineAccumulation, target := .phenotype p_portalHypertension, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:213"] },
  { id := "extrarenalTissueCystineAccumulation__mildIntellectualDisability", agent := s_extrarenalTissueCystineAccumulation, target := .phenotype p_mildIntellectualDisability, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:213"] },
  { id := "extrarenalTissueCystineAccumulation__aphasia", agent := s_extrarenalTissueCystineAccumulation, target := .phenotype p_aphasia, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:213"] },
  { id := "extrarenalTissueCystineAccumulation__cranialNerveParalysis", agent := s_extrarenalTissueCystineAccumulation, target := .phenotype p_cranialNerveParalysis, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:213"] },
  { id := "extrarenalTissueCystineAccumulation__fatigue", agent := s_extrarenalTissueCystineAccumulation, target := .phenotype p_fatigue, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:213"] },
  { id := "extrarenalTissueCystineAccumulation__fever", agent := s_extrarenalTissueCystineAccumulation, target := .phenotype p_fever, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:213"] }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0016239", "cystinosis"⟩
  source := "DisMech Cystinosis.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_azoospermia, p_renalInsufficiency, p_proteinuria, p_nephropathy, p_nephrocalcinosis, p_renalTubularDysfunction, p_hypogonadism, p_retinopathy, p_visualImpairment, p_bandKeratopathy, p_photophobia, p_nephrolithiasis, p_hypothyroidism, p_delayedPuberty, p_hypotonia, p_mildIntellectualDisability, p_gaitDisturbance, p_muscleWeakness, p_portalHypertension, p_failureToThrive, p_growthDelay, p_exocrinePancreaticInsufficiency, p_splenomegaly, p_metabolicAcidosis, p_dehydration, p_fever, p_glucoseIntolerance, p_polydipsia, p_renalFanconiSyndrome, p_vomiting, p_dysphagia, p_constipation, p_malabsorption, p_hypophosphatemia, p_hepatomegaly, p_aphasia, p_rickets, p_osteomalacia, p_hypokalemia, p_hypocalcemia, p_hyponatremia, p_glycosuria, p_hyperphosphaturia, p_elevatedCirculatingAlkalinePhosphataseConcentration, p_myopathy, p_decreasedCirculatingCarnitineConcentration, p_aminoaciduria, p_emgMyopathicAbnormalities, p_shortStature, p_cranialNerveParalysis, p_cornealOpacity, p_nephrogenicDiabetesInsipidus, p_feedingDifficulties, p_aciduria, p_abnormalityOfEndocrinePancreasPhysiology, p_fatigue, p_typeIDiabetesMellitus]
  genes := [g_ctns]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.stepsWith .relatedTerm,
    skeleton.sharedIds, skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==
  (7, 1, 2, 3, 0, 1, 0, 57, 0, 1)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (64, 6, 56, 2, 0, 7, 57)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.Cystinosis
