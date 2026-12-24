import BioLean
import BioLean.Lib.Diseases.Adrenoleukodystrophy.SymptomEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/adrenoleukodystrophy/symptoms/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.Adrenoleukodystrophy

-- st_adrenomyeloneuropathySpinalCordAxonopathy_neurogenicBladder: no sound quote, no statement.

-- st_inflammatoryCerebralDemyelination_visualLoss: no sound quote, no statement.

def st_inflammatoryCerebralDemyelination_behavioralAbnormality : Statement where
  id := "st_inflammatoryCerebralDemyelination_behavioralAbnormality"
  text := "inflammatory cerebral demyelination raises atypical behavior"
  claim := .effect s_inflammatoryCerebralDemyelination .pos (.phenotype p_behavioralAbnormality)
  evidence := [
    { pmid := 22889154, year := 2012, kind := .review, polarity := .supports, note := "This score correlates well with neurologic symptoms when the demyelinating lesions involve the parieto-occipital white matter. However, lesions in the frontal white matter can produce severe symptoms (especially behavioral), while the Loes score is still low." }
  ]

def st_inflammatoryCerebralDemyelination_dementia : Statement where
  id := "st_inflammatoryCerebralDemyelination_dementia"
  text := "inflammatory cerebral demyelination raises dementia"
  claim := .effect s_inflammatoryCerebralDemyelination .pos (.phenotype p_dementia)
  evidence := [
    { pmid := 24020038, year := 2013, kind := .observational, polarity := .supports, note := "The classic form, childhood cerebral ALD, onsets in childhood between the ages of 4 and 6, with rapidly progressive cerebral demyelination leading to spastic tetraparesis, dementia, seizure, visual and auditory dysfunction, although the clinical features may also become manifest in adolescence or adulthood." },
    { pmid := 30467211, year := 2019, kind := .review, polarity := .supports, note := "CALD usually only affects men and presents with rapidly progressive inflammatory demyelination in the brain, leading to rapid cognitive and neurological decline, dementia, ataxia, seizures and death." }
  ]

-- st_adrenocorticalDysfunction_adrenocorticalAbnormality: no sound quote, no statement.

-- st_adrenocorticalDysfunction_abnormalSkinPigmentation: no sound quote, no statement.

def st_adrenomyeloneuropathySpinalCordAxonopathy_spasticity : Statement where
  id := "st_adrenomyeloneuropathySpinalCordAxonopathy_spasticity"
  text := "adrenomyeloneuropathy spinal cord axonopathy raises spasticity"
  claim := .effect s_adrenomyeloneuropathySpinalCordAxonopathy .pos (.phenotype p_spasticity)
  evidence := [
    { pmid := 32752260, year := 2020, kind := .review, polarity := .supports, note := "Adrenomyeloneuropathy is the most common phenotype, with spinal cord disease leading to chronic progressive spasticity, neuropathy, and incontinence [31,32]." }
  ]

-- st_adrenomyeloneuropathySpinalCordAxonopathy_spasticParaplegia: no sound quote, no statement.

-- st_inflammatoryCerebralDemyelination_hemiparesis: no sound quote, no statement.

-- st_adrenomyeloneuropathySpinalCordAxonopathy_spasticGait: no sound quote, no statement.

-- st_adrenomyeloneuropathySpinalCordAxonopathy_progressiveMyelopathy: no sound quote, no statement.

-- st_adrenomyeloneuropathySpinalCordAxonopathy_paraparesis: no sound quote, no statement.

-- st_inflammatoryCerebralDemyelination_abnormalPeriventricularWhiteMatterMorphology: no sound quote, no statement.

def st_adrenomyeloneuropathySpinalCordAxonopathy_bowelIncontinence : Statement where
  id := "st_adrenomyeloneuropathySpinalCordAxonopathy_bowelIncontinence"
  text := "adrenomyeloneuropathy spinal cord axonopathy raises bowel incontinence"
  claim := .effect s_adrenomyeloneuropathySpinalCordAxonopathy .pos (.phenotype p_bowelIncontinence)
  evidence := [
    { pmid := 41373793, year := 2025, kind := .review, polarity := .supports, note := "Adrenomyeloneuropathy (AMN) is characterized by dying-back axonopathy, leading to a range of neurological manifestations. These include chronic pain, spastic paraparesis, bladder and bowel incontinence, and sexual dysfunction." }
  ]

