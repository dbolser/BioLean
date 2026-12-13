import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `Sotos_Syndrome.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.SotosSyndrome
open BioLean.Disease

/-! ## Steps -/

def s_nonAllelicHomologousRecombinationAt5q35SosREPLowCopyRepeats : Entity .phenotype := ⟨"BIOLEAN:sotos_syndrome.non_allelic_homologous_recombination_at_5q35_sos_rep_low_copy_repeats", "Non-Allelic Homologous Recombination at 5q35 Sos-REP Low-Copy Repeats"⟩
def s_nsd1Haploinsufficiency : Entity .phenotype := ⟨"BIOLEAN:sotos_syndrome.nsd1_haploinsufficiency", "NSD1 Haploinsufficiency"⟩
def s_genomeWideH3K36me2Depletion : Entity .phenotype := ⟨"BIOLEAN:sotos_syndrome.genome_wide_h3k36me2_depletion", "Genome-Wide H3K36me2 Depletion"⟩
def s_intergenicDNAHypomethylationFromLossOfDNMT3ARecruitment : Entity .phenotype := ⟨"BIOLEAN:sotos_syndrome.intergenic_dna_hypomethylation_from_loss_of_dnmt3a_recruitment", "Intergenic DNA Hypomethylation from Loss of DNMT3A Recruitment"⟩
def s_lossOfDevelopmentalEnhancerPriming : Entity .phenotype := ⟨"BIOLEAN:sotos_syndrome.loss_of_developmental_enhancer_priming", "Loss of Developmental Enhancer Priming"⟩
def s_dysregulatedDevelopmentalTranscriptionalProgram : Entity .phenotype := ⟨"BIOLEAN:sotos_syndrome.dysregulated_developmental_transcriptional_program", "Dysregulated Developmental Transcriptional Program"⟩
def s_impairedCorticalNeuronalMigrationAndLaminarPositioning : Entity .process := (⟨"GO:0021795", "cerebral cortex cell migration"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0000540", "neuron"⟩ : Entity .cellType) }
def s_impairedMesendodermalLineageDifferentiation : Entity .phenotype := ⟨"BIOLEAN:sotos_syndrome.impaired_mesendodermal_lineage_differentiation", "Impaired Mesendodermal Lineage Differentiation"⟩
def s_reducedNSD1TumorSuppressorFunction : Entity .phenotype := ⟨"BIOLEAN:sotos_syndrome.reduced_nsd1_tumor_suppressor_function", "Reduced NSD1 Tumor-Suppressor Function"⟩
def s_proposedDisruptionOfSynapticDevelopment : Entity .phenotype := ⟨"BIOLEAN:sotos_syndrome.proposed_disruption_of_synaptic_development", "Proposed Disruption of Synaptic Development"⟩
def s_dysregulatedFGFMAPKERKSignaling : Entity .phenotype := ⟨"BIOLEAN:sotos_syndrome.dysregulated_fgf_mapk_erk_signaling", "Dysregulated FGF-MAPK-ERK Signaling"⟩
def s_alteredGrowthPlateChondrocyteMaturation : Entity .phenotype := ⟨"BIOLEAN:sotos_syndrome.altered_growth_plate_chondrocyte_maturation", "Altered Growth-Plate Chondrocyte Maturation"⟩
def s_impairedSuckingAndSwallowing : Entity .phenotype := ⟨"BIOLEAN:sotos_syndrome.impaired_sucking_and_swallowing", "Impaired Sucking and Swallowing"⟩

/-! ## Symptoms and other link targets -/

def p_distinctiveFacialAppearance : Entity .phenotype := ⟨"HP:0001999", "Abnormal facial shape"⟩
def p_sparseFrontotemporalHair : Entity .phenotype := ⟨"HP:0002209", "Sparse scalp hair"⟩
def p_downslantingPalpebralFissures : Entity .phenotype := ⟨"HP:0000494", "Downslanted palpebral fissures"⟩
def p_childhoodOvergrowth : Entity .phenotype := ⟨"HP:0001548", "Overgrowth"⟩
def p_macrocephaly : Entity .phenotype := ⟨"HP:0000256", "Macrocephaly"⟩
def p_advancedBoneAge : Entity .phenotype := ⟨"HP:0005616", "Accelerated skeletal maturation"⟩
def p_intellectualDisability : Entity .phenotype := ⟨"HP:0001249", "Intellectual disability"⟩
def p_autismSpectrumBehaviour : Entity .phenotype := ⟨"HP:0000729", "Autistic behavior"⟩
def p_seizures : Entity .phenotype := ⟨"HP:0001250", "Seizure"⟩
def p_ventriculomegaly : Entity .phenotype := ⟨"HP:0002119", "Ventriculomegaly"⟩
def p_congenitalHeartDefects : Entity .phenotype := ⟨"HP:0001627", "Abnormal heart morphology"⟩
def p_scoliosis : Entity .phenotype := ⟨"HP:0002650", "Scoliosis"⟩
def p_jointHyperlaxity : Entity .phenotype := ⟨"HP:0001382", "Joint hypermobility"⟩
def p_renalAnomalies : Entity .phenotype := ⟨"HP:0012210", "Abnormal renal morphology"⟩
def p_neonatalHypotonia : Entity .phenotype := ⟨"HP:0001319", "Neonatal hypotonia"⟩
def p_feedingDifficulties : Entity .phenotype := ⟨"HP:0011968", "Feeding difficulties"⟩
def p_neonatalJaundice : Entity .phenotype := ⟨"HP:0000952", "Jaundice"⟩
def p_highArchedPalate : Entity .phenotype := ⟨"HP:0000218", "High palate"⟩
def p_hearingImpairment : Entity .phenotype := ⟨"HP:0000365", "Hearing impairment"⟩
def p_neoplasia : Entity .phenotype := ⟨"HP:0002664", "Neoplasm"⟩
def p_neuroblastoma : Entity .phenotype := ⟨"HP:0003006", "Neuroblastoma"⟩
def p_sacrococcygealTeratoma : Entity .phenotype := ⟨"HP:0030736", "Sacrococcygeal teratoma"⟩
def p_attentionDeficitHyperactivityDisorder : Entity .phenotype := ⟨"HP:0007018", "Attention deficit hyperactivity disorder"⟩
def p_anxiety : Entity .phenotype := ⟨"HP:0000739", "Anxiety"⟩
def p_ophthalmologicalAbnormalities : Entity .phenotype := ⟨"HP:0000478", "Abnormality of the eye"⟩
def p_broadForehead : Entity .phenotype := ⟨"HP:0000337", "Broad forehead"⟩
def p_dolichocephaly : Entity .phenotype := ⟨"HP:0000268", "Dolichocephaly"⟩
def p_longFace : Entity .phenotype := ⟨"HP:0000276", "Long face"⟩
def p_tallChin : Entity .phenotype := ⟨"HP:0400000", "Tall chin"⟩
def p_tallStature : Entity .phenotype := ⟨"HP:0000098", "Tall stature"⟩
def p_globalDevelopmentalDelay : Entity .phenotype := ⟨"HP:0001263", "Global developmental delay"⟩
def p_motorDelay : Entity .phenotype := ⟨"HP:0001270", "Motor delay"⟩
def p_delayedSpeechAndLanguageDevelopment : Entity .phenotype := ⟨"HP:0000750", "Delayed speech and language development"⟩
def p_dysgyria : Entity .phenotype := ⟨"HP:0032398", "Dysgyria"⟩
def p_polymicrogyria : Entity .phenotype := ⟨"HP:0002126", "Polymicrogyria"⟩
def p_recurrentOtitisMedia : Entity .phenotype := ⟨"HP:0000403", "Recurrent otitis media"⟩
def p_conductiveHearingImpairment : Entity .phenotype := ⟨"HP:0000405", "Conductive hearing impairment"⟩
def p_constipation : Entity .phenotype := ⟨"HP:0002019", "Constipation"⟩
def p_gastroesophagealReflux : Entity .phenotype := ⟨"HP:0002020", "Gastroesophageal reflux"⟩
def p_vesicoureteralReflux : Entity .phenotype := ⟨"HP:0000076", "Vesicoureteral reflux"⟩
def p_pesPlanus : Entity .phenotype := ⟨"HP:0001763", "Pes planus"⟩
def p_prominentForehead : Entity .phenotype := ⟨"HP:0011220", "Prominent forehead"⟩
def p_atrialSeptalDefect : Entity .phenotype := ⟨"HP:0001631", "Atrial septal defect"⟩
def p_ventricularSeptalDefect : Entity .phenotype := ⟨"HP:0001629", "Ventricular septal defect"⟩
def p_patentDuctusArteriosus : Entity .phenotype := ⟨"HP:0001643", "Patent ductus arteriosus"⟩
def p_hippocampalMalrotation : Entity .phenotype := ⟨"HP:0034396", "Hippocampal malrotation"⟩
def p_abnormalCorpusCallosumMorphology : Entity .phenotype := ⟨"HP:0001273", "Abnormal corpus callosum morphology"⟩
def p_strabismus : Entity .phenotype := ⟨"HP:0000486", "Strabismus"⟩
def p_hypermetropia : Entity .phenotype := ⟨"HP:0000540", "Hypermetropia"⟩
def p_astigmatism : Entity .phenotype := ⟨"HP:0000483", "Astigmatism"⟩
def p_sleepDisturbance : Entity .phenotype := ⟨"HP:0002360", "Sleep disturbance"⟩
def p_aggressiveBehavior : Entity .phenotype := ⟨"HP:0000718", "Aggressive behavior"⟩
def p_selfInjuriousBehavior : Entity .phenotype := ⟨"HP:0100716", "Self-injurious behavior"⟩
def p_hypodontia : Entity .phenotype := ⟨"HP:0000668", "Hypodontia"⟩

/-! ## Genes -/

def g_nsd1 : Entity .gene := ⟨"HGNC:14234", "NSD1"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "Non-Allelic Homologous Recombination at 5q35 Sos-REP Low-Copy Repeats", target := .phenotype s_nonAllelicHomologousRecombinationAt5q35SosREPLowCopyRepeats, curie := s_nonAllelicHomologousRecombinationAt5q35SosREPLowCopyRepeats.curie,
    grounding := .noTerm, annotations := [] },
  { name := "NSD1 Haploinsufficiency", target := .phenotype s_nsd1Haploinsufficiency, curie := s_nsd1Haploinsufficiency.curie,
    grounding := .noTerm, annotations := [{ slot := "gene", curie := "hgnc:14234", label := "NSD1" }] },
  { name := "Genome-Wide H3K36me2 Depletion", target := .phenotype s_genomeWideH3K36me2Depletion, curie := s_genomeWideH3K36me2Depletion.curie,
    grounding := .severalTerms, annotations := [{ slot := "molecular_functions", curie := "GO:0140954", label := "histone H3K36 dimethyltransferase activity", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0006325", label := "chromatin organization", modifier := "DYSREGULATED" }] },
  { name := "Intergenic DNA Hypomethylation from Loss of DNMT3A Recruitment", target := .phenotype s_intergenicDNAHypomethylationFromLossOfDNMT3ARecruitment, curie := s_intergenicDNAHypomethylationFromLossOfDNMT3ARecruitment.curie,
    grounding := .severalTerms, annotations := [{ slot := "molecular_functions", curie := "GO:0003886", label := "DNA (cytosine-5-)-methyltransferase activity", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0040029", label := "epigenetic regulation of gene expression", modifier := "DYSREGULATED" }] },
  { name := "Loss of Developmental Enhancer Priming", target := .phenotype s_lossOfDevelopmentalEnhancerPriming, curie := s_lossOfDevelopmentalEnhancerPriming.curie,
    grounding := .undirectedTerm, annotations := [{ slot := "biological_processes", curie := "GO:0040029", label := "epigenetic regulation of gene expression", modifier := "DYSREGULATED" }] },
  { name := "Dysregulated Developmental Transcriptional Program", target := .phenotype s_dysregulatedDevelopmentalTranscriptionalProgram, curie := s_dysregulatedDevelopmentalTranscriptionalProgram.curie,
    grounding := .severalTerms, annotations := [{ slot := "biological_processes", curie := "GO:0006355", label := "regulation of DNA-templated transcription", modifier := "DYSREGULATED" }, { slot := "biological_processes", curie := "GO:0007399", label := "nervous system development", modifier := "DECREASED" }] },
  { name := "Impaired Cortical Neuronal Migration and Laminar Positioning", target := .process s_impairedCorticalNeuronalMigrationAndLaminarPositioning, curie := s_impairedCorticalNeuronalMigrationAndLaminarPositioning.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000540", label := "neuron" }, { slot := "biological_processes", curie := "GO:0021795", label := "cerebral cortex cell migration", modifier := "DECREASED" }] },
  { name := "Impaired Mesendodermal Lineage Differentiation", target := .phenotype s_impairedMesendodermalLineageDifferentiation, curie := s_impairedMesendodermalLineageDifferentiation.curie,
    grounding := .severalTerms, annotations := [{ slot := "biological_processes", curie := "GO:0048333", label := "mesodermal cell differentiation", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0035987", label := "endodermal cell differentiation", modifier := "DECREASED" }] },
  { name := "Reduced NSD1 Tumor-Suppressor Function", target := .phenotype s_reducedNSD1TumorSuppressorFunction, curie := s_reducedNSD1TumorSuppressorFunction.curie,
    grounding := .undirectedTerm, annotations := [{ slot := "biological_processes", curie := "GO:0006325", label := "chromatin organization", modifier := "DYSREGULATED" }] },
  { name := "Proposed Disruption of Synaptic Development", target := .phenotype s_proposedDisruptionOfSynapticDevelopment, curie := s_proposedDisruptionOfSynapticDevelopment.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Dysregulated FGF-MAPK-ERK Signaling", target := .phenotype s_dysregulatedFGFMAPKERKSignaling, curie := s_dysregulatedFGFMAPKERKSignaling.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Altered Growth-Plate Chondrocyte Maturation", target := .phenotype s_alteredGrowthPlateChondrocyteMaturation, curie := s_alteredGrowthPlateChondrocyteMaturation.curie,
    grounding := .noTerm, annotations := [] },
  { name := "Impaired Sucking and Swallowing", target := .phenotype s_impairedSuckingAndSwallowing, curie := s_impairedSuckingAndSwallowing.curie,
    grounding := .noTerm, annotations := [] }
]

def links : List UnsignedLink := [
  { id := "nonAllelicHomologousRecombinationAt5q35SosREPLowCopyRepeats__nsd1Haploinsufficiency", agent := s_nonAllelicHomologousRecombinationAt5q35SosREPLowCopyRepeats, target := .phenotype s_nsd1Haploinsufficiency, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 14517949, polarity := .supports, snippet := "We previously showed that haploinsufficiency of the NSD1 gene is the major cause of SoS, and submicroscopic deletions at 5q35, including NSD1, were found in about a half (20/42) of our patients examined." }] },
  { id := "nsd1Haploinsufficiency__genomeWideH3K36me2Depletion", agent := s_nsd1Haploinsufficiency, target := .phenotype s_genomeWideH3K36me2Depletion, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 31485078, polarity := .supports, snippet := "A global reduction of H3K36me2 in sgNsd1/2 mMSCs and sgNsd1 mESCs, most prominent at intergenic regions, was observed (Extended Data Fig. 4g,h)." },
      { pmid := 42157059, polarity := .supports, snippet := "NSD1-KO cells exhibit a substrate-specific decrease in proliferation, reduced H3K36me2 levels, and extensive DNA hypomethylation." }] },
  { id := "nsd1Haploinsufficiency__reducedNSD1TumorSuppressorFunction", agent := s_nsd1Haploinsufficiency, target := .phenotype s_reducedNSD1TumorSuppressorFunction, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["DOI:10.1073/pnas.0906831106"] },
  { id := "genomeWideH3K36me2Depletion__intergenicDNAHypomethylationFromLossOfDNMT3ARecruitment", agent := s_genomeWideH3K36me2Depletion, target := .phenotype s_intergenicDNAHypomethylationFromLossOfDNMT3ARecruitment, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 31485078, polarity := .supports, snippet := "Here we report that NSD1-mediated H3K36me2 is required for the recruitment of DNMT3A and maintenance of DNA methylation at intergenic regions." }] },
  { id := "genomeWideH3K36me2Depletion__lossOfDevelopmentalEnhancerPriming", agent := s_genomeWideH3K36me2Depletion, target := .phenotype s_lossOfDevelopmentalEnhancerPriming, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 40118455, polarity := .supports, snippet := "Mechanistically, Nsd1 directly occupies putative distal enhancers of the lineage transcription factor genes under the pluripotent cell state, where it deposits H3K36me2 to antagonize the excessive H3K27me3 and maintains the basal H3K27ac level, thereby safeguarding these gene enhancers at a primed state that responds readily to differentiation cues." }] },
  { id := "intergenicDNAHypomethylationFromLossOfDNMT3ARecruitment__dysregulatedDevelopmentalTranscriptionalProgram", agent := s_intergenicDNAHypomethylationFromLossOfDNMT3ARecruitment, target := .phenotype s_dysregulatedDevelopmentalTranscriptionalProgram, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 35094088, polarity := .supports, snippet := "These observations lead us to hypothesize that NSD1-deposited H3K36me protects bivalent genes from PRC2-mediated silencing by recruiting DNAm to PRC2 binding sites within their promoters, thereby antagonizing PRC2 activity." }] },
  { id := "lossOfDevelopmentalEnhancerPriming__dysregulatedDevelopmentalTranscriptionalProgram", agent := s_lossOfDevelopmentalEnhancerPriming, target := .phenotype s_dysregulatedDevelopmentalTranscriptionalProgram, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 40118455, polarity := .supports, snippet := "Disruption of either one of these Nsd1 modules severely abrogated H3K36me2 in mESCs and significantly impaired appropriate induction of developmental genes upon mESC differentiation." }] },
  { id := "dysregulatedDevelopmentalTranscriptionalProgram__impairedCorticalNeuronalMigrationAndLaminarPositioning", agent := s_dysregulatedDevelopmentalTranscriptionalProgram, target := .process s_impairedCorticalNeuronalMigrationAndLaminarPositioning, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 25753423, polarity := .supports, snippet := "Nsd1 knockdown in embryonic mouse brains impaired the migration and laminar positioning of cortical neurons, as observed in Apc2-/- mice, and this defect was rescued by the forced expression of Apc2." }] },
  { id := "dysregulatedDevelopmentalTranscriptionalProgram__impairedMesendodermalLineageDifferentiation", agent := s_dysregulatedDevelopmentalTranscriptionalProgram, target := .phenotype s_impairedMesendodermalLineageDifferentiation, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 40118455, polarity := .supports, snippet := "We found Nsd1 to be indispensable for the faithful differentiation of mESCs into three primary germ layers, particularly, meso-endodermal cell lineages related to the development of the heart and the skeletal system." }] },
  { id := "dysregulatedDevelopmentalTranscriptionalProgram__distinctiveFacialAppearance", agent := s_dysregulatedDevelopmentalTranscriptionalProgram, target := .phenotype p_distinctiveFacialAppearance, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 35094088, polarity := .supports, snippet := "We identified other transcriptionally and epigenetically deregulated genes that are known to regulate skeletal overgrowth and craniofacial anomalies, suggesting that perturbation of these genes contributes to the SS phenotypes." }] },
  { id := "dysregulatedDevelopmentalTranscriptionalProgram__neonatalHypotonia", agent := s_dysregulatedDevelopmentalTranscriptionalProgram, target := .phenotype p_neonatalHypotonia, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 35094088, polarity := .supports, snippet := "Other underexpressed genes are causally implicated in phenotypes less frequently observed in SS (6), including autism spectrum disorder (CTTNBP2 (29), NEO1 (33)), congenital cardiac defects (HEY1 (34), DSC2 (35)), muscle hypotonia or weakness (COL6A1 (36)), ocular defects (NECTIN3 (37), GPC4 (28)) and hypodontia (GREM2 (38), TSPEAR (39))." }] },
  { id := "dysregulatedDevelopmentalTranscriptionalProgram__autismSpectrumBehaviour", agent := s_dysregulatedDevelopmentalTranscriptionalProgram, target := .phenotype p_autismSpectrumBehaviour, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 35094088, polarity := .supports, snippet := "Other underexpressed genes are causally implicated in phenotypes less frequently observed in SS (6), including autism spectrum disorder (CTTNBP2 (29), NEO1 (33)), congenital cardiac defects (HEY1 (34), DSC2 (35)), muscle hypotonia or weakness (COL6A1 (36)), ocular defects (NECTIN3 (37), GPC4 (28)) and hypodontia (GREM2 (38), TSPEAR (39))." }] },
  { id := "dysregulatedDevelopmentalTranscriptionalProgram__ophthalmologicalAbnormalities", agent := s_dysregulatedDevelopmentalTranscriptionalProgram, target := .phenotype p_ophthalmologicalAbnormalities, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 35094088, polarity := .supports, snippet := "Other underexpressed genes are causally implicated in phenotypes less frequently observed in SS (6), including autism spectrum disorder (CTTNBP2 (29), NEO1 (33)), congenital cardiac defects (HEY1 (34), DSC2 (35)), muscle hypotonia or weakness (COL6A1 (36)), ocular defects (NECTIN3 (37), GPC4 (28)) and hypodontia (GREM2 (38), TSPEAR (39))." }] },
  { id := "dysregulatedDevelopmentalTranscriptionalProgram__hypodontia", agent := s_dysregulatedDevelopmentalTranscriptionalProgram, target := .phenotype p_hypodontia, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 35094088, polarity := .supports, snippet := "Other underexpressed genes are causally implicated in phenotypes less frequently observed in SS (6), including autism spectrum disorder (CTTNBP2 (29), NEO1 (33)), congenital cardiac defects (HEY1 (34), DSC2 (35)), muscle hypotonia or weakness (COL6A1 (36)), ocular defects (NECTIN3 (37), GPC4 (28)) and hypodontia (GREM2 (38), TSPEAR (39))." }] },
  { id := "dysregulatedDevelopmentalTranscriptionalProgram__proposedDisruptionOfSynapticDevelopment", agent := s_dysregulatedDevelopmentalTranscriptionalProgram, target := .phenotype s_proposedDisruptionOfSynapticDevelopment, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 35094088, polarity := .supports, snippet := "This suggests that cognitive impairment in SS could be caused by the silencing of bivalent genes that orchestrate synaptic assembly, since disrupted synaptic assembly is a feature of many neurodevelopmental disorders (71)." }] },
  { id := "dysregulatedDevelopmentalTranscriptionalProgram__dysregulatedFGFMAPKERKSignaling", agent := s_dysregulatedDevelopmentalTranscriptionalProgram, target := .phenotype s_dysregulatedFGFMAPKERKSignaling, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 23155469, polarity := .supports, snippet := "In order to elucidate biological pathways explaining how NSD1 haploinsufficiency results in phenotypic features such as overgrowth in SoS a comprehensive study of dermal fibroblasts from SoS patients was performed. We obtained evidence that SoS syndrome is associated with a deregulation of the MAPK/ERK signaling pathway." }] },
  { id := "impairedCorticalNeuronalMigrationAndLaminarPositioning__intellectualDisability", agent := s_impairedCorticalNeuronalMigrationAndLaminarPositioning, target := .phenotype p_intellectualDisability, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 25753423, polarity := .supports, snippet := "Thus, APC2 is a crucial target of NSD1, which provides an explanation for the intellectual disability associated with Sotos syndrome." }] },
  { id := "impairedCorticalNeuronalMigrationAndLaminarPositioning__dysgyria", agent := s_impairedCorticalNeuronalMigrationAndLaminarPositioning, target := .phenotype p_dysgyria, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 39147584, polarity := .supports, snippet := "These findings have yet to be described to this extent and correspond with recent studies that show that NSD1 participates in brain development and has interactions with other known relevant genetic pathways." }],
    otherRefs := ["url:https://repository.uantwerpen.be/docstore/d%3Airua%3A25028"] },
  { id := "impairedCorticalNeuronalMigrationAndLaminarPositioning__polymicrogyria", agent := s_impairedCorticalNeuronalMigrationAndLaminarPositioning, target := .phenotype p_polymicrogyria, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 39147584, polarity := .supports, snippet := "These findings have yet to be described to this extent and correspond with recent studies that show that NSD1 participates in brain development and has interactions with other known relevant genetic pathways." }],
    otherRefs := ["url:https://repository.uantwerpen.be/docstore/d%3Airua%3A25028"] },
  { id := "impairedMesendodermalLineageDifferentiation__congenitalHeartDefects", agent := s_impairedMesendodermalLineageDifferentiation, target := .phenotype p_congenitalHeartDefects, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 40118455, polarity := .supports, snippet := "Importantly, the above Nsd1 KO-induced defects largely recapitulate anomalies seen in the Sotos syndrome patients (such as overgrowth, advanced bone age, and congenital heart defects), supporting the relevance of our model system for dissecting the molecular mechanisms underlying pathogenesis of this syndrome." }] },
  { id := "impairedMesendodermalLineageDifferentiation__renalAnomalies", agent := s_impairedMesendodermalLineageDifferentiation, target := .phenotype p_renalAnomalies, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 40118455, polarity := .supports, snippet := "These above TFs are enriched with those known to control gastrulation and meso-endoderm formation (such as T, Gsc, Eomes, Gata4, Mixl1, Msgn1, and Snai1) (28, 29, 30), along with others reported to direct the organogenesis of various mesoderm-derived tissues such as heart (e.g., Mesp1, Mesp2, Gata6, and Tbx5) (31, 32), kidney (e.g., Lhx1) (33), hematopoietic (e.g., Runx3 and Nfatc2) (34, 35) and skeletal system (e.g., Hand1, Hand2, Twist1, Twist2, Sox9, and Six2) (36)." }] },
  { id := "reducedNSD1TumorSuppressorFunction__neoplasia", agent := s_reducedNSD1TumorSuppressorFunction, target := .phenotype p_neoplasia, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["DOI:10.1073/pnas.0906831106"] },
  { id := "proposedDisruptionOfSynapticDevelopment__intellectualDisability", agent := s_proposedDisruptionOfSynapticDevelopment, target := .phenotype p_intellectualDisability, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 35094088, polarity := .supports, snippet := "This suggests that cognitive impairment in SS could be caused by the silencing of bivalent genes that orchestrate synaptic assembly, since disrupted synaptic assembly is a feature of many neurodevelopmental disorders (71)." }] },
  { id := "proposedDisruptionOfSynapticDevelopment__globalDevelopmentalDelay", agent := s_proposedDisruptionOfSynapticDevelopment, target := .phenotype p_globalDevelopmentalDelay, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 35094088, polarity := .supports, snippet := "This suggests that cognitive impairment in SS could be caused by the silencing of bivalent genes that orchestrate synaptic assembly, since disrupted synaptic assembly is a feature of many neurodevelopmental disorders (71)." }] },
  { id := "dysregulatedFGFMAPKERKSignaling__alteredGrowthPlateChondrocyteMaturation", agent := s_dysregulatedFGFMAPKERKSignaling, target := .phenotype s_alteredGrowthPlateChondrocyteMaturation, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 23155469, polarity := .supports, snippet := "In analogy, we propose that deregulation of the MAPK/ERK pathway in SoS results in altered hypertrophic differentiation of NSD1 expressing chondrocytes and may be a determining factor in statural overgrowth and accelerated skeletal maturation in SoS." }] },
  { id := "alteredGrowthPlateChondrocyteMaturation__tallStature", agent := s_alteredGrowthPlateChondrocyteMaturation, target := .phenotype p_tallStature, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 23155469, polarity := .supports, snippet := "In analogy, we propose that deregulation of the MAPK/ERK pathway in SoS results in altered hypertrophic differentiation of NSD1 expressing chondrocytes and may be a determining factor in statural overgrowth and accelerated skeletal maturation in SoS." }] },
  { id := "alteredGrowthPlateChondrocyteMaturation__childhoodOvergrowth", agent := s_alteredGrowthPlateChondrocyteMaturation, target := .phenotype p_childhoodOvergrowth, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 23155469, polarity := .supports, snippet := "In analogy, we propose that deregulation of the MAPK/ERK pathway in SoS results in altered hypertrophic differentiation of NSD1 expressing chondrocytes and may be a determining factor in statural overgrowth and accelerated skeletal maturation in SoS." }] },
  { id := "alteredGrowthPlateChondrocyteMaturation__advancedBoneAge", agent := s_alteredGrowthPlateChondrocyteMaturation, target := .phenotype p_advancedBoneAge, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 23155469, polarity := .supports, snippet := "In analogy, we propose that deregulation of the MAPK/ERK pathway in SoS results in altered hypertrophic differentiation of NSD1 expressing chondrocytes and may be a determining factor in statural overgrowth and accelerated skeletal maturation in SoS." }] },
  { id := "impairedSuckingAndSwallowing__feedingDifficulties", agent := s_impairedSuckingAndSwallowing, target := .phenotype p_feedingDifficulties, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 17825104, polarity := .supports, snippet := "Sucking and swallowing difficulties need adjustments of baby food. Alternate methods of feeding may need to be considered such as the use of a nasogastric tube." }] }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0019349", "Sotos syndrome"⟩
  source := "DisMech Sotos_Syndrome.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_distinctiveFacialAppearance, p_sparseFrontotemporalHair, p_downslantingPalpebralFissures, p_childhoodOvergrowth, p_macrocephaly, p_advancedBoneAge, p_intellectualDisability, p_autismSpectrumBehaviour, p_seizures, p_ventriculomegaly, p_congenitalHeartDefects, p_scoliosis, p_jointHyperlaxity, p_renalAnomalies, p_neonatalHypotonia, p_feedingDifficulties, p_neonatalJaundice, p_highArchedPalate, p_hearingImpairment, p_neoplasia, p_neuroblastoma, p_sacrococcygealTeratoma, p_attentionDeficitHyperactivityDisorder, p_anxiety, p_ophthalmologicalAbnormalities, p_broadForehead, p_dolichocephaly, p_longFace, p_tallChin, p_tallStature, p_globalDevelopmentalDelay, p_motorDelay, p_delayedSpeechAndLanguageDevelopment, p_dysgyria, p_polymicrogyria, p_recurrentOtitisMedia, p_conductiveHearingImpairment, p_constipation, p_gastroesophagealReflux, p_vesicoureteralReflux, p_pesPlanus, p_prominentForehead, p_atrialSeptalDefect, p_ventricularSeptalDefect, p_patentDuctusArteriosus, p_hippocampalMalrotation, p_abnormalCorpusCallosumMorphology, p_strabismus, p_hypermetropia, p_astigmatism, p_sleepDisturbance, p_aggressiveBehavior, p_selfInjuriousBehavior, p_hypodontia]
  genes := [g_nsd1]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.stepsWith .relatedTerm,
    skeleton.sharedIds, skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==
  (13, 1, 6, 4, 2, 0, 0, 54, 0, 1)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (29, 12, 17, 0, 0, 28, 2)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.SotosSyndrome
