import BioLean
import BioLean.Lib.Diseases.MultipleSclerosis

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/multiple_sclerosis/steps/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.MultipleSclerosis

def st_demyelination_opticNeuritis : Statement where
  id := "st_demyelination_opticNeuritis"
  text := "demyelination raises optic neuritis"
  claim := .effect s_demyelination .pos (.phenotype p_opticNeuritis)
  evidence := [
    { pmid := 15664543, year := 2005, kind := .review, polarity := .supports, note := "By contrast, tissue-injury mechanisms involving inflammatory demyelination can involve more eloquent sites, such as the optic nerve and brainstem, which can correspondingly produce the development of well recognised syndromes such as optic neuritis and internuclear ophthalmoplegia, respectively." },
    { pmid := 34103889, year := 2021, kind := .observational, polarity := .supports, note := "Optic neuritis is an inflammatory condition of the optic nerve characterized by a sudden onset of unilateral visual loss and eye pain with a normal optic nerve appearance in the fundus examination, usually affecting young females. Demyelination associated with MS is the most common cause." }
  ]

def st_demyelination_visionProblems : Statement where
  id := "st_demyelination_visionProblems"
  text := "demyelination raises vision problems"
  claim := .effect s_demyelination .pos (.phenotype p_visionProblems)
  evidence := [
    { pmid := 42265653, year := 2026, kind := .observational, polarity := .supports, note := "Optic neuritis (ON) is an inflammatory condition of the optic nerve that causes damage to the myelin sheath and nerve fibers, leading to acute visual impairment." },
    { pmid := 43030519, year := 2026, kind := .observational, polarity := .supports, note := "Despite this, visual symptoms in MS remain difficult to attribute, as demyelination, intraocular inflammation and the ocular adverse effects of disease-modifying therapies may all produce overlapping complaints [5]." }
  ]

def st_demyelination_internuclearOphthalmoplegia : Statement where
  id := "st_demyelination_internuclearOphthalmoplegia"
  text := "demyelination raises internuclear ophthalmoplegia"
  claim := .effect s_demyelination .pos (.phenotype p_internuclearOphthalmoplegia)
  evidence := [
    { pmid := 15664543, year := 2005, kind := .review, polarity := .supports, note := "By contrast, tissue-injury mechanisms involving inflammatory demyelination can involve more eloquent sites, such as the optic nerve and brainstem, which can correspondingly produce the development of well recognised syndromes such as optic neuritis and internuclear ophthalmoplegia, respectively." },
    { pmid := 29467711, year := 2018, kind := .review, polarity := .supports, note := "In the brain stem, demyelination and axonal damage of the medial longitudinal fasciculus (MLF) within the midline tegmentum of the pons (ventral to the fourth ventricle) or the midbrain (ventral to the cerebral aqueduct) results in internuclear ophthalmoparesis (INO), the most common saccadic disorder observed in MS." },
    { pmid := 31004067, year := 2019, kind := .observational, polarity := .supports, note := "The cause of an INO is demyelination in the medial longitudinal fasciculus (MLF)." }
  ]

def st_demyelination_nystagmus : Statement where
  id := "st_demyelination_nystagmus"
  text := "demyelination raises nystagmus"
  claim := .effect s_demyelination .pos (.phenotype p_nystagmus)
  evidence := [
    { pmid := 28320194, year := 2017, kind := .review, polarity := .supports, note := "Pharmacotherapy with memantine or gabapentin might be an attractive treatment option since one possible etiology of acquired pendular nystagmus in these patients is the disruption of the neural integrator due to demyelination, as proposed for MS." }
  ]

def st_demyelination_vertigo : Statement where
  id := "st_demyelination_vertigo"
  text := "demyelination raises vertigo"
  claim := .effect s_demyelination .pos (.phenotype p_vertigo)
  evidence := [
    { pmid := 42719211, year := 2026, kind := .review, polarity := .supports, note := "A subset of patients presents with vertigo, dizziness, imbalance, and a range of acute oculomotor deficits. The underlying cause may be either a newly formed demyelinating plaque within central vestibular structures—most commonly located in the brainstem or cerebellum—or a benign peripheral vestibular disorder unrelated to MS." }
  ]

