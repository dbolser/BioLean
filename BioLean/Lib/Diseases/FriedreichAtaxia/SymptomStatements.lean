import BioLean
import BioLean.Lib.Diseases.FriedreichAtaxia.SymptomEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/friedreich_ataxia/symptoms/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.FriedreichAtaxia

def st_dorsalRootGanglionSensoryNeuronopathy_sensoryNeuropathy : Statement where
  id := "st_dorsalRootGanglionSensoryNeuronopathy_sensoryNeuropathy"
  text := "dorsal root ganglion sensory neuronopathy raises sensory neuropathy"
  claim := .effect s_dorsalRootGanglionSensoryNeuronopathy .pos (.phenotype p_sensoryNeuropathy)
  evidence := [
    { pmid := 41447358, year := 2026, kind := .review, polarity := .supports, note := "Dorsal root ganglia (DRG) pathology is one of the most consistent and earliest features of FRDA, with DRG neurons exhibit marked atrophy and loss, particularly affecting large proprioceptive neurons [67]. Such degeneration contributes to the profound loss of proprioception seen in patients but has perhaps a lesser impact on conscious sensory deficits as large fiber proprioceptive nerve conduction fibers are undetectable at presentation when sensory loss is not an overt complaint. These neurons give rise to large, myelinated axons that form the dorsal roots, and their degeneration leads to a severe large fiber sensory neuropathy [68]." }
  ]

-- st_dorsalRootGanglionSensoryNeuronopathy_dysmetria: no sound quote, no statement.

def st_dentateNucleusAndSpinocerebellarTractDegeneration_dysmetria : Statement where
  id := "st_dentateNucleusAndSpinocerebellarTractDegeneration_dysmetria"
  text := "dentate nucleus and spinocerebellar tract degeneration raises dysmetria"
  claim := .effect s_dentateNucleusAndSpinocerebellarTractDegeneration .pos (.phenotype p_dysmetria)
  evidence := [
    { pmid := 35401081, year := 2022, kind := .mechanistic, polarity := .supports, note := "The cerebellar neuropathology in FRDA patients includes loss of large principal neurons and synaptic terminals in the dentate nucleus (DN) as well as possibly Purkinje cell injury and remodeling (Kemp et al., 2016). This pattern of neurodegeneration leads to progressive ataxia, dysmetria, and dysarthria, which significantly affect the patient’s life quality." }
  ]

-- st_dorsalRootGanglionSensoryNeuronopathy_diminishedDeepTendonReflex: no sound quote, no statement.

-- st_cardiomyocyteMitochondrialInjury_abnormalityOfTheCardiovascularSystem: no sound quote, no statement.

def st_cardiomyocyteMitochondrialInjury_congestiveHeartFailure : Statement where
  id := "st_cardiomyocyteMitochondrialInjury_congestiveHeartFailure"
  text := "cardiomyocyte mitochondrial injury raises congestive heart failure"
  claim := .effect s_cardiomyocyteMitochondrialInjury .pos (.phenotype p_congestiveHeartFailure)
  evidence := [
    { pmid := 21910880, year := 2011, kind := .mechanistic, polarity := .supports, note := "Evidence that heart failure in chronic iron overload may be largely due to mitochondrial damage [46] was obtained in mice injected with iron dextran over 4 weeks[47]." },
    { pmid := 37721634, year := 2023, kind := .review, polarity := .supports, note := "Friedreich ataxia can lead to the insufficient synthesis of frataxin protein targeting the mitochondrial matrix, thus hindering the assembly of iron-sulfur-dependent protein and damaging mitochondrial function, which is manifested as HCM and heart failure in the circulatory system damage [21]." },
    { pmid := 39396974, year := 2024, kind := .review, polarity := .supports, note := "Myocardial iron overload can cause mitochondrial dysfunction and impaired mitochondrial dynamics, leading to heart failure and arrhythmia." }
  ]

-- st_cardiomyocyteMitochondrialInjury_cardiomyopathy: no sound quote, no statement.

-- st_frataxinDeficiencyAndIronSulfurClusterAssemblyDefect_cardiomyopathy: no sound quote, no statement.

-- st_frataxinDeficiencyAndIronSulfurClusterAssemblyDefect_muscularSubvalvularAorticStenosis: no sound quote, no statement.

-- st_progressiveSkeletalDeformity_abnormalFootMorphology: no sound quote, no statement.

-- st_pancreaticBetaCellApoptosis_diabeticKetoacidosis: no sound quote, no statement.

-- st_dorsalRootGanglionSensoryNeuronopathy_gaitAtaxia: no sound quote, no statement.