def st_adrenocorticalDysfunction_increasedCirculatingACTHLevel : Statement where
  id := "st_adrenocorticalDysfunction_increasedCirculatingACTHLevel"
  text := "adrenocortical dysfunction raises increased circulating acth level"
  claim := .effect s_adrenocorticalDysfunction .pos (.phenotype p_increasedCirculatingACTHLevel)
  evidence := [
    { pmid := 34489864, year := 2021, kind := .review, polarity := .supports, note := "Primary adrenal insufficiency (PAI) is characterized by adrenal failure, leading to insufficient cortisol secretion and increased ACTH levels (118)." },
    { pmid := 42082491, year := 2026, kind := .observational, polarity := .supports, note := "Of course, NH600001 may also have a very weak, transient adrenocortical suppression, which triggers a feedback plasma ACTH increase, and this suppression is then overcome." },
    { pmid := 42898843, year := 2026, kind := .observational, polarity := .supports, note := "Biochemically, primary adrenal insufficiency is characterised by elevated serum ACTH due to loss of negative feedback, whereas secondary adrenal insufficiency demonstrates inappropriately low or suppressed serum ACTH levels; both will present with low serum cortisol levels [15]." }
  ]

-- st_adrenomyeloneuropathySpinalCordAxonopathy_atrophyOfTheSpinalCord: no sound quote, no statement.

-- st_inflammatoryCerebralDemyelination_diffuseDemyelinationOfTheCerebralWhiteMatter: no sound quote, no statement.

-- st_inflammatoryCerebralDemyelination_cerebralDysmyelination: no sound quote, no statement.

def st_adrenocorticalDysfunction_decreasedCirculatingCortisolLevel : Statement where
  id := "st_adrenocorticalDysfunction_decreasedCirculatingCortisolLevel"
  text := "adrenocortical dysfunction raises decreased circulating cortisol level"
  claim := .effect s_adrenocorticalDysfunction .pos (.phenotype p_decreasedCirculatingCortisolLevel)
  evidence := [
    { pmid := 40428412, year := 2025, kind := .review, polarity := .supports, note := "Over time, this chronic accumulation is thought to trigger apoptosis and adrenal cortex shrinkage, leading to markedly decreased cortisol production [423]." }
  ]

def st_adrenocorticalDysfunction_primaryAdrenalInsufficiency : Statement where
  id := "st_adrenocorticalDysfunction_primaryAdrenalInsufficiency"
  text := "adrenocortical dysfunction raises primary adrenal insufficiency"
  claim := .effect s_adrenocorticalDysfunction .pos (.phenotype p_primaryAdrenalInsufficiency)
  evidence := [
    { pmid := 42996728, year := 2026, kind := .review, polarity := .supports, note := "Etiologically, AI is classified into primary AI (PAI), resulting from intrinsic adrenal dysfunction, and secondary AI (SAI), arising from hypothalamic-pituitary impairment (1)." },
    { pmid := 43090903, year := 2026, kind := .review, polarity := .supports, note := "In certain leukodystrophies, involvement of the adrenal cortex may lead to the development of primary adrenal insufficiency and consequent cortisol deficiency." }
  ]

-- st_adrenomyeloneuropathySpinalCordAxonopathy_peripheralNeuropathy: no sound quote, no statement.

def st_veryLongChainFattyAcidAccumulation_peripheralNeuropathy : Statement where
  id := "st_veryLongChainFattyAcidAccumulation_peripheralNeuropathy"
  text := "very long-chain fatty acid accumulation raises peripheral neuropathy"
  claim := .effect s_veryLongChainFattyAcidAccumulation .pos (.phenotype p_peripheralNeuropathy)
  evidence := [
    { pmid := 31909500, year := 2020, kind := .review, polarity := .supports, note := "In the peripheral nerves of the Abcd1 mouse, Kleinecke demonstrated lysosomal storage and increased VLCFA in gangliosides of lipid rafts causing altered axonal Kv1 channels in Schwann cells leading to peripheral neuropathy which was age dependent (Islinger et al., 2018; Kleinecke et al., 2017)." }
  ]

-- st_adrenocorticalDysfunction_abnormalityOfAdrenalPhysiology: no sound quote, no statement.

