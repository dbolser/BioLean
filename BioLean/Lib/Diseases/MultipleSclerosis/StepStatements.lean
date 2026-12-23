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
    { pmid := 28320194, year := 2017, kind := .review, polarity := .supports, note := "Pharmacotherapy with memantine or gabapentin might be an attractive treatment option since one possible etiology of acquired pendular nystagmus in these patients is the disruption of the neural integrator due to demyelination, as proposed for MS." },
    { pmid := 40401036, year := 2025, kind := .review, polarity := .supports, note := "Patients with multiple sclerosis (MS) frequently exhibit nystagmus due to demyelination of the medial longitudinal fasciculus (MLF), leading to internuclear ophthalmoplegia." },
    { pmid := 41008355, year := 2025, kind := .review, polarity := .supports, note := "Importantly, acute demyelinating lesions affecting the cerebellar peduncle may result in intense, persistent, positional vertigo and downbeat nystagmus [92] or purely torsional nystagmus [93]." }
  ]

def st_demyelination_vertigo : Statement where
  id := "st_demyelination_vertigo"
  text := "demyelination raises vertigo"
  claim := .effect s_demyelination .pos (.phenotype p_vertigo)
  evidence := [
    { pmid := 40474602, year := 2025, kind := .review, polarity := .supports, note := "Therefore, selection of deficits known to be caused by demyelination, such as heat‐ or fatigue‐related symptoms or paroxysmal deficits (eg, trigeminal neuralgia, glossopharyngeal neuralgia, and paroxysmal vertigo) may be better initial targets for myelin repair strategies than improvement in composite or global measures of MS disability." },
    { pmid := 41008355, year := 2025, kind := .review, polarity := .supports, note := "Importantly, acute demyelinating lesions affecting the cerebellar peduncle may result in intense, persistent, positional vertigo and downbeat nystagmus [92] or purely torsional nystagmus [93]." },
    { pmid := 41726263, year := 2026, kind := .observational, polarity := .supports, note := "In the case of AICA loops impinging on the vestibulocochlear nerve, this neurovascular compression is thought to trigger vestibular paroxysmia (VP), characterized by brief episodes of vertigo due to demyelination at the nerve’s entry zone.[34]" },
    { pmid := 42719211, year := 2026, kind := .review, polarity := .supports, note := "A subset of patients presents with vertigo, dizziness, imbalance, and a range of acute oculomotor deficits. The underlying cause may be either a newly formed demyelinating plaque within central vestibular structures—most commonly located in the brainstem or cerebellum—or a benign peripheral vestibular disorder unrelated to MS." }
  ]

def st_demyelination_dysphagia : Statement where
  id := "st_demyelination_dysphagia"
  text := "demyelination raises dysphagia"
  claim := .effect s_demyelination .pos (.phenotype p_dysphagia)
  evidence := [
    { pmid := 34226958, year := 2022, kind := .review, polarity := .supports, note := "The most common causes of CNS autoimmune dysphagia are demyelinating and inflammatory lesions in the brainstem, occurring in patients with multiple sclerosis and neuromyelitis optica spectrum disorders." },
    { pmid := 38817371, year := 2024, kind := .observational, polarity := .supports, note := "This demyelination can manifest as dementia, peripheral neuropathy, ataxia, and less frequently, bulbar symptoms such as dysphagia." },
    { pmid := 39734636, year := 2024, kind := .review, polarity := .supports, note := "Demyelinating lesions can alter swallowing when the dominant side of brain areas relevant to swallowing is affected, or when both sides of brainstem swallowing centers are affected (3)." },
    { pmid := 41002778, year := 2025, kind := .review, polarity := .supports, note := "Also, dysphagia is frequently observed in patients with multiple sclerosis (MS) and results from the presence of inflammatory demyelination and neurodegeneration affecting swallowing brain circuits [16]." },
    { pmid := 41283495, year := 2025, kind := .observational, polarity := .supports, note := "Due to the anatomical and functional proximity of the neural substrates responsible for voice and swallowing (Figure 1), damage to any of these structures, whether due to neurodegeneration, demyelination, or vascular insult, can disrupt the timing, strength, or coordination of motor output and result in dysphonia, dysarthria, and dysphagia, often simultaneously [2,7]." }
  ]