def st_demyelination_dysphagia : Statement where
  id := "st_demyelination_dysphagia"
  text := "demyelination raises dysphagia"
  claim := .effect s_demyelination .pos (.phenotype p_dysphagia)
  evidence := [
    { pmid := 34226958, year := 2022, kind := .review, polarity := .supports, note := "The most common causes of CNS autoimmune dysphagia are demyelinating and inflammatory lesions in the brainstem, occurring in patients with multiple sclerosis and neuromyelitis optica spectrum disorders." }
  ]

def st_demyelination_ataxia : Statement where
  id := "st_demyelination_ataxia"
  text := "demyelination raises ataxia"
  claim := .effect s_demyelination .pos (.phenotype p_ataxia)
  evidence := [
    { pmid := 41878592, year := 2026, kind := .observational, polarity := .supports, note := "However, demyelination allows current to ‘leak’ into neighboring axons, depolarizing them and triggering involuntary, brief, and stereotyped motor discharges. This mechanism explains the sudden onset, short duration, and high frequency of paroxysmal dystonia, tonic spasms, and dysarthria–ataxia in MS." }
  ]

-- st_demyelination_intentionTremor: no sound quote, no statement.

def st_demyelination_spasticity : Statement where
  id := "st_demyelination_spasticity"
  text := "demyelination raises spasticity"
  claim := .effect s_demyelination .pos (.phenotype p_spasticity)
  evidence := [
    { pmid := 42278959, year := 2026, kind := .observational, polarity := .supports, note := "In MS, spasticity results from demyelination and axonal damage within central motor pathways, leading to loss of inhibitory supraspinal control over spinal reflex circuits [8]." }
  ]

-- st_demyelination_sensoryDisturbances: no sound quote, no statement.

def st_demyelination_paresthesia : Statement where
  id := "st_demyelination_paresthesia"
  text := "demyelination raises paresthesia"
  claim := .effect s_demyelination .pos (.phenotype p_paresthesia)
  evidence := [
    { pmid := 42564694, year := 2026, kind := .observational, polarity := .supports, note := "Lhermitte’s sign is the presence of paresthesia that radiates down the spine or limbs with neck flexion, which is a clinical manifestation of transverse myelitis caused by demyelination." },
    { pmid := 43014403, year := 2026, kind := .observational, polarity := .supports, note := "Subacute combined degeneration (SCD) is an uncommon neurologic complication of vitamin B12 deficiency characterized by demyelination of the dorsal and lateral columns of the spinal cord, resulting in weakness, paresthesias, sensory deficits, and gait ataxia." }
  ]

def st_demyelination_dysesthesia : Statement where
  id := "st_demyelination_dysesthesia"
  text := "demyelination raises dysesthesia"
  claim := .effect s_demyelination .pos (.phenotype p_dysesthesia)
  evidence := [
    { pmid := 10202981, year := 1999, kind := .observational, polarity := .supports, note := "Patients with multiple sclerosis (MS) often show positive symptoms of painful tonic seizure and dysesthesia as well as negative symptoms of paralysis and hypesthesia. Positive manifestation is paroxysmal and/or persistent. These are considered to be mediated by ectopic impulses generated at the site of demyelination, whereas negative symptoms are caused by conduction block." }
  ]

def st_demyelination_lhermitteSign : Statement where
  id := "st_demyelination_lhermitteSign"
  text := "demyelination raises lhermitte's sign"
  claim := .effect s_demyelination .pos (.phenotype p_lhermitteSign)
  evidence := [
    { pmid := 19820879, year := 2009, kind := .observational, polarity := .supports, note := "The pathophysiology of Lhermitte’s sign was classically described as related to the stretching of the hyperexcitable demyelinated dorsal column of the spinal cord, particularly at the cervical level, thereby triggering an electric shock-like sensation.4,8" }
  ]