def st_adrenomyeloneuropathySpinalCordAxonopathy_impairedContinence : Statement where
  id := "st_adrenomyeloneuropathySpinalCordAxonopathy_impairedContinence"
  text := "adrenomyeloneuropathy spinal cord axonopathy raises impaired continence"
  claim := .effect s_adrenomyeloneuropathySpinalCordAxonopathy .pos (.phenotype p_impairedContinence)
  evidence := [
    { pmid := 32752260, year := 2020, kind := .review, polarity := .supports, note := "Adrenomyeloneuropathy is the most common phenotype, with spinal cord disease leading to chronic progressive spasticity, neuropathy, and incontinence [31,32]." }
  ]

def st_inflammatoryCerebralDemyelination_cognitiveImpairment : Statement where
  id := "st_inflammatoryCerebralDemyelination_cognitiveImpairment"
  text := "inflammatory cerebral demyelination raises cognitive impairment"
  claim := .effect s_inflammatoryCerebralDemyelination .pos (.phenotype p_cognitiveImpairment)
  evidence := [
    { pmid := 42922187, year := 2026, kind := .observational, polarity := .supports, note := "At a mechanistic level, MS‐related cognitive impairment is increasingly viewed as a consequence of widespread network disruption driven by inflammatory demyelination, synaptic dysfunction, and neuroaxonal loss (Rahn et al. 2019; Pokryszko‐Dragan et al. 2018; Tóth et al. 2019)." }
  ]

-- st_adrenocorticalDysfunction_lipHyperpigmentation: no sound quote, no statement.

def st_spasticity_gaitDisturbance : Statement where
  id := "st_spasticity_gaitDisturbance"
  text := "spasticity raises gait disturbance"
  claim := .effect p_spasticity .pos (.phenotype p_gaitDisturbance)
  evidence := [
    { pmid := 43143563, year := 2026, kind := .observational, polarity := .supports, note := "Spasticity and lower limb weakness often lead to gait disorders in patients with HSP, thereby affecting mobility in daily living [4, 5]." }
  ]

def st_spasticity_spasticGait : Statement where
  id := "st_spasticity_spasticGait"
  text := "spasticity raises spastic gait"
  claim := .effect p_spasticity .pos (.phenotype p_spasticGait)
  evidence := [
    { pmid := 40643490, year := 2025, kind := .mechanistic, polarity := .supports, note := "Spasticity, present in the majority of patients to some degree, leads to increased muscle tone and stiffness, eventually resulting in a spastic gait characterized by reduced knee flexion and leg scissoring [18]." }
  ]

def st_peripheralNeuropathy_distalSensoryImpairment : Statement where
  id := "st_peripheralNeuropathy_distalSensoryImpairment"
  text := "peripheral neuropathy raises distal sensory impairment"
  claim := .effect p_peripheralNeuropathy .pos (.phenotype p_distalSensoryImpairment)
  evidence := [
    { pmid := 42979531, year := 2026, kind := .review, polarity := .supports, note := "Endocrine-related peripheral neuropathies commonly present as a distal, symmetric sensory (± sensorimotor) syndrome with numbness, paresthesias, burning pain and reduced vibration/ankle reflexes, reflecting a length-dependent process that can overlap with the classic diabetic DSP phenotype." }
  ]

def st_peripheralNeuropathy_somaticSensoryDysfunction : Statement where
  id := "st_peripheralNeuropathy_somaticSensoryDysfunction"
  text := "peripheral neuropathy raises somatic sensory dysfunction"
  claim := .effect p_peripheralNeuropathy .pos (.phenotype p_somaticSensoryDysfunction)
  evidence := [
    { pmid := 42617732, year := 2026, kind := .review, polarity := .supports, note := "Some studies propose that neuropathy is a factor that increases the risk of ulceration in CVD as it can cause reduced sensory perception, which may lead to damage to skin, breakdown, and ulcer formation." },
    { pmid := 42995675, year := 2026, kind := .observational, polarity := .supports, note := "Among these, diabetic peripheral neuropathy (DPN) is one of the most prevalent and debilitating, affecting up to 50% of patients and contributing to sensory loss, pain, and an increased risk of foot ulcers and amputations 2 ." }
  ]

-- st_peripheralNeuropathy_impairedVibrationSensationAtAnkles: no sound quote, no statement.