def st_dentateNucleusAndSpinocerebellarTractDegeneration_gaitAtaxia : Statement where
  id := "st_dentateNucleusAndSpinocerebellarTractDegeneration_gaitAtaxia"
  text := "dentate nucleus and spinocerebellar tract degeneration raises gait ataxia"
  claim := .effect s_dentateNucleusAndSpinocerebellarTractDegeneration .pos (.phenotype p_gaitAtaxia)
  evidence := [
    { pmid := 26338206, year := 2015, kind := .observational, polarity := .supports, note := "Degeneration of the dorsal root ganglia and spinal roots, dorsal columns, spinocerebellar tracts, corticospinal tracts and cerebellar dentate nucleus give rise to the clinical picture of progressive limb and gait ataxia, proprioceptive loss, absent tendon reflexes and dysarthria [2–5]." },
    { pmid := 42878077, year := 2026, kind := .mechanistic, polarity := .supports, note := "FRDA is characterized by progressive neurodegeneration in the dorsal root ganglion neurons and spinal cord atrophy, and it extends into dentate nuclei of cerebellum, resulting in gait and limb ataxia, areflexia, and sensory loss in patients (8–13)." }
  ]

-- st_dorsalRootGanglionSensoryNeuronopathy_limbAtaxia: no sound quote, no statement.

def st_dentateNucleusAndSpinocerebellarTractDegeneration_limbAtaxia : Statement where
  id := "st_dentateNucleusAndSpinocerebellarTractDegeneration_limbAtaxia"
  text := "dentate nucleus and spinocerebellar tract degeneration raises limb ataxia"
  claim := .effect s_dentateNucleusAndSpinocerebellarTractDegeneration .pos (.phenotype p_limbAtaxia)
  evidence := [
    { pmid := 26338206, year := 2015, kind := .observational, polarity := .supports, note := "Degeneration of the dorsal root ganglia and spinal roots, dorsal columns, spinocerebellar tracts, corticospinal tracts and cerebellar dentate nucleus give rise to the clinical picture of progressive limb and gait ataxia, proprioceptive loss, absent tendon reflexes and dysarthria [2–5]." },
    { pmid := 42878077, year := 2026, kind := .mechanistic, polarity := .supports, note := "FRDA is characterized by progressive neurodegeneration in the dorsal root ganglion neurons and spinal cord atrophy, and it extends into dentate nuclei of cerebellum, resulting in gait and limb ataxia, areflexia, and sensory loss in patients (8–13)." }
  ]

def st_dentateNucleusAndSpinocerebellarTractDegeneration_intentionTremor : Statement where
  id := "st_dentateNucleusAndSpinocerebellarTractDegeneration_intentionTremor"
  text := "dentate nucleus and spinocerebellar tract degeneration raises intention tremor"
  claim := .effect s_dentateNucleusAndSpinocerebellarTractDegeneration .pos (.phenotype p_intentionTremor)
  evidence := [
    { pmid := 23439953, year := 2012, kind := .review, polarity := .supports, note := "Taken together, these results strongly suggest that damage to cerebellar efferents (through lesions of the dentate nucleus or superior cerebellar peduncle) may cause disinhibition of thalamic nuclei, which are the main producers of intention tremor." }
  ]

-- st_dorsalRootGanglionSensoryNeuronopathy_sensoryAxonalNeuropathy: no sound quote, no statement.

-- st_cardiomyocyteMitochondrialInjury_concentricHypertrophicCardiomyopathy: no sound quote, no statement.

-- st_frataxinDeficiencyAndIronSulfurClusterAssemblyDefect_concentricHypertrophicCardiomyopathy: no sound quote, no statement.

def st_dorsalRootGanglionSensoryNeuronopathy_decreasedAmplitudeOfSensoryActionPotentials : Statement where
  id := "st_dorsalRootGanglionSensoryNeuronopathy_decreasedAmplitudeOfSensoryActionPotentials"
  text := "dorsal root ganglion sensory neuronopathy raises decreased amplitude of sensory action potentials"
  claim := .effect s_dorsalRootGanglionSensoryNeuronopathy .pos (.phenotype p_decreasedAmplitudeOfSensoryActionPotentials)
  evidence := [
    { pmid := 34300182, year := 2021, kind := .review, polarity := .supports, note := "Their toxicity profiles are remarkably different, provoking damage on the dorsal root ganglion and consequently a primarily sensory neuropathy, with consequent reduced sensory nerve action potentials at electroneurogram, reported years after administration [6]." },
    { pmid := 39076534, year := 2024, kind := .review, polarity := .supports, note := "Sensory neuronopathy evolves towards a complete disappearance of “SNAPs” (sensory nerve action potentials) with preservation of “CMAPs” (compound muscle action potentials) on nerve conduction studies [42]." }
  ]