def st_demyelination_ataxia : Statement where
  id := "st_demyelination_ataxia"
  text := "demyelination raises ataxia"
  claim := .effect s_demyelination .pos (.phenotype p_ataxia)
  evidence := [
    { pmid := 40994054, year := 2026, kind := .review, polarity := .supports, note := "Clinically, severe vitamin B12 deficiency can lead to subacute combined degeneration of the spinal cord, characterized by symmetrical demyelination in the dorsal and lateral columns, resulting in sensory ataxia, weakness, and spasticity (26)." },
    { pmid := 41878592, year := 2026, kind := .observational, polarity := .supports, note := "However, demyelination allows current to ‘leak’ into neighboring axons, depolarizing them and triggering involuntary, brief, and stereotyped motor discharges. This mechanism explains the sudden onset, short duration, and high frequency of paroxysmal dystonia, tonic spasms, and dysarthria–ataxia in MS." },
    { pmid := 42396406, year := 2026, kind := .observational, polarity := .supports, note := "Pathologically, it is characterized by the demyelination of the dorsal and lateral columns of the spinal cord, resulting in a classic clinical triad of sensory ataxia, deep sensation deficit, and pyramidal weakness (3, 4)." },
    { pmid := 42571582, year := 2026, kind := .observational, polarity := .supports, note := "Tabes dorsalis, a late neurosyphilis manifestation, causes sensory ataxia, neuropathic pain, and sphincter dysfunction from demyelination of the posterior columns of the spinal cord and dorsal roots [1]." },
    { pmid := 43014403, year := 2026, kind := .observational, polarity := .supports, note := "Introduction Subacute combined degeneration (SCD) is an uncommon neurologic complication of vitamin B12 deficiency characterized by demyelination of the dorsal and lateral columns of the spinal cord, resulting in weakness, paresthesias, sensory deficits, and gait ataxia." }
  ]

def st_demyelination_intentionTremor : Statement where
  id := "st_demyelination_intentionTremor"
  text := "demyelination raises intention tremor"
  claim := .effect s_demyelination .pos (.phenotype p_intentionTremor)
  evidence := [
    { pmid := 35095448, year := 2021, kind := .observational, polarity := .supports, note := "MS tremor is complex, in that it contains a postural and kinetic tremor as in essential tremor (ET) and an additional ataxic intentional tremor component of cerebellar dysfunction in many cases (Koch et al., 2007), which is likely due to the involvement of the cerebellum and cerebellar outflow pathways by MS plaques (Alusi et al., 2001)." }
  ]

def st_demyelination_spasticity : Statement where
  id := "st_demyelination_spasticity"
  text := "demyelination raises spasticity"
  claim := .effect s_demyelination .pos (.phenotype p_spasticity)
  evidence := [
    { pmid := 40994054, year := 2026, kind := .review, polarity := .supports, note := "Clinically, severe vitamin B12 deficiency can lead to subacute combined degeneration of the spinal cord, characterized by symmetrical demyelination in the dorsal and lateral columns, resulting in sensory ataxia, weakness, and spasticity (26)." },
    { pmid := 41710925, year := 2026, kind := .observational, polarity := .supports, note := "Spasticity is clinically defined as a velocity-dependent increase in muscle tone with exaggerated tendon jerks, resulting from hyperexcitability of the reflex itself.5 Accordingly, electrophysiological studies show an increased amplitude of the H-reflex.6 Spasticity is believed to result from an imbalance between excitatory and inhibitory spinal and supraspinal neuronal circuits following demyelination and axonal degeneration within descending tracts,7 leading to stiffness, abnormal posturing, poor postural control, contractures, pain and progressive loss of ambulation in the lower limbs.8 9 Pharmacological symptomatic therapies, including baclofen, dantrolene, diazepam, tizanidine, intrathecal baclofen, botulinum toxin and cannabinoids,8 10 primarily aim at a reduction in muscle tone." },
    { pmid := 41827349, year := 2026, kind := .review, polarity := .supports, note := "In multiple sclerosis, demyelination, neuroinflammation, and diffuse network dysfunction contribute to spasticity through both central and peripheral mechanisms [24,30]." },
    { pmid := 42278959, year := 2026, kind := .observational, polarity := .supports, note := "In MS, spasticity results from demyelination and axonal damage within central motor pathways, leading to loss of inhibitory supraspinal control over spinal reflex circuits [8]." },
    { pmid := 43087799, year := 2026, kind := .review, polarity := .supports, note := "Spasticity is one of the most debilitating manifestations of MS, resulting from disinhibition of stretch reflexes following demyelinating lesions of the corticospinal tracts [1]." }
  ]

