import BioLean
import BioLean.Lib.Diseases.SmithMagenisSyndrome.SymptomEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/smith_magenis_syndrome/symptoms/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.SmithMagenisSyndrome

-- st_contiguousGeneDeletionAt17p112_hypertelorism: no sound quote, no statement.

-- st_contiguousGeneDeletionAt17p112_chronicOtitisMedia: no sound quote, no statement.

-- st_contiguousGeneDeletionAt17p112_recurrentOtitisMedia: no sound quote, no statement.

-- st_contiguousGeneDeletionAt17p112_conductiveHearingImpairment: no sound quote, no statement.

-- st_contiguousGeneDeletionAt17p112_microcornea: no sound quote, no statement.

-- st_contiguousGeneDeletionAt17p112_strabismus: no sound quote, no statement.

-- st_contiguousGeneDeletionAt17p112_deeplySetEye: no sound quote, no statement.

-- st_contiguousGeneDeletionAt17p112_myopia: no sound quote, no statement.

-- st_rai1Haploinsufficiency_selfMutilation: no sound quote, no statement.

-- st_rai1Haploinsufficiency_hypotonia: no sound quote, no statement.

-- st_rai1Haploinsufficiency_motorDelay: no sound quote, no statement.

-- st_hypothalamicSatietyDysregulationAndHyperphagia_truncalObesity: no sound quote, no statement.

-- st_rai1Haploinsufficiency_generalizedNonMotorAbsenceSeizure: no sound quote, no statement.

-- st_rai1Haploinsufficiency_hypertriglyceridemia: no sound quote, no statement.

-- st_rai1Haploinsufficiency_abnormalSpeechPattern: no sound quote, no statement.

def st_contiguousGeneDeletionAt17p112_shortStature : Statement where
  id := "st_contiguousGeneDeletionAt17p112_shortStature"
  text := "contiguous-gene deletion at 17p11.2 raises short stature"
  claim := .effect s_contiguousGeneDeletionAt17p112 .pos (.phenotype p_shortStature)
  evidence := [
    { pmid := 29138588, year := 2017, kind := .review, polarity := .supports, note := "They usually have less cognitive impairment and lower incidence of hypotonia, short stature, hearing loss, and cardiac and renal defects than those with 17p11.2 deletions suggesting a minor role for RAI1 in these clinical features and, most likely, reflecting the haploinsufficiency of other genes as for typical contiguous gene deletion syndromes.14,15" }
  ]

def st_hypothalamicSatietyDysregulationAndHyperphagia_increasedBodyWeight : Statement where
  id := "st_hypothalamicSatietyDysregulationAndHyperphagia_increasedBodyWeight"
  text := "hypothalamic satiety dysregulation and hyperphagia raises increased body weight"
  claim := .effect s_hypothalamicSatietyDysregulationAndHyperphagia .pos (.phenotype p_increasedBodyWeight)
  evidence := [
    { pmid := 36410433, year := 2023, kind := .mechanistic, polarity := .supports, note := "We previously show that postnatal Rai1 deletion from PVH was sufficient to induce SMS-like obesity (13), suggesting that Rai1 expression in the postnatal brain mediates food intake. Here we show that PVH-specific Rai1 activation delays the onset of obesity and partially rescues excessive weight gain and food intake." }
  ]

def st_invertedCircadianMelatoninRhythm_sleepWakeCycleDisturbance : Statement where
  id := "st_invertedCircadianMelatoninRhythm_sleepWakeCycleDisturbance"
  text := "inverted circadian melatonin rhythm raises sleep-wake cycle disturbance"
  claim := .effect s_invertedCircadianMelatoninRhythm .pos (.phenotype p_sleepWakeCycleDisturbance)
  evidence := [
    { pmid := 41749535, year := 2026, kind := .review, polarity := .supports, note := "This altered melatonin rhythm explains the typical sleep–wake problems in patients with Smith–Magenis syndrome: early sleep onset, early morning awakening, daytime sleepiness, and nighttime awakening essentially reflect the core sleep–wake disturbances." }
  ]

-- st_rai1Haploinsufficiency_attentionDeficitHyperactivityDisorder: no sound quote, no statement.