-- st_demyelination_bladderAndBowelDysfunction: no sound quote, no statement.

-- st_demyelination_maleSexualDysfunction: no sound quote, no statement.

def st_demyelination_fatigue : Statement where
  id := "st_demyelination_fatigue"
  text := "demyelination raises fatigue"
  claim := .effect s_demyelination .pos (.phenotype p_fatigue)
  evidence := [
    { pmid := 17409388, year := 2008, kind := .review, polarity := .supports, note := "Primary fatigue may be the result of inflammation, demyelination, or axonal loss." }
  ]

def st_demyelination_depression : Statement where
  id := "st_demyelination_depression"
  text := "demyelination raises depression"
  claim := .effect s_demyelination .pos (.phenotype p_depression)
  evidence := [
    { pmid := 38551913, year := 2024, kind := .review, polarity := .supports, note := "This may suggest that structural damage of WM and GM (e.g., neuroaxonal loss and/or demyelination) within these regions is responsible for depression and fatigue in pwRRMS, albeit not consistent findings across the literature." }
  ]

-- st_demyelination_memoryImpairment: no sound quote, no statement.

def st_demyelination_pain : Statement where
  id := "st_demyelination_pain"
  text := "demyelination raises pain"
  claim := .effect s_demyelination .pos (.phenotype p_pain)
  evidence := [
    { pmid := 30782116, year := 2019, kind := .review, polarity := .supports, note := "There is broad consensus that the primary mechanism of paroxysmal pain in TN is the focal demyelination of primary afferents at the entry of the trigeminal root into the pons." }
  ]

-- st_demyelination_muscleWeakness: no sound quote, no statement.

-- st_demyelination_gaitAndBalanceIssues: no sound quote, no statement.

def st_demyelination_cognitiveImpairment : Statement where
  id := "st_demyelination_cognitiveImpairment"
  text := "demyelination raises cognitive impairment"
  claim := .effect s_demyelination .pos (.phenotype p_cognitiveImpairment)
  evidence := [
    { pmid := 43036088, year := 2026, kind := .review, polarity := .supports, note := "Multiple sclerosis is a chronic inflammatory autoimmune disease resulting in progressive demyelination of the central nervous system, leading to symptoms such as motor discoordination, cognitive deficits, and ocular dysfunction." }
  ]

-- st_demyelination_cnsMitochondrialRespiratoryDeficiency: no sound quote, no statement.

def st_ebna1GlialCAMMolecularMimicry_inflammatoryLesions : Statement where
  id := "st_ebna1GlialCAMMolecularMimicry_inflammatoryLesions"
  text := "ebna1-glialcam molecular mimicry raises inflammatory lesions"
  claim := .effect s_ebna1GlialCAMMolecularMimicry .pos (.process s_inflammatoryLesions)
  evidence := [
    { pmid := 40430026, year := 2025, kind := .observational, polarity := .supports, note := "EBV infections seem to constitute a causal factor for developing MS [53], as found for EBNA1-peptide epitope mimicry mechanisms, with the central nervous system protein glial cell adhesion molecule (GlialCAM) leading to nervous tissue lesions [54]." }
  ]

