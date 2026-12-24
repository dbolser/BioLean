import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `Hyper-IgM_Syndrome_Type_1.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.HyperIgmSyndromeType1
open BioLean.Disease

/-! ## Steps -/

def s_lossOfFunctionalCD40LigandOnActivatedCD4TCells : Entity .phenotype := ⟨"BIOLEAN:hyper_igm_syndrome_type_1.loss_of_functional_cd40_ligand_on_activated_cd4_t_cells", "Loss of Functional CD40 Ligand on Activated CD4+ T Cells"⟩
def s_failedCD40EngagementOnBCells : Entity .process := (⟨"GO:0023035", "CD40 signaling pathway"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0000236", "B cell"⟩ : Entity .cellType) }
def s_defectiveImmunoglobulinClassSwitchRecombination : Entity .process := ⟨"GO:0045190", "isotype switching"⟩
def s_abortiveGerminalCenterReactionWithFollicularDendriticCellDepletion : Entity .process := ⟨"GO:0002467", "germinal center formation"⟩
def s_failedCD40DependentLicensingOfMacrophagesAndDendriticCells : Entity .phenotype := ⟨"BIOLEAN:hyper_igm_syndrome_type_1.failed_cd40_dependent_licensing_of_macrophages_and_dendritic_cells", "Failed CD40-Dependent Licensing of Macrophages and Dendritic Cells"⟩
def s_cryptosporidiumAssociatedBiliaryTractInjury : Entity .phenotype := ⟨"BIOLEAN:hyper_igm_syndrome_type_1.cryptosporidium_associated_biliary_tract_injury", "Cryptosporidium-Associated Biliary Tract Injury"⟩

/-! ## Symptoms and other link targets -/

def p_recurrentSinopulmonaryInfections : Entity .phenotype := ⟨"HP:0005425", "Recurrent sinopulmonary infections"⟩
def p_pneumocystisJiroveciiPneumonia : Entity .phenotype := ⟨"HP:0020102", "Pneumocystis jirovecii pneumonia"⟩
def p_chronicDiarrhea : Entity .phenotype := ⟨"HP:0002028", "Chronic diarrhea"⟩
def p_chronicNeutropenia : Entity .phenotype := ⟨"HP:0001875", "Decreased total neutrophil count"⟩
def p_oralUlcer : Entity .phenotype := ⟨"HP:0000155", "Oral ulcer"⟩
def p_sclerosingCholangitis : Entity .phenotype := ⟨"HP:0030991", "Sclerosing cholangitis"⟩
def p_liverDisease : Entity .phenotype := ⟨"HP:0001392", "Abnormality of the liver"⟩
def p_malignancy : Entity .phenotype := ⟨"HP:0002664", "Neoplasm"⟩
def p_decreasedCirculatingIgGConcentration : Entity .phenotype := ⟨"HP:0004315", "Decreased circulating IgG concentration"⟩
def p_decreasedCirculatingIgAConcentration : Entity .phenotype := ⟨"HP:0002720", "Decreased circulating IgA concentration"⟩
def p_increasedCirculatingIgMLevel : Entity .phenotype := ⟨"HP:0003496", "Increased circulating IgM level"⟩
def p_decreasedClassSwitchedMemoryBCellProportion : Entity .phenotype := ⟨"HP:0030388", "Decreased class-switched memory B cell proportion"⟩
def p_neurologicComplications : Entity .phenotype := ⟨"HP:0012638", "Abnormal nervous system physiology"⟩

/-! ## Genes -/

def g_cd40lg : Entity .gene := ⟨"HGNC:11935", "CD40LG"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "Loss of Functional CD40 Ligand on Activated CD4+ T Cells", target := .phenotype s_lossOfFunctionalCD40LigandOnActivatedCD4TCells, curie := s_lossOfFunctionalCD40LigandOnActivatedCD4TCells.curie,
    grounding := .noTerm, annotations := [{ slot := "gene", curie := "hgnc:11935", label := "CD40LG", modifier := "DECREASED" }, { slot := "cell_types", curie := "CL:0000896", label := "activated CD4-positive, alpha-beta T cell" }] },
  { name := "Failed CD40 Engagement on B Cells", target := .process s_failedCD40EngagementOnBCells, curie := s_failedCD40EngagementOnBCells.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000236", label := "B cell" }, { slot := "biological_processes", curie := "GO:0023035", label := "CD40 signaling pathway", modifier := "DECREASED" }] },
  { name := "Defective Immunoglobulin Class Switch Recombination", target := .process s_defectiveImmunoglobulinClassSwitchRecombination, curie := s_defectiveImmunoglobulinClassSwitchRecombination.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000236", label := "B cell" }, { slot := "cell_types", curie := "CL:0000972", label := "class switched memory B cell" }, { slot := "biological_processes", curie := "GO:0045190", label := "isotype switching", modifier := "DECREASED" }] },
  { name := "Abortive Germinal Center Reaction with Follicular Dendritic Cell Depletion", target := .process s_abortiveGerminalCenterReactionWithFollicularDendriticCellDepletion, curie := s_abortiveGerminalCenterReactionWithFollicularDendriticCellDepletion.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000442", label := "follicular dendritic cell" }, { slot := "cell_types", curie := "CL:0000236", label := "B cell" }, { slot := "biological_processes", curie := "GO:0002467", label := "germinal center formation", modifier := "DECREASED" }] },
  { name := "Failed CD40-Dependent Licensing of Macrophages and Dendritic Cells", target := .phenotype s_failedCD40DependentLicensingOfMacrophagesAndDendriticCells, curie := s_failedCD40DependentLicensingOfMacrophagesAndDendriticCells.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000235", label := "macrophage" }, { slot := "cell_types", curie := "CL:0000451", label := "dendritic cell" }, { slot := "biological_processes", curie := "GO:0042116", label := "macrophage activation", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0031295", label := "T cell costimulation", modifier := "DECREASED" }] },
  { name := "Cryptosporidium-Associated Biliary Tract Injury", target := .phenotype s_cryptosporidiumAssociatedBiliaryTractInjury, curie := s_cryptosporidiumAssociatedBiliaryTractInjury.curie,
    grounding := .noTerm, annotations := [{ slot := "locations", curie := "UBERON:0002394", label := "bile duct" }] }
]

def links : List UnsignedLink := [
  { id := "lossOfFunctionalCD40LigandOnActivatedCD4TCells__failedCD40EngagementOnBCells", agent := s_lossOfFunctionalCD40LigandOnActivatedCD4TCells, target := .process s_failedCD40EngagementOnBCells, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 7679206, polarity := .supports, snippet := "The resultant failure of TRAP to interact with CD40 on functionally intact B cells is responsible for the observed immunoglobulin isotype defect in HIGM1." }] },
  { id := "lossOfFunctionalCD40LigandOnActivatedCD4TCells__failedCD40DependentLicensingOfMacrophagesAndDendriticCells", agent := s_lossOfFunctionalCD40LigandOnActivatedCD4TCells, target := .phenotype s_failedCD40DependentLicensingOfMacrophagesAndDendriticCells, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 27554817, polarity := .supports, snippet := "Absence of CD40L impairs macrophage development and function." }] },
  { id := "lossOfFunctionalCD40LigandOnActivatedCD4TCells__chronicNeutropenia", agent := s_lossOfFunctionalCD40LigandOnActivatedCD4TCells, target := .phenotype p_chronicNeutropenia, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 20301576, polarity := .supports, snippet := "Neutropenia is common; thrombocytopenia and anemia are less commonly seen." }] },
  { id := "failedCD40EngagementOnBCells__defectiveImmunoglobulinClassSwitchRecombination", agent := s_failedCD40EngagementOnBCells, target := .process s_defectiveImmunoglobulinClassSwitchRecombination, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 7679206, polarity := .supports, snippet := "Crosslinking of CD40 on B cells induces, in the presence of lymphokines, immunoglobulin class switching from IgM to IgG, IgA or IgE." }] },
  { id := "failedCD40EngagementOnBCells__abortiveGerminalCenterReactionWithFollicularDendriticCellDepletion", agent := s_failedCD40EngagementOnBCells, target := .process s_abortiveGerminalCenterReactionWithFollicularDendriticCellDepletion, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 7539026, polarity := .supports, snippet := "these data support the idea that ineffective CD40/CD40L interactions determine both abortive germinal center cell reaction as well as severe depletion and phenotypical abnormalities of follicular dendritic cells, thus impairing the functional development of B follicles." }] },
  { id := "defectiveImmunoglobulinClassSwitchRecombination__decreasedCirculatingIgGConcentration", agent := s_defectiveImmunoglobulinClassSwitchRecombination, target := .phenotype p_decreasedCirculatingIgGConcentration, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 7679206, polarity := .supports, snippet := "X chromosome-linked immunodeficiency with hyper-IgM (HIGM1, MIM number 308230) is a rare disorder characterized by recurrent bacterial infections, very low or absent IgG, IgA and IgE, and normal to increased IgM and IgD serum levels." }] },
  { id := "defectiveImmunoglobulinClassSwitchRecombination__decreasedCirculatingIgAConcentration", agent := s_defectiveImmunoglobulinClassSwitchRecombination, target := .phenotype p_decreasedCirculatingIgAConcentration, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 7679801, polarity := .supports, snippet := "This disease is characterized by elevated concentrations of serum IgM and decreased amounts of all other isotypes." }] },
  { id := "defectiveImmunoglobulinClassSwitchRecombination__increasedCirculatingIgMLevel", agent := s_defectiveImmunoglobulinClassSwitchRecombination, target := .phenotype p_increasedCirculatingIgMLevel, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 7679801, polarity := .supports, snippet := "This disease is characterized by elevated concentrations of serum IgM and decreased amounts of all other isotypes." }] },
  { id := "defectiveImmunoglobulinClassSwitchRecombination__recurrentSinopulmonaryInfections", agent := s_defectiveImmunoglobulinClassSwitchRecombination, target := .phenotype p_recurrentSinopulmonaryInfections, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 20301576, polarity := .supports, snippet := "CD40 ligand deficiency usually presents in infancy with recurrent upper- and lower-respiratory tract bacterial infections" }] },
  { id := "abortiveGerminalCenterReactionWithFollicularDendriticCellDepletion__decreasedClassSwitchedMemoryBCellProportion", agent := s_abortiveGerminalCenterReactionWithFollicularDendriticCellDepletion, target := .phenotype p_decreasedClassSwitchedMemoryBCellProportion, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 20301576, polarity := .supports, snippet := "Total numbers of B cells are normal but there is a marked reduction of class-switched memory B cells." }] },
  { id := "failedCD40DependentLicensingOfMacrophagesAndDendriticCells__pneumocystisJiroveciiPneumonia", agent := s_failedCD40DependentLicensingOfMacrophagesAndDendriticCells, target := .phenotype p_pneumocystisJiroveciiPneumonia, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 20301576, polarity := .supports, snippet := "opportunistic infections including Pneumocystis jirovecii pneumonia" }] },
  { id := "failedCD40DependentLicensingOfMacrophagesAndDendriticCells__chronicDiarrhea", agent := s_failedCD40DependentLicensingOfMacrophagesAndDendriticCells, target := .phenotype p_chronicDiarrhea, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 9255191, polarity := .supports, snippet := "The marked prevalence of infections caused by intracellular pathogens suggests some degree of impairment of cell-mediated immunity." }] },
  { id := "failedCD40DependentLicensingOfMacrophagesAndDendriticCells__cryptosporidiumAssociatedBiliaryTractInjury", agent := s_failedCD40DependentLicensingOfMacrophagesAndDendriticCells, target := .phenotype s_cryptosporidiumAssociatedBiliaryTractInjury, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 9255191, polarity := .supports, snippet := "chronic diarrhea, and liver involvement (both often associated with Cryptosporidium infection) were common." }] },
  { id := "cryptosporidiumAssociatedBiliaryTractInjury__sclerosingCholangitis", agent := s_cryptosporidiumAssociatedBiliaryTractInjury, target := .phenotype p_sclerosingCholangitis, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 14663287, polarity := .supports, snippet := "Sclerosing cholangitis occurred in 5 patients and in 4 of these was associated with Cryptosporidium infection." }] },
  { id := "cryptosporidiumAssociatedBiliaryTractInjury__malignancy", agent := s_cryptosporidiumAssociatedBiliaryTractInjury, target := .phenotype p_malignancy, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 14663287, polarity := .supports, snippet := "2 of malignancy (both hepatocellular carcinoma)" }] },
  { id := "cryptosporidiumAssociatedBiliaryTractInjury__liverDisease", agent := s_cryptosporidiumAssociatedBiliaryTractInjury, target := .phenotype p_liverDisease, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 14663287, polarity := .supports, snippet := "Sclerosing cholangitis occurred in 5 patients and in 4 of these was associated with Cryptosporidium infection." }] }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0010626", "hyper-IgM syndrome type 1"⟩
  source := "DisMech Hyper-IgM_Syndrome_Type_1.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_recurrentSinopulmonaryInfections, p_pneumocystisJiroveciiPneumonia, p_chronicDiarrhea, p_chronicNeutropenia, p_oralUlcer, p_sclerosingCholangitis, p_liverDisease, p_malignancy, p_decreasedCirculatingIgGConcentration, p_decreasedCirculatingIgAConcentration, p_increasedCirculatingIgMLevel, p_decreasedClassSwitchedMemoryBCellProportion, p_neurologicComplications]
  genes := [g_cd40lg]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.stepsWith .relatedTerm,
    skeleton.sharedIds, skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==
  (6, 3, 2, 1, 0, 0, 0, 13, 0, 1)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (16, 5, 11, 0, 0, 16, 0)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.HyperIgmSyndromeType1