def st_contiguousGeneDeletionAt17p112_peripheralNeuropathy : Statement where
  id := "st_contiguousGeneDeletionAt17p112_peripheralNeuropathy"
  text := "contiguous-gene deletion at 17p11.2 raises peripheral neuropathy"
  claim := .effect s_contiguousGeneDeletionAt17p112 .pos (.phenotype p_peripheralNeuropathy)
  evidence := [
    { pmid := 26336863, year := 2015, kind := .review, polarity := .supports, note := "This phenomenon is generally considered as a reflection of an underlying peripheral neuropathy linked to the loss of the PMP22 gene across the microdeletion." },
    { pmid := 40437981, year := 2025, kind := .review, polarity := .supports, note := "Notably, larger deletions spanning approximately 5–10 Mb may encompass RAI1-adjacent genes, such as PMP22, leading to PMP22-RAI1 deletions. Compared with the typical 3.7 Mb deletions seen in SMS, individuals with larger deletions are more likely to exhibit clinical signs of peripheral neuropathy and/or objective electrophysiological abnormalities (Supplementary Material 3), along with an earlier onset and increased severity of peripheral neuropathy (Ref. 36)." }
  ]

-- st_rai1Haploinsufficiency_mildGlobalDevelopmentalDelay: no sound quote, no statement.

-- st_rai1Haploinsufficiency_headBanging: no sound quote, no statement.

-- st_invertedCircadianMelatoninRhythm_sleepWakeInversion: no sound quote, no statement.

-- st_rai1Haploinsufficiency_selfHugging: no sound quote, no statement.

-- st_rai1Haploinsufficiency_cognitiveImpairment: no sound quote, no statement.

def st_rai1Haploinsufficiency_impulsivity : Statement where
  id := "st_rai1Haploinsufficiency_impulsivity"
  text := "rai1 haploinsufficiency raises impulsivity"
  claim := .effect s_rai1Haploinsufficiency .pos (.phenotype p_impulsivity)
  evidence := [
    { pmid := 42245471, year := 2026, kind := .observational, polarity := .supports, note := "Haploinsufficiency of RAI1 drives the core features of the syndrome, including maladaptive behaviors such as self-injury, aggression, and impulsivity [4-6]." }
  ]

-- st_invertedCircadianMelatoninRhythm_shortREMSleep: no sound quote, no statement.

def st_contiguousGeneDeletionAt17p112_hypotonia : Statement where
  id := "st_contiguousGeneDeletionAt17p112_hypotonia"
  text := "contiguous-gene deletion at 17p11.2 raises hypotonia"
  claim := .effect s_contiguousGeneDeletionAt17p112 .pos (.phenotype p_hypotonia)
  evidence := [
    { pmid := 29138588, year := 2017, kind := .review, polarity := .supports, note := "They usually have less cognitive impairment and lower incidence of hypotonia, short stature, hearing loss, and cardiac and renal defects than those with 17p11.2 deletions suggesting a minor role for RAI1 in these clinical features and, most likely, reflecting the haploinsufficiency of other genes as for typical contiguous gene deletion syndromes.14,15 On the other hand, they are more likely to exhibit overgrowth phenotypes, and the behavioral characteristics of the syndrome – including polyembolokoilamania, skin picking, and self-hugging – and overeating issues with obesity tendency.4" }
  ]

def st_contiguousGeneDeletionAt17p112_motorDelay : Statement where
  id := "st_contiguousGeneDeletionAt17p112_motorDelay"
  text := "contiguous-gene deletion at 17p11.2 raises motor delay"
  claim := .effect s_contiguousGeneDeletionAt17p112 .pos (.phenotype p_motorDelay)
  evidence := [
    { pmid := 40882620, year := 2025, kind := .inVitro, polarity := .supports, note := "Individuals with SMS who carry del(17)p11.2 have a lower level of intellectual functioning as well as speech and motor delay and sensory issues not found in individuals with smaller deletions or RAI1 mutations.5 Therefore, it is likely that del(17)p11.2 impacts local chromatin organization and the global network of trans contacts that could contribute to these clinical phenotypes." }
  ]

