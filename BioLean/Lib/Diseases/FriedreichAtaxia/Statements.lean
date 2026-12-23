import BioLean
import BioLean.Lib.Diseases.FriedreichAtaxia

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/friedreich_ataxia/links/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.FriedreichAtaxia

def st_fxnGAARepeatExpansionAndEpigeneticSilencing_frataxinDeficiencyAndIronSulfurClusterAssemblyDefect : Statement where
  id := "st_fxnGAARepeatExpansionAndEpigeneticSilencing_frataxinDeficiencyAndIronSulfurClusterAssemblyDefect"
  text := "fxn gaa repeat expansion and epigenetic silencing raises frataxin deficiency and iron-sulfur cluster assembly defect"
  claim := .effect s_fxnGAARepeatExpansionAndEpigeneticSilencing .pos (.phenotype s_frataxinDeficiencyAndIronSulfurClusterAssemblyDefect)
  evidence := [
    { pmid := 41919005, year := 2026, kind := .observational, polarity := .supports, note := "Approximately 96% of mutant alleles contain an expanded GAA repeat in intron 1 of the FXN gene, leading to transcriptional silencing and reduced frataxin levels; the length of the shorter GAA repeat predicts age of onset and other markers of clinical severity." },
    { pmid := 41954755, year := 2026, kind := .observational, polarity := .supports, note := "GAA expansions suppress FXN gene transcription, leading to reduced tissue expression of frataxin—a mitochondrial protein essential for iron–sulphur cluster biogenesis—consequently resulting in mitochondrial dysfunction, neurodegeneration, and multisystem clinical manifestations [6]." },
    { pmid := 42331777, year := 2026, kind := .inVitro, polarity := .supports, note := "Friedreich ataxia (FRDA) is a progressive neuromuscular degenerative disorder caused by GAA repeat expansions in the FXN gene, leading to frataxin deficiency and multisystem pathology." },
    { pmid := 42373844, year := 2026, kind := .review, polarity := .supports, note := "It is caused by mutations in the frataxin (FXN) gene, predominantly by GAA triplet-repeat expansions in intron 1 that profoundly limit the amount of functional FXN protein by suppressing transcription [1]." },
    { pmid := 42439571, year := 2026, kind := .observational, polarity := .supports, note := "FRDA is caused by biallelic GAA expansions in the FXN gene in 96% of people, leading to a deficiency of frataxin [1, 2]." },
    { pmid := 42526774, year := 2026, kind := .mechanistic, polarity := .supports, note := "Friedreich ataxia (FRDA) is a neurodegenerative and cardiac disease caused by GAA repeat expansions within the first intron of the FXN gene, leading to reduced frataxin expression." },
    { pmid := 42878081, year := 2026, kind := .review, polarity := .supports, note := "Friedreich’s ataxia (FRDA) is a rare, autosomal recessive disorder most commonly caused by a GAA triplet expansion in intron 1 of the frataxin gene (FXN), which leads to transcriptional silencing and FXN protein levels below 25% of those found in unaffected people (1)." },
    { pmid := 43008814, year := 2026, kind := .review, polarity := .supports, note := "Mutations in the frataxin (FXN) gene, predominantly GAA triplet-repeat expansions in intron 1 (96%), cause FRDA, with all pathogenic mutations leading to decreased levels of functional frataxin [1]. GAA repeats suppress transcription of FXN mRNA in a manner dependent on the length of the GAA repeat [9,10]." },
    { pmid := 43061533, year := 2026, kind := .review, polarity := .supports, note := "Genetic and molecular mechanisms underlying FRDA include GAA repeat expansion within intron 1 of the FXN gene, leading to substantial reduction of the frataxin protein, finally causing mitochondrial dysfunction." }
  ]