-- st_spasticity_legMuscleStiffness: no sound quote, no statement.

def st_peripheralNeuropathy_distalLowerLimbMuscleWeakness : Statement where
  id := "st_peripheralNeuropathy_distalLowerLimbMuscleWeakness"
  text := "peripheral neuropathy raises distal lower limb muscle weakness"
  claim := .effect p_peripheralNeuropathy .pos (.phenotype p_distalLowerLimbMuscleWeakness)
  evidence := [
    { pmid := 24385802, year := 2013, kind := .review, polarity := .supports, note := "Bortezomib-induced neuropathy (BiPN) is characterised by pain and distal sensory neuropathy with suppression of reflexes, resulting in distal weakness in the lower limbs [55]." },
    { pmid := 34148957, year := 2021, kind := .observational, polarity := .supports, note := "This patient was a 10-year-old boy who began experiencing a weakness in the distal lower limbs due to polyneuropathy, at 6 years of age." },
    { pmid := 40579842, year := 2025, kind := .observational, polarity := .supports, note := "Motor weakness was present in three patients (2%); one had left hemiparesis due to right frontal ischemic stroke, one left foot dorsiflexion weakness attributed to L5 radiculopathy, and one distal lower limb weakness due to length‐dependent axonal sensorimotor neuropathy." },
    { pmid := 42924782, year := 2026, kind := .observational, polarity := .supports, note := "The later study demonstrated a left common fibular neuropathy at the knee (fracture) level, with possible sural involvement, confirming a peripheral contribution to distal left-lower-limb weakness." }
  ]

def st_adrenalInsufficiency_fatigue : Statement where
  id := "st_adrenalInsufficiency_fatigue"
  text := "adrenal insufficiency raises fatigue"
  claim := .effect p_adrenalInsufficiency .pos (.phenotype p_fatigue)
  evidence := [
    { pmid := 42254097, year := 2026, kind := .observational, polarity := .supports, note := "Additionally, the patient had adrenal insufficiency, as indicated by low cortisol and ACTH levels, which is consistent with secondary adrenal insufficiency. This insufficiency likely contributed to non-specific symptoms such as fatigue." },
    { pmid := 43090903, year := 2026, kind := .review, polarity := .supports, note := "Patients with adrenal insufficiency may present symptoms such as fatigue, anorexia, abdominal symptoms, nausea, vomiting, weight loss, muscle weakness, hypotension and hypoglycemia, and increased skin pigmentation can also be noticed [10]." }
  ]

def st_abcd1MediatedPeroxisomalFattyAcidTransportDefect_peripheralAxonalDegeneration : Statement where
  id := "st_abcd1MediatedPeroxisomalFattyAcidTransportDefect_peripheralAxonalDegeneration"
  text := "abcd1-mediated peroxisomal fatty acid transport defect raises peripheral axonal degeneration"
  claim := .effect s_abcd1MediatedPeroxisomalFattyAcidTransportDefect .pos (.phenotype p_peripheralAxonalDegeneration)
  evidence := [
    { pmid := 36003149, year := 2022, kind := .review, polarity := .supports, note := "By contrast, Abcd1-null mice display late-onset locomotion defects, and axonal degeneration in the spinal cord and sciatic nerve beginning ∼15 months of age (Pujol et al., 2002); therefore, this mouse more appropriately models AMN than ALD." },
    { pmid := 42098404, year := 2026, kind := .mechanistic, polarity := .supports, note := "Abcd1 hemizygous null mice show axonal degeneration of the sciatic nerve and spinal cord long tracts and hypermyelination." }
  ]