def st_rai1Haploinsufficiency_midfaceRetrusion : Statement where
  id := "st_rai1Haploinsufficiency_midfaceRetrusion"
  text := "rai1 haploinsufficiency raises midface retrusion"
  claim := .effect s_rai1Haploinsufficiency .pos (.phenotype p_midfaceRetrusion)
  evidence := [
    { pmid := 24878353, year := 2014, kind := .mechanistic, polarity := .supports, note := "Knockdown of Rai1 using antisense morpholinos resulted in defects in the developing brain and face. In particular, Rai1 morphants display midface hypoplasia and malformed mouth shape analogous to defects in humans with SMS." },
    { pmid := 29138588, year := 2017, kind := .review, polarity := .supports, note := "More recently, Tahir et al showed, in vertebrate models X. laevis and X. tropicalis, that rai1, the frog homologous of RAI1, is expressed in the developing craniofacial tissues and that its haploinsufficiency results in defects in the developing brain and face which exhibits midface hypoplasia and malformed mouth shape." }
  ]

def st_contiguousGeneDeletionAt17p112_ventriculomegaly : Statement where
  id := "st_contiguousGeneDeletionAt17p112_ventriculomegaly"
  text := "contiguous-gene deletion at 17p11.2 raises ventriculomegaly"
  claim := .effect s_contiguousGeneDeletionAt17p112 .pos (.phenotype p_ventriculomegaly)
  evidence := [
    { pmid := 40882620, year := 2025, kind := .inVitro, polarity := .supports, note := "In line with these studies, we found that SMS organoids showed reduced size and ventriculomegaly as well as early cell-cycle exits and misregulation of cell-cycle pathways in oRG and the ventricle-forming tRG.88 This was further supported by our 2D SMS NPC model, which showed impaired cell-cycle progression (G1 stalling) and increased genomic instability. Together, these data suggest that del(17)p11.2 induces misexpression of cell-cycle genes, reduced progenitor proliferative capacity, defective ventricle formation, and impaired cortical organoid growth." }
  ]

def st_rai1Haploinsufficiency_eegAbnormality : Statement where
  id := "st_rai1Haploinsufficiency_eegAbnormality"
  text := "rai1 haploinsufficiency raises eeg abnormality"
  claim := .effect s_rai1Haploinsufficiency .pos (.phenotype p_eegAbnormality)
  evidence := [
    { pmid := 19949547, year := 2009, kind := .review, polarity := .supports, note := "Rai1+/- mutants also had an abnormal electroencephalogram with overt seizures observed in approximately 2% of the generated mice." },
    { pmid := 29138588, year := 2017, kind := .review, polarity := .supports, note := "Transgenic Rai1+/− mice show abnormal electroencephalogram (EEG) with overt seizure and neurobehavioral abnormities, learning impairment, and motor dysfunction." },
    { pmid := 36256819, year := 2022, kind := .mechanistic, polarity := .supports, note := "Consistent with clinical findings, Rai1+/− and Rai1−/− mice display abnormal EEG patterns, with the latter developing symptoms that show greater severity and earlier onset (18, 19)." }
  ]

def st_contiguousGeneDeletionAt17p112_abnormalRenalMorphology : Statement where
  id := "st_contiguousGeneDeletionAt17p112_abnormalRenalMorphology"
  text := "contiguous-gene deletion at 17p11.2 raises abnormal renal morphology"
  claim := .effect s_contiguousGeneDeletionAt17p112 .pos (.phenotype p_abnormalRenalMorphology)
  evidence := [
    { pmid := 29138588, year := 2017, kind := .review, polarity := .supports, note := "They usually have less cognitive impairment and lower incidence of hypotonia, short stature, hearing loss, and cardiac and renal defects than those with 17p11.2 deletions suggesting a minor role for RAI1 in these clinical features and, most likely, reflecting the haploinsufficiency of other genes as for typical contiguous gene deletion syndromes.14,15 On the other hand, they are more likely to exhibit overgrowth phenotypes, and the behavioral characteristics of the syndrome – including polyembolokoilamania, skin picking, and self-hugging – and overeating issues with obesity tendency.4" }
  ]