def st_frataxinDeficiencyAndIronSulfurClusterAssemblyDefect_mitochondrialBioenergeticFailureAndOxidativeStress : Statement where
  id := "st_frataxinDeficiencyAndIronSulfurClusterAssemblyDefect_mitochondrialBioenergeticFailureAndOxidativeStress"
  text := "frataxin deficiency and iron-sulfur cluster assembly defect raises mitochondrial bioenergetic failure and oxidative stress"
  claim := .effect s_frataxinDeficiencyAndIronSulfurClusterAssemblyDefect .pos (.phenotype s_mitochondrialBioenergeticFailureAndOxidativeStress)
  evidence := [
    { pmid := 35788564, year := 2023, kind := .review, polarity := .supports, note := "Frataxin deficiency causes mitochondrial iron accumulation, excess production of ROS and increased lipid peroxidation, leading to the development of Friedreich ataxia76." },
    { pmid := 38129330, year := 2023, kind := .mechanistic, polarity := .supports, note := "In the present study, we found that in primary cultures of DRG neurons as well as in DRGs from the FXN I151F mouse model, frataxin deficiency resulted in lower activity and levels of the electron transport complexes, mainly complexes I and II." },
    { pmid := 39396974, year := 2024, kind := .review, polarity := .supports, note := "Mitochondrial iron accumulation lead by Fe-S cluster deficiency can further induce iron-mediated ROS increasing and subsequent ferroptosis that due to lipid peroxides accumulation.240" },
    { pmid := 41844496, year := 2026, kind := .review, polarity := .supports, note := "Frataxin is involved in the synthesis of mitochondrial Fe–S clusters and heme iron. This gene defect can lead to mitochondrial iron overload, increased oxidative toxicity damage to mitochondria, and ultimately result in cell death and tissue damage." },
    { pmid := 42331777, year := 2026, kind := .inVitro, polarity := .supports, note := "Deficiency of frataxin disrupts the biogenesis of iron-sulfur clusters and mitochondrial iron homeostasis, leading to mitochondrial dysfunction, oxidative stress, and progressive damage to nervous and cardiovascular tissues [9, 10]." },
    { pmid := 42410955, year := 2026, kind := .review, polarity := .supports, note := "The expanded GAA ultimately leads to decreased frataxin protein levels, and thus to iron accumulation in mitochondria, increased oxidative stress, and cell degeneration." },
    { pmid := 42513621, year := 2026, kind := .review, polarity := .supports, note := "At the cellular level, frataxin deficiency produces mitochondrial dysfunction marked by oxidative stress, reduced adenosine triphosphate (ATP) generation and mitochondrial iron accumulation; recent studies also show downregulation of Nrf2 signaling, weakening antioxidant defenses and accelerating neuronal death [1,2]." },
    { pmid := 42606773, year := 2026, kind := .review, polarity := .supports, note := "For example, when the Fe–S cluster assembly mechanism is defective in Saccharomyces cerevisiae, SDH activity is significantly impaired, triggering mitochondrial dysfunction and oxidative stress [61]." },
    { pmid := 42782782, year := 2026, kind := .review, polarity := .supports, note := "Genetic evidence anchors mitochondrial involvement causally in Parkinson’s disease with PINK1 or PRKN mutations, in Huntington’s disease, and in Friedreich ataxia, where frataxin deficiency directly impairs iron-sulfur cluster assembly and respiratory chain function." },
    { pmid := 42887212, year := 2026, kind := .mechanistic, polarity := .supports, note := "Frataxin localizes to mitochondria [11], where its deficiency disrupts mitochondrial function, resulting in iron accumulation and increased oxidative stress associated with excessive production of reactive oxygen species (ROS)." },
    { pmid := 42992176, year := 2026, kind := .review, polarity := .supports, note := "Impaired Fe-S cluster assembly compromises electron transport chain activity, decreases oxidative phosphorylation efficiency, disrupts aconitase-dependent tricarboxylic acid cycle flux, and promotes mitochondrial reactive oxygen species generation." },
    { pmid := 43008814, year := 2026, kind := .review, polarity := .supports, note := "As the major function of frataxin is facilitating the synthesis of Fe–S clusters, the events in FRDA mirror the loss of the most well-known iron–sulfur cluster enzymes, those of the electron transport chain and Krebs cycle. Complexes I, II and III all use Fe–S clusters, and these enzymes are structurally associated with frataxin [43–48]. Thus, its deficiency logically leads to functional deficits in ATP production." }
  ]

