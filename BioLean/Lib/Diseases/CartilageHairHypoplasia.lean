import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `Cartilage-Hair_Hypoplasia.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.CartilageHairHypoplasia
open BioLean.Disease

/-! ## Steps -/

def s_rmrpPromoterExpansion : Entity .phenotype := ⟨"BIOLEAN:cartilage_hair_hypoplasia.rmrp_promoter_expansion", "RMRP Promoter Expansion"⟩
def s_reducedRMRPTranscriptAbundance : Entity .phenotype := ⟨"BIOLEAN:cartilage_hair_hypoplasia.reduced_rmrp_transcript_abundance", "Reduced RMRP Transcript Abundance"⟩
def s_rmrpTranscribedRegionVariants : Entity .phenotype := ⟨"BIOLEAN:cartilage_hair_hypoplasia.rmrp_transcribed_region_variants", "RMRP Transcribed-Region Variants"⟩
def s_reducedIntactRNaseMRPComplex : Entity .phenotype := ⟨"BIOLEAN:cartilage_hair_hypoplasia.reduced_intact_rnase_mrp_complex", "Reduced Intact RNase MRP Complex"⟩
def s_rmrpNonCodingRNALossOfFunction : Entity .phenotype := ⟨"BIOLEAN:cartilage_hair_hypoplasia.rmrp_non_coding_rna_loss_of_function", "RMRP Non-Coding RNA Loss of Function"⟩
def s_impairedPreRRNAProcessing : Entity .process := ⟨"GO:0006364", "rRNA processing"⟩
def s_reducedCytosolicRibosomeAbundance : Entity .process := ⟨"GO:0042254", "ribosome biogenesis"⟩
def s_impairedRNaseMRPDependentMRNATurnover : Entity .phenotype := ⟨"BIOLEAN:cartilage_hair_hypoplasia.impaired_rnase_mrp_dependent_mrna_turnover", "Impaired RNase MRP-Dependent mRNA Turnover"⟩
def s_delayedG2ToMProgression : Entity .process := ⟨"GO:0000086", "G2/M transition of mitotic cell cycle"⟩
def s_impairedTelomereMaintenance : Entity .process := ⟨"GO:0000723", "telomere maintenance"⟩
def s_reducedRMRPDerivedSmallRNAAbundance : Entity .phenotype := ⟨"BIOLEAN:cartilage_hair_hypoplasia.reduced_rmrp_derived_small_rna_abundance", "Reduced RMRP-Derived Small RNA Abundance"⟩
def s_alteredSmallRNAMediatedGeneRegulation : Entity .phenotype := ⟨"BIOLEAN:cartilage_hair_hypoplasia.altered_small_rna_mediated_gene_regulation", "Altered Small RNA-Mediated Gene Regulation"⟩
def s_growthPlateChondrocyteDifferentiationFailure : Entity .phenotype := ⟨"BIOLEAN:cartilage_hair_hypoplasia.growth_plate_chondrocyte_differentiation_failure", "Growth Plate Chondrocyte Differentiation Failure"⟩
def s_impairedTLymphocyteProliferation : Entity .process := (⟨"GO:0042098", "T cell proliferation"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0000084", "T cell"⟩ : Entity .cellType) }
def s_reducedThymicTCellOutput : Entity .phenotype := ⟨"BIOLEAN:cartilage_hair_hypoplasia.reduced_thymic_t_cell_output", "Reduced Thymic T-Cell Output"⟩
def s_increasedActivationInducedTCellDeath : Entity .phenotype := ⟨"BIOLEAN:cartilage_hair_hypoplasia.increased_activation_induced_t_cell_death", "Increased Activation-Induced T-Cell Death"⟩
def s_cellularAndHumoralImmuneDysfunction : Entity .phenotype := ⟨"BIOLEAN:cartilage_hair_hypoplasia.cellular_and_humoral_immune_dysfunction", "Cellular and Humoral Immune Dysfunction"⟩
def s_multilineageBoneMarrowProgenitorFailure : Entity .process := (⟨"GO:0030218", "erythrocyte differentiation"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0000038", "erythroid progenitor cell"⟩ : Entity .cellType) }
def s_immuneDysregulationAndAutoimmunity : Entity .phenotype := ⟨"BIOLEAN:cartilage_hair_hypoplasia.immune_dysregulation_and_autoimmunity", "Immune Dysregulation and Autoimmunity"⟩
def s_malignancyPredisposition : Entity .phenotype := ⟨"BIOLEAN:cartilage_hair_hypoplasia.malignancy_predisposition", "Malignancy Predisposition"⟩
def s_chronicAirwayInjury : Entity .phenotype := ⟨"BIOLEAN:cartilage_hair_hypoplasia.chronic_airway_injury", "Chronic Airway Injury"⟩
def s_abnormalHairProduction : Entity .phenotype := ⟨"BIOLEAN:cartilage_hair_hypoplasia.abnormal_hair_production", "Abnormal Hair Production"⟩
def s_intestinalEnteropathy : Entity .phenotype := ⟨"BIOLEAN:cartilage_hair_hypoplasia.intestinal_enteropathy", "Intestinal Enteropathy"⟩
def s_entericAganglionosis : Entity .phenotype := ⟨"BIOLEAN:cartilage_hair_hypoplasia.enteric_aganglionosis", "Enteric Aganglionosis"⟩

/-! ## Symptoms and other link targets -/

def p_disproportionateShortLimbShortStature : Entity .phenotype := ⟨"HP:0008873", "Disproportionate short-limb short stature"⟩
def p_metaphysealChondrodysplasia : Entity .phenotype := ⟨"HP:0005871", "Metaphyseal chondrodysplasia"⟩
def p_jointHypermobility : Entity .phenotype := ⟨"HP:0001382", "Joint hypermobility"⟩
def p_limitedElbowExtension : Entity .phenotype := ⟨"HP:0001377", "Limited elbow extension"⟩
def p_genuVarum : Entity .phenotype := ⟨"HP:0002970", "Genu varum"⟩
def p_lumbarHyperlordosis : Entity .phenotype := ⟨"HP:0002938", "Lumbar hyperlordosis"⟩
def p_scoliosis : Entity .phenotype := ⟨"HP:0002650", "Scoliosis"⟩
def p_shortMetacarpal : Entity .phenotype := ⟨"HP:0010049", "Short metacarpal"⟩
def p_coxaVara : Entity .phenotype := ⟨"HP:0002812", "Coxa vara"⟩
def p_decreasedSpecificAntibodyResponseToVaccination : Entity .phenotype := ⟨"HP:0032140", "Decreased specific antibody response to vaccination"⟩
def p_decreasedTotalNeutrophilCount : Entity .phenotype := ⟨"HP:0001875", "Decreased total neutrophil count"⟩
def p_fineHair : Entity .phenotype := ⟨"HP:0002213", "Fine hair"⟩
def p_sparseHair : Entity .phenotype := ⟨"HP:0008070", "Sparse hair"⟩
def p_combinedImmunodeficiency : Entity .phenotype := ⟨"HP:0005387", "Combined immunodeficiency"⟩
def p_decreasedTotalTCellCount : Entity .phenotype := ⟨"HP:0005403", "Decreased total T cell count"⟩
def p_recurrentRespiratoryInfections : Entity .phenotype := ⟨"HP:0002205", "Recurrent respiratory infections"⟩
def p_recurrentPneumonia : Entity .phenotype := ⟨"HP:0006532", "Recurrent pneumonia"⟩
def p_bronchiectasis : Entity .phenotype := ⟨"HP:0002110", "Bronchiectasis"⟩
def p_anemia : Entity .phenotype := ⟨"HP:0001903", "Anemia"⟩
def p_macrocyticAnemia : Entity .phenotype := ⟨"HP:0001972", "Macrocytic anemia"⟩
def p_autoimmunity : Entity .phenotype := ⟨"HP:0002960", "Autoimmunity"⟩
def p_autoimmuneHemolyticAnemia : Entity .phenotype := ⟨"HP:0001890", "Autoimmune hemolytic anemia"⟩
def p_asthma : Entity .phenotype := ⟨"HP:0002099", "Asthma"⟩
def p_allergicRhinitis : Entity .phenotype := ⟨"HP:0003193", "Allergic rhinitis"⟩
def p_chronicDiarrhea : Entity .phenotype := ⟨"HP:0002028", "Chronic diarrhea"⟩
def p_aganglionicMegacolon : Entity .phenotype := ⟨"HP:0002251", "Aganglionic megacolon"⟩
def p_nonHodgkinLymphoma : Entity .phenotype := ⟨"HP:0012539", "Non-Hodgkin lymphoma"⟩
def p_basalCellCarcinoma : Entity .phenotype := ⟨"HP:0002671", "Basal cell carcinoma"⟩
def p_neoplasm : Entity .phenotype := ⟨"HP:0002664", "Neoplasm"⟩
def p_severeVaricellaZosterInfection : Entity .phenotype := ⟨"HP:0032170", "Severe varicella zoster infection"⟩
def p_shortTelomereLength : Entity .phenotype := ⟨"HP:0031413", "Short telomere length"⟩
def p_abnormalSpermatogenesis : Entity .phenotype := ⟨"HP:0008669", "Abnormal spermatogenesis"⟩
def p_arthralgia : Entity .phenotype := ⟨"HP:0002829", "Arthralgia"⟩
def p_neonatalRespiratoryInsufficiency : Entity .phenotype := ⟨"HP:0002093", "Respiratory insufficiency"⟩

/-! ## Genes -/

def g_rmrp : Entity .gene := ⟨"HGNC:10031", "RMRP"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "RMRP Promoter Expansion", target := .phenotype s_rmrpPromoterExpansion, curie := s_rmrpPromoterExpansion.curie,
    grounding := .noTerm, annotations := [{ slot := "genes", curie := "hgnc:10031", label := "RMRP" }] },
  { name := "Reduced RMRP Transcript Abundance", target := .phenotype s_reducedRMRPTranscriptAbundance, curie := s_reducedRMRPTranscriptAbundance.curie,
    grounding := .noTerm, annotations := [{ slot := "genes", curie := "hgnc:10031", label := "RMRP" }] },
  { name := "RMRP Transcribed-Region Variants", target := .phenotype s_rmrpTranscribedRegionVariants, curie := s_rmrpTranscribedRegionVariants.curie,
    grounding := .noTerm, annotations := [{ slot := "genes", curie := "hgnc:10031", label := "RMRP" }] },
  { name := "Reduced Intact RNase MRP Complex", target := .phenotype s_reducedIntactRNaseMRPComplex, curie := s_reducedIntactRNaseMRPComplex.curie,
    grounding := .noTerm, annotations := [{ slot := "genes", curie := "hgnc:10031", label := "RMRP" }] },
  { name := "RMRP Non-Coding RNA Loss of Function", target := .phenotype s_rmrpNonCodingRNALossOfFunction, curie := s_rmrpNonCodingRNALossOfFunction.curie,
    grounding := .noTerm, annotations := [{ slot := "genes", curie := "hgnc:10031", label := "RMRP" }] },
  { name := "Impaired Pre-rRNA Processing", target := .process s_impairedPreRRNAProcessing, curie := s_impairedPreRRNAProcessing.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0006364", label := "rRNA processing", modifier := "DECREASED" }] },
  { name := "Reduced Cytosolic Ribosome Abundance", target := .process s_reducedCytosolicRibosomeAbundance, curie := s_reducedCytosolicRibosomeAbundance.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0042254", label := "ribosome biogenesis", modifier := "DECREASED" }] },
  { name := "Impaired RNase MRP-Dependent mRNA Turnover", target := .phenotype s_impairedRNaseMRPDependentMRNATurnover, curie := s_impairedRNaseMRPDependentMRNATurnover.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Delayed G2-to-M Progression", target := .process s_delayedG2ToMProgression, curie := s_delayedG2ToMProgression.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0000086", label := "G2/M transition of mitotic cell cycle", modifier := "DECREASED" }] },
  { name := "Impaired Telomere Maintenance", target := .process s_impairedTelomereMaintenance, curie := s_impairedTelomereMaintenance.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0000723", label := "telomere maintenance", modifier := "DECREASED" }] },
  { name := "Reduced RMRP-Derived Small RNA Abundance", target := .phenotype s_reducedRMRPDerivedSmallRNAAbundance, curie := s_reducedRMRPDerivedSmallRNAAbundance.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Altered Small RNA-Mediated Gene Regulation", target := .phenotype s_alteredSmallRNAMediatedGeneRegulation, curie := s_alteredSmallRNAMediatedGeneRegulation.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Growth Plate Chondrocyte Differentiation Failure", target := .phenotype s_growthPlateChondrocyteDifferentiationFailure, curie := s_growthPlateChondrocyteDifferentiationFailure.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000138", label := "chondrocyte" }, { slot := "biological_processes", curie := "GO:0002062", label := "chondrocyte differentiation", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0003415", label := "chondrocyte hypertrophy", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0001958", label := "endochondral ossification", modifier := "DECREASED" }] },
  { name := "Impaired T-Lymphocyte Proliferation", target := .process s_impairedTLymphocyteProliferation, curie := s_impairedTLymphocyteProliferation.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000084", label := "T cell" }, { slot := "biological_processes", curie := "GO:0042098", label := "T cell proliferation", modifier := "DECREASED" }] },
  { name := "Reduced Thymic T-Cell Output", target := .phenotype s_reducedThymicTCellOutput, curie := s_reducedThymicTCellOutput.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Increased Activation-Induced T-Cell Death", target := .phenotype s_increasedActivationInducedTCellDeath, curie := s_increasedActivationInducedTCellDeath.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Cellular and Humoral Immune Dysfunction", target := .phenotype s_cellularAndHumoralImmuneDysfunction, curie := s_cellularAndHumoralImmuneDysfunction.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Multilineage Bone Marrow Progenitor Failure", target := .process s_multilineageBoneMarrowProgenitorFailure, curie := s_multilineageBoneMarrowProgenitorFailure.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000038", label := "erythroid progenitor cell" }, { slot := "biological_processes", curie := "GO:0030218", label := "erythrocyte differentiation", modifier := "DECREASED" }] },
  { name := "Immune Dysregulation and Autoimmunity", target := .phenotype s_immuneDysregulationAndAutoimmunity, curie := s_immuneDysregulationAndAutoimmunity.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Malignancy Predisposition", target := .phenotype s_malignancyPredisposition, curie := s_malignancyPredisposition.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Chronic Airway Injury", target := .phenotype s_chronicAirwayInjury, curie := s_chronicAirwayInjury.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Abnormal Hair Production", target := .phenotype s_abnormalHairProduction, curie := s_abnormalHairProduction.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Intestinal Enteropathy", target := .phenotype s_intestinalEnteropathy, curie := s_intestinalEnteropathy.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Enteric Aganglionosis", target := .phenotype s_entericAganglionosis, curie := s_entericAganglionosis.curie,
    grounding := .noTerm, annotations := [] }
]

def links : List UnsignedLink := [
  { id := "rmrpPromoterExpansion__reducedRMRPTranscriptAbundance", agent := s_rmrpPromoterExpansion, target := .phenotype s_reducedRMRPTranscriptAbundance, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 11207361, polarity := .supports, snippet := "Insertion mutations immediately upstream of the coding sequence silence transcription while mutations in the transcribed region do not." },
      { pmid := 37115363, polarity := .supports, snippet := "The patient was found to have severely reduced RMRP transcript abundance (P < 0.01)" }] },
  { id := "reducedRMRPTranscriptAbundance__rmrpNonCodingRNALossOfFunction", agent := s_reducedRMRPTranscriptAbundance, target := .phenotype s_rmrpNonCodingRNALossOfFunction, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 11207361, polarity := .supports, snippet := "Insertion mutations immediately upstream of the coding sequence silence transcription while mutations in the transcribed region do not." }] },
  { id := "rmrpTranscribedRegionVariants__reducedIntactRNaseMRPComplex", agent := s_rmrpTranscribedRegionVariants, target := .phenotype s_reducedIntactRNaseMRPComplex, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 35115551, polarity := .supports, snippet := "Moreover, the 70AG mutation caused a reduction in intact RNase MRP complexes." }] },
  { id := "reducedIntactRNaseMRPComplex__rmrpNonCodingRNALossOfFunction", agent := s_reducedIntactRNaseMRPComplex, target := .phenotype s_rmrpNonCodingRNALossOfFunction, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 35115551, polarity := .supports, snippet := "Levels of POP1 and RMRP are maintained in 70AG cells, so the reduced POP1 recovery in TRAPP indicates that the mutation likely destabilizes the POP1:RMRP interaction." }] },
  { id := "rmrpNonCodingRNALossOfFunction__impairedPreRRNAProcessing", agent := s_rmrpNonCodingRNALossOfFunction, target := .process s_impairedPreRRNAProcessing, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 35115551, polarity := .supports, snippet := "Patient-derived human fibroblasts with CHH-linked mutations showed similar pre-rRNA processing delay." }] },
  { id := "rmrpNonCodingRNALossOfFunction__delayedG2ToMProgression", agent := s_rmrpNonCodingRNALossOfFunction, target := .process s_delayedG2ToMProgression, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 31551465, polarity := .supports, snippet := "Cell-cycle studies indicated that the CHH cells were delayed specifically in the passage from G2 phase to mitosis." }] },
  { id := "rmrpNonCodingRNALossOfFunction__impairedTelomereMaintenance", agent := s_rmrpNonCodingRNALossOfFunction, target := .process s_impairedTelomereMaintenance, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 28126377, polarity := .supports, snippet := "Here we show that telomere length and telomerase activity are impaired in primary lymphocyte subsets from patients with CHH." }] },
  { id := "rmrpNonCodingRNALossOfFunction__reducedRMRPDerivedSmallRNAAbundance", agent := s_rmrpNonCodingRNALossOfFunction, target := .phenotype s_reducedRMRPDerivedSmallRNAAbundance, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 24009312, polarity := .supports, snippet := "RMRP-S1 and -S2 are significantly reduced in two fibroblast cell lines and a B-cell line derived from CHH patients." }] },
  { id := "rmrpNonCodingRNALossOfFunction__intestinalEnteropathy", agent := s_rmrpNonCodingRNALossOfFunction, target := .phenotype s_intestinalEnteropathy, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 30410491, polarity := .supports, snippet := "The presence of DVA in three subjects with negative celiac screen underscores the necessity for systematic endoscopic evaluation of CHH individuals with gastrointestinal complaints." }] },
  { id := "rmrpNonCodingRNALossOfFunction__impairedRNaseMRPDependentMRNATurnover", agent := s_rmrpNonCodingRNALossOfFunction, target := .phenotype s_impairedRNaseMRPDependentMRNATurnover, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 28743979, polarity := .supports, snippet := "Reduced Rmrp RNA levels indeed resulted in elevated levels of RNase MRP substrates Clb2 and Viperin mRNAs, as well as an accumulation of an ITS1 pre-rRNA processing intermediate." }] },
  { id := "rmrpNonCodingRNALossOfFunction__reducedThymicTCellOutput", agent := s_rmrpNonCodingRNALossOfFunction, target := .phenotype s_reducedThymicTCellOutput, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 21570718, polarity := .supports, snippet := "As shown in Fig 2, both the absolute and relative numbers of RTEs were significantly reduced in the patients with CHH, regardless of their age, compared with published normal values." }] },
  { id := "rmrpNonCodingRNALossOfFunction__increasedActivationInducedTCellDeath", agent := s_rmrpNonCodingRNALossOfFunction, target := .phenotype s_increasedActivationInducedTCellDeath, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 21570718, polarity := .supports, snippet := "As shown in Fig 6, the percentage of both early and late apoptotic cells was increased in patients with CHH versus healthy controls, reaching a statistically significant difference for late apoptotic/necrotic cells on culture with anti-CD3 mAb 1 IL-2" }] },
  { id := "rmrpNonCodingRNALossOfFunction__malignancyPredisposition", agent := s_rmrpNonCodingRNALossOfFunction, target := .phenotype s_malignancyPredisposition, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 18698627, polarity := .supports, snippet := "During the follow-up (2,365 person-years; mean 19.2 years), 14 cases of cancer were diagnosed in the CHH cohort (expected number 2.0; SIR 7.0, CI 3.8-12). Non-Hodgkin lymphoma was the most frequent cancer type (n = 9; SIR 90.2, CI 39.0-180)" },
      { pmid := 36211439, polarity := .supports, snippet := "The mechanism by which the RMRP variants in CHH predispose to malignancies is unknown." }] },
  { id := "rmrpNonCodingRNALossOfFunction__entericAganglionosis", agent := s_rmrpNonCodingRNALossOfFunction, target := .phenotype s_entericAganglionosis, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 42170584, polarity := .supports, snippet := "Hirschsprung’s disease (HD) is a well-known comorbidity of CHH, although the pathogenetic link between RMRP deficiency and HD remains unknown." }] },
  { id := "rmrpNonCodingRNALossOfFunction__multilineageBoneMarrowProgenitorFailure", agent := s_rmrpNonCodingRNALossOfFunction, target := .process s_multilineageBoneMarrowProgenitorFailure, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 7895753, polarity := .supports, snippet := "The present study shows defective in vitro colony formation in all myeloid lineages in patients with CHH, which is in accordance with the suggestion of a common cell proliferation defect in CHH." }] },
  { id := "impairedPreRRNAProcessing__reducedCytosolicRibosomeAbundance", agent := s_impairedPreRRNAProcessing, target := .process s_reducedCytosolicRibosomeAbundance, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 35115551, polarity := .supports, snippet := "Human cells engineered with the most common CHH mutation (70AG in RMRP) show specifically impaired pre-rRNA processing, resulting in reduced mature rRNA and a reduced ratio of cytosolic to mitochondrial ribosomes." }] },
  { id := "reducedCytosolicRibosomeAbundance__impairedTLymphocyteProliferation", agent := s_reducedCytosolicRibosomeAbundance, target := .process s_impairedTLymphocyteProliferation, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 35115551, polarity := .supports, snippet := "Overall, these results support the model that disruption of RMRP impairs T cell proliferation by slowing pre-rRNA processing." }] },
  { id := "reducedCytosolicRibosomeAbundance__growthPlateChondrocyteDifferentiationFailure", agent := s_reducedCytosolicRibosomeAbundance, target := .phenotype s_growthPlateChondrocyteDifferentiationFailure, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 17701897, polarity := .supports, snippet := "In vitro testing of RNase MRP multiprotein-specific mRNA and rRNA cleavage of different mutations revealed a strong correlation between the decrease in rRNA cleavage in ribosomal assembly and the degree of bone dysplasia" }] },
  { id := "delayedG2ToMProgression__impairedTLymphocyteProliferation", agent := s_delayedG2ToMProgression, target := .process s_impairedTLymphocyteProliferation, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 31551465, polarity := .supports, snippet := "A generalized defect in cell proliferation has been speculated to explain several of the clinical manifestations, including disorganized growth-plate chondrocyte maturation, hair hypoplasia, immunodeficiency and impaired spermatogenesis" }] },
  { id := "delayedG2ToMProgression__abnormalHairProduction", agent := s_delayedG2ToMProgression, target := .phenotype s_abnormalHairProduction, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 31551465, polarity := .supports, snippet := "A generalized defect in cell proliferation has been speculated to explain several of the clinical manifestations, including disorganized growth-plate chondrocyte maturation, hair hypoplasia, immunodeficiency and impaired spermatogenesis" }] },
  { id := "delayedG2ToMProgression__growthPlateChondrocyteDifferentiationFailure", agent := s_delayedG2ToMProgression, target := .phenotype s_growthPlateChondrocyteDifferentiationFailure, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 31551465, polarity := .supports, snippet := "A generalized defect in cell proliferation has been speculated to explain several of the clinical manifestations, including disorganized growth-plate chondrocyte maturation, hair hypoplasia, immunodeficiency and impaired spermatogenesis" }] },
  { id := "delayedG2ToMProgression__abnormalSpermatogenesis", agent := s_delayedG2ToMProgression, target := .phenotype p_abnormalSpermatogenesis, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 31551465, polarity := .supports, snippet := "A generalized defect in cell proliferation has been speculated to explain several of the clinical manifestations, including disorganized growth-plate chondrocyte maturation, hair hypoplasia, immunodeficiency and impaired spermatogenesis" }] },
  { id := "impairedTelomereMaintenance__shortTelomereLength", agent := s_impairedTelomereMaintenance, target := .phenotype p_shortTelomereLength, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 27986801, polarity := .supports, snippet := "In particular children (<18 years) with CHH had shorter telomeres than controls (median RTL 1.12 vs 1.26, p=0.008)." }] },
  { id := "impairedTelomereMaintenance__impairedTLymphocyteProliferation", agent := s_impairedTelomereMaintenance, target := .process s_impairedTLymphocyteProliferation, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 28126377, polarity := .supports, snippet := "These findings suggest that telomere deficiency is implicated in the CHH disease phenotype through an as yet unidentified mechanism." }] },
  { id := "reducedRMRPDerivedSmallRNAAbundance__alteredSmallRNAMediatedGeneRegulation", agent := s_reducedRMRPDerivedSmallRNAAbundance, target := .phenotype s_alteredSmallRNAMediatedGeneRegulation, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 24009312, polarity := .supports, snippet := "Knowing the importance of thresholds in determining the effectiveness of miRNAs in RISC (60), the functional consequences of the reductions in RMRP-S1 and -S2 must be determined by further investigations in appropriate stem and differentiated somatic cells associated with CHH phenotypes." }] },
  { id := "alteredSmallRNAMediatedGeneRegulation__abnormalHairProduction", agent := s_alteredSmallRNAMediatedGeneRegulation, target := .phenotype s_abnormalHairProduction, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 24009312, polarity := .supports, snippet := "Pathway analysis identified regulated genes that function in skeletal development, hair development and hematopoietic cell differentiation including PTCH2 and SOX4 among others, linked to major CHH phenotypes." }] },
  { id := "alteredSmallRNAMediatedGeneRegulation__growthPlateChondrocyteDifferentiationFailure", agent := s_alteredSmallRNAMediatedGeneRegulation, target := .phenotype s_growthPlateChondrocyteDifferentiationFailure, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 24009312, polarity := .supports, snippet := "Pathway analysis identified regulated genes that function in skeletal development, hair development and hematopoietic cell differentiation including PTCH2 and SOX4 among others, linked to major CHH phenotypes." }] },
  { id := "growthPlateChondrocyteDifferentiationFailure__metaphysealChondrodysplasia", agent := s_growthPlateChondrocyteDifferentiationFailure, target := .phenotype p_metaphysealChondrodysplasia, targetKind := .symptom },
  { id := "growthPlateChondrocyteDifferentiationFailure__disproportionateShortLimbShortStature", agent := s_growthPlateChondrocyteDifferentiationFailure, target := .phenotype p_disproportionateShortLimbShortStature, targetKind := .symptom },
  { id := "growthPlateChondrocyteDifferentiationFailure__genuVarum", agent := s_growthPlateChondrocyteDifferentiationFailure, target := .phenotype p_genuVarum, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "growthPlateChondrocyteDifferentiationFailure__limitedElbowExtension", agent := s_growthPlateChondrocyteDifferentiationFailure, target := .phenotype p_limitedElbowExtension, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "growthPlateChondrocyteDifferentiationFailure__jointHypermobility", agent := s_growthPlateChondrocyteDifferentiationFailure, target := .phenotype p_jointHypermobility, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "growthPlateChondrocyteDifferentiationFailure__lumbarHyperlordosis", agent := s_growthPlateChondrocyteDifferentiationFailure, target := .phenotype p_lumbarHyperlordosis, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "growthPlateChondrocyteDifferentiationFailure__shortMetacarpal", agent := s_growthPlateChondrocyteDifferentiationFailure, target := .phenotype p_shortMetacarpal, targetKind := .symptom },
  { id := "growthPlateChondrocyteDifferentiationFailure__coxaVara", agent := s_growthPlateChondrocyteDifferentiationFailure, target := .phenotype p_coxaVara, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "growthPlateChondrocyteDifferentiationFailure__scoliosis", agent := s_growthPlateChondrocyteDifferentiationFailure, target := .phenotype p_scoliosis, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "impairedTLymphocyteProliferation__cellularAndHumoralImmuneDysfunction", agent := s_impairedTLymphocyteProliferation, target := .phenotype s_cellularAndHumoralImmuneDysfunction, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 21570718, polarity := .supports, snippet := "As shown in Fig 4, proliferation of CD3+ lymphocytes from patients with CHH was impaired." },
      { pmid := 31379817, polarity := .supports, snippet := "Half of the patients (57%, n = 46) manifested no symptoms of immunodeficiency during follow-up while 19% (n = 15) and 24% (n = 19) demonstrated symptoms of humoral or combined immunodeficiency, including six cases of adult-onset immunodeficiency." }] },
  { id := "reducedThymicTCellOutput__decreasedTotalTCellCount", agent := s_reducedThymicTCellOutput, target := .phenotype p_decreasedTotalTCellCount, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 21570718, polarity := .supports, snippet := "As shown in Fig 2, both the absolute and relative numbers of RTEs were significantly reduced in the patients with CHH, regardless of their age, compared with published normal values." }] },
  { id := "reducedThymicTCellOutput__cellularAndHumoralImmuneDysfunction", agent := s_reducedThymicTCellOutput, target := .phenotype s_cellularAndHumoralImmuneDysfunction, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 21570718, polarity := .supports, snippet := "As shown in Fig 2, both the absolute and relative numbers of RTEs were significantly reduced in the patients with CHH, regardless of their age, compared with published normal values." }] },
  { id := "increasedActivationInducedTCellDeath__impairedTLymphocyteProliferation", agent := s_increasedActivationInducedTCellDeath, target := .process s_impairedTLymphocyteProliferation, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 21570718, polarity := .supports, snippet := "As shown in Fig 6, the percentage of both early and late apoptotic cells was increased in patients with CHH versus healthy controls, reaching a statistically significant difference for late apoptotic/necrotic cells on culture with anti-CD3 mAb 1 IL-2" }] },
  { id := "cellularAndHumoralImmuneDysfunction__combinedImmunodeficiency", agent := s_cellularAndHumoralImmuneDysfunction, target := .phenotype p_combinedImmunodeficiency, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "cellularAndHumoralImmuneDysfunction__recurrentRespiratoryInfections", agent := s_cellularAndHumoralImmuneDysfunction, target := .phenotype p_recurrentRespiratoryInfections, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "cellularAndHumoralImmuneDysfunction__severeVaricellaZosterInfection", agent := s_cellularAndHumoralImmuneDysfunction, target := .phenotype p_severeVaricellaZosterInfection, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "cellularAndHumoralImmuneDysfunction__decreasedSpecificAntibodyResponseToVaccination", agent := s_cellularAndHumoralImmuneDysfunction, target := .phenotype p_decreasedSpecificAntibodyResponseToVaccination, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "cellularAndHumoralImmuneDysfunction__chronicAirwayInjury", agent := s_cellularAndHumoralImmuneDysfunction, target := .phenotype s_chronicAirwayInjury, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "cellularAndHumoralImmuneDysfunction__immuneDysregulationAndAutoimmunity", agent := s_cellularAndHumoralImmuneDysfunction, target := .phenotype s_immuneDysregulationAndAutoimmunity, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "cellularAndHumoralImmuneDysfunction__malignancyPredisposition", agent := s_cellularAndHumoralImmuneDysfunction, target := .phenotype s_malignancyPredisposition, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "multilineageBoneMarrowProgenitorFailure__macrocyticAnemia", agent := s_multilineageBoneMarrowProgenitorFailure, target := .phenotype p_macrocyticAnemia, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "multilineageBoneMarrowProgenitorFailure__anemia", agent := s_multilineageBoneMarrowProgenitorFailure, target := .phenotype p_anemia, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "multilineageBoneMarrowProgenitorFailure__decreasedTotalNeutrophilCount", agent := s_multilineageBoneMarrowProgenitorFailure, target := .phenotype p_decreasedTotalNeutrophilCount, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "immuneDysregulationAndAutoimmunity__autoimmunity", agent := s_immuneDysregulationAndAutoimmunity, target := .phenotype p_autoimmunity, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "immuneDysregulationAndAutoimmunity__autoimmuneHemolyticAnemia", agent := s_immuneDysregulationAndAutoimmunity, target := .phenotype p_autoimmuneHemolyticAnemia, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "immuneDysregulationAndAutoimmunity__asthma", agent := s_immuneDysregulationAndAutoimmunity, target := .phenotype p_asthma, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "immuneDysregulationAndAutoimmunity__allergicRhinitis", agent := s_immuneDysregulationAndAutoimmunity, target := .phenotype p_allergicRhinitis, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "malignancyPredisposition__nonHodgkinLymphoma", agent := s_malignancyPredisposition, target := .phenotype p_nonHodgkinLymphoma, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "malignancyPredisposition__basalCellCarcinoma", agent := s_malignancyPredisposition, target := .phenotype p_basalCellCarcinoma, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "malignancyPredisposition__neoplasm", agent := s_malignancyPredisposition, target := .phenotype p_neoplasm, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "chronicAirwayInjury__bronchiectasis", agent := s_chronicAirwayInjury, target := .phenotype p_bronchiectasis, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "chronicAirwayInjury__recurrentPneumonia", agent := s_chronicAirwayInjury, target := .phenotype p_recurrentPneumonia, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "abnormalHairProduction__fineHair", agent := s_abnormalHairProduction, target := .phenotype p_fineHair, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "abnormalHairProduction__sparseHair", agent := s_abnormalHairProduction, target := .phenotype p_sparseHair, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "intestinalEnteropathy__chronicDiarrhea", agent := s_intestinalEnteropathy, target := .phenotype p_chronicDiarrhea, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 30410491, polarity := .supports, snippet := "The presence of DVA in three subjects with negative celiac screen underscores the necessity for systematic endoscopic evaluation of CHH individuals with gastrointestinal complaints." }] },
  { id := "entericAganglionosis__aganglionicMegacolon", agent := s_entericAganglionosis, target := .phenotype p_aganglionicMegacolon, targetKind := .symptom, linkType := "DIRECT" }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0009595", "cartilage-hair hypoplasia"⟩
  source := "DisMech Cartilage-Hair_Hypoplasia.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_disproportionateShortLimbShortStature, p_metaphysealChondrodysplasia, p_jointHypermobility, p_limitedElbowExtension, p_genuVarum, p_lumbarHyperlordosis, p_scoliosis, p_shortMetacarpal, p_coxaVara, p_decreasedSpecificAntibodyResponseToVaccination, p_decreasedTotalNeutrophilCount, p_fineHair, p_sparseHair, p_combinedImmunodeficiency, p_decreasedTotalTCellCount, p_recurrentRespiratoryInfections, p_recurrentPneumonia, p_bronchiectasis, p_anemia, p_macrocyticAnemia, p_autoimmunity, p_autoimmuneHemolyticAnemia, p_asthma, p_allergicRhinitis, p_chronicDiarrhea, p_aganglionicMegacolon, p_nonHodgkinLymphoma, p_basalCellCarcinoma, p_neoplasm, p_severeVaricellaZosterInfection, p_shortTelomereLength, p_abnormalSpermatogenesis, p_arthralgia, p_neonatalRespiratoryInsufficiency]
  genes := [g_rmrp]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.stepsWith .relatedTerm,
    skeleton.sharedIds, skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==
  (24, 6, 17, 1, 0, 0, 0, 34, 0, 1)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (63, 31, 32, 0, 0, 35, 31)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.CartilageHairHypoplasia