def st_demyelination_sensoryDisturbances : Statement where
  id := "st_demyelination_sensoryDisturbances"
  text := "demyelination raises hypoesthesia"
  claim := .effect s_demyelination .pos (.phenotype p_sensoryDisturbances)
  evidence := [
    { pmid := 41918765, year := 2026, kind := .observational, polarity := .supports, note := "Chronic inflammatory demyelinating polyradiculoneuropathy (CIDP) is an immune-mediated, treatable neuropathy characterised by progressive peripheral nerve demyelination, resulting in motor weakness, sensory loss, and areflexia." },
    { pmid := 42928892, year := 2026, kind := .observational, polarity := .supports, note := "The main unusual feature of this case is the presence of multifocal CNS demyelination on magnetic resonance imaging, including periventricular and juxta cortical lesions with Dawson finger–like configuration and enhancing spinal cord plaques, which likely explain the patient’s hypoesthesia below the C4 dermatome." },
    { pmid := 43014403, year := 2026, kind := .observational, polarity := .supports, note := "Subacute combined degeneration (SCD) of the spinal cord often presents with progressively worsening neurologic deficits, including impaired vibratory sense and proprioception, ataxia, sensory loss, weakness, and spastic quadriparesis. These manifestations are likely secondary to demyelinating effects on the lateral corticospinal tracts and dorsal column of the spinal cord." }
  ]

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
    { pmid := 10202981, year := 1999, kind := .observational, polarity := .supports, note := "Patients with multiple sclerosis (MS) often show positive symptoms of painful tonic seizure and dysesthesia as well as negative symptoms of paralysis and hypesthesia. Positive manifestation is paroxysmal and/or persistent. These are considered to be mediated by ectopic impulses generated at the site of demyelination, whereas negative symptoms are caused by conduction block." },
    { pmid := 40611406, year := 2026, kind := .review, polarity := .supports, note := "This demyelination leads to various pain types, including trigeminal neuralgia, Lhermitte’s phenomenon, and dysaesthetic extremity pain, characterized by burning or tingling sensations." }
  ]

def st_demyelination_lhermitteSign : Statement where
  id := "st_demyelination_lhermitteSign"
  text := "demyelination raises lhermitte's sign"
  claim := .effect s_demyelination .pos (.phenotype p_lhermitteSign)
  evidence := [
    { pmid := 19820879, year := 2009, kind := .observational, polarity := .supports, note := "The pathophysiology of Lhermitte’s sign was classically described as related to the stretching of the hyperexcitable demyelinated dorsal column of the spinal cord, particularly at the cervical level, thereby triggering an electric shock-like sensation.4,8" },
    { pmid := 26019410, year := 2015, kind := .review, polarity := .supports, note := "Lhermitte's sign is caused by miscommunication between the nerves that have become demyelinated." },
    { pmid := 31423372, year := 2019, kind := .observational, polarity := .supports, note := "Demyelination and hyperexcitability are the main causes of Lhermitte's sign [12], along with vertigo, bladder problems, limb ataxia, acute transverse myelopathy, and pain." },
    { pmid := 32670652, year := 2020, kind := .observational, polarity := .supports, note := "Lhermitte's sign is a rare condition which has been described to result from stretching the hyperexcitable dorsal column of the cervical spinal cord after demyelination [15]." },
    { pmid := 38488482, year := 2024, kind := .observational, polarity := .supports, note := "Spinal cord irradiation can result in acute transient myelopathy due to demyelination manifesting as Lhermitte syndrome." },
    { pmid := 38962595, year := 2024, kind := .review, polarity := .supports, note := "Lhermitte’s phenomenon is attributed to high-frequency discharges originating from demyelination of the dorsal column primary afferents, typically triggered by neck flexion [9,18]." },
    { pmid := 40035695, year := 2025, kind := .review, polarity := .supports, note := "The Lhermitte’s sign occurs when the demyelinated dorsal column of the spinal cord (primarily at the cervical level) is stretched [65]." }
  ]

