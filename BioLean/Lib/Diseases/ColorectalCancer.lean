import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `Colon_Adenocarcinoma.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.ColorectalCancer
open BioLean.Disease

/-! ## Steps -/

def s_adenomaCarcinomaSequence : Entity .phenotype := ⟨"BIOLEAN:colorectal_cancer.adenoma_carcinoma_sequence", "Adenoma-Carcinoma Sequence"⟩
def s_apcLossInIntestinalStemCells : Entity .phenotype := ⟨"BIOLEAN:colorectal_cancer.apc_loss_in_intestinal_stem_cells", "APC Loss in Intestinal Stem Cells"⟩
def s_gucy2cTumorSuppressiveAxisSilencing : Entity .process := ⟨"GO:0007168", "receptor guanylyl cyclase signaling pathway"⟩
def s_wntAndRASPathwayCooperation : Entity .phenotype := ⟨"BIOLEAN:colorectal_cancer.wnt_and_ras_pathway_cooperation", "WNT and RAS Pathway Cooperation"⟩
def s_liverTropismAndHepaticColonization : Entity .phenotype := ⟨"BIOLEAN:colorectal_cancer.liver_tropism_and_hepatic_colonization", "Liver Tropism and Hepatic Colonization"⟩
def s_emtLinkedInvasiveDissemination : Entity .phenotype := ⟨"BIOLEAN:colorectal_cancer.emt_linked_invasive_dissemination", "EMT-Linked Invasive Dissemination"⟩
def s_anoikisEscape : Entity .phenotype := ⟨"BIOLEAN:colorectal_cancer.anoikis_escape", "Anoikis Escape"⟩
def s_angiogenicRemodeling : Entity .process := ⟨"GO:0001525", "angiogenesis"⟩
def s_seedAndSoilMicroenvironmentSupport : Entity .process := ⟨"GO:0050777", "negative regulation of immune response"⟩
def s_pdlim4UpregulationAfterChemotherapy : Entity .phenotype := ⟨"BIOLEAN:colorectal_cancer.pdlim4_upregulation_after_chemotherapy", "PDLIM4 Upregulation After Chemotherapy"⟩
def s_pi3kAktMTORActivationUnderChemotherapeuticStress : Entity .process := ⟨"GO:0043491", "phosphatidylinositol 3-kinase/protein kinase B signal transduction"⟩
def s_sphingomyelinAccumulation : Entity .process := ⟨"GO:0006686", "sphingomyelin biosynthetic process"⟩
def s_chemoresistantCancerStemCellPhenotype : Entity .phenotype := ⟨"BIOLEAN:colorectal_cancer.chemoresistant_cancer_stem_cell_phenotype", "Chemoresistant Cancer Stem Cell Phenotype"⟩

/-! ## Symptoms and other link targets -/

def p_anemia : Entity .phenotype := ⟨"HP:0001903", "Anemia"⟩
def p_hematochezia : Entity .phenotype := ⟨"HP:0002573", "Hematochezia"⟩
def p_abdominalPain : Entity .phenotype := ⟨"HP:0002027", "Abdominal pain"⟩
def p_weightLoss : Entity .phenotype := ⟨"HP:0001824", "Weight loss"⟩
def p_fatigue : Entity .phenotype := ⟨"HP:0012378", "Fatigue"⟩
def p_jaundice : Entity .phenotype := ⟨"HP:0000952", "Jaundice"⟩

/-! ## Genes -/

def g_apc : Entity .gene := ⟨"HGNC:583", "APC"⟩
def g_kras : Entity .gene := ⟨"HGNC:6407", "KRAS"⟩
def g_braf : Entity .gene := ⟨"HGNC:1097", "BRAF"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "Adenoma-Carcinoma Sequence", target := .phenotype s_adenomaCarcinomaSequence, curie := s_adenomaCarcinomaSequence.curie,
    grounding := .noTerm, annotations := [] },
  { name := "APC Loss in Intestinal Stem Cells", target := .phenotype s_apcLossInIntestinalStemCells, curie := s_apcLossInIntestinalStemCells.curie,
    grounding := .noTerm, annotations := [] },
  { name := "GUCY2C Tumor-Suppressive Axis Silencing", target := .process s_gucy2cTumorSuppressiveAxisSilencing, curie := s_gucy2cTumorSuppressiveAxisSilencing.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0007168", label := "receptor guanylyl cyclase signaling pathway", modifier := "DECREASED" }] },
  { name := "WNT and RAS Pathway Cooperation", target := .phenotype s_wntAndRASPathwayCooperation, curie := s_wntAndRASPathwayCooperation.curie,
    grounding := .severalTerms, annotations := [{ slot := "biological_processes", curie := "GO:0016055", label := "Wnt signaling pathway", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0000165", label := "MAPK cascade", modifier := "INCREASED" }] },
  { name := "Liver Tropism and Hepatic Colonization", target := .phenotype s_liverTropismAndHepaticColonization, curie := s_liverTropismAndHepaticColonization.curie,
    grounding := .relatedTerm, annotations := [{ slot := "biological_processes", curie := "GO:0016477", label := "cell migration", modifier := "INCREASED" }] },
  { name := "EMT-Linked Invasive Dissemination", target := .phenotype s_emtLinkedInvasiveDissemination, curie := s_emtLinkedInvasiveDissemination.curie,
    grounding := .severalTerms, annotations := [{ slot := "biological_processes", curie := "GO:0001837", label := "epithelial to mesenchymal transition", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0030335", label := "positive regulation of cell migration", modifier := "INCREASED" }] },
  { name := "Anoikis Escape", target := .phenotype s_anoikisEscape, curie := s_anoikisEscape.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Angiogenic Remodeling", target := .process s_angiogenicRemodeling, curie := s_angiogenicRemodeling.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0001525", label := "angiogenesis", modifier := "INCREASED" }] },
  { name := "Seed-and-Soil Microenvironment Support", target := .process s_seedAndSoilMicroenvironmentSupport, curie := s_seedAndSoilMicroenvironmentSupport.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0050777", label := "negative regulation of immune response", modifier := "INCREASED" }] },
  { name := "PDLIM4 Upregulation After Chemotherapy", target := .phenotype s_pdlim4UpregulationAfterChemotherapy, curie := s_pdlim4UpregulationAfterChemotherapy.curie,
    grounding := .noTerm, annotations := [{ slot := "genes", curie := "hgnc:16501", label := "PDLIM4" }] },
  { name := "PI3K/Akt/mTOR Activation Under Chemotherapeutic Stress", target := .process s_pi3kAktMTORActivationUnderChemotherapeuticStress, curie := s_pi3kAktMTORActivationUnderChemotherapeuticStress.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0043491", label := "phosphatidylinositol 3-kinase/protein kinase B signal transduction", modifier := "INCREASED" }] },
  { name := "Sphingomyelin Accumulation", target := .process s_sphingomyelinAccumulation, curie := s_sphingomyelinAccumulation.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0006686", label := "sphingomyelin biosynthetic process", modifier := "INCREASED" }] },
  { name := "Chemoresistant Cancer Stem Cell Phenotype", target := .phenotype s_chemoresistantCancerStemCellPhenotype, curie := s_chemoresistantCancerStemCellPhenotype.curie,
    grounding := .severalTerms, annotations := [{ slot := "biological_processes", curie := "GO:0019827", label := "stem cell population maintenance", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0043066", label := "negative regulation of apoptotic process", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0042908", label := "xenobiotic transport", modifier := "INCREASED" }] }
]

def links : List UnsignedLink := [
  { id := "apcLossInIntestinalStemCells__wntAndRASPathwayCooperation", agent := s_apcLossInIntestinalStemCells, target := .phenotype s_wntAndRASPathwayCooperation, targetKind := .step },
  { id := "gucy2cTumorSuppressiveAxisSilencing__adenomaCarcinomaSequence", agent := s_gucy2cTumorSuppressiveAxisSilencing, target := .phenotype s_adenomaCarcinomaSequence, targetKind := .step },
  { id := "wntAndRASPathwayCooperation__emtLinkedInvasiveDissemination", agent := s_wntAndRASPathwayCooperation, target := .phenotype s_emtLinkedInvasiveDissemination, targetKind := .step },
  { id := "liverTropismAndHepaticColonization__seedAndSoilMicroenvironmentSupport", agent := s_liverTropismAndHepaticColonization, target := .process s_seedAndSoilMicroenvironmentSupport, targetKind := .step },
  { id := "liverTropismAndHepaticColonization__angiogenicRemodeling", agent := s_liverTropismAndHepaticColonization, target := .process s_angiogenicRemodeling, targetKind := .step },
  { id := "emtLinkedInvasiveDissemination__anoikisEscape", agent := s_emtLinkedInvasiveDissemination, target := .phenotype s_anoikisEscape, targetKind := .step },
  { id := "anoikisEscape__liverTropismAndHepaticColonization", agent := s_anoikisEscape, target := .phenotype s_liverTropismAndHepaticColonization, targetKind := .step },
  { id := "pdlim4UpregulationAfterChemotherapy__pi3kAktMTORActivationUnderChemotherapeuticStress", agent := s_pdlim4UpregulationAfterChemotherapy, target := .process s_pi3kAktMTORActivationUnderChemotherapeuticStress, targetKind := .step },
  { id := "pi3kAktMTORActivationUnderChemotherapeuticStress__sphingomyelinAccumulation", agent := s_pi3kAktMTORActivationUnderChemotherapeuticStress, target := .process s_sphingomyelinAccumulation, targetKind := .step },
  { id := "sphingomyelinAccumulation__chemoresistantCancerStemCellPhenotype", agent := s_sphingomyelinAccumulation, target := .phenotype s_chemoresistantCancerStemCellPhenotype, targetKind := .step }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0002271", "colon adenocarcinoma"⟩
  source := "DisMech Colon_Adenocarcinoma.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_anemia, p_hematochezia, p_abdominalPain, p_weightLoss, p_fatigue, p_jaundice]
  genes := [g_apc, g_kras, g_braf]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.stepsWith .relatedTerm,
    skeleton.sharedIds, skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==
  (13, 5, 4, 3, 0, 1, 0, 6, 0, 3)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (10, 10, 0, 0, 0, 0, 10)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.ColorectalCancer
