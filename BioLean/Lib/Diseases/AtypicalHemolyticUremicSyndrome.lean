import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `Atypical_Hemolytic_Uremic_Syndrome.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.AtypicalHemolyticUremicSyndrome
open BioLean.Disease

/-! ## Steps -/

def s_lossOfSurfaceComplementRegulation : Entity .process := (⟨"GO:0045957", "negative regulation of complement activation, alternative pathway"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0002188", "glomerular endothelial cell"⟩ : Entity .cellType) }
def s_gainOfFunctionC3ConvertaseActivity : Entity .process := ⟨"GO:0006957", "complement activation, alternative pathway"⟩
def s_dgkeLossAndProthromboticEndothelialSignaling : Entity .function := (⟨"GO:0004143", "ATP-dependent diacylglycerol kinase activity"⟩ : Entity .function).inCtx { cellType := some (⟨"CL:0002188", "glomerular endothelial cell"⟩ : Entity .cellType) }
def s_alternativeComplementPathwayDysregulation : Entity .phenotype := ⟨"BIOLEAN:atypical_hemolytic_uremic_syndrome.alternative_complement_pathway_dysregulation", "Alternative Complement Pathway Dysregulation"⟩
def s_macMediatedEndothelialActivation : Entity .process := (⟨"GO:0097278", "complement-dependent cytotoxicity"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0002188", "glomerular endothelial cell"⟩ : Entity .cellType) }
def s_plateletAggregationAndMicrothrombusFormation : Entity .process := ⟨"GO:0030168", "platelet activation"⟩
def s_systemicTMAAndExtrarenalOrganInvolvement : Entity .phenotype := ⟨"BIOLEAN:atypical_hemolytic_uremic_syndrome.systemic_tma_and_extrarenal_organ_involvement", "Systemic TMA and Extrarenal Organ Involvement"⟩
def s_renalMicrovascularThrombosis : Entity .process := ⟨"GO:0007596", "blood coagulation"⟩

/-! ## Symptoms and other link targets -/

def p_microangiopathicHemolyticAnemia : Entity .phenotype := ⟨"HP:0001937", "Microangiopathic hemolytic anemia"⟩
def p_thrombocytopenia : Entity .phenotype := ⟨"HP:0001873", "Thrombocytopenia"⟩
def p_acuteKidneyInjury : Entity .phenotype := ⟨"HP:0001919", "Acute kidney injury"⟩
def p_endStageRenalDisease : Entity .phenotype := ⟨"HP:0003774", "Stage 5 chronic kidney disease"⟩
def p_hypertension : Entity .phenotype := ⟨"HP:0000822", "Hypertension"⟩
def p_proteinuria : Entity .phenotype := ⟨"HP:0000093", "Proteinuria"⟩
def p_hematuria : Entity .phenotype := ⟨"HP:0000790", "Hematuria"⟩
def p_reducedHaptoglobin : Entity .phenotype := ⟨"HP:0020181", "Reduced haptoglobin level"⟩
def p_elevatedLactateDehydrogenase : Entity .phenotype := ⟨"HP:0025435", "Increased circulating lactate dehydrogenase concentration"⟩
def p_schistocytosis : Entity .phenotype := ⟨"HP:0001981", "Schistocytosis"⟩
def p_diarrhea : Entity .phenotype := ⟨"HP:0002014", "Diarrhea"⟩
def p_seizures : Entity .phenotype := ⟨"HP:0001250", "Seizure"⟩
def p_stroke : Entity .phenotype := ⟨"HP:0001297", "Stroke"⟩

/-! ## Genes -/

def g_cfh : Entity .gene := ⟨"HGNC:4883", "CFH"⟩
def g_cd46 : Entity .gene := ⟨"HGNC:6953", "CD46"⟩
def g_cfi : Entity .gene := ⟨"HGNC:5394", "CFI"⟩
def g_cfb : Entity .gene := ⟨"HGNC:1037", "CFB"⟩
def g_c3 : Entity .gene := ⟨"HGNC:1318", "C3"⟩
def g_cfhr1 : Entity .gene := ⟨"HGNC:4888", "CFHR1"⟩
def g_dgke : Entity .gene := ⟨"HGNC:2852", "DGKE"⟩
def g_thbd : Entity .gene := ⟨"HGNC:11784", "THBD"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "Loss of Surface Complement Regulation", target := .process s_lossOfSurfaceComplementRegulation, curie := s_lossOfSurfaceComplementRegulation.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0002188", label := "glomerular endothelial cell" }, { slot := "biological_processes", curie := "GO:0045957", label := "negative regulation of complement activation, alternative pathway", modifier := "DECREASED" }, { slot := "genes", curie := "hgnc:4883", label := "CFH" }, { slot := "genes", curie := "hgnc:5394", label := "CFI" }, { slot := "genes", curie := "hgnc:6953", label := "CD46" }, { slot := "genes", curie := "hgnc:4888", label := "CFHR1" }, { slot := "genes", curie := "hgnc:16980", label := "CFHR3" }] },
  { name := "Gain-of-Function C3 Convertase Activity", target := .process s_gainOfFunctionC3ConvertaseActivity, curie := s_gainOfFunctionC3ConvertaseActivity.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0006957", label := "complement activation, alternative pathway", modifier := "INCREASED" }, { slot := "genes", curie := "hgnc:1037", label := "CFB" }, { slot := "genes", curie := "hgnc:1318", label := "C3" }] },
  { name := "DGKE Loss and Prothrombotic Endothelial Signaling", target := .activity s_dgkeLossAndProthromboticEndothelialSignaling, curie := s_dgkeLossAndProthromboticEndothelialSignaling.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0002188", label := "glomerular endothelial cell" }, { slot := "molecular_functions", curie := "GO:0004143", label := "ATP-dependent diacylglycerol kinase activity", modifier := "DECREASED" }, { slot := "genes", curie := "hgnc:2852", label := "DGKE" }] },
  { name := "Alternative Complement Pathway Dysregulation", target := .phenotype s_alternativeComplementPathwayDysregulation, curie := s_alternativeComplementPathwayDysregulation.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0002188", label := "glomerular endothelial cell" }, { slot := "biological_processes", curie := "GO:0006957", label := "complement activation, alternative pathway", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0030449", label := "regulation of complement activation", modifier := "DECREASED" }] },
  { name := "MAC-Mediated Endothelial Activation", target := .process s_macMediatedEndothelialActivation, curie := s_macMediatedEndothelialActivation.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0002188", label := "glomerular endothelial cell" }, { slot := "biological_processes", curie := "GO:0097278", label := "complement-dependent cytotoxicity", modifier := "INCREASED" }, { slot := "cellular_components", curie := "GO:0005579", label := "membrane attack complex" }] },
  { name := "Platelet Aggregation and Microthrombus Formation", target := .process s_plateletAggregationAndMicrothrombusFormation, curie := s_plateletAggregationAndMicrothrombusFormation.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000233", label := "platelet" }, { slot := "cell_types", curie := "CL:0002188", label := "glomerular endothelial cell" }, { slot := "biological_processes", curie := "GO:0030168", label := "platelet activation", modifier := "INCREASED" }] },
  { name := "Systemic TMA and Extrarenal Organ Involvement", target := .phenotype s_systemicTMAAndExtrarenalOrganInvolvement, curie := s_systemicTMAAndExtrarenalOrganInvolvement.curie,
    grounding := .relatedTerm, annotations := [{ slot := "biological_processes", curie := "GO:0007596", label := "blood coagulation", modifier := "INCREASED" }] },
  { name := "Renal Microvascular Thrombosis", target := .process s_renalMicrovascularThrombosis, curie := s_renalMicrovascularThrombosis.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0002188", label := "glomerular endothelial cell" }, { slot := "cell_types", curie := "CL:0000232", label := "erythrocyte" }, { slot := "biological_processes", curie := "GO:0007596", label := "blood coagulation", modifier := "INCREASED" }] }
]

def links : List UnsignedLink := [
  { id := "lossOfSurfaceComplementRegulation__alternativeComplementPathwayDysregulation", agent := s_lossOfSurfaceComplementRegulation, target := .phenotype s_alternativeComplementPathwayDysregulation, targetKind := .step,
    candidates := [
      { pmid := 17517971, polarity := .supports, snippet := "These animals represent the first model of aHUS and provide in vivo evidence that effective plasma C3 regulation and the defective control of complement activation on renal endothelium are the critical events in the molecular pathogenesis of FH-associated aHUS." }] },
  { id := "gainOfFunctionC3ConvertaseActivity__alternativeComplementPathwayDysregulation", agent := s_gainOfFunctionC3ConvertaseActivity, target := .phenotype s_alternativeComplementPathwayDysregulation, targetKind := .step,
    candidates := [
      { pmid := 17182750, polarity := .supports, snippet := "F286L and K323E aHUS-associated BF mutations are gain-of-function mutations that result in enhanced formation of the C3bBb convertase or increased resistance to inactivation by complement regulators." }] },
  { id := "dgkeLossAndProthromboticEndothelialSignaling__plateletAggregationAndMicrothrombusFormation", agent := s_dgkeLossAndProthromboticEndothelialSignaling, target := .process s_plateletAggregationAndMicrothrombusFormation, targetKind := .step,
    candidates := [
      { pmid := 23542698, polarity := .supports, snippet := "DGKE is found in endothelium, platelets and podocytes. Arachidonic acid-containing diacylglycerols (DAG) activate protein kinase C (PKC), which promotes thrombosis, and DGKE normally inactivates DAG signaling." }] },
  { id := "alternativeComplementPathwayDysregulation__macMediatedEndothelialActivation", agent := s_alternativeComplementPathwayDysregulation, target := .process s_macMediatedEndothelialActivation, targetKind := .step,
    candidates := [
      { pmid := 40436118, polarity := .supports, snippet := "The understanding of the role of the membrane attack complex in some TMAs has led to the introduction of pharmacologic inhibition of complement C5, which greatly improved prognosis." }] },
  { id := "macMediatedEndothelialActivation__plateletAggregationAndMicrothrombusFormation", agent := s_macMediatedEndothelialActivation, target := .process s_plateletAggregationAndMicrothrombusFormation, targetKind := .step,
    candidates := [
      { pmid := 40436118, polarity := .supports, snippet := "These all result in pathologic features of thrombotic microangiopathy (TMA), which cause endothelial damage and organ injury." }] },
  { id := "plateletAggregationAndMicrothrombusFormation__renalMicrovascularThrombosis", agent := s_plateletAggregationAndMicrothrombusFormation, target := .process s_renalMicrovascularThrombosis, targetKind := .step },
  { id := "plateletAggregationAndMicrothrombusFormation__systemicTMAAndExtrarenalOrganInvolvement", agent := s_plateletAggregationAndMicrothrombusFormation, target := .phenotype s_systemicTMAAndExtrarenalOrganInvolvement, targetKind := .step },
  { id := "plateletAggregationAndMicrothrombusFormation__thrombocytopenia", agent := s_plateletAggregationAndMicrothrombusFormation, target := .phenotype p_thrombocytopenia, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 40436118, polarity := .supports, snippet := "TMAs manifest with a microangiopathic hemolytic anaemia, thrombocytopenia, and commonly acute kidney injury" }] },
  { id := "systemicTMAAndExtrarenalOrganInvolvement__diarrhea", agent := s_systemicTMAAndExtrarenalOrganInvolvement, target := .phenotype p_diarrhea, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES" },
  { id := "systemicTMAAndExtrarenalOrganInvolvement__seizures", agent := s_systemicTMAAndExtrarenalOrganInvolvement, target := .phenotype p_seizures, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES" },
  { id := "systemicTMAAndExtrarenalOrganInvolvement__stroke", agent := s_systemicTMAAndExtrarenalOrganInvolvement, target := .phenotype p_stroke, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES" },
  { id := "renalMicrovascularThrombosis__acuteKidneyInjury", agent := s_renalMicrovascularThrombosis, target := .phenotype p_acuteKidneyInjury, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 40436118, polarity := .supports, snippet := "TMAs manifest with a microangiopathic hemolytic anaemia, thrombocytopenia, and commonly acute kidney injury" }] },
  { id := "renalMicrovascularThrombosis__endStageRenalDisease", agent := s_renalMicrovascularThrombosis, target := .phenotype p_endStageRenalDisease, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 20301541, polarity := .supports, snippet := "Individuals with genetic aHUS frequently experience relapse even after complete recovery following the presenting episode; 60% of genetic aHUS progresses to end-stage renal disease (ESRD)." }] },
  { id := "renalMicrovascularThrombosis__proteinuria", agent := s_renalMicrovascularThrombosis, target := .phenotype p_proteinuria, targetKind := .symptom, linkType := "DIRECT" },
  { id := "renalMicrovascularThrombosis__hematuria", agent := s_renalMicrovascularThrombosis, target := .phenotype p_hematuria, targetKind := .symptom, linkType := "DIRECT" },
  { id := "renalMicrovascularThrombosis__hypertension", agent := s_renalMicrovascularThrombosis, target := .phenotype p_hypertension, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES" },
  { id := "renalMicrovascularThrombosis__microangiopathicHemolyticAnemia", agent := s_renalMicrovascularThrombosis, target := .phenotype p_microangiopathicHemolyticAnemia, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 40436118, polarity := .supports, snippet := "TMAs manifest with a microangiopathic hemolytic anaemia, thrombocytopenia, and commonly acute kidney injury" }] },
  { id := "renalMicrovascularThrombosis__schistocytosis", agent := s_renalMicrovascularThrombosis, target := .phenotype p_schistocytosis, targetKind := .symptom, linkType := "DIRECT" },
  { id := "renalMicrovascularThrombosis__reducedHaptoglobin", agent := s_renalMicrovascularThrombosis, target := .phenotype p_reducedHaptoglobin, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES" }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0016244", "atypical hemolytic-uremic syndrome"⟩
  source := "DisMech Atypical_Hemolytic_Uremic_Syndrome.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_microangiopathicHemolyticAnemia, p_thrombocytopenia, p_acuteKidneyInjury, p_endStageRenalDisease, p_hypertension, p_proteinuria, p_hematuria, p_reducedHaptoglobin, p_elevatedLactateDehydrogenase, p_schistocytosis, p_diarrhea, p_seizures, p_stroke]
  genes := [g_cfh, g_cd46, g_cfi, g_cfb, g_c3, g_cfhr1, g_dgke, g_thbd]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.stepsWith .relatedTerm,
    skeleton.sharedIds, skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==
  (8, 6, 0, 1, 0, 1, 0, 13, 0, 8)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (19, 7, 12, 0, 0, 9, 10)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.AtypicalHemolyticUremicSyndrome