def st_demyelination_bladderAndBowelDysfunction : Statement where
  id := "st_demyelination_bladderAndBowelDysfunction"
  text := "demyelination raises neurogenic bladder"
  claim := .effect s_demyelination .pos (.phenotype p_bladderAndBowelDysfunction)
  evidence := [
    { pmid := 36834694, year := 2023, kind := .review, polarity := .supports, note := "The consequences of MS for LUT function are thought to be attributed to spinal cord demyelination, which likely provokes imbalances between the inhibitory and excitatory neurotransmission between the spinal and supraspinal centers controlling the micturition reflex [89]." },
    { pmid := 37877856, year := 2023, kind := .review, polarity := .supports, note := "Considering their troublesome nature, these symptoms can severely affect patients’ quality of life (QoL).3 The bladder dysfunction can be attributed to several pathophysiological pathways, including impulse blockage in demyelinated axons, conduction failure due to neuronal degeneration, and possible functional impairment of cytokines.4" },
    { pmid := 40787189, year := 2025, kind := .observational, polarity := .supports, note := "Multiple sclerosis (MS) commonly causes neurogenic bladder dysfunction, affecting up to 75% of patients, due to demyelinating lesions that disrupt coordination between the bladder muscle (detrusor) and urethral sphincter [6]." },
    { pmid := 42447807, year := 2026, kind := .mechanistic, polarity := .supports, note := "Typical clinical manifestations include sensory loss, impaired coordination, bladder dysfunction, and other neurological symptoms, all of which arising from demyelinating lesions." },
    { pmid := 42563020, year := 2026, kind := .review, polarity := .supports, note := "Neurogenic bladder in MS arises from demyelinating lesions that disrupt the neural pathways responsible for coordinated storage and voiding functions of the bladder [3]." }
  ]

def st_demyelination_maleSexualDysfunction : Statement where
  id := "st_demyelination_maleSexualDysfunction"
  text := "demyelination raises male sexual dysfunction"
  claim := .effect s_demyelination .pos (.phenotype p_maleSexualDysfunction)
  evidence := [
    { pmid := 41008302, year := 2025, kind := .review, polarity := .supports, note := "Demyelinating lesions in the thalamus, hypothalamus, and spinal cord impair genital reflexes and both sympathetic and parasympathetic signaling, leading to erectile and orgasmic dysfunction [157,158]." },
    { pmid := 41450737, year := 2025, kind := .review, polarity := .supports, note := "In a rat MS model, severe MS markedly reduced erectile function (lower ICPmax/MAP and nNOS expression) and produced ultrastructural cavernous nerve pathology—degeneration/demyelination of Schwann cells with preserved smooth muscle/endothelium—implicating neuropathic changes as a key mechanism of MS-related ED (Jiang et al., 2009)." },
    { pmid := 41901603, year := 2026, kind := .observational, polarity := .supports, note := "In MS, demyelinating and neurodegenerative processes can disrupt both ascending sensory input and descending autonomic regulation, contributing not only to impaired genital sensation and erectile or lubrication responses but also to altered interoceptive awareness and fatigue-related activity limitation." }
  ]

def st_demyelination_fatigue : Statement where
  id := "st_demyelination_fatigue"
  text := "demyelination raises fatigue"
  claim := .effect s_demyelination .pos (.phenotype p_fatigue)
  evidence := [
    { pmid := 17409388, year := 2008, kind := .review, polarity := .supports, note := "Primary fatigue may be the result of inflammation, demyelination, or axonal loss." },
    { pmid := 41899108, year := 2026, kind := .observational, polarity := .supports, note := "First, subclinical central nervous system demyelination and network dysfunction may lead to fatigue, cognitive inefficiency, and mood symptoms, even without focal neurological deficits [36,37]." },
    { pmid := 42806770, year := 2026, kind := .observational, polarity := .supports, note := "Demyelination of long‐distance fibers and axonal degeneration in the thalamo‐striato‐cortical network are likely major contributors to impaired neuronal conduction in PwMS, leading to decreased CPS and increased cognitive load and fatigue in daily life." },
    { pmid := 42830637, year := 2026, kind := .review, polarity := .supports, note := "Demyelination causes a range of sensory and motor impairments, including mental disorders, cognitive deficits, fatigue, stiffness, intestinal and urinary system problems, and increased weakness [3]." }
  ]

def st_demyelination_depression : Statement where
  id := "st_demyelination_depression"
  text := "demyelination raises depression"
  claim := .effect s_demyelination .pos (.phenotype p_depression)
  evidence := [
    { pmid := 38551913, year := 2024, kind := .review, polarity := .supports, note := "This may suggest that structural damage of WM and GM (e.g., neuroaxonal loss and/or demyelination) within these regions is responsible for depression and fatigue in pwRRMS, albeit not consistent findings across the literature." },
    { pmid := 40332029, year := 2025, kind := .mechanistic, polarity := .supports, note := "Stress-induced demyelination resulting from oligodendrocyte (OLG) dysfunction is one of the key pathological mechanisms of depression, yet its dynamic regulatory network remains unclear." },
    { pmid := 40418350, year := 2025, kind := .observational, polarity := .supports, note := "Our findings imply that depression in MS is not fully attributable to the same pathogenetic mechanisms as primary depressive disorder but is likely secondary to structural changes triggered by demyelination." },
    { pmid := 40518508, year := 2025, kind := .review, polarity := .supports, note := "This increased incidence may be explained by demyelination, which is known to contribute to depressive-like symptoms." },
    { pmid := 41605285, year := 2026, kind := .mechanistic, polarity := .supports, note := "Additionally, animal models have shown that demyelination and dysfunction of oligodendrocytes contribute to depression-like behaviors[12], [13]." },
    { pmid := 42010199, year := 2026, kind := .mechanistic, polarity := .supports, note := "Furthermore, experimental models of cuprizone-induced demyelination produce depression-like behavior and memory impairment [20]." }
  ]

