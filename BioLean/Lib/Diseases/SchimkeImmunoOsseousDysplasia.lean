import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `Schimke_Immuno-osseous_Dysplasia.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.SchimkeImmunoOsseousDysplasia
open BioLean.Disease

/-! ## Steps -/

def s_smarcal1AnnealingHelicaseDeficiency : Entity .function := ⟨"GO:0036310", "ATP-dependent DNA/DNA annealing activity"⟩
def s_replicationStressAndGenomeInstability : Entity .phenotype := ⟨"BIOLEAN:schimke_immuno_osseous_dysplasia.replication_stress_and_genome_instability", "Replication Stress and Genome Instability"⟩
def s_impairedChondrogenesis : Entity .phenotype := ⟨"BIOLEAN:schimke_immuno_osseous_dysplasia.impaired_chondrogenesis", "Impaired Chondrogenesis"⟩
def s_podocyteInjuryAndGlomerulosclerosis : Entity .phenotype := ⟨"BIOLEAN:schimke_immuno_osseous_dysplasia.podocyte_injury_and_glomerulosclerosis", "Podocyte Injury and Glomerulosclerosis"⟩
def s_thymicTCellDevelopmentFailure : Entity .phenotype := ⟨"BIOLEAN:schimke_immuno_osseous_dysplasia.thymic_t_cell_development_failure", "Thymic T-cell Development Failure"⟩
def s_defectiveElastogenesisAndPrematureArteriosclerosis : Entity .process := (⟨"GO:0048251", "elastic fiber assembly"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0000192", "smooth muscle cell"⟩ : Entity .cellType) }

/-! ## Symptoms and other link targets -/

def p_disproportionateShortStature : Entity .phenotype := ⟨"HP:0003521", "Disproportionate short-trunk short stature"⟩
def p_spondyloepiphysealDysplasia : Entity .phenotype := ⟨"HP:0002655", "Spondyloepiphyseal dysplasia"⟩
def p_intrauterineGrowthRetardation : Entity .phenotype := ⟨"HP:0001511", "Intrauterine growth retardation"⟩
def p_steroidResistantNephroticSyndrome : Entity .phenotype := ⟨"HP:0012588", "Steroid-resistant nephrotic syndrome"⟩
def p_focalSegmentalGlomerulosclerosis : Entity .phenotype := ⟨"HP:0000097", "Focal segmental glomerulosclerosis"⟩
def p_proteinuria : Entity .phenotype := ⟨"HP:0000093", "Proteinuria"⟩
def p_endStageRenalDisease : Entity .phenotype := ⟨"HP:0003774", "Stage 5 chronic kidney disease"⟩
def p_tCellLymphopenia : Entity .phenotype := ⟨"HP:0005403", "Decreased total T cell count"⟩
def p_recurrentInfections : Entity .phenotype := ⟨"HP:0002719", "Recurrent infections"⟩
def p_cerebralIschemicEvents : Entity .phenotype := ⟨"HP:0002637", "Cerebral ischemia"⟩
def p_prematureAtherosclerosis : Entity .phenotype := ⟨"HP:0002621", "Atherosclerosis"⟩
def p_hyperpigmentedMacules : Entity .phenotype := ⟨"HP:0001034", "Hypermelanotic macule"⟩
def p_characteristicFacies : Entity .phenotype := ⟨"HP:0001999", "Abnormal facial shape"⟩
def p_sparseHair : Entity .phenotype := ⟨"HP:0008070", "Sparse hair"⟩
def p_hypothyroidism : Entity .phenotype := ⟨"HP:0000821", "Hypothyroidism"⟩
def p_boneMarrowFailure : Entity .phenotype := ⟨"HP:0005528", "Bone marrow hypocellularity"⟩
def p_thrombocytopenia : Entity .phenotype := ⟨"HP:0001873", "Thrombocytopenia"⟩
def p_nonHodgkinLymphoma : Entity .phenotype := ⟨"HP:0012539", "Non-Hodgkin lymphoma"⟩
def p_migraineLikeHeadaches : Entity .phenotype := ⟨"HP:0002076", "Migraine"⟩

/-! ## Genes -/

def g_smarcal1 : Entity .gene := ⟨"HGNC:11102", "SMARCAL1"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "SMARCAL1 Annealing Helicase Deficiency", target := .activity s_smarcal1AnnealingHelicaseDeficiency, curie := s_smarcal1AnnealingHelicaseDeficiency.curie,
    grounding := .term, annotations := [{ slot := "molecular_functions", curie := "GO:0036310", label := "ATP-dependent DNA/DNA annealing activity", modifier := "DECREASED" }] },
  { name := "Replication Stress and Genome Instability", target := .phenotype s_replicationStressAndGenomeInstability, curie := s_replicationStressAndGenomeInstability.curie,
    grounding := .severalTerms, annotations := [{ slot := "biological_processes", curie := "GO:0031297", label := "replication fork processing", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0006974", label := "DNA damage response", modifier := "INCREASED" }] },
  { name := "Impaired Chondrogenesis", target := .phenotype s_impairedChondrogenesis, curie := s_impairedChondrogenesis.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000138", label := "chondrocyte" }, { slot := "biological_processes", curie := "GO:0035988", label := "chondrocyte proliferation", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0051216", label := "cartilage development", modifier := "DECREASED" }] },
  { name := "Podocyte Injury and Glomerulosclerosis", target := .phenotype s_podocyteInjuryAndGlomerulosclerosis, curie := s_podocyteInjuryAndGlomerulosclerosis.curie,
    grounding := .noTerm, annotations := [{ slot := "cell_types", curie := "CL:0000653", label := "podocyte" }] },
  { name := "Thymic T-cell Development Failure", target := .phenotype s_thymicTCellDevelopmentFailure, curie := s_thymicTCellDevelopmentFailure.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000084", label := "T cell" }, { slot := "cell_types", curie := "CL:0000893", label := "thymocyte" }, { slot := "biological_processes", curie := "GO:0033077", label := "T cell differentiation in thymus", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0043029", label := "T cell homeostasis", modifier := "DECREASED" }] },
  { name := "Defective Elastogenesis and Premature Arteriosclerosis", target := .process s_defectiveElastogenesisAndPrematureArteriosclerosis, curie := s_defectiveElastogenesisAndPrematureArteriosclerosis.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000192", label := "smooth muscle cell" }, { slot := "biological_processes", curie := "GO:0048251", label := "elastic fiber assembly", modifier := "DECREASED" }] }
]

def links : List UnsignedLink := [
  { id := "smarcal1AnnealingHelicaseDeficiency__replicationStressAndGenomeInstability", agent := s_smarcal1AnnealingHelicaseDeficiency, target := .phenotype s_replicationStressAndGenomeInstability, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 19793861, polarity := .supports, snippet := "Thus, SMARCAL1 is a replication stress response protein, and the pleiotropic phenotypes of SIOD are at least partly due to defects in genome maintenance during DNA replication." }] },
  { id := "smarcal1AnnealingHelicaseDeficiency__defectiveElastogenesisAndPrematureArteriosclerosis", agent := s_smarcal1AnnealingHelicaseDeficiency, target := .process s_defectiveElastogenesisAndPrematureArteriosclerosis, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 22998683, polarity := .supports, snippet := "Consistent with a cell autonomous disorder, SMARCAL1 was expressed in arterial and lung tissue, and both the aorta and lung of SIOD patients had reduced expression of elastin and alterations in the expression of regulators of elastin gene expression." }] },
  { id := "replicationStressAndGenomeInstability__impairedChondrogenesis", agent := s_replicationStressAndGenomeInstability, target := .phenotype s_impairedChondrogenesis, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 22888040, polarity := .supports, snippet := "Also, CPT-11, etoposide, and HU caused decreased growth and loss of growth plate chondrocytes." }] },
  { id := "replicationStressAndGenomeInstability__podocyteInjuryAndGlomerulosclerosis", agent := s_replicationStressAndGenomeInstability, target := .phenotype s_podocyteInjuryAndGlomerulosclerosis, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 25319549, polarity := .supports, snippet := "Further, we suggest that disruptions in genomic integrity during fetal kidney development contribute to the pathogenesis of FSGS in SIOD patients." }] },
  { id := "replicationStressAndGenomeInstability__thymicTCellDevelopmentFailure", agent := s_replicationStressAndGenomeInstability, target := .phenotype s_thymicTCellDevelopmentFailure, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 39153074, polarity := .supports, snippet := "UV light irradiation caused a severe increase in the apoptosis of T cells" }] },
  { id := "replicationStressAndGenomeInstability__nonHodgkinLymphoma", agent := s_replicationStressAndGenomeInstability, target := .phenotype p_nonHodgkinLymphoma, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 22888040, polarity := .supports, snippet := "Among 71 SIOD patients, three had non-Hodgkin lymphoma (NHL) and one had osteosarcoma." }] },
  { id := "impairedChondrogenesis__spondyloepiphysealDysplasia", agent := s_impairedChondrogenesis, target := .phenotype p_spondyloepiphysealDysplasia, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 20013129, polarity := .supports, snippet := "We found that patients with SMARCAL1 mutations have a spondyloepiphyseal dysplasia (SED) essentially limited to the spine, pelvis, capital femoral epiphyses, and possibly the sella turcica, whereas the hands and other long bones are basically normal." }] },
  { id := "impairedChondrogenesis__disproportionateShortStature", agent := s_impairedChondrogenesis, target := .phenotype p_disproportionateShortStature, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 20013129, polarity := .supports, snippet := "the spondyloepiphyseal dysplasias (SEDs) are characterized by primary involvement of the vertebrae and proximal epiphyseal centers resulting in a short-trunk disproportionate dwarfism" }] },
  { id := "podocyteInjuryAndGlomerulosclerosis__focalSegmentalGlomerulosclerosis", agent := s_podocyteInjuryAndGlomerulosclerosis, target := .phenotype p_focalSegmentalGlomerulosclerosis, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 25319549, polarity := .supports, snippet := "Our analysis of SIOD patient renal biopsies demonstrates the tip and collapsing variants of focal segmental glomerulosclerosis (FSGS)." }] },
  { id := "podocyteInjuryAndGlomerulosclerosis__steroidResistantNephroticSyndrome", agent := s_podocyteInjuryAndGlomerulosclerosis, target := .phenotype p_steroidResistantNephroticSyndrome, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 18785907, polarity := .supports, snippet := "The main clinical findings are spondyloepiphyseal dysplasia with disproportionate growth restriction, defective cellular immunity, and steroid-resistant nephrotic syndrome secondary to biopsy proven FSGS leading to ESRF." }] },
  { id := "podocyteInjuryAndGlomerulosclerosis__endStageRenalDisease", agent := s_podocyteInjuryAndGlomerulosclerosis, target := .phenotype p_endStageRenalDisease, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 20301550, polarity := .supports, snippet := "Nearly all affected individuals have progressive steroid-resistant nephropathy, usually developing within five years of the diagnosis of growth failure and terminating with end-stage renal disease." }] },
  { id := "thymicTCellDevelopmentFailure__tCellLymphopenia", agent := s_thymicTCellDevelopmentFailure, target := .phenotype p_tCellLymphopenia, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 39153074, polarity := .supports, snippet := "Its hallmarks are severe hypogammaglobulinemia requiring immunoglobulin substitution, as well as impaired function of the thymus resulting in overall T cell lymphopenia" }] },
  { id := "thymicTCellDevelopmentFailure__recurrentInfections", agent := s_thymicTCellDevelopmentFailure, target := .phenotype p_recurrentInfections, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 26499378, polarity := .supports, snippet := "Although recurrent infection, due to T-cell deficiency, is a leading cause of morbidity and mortality, the etiology of the T-cell immunodeficiency is unclear." }] },
  { id := "defectiveElastogenesisAndPrematureArteriosclerosis__prematureAtherosclerosis", agent := s_defectiveElastogenesisAndPrematureArteriosclerosis, target := .phenotype p_prematureAtherosclerosis, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 22998683, polarity := .supports, snippet := "Thirty-two of 63 patients had signs of arteriosclerosis and 3 of 51 had signs of emphysema." }] },
  { id := "defectiveElastogenesisAndPrematureArteriosclerosis__cerebralIschemicEvents", agent := s_defectiveElastogenesisAndPrematureArteriosclerosis, target := .phenotype p_cerebralIschemicEvents, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 16840568, polarity := .supports, snippet := "As predicted by the clinical course, T cell deficiency in peripheral lymphoid organs, defective chondrogenesis, focal segmental glomerulosclerosis, cerebral ischaemic lesions and premature atherosclerosis were identified." }] }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0009458", "Schimke immuno-osseous dysplasia"⟩
  source := "DisMech Schimke_Immuno-osseous_Dysplasia.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_disproportionateShortStature, p_spondyloepiphysealDysplasia, p_intrauterineGrowthRetardation, p_steroidResistantNephroticSyndrome, p_focalSegmentalGlomerulosclerosis, p_proteinuria, p_endStageRenalDisease, p_tCellLymphopenia, p_recurrentInfections, p_cerebralIschemicEvents, p_prematureAtherosclerosis, p_hyperpigmentedMacules, p_characteristicFacies, p_sparseHair, p_hypothyroidism, p_boneMarrowFailure, p_thrombocytopenia, p_nonHodgkinLymphoma, p_migraineLikeHeadaches]
  genes := [g_smarcal1]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.stepsWith .relatedTerm,
    skeleton.sharedIds, skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==
  (6, 2, 1, 3, 0, 0, 0, 19, 0, 1)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (15, 5, 10, 0, 0, 15, 0)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.SchimkeImmunoOsseousDysplasia