def st_mitochondrialBioenergeticFailureAndOxidativeStress_dorsalRootGanglionSensoryNeuronopathy : Statement where
  id := "st_mitochondrialBioenergeticFailureAndOxidativeStress_dorsalRootGanglionSensoryNeuronopathy"
  text := "mitochondrial bioenergetic failure and oxidative stress raises dorsal root ganglion sensory neuronopathy"
  claim := .effect s_mitochondrialBioenergeticFailureAndOxidativeStress .pos (.process s_dorsalRootGanglionSensoryNeuronopathy)
  evidence := [
    { pmid := 38129330, year := 2023, kind := .mechanistic, polarity := .supports, note := "Altogether, these results provide data at the molecular level of the consequences of electron transport chain dysfunction, which starts negative feedback, contributing to neuron lethality. This is especially important in sensory neurons which have greater susceptibility to frataxin deficiency compared to other tissues." },
    { pmid := 42117861, year := 2026, kind := .review, polarity := .supports, note := "The exposure, along with the elevated metabolic activity and restricted regenerative capacity of post-mitotic neuronal cell bodies, makes DRG neurons especially vulnerable to apoptosis [72,73]. The intrinsic route is activated when oxidative stress and energy depletion induce the release of cytochrome c from the outer mitochondrial membrane, leading to apoptosome formation, activation of caspase-9, and subsequent cleavage of effector caspase-3, resulting in irreversible nuclear fragmentation [74,75]." },
    { pmid := 42887212, year := 2026, kind := .mechanistic, polarity := .supports, note := "The analyses identified the DRG as the most severely affected region, exhibiting early and progressive mitochondrial respiratory deficits, increased ROS, mitochondrial iron accumulation, lipid peroxidation, and reduced levels of glutathione peroxidase 4 and nuclear factor erythroid 2-related factor 2 in both neuronal and non-neuronal cells, ultimately resulting in significant neuronal loss." }
  ]

-- st_mitochondrialBioenergeticFailureAndOxidativeStress_dentateNucleusAndSpinocerebellarTractDegeneration: no sound quote, no statement.

-- st_mitochondrialBioenergeticFailureAndOxidativeStress_corticospinalTractDegeneration: no sound quote, no statement.

def st_mitochondrialBioenergeticFailureAndOxidativeStress_opticAtrophy : Statement where
  id := "st_mitochondrialBioenergeticFailureAndOxidativeStress_opticAtrophy"
  text := "mitochondrial bioenergetic failure and oxidative stress raises optic atrophy"
  claim := .effect s_mitochondrialBioenergeticFailureAndOxidativeStress .pos (.phenotype p_opticAtrophy)
  evidence := [
    { pmid := 21112411, year := 2011, kind := .review, polarity := .supports, note := "Optic nerve degeneration in LHON and DOA is therefore due to disturbed mitochondrial function and a predominantly complex I respiratory chain defect has been identified using both in vitro and in vivo biochemical assays." },
    { pmid := 42828162, year := 2026, kind := .review, polarity := .supports, note := "Primary LHON-associated mtDNA mutations, most often affecting complex I subunits, reduce ATP production, increase reactive oxygen species, and induce persistent mitochondrial stress in retinal ganglion cells (RGCs). Damaged mitochondria may release mtDAMPs, particularly mtDNA, while impaired mitophagy may promote their accumulation. These signals can activate cGAS–STING, TLR9, and the NLRP3 inflammasome, leading to NF-κB- and interferon-related signaling, sterile inflammation, glial activation, RGC injury, axonal degeneration, optic nerve atrophy, and progressive central vision loss." }
  ]

def st_mitochondrialBioenergeticFailureAndOxidativeStress_muscleWeakness : Statement where
  id := "st_mitochondrialBioenergeticFailureAndOxidativeStress_muscleWeakness"
  text := "mitochondrial bioenergetic failure and oxidative stress raises muscle weakness"
  claim := .effect s_mitochondrialBioenergeticFailureAndOxidativeStress .pos (.phenotype p_muscleWeakness)
  evidence := [
    { pmid := 41447358, year := 2026, kind := .review, polarity := .refutes, note := "Myopathy, usually subclinical, reflecting both mitochondrial myopathy and decreased levels of muscle bulk in the context of small stature [10–13]. This does not typically lead to weakness; most weakness is related to upper motor neuron issues in FRDA and occurs late in the disease." }
  ]

-- st_mitochondrialBioenergeticFailureAndOxidativeStress_cardiomyocyteMitochondrialInjury: no sound quote, no statement.