def st_demyelination_memoryImpairment : Statement where
  id := "st_demyelination_memoryImpairment"
  text := "demyelination raises memory impairment"
  claim := .effect s_demyelination .pos (.phenotype p_memoryImpairment)
  evidence := [
    { pmid := 38881971, year := 2024, kind := .observational, polarity := .supports, note := "This cortical demyelination causes profound neural activity alteration, which explains motor deficiency, the associated cognitive decline, and memory dysfunction presented by many patients." },
    { pmid := 39028036, year := 2024, kind := .other, polarity := .supports, note := "Importantly, our results indicate that myelin alterations alone can account for significant working memory impairment, pointing to demyelination as a key factor in age-related working memory decline." },
    { pmid := 40994054, year := 2026, kind := .review, polarity := .supports, note := "Demyelination results in a wide range of neurological symptoms, including progressive gait disturbances, muscle weakness, impaired coordination, cognitive dysfunction, memory impairment, and mood disorders." },
    { pmid := 42066758, year := 2026, kind := .mechanistic, polarity := .supports, note := "These findings show that chronic demyelination causes remyelination failure, NPC quiescence, neurodegeneration, and memory impairments that are correlated with persistent downregulation of NRG-1." },
    { pmid := 42507732, year := 2026, kind := .mechanistic, polarity := .supports, note := "Furthermore, in both models, cuprizone-treated mice showed a reduction in spontaneous alternation compared with control mice, indicative of impaired working memory due to demyelination (Fig 3 G-H)." }
  ]

def st_demyelination_pain : Statement where
  id := "st_demyelination_pain"
  text := "demyelination raises pain"
  claim := .effect s_demyelination .pos (.phenotype p_pain)
  evidence := [
    { pmid := 30782116, year := 2019, kind := .review, polarity := .supports, note := "There is broad consensus that the primary mechanism of paroxysmal pain in TN is the focal demyelination of primary afferents at the entry of the trigeminal root into the pons." },
    { pmid := 38596449, year := 2024, kind := .observational, polarity := .supports, note := "Demyelination disrupts normal nerve signals and causes pain." },
    { pmid := 41257576, year := 2025, kind := .mechanistic, polarity := .supports, note := "Trigeminal root demyelination is sufficient to induce trigeminal neuralgia-like facial pain in adult rodents." },
    { pmid := 41390430, year := 2025, kind := .mechanistic, polarity := .supports, note := "Demyelination triggered persistent pain behavior and local inflammation." },
    { pmid := 41909380, year := 2026, kind := .observational, polarity := .supports, note := "Multiple sclerosis is particularly relevant in BTN, as demyelinating plaques involving the trigeminal root can directly cause facial pain, and bilateral involvement is more frequently observed in this context [5,8]." },
    { pmid := 43163105, year := 2026, kind := .observational, polarity := .supports, note := "Demyelination can lead to failed conduction between nerve fibers, resulting in a short circuit that causes nerve impulses to be transmitted in a concentrated manner, thereby eliciting pain (1, 2)." }
  ]