def st_abcd1MediatedPeroxisomalFattyAcidTransportDefect_neurodegeneration : Statement where
  id := "st_abcd1MediatedPeroxisomalFattyAcidTransportDefect_neurodegeneration"
  text := "abcd1-mediated peroxisomal fatty acid transport defect raises neurodegeneration"
  claim := .effect s_abcd1MediatedPeroxisomalFattyAcidTransportDefect .pos (.phenotype p_neurodegeneration)
  evidence := [
    { pmid := 21786300, year := 2011, kind := .mechanistic, polarity := .supports, note := "Classical inactivation of ABCD1 in the mouse results in late onset neurodegeneration with axonopathy in the spinal cord that, in the absence of inflammatory demyelination in the brain, resembles the most frequent X-ALD phenotype or adrenomyeloneuropathy.16,17 Oxidative damage has been evidenced in postmortem brain samples from individuals with cerebral ALD18,19 and in mouse spinal cord prior to disease onset.20 The source of this oxidative damage is possibly related to the excess of saturated and unsaturated VLCFA, shown to generate both free radicals and oxidative damage to proteins in vitro.20,21" },
    { pmid := 23250880, year := 2012, kind := .mechanistic, polarity := .supports, note := "Classical inactivation of Abcd1 in the mouse results in late onset neurodegeneration with axonopathy in spinal cord, in the absence of inflammatory demyelination in the brain, resembling the most frequent X-linked adrenoleukodystrophy phenotype or adrenomyeloneuropathy (Forss-Petter et al., 1997; Lu et al., 1997; Pujol et al., 2002, 2004)." }
  ]

-- st_abcd1MediatedPeroxisomalFattyAcidTransportDefect_abnormalityOfPeripheralNervousSystemElectrophysiology: no sound quote, no statement.

def st_abcd1MediatedPeroxisomalFattyAcidTransportDefect_axonalDegeneration : Statement where
  id := "st_abcd1MediatedPeroxisomalFattyAcidTransportDefect_axonalDegeneration"
  text := "abcd1-mediated peroxisomal fatty acid transport defect raises axonal degeneration"
  claim := .effect s_abcd1MediatedPeroxisomalFattyAcidTransportDefect .pos (.phenotype p_axonalDegeneration)
  evidence := [
    { pmid := 23768953, year := 2013, kind := .mechanistic, polarity := .supports, note := "The mouse model of X-ALD, a knockout of the ABCD1 protein, presents with a slow progressing, late onset axonal degeneration resembling human AMN [7,8]." },
    { pmid := 29059709, year := 2017, kind := .mechanistic, polarity := .supports, note := "Importantly, ABCD1 deficiency in mice also leads to axonal degeneration, resembling findings in AMN patients.12 In AMN mice, previous studies have noted that microglial activation coincides with noninflammatory axonal degeneration13, 14; similar observations have been made in human AMN spinal cord.12 Despite these findings, no detailed studies on the molecular and functional change of microglia in the absence of ABCD1 have been conducted, and the impact of microglia upon long‐tract degeneration remains unclear." },
    { pmid := 33173540, year := 2020, kind := .review, polarity := .supports, note := "The Abcd1– mutant mouse exhibits late-onset axonal degeneration of the spinal cord corticospinal tracts and microglial and astroglial activation, compatible with chronic low-level stimulation of the innate immune response, and constitutes a good model for ALD (Pujol et al., 2002; Ruiz et al., 2015)." },
    { pmid := 36003149, year := 2022, kind := .review, polarity := .supports, note := "By contrast, Abcd1-null mice display late-onset locomotion defects, and axonal degeneration in the spinal cord and sciatic nerve beginning ∼15 months of age (Pujol et al., 2002); therefore, this mouse more appropriately models AMN than ALD." },
    { pmid := 40868148, year := 2025, kind := .review, polarity := .supports, note := "In 16- to 21-month-old Abcd1-/y mice (n = 4), the cervical, thoracic, and lumbar regions of the spinal cord showed some focal abnormalities in white matter [125], such as redundant myelin sheaths, and degenerating axons [125]." },
    { pmid := 42098404, year := 2026, kind := .mechanistic, polarity := .supports, note := "Abcd1 hemizygous null mice show axonal degeneration of the sciatic nerve and spinal cord long tracts and hypermyelination." }
  ]

