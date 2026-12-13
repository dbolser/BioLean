import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `Friedreich_Ataxia.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.FriedreichAtaxia
open BioLean.Disease

/-! ## Steps -/

def s_fxnGAARepeatExpansionAndEpigeneticSilencing : Entity .phenotype := ⟨"BIOLEAN:friedreich_ataxia.fxn_gaa_repeat_expansion_and_epigenetic_silencing", "FXN GAA Repeat Expansion and Epigenetic Silencing"⟩
def s_frataxinDeficiencyAndIronSulfurClusterAssemblyDefect : Entity .phenotype := ⟨"BIOLEAN:friedreich_ataxia.frataxin_deficiency_and_iron_sulfur_cluster_assembly_defect", "Frataxin Deficiency and Iron-Sulfur Cluster Assembly Defect"⟩
def s_mitochondrialBioenergeticFailureAndOxidativeStress : Entity .phenotype := ⟨"BIOLEAN:friedreich_ataxia.mitochondrial_bioenergetic_failure_and_oxidative_stress", "Mitochondrial Bioenergetic Failure and Oxidative Stress"⟩
def s_dorsalRootGanglionSensoryNeuronopathy : Entity .process := (⟨"GO:0097707", "ferroptosis"⟩ : Entity .process).inCtx { anatomy := some (⟨"UBERON:0000044", "dorsal root ganglion"⟩ : Entity .anatomy) }
def s_dentateNucleusAndSpinocerebellarTractDegeneration : Entity .phenotype := ⟨"BIOLEAN:friedreich_ataxia.dentate_nucleus_and_spinocerebellar_tract_degeneration", "Dentate Nucleus and Spinocerebellar Tract Degeneration"⟩
def s_corticospinalTractDegeneration : Entity .phenotype := ⟨"BIOLEAN:friedreich_ataxia.corticospinal_tract_degeneration", "Corticospinal Tract Degeneration"⟩
def s_cardiomyocyteMitochondrialInjury : Entity .phenotype := ⟨"BIOLEAN:friedreich_ataxia.cardiomyocyte_mitochondrial_injury", "Cardiomyocyte Mitochondrial Injury"⟩
def s_pancreaticBetaCellApoptosis : Entity .phenotype := ⟨"BIOLEAN:friedreich_ataxia.pancreatic_beta_cell_apoptosis", "Pancreatic Beta-Cell Apoptosis"⟩
def s_progressiveSkeletalDeformity : Entity .phenotype := ⟨"BIOLEAN:friedreich_ataxia.progressive_skeletal_deformity", "Progressive Skeletal Deformity"⟩

/-! ## Symptoms and other link targets -/

def p_progressiveGaitAndLimbAtaxia : Entity .phenotype := ⟨"HP:0001251", "Ataxia"⟩
def p_dysarthria : Entity .phenotype := ⟨"HP:0001260", "Dysarthria"⟩
def p_muscleWeakness : Entity .phenotype := ⟨"HP:0001324", "Muscle weakness"⟩
def p_dysphagia : Entity .phenotype := ⟨"HP:0002015", "Dysphagia"⟩
def p_nystagmus : Entity .phenotype := ⟨"HP:0000639", "Nystagmus"⟩
def p_peripheralNeuropathy : Entity .phenotype := ⟨"HP:0009830", "Peripheral neuropathy"⟩
def p_hypertrophicCardiomyopathy : Entity .phenotype := ⟨"HP:0001639", "Hypertrophic cardiomyopathy"⟩
def p_scoliosis : Entity .phenotype := ⟨"HP:0002650", "Scoliosis"⟩
def p_pesCavus : Entity .phenotype := ⟨"HP:0001761", "Pes cavus"⟩
def p_diabetesMellitus : Entity .phenotype := ⟨"HP:0000819", "Diabetes mellitus"⟩
def p_extensorPlantarResponseBabinskiSign : Entity .phenotype := ⟨"HP:0003487", "Babinski sign"⟩
def p_areflexiaOfLowerLimbs : Entity .phenotype := ⟨"HP:0002522", "Areflexia of lower limbs"⟩
def p_spasticity : Entity .phenotype := ⟨"HP:0001257", "Spasticity"⟩
def p_opticAtrophy : Entity .phenotype := ⟨"HP:0000648", "Optic atrophy"⟩
def p_impairedProprioception : Entity .phenotype := ⟨"HP:0010831", "Impaired proprioception"⟩
def p_impairedVibratorySensation : Entity .phenotype := ⟨"HP:0002495", "Impaired vibratory sensation"⟩
def p_hearingImpairment : Entity .phenotype := ⟨"HP:0000365", "Hearing impairment"⟩

/-! ## Genes -/

def g_fxn : Entity .gene := ⟨"HGNC:3951", "FXN"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "FXN GAA Repeat Expansion and Epigenetic Silencing", target := .phenotype s_fxnGAARepeatExpansionAndEpigeneticSilencing, curie := s_fxnGAARepeatExpansionAndEpigeneticSilencing.curie,
    grounding := .severalTerms, annotations := [{ slot := "gene", curie := "hgnc:3951", label := "FXN" }, { slot := "biological_processes", curie := "GO:0010468", label := "regulation of gene expression", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0006325", label := "chromatin organization", modifier := "DYSREGULATED" }] },
  { name := "Frataxin Deficiency and Iron-Sulfur Cluster Assembly Defect", target := .phenotype s_frataxinDeficiencyAndIronSulfurClusterAssemblyDefect, curie := s_frataxinDeficiencyAndIronSulfurClusterAssemblyDefect.curie,
    grounding := .severalTerms, annotations := [{ slot := "gene", curie := "hgnc:3951", label := "FXN" }, { slot := "cell_types", curie := "CL:1001451", label := "sensory neuron of dorsal root ganglion" }, { slot := "cell_types", curie := "CL:0000540", label := "neuron" }, { slot := "cell_types", curie := "CL:0000746", label := "cardiac muscle cell" }, { slot := "cell_types", curie := "CL:0000169", label := "type B pancreatic cell" }, { slot := "biological_processes", curie := "GO:0016226", label := "iron-sulfur cluster assembly", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0006119", label := "oxidative phosphorylation", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0006879", label := "intracellular iron ion homeostasis", modifier := "DYSREGULATED" }, { slot := "locations", curie := "UBERON:0000044", label := "dorsal root ganglion" }, { slot := "locations", curie := "UBERON:0002037", label := "cerebellum" }, { slot := "locations", curie := "UBERON:0000948", label := "heart" }, { slot := "locations", curie := "UBERON:0001264", label := "pancreas" }, { slot := "cellular_components", curie := "GO:0005739", label := "mitochondrion" }] },
  { name := "Mitochondrial Bioenergetic Failure and Oxidative Stress", target := .phenotype s_mitochondrialBioenergeticFailureAndOxidativeStress, curie := s_mitochondrialBioenergeticFailureAndOxidativeStress.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:1001451", label := "sensory neuron of dorsal root ganglion" }, { slot := "cell_types", curie := "CL:0000746", label := "cardiac muscle cell" }, { slot := "cell_types", curie := "CL:0000169", label := "type B pancreatic cell" }, { slot := "biological_processes", curie := "GO:0006119", label := "oxidative phosphorylation", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0006979", label := "response to oxidative stress", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0006879", label := "intracellular iron ion homeostasis", modifier := "DYSREGULATED" }, { slot := "cellular_components", curie := "GO:0005739", label := "mitochondrion" }] },
  { name := "Dorsal Root Ganglion Sensory Neuronopathy", target := .process s_dorsalRootGanglionSensoryNeuronopathy, curie := s_dorsalRootGanglionSensoryNeuronopathy.curie,
    grounding := .term, annotations := [{ slot := "cell_types", curie := "CL:1001451", label := "sensory neuron of dorsal root ganglion" }, { slot := "cell_types", curie := "CL:0000125", label := "glial cell" }, { slot := "biological_processes", curie := "GO:0097707", label := "ferroptosis", modifier := "INCREASED" }, { slot := "locations", curie := "UBERON:0000044", label := "dorsal root ganglion" }] },
  { name := "Dentate Nucleus and Spinocerebellar Tract Degeneration", target := .phenotype s_dentateNucleusAndSpinocerebellarTractDegeneration, curie := s_dentateNucleusAndSpinocerebellarTractDegeneration.curie,
    grounding := .noTerm, annotations := [{ slot := "cell_types", curie := "CL:0000540", label := "neuron" }, { slot := "locations", curie := "UBERON:0002132", label := "dentate nucleus" }, { slot := "locations", curie := "UBERON:0002240", label := "spinal cord" }] },
  { name := "Corticospinal Tract Degeneration", target := .phenotype s_corticospinalTractDegeneration, curie := s_corticospinalTractDegeneration.curie,
    grounding := .noTerm, annotations := [{ slot := "cell_types", curie := "CL:4023052", label := "Betz upper motor neuron" }, { slot := "locations", curie := "UBERON:0002707", label := "corticospinal tract" }] },
  { name := "Cardiomyocyte Mitochondrial Injury", target := .phenotype s_cardiomyocyteMitochondrialInjury, curie := s_cardiomyocyteMitochondrialInjury.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000746", label := "cardiac muscle cell" }, { slot := "biological_processes", curie := "GO:0006119", label := "oxidative phosphorylation", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0000423", label := "mitophagy", modifier := "DECREASED" }, { slot := "locations", curie := "UBERON:0002349", label := "myocardium" }] },
  { name := "Pancreatic Beta-Cell Apoptosis", target := .phenotype s_pancreaticBetaCellApoptosis, curie := s_pancreaticBetaCellApoptosis.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000169", label := "type B pancreatic cell" }, { slot := "biological_processes", curie := "GO:0006915", label := "apoptotic process", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0006979", label := "response to oxidative stress", modifier := "INCREASED" }, { slot := "locations", curie := "UBERON:0001264", label := "pancreas" }] },
  { name := "Progressive Skeletal Deformity", target := .phenotype s_progressiveSkeletalDeformity, curie := s_progressiveSkeletalDeformity.curie,
    grounding := .noTerm, annotations := [{ slot := "locations", curie := "UBERON:0001434", label := "skeletal system" }] }
]

def links : List UnsignedLink := [
  { id := "fxnGAARepeatExpansionAndEpigeneticSilencing__frataxinDeficiencyAndIronSulfurClusterAssemblyDefect", agent := s_fxnGAARepeatExpansionAndEpigeneticSilencing, target := .phenotype s_frataxinDeficiencyAndIronSulfurClusterAssemblyDefect, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 32826895, polarity := .supports, snippet := "These results strongly suggest that removal of the repressed chromatin flanking the GAA tract might contribute to rescue FXN total expression and fully revert the pathological hallmarks of FRDA DRG neurons." }] },
  { id := "frataxinDeficiencyAndIronSulfurClusterAssemblyDefect__mitochondrialBioenergeticFailureAndOxidativeStress", agent := s_frataxinDeficiencyAndIronSulfurClusterAssemblyDefect, target := .phenotype s_mitochondrialBioenergeticFailureAndOxidativeStress, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 38129330, polarity := .supports, snippet := "frataxin deficiency resulted in lower activity and levels of the electron transport complexes, mainly complexes I and II." }] },
  { id := "mitochondrialBioenergeticFailureAndOxidativeStress__dorsalRootGanglionSensoryNeuronopathy", agent := s_mitochondrialBioenergeticFailureAndOxidativeStress, target := .process s_dorsalRootGanglionSensoryNeuronopathy, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 38129330, polarity := .supports, snippet := "Dorsal root ganglion (DRG) sensory neurons are among the cellular types most affected in the early stages of this disease." }] },
  { id := "mitochondrialBioenergeticFailureAndOxidativeStress__dentateNucleusAndSpinocerebellarTractDegeneration", agent := s_mitochondrialBioenergeticFailureAndOxidativeStress, target := .phenotype s_dentateNucleusAndSpinocerebellarTractDegeneration, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 21315377, polarity := .supports, snippet := "The neurological phenotype reflects lesions in dorsal root ganglia (DRG), sensory peripheral nerves, corticospinal tracts, and dentate nuclei (DN)." }] },
  { id := "mitochondrialBioenergeticFailureAndOxidativeStress__corticospinalTractDegeneration", agent := s_mitochondrialBioenergeticFailureAndOxidativeStress, target := .phenotype s_corticospinalTractDegeneration, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 21315377, polarity := .supports, snippet := "Destruction of the DN, optic atrophy, and degeneration of the corticospinal tracts are intrinsic central nervous system lesions." }] },
  { id := "mitochondrialBioenergeticFailureAndOxidativeStress__opticAtrophy", agent := s_mitochondrialBioenergeticFailureAndOxidativeStress, target := .phenotype p_opticAtrophy, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 21315377, polarity := .supports, snippet := "Destruction of the DN, optic atrophy, and degeneration of the corticospinal tracts are intrinsic central nervous system lesions." }] },
  { id := "mitochondrialBioenergeticFailureAndOxidativeStress__muscleWeakness", agent := s_mitochondrialBioenergeticFailureAndOxidativeStress, target := .phenotype p_muscleWeakness, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 39337401, polarity := .supports, snippet := "FRDA displays skeletal muscle involvement, which contributes to the weakness and marked fatigue evident throughout the course of the disease." }] },
  { id := "mitochondrialBioenergeticFailureAndOxidativeStress__cardiomyocyteMitochondrialInjury", agent := s_mitochondrialBioenergeticFailureAndOxidativeStress, target := .phenotype s_cardiomyocyteMitochondrialInjury, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 28789479, polarity := .supports, snippet := "Microscopy showed cardiomyocyte hypertrophy, iron-positive inclusions, and disrupted intercalated discs." }] },
  { id := "mitochondrialBioenergeticFailureAndOxidativeStress__pancreaticBetaCellApoptosis", agent := s_mitochondrialBioenergeticFailureAndOxidativeStress, target := .phenotype s_pancreaticBetaCellApoptosis, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 25552656, polarity := .supports, snippet := "pancreatic β-cell dysfunction and death cause diabetes in FRDA. This is secondary to mitochondrial dysfunction and apoptosis" }] },
  { id := "mitochondrialBioenergeticFailureAndOxidativeStress__progressiveSkeletalDeformity", agent := s_mitochondrialBioenergeticFailureAndOxidativeStress, target := .phenotype s_progressiveSkeletalDeformity, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 21315377, polarity := .supports, snippet := "This autosomal recessive disease affects central and peripheral nervous systems, heart, skeleton, and endocrine pancreas." }] },
  { id := "dorsalRootGanglionSensoryNeuronopathy__peripheralNeuropathy", agent := s_dorsalRootGanglionSensoryNeuronopathy, target := .phenotype p_peripheralNeuropathy, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 21315377, polarity := .supports, snippet := "The neurological phenotype reflects lesions in dorsal root ganglia (DRG), sensory peripheral nerves, corticospinal tracts, and dentate nuclei (DN)." }] },
  { id := "dorsalRootGanglionSensoryNeuronopathy__progressiveGaitAndLimbAtaxia", agent := s_dorsalRootGanglionSensoryNeuronopathy, target := .phenotype p_progressiveGaitAndLimbAtaxia, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 21315377, polarity := .supports, snippet := "The following neurological signs are most frequent: Gait ataxia, dysmetria of arms and legs, dysarthria, head titubation, atrophy and weakness of the distal extremities, absence of muscle stretch reflexes, Babinski signs, loss of joint and vibratory senses, and superimposed stocking-and-glove type sensory neuropathy." }] },
  { id := "dorsalRootGanglionSensoryNeuronopathy__areflexiaOfLowerLimbs", agent := s_dorsalRootGanglionSensoryNeuronopathy, target := .phenotype p_areflexiaOfLowerLimbs, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 21315377, polarity := .supports, snippet := "absence of muscle stretch reflexes" }] },
  { id := "dorsalRootGanglionSensoryNeuronopathy__impairedProprioception", agent := s_dorsalRootGanglionSensoryNeuronopathy, target := .phenotype p_impairedProprioception, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 23334592, polarity := .supports, snippet := "Progressive destruction of dorsal root ganglia accounts for thinning of dorsal roots, degeneration of dorsal columns" }] },
  { id := "dorsalRootGanglionSensoryNeuronopathy__impairedVibratorySensation", agent := s_dorsalRootGanglionSensoryNeuronopathy, target := .phenotype p_impairedVibratorySensation, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 21315377, polarity := .supports, snippet := "Fiber loss in dorsal columns and spinocerebellar tracts, and atrophy of the neurons in the dorsal nuclei of Clarke are secondary to the lesion in DRG." }] },
  { id := "dentateNucleusAndSpinocerebellarTractDegeneration__progressiveGaitAndLimbAtaxia", agent := s_dentateNucleusAndSpinocerebellarTractDegeneration, target := .phenotype p_progressiveGaitAndLimbAtaxia, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 21315377, polarity := .supports, snippet := "The following neurological signs are most frequent: Gait ataxia, dysmetria of arms and legs, dysarthria, head titubation, atrophy and weakness of the distal extremities, absence of muscle stretch reflexes, Babinski signs, loss of joint and vibratory senses, and superimposed stocking-and-glove type sensory neuropathy." }] },
  { id := "dentateNucleusAndSpinocerebellarTractDegeneration__dysarthria", agent := s_dentateNucleusAndSpinocerebellarTractDegeneration, target := .phenotype p_dysarthria, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 21315377, polarity := .supports, snippet := "The following neurological signs are most frequent: Gait ataxia, dysmetria of arms and legs, dysarthria, head titubation, atrophy and weakness of the distal extremities, absence of muscle stretch reflexes, Babinski signs, loss of joint and vibratory senses, and superimposed stocking-and-glove type sensory neuropathy." }] },
  { id := "dentateNucleusAndSpinocerebellarTractDegeneration__dysphagia", agent := s_dentateNucleusAndSpinocerebellarTractDegeneration, target := .phenotype p_dysphagia, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 23859346, polarity := .supports, snippet := "leg weakness, sensory loss, areflexia, impaired walking, dysarthria, dysphagia, eye movement abnormalities" }] },
  { id := "dentateNucleusAndSpinocerebellarTractDegeneration__nystagmus", agent := s_dentateNucleusAndSpinocerebellarTractDegeneration, target := .phenotype p_nystagmus, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 21315377, polarity := .supports, snippet := "Many patients with FRDA have nystagmus." }] },
  { id := "corticospinalTractDegeneration__extensorPlantarResponseBabinskiSign", agent := s_corticospinalTractDegeneration, target := .phenotype p_extensorPlantarResponseBabinskiSign, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 21315377, polarity := .supports, snippet := "absence of muscle stretch reflexes, Babinski signs, loss of joint and vibratory senses" }] },
  { id := "corticospinalTractDegeneration__spasticity", agent := s_corticospinalTractDegeneration, target := .phenotype p_spasticity, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 21315377, polarity := .supports, snippet := "Spasticity and hyperreflexia in the legs are no longer rare." }] },
  { id := "cardiomyocyteMitochondrialInjury__hypertrophicCardiomyopathy", agent := s_cardiomyocyteMitochondrialInjury, target := .phenotype p_hypertrophicCardiomyopathy, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 39337401, polarity := .supports, snippet := "The most prominent manifestation is a hypertrophic cardiomyopathy, which also represents the major determinant of premature mortality." }] },
  { id := "pancreaticBetaCellApoptosis__diabetesMellitus", agent := s_pancreaticBetaCellApoptosis, target := .phenotype p_diabetesMellitus, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 25552656, polarity := .supports, snippet := "We have previously demonstrated that pancreatic β-cell dysfunction and death cause diabetes in FRDA." }] },
  { id := "progressiveSkeletalDeformity__scoliosis", agent := s_progressiveSkeletalDeformity, target := .phenotype p_scoliosis, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 21315377, polarity := .supports, snippet := "Scoliosis and foot deformity (pes cavus) may also be early signs and precede ataxia." }] },
  { id := "progressiveSkeletalDeformity__pesCavus", agent := s_progressiveSkeletalDeformity, target := .phenotype p_pesCavus, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 21315377, polarity := .supports, snippet := "Scoliosis and foot deformity (pes cavus) may also be early signs and precede ataxia." }] }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0100339", "Friedreich ataxia"⟩
  source := "DisMech Friedreich_Ataxia.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_progressiveGaitAndLimbAtaxia, p_dysarthria, p_muscleWeakness, p_dysphagia, p_nystagmus, p_peripheralNeuropathy, p_hypertrophicCardiomyopathy, p_scoliosis, p_pesCavus, p_diabetesMellitus, p_extensorPlantarResponseBabinskiSign, p_areflexiaOfLowerLimbs, p_spasticity, p_opticAtrophy, p_impairedProprioception, p_impairedVibratorySensation, p_hearingImpairment]
  genes := [g_fxn]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.stepsWith .relatedTerm,
    skeleton.sharedIds, skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==
  (9, 1, 3, 5, 0, 0, 0, 17, 0, 1)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (25, 8, 17, 0, 0, 25, 0)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.FriedreichAtaxia
