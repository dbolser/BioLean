import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `Autosomal_Agammaglobulinemia.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.AutosomalAgammaglobulinemia
open BioLean.Disease

/-! ## Steps -/

def s_impairedMembraneMuHeavyChainExpression : Entity .phenotype := ⟨"BIOLEAN:autosomal_agammaglobulinemia.impaired_membrane_mu_heavy_chain_expression", "Impaired Membrane Mu Heavy-Chain Expression"⟩
def s_defectiveLambda5SurrogateLightChain : Entity .phenotype := ⟨"BIOLEAN:autosomal_agammaglobulinemia.defective_lambda5_surrogate_light_chain", "Defective Lambda5 Surrogate Light Chain"⟩
def s_igAlphaDeficiency : Entity .phenotype := ⟨"BIOLEAN:autosomal_agammaglobulinemia.ig_alpha_deficiency", "Ig-Alpha Deficiency"⟩
def s_igBetaDeficiency : Entity .phenotype := ⟨"BIOLEAN:autosomal_agammaglobulinemia.ig_beta_deficiency", "Ig-Beta Deficiency"⟩
def s_impairedPreBCellReceptorAssembly : Entity .phenotype := ⟨"BIOLEAN:autosomal_agammaglobulinemia.impaired_pre_b_cell_receptor_assembly", "Impaired Pre-B-Cell Receptor Assembly"⟩
def s_blnkAdaptorDeficiency : Entity .phenotype := ⟨"BIOLEAN:autosomal_agammaglobulinemia.blnk_adaptor_deficiency", "BLNK Adaptor Deficiency"⟩
def s_reducedReceptorProximalBCellSignaling : Entity .process := ⟨"GO:0050853", "B cell receptor signaling pathway"⟩
def s_lossOfPI3KP85Alpha : Entity .phenotype := ⟨"BIOLEAN:autosomal_agammaglobulinemia.loss_of_pi3k_p85_alpha", "Loss of PI3K p85-Alpha"⟩
def s_reducedPI3KP110DeltaFunction : Entity .phenotype := ⟨"BIOLEAN:autosomal_agammaglobulinemia.reduced_pi3k_p110_delta_function", "Reduced PI3K p110-Delta Function"⟩
def s_defectiveTCF3TranscriptionFactorActivity : Entity .phenotype := ⟨"BIOLEAN:autosomal_agammaglobulinemia.defective_tcf3_transcription_factor_activity", "Defective TCF3 Transcription-Factor Activity"⟩
def s_reducedPU1DosageOrActivity : Entity .phenotype := ⟨"BIOLEAN:autosomal_agammaglobulinemia.reduced_pu_1_dosage_or_activity", "Reduced PU.1 Dosage or Activity"⟩
def s_restrictedBLineageChromatinAccessibility : Entity .phenotype := ⟨"BIOLEAN:autosomal_agammaglobulinemia.restricted_b_lineage_chromatin_accessibility", "Restricted B-Lineage Chromatin Accessibility"⟩
def s_decreasedDendriticCellAbundance : Entity .phenotype := ⟨"BIOLEAN:autosomal_agammaglobulinemia.decreased_dendritic_cell_abundance", "Decreased Dendritic Cell Abundance"⟩
def s_fnip1ProteinDeficiency : Entity .phenotype := ⟨"BIOLEAN:autosomal_agammaglobulinemia.fnip1_protein_deficiency", "FNIP1 Protein Deficiency"⟩
def s_truncatedLRRC8AProtein : Entity .phenotype := ⟨"BIOLEAN:autosomal_agammaglobulinemia.truncated_lrrc8a_protein", "Truncated LRRC8A Protein"⟩
def s_impairedTOP2BActivity : Entity .phenotype := ⟨"BIOLEAN:autosomal_agammaglobulinemia.impaired_top2b_activity", "Impaired TOP2B Activity"⟩
def s_impairedBCellDevelopment : Entity .process := (⟨"GO:0030183", "B cell differentiation"⟩ : Entity .process).inCtx { anatomy := some (⟨"UBERON:0002371", "bone marrow"⟩ : Entity .anatomy), cellType := some (⟨"CL:0000236", "B cell"⟩ : Entity .cellType) }
def s_reducedCirculatingBCellOutput : Entity .phenotype := ⟨"BIOLEAN:autosomal_agammaglobulinemia.reduced_circulating_b_cell_output", "Reduced Circulating B-Cell Output"⟩
def s_reducedImmunoglobulinProduction : Entity .process := ⟨"GO:0002377", "immunoglobulin production"⟩
def s_deficientAntibodyMediatedHostDefense : Entity .process := ⟨"GO:0006959", "humoral immune response"⟩
def s_infectionAssociatedAirwayInjury : Entity .phenotype := ⟨"BIOLEAN:autosomal_agammaglobulinemia.infection_associated_airway_injury", "Infection-Associated Airway Injury"⟩
def s_biallelicSLC39A7Variants : Entity .phenotype := ⟨"BIOLEAN:autosomal_agammaglobulinemia.biallelic_slc39a7_variants", "Biallelic SLC39A7 Variants"⟩
def s_reducedZIP7ZincTransport : Entity .phenotype := ⟨"BIOLEAN:autosomal_agammaglobulinemia.reduced_zip7_zinc_transport", "Reduced ZIP7 Zinc Transport"⟩
def s_reducedBCellCytosolicFreeZinc : Entity .phenotype := ⟨"BIOLEAN:autosomal_agammaglobulinemia.reduced_b_cell_cytosolic_free_zinc", "Reduced B-Cell Cytosolic Free Zinc"⟩
def s_increasedBCellPhosphataseActivity : Entity .phenotype := ⟨"BIOLEAN:autosomal_agammaglobulinemia.increased_b_cell_phosphatase_activity", "Increased B-Cell Phosphatase Activity"⟩
def s_reducedBCellReceptorSignaling : Entity .phenotype := ⟨"BIOLEAN:autosomal_agammaglobulinemia.reduced_b_cell_receptor_signaling", "Reduced B-Cell Receptor Signaling"⟩
def s_impairedZIP7DependentBCellMaturation : Entity .phenotype := ⟨"BIOLEAN:autosomal_agammaglobulinemia.impaired_zip7_dependent_b_cell_maturation", "Impaired ZIP7-Dependent B-Cell Maturation"⟩
def s_increasedBCellMitochondrialAbundance : Entity .phenotype := ⟨"BIOLEAN:autosomal_agammaglobulinemia.increased_b_cell_mitochondrial_abundance", "Increased B-Cell Mitochondrial Abundance"⟩
def s_increasedBCellMitochondrialActivitySignal : Entity .phenotype := ⟨"BIOLEAN:autosomal_agammaglobulinemia.increased_b_cell_mitochondrial_activity_signal", "Increased B-Cell Mitochondrial Activity Signal"⟩
def s_increasedBCellAKTPhosphorylation : Entity .phenotype := ⟨"BIOLEAN:autosomal_agammaglobulinemia.increased_b_cell_akt_phosphorylation", "Increased B-Cell AKT Phosphorylation"⟩
def s_increasedBCell4EBP1Phosphorylation : Entity .phenotype := ⟨"BIOLEAN:autosomal_agammaglobulinemia.increased_b_cell_4ebp1_phosphorylation", "Increased B-Cell 4EBP1 Phosphorylation"⟩

/-! ## Symptoms and other link targets -/

def p_agammaglobulinemia : Entity .phenotype := ⟨"HP:0004432", "Agammaglobulinemia"⟩
def p_decreasedTotalBCellCount : Entity .phenotype := ⟨"HP:0010976", "Decreased total B cell count"⟩
def p_decreasedCirculatingIgG : Entity .phenotype := ⟨"HP:0004315", "Decreased circulating IgG concentration"⟩
def p_decreasedCirculatingIgA : Entity .phenotype := ⟨"HP:0002720", "Decreased circulating IgA concentration"⟩
def p_decreasedCirculatingIgM : Entity .phenotype := ⟨"HP:0002850", "Decreased circulating total IgM"⟩
def p_recurrentInfections : Entity .phenotype := ⟨"HP:0002718", "Recurrent bacterial infections"⟩
def p_recurrentOtitisMedia : Entity .phenotype := ⟨"HP:0000403", "Recurrent otitis media"⟩
def p_recurrentSinusitis : Entity .phenotype := ⟨"HP:0011108", "Recurrent sinusitis"⟩
def p_recurrentPneumonia : Entity .phenotype := ⟨"HP:0006532", "Recurrent pneumonia"⟩
def p_bronchiectasis : Entity .phenotype := ⟨"HP:0002110", "Bronchiectasis"⟩
def p_sepsis : Entity .phenotype := ⟨"HP:0100806", "Sepsis"⟩
def p_meningitis : Entity .phenotype := ⟨"HP:0001287", "Meningitis"⟩
def p_septicArthritis : Entity .phenotype := ⟨"HP:0003095", "Septic arthritis"⟩
def p_cellulitis : Entity .phenotype := ⟨"HP:0100658", "Cellulitis"⟩
def p_chronicDiarrhea : Entity .phenotype := ⟨"HP:0002028", "Chronic diarrhea"⟩
def p_conjunctivitis : Entity .phenotype := ⟨"HP:0000509", "Conjunctivitis"⟩
def p_absentTonsils : Entity .phenotype := ⟨"HP:0030813", "Absent tonsils"⟩
def p_neutropenia : Entity .phenotype := ⟨"HP:0001875", "Decreased total neutrophil count"⟩
def p_hypertrophicCardiomyopathy : Entity .phenotype := ⟨"HP:0001639", "Hypertrophic cardiomyopathy"⟩
def p_failureToThrive : Entity .phenotype := ⟨"HP:0001508", "Failure to thrive"⟩
def p_osteomyelitis : Entity .phenotype := ⟨"HP:0002754", "Osteomyelitis"⟩
def p_colitis : Entity .phenotype := ⟨"HP:0002037", "Inflammation of the large intestine"⟩
def p_inflammatoryArthritis : Entity .phenotype := ⟨"HP:0001369", "Arthritis"⟩
def p_autoimmuneThrombocytopenia : Entity .phenotype := ⟨"HP:0001973", "Autoimmune thrombocytopenia"⟩
def p_typeIDiabetesMellitus : Entity .phenotype := ⟨"HP:0100651", "Type I diabetes mellitus"⟩
def p_neurodevelopmentalDelay : Entity .phenotype := ⟨"HP:0012758", "Neurodevelopmental delay"⟩
def p_abnormalSkinBlistering : Entity .phenotype := ⟨"HP:0008066", "Abnormal blistering of the skin"⟩
def p_thrombocytopenia : Entity .phenotype := ⟨"HP:0001873", "Thrombocytopenia"⟩
def p_bAcuteLymphoblasticLeukemia : Entity .phenotype := ⟨"HP:0004812", "B Acute Lymphoblastic Leukemia"⟩
def p_unusualEnteroviralInfection : Entity .phenotype := ⟨"HP:5210314", "Unusual enterovirus infection"⟩
def p_abnormalFacialShape : Entity .phenotype := ⟨"HP:0001999", "Abnormal facial shape"⟩

/-! ## Genes -/

def g_ighm : Entity .gene := ⟨"HGNC:5541", "IGHM"⟩
def g_igll1 : Entity .gene := ⟨"HGNC:5870", "IGLL1"⟩
def g_cd79a : Entity .gene := ⟨"HGNC:1698", "CD79A"⟩
def g_cd79b : Entity .gene := ⟨"HGNC:1699", "CD79B"⟩
def g_blnk : Entity .gene := ⟨"HGNC:14211", "BLNK"⟩
def g_lrrc8a : Entity .gene := ⟨"HGNC:19027", "LRRC8A"⟩
def g_pik3r1 : Entity .gene := ⟨"HGNC:8979", "PIK3R1"⟩
def g_tcf3 : Entity .gene := ⟨"HGNC:11633", "TCF3"⟩
def g_slc39a7 : Entity .gene := ⟨"HGNC:4927", "SLC39A7"⟩
def g_spi1 : Entity .gene := ⟨"HGNC:11241", "SPI1"⟩
def g_fnip1 : Entity .gene := ⟨"HGNC:29418", "FNIP1"⟩
def g_top2b : Entity .gene := ⟨"HGNC:11990", "TOP2B"⟩
def g_pik3cd : Entity .gene := ⟨"HGNC:8977", "PIK3CD"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "Impaired Membrane Mu Heavy-Chain Expression", target := .phenotype s_impairedMembraneMuHeavyChainExpression, curie := s_impairedMembraneMuHeavyChainExpression.curie,
    grounding := .noTerm, annotations := [{ slot := "genes", curie := "hgnc:5541", label := "IGHM" }] },
  { name := "Defective Lambda5 Surrogate Light Chain", target := .phenotype s_defectiveLambda5SurrogateLightChain, curie := s_defectiveLambda5SurrogateLightChain.curie,
    grounding := .noTerm, annotations := [{ slot := "genes", curie := "hgnc:5870", label := "IGLL1" }] },
  { name := "Ig-Alpha Deficiency", target := .phenotype s_igAlphaDeficiency, curie := s_igAlphaDeficiency.curie,
    grounding := .noTerm, annotations := [{ slot := "genes", curie := "hgnc:1698", label := "CD79A" }] },
  { name := "Ig-Beta Deficiency", target := .phenotype s_igBetaDeficiency, curie := s_igBetaDeficiency.curie,
    grounding := .noTerm, annotations := [{ slot := "genes", curie := "hgnc:1699", label := "CD79B" }] },
  { name := "Impaired Pre-B-Cell Receptor Assembly", target := .phenotype s_impairedPreBCellReceptorAssembly, curie := s_impairedPreBCellReceptorAssembly.curie,
    grounding := .noTerm, annotations := [{ slot := "protein_complexes", curie := "GO:0035369", label := "pre-B cell receptor complex" }] },
  { name := "BLNK Adaptor Deficiency", target := .phenotype s_blnkAdaptorDeficiency, curie := s_blnkAdaptorDeficiency.curie,
    grounding := .noTerm, annotations := [{ slot := "genes", curie := "hgnc:14211", label := "BLNK" }] },
  { name := "Reduced Receptor-Proximal B-Cell Signaling", target := .process s_reducedReceptorProximalBCellSignaling, curie := s_reducedReceptorProximalBCellSignaling.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0050853", label := "B cell receptor signaling pathway", modifier := "DECREASED" }] },
  { name := "Loss of PI3K p85-Alpha", target := .phenotype s_lossOfPI3KP85Alpha, curie := s_lossOfPI3KP85Alpha.curie,
    grounding := .noTerm, annotations := [{ slot := "genes", curie := "hgnc:8979", label := "PIK3R1" }] },
  { name := "Reduced PI3K p110-Delta Function", target := .phenotype s_reducedPI3KP110DeltaFunction, curie := s_reducedPI3KP110DeltaFunction.curie,
    grounding := .noTerm, annotations := [{ slot := "genes", curie := "hgnc:8977", label := "PIK3CD" }] },
  { name := "Defective TCF3 Transcription-Factor Activity", target := .phenotype s_defectiveTCF3TranscriptionFactorActivity, curie := s_defectiveTCF3TranscriptionFactorActivity.curie,
    grounding := .noTerm, annotations := [{ slot := "genes", curie := "hgnc:11633", label := "TCF3" }] },
  { name := "Reduced PU.1 Dosage or Activity", target := .phenotype s_reducedPU1DosageOrActivity, curie := s_reducedPU1DosageOrActivity.curie,
    grounding := .noTerm, annotations := [{ slot := "genes", curie := "hgnc:11241", label := "SPI1" }] },
  { name := "Restricted B-Lineage Chromatin Accessibility", target := .phenotype s_restrictedBLineageChromatinAccessibility, curie := s_restrictedBLineageChromatinAccessibility.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Decreased Dendritic Cell Abundance", target := .phenotype s_decreasedDendriticCellAbundance, curie := s_decreasedDendriticCellAbundance.curie,
    grounding := .noTerm, annotations := [] },
  { name := "FNIP1 Protein Deficiency", target := .phenotype s_fnip1ProteinDeficiency, curie := s_fnip1ProteinDeficiency.curie,
    grounding := .noTerm, annotations := [{ slot := "genes", curie := "hgnc:29418", label := "FNIP1" }] },
  { name := "Truncated LRRC8A Protein", target := .phenotype s_truncatedLRRC8AProtein, curie := s_truncatedLRRC8AProtein.curie,
    grounding := .noTerm, annotations := [{ slot := "genes", curie := "hgnc:19027", label := "LRRC8A" }] },
  { name := "Impaired TOP2B Activity", target := .phenotype s_impairedTOP2BActivity, curie := s_impairedTOP2BActivity.curie,
    grounding := .noTerm, annotations := [{ slot := "genes", curie := "hgnc:11990", label := "TOP2B" }] },
  { name := "Impaired B-Cell Development", target := .process s_impairedBCellDevelopment, curie := s_impairedBCellDevelopment.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000236", label := "B cell" }, { slot := "locations", curie := "UBERON:0002371", label := "bone marrow" }, { slot := "biological_processes", curie := "GO:0030183", label := "B cell differentiation", modifier := "DECREASED" }] },
  { name := "Reduced Circulating B-Cell Output", target := .phenotype s_reducedCirculatingBCellOutput, curie := s_reducedCirculatingBCellOutput.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Reduced Immunoglobulin Production", target := .process s_reducedImmunoglobulinProduction, curie := s_reducedImmunoglobulinProduction.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0002377", label := "immunoglobulin production", modifier := "DECREASED" }] },
  { name := "Deficient Antibody-Mediated Host Defense", target := .process s_deficientAntibodyMediatedHostDefense, curie := s_deficientAntibodyMediatedHostDefense.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0006959", label := "humoral immune response", modifier := "DECREASED" }] },
  { name := "Infection-Associated Airway Injury", target := .phenotype s_infectionAssociatedAirwayInjury, curie := s_infectionAssociatedAirwayInjury.curie,
    grounding := .noTerm, annotations := [{ slot := "locations", curie := "UBERON:0002185", label := "bronchus" }] },
  { name := "Biallelic SLC39A7 Variants", target := .phenotype s_biallelicSLC39A7Variants, curie := s_biallelicSLC39A7Variants.curie,
    grounding := .noTerm, annotations := [{ slot := "genes", curie := "hgnc:4927", label := "SLC39A7" }] },
  { name := "Reduced ZIP7 Zinc Transport", target := .phenotype s_reducedZIP7ZincTransport, curie := s_reducedZIP7ZincTransport.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Reduced B-Cell Cytosolic Free Zinc", target := .phenotype s_reducedBCellCytosolicFreeZinc, curie := s_reducedBCellCytosolicFreeZinc.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Increased B-Cell Phosphatase Activity", target := .phenotype s_increasedBCellPhosphataseActivity, curie := s_increasedBCellPhosphataseActivity.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Reduced B-Cell Receptor Signaling", target := .phenotype s_reducedBCellReceptorSignaling, curie := s_reducedBCellReceptorSignaling.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Impaired ZIP7-Dependent B-Cell Maturation", target := .phenotype s_impairedZIP7DependentBCellMaturation, curie := s_impairedZIP7DependentBCellMaturation.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Increased B-Cell Mitochondrial Abundance", target := .phenotype s_increasedBCellMitochondrialAbundance, curie := s_increasedBCellMitochondrialAbundance.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Increased B-Cell Mitochondrial Activity Signal", target := .phenotype s_increasedBCellMitochondrialActivitySignal, curie := s_increasedBCellMitochondrialActivitySignal.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Increased B-Cell AKT Phosphorylation", target := .phenotype s_increasedBCellAKTPhosphorylation, curie := s_increasedBCellAKTPhosphorylation.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Increased B-Cell 4EBP1 Phosphorylation", target := .phenotype s_increasedBCell4EBP1Phosphorylation, curie := s_increasedBCell4EBP1Phosphorylation.curie,
    grounding := .noTerm, annotations := [] }
]

def links : List UnsignedLink := [
  { id := "impairedMembraneMuHeavyChainExpression__impairedPreBCellReceptorAssembly", agent := s_impairedMembraneMuHeavyChainExpression, target := .phenotype s_impairedPreBCellReceptorAssembly, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 8890099, polarity := .supports, snippet := "This implies that an intact membrane-bound mu chain is essential for B-cell development." }] },
  { id := "defectiveLambda5SurrogateLightChain__impairedPreBCellReceptorAssembly", agent := s_defectiveLambda5SurrogateLightChain, target := .phenotype s_impairedPreBCellReceptorAssembly, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 9419212, polarity := .supports, snippet := "the allele carrying the pseudogene sequence resulted in defective folding and secretion of mutant lambda5/14.1." }] },
  { id := "igAlphaDeficiency__impairedPreBCellReceptorAssembly", agent := s_igAlphaDeficiency, target := .phenotype s_impairedPreBCellReceptorAssembly, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 10525050, polarity := .supports, snippet := "A 2-year-old girl was found to have a homozygous splice defect in Igalpha, a transmembrane protein that forms part of the Igalpha/Igbeta signal-transduction module of the pre-BCR." }] },
  { id := "igBetaDeficiency__impairedPreBCellReceptorAssembly", agent := s_igBetaDeficiency, target := .phenotype s_impairedPreBCellReceptorAssembly, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 17709424, polarity := .supports, snippet := "Transfection experiments using Drosophila melanogaster S2 Schneider cells showed that the mutant Igbeta is no longer able to associate with Igalpha, and that assembly of the BCR complex on the cell surface is abrogated." }] },
  { id := "impairedPreBCellReceptorAssembly__reducedReceptorProximalBCellSignaling", agent := s_impairedPreBCellReceptorAssembly, target := .process s_reducedReceptorProximalBCellSignaling, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 17709424, polarity := .supports, snippet := "Transfection experiments using Drosophila melanogaster S2 Schneider cells showed that the mutant Igbeta is no longer able to associate with Igalpha, and that assembly of the BCR complex on the cell surface is abrogated." }] },
  { id := "blnkAdaptorDeficiency__reducedReceptorProximalBCellSignaling", agent := s_blnkAdaptorDeficiency, target := .process s_reducedReceptorProximalBCellSignaling, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 10583958, polarity := .supports, snippet := "Although this patient had normal numbers of pro-B cells, he had no pre-B cells or mature B cells, indicating that BLNK plays a critical role in orchestrating the pro-B cell to pre-B cell transition." }] },
  { id := "reducedReceptorProximalBCellSignaling__impairedBCellDevelopment", agent := s_reducedReceptorProximalBCellSignaling, target := .process s_impairedBCellDevelopment, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 10583958, polarity := .supports, snippet := "Although this patient had normal numbers of pro-B cells, he had no pre-B cells or mature B cells, indicating that BLNK plays a critical role in orchestrating the pro-B cell to pre-B cell transition." }] },
  { id := "lossOfPI3KP85Alpha__impairedBCellDevelopment", agent := s_lossOfPI3KP85Alpha, target := .process s_impairedBCellDevelopment, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 22351933, polarity := .supports, snippet := "Bone marrow aspirates from the patient showed <0.1% CD19(+) B cells with normal percentages of TdT(+)VpreB(+)CD19(-) B cell precursors." }] },
  { id := "lossOfPI3KP85Alpha__colitis", agent := s_lossOfPI3KP85Alpha, target := .phenotype p_colitis, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 22351933, polarity := .supports, snippet := "A homozygous premature stop codon in exon 6 of PIK3R1 was identified in a young woman with colitis and absent B cells." }] },
  { id := "reducedPI3KP110DeltaFunction__impairedBCellDevelopment", agent := s_reducedPI3KP110DeltaFunction, target := .process s_impairedBCellDevelopment, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 34241796, polarity := .supports, snippet := "There are an additional 6 cases of homozygous PIK3CD gene mutation resulting in LOF of PIK3 delta enzyme complex. These patients also displayed hypogammaglobulinemia or agammaglobulinemia as well as decreased B cells [34]." }] },
  { id := "defectiveTCF3TranscriptionFactorActivity__impairedBCellDevelopment", agent := s_defectiveTCF3TranscriptionFactorActivity, target := .process s_impairedBCellDevelopment, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 24216514, polarity := .supports, snippet := "These findings document a mutational hot-spot in E47 and represent an autosomal dominant form of agammaglobulinemia." }] },
  { id := "defectiveTCF3TranscriptionFactorActivity__bAcuteLymphoblasticLeukemia", agent := s_defectiveTCF3TranscriptionFactorActivity, target := .phenotype p_bAcuteLymphoblasticLeukemia, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 39073655, polarity := .supports, snippet := "Complete AR TCF3 deficiency is associated with reduced B cells, hypogammaglobulinemia, dysmorphic phenotypes, and B-cell acute lymphoblastic leukemia (B-ALL)" }] },
  { id := "reducedPU1DosageOrActivity__restrictedBLineageChromatinAccessibility", agent := s_reducedPU1DosageOrActivity, target := .phenotype s_restrictedBLineageChromatinAccessibility, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 33951726, polarity := .supports, snippet := "PU.1 OCRs were significantly more accessible in SPI1+/+ than SPI1+/− or SPI1−/− cell lines" }] },
  { id := "reducedPU1DosageOrActivity__decreasedDendriticCellAbundance", agent := s_reducedPU1DosageOrActivity, target := .phenotype s_decreasedDendriticCellAbundance, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["url:https://pure.eur.nl/ws/portalfiles/portal/198591090/1-s2.0-S0006497125002174-main.pdf"] },
  { id := "reducedPU1DosageOrActivity__inflammatoryArthritis", agent := s_reducedPU1DosageOrActivity, target := .phenotype p_inflammatoryArthritis, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["url:https://pure.eur.nl/ws/portalfiles/portal/198591090/1-s2.0-S0006497125002174-main.pdf"] },
  { id := "reducedPU1DosageOrActivity__autoimmuneThrombocytopenia", agent := s_reducedPU1DosageOrActivity, target := .phenotype p_autoimmuneThrombocytopenia, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["url:https://pure.eur.nl/ws/portalfiles/portal/198591090/1-s2.0-S0006497125002174-main.pdf"] },
  { id := "reducedPU1DosageOrActivity__typeIDiabetesMellitus", agent := s_reducedPU1DosageOrActivity, target := .phenotype p_typeIDiabetesMellitus, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["url:https://pure.eur.nl/ws/portalfiles/portal/198591090/1-s2.0-S0006497125002174-main.pdf"] },
  { id := "restrictedBLineageChromatinAccessibility__impairedBCellDevelopment", agent := s_restrictedBLineageChromatinAccessibility, target := .process s_impairedBCellDevelopment, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 33951726, polarity := .supports, snippet := "PU.1 OCRs were significantly more accessible in SPI1+/+ than SPI1+/− or SPI1−/− cell lines" },
      { pmid := 33951726, polarity := .supports, snippet := "Introducing disease-similar SPI1 mutations into human hematopoietic stem and progenitor cells impaired early in vitro B cell and myeloid cell differentiation." }] },
  { id := "fnip1ProteinDeficiency__hypertrophicCardiomyopathy", agent := s_fnip1ProteinDeficiency, target := .phenotype p_hypertrophicCardiomyopathy, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["url:https://repositorio.udd.cl/server/api/core/bitstreams/a9d54a3e-518c-4beb-ac3d-b570765e7314/content"] },
  { id := "fnip1ProteinDeficiency__neutropenia", agent := s_fnip1ProteinDeficiency, target := .phenotype p_neutropenia, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["url:https://repositorio.udd.cl/server/api/core/bitstreams/a9d54a3e-518c-4beb-ac3d-b570765e7314/content"] },
  { id := "fnip1ProteinDeficiency__impairedBCellDevelopment", agent := s_fnip1ProteinDeficiency, target := .process s_impairedBCellDevelopment, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["url:https://repositorio.udd.cl/server/api/core/bitstreams/a9d54a3e-518c-4beb-ac3d-b570765e7314/content"] },
  { id := "fnip1ProteinDeficiency__increasedBCellMitochondrialAbundance", agent := s_fnip1ProteinDeficiency, target := .phenotype s_increasedBCellMitochondrialAbundance, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["url:https://repositorio.udd.cl/server/api/core/bitstreams/a9d54a3e-518c-4beb-ac3d-b570765e7314/content"] },
  { id := "fnip1ProteinDeficiency__increasedBCellMitochondrialActivitySignal", agent := s_fnip1ProteinDeficiency, target := .phenotype s_increasedBCellMitochondrialActivitySignal, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["url:https://repositorio.udd.cl/server/api/core/bitstreams/a9d54a3e-518c-4beb-ac3d-b570765e7314/content"] },
  { id := "fnip1ProteinDeficiency__increasedBCellAKTPhosphorylation", agent := s_fnip1ProteinDeficiency, target := .phenotype s_increasedBCellAKTPhosphorylation, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["url:https://repositorio.udd.cl/server/api/core/bitstreams/a9d54a3e-518c-4beb-ac3d-b570765e7314/content"] },
  { id := "fnip1ProteinDeficiency__increasedBCell4EBP1Phosphorylation", agent := s_fnip1ProteinDeficiency, target := .phenotype s_increasedBCell4EBP1Phosphorylation, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["url:https://repositorio.udd.cl/server/api/core/bitstreams/a9d54a3e-518c-4beb-ac3d-b570765e7314/content"] },
  { id := "truncatedLRRC8AProtein__impairedBCellDevelopment", agent := s_truncatedLRRC8AProtein, target := .process s_impairedBCellDevelopment, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 14660746, polarity := .supports, snippet := "These results indicate that LRRC8 is responsible for the B cell deficiency in this patient and is required for B cell development." }] },
  { id := "impairedTOP2BActivity__impairedBCellDevelopment", agent := s_impairedTOP2BActivity, target := .process s_impairedBCellDevelopment, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 31409799, polarity := .supports, snippet := "Immunophenotyping demonstrated that the bone marrow of Top2b−/−mb1-cre mice have fewer PrePro B cells, Pre B, and immature B cells compared to control mice (Fig. 3K)." }] },
  { id := "impairedBCellDevelopment__reducedCirculatingBCellOutput", agent := s_impairedBCellDevelopment, target := .phenotype s_reducedCirculatingBCellOutput, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 31696364, polarity := .supports, snippet := "Autosomal recessive agammaglobulinemia (ARA) is a primary immunodeficiency characterized by absent peripheral B cells, severe hypogammaglobulinemia, and absent BTK gene mutations." }] },
  { id := "reducedCirculatingBCellOutput__reducedImmunoglobulinProduction", agent := s_reducedCirculatingBCellOutput, target := .process s_reducedImmunoglobulinProduction, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 31696364, polarity := .supports, snippet := "Autosomal recessive agammaglobulinemia (ARA) is a primary immunodeficiency characterized by absent peripheral B cells, severe hypogammaglobulinemia, and absent BTK gene mutations." }] },
  { id := "reducedCirculatingBCellOutput__decreasedTotalBCellCount", agent := s_reducedCirculatingBCellOutput, target := .phenotype p_decreasedTotalBCellCount, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 31696364, polarity := .supports, snippet := "Autosomal recessive agammaglobulinemia (ARA) is a primary immunodeficiency characterized by absent peripheral B cells, severe hypogammaglobulinemia, and absent BTK gene mutations." }] },
  { id := "reducedImmunoglobulinProduction__deficientAntibodyMediatedHostDefense", agent := s_reducedImmunoglobulinProduction, target := .process s_deficientAntibodyMediatedHostDefense, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["url:https://pure.eur.nl/ws/portalfiles/portal/198591090/1-s2.0-S0006497125002174-main.pdf"] },
  { id := "reducedImmunoglobulinProduction__agammaglobulinemia", agent := s_reducedImmunoglobulinProduction, target := .phenotype p_agammaglobulinemia, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 31696364, polarity := .supports, snippet := "Autosomal recessive agammaglobulinemia (ARA) is a primary immunodeficiency characterized by absent peripheral B cells, severe hypogammaglobulinemia, and absent BTK gene mutations." }] },
  { id := "reducedImmunoglobulinProduction__decreasedCirculatingIgG", agent := s_reducedImmunoglobulinProduction, target := .phenotype p_decreasedCirculatingIgG, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 31696364, polarity := .supports, snippet := "Autosomal recessive agammaglobulinemia (ARA) is a primary immunodeficiency characterized by absent peripheral B cells, severe hypogammaglobulinemia, and absent BTK gene mutations." }] },
  { id := "reducedImmunoglobulinProduction__decreasedCirculatingIgA", agent := s_reducedImmunoglobulinProduction, target := .phenotype p_decreasedCirculatingIgA, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 31696364, polarity := .supports, snippet := "Autosomal recessive agammaglobulinemia (ARA) is a primary immunodeficiency characterized by absent peripheral B cells, severe hypogammaglobulinemia, and absent BTK gene mutations." }] },
  { id := "reducedImmunoglobulinProduction__decreasedCirculatingIgM", agent := s_reducedImmunoglobulinProduction, target := .phenotype p_decreasedCirculatingIgM, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 31696364, polarity := .supports, snippet := "Autosomal recessive agammaglobulinemia (ARA) is a primary immunodeficiency characterized by absent peripheral B cells, severe hypogammaglobulinemia, and absent BTK gene mutations." }] },
  { id := "deficientAntibodyMediatedHostDefense__recurrentInfections", agent := s_deficientAntibodyMediatedHostDefense, target := .phenotype p_recurrentInfections, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["url:https://pure.eur.nl/ws/portalfiles/portal/198591090/1-s2.0-S0006497125002174-main.pdf"] },
  { id := "deficientAntibodyMediatedHostDefense__recurrentOtitisMedia", agent := s_deficientAntibodyMediatedHostDefense, target := .phenotype p_recurrentOtitisMedia, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["url:https://pure.eur.nl/ws/portalfiles/portal/198591090/1-s2.0-S0006497125002174-main.pdf"] },
  { id := "deficientAntibodyMediatedHostDefense__recurrentSinusitis", agent := s_deficientAntibodyMediatedHostDefense, target := .phenotype p_recurrentSinusitis, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["url:https://pure.eur.nl/ws/portalfiles/portal/198591090/1-s2.0-S0006497125002174-main.pdf"] },
  { id := "deficientAntibodyMediatedHostDefense__recurrentPneumonia", agent := s_deficientAntibodyMediatedHostDefense, target := .phenotype p_recurrentPneumonia, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["url:https://pure.eur.nl/ws/portalfiles/portal/198591090/1-s2.0-S0006497125002174-main.pdf"] },
  { id := "deficientAntibodyMediatedHostDefense__sepsis", agent := s_deficientAntibodyMediatedHostDefense, target := .phenotype p_sepsis, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["url:https://pure.eur.nl/ws/portalfiles/portal/198591090/1-s2.0-S0006497125002174-main.pdf"] },
  { id := "deficientAntibodyMediatedHostDefense__meningitis", agent := s_deficientAntibodyMediatedHostDefense, target := .phenotype p_meningitis, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["url:https://pure.eur.nl/ws/portalfiles/portal/198591090/1-s2.0-S0006497125002174-main.pdf"] },
  { id := "deficientAntibodyMediatedHostDefense__septicArthritis", agent := s_deficientAntibodyMediatedHostDefense, target := .phenotype p_septicArthritis, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["url:https://pure.eur.nl/ws/portalfiles/portal/198591090/1-s2.0-S0006497125002174-main.pdf"] },
  { id := "deficientAntibodyMediatedHostDefense__cellulitis", agent := s_deficientAntibodyMediatedHostDefense, target := .phenotype p_cellulitis, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["url:https://pure.eur.nl/ws/portalfiles/portal/198591090/1-s2.0-S0006497125002174-main.pdf"] },
  { id := "deficientAntibodyMediatedHostDefense__infectionAssociatedAirwayInjury", agent := s_deficientAntibodyMediatedHostDefense, target := .phenotype s_infectionAssociatedAirwayInjury, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["url:https://pure.eur.nl/ws/portalfiles/portal/198591090/1-s2.0-S0006497125002174-main.pdf"] },
  { id := "deficientAntibodyMediatedHostDefense__unusualEnteroviralInfection", agent := s_deficientAntibodyMediatedHostDefense, target := .phenotype p_unusualEnteroviralInfection, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["url:https://pure.eur.nl/ws/portalfiles/portal/198591090/1-s2.0-S0006497125002174-main.pdf"] },
  { id := "infectionAssociatedAirwayInjury__bronchiectasis", agent := s_infectionAssociatedAirwayInjury, target := .phenotype p_bronchiectasis, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["url:https://pure.eur.nl/ws/portalfiles/portal/198591090/1-s2.0-S0006497125002174-main.pdf"] },
  { id := "biallelicSLC39A7Variants__reducedZIP7ZincTransport", agent := s_biallelicSLC39A7Variants, target := .phenotype s_reducedZIP7ZincTransport, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 30718914, polarity := .supports, snippet := "In keeping with hypomorphic behavior, the Zn2+ signal generated by either mutant ZIP7 was significantly reduced compared with WT (Fig. 2h), despite similar amounts of protein expression" }] },
  { id := "biallelicSLC39A7Variants__abnormalSkinBlistering", agent := s_biallelicSLC39A7Variants, target := .phenotype p_abnormalSkinBlistering, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 30718914, polarity := .supports, snippet := "(P1 and P2, family 1) additionally showed severe blistering dermatosis (Fig. 1b), failure to thrive and thrombocytopenia, prompting hematopoietic stem cell transplantation; this resulted in cure of immunologic abnormalities and amelioration of skin disease." }] },
  { id := "biallelicSLC39A7Variants__thrombocytopenia", agent := s_biallelicSLC39A7Variants, target := .phenotype p_thrombocytopenia, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 30718914, polarity := .supports, snippet := "(P1 and P2, family 1) additionally showed severe blistering dermatosis (Fig. 1b), failure to thrive and thrombocytopenia, prompting hematopoietic stem cell transplantation; this resulted in cure of immunologic abnormalities and amelioration of skin disease." }] },
  { id := "biallelicSLC39A7Variants__failureToThrive", agent := s_biallelicSLC39A7Variants, target := .phenotype p_failureToThrive, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 30718914, polarity := .supports, snippet := "(P1 and P2, family 1) additionally showed severe blistering dermatosis (Fig. 1b), failure to thrive and thrombocytopenia, prompting hematopoietic stem cell transplantation; this resulted in cure of immunologic abnormalities and amelioration of skin disease." }] },
  { id := "reducedZIP7ZincTransport__reducedBCellCytosolicFreeZinc", agent := s_reducedZIP7ZincTransport, target := .phenotype s_reducedBCellCytosolicFreeZinc, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 30718914, polarity := .supports, snippet := "Cytoplasmic Zn2+ concentrations were indeed lower in mutant compared to WT cells, whereas ER Zn2+ amounts were equivalent" }] },
  { id := "reducedBCellCytosolicFreeZinc__increasedBCellPhosphataseActivity", agent := s_reducedBCellCytosolicFreeZinc, target := .phenotype s_increasedBCellPhosphataseActivity, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 30718914, polarity := .supports, snippet := "Our data suggest that ZIP7 hypofunction likewise impedes signalling by the nascent BCR during positive selection, and that this may be in part due to defective Zn2+-dependent inhibition of phosphatase activity." }] },
  { id := "increasedBCellPhosphataseActivity__reducedBCellReceptorSignaling", agent := s_increasedBCellPhosphataseActivity, target := .phenotype s_reducedBCellReceptorSignaling, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 30718914, polarity := .supports, snippet := "Our data suggest that ZIP7 hypofunction likewise impedes signalling by the nascent BCR during positive selection, and that this may be in part due to defective Zn2+-dependent inhibition of phosphatase activity." }] },
  { id := "reducedBCellReceptorSignaling__impairedZIP7DependentBCellMaturation", agent := s_reducedBCellReceptorSignaling, target := .phenotype s_impairedZIP7DependentBCellMaturation, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 30718914, polarity := .supports, snippet := "Our data suggest that ZIP7 hypofunction likewise impedes signalling by the nascent BCR during positive selection, and that this may be in part due to defective Zn2+-dependent inhibition of phosphatase activity." }] },
  { id := "impairedZIP7DependentBCellMaturation__reducedCirculatingBCellOutput", agent := s_impairedZIP7DependentBCellMaturation, target := .phenotype s_reducedCirculatingBCellOutput, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 30718914, polarity := .supports, snippet := "Eight weeks after BM transfer, our analysis confirmed a B cell intrinsic block in development, which was most evident in a failure to progress from the late pre-B (FrD) to immature B (FrE) cell stage, with no residual mutant cells in the recirculating FrF population" }] }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0011096", "autosomal agammaglobulinemia"⟩
  source := "DisMech Autosomal_Agammaglobulinemia.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_agammaglobulinemia, p_decreasedTotalBCellCount, p_decreasedCirculatingIgG, p_decreasedCirculatingIgA, p_decreasedCirculatingIgM, p_recurrentInfections, p_recurrentOtitisMedia, p_recurrentSinusitis, p_recurrentPneumonia, p_bronchiectasis, p_sepsis, p_meningitis, p_septicArthritis, p_cellulitis, p_chronicDiarrhea, p_conjunctivitis, p_absentTonsils, p_neutropenia, p_hypertrophicCardiomyopathy, p_failureToThrive, p_osteomyelitis, p_colitis, p_inflammatoryArthritis, p_autoimmuneThrombocytopenia, p_typeIDiabetesMellitus, p_neurodevelopmentalDelay, p_abnormalSkinBlistering, p_thrombocytopenia, p_bAcuteLymphoblasticLeukemia, p_unusualEnteroviralInfection, p_abnormalFacialShape]
  genes := [g_ighm, g_igll1, g_cd79a, g_cd79b, g_blnk, g_lrrc8a, g_pik3r1, g_tcf3, g_slc39a7, g_spi1, g_fnip1, g_top2b, g_pik3cd]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.stepsWith .relatedTerm,
    skeleton.sharedIds, skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==
  (31, 4, 27, 0, 0, 0, 0, 31, 0, 13)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (55, 30, 25, 0, 0, 33, 23)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.AutosomalAgammaglobulinemia