def st_th1Th17MediatedNeuroinflammation_inflammatoryLesions : Statement where
  id := "st_th1Th17MediatedNeuroinflammation_inflammatoryLesions"
  text := "th1/th17-mediated neuroinflammation raises inflammatory lesions"
  claim := .effect s_th1Th17MediatedNeuroinflammation .pos (.process s_inflammatoryLesions)
  evidence := [
    { pmid := 36319587, year := 2023, kind := .mechanistic, polarity := .supports, note := "IFNγ− and IL-17-producing CD4+ Thelper lymphocytes (TH1 and TH17, respectively) are widely considered to be among the main orchestrators of multiple sclerosis lesion formation." },
    { pmid := 37760930, year := 2023, kind := .review, polarity := .supports, note := "Initial investigations suggested that auto-reactive CD4+ T cells producing interferon-gamma (IFN-γ) were the main contributors to inflammation in MS lesions; however, more recent investigations have thrown other cell types, particularly T helper 17 (Th17) cells, into focus as primary aggressors of MS lesions." },
    { pmid := 39194732, year := 2024, kind := .mechanistic, polarity := .supports, note := "In addition to this, CD4+ T cells secreting IFN-γ (Th1) or IL-17 (Th17) have a leading role in the pathogenic lesions of EAE and MS, together with CD8+ T cells [49,50,51]." },
    { pmid := 40978496, year := 2025, kind := .review, polarity := .supports, note := "Th17 cells secrete interleukin-17 (IL-17), which disrupts the BBB and promotes the infiltration of neutrophils and additional immune cells, further escalating inflammation and lesion formation [15]." },
    { pmid := 43080736, year := 2026, kind := .review, polarity := .supports, note := "At the cellular level, autoreactive CD4+ T cells (Th1 and Th17 subsets), CD8+ T cells, B cells, and activated microglia orchestrate an immune assault against myelin and the underlying axon, leading to focal lesion formation, diffuse white-matter injury, and cortical demyelination (1, 2)." }
  ]

-- st_th1Th17MediatedNeuroinflammation_oligodendrocytePrecursorAndMicroglialAutophagicMitophagicDysregulation: no sound quote, no statement.

def st_sema4aDrivenTh1Th17Skewing_th1Th17MediatedNeuroinflammation : Statement where
  id := "st_sema4aDrivenTh1Th17Skewing_th1Th17MediatedNeuroinflammation"
  text := "sema4a-driven th1/th17 skewing raises th1/th17-mediated neuroinflammation"
  claim := .effect s_sema4aDrivenTh1Th17Skewing .pos (.phenotype s_th1Th17MediatedNeuroinflammation)
  evidence := [
    { pmid := 42653016, year := 2026, kind := .review, polarity := .supports, note := "Through interactions with Plexin-D1, Tim-2, and NRP1, Sema4A enhances activation of STAT1, STAT4, and NF-κB, favoring differentiation of Th1 and Th17 lymphocytes while suppressing regulatory T-cell activity [186]. The resulting increase in IFN-γ and IL-17 amplifies macrophage activation and microglial reactivity, processes increasingly recognized as important contributors to central sensitization following peripheral nerve injury [187]." }
  ]

-- st_semaphorinImpairedOligodendrocytePrecursorRecruitment_demyelination: no sound quote, no statement.

def st_compartmentalizedCNSInflammation_axonalDamage : Statement where
  id := "st_compartmentalizedCNSInflammation_axonalDamage"
  text := "compartmentalized cns inflammation raises axonal damage"
  claim := .effect s_compartmentalizedCNSInflammation .pos (.phenotype s_axonalDamage)
  evidence := [
    { pmid := 40167785, year := 2025, kind := .observational, polarity := .supports, note := "Progressive MS subtypes are characterized by a compartmentalized inflammatory response in brain, being most extensive in leptomeninges and perivascular spaces and causing diffuse NAWM injury (demyelination, axonal degeneration) [30]." },
    { pmid := 41680838, year := 2026, kind := .observational, polarity := .supports, note := "Among factors contributing to irreversible disability accumulation, intrathecal compartmentalised inflammation has been suggested to play a crucial role, leading to extensive demyelination in white and grey matter (GM) and axonal and neuronal loss [3]." },
    { pmid := 42196536, year := 2026, kind := .review, polarity := .supports, note := "In progressive MS, BTK-expressing immune populations have been observed in and around chronic active lesions, consistent with the concept of “smoldering” compartmentalized inflammation that contributes to ongoing demyelination, axonal injury, and neurodegeneration [177]." },
    { pmid := 42387307, year := 2026, kind := .observational, polarity := .supports, note := "Increasing evidence indicates that compartmentalized, smoldering inflammation within the CNS, which is driven largely by microglia, macrophages, and astrocytes, plays a central role in promoting neuroaxonal degeneration in MS [4, 5, 6, 7, 8, 9]." },
    { pmid := 42518007, year := 2026, kind := .review, polarity := .supports, note := "Furthermore, the metabolism of B cells within the CNS, particularly in the meninges where they can form tertiary lymphoid structures in progressive MS, likely contributes to the compartmentalized, smoldering inflammation that drives cortical demyelination and axonal loss (Pikor et al. 2016)." },
    { pmid := 42939313, year := 2026, kind := .mechanistic, polarity := .supports, note := "Disease progression in the progressive forms of multiple sclerosis (MS) is largely driven by smoldering inflammation behind an intact blood–brain barrier (BBB), leading to diffuse chronic demyelination, progressive axonal loss, and impaired remyelination capacity [2,3,4]." }
  ]

