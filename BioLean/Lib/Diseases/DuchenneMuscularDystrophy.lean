import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `Duchenne_Muscular_Dystrophy.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.DuchenneMuscularDystrophy
open BioLean.Disease

/-! ## Steps -/

def s_dmdLossOfFunctionVariants : Entity .phenotype := ⟨"BIOLEAN:duchenne_muscular_dystrophy.dmd_loss_of_function_variants", "DMD Loss-of-Function Variants"⟩
def s_exonSkippingAmenableDMDPreMRNAProcessingVulnerability : Entity .phenotype := ⟨"BIOLEAN:duchenne_muscular_dystrophy.exon_skipping_amenable_dmd_pre_mrna_processing_vulnerability", "Exon-Skipping-Amenable DMD Pre-mRNA Processing Vulnerability"⟩
def s_dmdASODirectedExonSkipping : Entity .process := ⟨"GO:0008380", "RNA splicing"⟩
def s_restoredInFrameDMDTranscriptAndDystrophinExpression : Entity .process := ⟨"GO:0006412", "translation"⟩
def s_cnsDystrophinIsoformDeficiency : Entity .phenotype := ⟨"BIOLEAN:duchenne_muscular_dystrophy.cns_dystrophin_isoform_deficiency", "CNS Dystrophin Isoform Deficiency"⟩
def s_dystrophinDeficiency : Entity .phenotype := ⟨"BIOLEAN:duchenne_muscular_dystrophy.dystrophin_deficiency", "Dystrophin Deficiency"⟩
def s_dystrophinGlycoproteinComplexDestabilization : Entity .phenotype := ⟨"BIOLEAN:duchenne_muscular_dystrophy.dystrophin_glycoprotein_complex_destabilization", "Dystrophin-Glycoprotein Complex Destabilization"⟩
def s_sarcolemmalFragility : Entity .process := ⟨"GO:0007009", "plasma membrane organization"⟩
def s_calciumInflux : Entity .process := ⟨"GO:0060402", "calcium ion transport into cytosol"⟩
def s_mitochondrialDysfunction : Entity .phenotype := ⟨"BIOLEAN:duchenne_muscular_dystrophy.mitochondrial_dysfunction", "Mitochondrial Dysfunction"⟩
def s_trpcSOCEMediatedCalciumEntry : Entity .phenotype := ⟨"BIOLEAN:duchenne_muscular_dystrophy.trpc_soce_mediated_calcium_entry", "TRPC/SOCE-mediated Calcium Entry"⟩
def s_myofiberNecrosis : Entity .phenotype := ⟨"BIOLEAN:duchenne_muscular_dystrophy.myofiber_necrosis", "Myofiber Necrosis"⟩
def s_failedSatelliteCellRegeneration : Entity .phenotype := ⟨"BIOLEAN:duchenne_muscular_dystrophy.failed_satellite_cell_regeneration", "Failed Satellite Cell Regeneration"⟩
def s_chronicMuscleInflammation : Entity .process := (⟨"GO:0006954", "inflammatory response"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0000235", "macrophage"⟩ : Entity .cellType) }
def s_fibrofattyMuscleReplacement : Entity .phenotype := ⟨"BIOLEAN:duchenne_muscular_dystrophy.fibrofatty_muscle_replacement", "Fibrofatty Muscle Replacement"⟩
def s_progressiveMuscleDegeneration : Entity .phenotype := ⟨"BIOLEAN:duchenne_muscular_dystrophy.progressive_muscle_degeneration", "Progressive Muscle Degeneration"⟩
def s_respiratoryMuscleWeakness : Entity .process := (⟨"GO:0003009", "skeletal muscle contraction"⟩ : Entity .process).inCtx { cellType := some (⟨"CL:0000188", "cell of skeletal muscle"⟩ : Entity .cellType) }
def s_cardiacMyocyteInjury : Entity .phenotype := ⟨"BIOLEAN:duchenne_muscular_dystrophy.cardiac_myocyte_injury", "Cardiac Myocyte Injury"⟩
def s_myocardialFibrosis : Entity .process := ⟨"GO:0030198", "extracellular matrix organization"⟩

/-! ## Symptoms and other link targets -/

def p_progressiveMuscleWeakness : Entity .phenotype := ⟨"HP:0003323", "Progressive muscle weakness"⟩
def p_lossOfAmbulation : Entity .phenotype := ⟨"HP:0002505", "Loss of ambulation"⟩
def p_gowersSign : Entity .phenotype := ⟨"HP:0003391", "Gowers sign"⟩
def p_pseudohypertrophyOfCalves : Entity .phenotype := ⟨"HP:0003707", "Calf muscle pseudohypertrophy"⟩
def p_elevatedCreatineKinase : Entity .phenotype := ⟨"HP:0003236", "Elevated circulating creatine kinase activity"⟩
def p_cardiomyopathy : Entity .phenotype := ⟨"HP:0001644", "Dilated cardiomyopathy"⟩
def p_respiratoryInsufficiency : Entity .phenotype := ⟨"HP:0002093", "Respiratory insufficiency"⟩
def p_motorDelay : Entity .phenotype := ⟨"HP:0001270", "Motor delay"⟩
def p_proximalMuscleWeakness : Entity .phenotype := ⟨"HP:0003701", "Proximal muscle weakness"⟩
def p_waddlingGait : Entity .phenotype := ⟨"HP:0002515", "Waddling gait"⟩
def p_skeletalMuscleAtrophy : Entity .phenotype := ⟨"HP:0003202", "Skeletal muscle atrophy"⟩
def p_flexionContracture : Entity .phenotype := ⟨"HP:0001371", "Flexion contracture"⟩
def p_scoliosis : Entity .phenotype := ⟨"HP:0002650", "Scoliosis"⟩
def p_delayedSpeechAndLanguageDevelopment : Entity .phenotype := ⟨"HP:0000750", "Delayed speech and language development"⟩
def p_globalDevelopmentalDelay : Entity .phenotype := ⟨"HP:0001263", "Global developmental delay"⟩
def p_specificLearningDisability : Entity .phenotype := ⟨"HP:0001328", "Specific learning disability"⟩
def p_cognitiveImpairment : Entity .phenotype := ⟨"HP:0100543", "Cognitive impairment"⟩

/-! ## Genes -/

def g_dmd : Entity .gene := ⟨"HGNC:2928", "DMD"⟩
def g_ltbp4 : Entity .gene := ⟨"HGNC:6717", "LTBP4"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "DMD Loss-of-Function Variants", target := .phenotype s_dmdLossOfFunctionVariants, curie := s_dmdLossOfFunctionVariants.curie,
    grounding := .noTerm, annotations := [{ slot := "gene", curie := "hgnc:2928", label := "DMD", modifier := "DECREASED" }] },
  { name := "Exon-Skipping-Amenable DMD Pre-mRNA Processing Vulnerability", target := .phenotype s_exonSkippingAmenableDMDPreMRNAProcessingVulnerability, curie := s_exonSkippingAmenableDMDPreMRNAProcessingVulnerability.curie,
    grounding := .relatedTerm, annotations := [{ slot := "gene", curie := "hgnc:2928", label := "DMD" }, { slot := "biological_processes", curie := "GO:0008380", label := "RNA splicing" }] },
  { name := "DMD ASO-Directed Exon Skipping", target := .process s_dmdASODirectedExonSkipping, curie := s_dmdASODirectedExonSkipping.curie,
    grounding := .term, annotations := [{ slot := "gene", curie := "hgnc:2928", label := "DMD" }, { slot := "biological_processes", curie := "GO:0008380", label := "RNA splicing" }] },
  { name := "Restored In-Frame DMD Transcript and Dystrophin Expression", target := .process s_restoredInFrameDMDTranscriptAndDystrophinExpression, curie := s_restoredInFrameDMDTranscriptAndDystrophinExpression.curie,
    grounding := .term, annotations := [{ slot := "gene", curie := "hgnc:2928", label := "DMD" }, { slot := "biological_processes", curie := "GO:0006412", label := "translation", modifier := "INCREASED" }] },
  { name := "CNS Dystrophin Isoform Deficiency", target := .phenotype s_cnsDystrophinIsoformDeficiency, curie := s_cnsDystrophinIsoformDeficiency.curie,
    grounding := .relatedTerm, annotations := [{ slot := "gene", curie := "hgnc:2928", label := "DMD", modifier := "DECREASED" }, { slot := "cell_types", curie := "CL:0000540", label := "neuron" }, { slot := "biological_processes", curie := "GO:0050890", label := "cognition", modifier := "DECREASED" }] },
  { name := "Dystrophin Deficiency", target := .phenotype s_dystrophinDeficiency, curie := s_dystrophinDeficiency.curie,
    grounding := .relatedTerm, annotations := [{ slot := "gene", curie := "hgnc:2928", label := "DMD", modifier := "DECREASED" }, { slot := "cell_types", curie := "CL:0000188", label := "cell of skeletal muscle" }, { slot := "cell_types", curie := "CL:0000746", label := "cardiac muscle cell" }, { slot := "biological_processes", curie := "GO:0007009", label := "plasma membrane organization", modifier := "DECREASED" }] },
  { name := "Dystrophin-Glycoprotein Complex Destabilization", target := .phenotype s_dystrophinGlycoproteinComplexDestabilization, curie := s_dystrophinGlycoproteinComplexDestabilization.curie,
    grounding := .relatedTerm, annotations := [{ slot := "cell_types", curie := "CL:0000188", label := "cell of skeletal muscle" }, { slot := "cell_types", curie := "CL:0000746", label := "cardiac muscle cell" }, { slot := "biological_processes", curie := "GO:0007009", label := "plasma membrane organization", modifier := "DECREASED" }] },
  { name := "Sarcolemmal Fragility", target := .process s_sarcolemmalFragility, curie := s_sarcolemmalFragility.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000188", label := "cell of skeletal muscle" }, { slot := "cell_types", curie := "CL:0000746", label := "cardiac muscle cell" }, { slot := "biological_processes", curie := "GO:0007009", label := "plasma membrane organization", modifier := "DECREASED" }] },
  { name := "Calcium Influx", target := .process s_calciumInflux, curie := s_calciumInflux.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000188", label := "cell of skeletal muscle" }, { slot := "cell_types", curie := "CL:0000746", label := "cardiac muscle cell" }, { slot := "biological_processes", curie := "GO:0060402", label := "calcium ion transport into cytosol", modifier := "INCREASED" }] },
  { name := "Mitochondrial Dysfunction", target := .phenotype s_mitochondrialDysfunction, curie := s_mitochondrialDysfunction.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000188", label := "cell of skeletal muscle" }, { slot := "cell_types", curie := "CL:0000746", label := "cardiac muscle cell" }, { slot := "biological_processes", curie := "GO:0006851", label := "mitochondrial calcium ion transmembrane transport", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0006754", label := "ATP biosynthetic process", modifier := "DECREASED" }] },
  { name := "TRPC/SOCE-mediated Calcium Entry", target := .phenotype s_trpcSOCEMediatedCalciumEntry, curie := s_trpcSOCEMediatedCalciumEntry.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000188", label := "cell of skeletal muscle" }, { slot := "cell_types", curie := "CL:0000746", label := "cardiac muscle cell" }, { slot := "biological_processes", curie := "GO:0002115", label := "store-operated calcium entry", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0070588", label := "calcium ion transmembrane transport", modifier := "INCREASED" }] },
  { name := "Myofiber Necrosis", target := .phenotype s_myofiberNecrosis, curie := s_myofiberNecrosis.curie,
    grounding := .noTerm, annotations := [{ slot := "cell_types", curie := "CL:0000188", label := "cell of skeletal muscle" }] },
  { name := "Failed Satellite Cell Regeneration", target := .phenotype s_failedSatelliteCellRegeneration, curie := s_failedSatelliteCellRegeneration.curie,
    grounding := .noTerm, annotations := [{ slot := "cell_types", curie := "CL:0008011", label := "skeletal muscle satellite stem cell" }] },
  { name := "Chronic Muscle Inflammation", target := .process s_chronicMuscleInflammation, curie := s_chronicMuscleInflammation.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000235", label := "macrophage" }, { slot := "biological_processes", curie := "GO:0006954", label := "inflammatory response", modifier := "INCREASED" }] },
  { name := "Fibrofatty Muscle Replacement", target := .phenotype s_fibrofattyMuscleReplacement, curie := s_fibrofattyMuscleReplacement.curie,
    grounding := .relatedTerm, annotations := [{ slot := "cell_types", curie := "CL:0000057", label := "fibroblast" }, { slot := "cell_types", curie := "CL:0000136", label := "adipocyte" }, { slot := "biological_processes", curie := "GO:0030198", label := "extracellular matrix organization", modifier := "INCREASED" }] },
  { name := "Progressive Muscle Degeneration", target := .phenotype s_progressiveMuscleDegeneration, curie := s_progressiveMuscleDegeneration.curie,
    grounding := .relatedTerm, annotations := [{ slot := "cell_types", curie := "CL:0000188", label := "cell of skeletal muscle" }, { slot := "biological_processes", curie := "GO:0003009", label := "skeletal muscle contraction", modifier := "DECREASED" }] },
  { name := "Respiratory Muscle Weakness", target := .process s_respiratoryMuscleWeakness, curie := s_respiratoryMuscleWeakness.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000188", label := "cell of skeletal muscle" }, { slot := "biological_processes", curie := "GO:0003009", label := "skeletal muscle contraction", modifier := "DECREASED" }] },
  { name := "Cardiac Myocyte Injury", target := .phenotype s_cardiacMyocyteInjury, curie := s_cardiacMyocyteInjury.curie,
    grounding := .relatedTerm, annotations := [{ slot := "cell_types", curie := "CL:0000746", label := "cardiac muscle cell" }, { slot := "biological_processes", curie := "GO:0060048", label := "cardiac muscle contraction", modifier := "DECREASED" }] },
  { name := "Myocardial Fibrosis", target := .process s_myocardialFibrosis, curie := s_myocardialFibrosis.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:0000746", label := "cardiac muscle cell" }, { slot := "cell_types", curie := "CL:0000057", label := "fibroblast" }, { slot := "biological_processes", curie := "GO:0030198", label := "extracellular matrix organization", modifier := "INCREASED" }] }
]

def links : List UnsignedLink := [
  { id := "dmdLossOfFunctionVariants__dystrophinDeficiency", agent := s_dmdLossOfFunctionVariants, target := .phenotype s_dystrophinDeficiency, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 16770791, polarity := .supports, snippet := "In Duchenne patients, mutations induce a shift in the reading frame leading to prematurely truncated, dysfunctional dystrophins." }] },
  { id := "dmdLossOfFunctionVariants__exonSkippingAmenableDMDPreMRNAProcessingVulnerability", agent := s_dmdLossOfFunctionVariants, target := .phenotype s_exonSkippingAmenableDMDPreMRNAProcessingVulnerability, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 29752304, polarity := .supports, snippet := "Clinical study 202 was an observational, open-label extension of the randomized, controlled study 201 assessing the safety and efficacy of eteplirsen in patients with DMD with a confirmed mutation in the DMD gene amenable to correction by skipping of exon 51." }] },
  { id := "dmdLossOfFunctionVariants__cnsDystrophinIsoformDeficiency", agent := s_dmdLossOfFunctionVariants, target := .phenotype s_cnsDystrophinIsoformDeficiency, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES" },
  { id := "exonSkippingAmenableDMDPreMRNAProcessingVulnerability__dmdASODirectedExonSkipping", agent := s_exonSkippingAmenableDMDPreMRNAProcessingVulnerability, target := .process s_dmdASODirectedExonSkipping, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 29752304, polarity := .supports, snippet := "Reverse transcription PCR analysis and sequencing of the newly formed splice junction confirmed that 100% of treated patients displayed the expected skipped exon 51 sequence." }] },
  { id := "dmdASODirectedExonSkipping__restoredInFrameDMDTranscriptAndDystrophinExpression", agent := s_dmdASODirectedExonSkipping, target := .process s_restoredInFrameDMDTranscriptAndDystrophinExpression, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 32139505, polarity := .supports, snippet := "A significant increase in exon 53 skipping was associated with ∼16-fold increase over baseline in dystrophin protein expression at week 48, with a mean percent normal dystrophin protein standard of 1.019% (range, 0.09%-4.30%)." }] },
  { id := "cnsDystrophinIsoformDeficiency__delayedSpeechAndLanguageDevelopment", agent := s_cnsDystrophinIsoformDeficiency, target := .phenotype p_delayedSpeechAndLanguageDevelopment, targetKind := .symptom },
  { id := "cnsDystrophinIsoformDeficiency__globalDevelopmentalDelay", agent := s_cnsDystrophinIsoformDeficiency, target := .phenotype p_globalDevelopmentalDelay, targetKind := .symptom },
  { id := "cnsDystrophinIsoformDeficiency__specificLearningDisability", agent := s_cnsDystrophinIsoformDeficiency, target := .phenotype p_specificLearningDisability, targetKind := .symptom },
  { id := "cnsDystrophinIsoformDeficiency__cognitiveImpairment", agent := s_cnsDystrophinIsoformDeficiency, target := .phenotype p_cognitiveImpairment, targetKind := .symptom },
  { id := "dystrophinDeficiency__dystrophinGlycoproteinComplexDestabilization", agent := s_dystrophinDeficiency, target := .phenotype s_dystrophinGlycoproteinComplexDestabilization, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 15117830, polarity := .supports, snippet := "Dystrophin, the protein product of the Duchenne and X-linked dilated cardiomyopathy locus, links cytoskeletal and membrane elements." }] },
  { id := "dystrophinGlycoproteinComplexDestabilization__sarcolemmalFragility", agent := s_dystrophinGlycoproteinComplexDestabilization, target := .process s_sarcolemmalFragility, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 15117830, polarity := .supports, snippet := "Animal models of DGC mutants have shown that destabilization of the DGC leads to membrane fragility and loss of membrane integrity, resulting in degeneration of skeletal muscle and cardiomyocytes." }] },
  { id := "dystrophinGlycoproteinComplexDestabilization__cardiacMyocyteInjury", agent := s_dystrophinGlycoproteinComplexDestabilization, target := .phenotype s_cardiacMyocyteInjury, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 15117830, polarity := .supports, snippet := "Animal models of DGC mutants have shown that destabilization of the DGC leads to membrane fragility and loss of membrane integrity, resulting in degeneration of skeletal muscle and cardiomyocytes." }] },
  { id := "sarcolemmalFragility__calciumInflux", agent := s_sarcolemmalFragility, target := .process s_calciumInflux, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 1497954, polarity := .supports, snippet := "Partial failure of the pump would result in intracellular accumulation of calcium, hypercontractions of the sarcomeres, rupture of the cell membrane, massive influx of calcium and cell necrosis." }] },
  { id := "sarcolemmalFragility__trpcSOCEMediatedCalciumEntry", agent := s_sarcolemmalFragility, target := .phenotype s_trpcSOCEMediatedCalciumEntry, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 19864620, polarity := .supports, snippet := "TRPC channels are key disease initiators downstream of the unstable membrane that characterizes many types of muscular dystrophy." }] },
  { id := "calciumInflux__myofiberNecrosis", agent := s_calciumInflux, target := .phenotype s_myofiberNecrosis, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 1497954, polarity := .supports, snippet := "Partial failure of the pump would result in intracellular accumulation of calcium, hypercontractions of the sarcomeres, rupture of the cell membrane, massive influx of calcium and cell necrosis." }] },
  { id := "calciumInflux__mitochondrialDysfunction", agent := s_calciumInflux, target := .phenotype s_mitochondrialDysfunction, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 37435300, polarity := .supports, snippet := "Further damage in the muscle can also be the result of calcium-mediated changes in mitochondrial function, which can lead to a reduction in ATP production and loss of membrane potential" }] },
  { id := "mitochondrialDysfunction__myofiberNecrosis", agent := s_mitochondrialDysfunction, target := .phenotype s_myofiberNecrosis, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 26088163, polarity := .supports, snippet := "Calcium- and ROS-induced MPTP-opening results in depolarization and swelling of the mitochondria leading to loss of energy production and ultimately the rupture of this organelle and myofiber necrosis" },
      { pmid := 26088163, polarity := .supports, snippet := "Genetic data in mice shows that making mitochondria insensitive to calcium overload reduces myofiber death and MD." }] },
  { id := "trpcSOCEMediatedCalciumEntry__myofiberNecrosis", agent := s_trpcSOCEMediatedCalciumEntry, target := .phenotype s_myofiberNecrosis, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 26088163, polarity := .supports, snippet := "models with artificially elevated calcium in skeletal muscle manifest fulminant dystrophic-like disease, whereas models with enhanced calcium clearance or inhibited calcium influx are resistant to myofiber death and MD." }] },
  { id := "myofiberNecrosis__failedSatelliteCellRegeneration", agent := s_myofiberNecrosis, target := .phenotype s_failedSatelliteCellRegeneration, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 23620650, polarity := .supports, snippet := "In DMD, constant myofibre breakdown cannot be fully compensated for by satellite cell proliferation." }] },
  { id := "myofiberNecrosis__chronicMuscleInflammation", agent := s_myofiberNecrosis, target := .process s_chronicMuscleInflammation, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 23620650, polarity := .supports, snippet := "Finally, the cellular integrity is unsustainable. Myofibre necrosis and inflammation lead to fibrotic tissue remodelling." }] },
  { id := "failedSatelliteCellRegeneration__progressiveMuscleDegeneration", agent := s_failedSatelliteCellRegeneration, target := .phenotype s_progressiveMuscleDegeneration, targetKind := .step, linkType := "DIRECT" },
  { id := "chronicMuscleInflammation__fibrofattyMuscleReplacement", agent := s_chronicMuscleInflammation, target := .phenotype s_fibrofattyMuscleReplacement, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 23620650, polarity := .supports, snippet := "Inflammatory processes following muscular necrosis lead to fibrotic remodelling and finally fatty cell replacement." }] },
  { id := "fibrofattyMuscleReplacement__progressiveMuscleDegeneration", agent := s_fibrofattyMuscleReplacement, target := .phenotype s_progressiveMuscleDegeneration, targetKind := .step, linkType := "DIRECT" },
  { id := "fibrofattyMuscleReplacement__pseudohypertrophyOfCalves", agent := s_fibrofattyMuscleReplacement, target := .phenotype p_pseudohypertrophyOfCalves, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 23620650, polarity := .supports, snippet := "In DMD this phenomenon is often first seen in the posterior calf musculature, which is prone to overtraining because of its function as anti-gravity stabilizer (Fig. 1)." }] },
  { id := "progressiveMuscleDegeneration__progressiveMuscleWeakness", agent := s_progressiveMuscleDegeneration, target := .phenotype p_progressiveMuscleWeakness, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 37435300, polarity := .supports, snippet := "Duchenne muscular dystrophy (DMD) is a severe, progressive, and ultimately fatal disease of skeletal muscle wasting, respiratory insufficiency, and cardiomyopathy." }] },
  { id := "progressiveMuscleDegeneration__gowersSign", agent := s_progressiveMuscleDegeneration, target := .phenotype p_gowersSign, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES" },
  { id := "progressiveMuscleDegeneration__respiratoryMuscleWeakness", agent := s_progressiveMuscleDegeneration, target := .process s_respiratoryMuscleWeakness, targetKind := .step, linkType := "DIRECT" },
  { id := "progressiveMuscleDegeneration__lossOfAmbulation", agent := s_progressiveMuscleDegeneration, target := .phenotype p_lossOfAmbulation, targetKind := .symptom },
  { id := "progressiveMuscleDegeneration__motorDelay", agent := s_progressiveMuscleDegeneration, target := .phenotype p_motorDelay, targetKind := .symptom },
  { id := "progressiveMuscleDegeneration__proximalMuscleWeakness", agent := s_progressiveMuscleDegeneration, target := .phenotype p_proximalMuscleWeakness, targetKind := .symptom },
  { id := "progressiveMuscleDegeneration__waddlingGait", agent := s_progressiveMuscleDegeneration, target := .phenotype p_waddlingGait, targetKind := .symptom },
  { id := "progressiveMuscleDegeneration__skeletalMuscleAtrophy", agent := s_progressiveMuscleDegeneration, target := .phenotype p_skeletalMuscleAtrophy, targetKind := .symptom },
  { id := "progressiveMuscleDegeneration__flexionContracture", agent := s_progressiveMuscleDegeneration, target := .phenotype p_flexionContracture, targetKind := .symptom },
  { id := "progressiveMuscleDegeneration__scoliosis", agent := s_progressiveMuscleDegeneration, target := .phenotype p_scoliosis, targetKind := .symptom },
  { id := "respiratoryMuscleWeakness__respiratoryInsufficiency", agent := s_respiratoryMuscleWeakness, target := .phenotype p_respiratoryInsufficiency, targetKind := .symptom, linkType := "DIRECT" },
  { id := "cardiacMyocyteInjury__myocardialFibrosis", agent := s_cardiacMyocyteInjury, target := .process s_myocardialFibrosis, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 23620650, polarity := .supports, snippet := "Mortality in DMD patients is often due to respiratory or cardiac problems. In both body areas – the pulmonary and the pericardial connective tissues – the fibrotic changes in muscular dystrophy tend to be very severely expressed and they tend to influence strongly muscular function (74, 75)." }] },
  { id := "myocardialFibrosis__cardiomyopathy", agent := s_myocardialFibrosis, target := .phenotype p_cardiomyopathy, targetKind := .symptom, linkType := "DIRECT" }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0010679", "Duchenne muscular dystrophy"⟩
  source := "DisMech Duchenne_Muscular_Dystrophy.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_progressiveMuscleWeakness, p_lossOfAmbulation, p_gowersSign, p_pseudohypertrophyOfCalves, p_elevatedCreatineKinase, p_cardiomyopathy, p_respiratoryInsufficiency, p_motorDelay, p_proximalMuscleWeakness, p_waddlingGait, p_skeletalMuscleAtrophy, p_flexionContracture, p_scoliosis, p_delayedSpeechAndLanguageDevelopment, p_globalDevelopmentalDelay, p_specificLearningDisability, p_cognitiveImpairment]
  genes := [g_dmd, g_ltbp4]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.stepsWith .relatedTerm,
    skeleton.sharedIds, skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==
  (19, 7, 3, 2, 0, 7, 0, 17, 0, 2)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (37, 21, 16, 0, 0, 20, 18)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.DuchenneMuscularDystrophy
