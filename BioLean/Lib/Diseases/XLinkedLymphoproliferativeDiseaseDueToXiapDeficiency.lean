import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `X-linked_Lymphoproliferative_Disease_Due_To_XIAP_Deficiency.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.XLinkedLymphoproliferativeDiseaseDueToXiapDeficiency
open BioLean.Disease

/-! ## Steps -/

def s_xiapLossOfFunction : Entity .phenotype := ⟨"BIOLEAN:x_linked_lymphoproliferative_disease_due_to_xiap_deficiency.xiap_loss_of_function", "XIAP Loss of Function"⟩
def s_enhancedActivationInducedLymphocyteApoptosis : Entity .phenotype := ⟨"BIOLEAN:x_linked_lymphoproliferative_disease_due_to_xiap_deficiency.enhanced_activation_induced_lymphocyte_apoptosis", "Enhanced Activation-Induced Lymphocyte Apoptosis"⟩
def s_invariantNKTCellDepletion : Entity .phenotype := ⟨"BIOLEAN:x_linked_lymphoproliferative_disease_due_to_xiap_deficiency.invariant_nkt_cell_depletion", "Invariant NKT Cell Depletion"⟩
def s_defectiveNOD2SignalingInMonocytesAndIntestinalEpithelium : Entity .phenotype := ⟨"BIOLEAN:x_linked_lymphoproliferative_disease_due_to_xiap_deficiency.defective_nod2_signaling_in_monocytes_and_intestinal_epithelium", "Defective NOD2 Signaling in Monocytes and Intestinal Epithelium"⟩
def s_inflammasomeDysregulationAndSustainedIL18Excess : Entity .phenotype := ⟨"BIOLEAN:x_linked_lymphoproliferative_disease_due_to_xiap_deficiency.inflammasome_dysregulation_and_sustained_il_18_excess", "Inflammasome Dysregulation and Sustained IL-18 Excess"⟩
def s_hemophagocyticLymphohistiocytosisSusceptibility : Entity .process := ⟨"GO:0002367", "cytokine production involved in immune response"⟩
def s_crohnLikeIntestinalInflammation : Entity .process := (⟨"GO:0006954", "inflammatory response"⟩ : Entity .process).inCtx { anatomy := some (⟨"UBERON:0001155", "colon"⟩ : Entity .anatomy) }

/-! ## Symptoms and other link targets -/

def p_hemophagocyticLymphohistiocytosis : Entity .phenotype := ⟨"HP:0012156", "Hemophagocytosis"⟩
def p_splenomegaly : Entity .phenotype := ⟨"HP:0001744", "Splenomegaly"⟩
def p_crohnLikeInflammatoryBowelDisease : Entity .phenotype := ⟨"HP:0002037", "Inflammation of the large intestine"⟩
def p_recurrentFever : Entity .phenotype := ⟨"HP:0001954", "Recurrent fever"⟩
def p_cytopenias : Entity .phenotype := ⟨"HP:0001876", "Pancytopenia"⟩
def p_hypogammaglobulinemia : Entity .phenotype := ⟨"HP:0004313", "Decreased circulating immunoglobulin concentration"⟩
def p_severeEpsteinBarrVirusInfection : Entity .phenotype := ⟨"HP:0031693", "Severe Epstein Barr virus infection"⟩
def p_lymphoma : Entity .phenotype := ⟨"HP:0002665", "Lymphoma"⟩

/-! ## Genes -/

def g_xiap : Entity .gene := ⟨"HGNC:592", "XIAP"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "XIAP Loss of Function", target := .phenotype s_xiapLossOfFunction, curie := s_xiapLossOfFunction.curie,
    grounding := .severalTerms, annotations := [{ slot := "molecular_functions", curie := "GO:0043027", label := "cysteine-type endopeptidase inhibitor activity involved in apoptotic process", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0016567", label := "protein ubiquitination", modifier := "DECREASED" }] },
  { name := "Enhanced Activation-Induced Lymphocyte Apoptosis", target := .phenotype s_enhancedActivationInducedLymphocyteApoptosis, curie := s_enhancedActivationInducedLymphocyteApoptosis.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000084", label := "T cell" }, { slot := "biological_processes", curie := "GO:0070227", label := "lymphocyte apoptotic process", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0043029", label := "T cell homeostasis", modifier := "DECREASED" }] },
  { name := "Invariant NKT Cell Depletion", target := .phenotype s_invariantNKTCellDepletion, curie := s_invariantNKTCellDepletion.curie,
    grounding := .noTerm, annotations := [{ slot := "cell_types", curie := "CL:0000921", label := "type I NK T cell" }] },
  { name := "Defective NOD2 Signaling in Monocytes and Intestinal Epithelium", target := .phenotype s_defectiveNOD2SignalingInMonocytesAndIntestinalEpithelium, curie := s_defectiveNOD2SignalingInMonocytesAndIntestinalEpithelium.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000576", label := "monocyte" }, { slot := "cell_types", curie := "CL:0000510", label := "paneth cell" }, { slot := "cell_types", curie := "CL:0002563", label := "intestinal epithelial cell" }, { slot := "biological_processes", curie := "GO:0070431", label := "nucleotide-binding oligomerization domain containing 2 signaling pathway", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0032495", label := "response to muramyl dipeptide", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0043123", label := "positive regulation of canonical NF-kappaB signal transduction", modifier := "DECREASED" }, { slot := "locations", curie := "UBERON:0000160", label := "intestine" }] },
  { name := "Inflammasome Dysregulation and Sustained IL-18 Excess", target := .phenotype s_inflammasomeDysregulationAndSustainedIL18Excess, curie := s_inflammasomeDysregulationAndSustainedIL18Excess.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000576", label := "monocyte" }, { slot := "cell_types", curie := "CL:0000235", label := "macrophage" }, { slot := "biological_processes", curie := "GO:0032621", label := "interleukin-18 production", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0050729", label := "positive regulation of inflammatory response", modifier := "INCREASED" }] },
  { name := "Hemophagocytic Lymphohistiocytosis Susceptibility", target := .process s_hemophagocyticLymphohistiocytosisSusceptibility, curie := s_hemophagocyticLymphohistiocytosisSusceptibility.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000235", label := "macrophage" }, { slot := "cell_types", curie := "CL:0000084", label := "T cell" }, { slot := "biological_processes", curie := "GO:0002367", label := "cytokine production involved in immune response", modifier := "INCREASED" }] },
  { name := "Crohn-like Intestinal Inflammation", target := .process s_crohnLikeIntestinalInflammation, curie := s_crohnLikeIntestinalInflammation.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0006954", label := "inflammatory response", modifier := "INCREASED" }, { slot := "locations", curie := "UBERON:0001155", label := "colon" }] }
]

def links : List UnsignedLink := [
  { id := "xiapLossOfFunction__enhancedActivationInducedLymphocyteApoptosis", agent := s_xiapLossOfFunction, target := .phenotype s_enhancedActivationInducedLymphocyteApoptosis, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 17080092, polarity := .supports, snippet := "We show that apoptosis of lymphocytes from XIAP-deficient patients is enhanced in response to various stimuli including the T-cell antigen receptor (TCR)-CD3 complex, the death receptor CD95 (also termed Fas or Apo-1) and the TNF-associated apoptosis-inducing ligand receptor (TRAIL-R)." }] },
  { id := "xiapLossOfFunction__defectiveNOD2SignalingInMonocytesAndIntestinalEpithelium", agent := s_xiapLossOfFunction, target := .phenotype s_defectiveNOD2SignalingInMonocytesAndIntestinalEpithelium, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 22607974, polarity := .supports, snippet := "Remarkably, XLP-2-derived XIAP variants have impaired ubiquitin ligase activity, fail to ubiquitylate RIPK2, and cannot facilitate NOD2 signaling." }] },
  { id := "xiapLossOfFunction__inflammasomeDysregulationAndSustainedIL18Excess", agent := s_xiapLossOfFunction, target := .phenotype s_inflammasomeDysregulationAndSustainedIL18Excess, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 24084330, polarity := .supports, snippet := "The concentration of interleukin (IL)-18 was strikingly elevated in the patients presented with HLH, and remained high after the recovery from HLH although levels of other pro-inflammatory cytokines approached the normal range." }] },
  { id := "enhancedActivationInducedLymphocyteApoptosis__invariantNKTCellDepletion", agent := s_enhancedActivationInducedLymphocyteApoptosis, target := .phenotype s_invariantNKTCellDepletion, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 17080092, polarity := .supports, snippet := "We also found that XIAP-deficient patients, like SAP-deficient patients, have low numbers of natural killer T-lymphocytes (NKT cells), indicating that XIAP is required for the survival and/or differentiation of NKT cells." }] },
  { id := "enhancedActivationInducedLymphocyteApoptosis__hypogammaglobulinemia", agent := s_enhancedActivationInducedLymphocyteApoptosis, target := .phenotype p_hypogammaglobulinemia, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 21119115, polarity := .supports, snippet := "HLH (XLP-1, 55%; XLP-2, 76%) and hypogammaglobulinemia (XLP-1, 67%; XLP-2, 33%) occurred in both groups." }] },
  { id := "enhancedActivationInducedLymphocyteApoptosis__hemophagocyticLymphohistiocytosisSusceptibility", agent := s_enhancedActivationInducedLymphocyteApoptosis, target := .process s_hemophagocyticLymphohistiocytosisSusceptibility, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 20489057, polarity := .supports, snippet := "Lymphocyte defects thought to contribute to HLH development in SLAM-Associated Protein deficiency were not observed in XIAP deficiency." },
      { pmid := 24084330, polarity := .supports, snippet := "In XIAP deficiency, hemophagocytic lymphohistiocytosis (HLH) occurs more frequently and recurrence is common. However, the underlying mechanisms remain mostly unknown." }] },
  { id := "invariantNKTCellDepletion__hemophagocyticLymphohistiocytosisSusceptibility", agent := s_invariantNKTCellDepletion, target := .process s_hemophagocyticLymphohistiocytosisSusceptibility, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 17080092, polarity := .supports, snippet := "The observation that XIAP-deficiency and SAP-deficiency are both associated with a defect in NKT cells strengthens the hypothesis that NKT cells have a key role in the immune response to EBV." }] },
  { id := "invariantNKTCellDepletion__severeEpsteinBarrVirusInfection", agent := s_invariantNKTCellDepletion, target := .phenotype p_severeEpsteinBarrVirusInfection, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 17080092, polarity := .supports, snippet := "The observation that XIAP-deficiency and SAP-deficiency are both associated with a defect in NKT cells strengthens the hypothesis that NKT cells have a key role in the immune response to EBV." },
      { pmid := 23973892, polarity := .supports, snippet := "These included Crohn-like bowel disease (n=6), severe infectious mononucleosis (n=4), isolated splenomegaly (n=3), uveitis (n=1), periodic fever (n=1), fistulating skin abscesses (n=1) and severe Giardia enteritis (n=1)." }] },
  { id := "defectiveNOD2SignalingInMonocytesAndIntestinalEpithelium__crohnLikeIntestinalInflammation", agent := s_defectiveNOD2SignalingInMonocytesAndIntestinalEpithelium, target := .process s_crohnLikeIntestinalInflammation, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 24942515, polarity := .supports, snippet := "IBD in patients with XIAP deficiency is similar to Crohn disease and is associated with defective NOD2 function in monocytes." }] },
  { id := "inflammasomeDysregulationAndSustainedIL18Excess__hemophagocyticLymphohistiocytosisSusceptibility", agent := s_inflammasomeDysregulationAndSustainedIL18Excess, target := .process s_hemophagocyticLymphohistiocytosisSusceptibility, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 24084330, polarity := .supports, snippet := "These findings may suggest the association between HLH susceptibility and high serum IL-18 levels in XIAP deficiency." }] },
  { id := "inflammasomeDysregulationAndSustainedIL18Excess__recurrentFever", agent := s_inflammasomeDysregulationAndSustainedIL18Excess, target := .phenotype p_recurrentFever, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 21119115, polarity := .supports, snippet := "Recurrent splenomegaly often associated with cytopenia and fever was preferentially observed in XLP-2 (XLP-1, 7%; XLP-2, 87%) and probably represents minimal forms of HLH as documented by histopathology." }] },
  { id := "hemophagocyticLymphohistiocytosisSusceptibility__hemophagocyticLymphohistiocytosis", agent := s_hemophagocyticLymphohistiocytosisSusceptibility, target := .phenotype p_hemophagocyticLymphohistiocytosis, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 21119115, polarity := .supports, snippet := "HLH (XLP-1, 55%; XLP-2, 76%) and hypogammaglobulinemia (XLP-1, 67%; XLP-2, 33%) occurred in both groups." }] },
  { id := "hemophagocyticLymphohistiocytosisSusceptibility__splenomegaly", agent := s_hemophagocyticLymphohistiocytosisSusceptibility, target := .phenotype p_splenomegaly, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 21119115, polarity := .supports, snippet := "Recurrent splenomegaly often associated with cytopenia and fever was preferentially observed in XLP-2 (XLP-1, 7%; XLP-2, 87%) and probably represents minimal forms of HLH as documented by histopathology." }] },
  { id := "hemophagocyticLymphohistiocytosisSusceptibility__cytopenias", agent := s_hemophagocyticLymphohistiocytosisSusceptibility, target := .phenotype p_cytopenias, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 20301580, polarity := .supports, snippet := "HLH is characterized as an acute illness with prolonged and high fever, bi- or trilineage cytopenias, and hepatosplenomegaly, which is often severe or fatal." }] },
  { id := "crohnLikeIntestinalInflammation__crohnLikeInflammatoryBowelDisease", agent := s_crohnLikeIntestinalInflammation, target := .phenotype p_crohnLikeInflammatoryBowelDisease, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 24942515, polarity := .supports, snippet := "The age at onset was variable (from 3 months to 41 years), and IBD was severe and difficult to treat." }] }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0010385", "X-linked lymphoproliferative disease due to XIAP deficiency"⟩
  source := "DisMech X-linked_Lymphoproliferative_Disease_Due_To_XIAP_Deficiency.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_hemophagocyticLymphohistiocytosis, p_splenomegaly, p_crohnLikeInflammatoryBowelDisease, p_recurrentFever, p_cytopenias, p_hypogammaglobulinemia, p_severeEpsteinBarrVirusInfection, p_lymphoma]
  genes := [g_xiap]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.stepsWith .relatedTerm,
    skeleton.sharedIds, skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==
  (7, 2, 1, 4, 0, 0, 0, 8, 0, 1)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (15, 8, 7, 0, 0, 17, 0)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.XLinkedLymphoproliferativeDiseaseDueToXiapDeficiency