def st_mitochondrialBioenergeticFailureAndOxidativeStress_pancreaticBetaCellApoptosis : Statement where
  id := "st_mitochondrialBioenergeticFailureAndOxidativeStress_pancreaticBetaCellApoptosis"
  text := "mitochondrial bioenergetic failure and oxidative stress raises pancreatic beta-cell apoptosis"
  claim := .effect s_mitochondrialBioenergeticFailureAndOxidativeStress .pos (.phenotype s_pancreaticBetaCellApoptosis)
  evidence := [
    { pmid := 25552656, year := 2015, kind := .inVitro, polarity := .supports, note := "Here we show that β-cell demise in frataxin deficiency is the consequence of oxidative stress-mediated activation of the intrinsic pathway of apoptosis." },
    { pmid := 43081837, year := 2026, kind := .mechanistic, polarity := .supports, note := "Furthermore, under diabetic conditions in humans, chronic hyperglycemia, inflammation, and oxidative stress lead to the overproduction of reactive oxygen species (ROS), which ultimately results in beta‐cell apoptosis 17 , 18 , 19 ." }
  ]

-- st_mitochondrialBioenergeticFailureAndOxidativeStress_progressiveSkeletalDeformity: no sound quote, no statement.

def st_dorsalRootGanglionSensoryNeuronopathy_peripheralNeuropathy : Statement where
  id := "st_dorsalRootGanglionSensoryNeuronopathy_peripheralNeuropathy"
  text := "dorsal root ganglion sensory neuronopathy raises peripheral neuropathy"
  claim := .effect s_dorsalRootGanglionSensoryNeuronopathy .pos (.phenotype p_peripheralNeuropathy)
  evidence := [
    { pmid := 23334592, year := 2013, kind := .review, polarity := .supports, note := "Progressive destruction of dorsal root ganglia accounts for thinning of dorsal roots, degeneration of dorsal columns, transsynaptic atrophy of nerve cells in Clarke column and dorsal spinocerebellar fibers, atrophy of gracile and cuneate nuclei, and neuropathy of sensory nerves." },
    { pmid := 41447358, year := 2026, kind := .review, polarity := .supports, note := "Dorsal root ganglia (DRG) pathology is one of the most consistent and earliest features of FRDA, with DRG neurons exhibit marked atrophy and loss, particularly affecting large proprioceptive neurons [67]. Such degeneration contributes to the profound loss of proprioception seen in patients but has perhaps a lesser impact on conscious sensory deficits as large fiber proprioceptive nerve conduction fibers are undetectable at presentation when sensory loss is not an overt complaint. These neurons give rise to large, myelinated axons that form the dorsal roots, and their degeneration leads to a severe large fiber sensory neuropathy [68]." }
  ]

def st_dorsalRootGanglionSensoryNeuronopathy_progressiveGaitAndLimbAtaxia : Statement where
  id := "st_dorsalRootGanglionSensoryNeuronopathy_progressiveGaitAndLimbAtaxia"
  text := "dorsal root ganglion sensory neuronopathy raises ataxia"
  claim := .effect s_dorsalRootGanglionSensoryNeuronopathy .pos (.phenotype p_progressiveGaitAndLimbAtaxia)
  evidence := [
    { pmid := 30286776, year := 2018, kind := .observational, polarity := .supports, note := "At the onset of disease, ataxia is mostly due to loss of large proprioceptive primary sensory neurons in the dorsal root ganglia (DRGs), with associated atrophy of the posterior columns and spinocerebellar tracts." },
    { pmid := 32826895, year := 2020, kind := .inVitro, polarity := .supports, note := "Loss of postural balance and ataxia are caused by the degeneration of dorsal root ganglia (DRG), peripheral nerves and the dentate nucleus in the cerebellum4,5." }
  ]

def st_dorsalRootGanglionSensoryNeuronopathy_areflexiaOfLowerLimbs : Statement where
  id := "st_dorsalRootGanglionSensoryNeuronopathy_areflexiaOfLowerLimbs"
  text := "dorsal root ganglion sensory neuronopathy raises areflexia of lower limbs"
  claim := .effect s_dorsalRootGanglionSensoryNeuronopathy .pos (.phenotype p_areflexiaOfLowerLimbs)
  evidence := [
    { pmid := 38642239, year := 2024, kind := .observational, polarity := .supports, note := "Weakness, absent lower limb reflexes, impaired vibration sense and proprioception reflect associated degeneration of dorsal root ganglion, posterior columns of the spinal cord, dorsal spinocerebellar and corticospinal tracts and peripheral nerves [2]." }
  ]