-- st_compartmentalizedCNSInflammation_microglialNLRP3InflammasomeActivation: no sound quote, no statement.

-- st_compartmentalizedCNSInflammation_chronicInflammationInducedOligodendroglialAndGlialSenescence: no sound quote, no statement.

def st_compartmentalizedCNSInflammation_cognitiveImpairment : Statement where
  id := "st_compartmentalizedCNSInflammation_cognitiveImpairment"
  text := "compartmentalized cns inflammation raises cognitive impairment"
  claim := .effect s_compartmentalizedCNSInflammation .pos (.phenotype p_cognitiveImpairment)
  evidence := [
    { pmid := 42420786, year := 2026, kind := .observational, polarity := .supports, note := "Both PRLs and CP enlargement reflect chronic compartmentalized inflammation that ultimately led to disability accrual. The persistent microglial activity at the rim of chronic active lesions contributes to neuroaxonal damage and clinical/cognitive disability [6]." },
    { pmid := 42651139, year := 2026, kind := .review, polarity := .supports, note := "Increasing evidence indicates that chronic, compartmentalized inflammation, often conceptualized as “smouldering MS”, contributes to tissue injury, brain atrophy, disability accumulation, and possibly cognitive decline [3,4]." }
  ]

def st_oligodendrocytePrecursorAndMicroglialAutophagicMitophagicDysregulation_demyelination : Statement where
  id := "st_oligodendrocytePrecursorAndMicroglialAutophagicMitophagicDysregulation_demyelination"
  text := "oligodendrocyte precursor and microglial autophagic-mitophagic dysregulation raises demyelination"
  claim := .effect s_oligodendrocytePrecursorAndMicroglialAutophagicMitophagicDysregulation .pos (.phenotype s_demyelination)
  evidence := [
    { pmid := 40717814, year := 2025, kind := .review, polarity := .supports, note := "Aberrant autophagic processes contribute to the accumulation of dysfunctional organelles and misfolded proteins, exacerbating neuroinflammation and demyelination." },
    { pmid := 41860040, year := 2026, kind := .review, polarity := .supports, note := "Excessive or dysregulated autophagy, particularly within T lymphocytes, microglia and neurons, can amplify immune-mediated damage, promote demyelination and exacerbate axonal injury." },
    { pmid := 41995755, year := 2026, kind := .review, polarity := .supports, note := "Impaired mitophagy not only perpetuates inflammatory signaling via mtDAMP release (detailed in Sect. 'cGAS–STING Pathway: Linking Mitochondrial Damage to Chronic Neuroinflammation') but also exerts primary metabolic effects that directly contribute to demyelination." }
  ]