def st_veryLongChainFattyAcidAccumulation_axonalDegeneration : Statement where
  id := "st_veryLongChainFattyAcidAccumulation_axonalDegeneration"
  text := "very long-chain fatty acid accumulation raises axonal degeneration"
  claim := .effect s_veryLongChainFattyAcidAccumulation .pos (.phenotype p_axonalDegeneration)
  evidence := [
    { pmid := 30732635, year := 2019, kind := .observational, polarity := .supports, note := "ABCD1 deficiency with defective ALDP and subsequent VLCFA accumulation are thought to be responsible for the axonal degeneration underlying the clinically detectable spinal cord disease in ALD patients [1]." },
    { pmid := 41097206, year := 2025, kind := .review, polarity := .supports, note := "At the spinal cord level, excess VLCFA leads to axonal degeneration and progressive motor and sensory deficits, as observed in AMN [1,8]." },
    { pmid := 41951494, year := 2026, kind := .mechanistic, polarity := .supports, note := "Mutations in this gene result in a loss of protein function, leading to the accumulation of saturated VLCFAs, predominantly hexacosanoic acid (C26:0), in plasma, brain white matter, spinal cord, adrenal glands, and testes [3]. This biochemical defect triggers a cascade of downstream pathological events, including oxidative stress, mitochondrial impairment, calcium dysregulation, bioenergetic failures, neuroinflammation, demyelination, and axonal degeneration, all of which contribute to disease progression [2,[4], [5], [6]]." }
  ]

def st_oxidativeStress_axonalDegeneration : Statement where
  id := "st_oxidativeStress_axonalDegeneration"
  text := "oxidative stress raises axonal degeneration"
  claim := .effect s_oxidativeStress .pos (.phenotype p_axonalDegeneration)
  evidence := [
    { pmid := 34943935, year := 2021, kind := .review, polarity := .supports, note := "Oxidative damage has been shown to occur before disease onset in a mouse model of ALD [51], and is believed to underlie axonal degeneration, since treatment with antioxidants could counteract this damage [52] as well as reverse locomotor impairment in mice deficient in both ABCD1 and ABCD2 [53]." },
    { pmid := 40693081, year := 2025, kind := .observational, polarity := .supports, note := "The dysfunction in these cells, in conjunction with oxidative stress and the release of pro-inflammatory cytokines, contributes to axonal degeneration in the central nervous system [6]." }
  ]

def st_peripheralNeuropathy_neurogenicBladder : Statement where
  id := "st_peripheralNeuropathy_neurogenicBladder"
  text := "peripheral neuropathy raises neurogenic bladder"
  claim := .effect p_peripheralNeuropathy .pos (.phenotype p_neurogenicBladder)
  evidence := [
    { pmid := 1981126, year := 1990, kind := .observational, polarity := .supports, note := "Bethanechol chloride, a cholinergic agent and bunazosin hydrochloride, an alpha adrenergic blocking agent were administered orally to 28 patients with neurogenic bladder due to peripheral nerve disorders." },
    { pmid := 36483903, year := 2022, kind := .review, polarity := .supports, note := "Peripheral nerve pathology such as diabetic neuropathy can lead to neurogenic bladder dysfunction due to autonomic and peripheral neuropathy [15]." },
    { pmid := 36760867, year := 2023, kind := .observational, polarity := .supports, note := "In diabetic patients, due to metabolic disorders, vascular disorders, nerve conduction disorders, and other causes, the peripheral nerves that innervate the bladder and urethral sphincter are damaged, resulting in a neurogenic bladder (4)." },
    { pmid := 38420055, year := 2024, kind := .observational, polarity := .supports, note := "Additionally, diabetes mellitus is a well-known complication of DM1, and if not properly treated, may cause diabetic polyneuropathy [2], leading to exacerbating of gait instability, distal weakness, and neurogenic bladder." },
    { pmid := 40831607, year := 2025, kind := .review, polarity := .supports, note := "Some authors suggest that neurogenic bladder disorders that result from peripheral neuropathy, which disrupts the normal communication between the bladder and the nervous system, are associated with CMT." }
  ]

def st_peripheralNeuropathy_paraparesis : Statement where
  id := "st_peripheralNeuropathy_paraparesis"
  text := "peripheral neuropathy raises paraparesis"
  claim := .effect p_peripheralNeuropathy .pos (.phenotype p_paraparesis)
  evidence := [
    { pmid := 8174334, year := 1993, kind := .observational, polarity := .supports, note := "Ten patients with paraparesis due to peripheral neuropathies showed an unusual symptom characterized by an inability to stand still despite the ability to walk." },
    { pmid := 37587485, year := 2023, kind := .observational, polarity := .supports, note := "In total, the patient presented with pancytopenia with febrile neutropenia, urinary sepsis, bilateral pulmonary embolism and paraparesis due to polyneuropathy." },
    { pmid := 39180675, year := 2024, kind := .observational, polarity := .supports, note := "Chemotherapy-induced peripheral neuropathy is a delayed effect of a chemotherapy agent, leading a chronic pain syndrome and persistent paraparesis (Staff et al. 2017)." },
    { pmid := 40201416, year := 2025, kind := .observational, polarity := .supports, note := "Objective To describe a case of paraparesis caused by both peripheral neuropathy and spinal cord injury following a lightning strike, highlighting imaging findings and neurophysiological results to improve understanding and management." },
    { pmid := 42011407, year := 2026, kind := .observational, polarity := .supports, note := "We report a patient without prior hematologic disease who presented with isolated CNS blast phase with a lymphoid phenotype as the first manifestation of CML, associated with leptomeningeal infiltration and axonal sensorimotor polyneuropathy leading to paraparesis." }
  ]