def st_dorsalRootGanglionSensoryNeuronopathy_impairedProprioception : Statement where
  id := "st_dorsalRootGanglionSensoryNeuronopathy_impairedProprioception"
  text := "dorsal root ganglion sensory neuronopathy raises impaired proprioception"
  claim := .effect s_dorsalRootGanglionSensoryNeuronopathy .pos (.phenotype p_impairedProprioception)
  evidence := [
    { pmid := 41447358, year := 2026, kind := .review, polarity := .supports, note := "Dorsal root ganglia (DRG) pathology is one of the most consistent and earliest features of FRDA, with DRG neurons exhibit marked atrophy and loss, particularly affecting large proprioceptive neurons [67]. Such degeneration contributes to the profound loss of proprioception seen in patients but has perhaps a lesser impact on conscious sensory deficits as large fiber proprioceptive nerve conduction fibers are undetectable at presentation when sensory loss is not an overt complaint." }
  ]

def st_dorsalRootGanglionSensoryNeuronopathy_impairedVibratorySensation : Statement where
  id := "st_dorsalRootGanglionSensoryNeuronopathy_impairedVibratorySensation"
  text := "dorsal root ganglion sensory neuronopathy raises impaired vibratory sensation"
  claim := .effect s_dorsalRootGanglionSensoryNeuronopathy .pos (.phenotype p_impairedVibratorySensation)
  evidence := [
    { pmid := 38642239, year := 2024, kind := .observational, polarity := .supports, note := "Weakness, absent lower limb reflexes, impaired vibration sense and proprioception reflect associated degeneration of dorsal root ganglion, posterior columns of the spinal cord, dorsal spinocerebellar and corticospinal tracts and peripheral nerves [2]." }
  ]

def st_dentateNucleusAndSpinocerebellarTractDegeneration_progressiveGaitAndLimbAtaxia : Statement where
  id := "st_dentateNucleusAndSpinocerebellarTractDegeneration_progressiveGaitAndLimbAtaxia"
  text := "dentate nucleus and spinocerebellar tract degeneration raises ataxia"
  claim := .effect s_dentateNucleusAndSpinocerebellarTractDegeneration .pos (.phenotype p_progressiveGaitAndLimbAtaxia)
  evidence := [
    { pmid := 30286776, year := 2018, kind := .observational, polarity := .supports, note := "At the onset of disease, ataxia is mostly due to loss of large proprioceptive primary sensory neurons in the dorsal root ganglia (DRGs), with associated atrophy of the posterior columns and spinocerebellar tracts. With progression, cerebellar ataxia, due to atrophy of the dentate nucleus, becomes prevalent." },
    { pmid := 32826895, year := 2020, kind := .inVitro, polarity := .supports, note := "Loss of postural balance and ataxia are caused by the degeneration of dorsal root ganglia (DRG), peripheral nerves and the dentate nucleus in the cerebellum4,5." }
  ]

def st_dentateNucleusAndSpinocerebellarTractDegeneration_dysarthria : Statement where
  id := "st_dentateNucleusAndSpinocerebellarTractDegeneration_dysarthria"
  text := "dentate nucleus and spinocerebellar tract degeneration raises dysarthria"
  claim := .effect s_dentateNucleusAndSpinocerebellarTractDegeneration .pos (.phenotype p_dysarthria)
  evidence := [
    { pmid := 26338206, year := 2015, kind := .observational, polarity := .supports, note := "Degeneration of the dorsal root ganglia and spinal roots, dorsal columns, spinocerebellar tracts, corticospinal tracts and cerebellar dentate nucleus give rise to the clinical picture of progressive limb and gait ataxia, proprioceptive loss, absent tendon reflexes and dysarthria [2–5]." }
  ]

-- st_dentateNucleusAndSpinocerebellarTractDegeneration_dysphagia: no sound quote, no statement.

-- st_dentateNucleusAndSpinocerebellarTractDegeneration_nystagmus: no sound quote, no statement.