def st_chronicInflammationInducedOligodendroglialAndGlialSenescence_demyelination : Statement where
  id := "st_chronicInflammationInducedOligodendroglialAndGlialSenescence_demyelination"
  text := "chronic inflammation-induced oligodendroglial and glial senescence raises demyelination"
  claim := .effect s_chronicInflammationInducedOligodendroglialAndGlialSenescence .pos (.phenotype s_demyelination)
  evidence := [
    { pmid := 40528299, year := 2025, kind := .review, polarity := .supports, note := "Regardless of our hypothesis being true, we have covered numerous points of evidence and argued in depth that the senescent glial cell burden contributes to multiple pathological aspects of AD in mouse models and patients: spreading protein aggregates of amyloid beta (Aβ) and/or hyperphosphorylated tau (hp‐tau), demyelination, synaptic loss, and spatial memory performance." },
    { pmid := 42072300, year := 2026, kind := .review, polarity := .supports, note := "In MS, OPCs in demyelinating lesions represent the key senescent population, as their impaired differentiation capacity and SASP-mediated inhibition of remyelination contribute to the consolidation of demyelination and the transition to progressive disability [12,82]." },
    { pmid := 42909951, year := 2026, kind := .review, polarity := .supports, note := "In parallel, persistent neuroinflammation may induce senescence-like changes in CNS-resident cells, including neurons (133), microglia, astrocytes, oligodendrocytes, and oligodendrocyte progenitor cells (134). These changes could contribute to demyelination and neurodegeneration even in relatively young pwMS." }
  ]

-- st_microglialNLRP3InflammasomeActivation_axonalDamage: no sound quote, no statement.

def st_clonallyExpandedNeuronalMtDNADeletions_cnsMitochondrialRespiratoryDeficiency : Statement where
  id := "st_clonallyExpandedNeuronalMtDNADeletions_cnsMitochondrialRespiratoryDeficiency"
  text := "aerobic respiration lowers cns mitochondrial respiratory deficiency"
  claim := .effect s_clonallyExpandedNeuronalMtDNADeletions .neg (.phenotype s_cnsMitochondrialRespiratoryDeficiency)
  evidence := [
    { pmid := 24503004, year := 2014, kind := .review, polarity := .supports, note := "Respiratory deficiency due to high mtDNA deletion levels is however found in other neuronal populations in patients with Alzheimer's disease (AD) and multiple sclerosis (Campbell et al., 2011; Krishnan et al., 2012)." },
    { pmid := 42204067, year := 2026, kind := .review, polarity := .supports, note := "A striking finding in MS is the accumulation of clonally expanded mtDNA deletions in neurons of the cortex and deep gray matter, similar to patterns seen in aging but markedly accelerated [117]. These deletions impair respiratory chain function, particularly complex IV, creating a mosaic of respiratory-deficient neurons that are preferentially vulnerable to further injury." },
    { pmid := 42728666, year := 2026, kind := .review, polarity := .supports, note := "In the brain, dopaminergic neurons of the substantia nigra were shown to accumulate high levels of clonally expanded mtDNA deletions during normal aging, with deletion burden significantly higher in respiratory‐deficient than respiratory‐normal neurons, implicating the expanded mutation directly in the defect (Bender et al. 2006)." }
  ]

def st_cnsMitochondrialRespiratoryDeficiency_axonalDamage : Statement where
  id := "st_cnsMitochondrialRespiratoryDeficiency_axonalDamage"
  text := "cns mitochondrial respiratory deficiency raises axonal damage"
  claim := .effect s_cnsMitochondrialRespiratoryDeficiency .pos (.phenotype s_axonalDamage)
  evidence := [
    { pmid := 40820461, year := 2026, kind := .review, polarity := .supports, note := "In MS, chronic inflammation lowers mitochondrial function, reducing membrane potential and ATP, hindering neuron regeneration and promoting axonal degeneration [125]." },
    { pmid := 41658744, year := 2026, kind := .review, polarity := .supports, note := "Mitochondrial respiratory chain deficiencies, particularly in demyelinated axons, lead to compromised ATP production and impaired bioenergetics in MS [11,13,24]. This energy deficit disrupts axonal transport and accelerates axonal degeneration [13,24]." },
    { pmid := 42642835, year := 2026, kind := .review, polarity := .supports, note := "In MS, dimethyl fumarate provides clear benefits in relapsing‐remitting forms by activating Nrf2 and suppressing NF‐κB, but it does not fully halt progressive axonal degeneration caused by mitochondrial energy failure (Okuda et al. 2023)." }
  ]