def st_demyelination_muscleWeakness : Statement where
  id := "st_demyelination_muscleWeakness"
  text := "demyelination raises muscle weakness"
  claim := .effect s_demyelination .pos (.phenotype p_muscleWeakness)
  evidence := [
    { pmid := 41322346, year := 2025, kind := .review, polarity := .supports, note := "Autoimmune conditions such as MS and neuromyelitis optica spectrum disorders (NMOSDs) frequently present with supratentorial demyelination, leading to clinical manifestations that may include focal weakness and sensory abnormalities.17 Supratentorial white matter demyelination can also be rarely observed in certain monogenic conditions." },
    { pmid := 41629798, year := 2026, kind := .observational, polarity := .supports, note := "GBS has several clinical variants, the most usual is Acute Inflammatory Demyelinating Polyneuropathy (AIDP), seen mainly in Western countries, causing symmetrical weakness due to nerve demyelination [4]." },
    { pmid := 42057292, year := 2026, kind := .review, polarity := .supports, note := "Recent findings CIDP is a chronic autoimmune disorder caused by demyelination and axonal degeneration, leading to progressive weakness and impaired sensory function." },
    { pmid := 42830637, year := 2026, kind := .review, polarity := .supports, note := "Demyelination causes a range of sensory and motor impairments, including mental disorders, cognitive deficits, fatigue, stiffness, intestinal and urinary system problems, and increased weakness [3]." },
    { pmid := 42953449, year := 2026, kind := .review, polarity := .supports, note := "Multiple sclerosis (MS) can impair respiratory function due to demyelinating lesions that disrupt neural input to respiratory muscles. This dysfunction may result in muscular weakness, ineffective coughing, and respiratory failure." },
    { pmid := 43014403, year := 2026, kind := .observational, polarity := .supports, note := "Introduction Subacute combined degeneration (SCD) is an uncommon neurologic complication of vitamin B12 deficiency characterized by demyelination of the dorsal and lateral columns of the spinal cord, resulting in weakness, paresthesias, sensory deficits, and gait ataxia." },
    { pmid := 43156596, year := 2026, kind := .observational, polarity := .supports, note := "Respiratory dysfunction in MS is caused by demyelinating lesions in the central nervous system that disrupt neural signals to the respiratory muscles (5). This can lead to muscle weakness, impaired coughing, breathing control issues, and respiratory failure (6)." }
  ]

def st_demyelination_gaitAndBalanceIssues : Statement where
  id := "st_demyelination_gaitAndBalanceIssues"
  text := "demyelination raises gait disturbance"
  claim := .effect s_demyelination .pos (.phenotype p_gaitAndBalanceIssues)
  evidence := [
    { pmid := 40994054, year := 2026, kind := .review, polarity := .supports, note := "Demyelination results in a wide range of neurological symptoms, including progressive gait disturbances, muscle weakness, impaired coordination, cognitive dysfunction, memory impairment, and mood disorders." },
    { pmid := 43014403, year := 2026, kind := .observational, polarity := .supports, note := "Introduction Subacute combined degeneration (SCD) is an uncommon neurologic complication of vitamin B12 deficiency characterized by demyelination of the dorsal and lateral columns of the spinal cord, resulting in weakness, paresthesias, sensory deficits, and gait ataxia." }
  ]

def st_demyelination_cognitiveImpairment : Statement where
  id := "st_demyelination_cognitiveImpairment"
  text := "demyelination raises cognitive impairment"
  claim := .effect s_demyelination .pos (.phenotype p_cognitiveImpairment)
  evidence := [
    { pmid := 40681346, year := 2026, kind := .review, polarity := .supports, note := "These infiltrating cells target neural cells in the CNS, leading to demyelination and consequent impairment of cognitive function." },
    { pmid := 42337055, year := 2026, kind := .mechanistic, polarity := .supports, note := "Demyelination following subarachnoid hemorrhage (SAH) is an important cause of cognitive impairment in patients." },
    { pmid := 42922187, year := 2026, kind := .observational, polarity := .supports, note := "At a mechanistic level, MS‐related cognitive impairment is increasingly viewed as a consequence of widespread network disruption driven by inflammatory demyelination, synaptic dysfunction, and neuroaxonal loss (Rahn et al. 2019; Pokryszko‐Dragan et al. 2018; Tóth et al. 2019)." },
    { pmid := 42942096, year := 2026, kind := .mechanistic, polarity := .supports, note := "Many researchers have reported that toxic demyelination leads to impaired hippocampal function and subsequent cognitive impairment [26,28,29]." },
    { pmid := 43036088, year := 2026, kind := .review, polarity := .supports, note := "Multiple sclerosis is a chronic inflammatory autoimmune disease resulting in progressive demyelination of the central nervous system, leading to symptoms such as motor discoordination, cognitive deficits, and ocular dysfunction." },
    { pmid := 43170059, year := 2026, kind := .review, polarity := .supports, note := "Multiple sclerosis represents a prototypical autoimmune disorder with direct CNS involvement, in which cognitive impairment arises chiefly from immune-mediated demyelination and axonal injury rather than systemic factors." }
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
    { pmid := 42346074, year := 2026, kind := .review, polarity := .supports, note := "In multiple sclerosis plaques, the Sema4A expression co-localized with CD11b and CD4 [47], and elevated serum Sema4A aligns with stronger Th17 skewing and higher IL-17A, while Sema4A deficient animals showed milder EAE; restoring wild-type Th17 cells reinstates disease, underlining Sema4A’s critical role in driving pathogenic Th17 responses [48,49,50]." },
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
    { pmid := 42651139, year := 2026, kind := .review, polarity := .supports, note := "Increasing evidence indicates that chronic, compartmentalized inflammation, often conceptualized as “smouldering MS”, contributes to tissue injury, brain atrophy, disability accumulation, and possibly cognitive decline [3,4]." }
  ]