def st_neurodegeneration_mentalDeterioration : Statement where
  id := "st_neurodegeneration_mentalDeterioration"
  text := "neurodegeneration raises mental deterioration"
  claim := .effect p_neurodegeneration .pos (.phenotype p_mentalDeterioration)
  evidence := [
    { pmid := 25834699, year := 2015, kind := .review, polarity := .supports, note := "AD is characterized by memory impairment and cognitive decline due to neuronal loss mainly in the neocortex and the hippocampus." },
    { pmid := 29765853, year := 2017, kind := .review, polarity := .supports, note := "As we age, cognitive decline, though not inevitable, is a common occurrence resulting from the process of neurodegeneration." },
    { pmid := 29653606, year := 2018, kind := .review, polarity := .supports, note := "Many in the field are convinced that amyloidosis induces or facilitates the spread of pathologic tau (perhaps by promoting pathologic tau strains [218,219]), pathologic tau is immediately proximate to neurodegeneration, and neurodegeneration is the proximate cause of cognitive decline (C)." },
    { pmid := 32949546, year := 2020, kind := .review, polarity := .supports, note := "Many patients with multiple sclerosis have progressive cognitive decline due to neurodegeneration.69 Gradual slowing on CPS tests such as the SDMT70 is related to a loss of grey matter volume (eg, thalamic atrophy)71 and is partly mitigated by the effects of cognitive reserve.72, 73 Monitoring for progressing cognitive dysfunction is, therefore, one goal for screening in clinical settings." },
    { pmid := 37920607, year := 2023, kind := .observational, polarity := .supports, note := "Cerebrovascular disease and neurodegeneration are causes of cognitive decline and dementia, for which primary prevention options are currently lacking." }
  ]

def st_peripheralNeuropathy_incoordination : Statement where
  id := "st_peripheralNeuropathy_incoordination"
  text := "peripheral neuropathy raises incoordination"
  claim := .effect p_peripheralNeuropathy .pos (.phenotype p_incoordination)
  evidence := [
    { pmid := 17872358, year := 2007, kind := .review, polarity := .supports, note := "Large-nerve fiber neuropathy produces numbness, ataxia, and incoordination, thus impairing activities of daily living and causing falls and fractures." },
    { pmid := 38845187, year := 2025, kind := .review, polarity := .supports, note := "Neuropathies that cause sensory loss can worsen fine motor incoordination and impair protective sensation due to hyper or hyposensitivity to touch, pain, proprioception, and temperature." }
  ]

def st_hypogonadism_erectileDysfunction : Statement where
  id := "st_hypogonadism_erectileDysfunction"
  text := "hypogonadism raises erectile dysfunction"
  claim := .effect p_hypogonadism .pos (.phenotype p_erectileDysfunction)
  evidence := [
    { pmid := 15308386, year := 2004, kind := .review, polarity := .supports, note := "The high prevalence of erectile dysfunction in patients with diabetes is caused mainly by vascular and neurological conditions;nevertheless, hypogonadism may also contribute to erectile dysfunction and to changes in mood, libido, body composition, and bone density." },
    { pmid := 15496851, year := 2004, kind := .review, polarity := .supports, note := "Prominent diseases of the endocrine system, such as diabetes mellitus, hypogonadism, and hyperprolactinemia, may cause erectile dysfunction (ED)." },
    { pmid := 30549861, year := 2017, kind := .review, polarity := .supports, note := "Late-onset hypogonadism (LOH) is diagnosed when declining testosterone con- centrations in the aging male cause ED and the metabolic syndrome (MetS)." }
  ]

end BioLean.Diseases.Adrenoleukodystrophy