def st_th1Th17MediatedNeuroinflammation_demyelination : Statement where
  id := "st_th1Th17MediatedNeuroinflammation_demyelination"
  text := "th1/th17-mediated neuroinflammation raises demyelination"
  claim := .effect s_th1Th17MediatedNeuroinflammation .pos (.phenotype s_demyelination)
  evidence := [
    { pmid := 19890056, year := 2009, kind := .mechanistic, polarity := .supports, note := "Experimental autoimmune encephalomyelitis (EAE) is a model of human multiple sclerosis induced by autoreactive Th cells that mediate tissue inflammation and demyelination in the CNS." },
    { pmid := 42383100, year := 2026, kind := .review, polarity := .supports, note := "Pro-inflammatory Th1 and Th17 responses promote blood–brain barrier disruption, immune-cell recruitment, microglial and astrocyte activation, demyelination, axonal injury, and relapse-associated neuroinflammation, whereas Th2 and Treg pathways support immune regulation, tissue repair, remyelination, and limitation of CNS damage." },
    { pmid := 42885156, year := 2026, kind := .mechanistic, polarity := .supports, note := "Cytokines such as interferon‐gamma (IFNγ), secreted by Th1 cells, and interleukin 17A (IL‐17A), secreted by Th17 cells, may promote pro‐inflammatory immune responses, leading to demyelinating lesions in the CNS [5, 6]." },
    { pmid := 43036088, year := 2026, kind := .review, polarity := .supports, note := "Specifically, Th1 and Th17 cells release cytokines that promote inflammation, damage myelin, and break down the blood‐brain barrier (Kunkl et al. 2020)." }
  ]

def st_inflammatoryLesions_demyelination : Statement where
  id := "st_inflammatoryLesions_demyelination"
  text := "inflammatory lesions raises demyelination"
  claim := .effect s_inflammatoryLesions .pos (.phenotype s_demyelination)
  evidence := [
    { pmid := 40109663, year := 2025, kind := .review, polarity := .supports, note := "This condition is characterized by the development of inflammatory lesions within the CNS, resulting in the degradation of myelin sheaths and subsequent damage to demyelinated axons (Thirion et al., 2023)." },
    { pmid := 40332536, year := 2025, kind := .review, polarity := .supports, note := "The typical pathology that characterizes MS is perivenular inflammatory lesions that result in demyelinating plaques." },
    { pmid := 41383265, year := 2025, kind := .mechanistic, polarity := .supports, note := "As stated by the author, inflammatory lesions in the white matter are another cause of demyelination in the CPZ mouse model of MS; these lesions are also responsible for the observed clinical deficits." },
    { pmid := 42675529, year := 2026, kind := .mechanistic, polarity := .supports, note := "Inflammatory lesions in the white matter lead to demyelination in EAE and MS, resulting in clinical impairments." },
    { pmid := 42784114, year := 2026, kind := .observational, polarity := .supports, note := "The hallmark of MS pathology is the development of perivenular inflammatory lesions characterized by infiltrating CD8+ T cells, which ultimately leads to demyelination and axonal loss (plaque formation)." },
    { pmid := 43170479, year := 2026, kind := .review, polarity := .supports, note := "The characteristic pathological hallmark of MS is perivenular inflammatory lesions, leading to demyelinating plaques [49]." }
  ]