def st_corticospinalTractDegeneration_extensorPlantarResponseBabinskiSign : Statement where
  id := "st_corticospinalTractDegeneration_extensorPlantarResponseBabinskiSign"
  text := "corticospinal tract degeneration raises babinski sign"
  claim := .effect s_corticospinalTractDegeneration .pos (.phenotype p_extensorPlantarResponseBabinskiSign)
  evidence := [
    { pmid := 31082020, year := 2026, kind := .review, polarity := .supports, note := "Pyramidal tract lesions have significant clinical implications because disruption of the CST and CBT produces UMN manifestations, including weakness, spasticity, hyperreflexia, Babinski sign, and characteristic patterns of motor deficits that aid neurological localization." }
  ]

def st_corticospinalTractDegeneration_spasticity : Statement where
  id := "st_corticospinalTractDegeneration_spasticity"
  text := "corticospinal tract degeneration raises spasticity"
  claim := .effect s_corticospinalTractDegeneration .pos (.phenotype p_spasticity)
  evidence := [
    { pmid := 42298026, year := 2026, kind := .observational, polarity := .supports, note := "Hereditary spastic paraplegias (HSP) are a large group of neurodegenerative diseases with progressive length-dependent degeneration of the corticospinal tract, leading to spasticity, slowing of movement, and paresis [1]." }
  ]

def st_corticospinalTractDegeneration_muscleWeakness : Statement where
  id := "st_corticospinalTractDegeneration_muscleWeakness"
  text := "corticospinal tract degeneration raises muscle weakness"
  claim := .effect s_corticospinalTractDegeneration .pos (.phenotype p_muscleWeakness)
  evidence := [
    { pmid := 24348400, year := 2013, kind := .observational, polarity := .supports, note := "Progressive pyramidal degeneration is a common feature in FA, leading to muscular weakness and extensor plantar reflexes." },
    { pmid := 32722309, year := 2020, kind := .review, polarity := .supports, note := "The progressive degeneration of pyramidal tracts leads to muscular weakness and hypotonia, which suggest that motor nerves are also involved in FRDA [45]." },
    { pmid := 33238751, year := 2020, kind := .review, polarity := .supports, note := "Still, in mid- to late-stage individuals, progressive spasticity, weakness, and bradykinesia due to damage of the corticospinal tracts are clinically meaningful changes, making this system a target for intervention in FRDA." },
    { pmid := 35911978, year := 2022, kind := .observational, polarity := .supports, note := "Degeneration of the pyramidal tracts becomes prominent in advanced disease, causing weakness and spasticity." },
    { pmid := 39359619, year := 2024, kind := .review, polarity := .supports, note := "In spastic CP, neurological injury to corticospinal tract results in four primary neuromuscular impairments: muscle weakness, short muscle-tendon unit, muscle spasticity, and impaired SMC." },
    { pmid := 41070559, year := 2026, kind := .observational, polarity := .supports, note := "Beyond impairments in the proprioceptive pathways, spinal cord, and cerebellum – leading to a characteristic mixed sensory and cerebellar ataxia – damage to the corticospinal tracts contributes to spasticity, urinary disturbances, and muscle weakness." }
  ]

def st_cardiomyocyteMitochondrialInjury_hypertrophicCardiomyopathy : Statement where
  id := "st_cardiomyocyteMitochondrialInjury_hypertrophicCardiomyopathy"
  text := "cardiomyocyte mitochondrial injury raises hypertrophic cardiomyopathy"
  claim := .effect s_cardiomyocyteMitochondrialInjury .pos (.phenotype p_hypertrophicCardiomyopathy)
  evidence := [
    { pmid := 43008814, year := 2026, kind := .review, polarity := .supports, note := "Approximately 60% of patients develop a hypertrophic cardiomyopathy that, unlike the sarcomeric hypertrophic cardiomyopathies, reflects massive proliferation of abnormal mitochondria within the cardiomyocyte rather than overexpression of contractile proteins [95]." }
  ]

-- st_pancreaticBetaCellApoptosis_diabetesMellitus: no sound quote, no statement.

-- st_progressiveSkeletalDeformity_scoliosis: no sound quote, no statement.

-- st_progressiveSkeletalDeformity_pesCavus: no sound quote, no statement.

end BioLean.Diseases.FriedreichAtaxia