def st_oligodendrocytePrecursorAndMicroglialAutophagicMitophagicDysregulation_demyelination : Statement where
  id := "st_oligodendrocytePrecursorAndMicroglialAutophagicMitophagicDysregulation_demyelination"
  text := "oligodendrocyte precursor and microglial autophagic-mitophagic dysregulation raises demyelination"
  claim := .effect s_oligodendrocytePrecursorAndMicroglialAutophagicMitophagicDysregulation .pos (.phenotype s_demyelination)
  evidence := [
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

def st_ebna1GlialCAMMolecularMimicry_demyelination : Statement where
  id := "st_ebna1GlialCAMMolecularMimicry_demyelination"
  text := "ebna1-glialcam molecular mimicry raises demyelination"
  claim := .effect s_ebna1GlialCAMMolecularMimicry .pos (.phenotype s_demyelination)
  evidence := [
    { pmid := 36366470, year := 2022, kind := .review, polarity := .supports, note := "Another study found that EBV could contribute to the pathogenesis of MS through antigen mimicry between the viral protein EBV transcription factor EBV nuclear antigen 1 (EBNA1) and the host central nervous system protein glial cell adhesion molecule (GlialCAM) to induce autoimmune demyelination [87]." },
    { pmid := 36430309, year := 2022, kind := .observational, polarity := .supports, note := "On the other hand, high-affinity molecular mimicry between the EBNA1 and the central nervous system protein glial cell adhesion molecule (GlialCAM) was found to contribute to demyelination and the development of MS [13]." },
    { pmid := 41772963, year := 2026, kind := .review, polarity := .supports, note := "EBNA1 epitopes that mimic GlialCAM exacerbate EAE, functionally linking a viral mimic to CNS demyelination [14] ." },
    { pmid := 42183201, year := 2026, kind := .review, polarity := .supports, note := "In MS, clonally expanded B cells in the cerebrospinal fluid (CSF) produce oligoclonal immunoglobulins that specifically recognize EBNA1 and cross-react with the glial cell adhesion molecule (GlialCAM), thereby mediating immune-driven demyelination (24)." },
    { pmid := 42553698, year := 2026, kind := .observational, polarity := .supports, note := "The mechanism by which EBV infection causes MS is thought to involve molecular mimicry for EBV transcription factor EBNA 1 and the GlialCAM CNS protein and thus autoimmunity resulting in demyelination,1 as well as the involvement of CNS proteins alpha-B crystallin (CRYAB), anoctamin-2 (ANO2), and glial cellular adhesion molecule (GlialCAM).33 The delay between EBV infection and diagnosis of MS is consistent with research showing that EBV seroreactivity was present 10 years before the first sign of neuroaxonal injury prior to clinical MS onset.8 This damage was associated with anoctamin 2 (a protein that may cross-react) antibodies produced around the time of EBV infection.8 Other studies have also demonstrated an average duration of 10–20 years between primary EBV infection and clinical MS onset.34,35" },
    { pmid := 42830637, year := 2026, kind := .review, polarity := .supports, note := "Furthermore, molecular mimicry between EBNA‐1 and host proteins (GlialCAM, MBP, CRYAB, ANO2) drives antibody‐mediated demyelination, while direct infection of neurons, glia, and endothelial cells contributes to localised neurodegeneration." }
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
    { pmid := 41295433, year := 2025, kind := .observational, polarity := .supports, note := "Importantly, all these features—physical disability, cognitive dysfunction, fatigue, sleep disturbance, depression, and impaired quality of life—are ultimately linked to the underlying neuropathological hallmark of multiple sclerosis: axonal injury [37]. Axonal damage, resulting from inflammatory demyelination and neurodegenerative processes, represents the key driver of clinical symptoms and long-term neurological disability in MS." },
    { pmid := 43170059, year := 2026, kind := .review, polarity := .supports, note := "Multiple sclerosis represents a prototypical autoimmune disorder with direct CNS involvement, in which cognitive impairment arises chiefly from immune-mediated demyelination and axonal injury rather than systemic factors." }
  ]

def st_axonalDamage_spasticity : Statement where
  id := "st_axonalDamage_spasticity"
  text := "axonal damage raises spasticity"
  claim := .effect s_axonalDamage .pos (.phenotype p_spasticity)
  evidence := [
    { pmid := 40565860, year := 2025, kind := .review, polarity := .supports, note := "Declines in ambulation are strongly correlated with the progression of spinal cord atrophy and axonal loss, which contribute to weakness, spasticity, and impaired coordination [2]." },
    { pmid := 40642198, year := 2025, kind := .review, polarity := .supports, note := "White matter atrophy, notably in structures like the corpus callosum and corticospinal tracts, reflects the underlying demyelination and axonal degeneration that lead to motor impairments, including spasticity and gait disturbances [31,32]." },
    { pmid := 42278959, year := 2026, kind := .observational, polarity := .supports, note := "In MS, spasticity results from demyelination and axonal damage within central motor pathways, leading to loss of inhibitory supraspinal control over spinal reflex circuits [8]." }
  ]

def st_axonalDamage_muscleWeakness : Statement where
  id := "st_axonalDamage_muscleWeakness"
  text := "axonal damage raises muscle weakness"
  claim := .effect s_axonalDamage .pos (.phenotype p_muscleWeakness)
  evidence := [
    { pmid := 40565860, year := 2025, kind := .review, polarity := .supports, note := "Declines in ambulation are strongly correlated with the progression of spinal cord atrophy and axonal loss, which contribute to weakness, spasticity, and impaired coordination [2]." },
    { pmid := 41537160, year := 2026, kind := .review, polarity := .supports, note := "1 The hallmark clinical features, due to axonal degeneration of the longest descending motor pathways, are progressive lower limb spasticity, muscle weakness, and hyperreflexia, often accompanied by bladder dysfunction and gait abnormalities." }
  ]

def st_internuclearOphthalmoplegia_diplopia : Statement where
  id := "st_internuclearOphthalmoplegia_diplopia"
  text := "internuclear ophthalmoplegia raises diplopia"
  claim := .effect p_internuclearOphthalmoplegia .pos (.phenotype p_diplopia)
  evidence := [
    { pmid := 19673449, year := 2009, kind := .observational, polarity := .supports, note := "INO is a common cause for diplopia in clinical practice." },
    { pmid := 26588496, year := 2016, kind := .observational, polarity := .supports, note := "On long-term follow-up, his only identifiable deficit was diplopia due to an internuclear ophthalmoplegia." },
    { pmid := 28347678, year := 2017, kind := .observational, polarity := .supports, note := "She experienced diplopia on right horizontal gaze due to a left internuclear ophthalmoplegia (INO) with an associated left conjugate horizontal gaze palsy, collectively described as a left one-and-a-half syndrome." },
    { pmid := 34069538, year := 2021, kind := .review, polarity := .supports, note := "Symptoms can include painless diplopia due to internuclear ophthalmoplegia (or sixth nerve palsy), cerebellar syndrome, facial numbness, partial transverse myelitis (i.e., Lhermitte sign), urge incontinence, and most notably unilateral optic neuritis [1,9]." },
    { pmid := 36017545, year := 2022, kind := .observational, polarity := .supports, note := "Demyelination in the brainstem can result in internuclear ophthalmoplegia causing binocular horizontal diplopia." },
    { pmid := 36420121, year := 2022, kind := .observational, polarity := .supports, note := "Patients with INO typically present with exophoria (X) or exotropia (XT), which increases when attempting to look in the direction of action of the affected medial rectus and results in symptoms of horizontal diplopia and oscillopsia (Nathan & Donahue, 2012)." },
    { pmid := 37859931, year := 2023, kind := .review, polarity := .supports, note := "Clinical syndromes typical for multiple sclerosis are unilateral optic neuritis, diplopia (due to internuclear ophthalmoplegia), facial sensory loss or trigeminal neuralgia, cerebellar syndromes (ataxia and nystagmus), sensory impairment, or motor weakness." },
    { pmid := 38711693, year := 2024, kind := .review, polarity := .supports, note := "Some of the most common presentations of MS include optic neuritis, resulting in gradual unilateral vision loss; transverse myelitis, resulting in progressive pain, weakness, and sensory changes below the level of the lesion; internuclear ophthalmoplegia, resulting in diplopia; and gradual onset sensory loss or motor weakness on one side of the face [1]." }
  ]

end BioLean.Diseases.MultipleSclerosis