def st_axonalDamage_cognitiveImpairment : Statement where
  id := "st_axonalDamage_cognitiveImpairment"
  text := "axonal damage raises cognitive impairment"
  claim := .effect s_axonalDamage .pos (.phenotype p_cognitiveImpairment)
  evidence := [
    { pmid := 39895880, year := 2025, kind := .observational, polarity := .supports, note := "Beyond GM, cognitive impairment in MS may result from injury to normal-appearing WM (NAWM) from demyelination and axonal loss leading to disconnections between cortical and subcortical structures." },
    { pmid := 40283462, year := 2025, kind := .review, polarity := .supports, note := "This can explain why subcortical cognitive decline, largely driven by axonal damage, is strongly associated with increased NfL levels in MS [10,12]." },
    { pmid := 41002932, year := 2025, kind := .observational, polarity := .supports, note := "Cognitive impairment affects up to 70% of people with MS (PwMS) at the time of clinical onset and is thought to be caused by a progressive accumulation of functional disconnection and of neuro-axonal damage, with cognitive reserve capacity failing to counteract brain damage [1]." },
    { pmid := 41295433, year := 2025, kind := .observational, polarity := .supports, note := "Axonal damage underlies both physical disability and cognitive decline, reinforcing the need for neuroprotective and multidimensional strategies in MS management (Figure 2) [62]." },
    { pmid := 43170059, year := 2026, kind := .review, polarity := .supports, note := "Multiple sclerosis represents a prototypical autoimmune disorder with direct CNS involvement, in which cognitive impairment arises chiefly from immune-mediated demyelination and axonal injury rather than systemic factors." }
  ]

def st_axonalDamage_spasticity : Statement where
  id := "st_axonalDamage_spasticity"
  text := "axonal damage raises spasticity"
  claim := .effect s_axonalDamage .pos (.phenotype p_spasticity)
  evidence := [
    { pmid := 40565860, year := 2025, kind := .review, polarity := .supports, note := "Declines in ambulation are strongly correlated with the progression of spinal cord atrophy and axonal loss, which contribute to weakness, spasticity, and impaired coordination [2]." },
    { pmid := 40642198, year := 2025, kind := .review, polarity := .supports, note := "White matter atrophy, notably in structures like the corpus callosum and corticospinal tracts, reflects the underlying demyelination and axonal degeneration that lead to motor impairments, including spasticity and gait disturbances [31,32]." },
    { pmid := 41537160, year := 2026, kind := .review, polarity := .supports, note := "1 The hallmark clinical features, due to axonal degeneration of the longest descending motor pathways, are progressive lower limb spasticity, muscle weakness, and hyperreflexia, often accompanied by bladder dysfunction and gait abnormalities." },
    { pmid := 42278959, year := 2026, kind := .observational, polarity := .supports, note := "In MS, spasticity results from demyelination and axonal damage within central motor pathways, leading to loss of inhibitory supraspinal control over spinal reflex circuits [8]." },
    { pmid := 42781124, year := 2026, kind := .review, polarity := .supports, note := "Hereditary spastic paraplegia (HSP) includes genetically heterogeneous disorders that are caused by progressive distal axonal degeneration of the long corticospinal neurons, leading to spasticity and weakness in the lower limbs (Salinas et al. 2008)." }
  ]

def st_axonalDamage_muscleWeakness : Statement where
  id := "st_axonalDamage_muscleWeakness"
  text := "axonal damage raises muscle weakness"
  claim := .effect s_axonalDamage .pos (.phenotype p_muscleWeakness)
  evidence := [
    { pmid := 40565860, year := 2025, kind := .review, polarity := .supports, note := "Declines in ambulation are strongly correlated with the progression of spinal cord atrophy and axonal loss, which contribute to weakness, spasticity, and impaired coordination [2]." },
    { pmid := 41537160, year := 2026, kind := .review, polarity := .supports, note := "1 The hallmark clinical features, due to axonal degeneration of the longest descending motor pathways, are progressive lower limb spasticity, muscle weakness, and hyperreflexia, often accompanied by bladder dysfunction and gait abnormalities." },
    { pmid := 42781124, year := 2026, kind := .review, polarity := .supports, note := "Hereditary spastic paraplegia (HSP) includes genetically heterogeneous disorders that are caused by progressive distal axonal degeneration of the long corticospinal neurons, leading to spasticity and weakness in the lower limbs (Salinas et al. 2008)." }
  ]

end BioLean.Diseases.MultipleSclerosis
