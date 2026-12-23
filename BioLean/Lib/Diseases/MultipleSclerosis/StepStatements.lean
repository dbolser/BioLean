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

-- st_ebna1GlialCAMMolecularMimicry_inflammatoryLesions: no sound quote, no statement.

-- st_th1Th17MediatedNeuroinflammation_inflammatoryLesions: no sound quote, no statement.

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

-- st_th1Th17MediatedNeuroinflammation_oligodendrocytePrecursorAndMicroglialAutophagicMitophagicDysregulation: no sound quote, no statement.

-- st_sema4aDrivenTh1Th17Skewing_th1Th17MediatedNeuroinflammation: no sound quote, no statement.

-- st_semaphorinImpairedOligodendrocytePrecursorRecruitment_demyelination: no sound quote, no statement.

-- st_compartmentalizedCNSInflammation_axonalDamage: no sound quote, no statement.

-- st_compartmentalizedCNSInflammation_microglialNLRP3InflammasomeActivation: no sound quote, no statement.

-- st_compartmentalizedCNSInflammation_chronicInflammationInducedOligodendroglialAndGlialSenescence: no sound quote, no statement.

def st_compartmentalizedCNSInflammation_cognitiveImpairment : Statement where
  id := "st_compartmentalizedCNSInflammation_cognitiveImpairment"
  text := "compartmentalized cns inflammation raises cognitive impairment"
  claim := .effect s_compartmentalizedCNSInflammation .pos (.phenotype p_cognitiveImpairment)
  evidence := [
    { pmid := 42651139, year := 2026, kind := .review, polarity := .supports, note := "Increasing evidence indicates that chronic, compartmentalized inflammation, often conceptualized as “smouldering MS”, contributes to tissue injury, brain atrophy, disability accumulation, and possibly cognitive decline [3,4]." }
  ]

def st_oligodendrocytePrecursorAndMicroglialAutophagicMitophagicDysregulation_demyelination : Statement where
  id := "st_oligodendrocytePrecursorAndMicroglialAutophagicMitophagicDysregulation_demyelination"
  text := "oligodendrocyte precursor and microglial autophagic-mitophagic dysregulation raises demyelination"
  claim := .effect s_oligodendrocytePrecursorAndMicroglialAutophagicMitophagicDysregulation .pos (.phenotype s_demyelination)
  evidence := [
    { pmid := 41995755, year := 2026, kind := .review, polarity := .supports, note := "Impaired mitophagy not only perpetuates inflammatory signaling via mtDAMP release (detailed in Sect. 'cGAS–STING Pathway: Linking Mitochondrial Damage to Chronic Neuroinflammation') but also exerts primary metabolic effects that directly contribute to demyelination." }
  ]

-- st_chronicInflammationInducedOligodendroglialAndGlialSenescence_demyelination: no sound quote, no statement.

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

end BioLean.Diseases.MultipleSclerosis
