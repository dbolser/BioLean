import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `Rheumatoid_Arthritis.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.RheumatoidArthritis
open BioLean.Disease

/-! ## Steps -/

def s_autoimmuneResponse : Entity .phenotype := ⟨"BIOLEAN:rheumatoid_arthritis.autoimmune_response", "Autoimmune Response"⟩
def s_inflammatoryCytokineProduction : Entity .process := (⟨"GO:0001816", "cytokine production"⟩ : Entity .process).inCtx { anatomy := some (⟨"UBERON:0002018", "synovial membrane of synovial joint"⟩ : Entity .anatomy) }
def s_inflammatoryInducedHypoxicMicroenvironment : Entity .process := (⟨"GO:0001666", "response to hypoxia"⟩ : Entity .process).inCtx { anatomy := some (⟨"UBERON:0002018", "synovial membrane of synovial joint"⟩ : Entity .anatomy) }
def s_glycolyticReprogrammingOfInflammatoryCells : Entity .process := (⟨"GO:0006096", "glycolytic process"⟩ : Entity .process).inCtx { anatomy := some (⟨"UBERON:0002018", "synovial membrane of synovial joint"⟩ : Entity .anatomy) }
def s_lactateMediatedSignalingAndEpigeneticModification : Entity .phenotype := ⟨"BIOLEAN:rheumatoid_arthritis.lactate_mediated_signaling_and_epigenetic_modification", "Lactate-Mediated Signaling and Epigenetic Modification"⟩
def s_synovialHyperplasia : Entity .phenotype := ⟨"BIOLEAN:rheumatoid_arthritis.synovial_hyperplasia", "Synovial Hyperplasia"⟩
def s_cartilageAndBoneDestruction : Entity .phenotype := ⟨"BIOLEAN:rheumatoid_arthritis.cartilage_and_bone_destruction", "Cartilage and Bone Destruction"⟩
def s_jakSTATSignaling : Entity .process := (⟨"GO:0019221", "cytokine-mediated signaling pathway"⟩ : Entity .process).inCtx { anatomy := some (⟨"UBERON:0002018", "synovial membrane of synovial joint"⟩ : Entity .anatomy) }
def s_nfBActivation : Entity .phenotype := ⟨"BIOLEAN:rheumatoid_arthritis.nf_b_activation", "NF-κB Activation"⟩
def s_neutrophilExtracellularTrapFormation : Entity .process := (⟨"GO:0006955", "immune response"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0000775", "neutrophil"⟩ : Entity .cellType) }
def s_bCellAndPlasmaCellResponses : Entity .phenotype := ⟨"BIOLEAN:rheumatoid_arthritis.b_cell_and_plasma_cell_responses", "B Cell and Plasma Cell Responses"⟩
def s_mucosalOriginsAndDysbiosis : Entity .phenotype := ⟨"BIOLEAN:rheumatoid_arthritis.mucosal_origins_and_dysbiosis", "Mucosal Origins and Dysbiosis"⟩
def s_periodontalNeutrophilHypercitrullinationByLeukotoxinA : Entity .function := (⟨"GO:0004668", "protein-arginine deiminase activity"⟩ : Entity .function).inCtx { anatomy := some (⟨"UBERON:0003343", "mucosa of oral region"⟩ : Entity .anatomy), cellType := some (⟨"CL:0000775", "neutrophil"⟩ : Entity .cellType) }
def s_epigeneticDysregulationOfTCellFunction : Entity .phenotype := ⟨"BIOLEAN:rheumatoid_arthritis.epigenetic_dysregulation_of_t_cell_function", "Epigenetic Dysregulation of T Cell Function"⟩
def s_synovialCellularHeterogeneity : Entity .process := (⟨"GO:0002366", "leukocyte activation involved in immune response"⟩ : Entity .process).inCtx { anatomy := some (⟨"UBERON:0002018", "synovial membrane of synovial joint"⟩ : Entity .anatomy) }
def s_centrallyMediatedPainAndCentralSensitization : Entity .phenotype := ⟨"BIOLEAN:rheumatoid_arthritis.centrally_mediated_pain_and_central_sensitization", "Centrally Mediated Pain and Central Sensitization"⟩

/-! ## Symptoms and other link targets -/

def p_symmetricPolyarthritis : Entity .phenotype := ⟨"HP:0040311", "Symmetric polyarthritis"⟩
def p_morningStiffness : Entity .phenotype := ⟨"HP:0005197", "Generalized morning stiffness"⟩
def p_fatigue : Entity .phenotype := ⟨"HP:0012378", "Fatigue"⟩
def p_rheumatoidNodules : Entity .phenotype := ⟨"HP:6000418", "Rheumatoid nodule"⟩
def p_interstitialLungDisease : Entity .phenotype := ⟨"HP:0006530", "Abnormal pulmonary interstitial morphology"⟩
def p_boutonniereDeformity : Entity .phenotype := ⟨"BIOLEAN:rheumatoid_arthritis.symptom.boutonniere_deformity", "Boutonniere Deformity"⟩
def p_swanNeckDeformity : Entity .phenotype := ⟨"HP:0006150", "Swan neck-like deformities of the fingers"⟩
def p_siccaSyndrome : Entity .phenotype := ⟨"HP:0001097", "Keratoconjunctivitis sicca"⟩
def p_scleritis : Entity .phenotype := ⟨"HP:0100532", "Scleritis"⟩
def p_pericarditis : Entity .phenotype := ⟨"HP:0001701", "Pericarditis"⟩
def p_feltySSyndrome : Entity .phenotype := ⟨"BIOLEAN:rheumatoid_arthritis.symptom.felty_s_syndrome", "Felty's Syndrome"⟩
def p_jointDeformity : Entity .phenotype := ⟨"HP:0001367", "Abnormal joint morphology"⟩
def p_reducedMobility : Entity .phenotype := ⟨"HP:0001288", "Gait disturbance"⟩
def p_jointSwelling : Entity .phenotype := ⟨"HP:0001386", "Joint swelling"⟩
def p_erosiveArthritis : Entity .phenotype := ⟨"HP:0001369", "Arthritis"⟩
def p_tenosynovitis : Entity .phenotype := ⟨"HP:6001438", "Tenosynovitis"⟩
def p_flexionContracture : Entity .phenotype := ⟨"HP:0001371", "Flexion contracture"⟩
def p_cervicalSpineInstability : Entity .phenotype := ⟨"HP:0003467", "Atlantoaxial instability"⟩
def p_muscleWeakness : Entity .phenotype := ⟨"HP:0001324", "Muscle weakness"⟩
def p_osteoporosis : Entity .phenotype := ⟨"HP:0000939", "Osteoporosis"⟩
def p_anemiaOfChronicDisease : Entity .phenotype := ⟨"HP:0001903", "Anemia"⟩
def p_carpalTunnelSyndrome : Entity .phenotype := ⟨"HP:0012181", "Entrapment neuropathy"⟩
def p_peripheralNeuropathy : Entity .phenotype := ⟨"HP:0009830", "Peripheral neuropathy"⟩
def p_vasculitis : Entity .phenotype := ⟨"HP:0002633", "Vasculitis"⟩
def p_episcleritis : Entity .phenotype := ⟨"HP:0100534", "Episcleritis"⟩
def p_pleuralEffusion : Entity .phenotype := ⟨"HP:0002202", "Pleural effusion"⟩
def p_raynaudPhenomenon : Entity .phenotype := ⟨"HP:0030880", "Raynaud phenomenon"⟩
def p_lymphadenopathy : Entity .phenotype := ⟨"HP:0002716", "Lymphadenopathy"⟩
def p_acceleratedAtherosclerosis : Entity .phenotype := ⟨"HP:0004943", "Accelerated atherosclerosis"⟩
def p_myocardialInfarction : Entity .phenotype := ⟨"HP:0001658", "Myocardial infarction"⟩
def p_interstitialPneumonitis : Entity .phenotype := ⟨"HP:0006515", "Interstitial pneumonitis"⟩
def p_pleuritis : Entity .phenotype := ⟨"HP:0002102", "Pleuritis"⟩

/-! ## Genes -/

def g_hlaDRB1 : Entity .gene := ⟨"HGNC:4948", "HLA-DRB1"⟩
def g_ptpn22 : Entity .gene := ⟨"HGNC:9652", "PTPN22"⟩
def g_stat4 : Entity .gene := ⟨"HGNC:11365", "STAT4"⟩
def g_ctla4 : Entity .gene := ⟨"HGNC:2505", "CTLA4"⟩
def g_padi4 : Entity .gene := ⟨"HGNC:18368", "PADI4"⟩
def g_padi2 : Entity .gene := ⟨"HGNC:18341", "PADI2"⟩
def g_tnf : Entity .gene := ⟨"HGNC:11892", "TNF"⟩
def g_il6r : Entity .gene := ⟨"HGNC:6019", "IL6R"⟩
def g_tyk2 : Entity .gene := ⟨"HGNC:12440", "TYK2"⟩
def g_bach2 : Entity .gene := ⟨"HGNC:14078", "BACH2"⟩
def g_tnfaip3 : Entity .gene := ⟨"HGNC:11896", "TNFAIP3"⟩
def g_stat3 : Entity .gene := ⟨"HGNC:11364", "STAT3"⟩
def g_il10 : Entity .gene := ⟨"HGNC:5962", "IL10"⟩
def g_cd28 : Entity .gene := ⟨"HGNC:1653", "CD28"⟩
def g_egr2 : Entity .gene := ⟨"HGNC:3239", "EGR2"⟩
def g_ets1 : Entity .gene := ⟨"HGNC:3488", "ETS1"⟩
def g_irf4 : Entity .gene := ⟨"HGNC:6119", "IRF4"⟩
def g_irf8 : Entity .gene := ⟨"HGNC:5358", "IRF8"⟩
def g_satb1 : Entity .gene := ⟨"HGNC:10541", "SATB1"⟩
def g_ikzf1 : Entity .gene := ⟨"HGNC:13176", "IKZF1"⟩
def g_rel : Entity .gene := ⟨"HGNC:9954", "REL"⟩
def g_prdm1 : Entity .gene := ⟨"HGNC:9346", "PRDM1"⟩
def g_il21r : Entity .gene := ⟨"HGNC:6006", "IL21R"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "Autoimmune Response", target := .phenotype s_autoimmuneResponse, curie := s_autoimmuneResponse.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000899", label := "T-helper 17 cell" }, { slot := "biological_processes", curie := "GO:0072538", label := "T-helper 17 type immune response" }, { slot := "biological_processes", curie := "GO:0006954", label := "inflammatory response" }, { slot := "genes", curie := "hgnc:4948", label := "HLA-DRB1" }, { slot := "genes", curie := "hgnc:9652", label := "PTPN22" }, { slot := "genes", curie := "hgnc:2505", label := "CTLA4" }, { slot := "genes", curie := "hgnc:1653", label := "CD28" }] },
  { name := "Inflammatory Cytokine Production", target := .process s_inflammatoryCytokineProduction, curie := s_inflammatoryCytokineProduction.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0001816", label := "cytokine production" }, { slot := "locations", curie := "UBERON:0002018", label := "synovial membrane of synovial joint" }, { slot := "genes", curie := "hgnc:11892", label := "TNF" }] },
  { name := "Inflammatory-Induced Hypoxic Microenvironment", target := .process s_inflammatoryInducedHypoxicMicroenvironment, curie := s_inflammatoryInducedHypoxicMicroenvironment.curie,
    grounding := .term, annotations := [{ slot := "locations", curie := "UBERON:0002018", label := "synovial membrane of synovial joint" }, { slot := "biological_processes", curie := "GO:0001666", label := "response to hypoxia" }, { slot := "cell_types", curie := "CL:0000235", label := "macrophage" }, { slot := "cell_types", curie := "CL:0000084", label := "T cell" }] },
  { name := "Glycolytic Reprogramming of Inflammatory Cells", target := .process s_glycolyticReprogrammingOfInflammatoryCells, curie := s_glycolyticReprogrammingOfInflammatoryCells.curie,
    grounding := .term, annotations := [{ slot := "locations", curie := "UBERON:0002018", label := "synovial membrane of synovial joint" }, { slot := "biological_processes", curie := "GO:0006096", label := "glycolytic process" }, { slot := "cell_types", curie := "CL:0000235", label := "macrophage" }, { slot := "cell_types", curie := "CL:0000057", label := "fibroblast" }, { slot := "cell_types", curie := "CL:0000899", label := "T-helper 17 cell" }] },
  { name := "Lactate-Mediated Signaling and Epigenetic Modification", target := .phenotype s_lactateMediatedSignalingAndEpigeneticModification, curie := s_lactateMediatedSignalingAndEpigeneticModification.curie,
    grounding := .severalTerms, annotations := [{ slot := "locations", curie := "UBERON:0002018", label := "synovial membrane of synovial joint" }, { slot := "biological_processes", curie := "GO:0040029", label := "epigenetic regulation of gene expression" }, { slot := "biological_processes", curie := "GO:0018205", label := "peptidyl-lysine modification" }, { slot := "biological_processes", curie := "GO:0001816", label := "cytokine production" }, { slot := "cell_types", curie := "CL:0000235", label := "macrophage" }, { slot := "cell_types", curie := "CL:0000057", label := "fibroblast" }] },
  { name := "Synovial Hyperplasia", target := .phenotype s_synovialHyperplasia, curie := s_synovialHyperplasia.curie,
    grounding := .noTerm, annotations := [{ slot := "cell_types", curie := "CL:0000214", label := "synovial cell" }, { slot := "cell_types", curie := "CL:0000235", label := "macrophage" }, { slot := "locations", curie := "UBERON:0002018", label := "synovial membrane of synovial joint" }] },
  { name := "Cartilage and Bone Destruction", target := .phenotype s_cartilageAndBoneDestruction, curie := s_cartilageAndBoneDestruction.curie,
    grounding := .noTerm, annotations := [{ slot := "locations", curie := "UBERON:0002217", label := "synovial joint" }, { slot := "locations", curie := "UBERON:0010996", label := "articular cartilage of joint" }] },
  { name := "JAK/STAT Signaling", target := .process s_jakSTATSignaling, curie := s_jakSTATSignaling.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0019221", label := "cytokine-mediated signaling pathway" }, { slot := "cell_types", curie := "CL:0000057", label := "fibroblast" }, { slot := "cell_types", curie := "CL:0000235", label := "macrophage" }, { slot := "locations", curie := "UBERON:0002018", label := "synovial membrane of synovial joint" }, { slot := "genes", curie := "hgnc:11365", label := "STAT4" }, { slot := "genes", curie := "hgnc:6019", label := "IL6R" }, { slot := "genes", curie := "hgnc:12440", label := "TYK2" }, { slot := "genes", curie := "hgnc:11364", label := "STAT3" }] },
  { name := "NF-κB Activation", target := .phenotype s_nfBActivation, curie := s_nfBActivation.curie,
    grounding := .severalTerms, annotations := [{ slot := "biological_processes", curie := "GO:0006955", label := "immune response" }, { slot := "biological_processes", curie := "GO:0001816", label := "cytokine production" }, { slot := "cell_types", curie := "CL:0000057", label := "fibroblast" }, { slot := "cell_types", curie := "CL:0000235", label := "macrophage" }, { slot := "genes", curie := "hgnc:11896", label := "TNFAIP3" }, { slot := "genes", curie := "hgnc:9954", label := "REL" }] },
  { name := "Neutrophil Extracellular Trap Formation", target := .process s_neutrophilExtracellularTrapFormation, curie := s_neutrophilExtracellularTrapFormation.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000775", label := "neutrophil" }, { slot := "biological_processes", curie := "GO:0006955", label := "immune response" }, { slot := "genes", curie := "hgnc:18368", label := "PADI4" }] },
  { name := "B Cell and Plasma Cell Responses", target := .phenotype s_bCellAndPlasmaCellResponses, curie := s_bCellAndPlasmaCellResponses.curie,
    grounding := .noTerm, annotations := [{ slot := "cell_types", curie := "CL:0000236", label := "B cell" }, { slot := "cell_types", curie := "CL:0000786", label := "plasma cell" }, { slot := "locations", curie := "UBERON:0002018", label := "synovial membrane of synovial joint" }, { slot := "genes", curie := "hgnc:9346", label := "PRDM1" }] },
  { name := "Mucosal Origins and Dysbiosis", target := .phenotype s_mucosalOriginsAndDysbiosis, curie := s_mucosalOriginsAndDysbiosis.curie,
    grounding := .noTerm, annotations := [{ slot := "locations", curie := "UBERON:0004785", label := "respiratory system mucosa" }, { slot := "locations", curie := "UBERON:0003343", label := "mucosa of oral region" }, { slot := "locations", curie := "UBERON:0001242", label := "intestinal mucosa" }, { slot := "genes", curie := "hgnc:18341", label := "PADI2" }] },
  { name := "Periodontal Neutrophil Hypercitrullination by Leukotoxin A", target := .activity s_periodontalNeutrophilHypercitrullinationByLeukotoxinA, curie := s_periodontalNeutrophilHypercitrullinationByLeukotoxinA.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000775", label := "neutrophil" }, { slot := "molecular_functions", curie := "GO:0004668", label := "protein-arginine deiminase activity", modifier := "GAIN_OF_FUNCTION" }, { slot := "locations", curie := "UBERON:0003343", label := "mucosa of oral region" }] },
  { name := "Epigenetic Dysregulation of T Cell Function", target := .phenotype s_epigeneticDysregulationOfTCellFunction, curie := s_epigeneticDysregulationOfTCellFunction.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000899", label := "T-helper 17 cell" }, { slot := "cell_types", curie := "CL:0000492", label := "CD4-positive helper T cell" }, { slot := "biological_processes", curie := "GO:0006338", label := "chromatin remodeling" }, { slot := "biological_processes", curie := "GO:0040029", label := "epigenetic regulation of gene expression" }, { slot := "biological_processes", curie := "GO:0030217", label := "T cell differentiation" }, { slot := "genes", curie := "hgnc:10541", label := "SATB1" }] },
  { name := "Synovial Cellular Heterogeneity", target := .process s_synovialCellularHeterogeneity, curie := s_synovialCellularHeterogeneity.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000214", label := "synovial cell" }, { slot := "cell_types", curie := "CL:0000235", label := "macrophage" }, { slot := "cell_types", curie := "CL:0000084", label := "T cell" }, { slot := "biological_processes", curie := "GO:0002366", label := "leukocyte activation involved in immune response" }, { slot := "locations", curie := "UBERON:0002018", label := "synovial membrane of synovial joint" }] },
  { name := "Centrally Mediated Pain and Central Sensitization", target := .phenotype s_centrallyMediatedPainAndCentralSensitization, curie := s_centrallyMediatedPainAndCentralSensitization.curie,
    grounding := .severalTerms, annotations := [{ slot := "biological_processes", curie := "GO:0048265", label := "response to pain", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0007268", label := "chemical synaptic transmission", modifier := "DYSREGULATED" }, { slot := "cell_types", curie := "CL:0005000", label := "spinal cord interneuron" }, { slot := "cell_types", curie := "CL:0000129", label := "microglial cell" }, { slot := "locations", curie := "UBERON:0001017", label := "central nervous system" }] }
]

def links : List UnsignedLink := [
  { id := "inflammatoryCytokineProduction__centrallyMediatedPainAndCentralSensitization", agent := s_inflammatoryCytokineProduction, target := .phenotype s_centrallyMediatedPainAndCentralSensitization, targetKind := .step },
  { id := "inflammatoryInducedHypoxicMicroenvironment__glycolyticReprogrammingOfInflammatoryCells", agent := s_inflammatoryInducedHypoxicMicroenvironment, target := .process s_glycolyticReprogrammingOfInflammatoryCells, targetKind := .step, linkType := "DIRECT" },
  { id := "glycolyticReprogrammingOfInflammatoryCells__inflammatoryCytokineProduction", agent := s_glycolyticReprogrammingOfInflammatoryCells, target := .process s_inflammatoryCytokineProduction, targetKind := .step, linkType := "DIRECT" },
  { id := "glycolyticReprogrammingOfInflammatoryCells__lactateMediatedSignalingAndEpigeneticModification", agent := s_glycolyticReprogrammingOfInflammatoryCells, target := .phenotype s_lactateMediatedSignalingAndEpigeneticModification, targetKind := .step, linkType := "DIRECT" },
  { id := "lactateMediatedSignalingAndEpigeneticModification__synovialHyperplasia", agent := s_lactateMediatedSignalingAndEpigeneticModification, target := .phenotype s_synovialHyperplasia, targetKind := .step, linkType := "DIRECT" },
  { id := "lactateMediatedSignalingAndEpigeneticModification__cartilageAndBoneDestruction", agent := s_lactateMediatedSignalingAndEpigeneticModification, target := .phenotype s_cartilageAndBoneDestruction, targetKind := .step, linkType := "DIRECT" },
  { id := "synovialHyperplasia__cartilageAndBoneDestruction", agent := s_synovialHyperplasia, target := .phenotype s_cartilageAndBoneDestruction, targetKind := .step,
    candidates := [
      { pmid := 32071294, polarity := .supports, snippet := "Rheumatoid arthritis (RA) is a chronic autoimmune disease characterized by synovial hyperplasia, pannus formation, and cartilage and bone destruction." }] },
  { id := "mucosalOriginsAndDysbiosis__periodontalNeutrophilHypercitrullinationByLeukotoxinA", agent := s_mucosalOriginsAndDysbiosis, target := .activity s_periodontalNeutrophilHypercitrullinationByLeukotoxinA, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 27974664, polarity := .supports, snippet := "The common occurrence of periodontal dysbiosis in RA suggests that oral pathogens may trigger the production of disease-specific autoantibodies and arthritis in susceptible individuals." }] },
  { id := "periodontalNeutrophilHypercitrullinationByLeukotoxinA__neutrophilExtracellularTrapFormation", agent := s_periodontalNeutrophilHypercitrullinationByLeukotoxinA, target := .process s_neutrophilExtracellularTrapFormation, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 27974664, polarity := .supports, snippet := "Moreover, LtxA induced changes in neutrophil morphology mimicking extracellular trap formation, thereby releasing the hypercitrullinated cargo." },
      { pmid := 27974664, polarity := .refutes, snippet := "Whereas the inhibitor of NET formation diphenyleneiodonium (DPI) decreased histone H3 citrullination during both phorbol 12-myristate 13-acetate (PMA)- and lipopolysaccharide (LPS)-induced NETosis, LtxA-induced hypercitrullination was unaffected by DPI" }] },
  { id := "periodontalNeutrophilHypercitrullinationByLeukotoxinA__bCellAndPlasmaCellResponses", agent := s_periodontalNeutrophilHypercitrullinationByLeukotoxinA, target := .phenotype s_bCellAndPlasmaCellResponses, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 27974664, polarity := .supports, snippet := "Exposure to leukotoxic Aa strains was confirmed in patients with RA and was associated with both anticitrullinated protein antibodies and rheumatoid factor." }] },
  { id := "epigeneticDysregulationOfTCellFunction__autoimmuneResponse", agent := s_epigeneticDysregulationOfTCellFunction, target := .phenotype s_autoimmuneResponse, targetKind := .step },
  { id := "synovialCellularHeterogeneity__cartilageAndBoneDestruction", agent := s_synovialCellularHeterogeneity, target := .phenotype s_cartilageAndBoneDestruction, targetKind := .step }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0008383", "rheumatoid arthritis"⟩
  source := "DisMech Rheumatoid_Arthritis.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_symmetricPolyarthritis, p_morningStiffness, p_fatigue, p_rheumatoidNodules, p_interstitialLungDisease, p_boutonniereDeformity, p_swanNeckDeformity, p_siccaSyndrome, p_scleritis, p_pericarditis, p_feltySSyndrome, p_jointDeformity, p_reducedMobility, p_jointSwelling, p_erosiveArthritis, p_tenosynovitis, p_flexionContracture, p_cervicalSpineInstability, p_muscleWeakness, p_osteoporosis, p_anemiaOfChronicDisease, p_carpalTunnelSyndrome, p_peripheralNeuropathy, p_vasculitis, p_episcleritis, p_pleuralEffusion, p_raynaudPhenomenon, p_lymphadenopathy, p_acceleratedAtherosclerosis, p_myocardialInfarction, p_interstitialPneumonitis, p_pleuritis]
  genes := [g_hlaDRB1, g_ptpn22, g_stat4, g_ctla4, g_padi4, g_padi2, g_tnf, g_il6r, g_tyk2, g_bach2, g_tnfaip3, g_stat3, g_il10, g_cd28, g_egr2, g_ets1, g_irf4, g_irf8, g_satb1, g_ikzf1, g_rel, g_prdm1, g_il21r]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.sharedIds,
    skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==
  (16, 7, 4, 5, 0, 0, 32, 2, 23)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (12, 12, 0, 0, 0, 5, 8)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.RheumatoidArthritis