def st_sleepDisturbance_atypicalBehavior : Statement where
  id := "st_sleepDisturbance_atypicalBehavior"
  text := "sleep disturbance raises atypical behavior"
  claim := .effect p_sleepDisturbance .pos (.phenotype p_atypicalBehavior)
  evidence := [
    { pmid := 19300564, year := 2007, kind := .review, polarity := .supports, note := "Poor sleep quality can exacerbate behavioral problems among patients and add to the burden experienced by caregivers." },
    { pmid := 23129488, year := 2012, kind := .observational, polarity := .supports, note := "Children with neurological and developmental disorders have a higher prevalence of sleep disturbances than their unaffected peers.1 Sleeping difficulties are often chronic and can result in additional learning and behaviour problems,2 affect the whole family’s health and wellbeing, and impair ability to continue in employment or further education.3 Despite limited evidence of the effectiveness of exogenous melatonin and some concerns regarding safety, it is commonly prescribed to children with neurodevelopmental delay, with wide variations in dose,4 because of its sleep phase shifting and hypnotic properties5 6." },
    { pmid := 28579842, year := 2017, kind := .review, polarity := .supports, note := "Short-term consequences of sleep disruption include increased stress responsivity; somatic problems; reduced quality of life (QoL); emotional distress; mood disorders and other mental health problems; cognition, memory, and performance deficits; and behavior problems in otherwise healthy individuals." },
    { pmid := 28689312, year := 2018, kind := .observational, polarity := .supports, note := "Sleep disturbances in children can lead to emotional and behavioral problems, as well as to cognitive deterioration within the executive function domain, affecting functions such as mental flexibility, cognitive inhibition, and working memory [2]." },
    { pmid := 29751511, year := 2018, kind := .review, polarity := .supports, note := "Sleep disturbances may also contribute to stress in families of children with ASD, and may also worsen problem behaviors in this clinical population [96]." },
    { pmid := 33972922, year := 2021, kind := .review, polarity := .supports, note := "Poor sleep causes a higher percentage of behavioural problems (such as stereotypy and self-injurious behaviour) than observed with good sleep." },
    { pmid := 35693977, year := 2022, kind := .review, polarity := .supports, note := "Sleep problems contribute to heightened daytime cognitive, adaptive and behavioral problems among children and adolescents (68)." },
    { pmid := 36335370, year := 2022, kind := .observational, polarity := .supports, note := "The results suggest that deterioration in sleep quality, sleep difficulties, daytime arousal difficulties, and sleep disturbances may increase the risk of behavioral problems in adolescents." },
    { pmid := 38147644, year := 2024, kind := .observational, polarity := .supports, note := "The model suggests that sensory sensitivity and sleep difficulties may contribute to behavioral issues among preschoolers." }
  ]

def st_hearingImpairment_hyperacusis : Statement where
  id := "st_hearingImpairment_hyperacusis"
  text := "hearing impairment raises hyperacusis"
  claim := .effect p_hearingImpairment .pos (.phenotype p_hyperacusis)
  evidence := [
    { pmid := 22641191, year := 2013, kind := .other, polarity := .supports, note := "The present study uses a systems engineering approach to delineate the relationship between tinnitus and hyperacusis as a result of either hearing loss in the ear or an imbalanced state in the brain." },
    { pmid := 25028612, year := 2014, kind := .mechanistic, polarity := .supports, note := "Furthermore, as hearing loss may be etiologically responsible for the development of a number of secondary diseases, like hyperacusis (for review see [5]), tinnitus [6, 7], or depression due to social isolation [8], the problem of NIHL should be of immensely growing importance." },
    { pmid := 25386157, year := 2014, kind := .review, polarity := .supports, note := "Hearing loss often gives rise to subjective tinnitus, a phantom ringing, buzzing, or hissing sensation that occurs in the absence of an external sound, and hyperacusis, an auditory hypersensitivity disorder in which low- to moderate-intensity sounds are perceived as intolerably loud or even painful (2–4)." },
    { pmid := 25679778, year := 2015, kind := .mechanistic, polarity := .supports, note := "While increased excitability might arise from early auditory regions, cochlear hearing loss has been shown to elicit central increases in gain, which may lead to hyperacusis [44, 45]." },
    { pmid := 25962854, year := 2015, kind := .mechanistic, polarity := .supports, note := "Hearing loss often triggers an inescapable buzz (tinnitus) and causes everyday sounds to become intolerably loud (hyperacusis), but exactly where and how this occurs in the brain is unknown." },
    { pmid := 31669363, year := 2019, kind := .mechanistic, polarity := .supports, note := "Noise-induced hearing loss generally induces loudness recruitment, but sometimes gives rise to hyperacusis, a debilitating condition in which moderate intensity sounds are perceived abnormally loud." }
  ]

end BioLean.Diseases.SmithMagenisSyndrome
