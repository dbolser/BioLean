import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `Tuberculosis.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.Tuberculosis
open BioLean.Disease

/-! ## Steps -/

def s_phagocytosis : Entity .phenotype := ⟨"BIOLEAN:tuberculosis.phagocytosis", "Phagocytosis"⟩
def s_gbp4MediatedAutophagyDependentTBRestriction : Entity .phenotype := ⟨"BIOLEAN:tuberculosis.gbp4_mediated_autophagy_dependent_tb_restriction", "GBP4-Mediated Autophagy-Dependent TB Restriction"⟩
def s_granulomaFormation : Entity .phenotype := ⟨"BIOLEAN:tuberculosis.granuloma_formation", "Granuloma Formation"⟩
def s_neutrophilActivationAndNETosis : Entity .phenotype := ⟨"BIOLEAN:tuberculosis.neutrophil_activation_and_netosis", "Neutrophil Activation and NETosis"⟩
def s_tissueDamage : Entity .phenotype := ⟨"BIOLEAN:tuberculosis.tissue_damage", "Tissue Damage"⟩
def s_extrapulmonaryDissemination : Entity .phenotype := ⟨"BIOLEAN:tuberculosis.extrapulmonary_dissemination", "Extrapulmonary Dissemination"⟩
def s_mononuclearPhagocyteTNFAndIL1Production : Entity .phenotype := ⟨"BIOLEAN:tuberculosis.mononuclear_phagocyte_tnf_and_il_1_production", "Mononuclear Phagocyte TNF and IL-1 Production"⟩
def s_systemicInflammatoryCytokineResponse : Entity .phenotype := ⟨"BIOLEAN:tuberculosis.systemic_inflammatory_cytokine_response", "Systemic Inflammatory Cytokine Response"⟩
def s_tuberculousPleuritis : Entity .phenotype := ⟨"BIOLEAN:tuberculosis.tuberculous_pleuritis", "Tuberculous Pleuritis"⟩
def s_tuberculousSpondylitis : Entity .phenotype := ⟨"BIOLEAN:tuberculosis.tuberculous_spondylitis", "Tuberculous Spondylitis"⟩
def s_drugResistanceMechanisms : Entity .phenotype := ⟨"BIOLEAN:tuberculosis.drug_resistance_mechanisms", "Drug Resistance Mechanisms"⟩
def s_rv0191MFSMediatedPyrazinamideEfflux : Entity .phenotype := ⟨"BIOLEAN:tuberculosis.rv0191_mfs_mediated_pyrazinamide_efflux", "Rv0191 MFS-Mediated Pyrazinamide Efflux"⟩
def s_immuneEvasion : Entity .phenotype := ⟨"BIOLEAN:tuberculosis.immune_evasion", "Immune Evasion"⟩

/-! ## Symptoms and other link targets -/

def p_chronicCough : Entity .phenotype := ⟨"HP:0034315", "Chronic cough"⟩
def p_fever : Entity .phenotype := ⟨"HP:0001945", "Fever"⟩
def p_nightSweats : Entity .phenotype := ⟨"HP:0030166", "Night sweats"⟩
def p_weightLoss : Entity .phenotype := ⟨"HP:0001824", "Weight loss"⟩
def p_hemoptysis : Entity .phenotype := ⟨"HP:0002105", "Hemoptysis"⟩
def p_chestPain : Entity .phenotype := ⟨"HP:0100749", "Chest pain"⟩
def p_dyspnea : Entity .phenotype := ⟨"HP:0002094", "Dyspnea"⟩
def p_fatigue : Entity .phenotype := ⟨"HP:0012378", "Fatigue"⟩
def p_backPain : Entity .phenotype := ⟨"HP:0003418", "Back pain"⟩
def p_lymphadenopathy : Entity .phenotype := ⟨"HP:0002716", "Lymphadenopathy"⟩

/-! ## Genes -/

def g_trem2 : Entity .gene := ⟨"HGNC:17761", "TREM2"⟩
def g_apoe : Entity .gene := ⟨"HGNC:613", "APOE"⟩
def g_npc2 : Entity .gene := ⟨"HGNC:14537", "NPC2"⟩
def g_plin2 : Entity .gene := ⟨"HGNC:248", "PLIN2"⟩
def g_lipa : Entity .gene := ⟨"HGNC:6617", "LIPA"⟩
def g_tbk1 : Entity .gene := ⟨"HGNC:11584", "TBK1"⟩
def g_irf3 : Entity .gene := ⟨"HGNC:6118", "IRF3"⟩
def g_gbp4 : Entity .gene := ⟨"HGNC:20480", "GBP4"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "Phagocytosis", target := .phenotype s_phagocytosis, curie := s_phagocytosis.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000235", label := "macrophage" }, { slot := "cell_types", curie := "CL:0000084", label := "T cell" }, { slot := "cell_types", curie := "CL:0000775", label := "neutrophil" }, { slot := "cell_types", curie := "CL:0000451", label := "dendritic cell" }, { slot := "biological_processes", curie := "GO:0060337", label := "type I interferon-mediated signaling pathway" }, { slot := "biological_processes", curie := "GO:0006914", label := "autophagy" }, { slot := "biological_processes", curie := "GO:0090382", label := "phagosome maturation" }] },
  { name := "GBP4-Mediated Autophagy-Dependent TB Restriction", target := .phenotype s_gbp4MediatedAutophagyDependentTBRestriction, curie := s_gbp4MediatedAutophagyDependentTBRestriction.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000235", label := "macrophage" }, { slot := "biological_processes", curie := "GO:0060337", label := "type I interferon-mediated signaling pathway", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0006914", label := "autophagy", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0090382", label := "phagosome maturation", modifier := "INCREASED" }] },
  { name := "Granuloma Formation", target := .phenotype s_granulomaFormation, curie := s_granulomaFormation.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000235", label := "macrophage" }, { slot := "cell_types", curie := "CL:0000084", label := "T cell" }, { slot := "biological_processes", curie := "GO:0006629", label := "lipid metabolic process" }, { slot := "biological_processes", curie := "GO:0030301", label := "cholesterol transport" }, { slot := "biological_processes", curie := "GO:0006954", label := "inflammatory response" }, { slot := "locations", curie := "UBERON:0002048", label := "lung" }] },
  { name := "Neutrophil Activation and NETosis", target := .phenotype s_neutrophilActivationAndNETosis, curie := s_neutrophilActivationAndNETosis.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000775", label := "neutrophil" }, { slot := "biological_processes", curie := "GO:0043312", label := "neutrophil degranulation" }, { slot := "biological_processes", curie := "GO:0140645", label := "neutrophil extracellular trap formation" }, { slot := "locations", curie := "UBERON:0002048", label := "lung" }] },
  { name := "Tissue Damage", target := .phenotype s_tissueDamage, curie := s_tissueDamage.curie,
    grounding := .noTerm, annotations := [{ slot := "locations", curie := "UBERON:0002048", label := "lung" }] },
  { name := "Extrapulmonary Dissemination", target := .phenotype s_extrapulmonaryDissemination, curie := s_extrapulmonaryDissemination.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Mononuclear Phagocyte TNF and IL-1 Production", target := .phenotype s_mononuclearPhagocyteTNFAndIL1Production, curie := s_mononuclearPhagocyteTNFAndIL1Production.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000576", label := "monocyte" }, { slot := "cell_types", curie := "CL:0000235", label := "macrophage" }, { slot := "biological_processes", curie := "GO:0032640", label := "tumor necrosis factor production", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0032612", label := "interleukin-1 production", modifier := "INCREASED" }] },
  { name := "Systemic Inflammatory Cytokine Response", target := .phenotype s_systemicInflammatoryCytokineResponse, curie := s_systemicInflammatoryCytokineResponse.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Tuberculous Pleuritis", target := .phenotype s_tuberculousPleuritis, curie := s_tuberculousPleuritis.curie,
    grounding := .noTerm, annotations := [{ slot := "locations", curie := "UBERON:0000977", label := "pleura" }] },
  { name := "Tuberculous Spondylitis", target := .phenotype s_tuberculousSpondylitis, curie := s_tuberculousSpondylitis.curie,
    grounding := .noTerm, annotations := [{ slot := "locations", curie := "UBERON:0001130", label := "vertebral column" }] },
  { name := "Drug Resistance Mechanisms", target := .phenotype s_drugResistanceMechanisms, curie := s_drugResistanceMechanisms.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Rv0191 MFS-Mediated Pyrazinamide Efflux", target := .phenotype s_rv0191MFSMediatedPyrazinamideEfflux, curie := s_rv0191MFSMediatedPyrazinamideEfflux.curie,
    grounding := .severalTerms, annotations := [{ slot := "molecular_functions", curie := "GO:0042910", label := "xenobiotic transmembrane transporter activity" }, { slot := "biological_processes", curie := "GO:0006855", label := "xenobiotic transmembrane transport" }] },
  { name := "Immune Evasion", target := .phenotype s_immuneEvasion, curie := s_immuneEvasion.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000235", label := "macrophage" }, { slot := "cell_types", curie := "CL:0000084", label := "T cell" }, { slot := "biological_processes", curie := "GO:0060337", label := "type I interferon-mediated signaling pathway" }, { slot := "biological_processes", curie := "GO:0002250", label := "adaptive immune response" }] }
]

def links : List UnsignedLink := [
  { id := "phagocytosis__gbp4MediatedAutophagyDependentTBRestriction", agent := s_phagocytosis, target := .phenotype s_gbp4MediatedAutophagyDependentTBRestriction, targetKind := .step,
    candidates := [
      { pmid := 42501331, polarity := .supports, snippet := "Interferons (IFNs) are potent antimicrobial cytokines... guanylate-binding proteins (GBPs) are IFN-inducible" }] },
  { id := "phagocytosis__immuneEvasion", agent := s_phagocytosis, target := .phenotype s_immuneEvasion, targetKind := .step,
    candidates := [
      { pmid := 30306257, polarity := .supports, snippet := "can efficiently manipulate the macrophage at several levels, including modulation of the phagocytic pathway as well as interfering with a number of immune activation pathways that normally would lead to eradication of the internalized bacilli" }] },
  { id := "phagocytosis__granulomaFormation", agent := s_phagocytosis, target := .phenotype s_granulomaFormation, targetKind := .step },
  { id := "phagocytosis__mononuclearPhagocyteTNFAndIL1Production", agent := s_phagocytosis, target := .phenotype s_mononuclearPhagocyteTNFAndIL1Production, targetKind := .step,
    candidates := [
      { pmid := 2110362, polarity := .supports, snippet := "When stimulated by whole mycobacteria or various mycobacterial preparations, monocytes and macrophages produce the cytokines interleukin 1 and tumor necrosis factor" },
      { pmid := 2110362, polarity := .supports, snippet := "Fractions representing molecular weights of 46,000 and 20,000 consistently induced both interleukin 1 and tumor necrosis factor." }] },
  { id := "granulomaFormation__tissueDamage", agent := s_granulomaFormation, target := .phenotype s_tissueDamage, targetKind := .step,
    candidates := [
      { pmid := 26758178, polarity := .supports, snippet := "Adult or postprimary tuberculosis (TB) accounts for most TB cases. Its hallmark is pulmonary cavitation, which occurs as a result of necrosis in the lung in individuals with tuberculous pneumonia." }] },
  { id := "granulomaFormation__extrapulmonaryDissemination", agent := s_granulomaFormation, target := .phenotype s_extrapulmonaryDissemination, targetKind := .step,
    candidates := [
      { pmid := 27798613, polarity := .supports, snippet := "Phylogenetic analysis indicated that dissemination from the lungs to extrapulmonary sites was as frequent as between lung sites, supporting the idea of similar migration routes within and between organs, at least in subjects with HIV." }] },
  { id := "granulomaFormation__tuberculousPleuritis", agent := s_granulomaFormation, target := .phenotype s_tuberculousPleuritis, targetKind := .step,
    candidates := [
      { pmid := 12719023, polarity := .supports, snippet := "Tuberculosis is caused by the rupture of a pulmonary subpleural caseous focus, which releases mycobacterium into the pleural cavity, thereby triggering an immune response involving mainly macrophages, CD4+ T lymphocytes" }] },
  { id := "neutrophilActivationAndNETosis__tissueDamage", agent := s_neutrophilActivationAndNETosis, target := .phenotype s_tissueDamage, targetKind := .step },
  { id := "tissueDamage__drugResistanceMechanisms", agent := s_tissueDamage, target := .phenotype s_drugResistanceMechanisms, targetKind := .step,
    candidates := [
      { pmid := 32482293, polarity := .supports, snippet := "Cavitation is a dangerous consequence of pulmonary tuberculosis associated with poor outcomes, treatment relapse, higher transmission rates, and development of drug resistance." }] },
  { id := "tissueDamage__dyspnea", agent := s_tissueDamage, target := .phenotype p_dyspnea, targetKind := .symptom,
    candidates := [
      { pmid := 16136463, polarity := .supports, snippet := "lung remodeling (healed cavitation, fibrosis, and bronchiectasis) is a major cause of lung disability" }] },
  { id := "tissueDamage__hemoptysis", agent := s_tissueDamage, target := .phenotype p_hemoptysis, targetKind := .symptom,
    candidates := [
      { pmid := 34803557, polarity := .supports, snippet := "The causes of hemoptysis due to pulmonary tuberculosis are known to be Rasmussen aneurysm, in which the blood vessel wall adjacent to the lung cavity is thinned to form an aneurysm, or bleeding from the bronchial artery." }] },
  { id := "tissueDamage__chronicCough", agent := s_tissueDamage, target := .phenotype p_chronicCough, targetKind := .symptom,
    candidates := [
      { pmid := 29559307, polarity := .supports, snippet := "Cough frequency during treatment was twofold higher in participants with large cavity volumes (rate ratio [RR], 1.98; P = .01) and cavities located closer to the airway (RR, 2.44; P = .001)." }] },
  { id := "extrapulmonaryDissemination__lymphadenopathy", agent := s_extrapulmonaryDissemination, target := .phenotype p_lymphadenopathy, targetKind := .symptom,
    candidates := [
      { pmid := 32790739, polarity := .supports, snippet := "In preclinical models, successful TB vaccines appear to prevent spread of Mtb from the lungs to the lymph nodes." },
      { pmid := 32790739, polarity := .supports, snippet := "Mtb infection results in granuloma formation that disrupts and-if it becomes large enough-replaces the normal architecture of the lymph node that is vital to its function." }] },
  { id := "extrapulmonaryDissemination__tuberculousSpondylitis", agent := s_extrapulmonaryDissemination, target := .phenotype s_tuberculousSpondylitis, targetKind := .step,
    candidates := [
      { pmid := 15459785, polarity := .supports, snippet := "The spinal tuberculosis is a result of hematogenous dissemination from primary focus in the lungs or the lymph nodes." }] },
  { id := "mononuclearPhagocyteTNFAndIL1Production__systemicInflammatoryCytokineResponse", agent := s_mononuclearPhagocyteTNFAndIL1Production, target := .phenotype s_systemicInflammatoryCytokineResponse, targetKind := .step,
    candidates := [
      { pmid := 2110362, polarity := .supports, snippet := "monocytes and macrophages produce the cytokines interleukin 1 and tumor necrosis factor, which possess multiple functions, including immune induction, and may be responsible for the fever and cachexia prominent in tuberculosis" }] },
  { id := "systemicInflammatoryCytokineResponse__fever", agent := s_systemicInflammatoryCytokineResponse, target := .phenotype p_fever, targetKind := .symptom,
    candidates := [
      { pmid := 2387094, polarity := .supports, snippet := "PBMC from tuberculosis patients generated constitutively more TNF-alpha than did control PBMC. This production was significantly higher for patients with high-grade fever and cachexia." }] },
  { id := "systemicInflammatoryCytokineResponse__weightLoss", agent := s_systemicInflammatoryCytokineResponse, target := .phenotype p_weightLoss, targetKind := .symptom,
    candidates := [
      { pmid := 2387094, polarity := .supports, snippet := "PBMC from tuberculosis patients generated constitutively more TNF-alpha than did control PBMC. This production was significantly higher for patients with high-grade fever and cachexia." },
      { pmid := 10965207, polarity := .supports, snippet := "In conclusion, leptin and TNFalpha may be responsible for the weight loss in pulmonary tuberculosis patients, but their levels do not change with improvement in body weight with antituberculotic treatment." }] },
  { id := "tuberculousPleuritis__chestPain", agent := s_tuberculousPleuritis, target := .phenotype p_chestPain, targetKind := .symptom,
    candidates := [
      { pmid := 27499981, polarity := .supports, snippet := "TPE usually presents as an acute illness with fever, cough and pleuritic chest pain." }] },
  { id := "tuberculousSpondylitis__backPain", agent := s_tuberculousSpondylitis, target := .phenotype p_backPain, targetKind := .symptom,
    candidates := [
      { pmid := 24020048, polarity := .supports, snippet := "Clinically, it presents with constitutional symptoms, back pain, tenderness, paraplegia or paraparesis, and kyphotic or scoliotic deformities." }] },
  { id := "rv0191MFSMediatedPyrazinamideEfflux__drugResistanceMechanisms", agent := s_rv0191MFSMediatedPyrazinamideEfflux, target := .phenotype s_drugResistanceMechanisms, targetKind := .step,
    candidates := [
      { pmid := 42581305, polarity := .supports, snippet := "The observed structural dynamics suggest a plausible efflux pathway, allowing translocation of PZA from the cytoplasmic to the periplasmic side through the central tunnel, thereby suggesting a plausible mechanism of MFS-mediated drug resistance." }] }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0018076", "tuberculosis"⟩
  source := "DisMech Tuberculosis.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_chronicCough, p_fever, p_nightSweats, p_weightLoss, p_hemoptysis, p_chestPain, p_dyspnea, p_fatigue, p_backPain, p_lymphadenopathy]
  genes := [g_trem2, g_apoe, g_npc2, g_plin2, g_lipa, g_tbk1, g_irf3, g_gbp4]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.stepsWith .relatedTerm,
    skeleton.sharedIds, skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==
  (13, 0, 6, 7, 0, 0, 0, 10, 0, 8)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (20, 12, 8, 0, 0, 21, 2)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.Tuberculosis