-- st_dentateNucleusAndSpinocerebellarTractDegeneration_cervicalSpinalCordAtrophy: no sound quote, no statement.

def st_dorsalRootGanglionSensoryNeuronopathy_cervicalSpinalCordAtrophy : Statement where
  id := "st_dorsalRootGanglionSensoryNeuronopathy_cervicalSpinalCordAtrophy"
  text := "dorsal root ganglion sensory neuronopathy raises cervical spinal cord atrophy"
  claim := .effect s_dorsalRootGanglionSensoryNeuronopathy .pos (.phenotype p_cervicalSpinalCordAtrophy)
  evidence := [
    { pmid := 22312482, year := 2012, kind := .review, polarity := .supports, note := "This is because DRG damage leads to degeneration of their central projections—gracile and cuneate fasciculi—which results inspinal cord atrophy and gliosis. Cervical spinal cord MRI scans therefore show hyperintense T2-weighted lesions at posterior columns and volumetric reduction in chronic SN [23]." },
    { pmid := 41596528, year := 2026, kind := .review, polarity := .supports, note := "(I) Friedreich’s ataxia showing cervical spinal cord atrophy (arrows) due to ganglionic degeneration with preserved cerebellum." }
  ]

-- st_dentateNucleusAndSpinocerebellarTractDegeneration_abnormalSpinalCordDorsalColumnMorphology: no sound quote, no statement.

def st_opticAtrophy_visualFieldDefect : Statement where
  id := "st_opticAtrophy_visualFieldDefect"
  text := "optic atrophy raises visual field defect"
  claim := .effect p_opticAtrophy .pos (.phenotype p_visualFieldDefect)
  evidence := [
    { pmid := 20471050, year := 2010, kind := .review, polarity := .supports, note := "Optic atrophy begins insidiously with symptoms of dyschromatopsia, but progresses to a state of severely decreased visual acuity (commonly worse than 20/200), loss of central and peripheral visual fields, and excavation of the optic disc." },
    { pmid := 42293699, year := 2026, kind := .observational, polarity := .supports, note := "Although reduced visual acuity is the most common presenting symptom of optic atrophy, some patients may primarily exhibit deficits in other visual functions, such as visual field, contrast sensitivity, or color vision." }
  ]

-- st_progressiveGaitAndLimbAtaxia_gaitImbalance: no sound quote, no statement.

def st_progressiveGaitAndLimbAtaxia_clumsiness : Statement where
  id := "st_progressiveGaitAndLimbAtaxia_clumsiness"
  text := "ataxia raises clumsiness"
  claim := .effect p_progressiveGaitAndLimbAtaxia .pos (.phenotype p_clumsiness)
  evidence := [
    { pmid := 20525256, year := 2010, kind := .review, polarity := .supports, note := "The child often presents with gait problems, frequent falls and clumsiness between 3 and 5 years of age, due to ataxia." }
  ]

def st_progressiveGaitAndLimbAtaxia_falls : Statement where
  id := "st_progressiveGaitAndLimbAtaxia_falls"
  text := "ataxia raises falls"
  claim := .effect p_progressiveGaitAndLimbAtaxia .pos (.phenotype p_falls)
  evidence := [
    { pmid := 31626055, year := 2019, kind := .review, polarity := .supports, note := "Similarly, the causes of falls associated with cancer treatment have not been fully characterized and may be due to more than an acceleration of the risks associated with age-related falls (i.e., muscle weakness and poor balance), but may also be due to treatment-related toxicities such as hearing loss, ataxia, peripheral neuropathies and fatigue, creating a challenge to develop new exercise-based approaches to fall prevention." },
    { pmid := 43201526, year := 2026, kind := .observational, polarity := .supports, note := "Balance impairment is a major clinical issue in patients with cerebellar ataxia because impaired postural control and gait coordination increase body sway, gait instability, and fall risk, restricting mobility and activities of daily living (ADLs)." }
  ]

-- st_hypertrophicCardiomyopathy_abnormalEKG: no sound quote, no statement.

-- st_sensoryNeuropathy_decreasedSensoryNerveConductionVelocity: no sound quote, no statement.

-- st_progressiveGaitAndLimbAtaxia_poorFineMotorCoordination: no sound quote, no statement.

end BioLean.Diseases.FriedreichAtaxia
