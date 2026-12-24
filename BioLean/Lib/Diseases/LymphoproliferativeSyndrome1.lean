import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `Lymphoproliferative_Syndrome_1.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.LymphoproliferativeSyndrome1
open BioLean.Disease

/-! ## Steps -/

def s_biallelicITKLossOfFunction : Entity .function := ⟨"GO:0004715", "non-membrane spanning protein tyrosine kinase activity"⟩
def s_defectiveTCRInducedCalciumMobilization : Entity .phenotype := ⟨"BIOLEAN:lymphoproliferative_syndrome_1.defective_tcr_induced_calcium_mobilization", "Defective TCR-Induced Calcium Mobilization"⟩
def s_invariantNKTCellDeficiency : Entity .process := (⟨"GO:0001865", "NK T cell differentiation"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0000921", "type I NK T cell"⟩ : Entity .cellType) }
def s_impairedTCellControlOfEBV : Entity .phenotype := ⟨"BIOLEAN:lymphoproliferative_syndrome_1.impaired_t_cell_control_of_ebv", "Impaired T-Cell Control of EBV"⟩
def s_ebvDrivenBCellLymphoproliferation : Entity .process := (⟨"GO:0042100", "B cell proliferation"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0000236", "B cell"⟩ : Entity .cellType) }
def s_impairedTCellIFNGammaProduction : Entity .process := (⟨"GO:0032609", "type II interferon production"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0000624", "CD4-positive, alpha-beta T cell"⟩ : Entity .cellType) }
def s_defectiveTCRDrivenFasLigandUpregulation : Entity .phenotype := ⟨"BIOLEAN:lymphoproliferative_syndrome_1.defective_tcr_driven_fas_ligand_upregulation", "Defective TCR-Driven Fas Ligand Upregulation"⟩

/-! ## Symptoms and other link targets -/

def p_combinedImmunodeficiency : Entity .phenotype := ⟨"HP:0005387", "Combined immunodeficiency"⟩
def p_decreasedCD4TCellCount : Entity .phenotype := ⟨"HP:5210418", "Decreased total CD4+ T cell count"⟩
def p_persistentEBVViremia : Entity .phenotype := ⟨"HP:0020072", "Persistent EBV viremia"⟩
def p_decreasedCirculatingImmunoglobulinConcentration : Entity .phenotype := ⟨"HP:0004313", "Decreased circulating immunoglobulin concentration"⟩
def p_lymphoproliferativeDisorder : Entity .phenotype := ⟨"HP:0005523", "Lymphoproliferative disorder"⟩
def p_hodgkinLymphoma : Entity .phenotype := ⟨"HP:0012189", "Hodgkin lymphoma"⟩
def p_bCellLymphoma : Entity .phenotype := ⟨"HP:0012191", "B-cell lymphoma"⟩
def p_pulmonaryNodule : Entity .phenotype := ⟨"HP:0033608", "Pulmonary nodule"⟩
def p_lymphadenopathy : Entity .phenotype := ⟨"HP:0002716", "Lymphadenopathy"⟩
def p_hepatosplenomegaly : Entity .phenotype := ⟨"HP:0001433", "Hepatosplenomegaly"⟩
def p_hemophagocytosis : Entity .phenotype := ⟨"HP:0012156", "Hemophagocytosis"⟩
def p_autoimmunity : Entity .phenotype := ⟨"HP:0002960", "Autoimmunity"⟩
def p_autoimmuneHemolyticAnemia : Entity .phenotype := ⟨"HP:0001890", "Autoimmune hemolytic anemia"⟩
def p_tuberculosisInfection : Entity .phenotype := ⟨"HP:5210111", "Tuberculosis infection"⟩
def p_ebvAssociatedSmoothMuscleTumor : Entity .phenotype := ⟨"HP:0034549", "Adrenal leiomyoma"⟩
def p_verrucae : Entity .phenotype := ⟨"HP:0200043", "Verrucae"⟩
def p_recurrentLowerRespiratoryTractInfections : Entity .phenotype := ⟨"HP:0002783", "Recurrent lower respiratory tract infections"⟩
def p_pneumocystisJiroveciiPneumonia : Entity .phenotype := ⟨"HP:0020102", "Pneumocystis jirovecii pneumonia"⟩
def p_fever : Entity .phenotype := ⟨"HP:0001945", "Fever"⟩

/-! ## Genes -/

def g_itk : Entity .gene := ⟨"HGNC:6171", "ITK"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "Biallelic ITK Loss of Function", target := .activity s_biallelicITKLossOfFunction, curie := s_biallelicITKLossOfFunction.curie,
    grounding := .term, annotations := [{ slot := "genes", curie := "hgnc:6171", label := "ITK", modifier := "LOSS_OF_FUNCTION" }, { slot := "molecular_functions", curie := "GO:0004715", label := "non-membrane spanning protein tyrosine kinase activity", modifier := "DECREASED" }] },
  { name := "Defective TCR-Induced Calcium Mobilization", target := .phenotype s_defectiveTCRInducedCalciumMobilization, curie := s_defectiveTCRInducedCalciumMobilization.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000624", label := "CD4-positive, alpha-beta T cell" }, { slot := "biological_processes", curie := "GO:0050852", label := "T cell receptor signaling pathway", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0051209", label := "release of sequestered calcium ion into cytosol", modifier := "DECREASED" }] },
  { name := "Invariant NKT Cell Deficiency", target := .process s_invariantNKTCellDeficiency, curie := s_invariantNKTCellDeficiency.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000921", label := "type I NK T cell" }, { slot := "biological_processes", curie := "GO:0001865", label := "NK T cell differentiation", modifier := "DECREASED" }] },
  { name := "Impaired T-Cell Control of EBV", target := .phenotype s_impairedTCellControlOfEBV, curie := s_impairedTCellControlOfEBV.curie,
    grounding := .noTerm, annotations := [{ slot := "cell_types", curie := "CL:0000625", label := "CD8-positive, alpha-beta T cell" }] },
  { name := "EBV-Driven B-Cell Lymphoproliferation", target := .process s_ebvDrivenBCellLymphoproliferation, curie := s_ebvDrivenBCellLymphoproliferation.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000236", label := "B cell" }, { slot := "biological_processes", curie := "GO:0042100", label := "B cell proliferation", modifier := "INCREASED" }] },
  { name := "Impaired T-Cell IFN-gamma Production", target := .process s_impairedTCellIFNGammaProduction, curie := s_impairedTCellIFNGammaProduction.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000624", label := "CD4-positive, alpha-beta T cell" }, { slot := "biological_processes", curie := "GO:0032609", label := "type II interferon production", modifier := "DECREASED" }] },
  { name := "Defective TCR-Driven Fas Ligand Upregulation", target := .phenotype s_defectiveTCRDrivenFasLigandUpregulation, curie := s_defectiveTCRDrivenFasLigandUpregulation.curie,
    grounding := .relatedTerm, annotations := [{ slot := "cell_types", curie := "CL:0000084", label := "T cell" }, { slot := "biological_processes", curie := "GO:0006924", label := "activation-induced cell death of T cells" }] }
]

def links : List UnsignedLink := [
  { id := "biallelicITKLossOfFunction__defectiveTCRInducedCalciumMobilization", agent := s_biallelicITKLossOfFunction, target := .phenotype s_defectiveTCRInducedCalciumMobilization, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 22289921, polarity := .supports, snippet := "Human wild-type (wt) ITK, but none of the mutants, was able to rescue defective calcium flux in murine Itk(-/-) T cells." }] },
  { id := "defectiveTCRInducedCalciumMobilization__invariantNKTCellDeficiency", agent := s_defectiveTCRInducedCalciumMobilization, target := .process s_invariantNKTCellDeficiency, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 25061172, polarity := .supports, snippet := "Consistent with previous findings in mouse7 and human,8-11 flow cytometry indicated an absence of iNKT-cells (Figure 1D), illustrating that the absence of iNKT-cells is a primary phenotype of ITK deficiency." },
      { pmid := 18292523, polarity := .supports, snippet := "We find, as has been reported previously, that Itk-/- mice have reduced numbers of NKT cells with a predominantly immature phenotype." }] },
  { id := "defectiveTCRInducedCalciumMobilization__decreasedCD4TCellCount", agent := s_defectiveTCRInducedCalciumMobilization, target := .phenotype p_decreasedCD4TCellCount, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 25339095, polarity := .supports, snippet := "Itk −/− mice have decreased CD4 T cell numbers in the thymus and periphery [26]." },
      { pmid := 25061172, polarity := .supports, snippet := "Although CD4 lymphopenia has already been described in other ITK-deficient patients suffering from lymphoproliferative disease,9,11 we here show that combined immunodeficiency with CD4 deficiency can be the predominant disease manifestation." }] },
  { id := "defectiveTCRInducedCalciumMobilization__impairedTCellControlOfEBV", agent := s_defectiveTCRInducedCalciumMobilization, target := .phenotype s_impairedTCellControlOfEBV, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 26056787, polarity := .supports, snippet := "ITK-mutated T cells cause a defective antiviral immune response and the resulting immune dysregulation can lead to EBV-associated polyclonal hyperplasia with subsequent outgrowth of neoplastic B-cell clones" }] },
  { id := "defectiveTCRInducedCalciumMobilization__impairedTCellIFNGammaProduction", agent := s_defectiveTCRInducedCalciumMobilization, target := .process s_impairedTCellIFNGammaProduction, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 36326697, polarity := .supports, snippet := "Moreover, the patients' T lymphocytes secrete small amounts of IFN-γ in response to TCR crosslinking, mitogens, or forced synapse formation with autologous B lymphocytes." }] },
  { id := "defectiveTCRInducedCalciumMobilization__defectiveTCRDrivenFasLigandUpregulation", agent := s_defectiveTCRInducedCalciumMobilization, target := .phenotype s_defectiveTCRDrivenFasLigandUpregulation, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 32628964, polarity := .supports, snippet := "FasL upregulation was significantly reduced in the patient’s T cells compared to control following anti-CD3+anti-CD28 activation, but not PMA/IO stimulation (Fig 1K)." }] },
  { id := "invariantNKTCellDeficiency__impairedTCellControlOfEBV", agent := s_invariantNKTCellDeficiency, target := .phenotype s_impairedTCellControlOfEBV, targetKind := .step, linkType := "UNKNOWN",
    candidates := [
      { pmid := 25339095, polarity := .supports, snippet := "hence a critical role has been postulated for NKT cells in the response to EBV infection" },
      { pmid := 29867957, polarity := .refutes, snippet := "Furthermore, there are disorders with a global lack of NKT cells, in which individuals are rather susceptible to Mycobacteria, but not to EBV infection (16)." }] },
  { id := "impairedTCellControlOfEBV__persistentEBVViremia", agent := s_impairedTCellControlOfEBV, target := .phenotype p_persistentEBVViremia, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 32628964, polarity := .supports, snippet := "To date, all reported 20 patients with ITK deficiency have presented with Epstein Barr virus (EBV) related complications, including EBV driven B-cell lymphoproliferative disease and EBV-associated malignancies, because of inability to clear the virus and persistent EBV viremia3–6." }] },
  { id := "impairedTCellControlOfEBV__ebvDrivenBCellLymphoproliferation", agent := s_impairedTCellControlOfEBV, target := .process s_ebvDrivenBCellLymphoproliferation, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 22487848, polarity := .supports, snippet := "the inability to control Epstein-Barr virus (EBV) infection leading to EBV-associated lymphoproliferative disorders of B cell origin" }] },
  { id := "impairedTCellControlOfEBV__hemophagocytosis", agent := s_impairedTCellControlOfEBV, target := .phenotype p_hemophagocytosis, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 26056787, polarity := .supports, snippet := "A germline mutation in interleukin-2-inducible T-cell kinase (ITK) is described in individuals manifesting B-cell LPDs, cHL, and hemophagocytic syndromes following Epstein-Barr virus (EBV) infection." }] },
  { id := "impairedTCellControlOfEBV__ebvAssociatedSmoothMuscleTumor", agent := s_impairedTCellControlOfEBV, target := .phenotype p_ebvAssociatedSmoothMuscleTumor, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 42132280, polarity := .supports, snippet := "Histopathology and immunohistochemistry confirmed bilateral adrenal leiomyomas, and EBV in situ hybridization demonstrated EBV infection within tumor cells despite negative blood EBV serology, indicating tissue-restricted viral persistence." }] },
  { id := "ebvDrivenBCellLymphoproliferation__lymphoproliferativeDisorder", agent := s_ebvDrivenBCellLymphoproliferation, target := .phenotype p_lymphoproliferativeDisorder, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 25728094, polarity := .supports, snippet := "We found polymorphic and borderline polymorphic to monomorphic B-cell lymphoproliferations with variable contents in large cells (five cases)" }] },
  { id := "ebvDrivenBCellLymphoproliferation__hodgkinLymphoma", agent := s_ebvDrivenBCellLymphoproliferation, target := .phenotype p_hodgkinLymphoma, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 26056787, polarity := .supports, snippet := "the resulting immune dysregulation can lead to EBV-associated polyclonal hyperplasia with subsequent outgrowth of neoplastic B-cell clones, which in some instances may progress to LPDs, including cHL." }] },
  { id := "ebvDrivenBCellLymphoproliferation__bCellLymphoma", agent := s_ebvDrivenBCellLymphoproliferation, target := .phenotype p_bCellLymphoma, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 29867957, polarity := .supports, snippet := "Thirteen patients presented either with HL or with EBV-driven B cell lymphoproliferative disease (in some cases developing to Hodgkin or large B cell lymphoma), only two showed a classical non-HL histology." }] },
  { id := "ebvDrivenBCellLymphoproliferation__pulmonaryNodule", agent := s_ebvDrivenBCellLymphoproliferation, target := .phenotype p_pulmonaryNodule, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 22487848, polarity := .supports, snippet := "Transbronchial lung biopsy showed nonmalignant polyclonal B cell proliferation." }] },
  { id := "ebvDrivenBCellLymphoproliferation__lymphadenopathy", agent := s_ebvDrivenBCellLymphoproliferation, target := .phenotype p_lymphadenopathy, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:538963"] },
  { id := "ebvDrivenBCellLymphoproliferation__hepatosplenomegaly", agent := s_ebvDrivenBCellLymphoproliferation, target := .phenotype p_hepatosplenomegaly, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:538963"] },
  { id := "impairedTCellIFNGammaProduction__tuberculosisInfection", agent := s_impairedTCellIFNGammaProduction, target := .phenotype p_tuberculosisInfection, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 36326697, polarity := .supports, snippet := "Inherited ITK deficiency undermines the development and function of various IFN-γ-producing T cell subsets, thereby underlying TB." }] },
  { id := "defectiveTCRDrivenFasLigandUpregulation__autoimmunity", agent := s_defectiveTCRDrivenFasLigandUpregulation, target := .phenotype p_autoimmunity, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 32628964, polarity := .supports, snippet := "failure to upregulate TCR-driven FasL expression likely contributed to the development ALPS in our patient." }] }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0013081", "lymphoproliferative syndrome 1"⟩
  source := "DisMech Lymphoproliferative_Syndrome_1.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_combinedImmunodeficiency, p_decreasedCD4TCellCount, p_persistentEBVViremia, p_decreasedCirculatingImmunoglobulinConcentration, p_lymphoproliferativeDisorder, p_hodgkinLymphoma, p_bCellLymphoma, p_pulmonaryNodule, p_lymphadenopathy, p_hepatosplenomegaly, p_hemophagocytosis, p_autoimmunity, p_autoimmuneHemolyticAnemia, p_tuberculosisInfection, p_ebvAssociatedSmoothMuscleTumor, p_verrucae, p_recurrentLowerRespiratoryTractInfections, p_pneumocystisJiroveciiPneumonia, p_fever]
  genes := [g_itk]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.stepsWith .relatedTerm,
    skeleton.sharedIds, skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==
  (7, 4, 1, 1, 0, 1, 0, 19, 0, 1)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (19, 7, 12, 0, 0, 20, 2)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.LymphoproliferativeSyndrome1
