import BioLean
import BioLean.Lib.Diseases.SmithMagenisSyndrome

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/smith_magenis_syndrome/links/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.SmithMagenisSyndrome

def st_rai1Haploinsufficiency_circadianClockTranscriptionalDysregulation : Statement where
  id := "st_rai1Haploinsufficiency_circadianClockTranscriptionalDysregulation"
  text := "rai1 haploinsufficiency raises circadian clock transcriptional dysregulation"
  claim := .effect s_rai1Haploinsufficiency .pos (.phenotype s_circadianClockTranscriptionalDysregulation)
  evidence := [
    { pmid := 28548639, year := 2017, kind := .mechanistic, polarity := .supports, note := "This is surprising given that Rai1 haplo-insufficiency results in the transcriptional dysregulation of core clock genes such as Clock, Per2, Per3, Cry1, and Bmal1 in SMS fibroblasts and in mouse hypothalamic tissue (Williams et al., 2012)." },
    { pmid := 28548639, year := 2017, kind := .mechanistic, polarity := .refutes, note := "In the present study, circadian organization of locomotor activity under DD was not largely impacted by Rai1 haplo-insufficiency, and no differences in period length were observed." },
    { pmid := 34316024, year := 2021, kind := .observational, polarity := .supports, note := "ChIP-Chip and reporter studies suggest that RAI1 binds, directly or in a complex, to the first intron of CLOCK, enhancing transcriptional activity; thus, reduced expression of RAI1 results in reduced CLOCK expression in both animal models and SMS patient-derived cells [8]." },
    { pmid := 39765625, year := 2024, kind := .review, polarity := .supports, note := "It has been found that RAI1 binds to the CLOCK gene promoter in human cell lines, and the knockdown of RAI1 in human cell cultures led to decreased expression of several core clock genes, as well as a reduced amplitude and shortened period of the BMAL1 reporter oscillation [147]." },
    { pmid := 39765625, year := 2024, kind := .review, polarity := .refutes, note := "However, the mouse model (Rai1+/− mice) does not show the sleep and rhythm disturbance observed in humans. An earlier study reported generally similar circadian rhythms between Rai1+/− and wild-type (WT) mice [144]." }
  ]

def st_rai1Haploinsufficiency_hypothalamicSatietyDysregulationAndHyperphagia : Statement where
  id := "st_rai1Haploinsufficiency_hypothalamicSatietyDysregulationAndHyperphagia"
  text := "rai1 haploinsufficiency raises hypothalamic satiety dysregulation and hyperphagia"
  claim := .effect s_rai1Haploinsufficiency .pos (.phenotype s_hypothalamicSatietyDysregulationAndHyperphagia)
  evidence := [
    { pmid := 40443456, year := 2025, kind := .observational, polarity := .supports, note := "The RAI1 gene haploinsufficiency, which underlies SMS, disrupts regulatory pathways involved in appetite and energy balance, particularly affecting brain-derived neurotrophic factor expression in the hypothalamus [7, 8]." }
  ]

def st_rai1Haploinsufficiency_intellectualDisability : Statement where
  id := "st_rai1Haploinsufficiency_intellectualDisability"
  text := "rai1 haploinsufficiency raises intellectual disability"
  claim := .effect s_rai1Haploinsufficiency .pos (.phenotype p_intellectualDisability)
  evidence := [
    { pmid := 37756600, year := 2023, kind := .observational, polarity := .supports, note := "19 As a result, patients with SMS caused by RAI1 mutations often have obesity, intellectual disability, behavioral abnormalities, sleep disturbances, hyperlipidemia and hypercholesterolemia." }
  ]

-- st_rai1Haploinsufficiency_developmentalDelay: no sound quote, no statement.

def st_rai1Haploinsufficiency_selfInjuriousBehavior : Statement where
  id := "st_rai1Haploinsufficiency_selfInjuriousBehavior"
  text := "rai1 haploinsufficiency raises self-injurious behavior"
  claim := .effect s_rai1Haploinsufficiency .pos (.phenotype p_selfInjuriousBehavior)
  evidence := [
    { pmid := 42245471, year := 2026, kind := .observational, polarity := .supports, note := "Haploinsufficiency of RAI1 drives the core features of the syndrome, including maladaptive behaviors such as self-injury, aggression, and impulsivity [4-6]." }
  ]

-- st_rai1Haploinsufficiency_onychotillomania: no sound quote, no statement.

def st_rai1Haploinsufficiency_motorStereotypy : Statement where
  id := "st_rai1Haploinsufficiency_motorStereotypy"
  text := "rai1 haploinsufficiency raises motor stereotypy"
  claim := .effect s_rai1Haploinsufficiency .pos (.phenotype p_motorStereotypy)
  evidence := [
    { pmid := 36410433, year := 2023, kind := .mechanistic, polarity := .supports, note := "Rai1 heterozygous mice (hereafter, SMS mice) exhibit three hallmark disease features: increased repetitive rearing, impaired social dominance, and hyperphagic obesity (4, 5, 6, 7)." }
  ]

def st_rai1Haploinsufficiency_aggressiveBehavior : Statement where
  id := "st_rai1Haploinsufficiency_aggressiveBehavior"
  text := "rai1 haploinsufficiency raises aggressive behavior"
  claim := .effect s_rai1Haploinsufficiency .pos (.phenotype p_aggressiveBehavior)
  evidence := [
    { pmid := 42245471, year := 2026, kind := .observational, polarity := .supports, note := "Haploinsufficiency of RAI1 drives the core features of the syndrome, including maladaptive behaviors such as self-injury, aggression, and impulsivity [4-6]." }
  ]

def st_rai1Haploinsufficiency_hyperactivity : Statement where
  id := "st_rai1Haploinsufficiency_hyperactivity"
  text := "rai1 haploinsufficiency raises hyperactivity"
  claim := .effect s_rai1Haploinsufficiency .pos (.phenotype p_hyperactivity)
  evidence := [
    { pmid := 25567849, year := 2009, kind := .review, polarity := .refutes, note := "In principle, sister-disorders might be expected to result in diametric phenotypes to the extent that genotype–phenotype mappings are relatively simple functions of gene copy number and diametric alterations to developmental-genetic pathways; for example, Bi et al. (2007) reported hypoactivity versus hyperactivity in mice with the RAI1 gene experimentally deleted versus duplicated." }
  ]

def st_rai1Haploinsufficiency_anxiety : Statement where
  id := "st_rai1Haploinsufficiency_anxiety"
  text := "rai1 haploinsufficiency raises anxiety"
  claim := .effect s_rai1Haploinsufficiency .pos (.phenotype p_anxiety)
  evidence := [
    { pmid := 43039698, year := 2026, kind := .mechanistic, polarity := .supports, note := "These results indicate an anxiety-associated phenotype specific to PV Rai1 loss." }
  ]

-- st_rai1Haploinsufficiency_coarseFacialFeatures: no sound quote, no statement.

-- st_rai1Haploinsufficiency_neonatalHypotonia: no sound quote, no statement.

-- st_rai1Haploinsufficiency_delayedSpeechAndLanguageDevelopment: no sound quote, no statement.

def st_rai1Haploinsufficiency_seizure : Statement where
  id := "st_rai1Haploinsufficiency_seizure"
  text := "rai1 haploinsufficiency raises seizure"
  claim := .effect s_rai1Haploinsufficiency .pos (.phenotype p_seizure)
  evidence := [
    { pmid := 36256819, year := 2022, kind := .mechanistic, polarity := .supports, note := "Here we show that panneural Rai1 deletions in mice result in increased seizure susceptibility and prolonged hippocampal seizure duration in vivo and increased dentate gyrus population spikes ex vivo." }
  ]

-- st_rai1Haploinsufficiency_gastroesophagealReflux: no sound quote, no statement.

def st_rai1Haploinsufficiency_hypercholesterolemia : Statement where
  id := "st_rai1Haploinsufficiency_hypercholesterolemia"
  text := "rai1 haploinsufficiency raises hypercholesterolemia"
  claim := .effect s_rai1Haploinsufficiency .pos (.phenotype p_hypercholesterolemia)
  evidence := [
    { pmid := 37756600, year := 2023, kind := .observational, polarity := .supports, note := "19 As a result, patients with SMS caused by RAI1 mutations often have obesity, intellectual disability, behavioral abnormalities, sleep disturbances, hyperlipidemia and hypercholesterolemia." }
  ]

-- st_rai1Haploinsufficiency_hypothyroidism: no sound quote, no statement.

-- st_rai1Haploinsufficiency_hyporeflexia: no sound quote, no statement.

def st_contiguousGeneDeletionAt17p112_rai1Haploinsufficiency : Statement where
  id := "st_contiguousGeneDeletionAt17p112_rai1Haploinsufficiency"
  text := "contiguous-gene deletion at 17p11.2 raises rai1 haploinsufficiency"
  claim := .effect s_contiguousGeneDeletionAt17p112 .pos (.phenotype s_rai1Haploinsufficiency)
  evidence := [
    { pmid := 39126013, year := 2024, kind := .observational, polarity := .supports, note := "The syndrome was first observed by Ann Smith et al. in 1986, when they described nine unrelated patients as having a new rare genetic disease [3] and showing a chromosomal deletion in the short arm of chromosome 17 in a portion of the 17p11.2 band, causing haploinsufficiency of the retinoic acid-induced 1 (RAI1) gene [3,4]." },
    { pmid := 40437981, year := 2025, kind := .review, polarity := .supports, note := "SMS results from RAI1 haploinsufficiency, typically due to 17p11.2 deletions (most commonly ~3.7 Mb) or pathogenic mutations, whereas PTLS is caused by RAI1 overexpression resulting from 17p11.2 microduplications (0.25–11.2 Mb) (Supplementary Material 3)." }
  ]

def st_contiguousGeneDeletionAt17p112_hearingImpairment : Statement where
  id := "st_contiguousGeneDeletionAt17p112_hearingImpairment"
  text := "contiguous-gene deletion at 17p11.2 raises hearing impairment"
  claim := .effect s_contiguousGeneDeletionAt17p112 .pos (.phenotype p_hearingImpairment)
  evidence := [
    { pmid := 29138588, year := 2017, kind := .review, polarity := .supports, note := "They usually have less cognitive impairment and lower incidence of hypotonia, short stature, hearing loss, and cardiac and renal defects than those with 17p11.2 deletions suggesting a minor role for RAI1 in these clinical features and, most likely, reflecting the haploinsufficiency of other genes as for typical contiguous gene deletion syndromes." }
  ]

-- st_contiguousGeneDeletionAt17p112_otitisMedia: no sound quote, no statement.

-- st_contiguousGeneDeletionAt17p112_ophthalmologicAbnormality: no sound quote, no statement.

-- st_contiguousGeneDeletionAt17p112_scoliosis: no sound quote, no statement.

-- st_contiguousGeneDeletionAt17p112_constipation: no sound quote, no statement.

def st_contiguousGeneDeletionAt17p112_abnormalHeartMorphology : Statement where
  id := "st_contiguousGeneDeletionAt17p112_abnormalHeartMorphology"
  text := "contiguous-gene deletion at 17p11.2 raises abnormal heart morphology"
  claim := .effect s_contiguousGeneDeletionAt17p112 .pos (.phenotype p_abnormalHeartMorphology)
  evidence := [
    { pmid := 29138588, year := 2017, kind := .review, polarity := .supports, note := "They usually have less cognitive impairment and lower incidence of hypotonia, short stature, hearing loss, and cardiac and renal defects than those with 17p11.2 deletions suggesting a minor role for RAI1 in these clinical features and, most likely, reflecting the haploinsufficiency of other genes as for typical contiguous gene deletion syndromes.14,15 On the other hand, they are more likely to exhibit overgrowth phenotypes, and the behavioral characteristics of the syndrome – including polyembolokoilamania, skin picking, and self-hugging – and overeating issues with obesity tendency.4" }
  ]

def st_contiguousGeneDeletionAt17p112_delayedSpeechAndLanguageDevelopment : Statement where
  id := "st_contiguousGeneDeletionAt17p112_delayedSpeechAndLanguageDevelopment"
  text := "contiguous-gene deletion at 17p11.2 raises delayed speech and language development"
  claim := .effect s_contiguousGeneDeletionAt17p112 .pos (.phenotype p_delayedSpeechAndLanguageDevelopment)
  evidence := [
    { pmid := 40882620, year := 2025, kind := .inVitro, polarity := .supports, note := "Individuals with SMS who carry del(17)p11.2 have a lower level of intellectual functioning as well as speech and motor delay and sensory issues not found in individuals with smaller deletions or RAI1 mutations.5 Therefore, it is likely that del(17)p11.2 impacts local chromatin organization and the global network of trans contacts that could contribute to these clinical phenotypes." }
  ]

-- st_circadianClockTranscriptionalDysregulation_invertedCircadianMelatoninRhythm: no sound quote, no statement.

-- st_circadianClockTranscriptionalDysregulation_abnormalPinealMelatoninSecretion: no sound quote, no statement.

def st_invertedCircadianMelatoninRhythm_sleepDisturbance : Statement where
  id := "st_invertedCircadianMelatoninRhythm_sleepDisturbance"
  text := "inverted circadian melatonin rhythm raises sleep disturbance"
  claim := .effect s_invertedCircadianMelatoninRhythm .pos (.phenotype p_sleepDisturbance)
  evidence := [
    { pmid := 31046579, year := 2019, kind := .observational, polarity := .supports, note := "Sleep disturbances, such as nocturnal awakenings and daytime sleepiness, are present in 88% of SMS patients and are partly attributed to an inversion of the circadian rhythm of melatonin distribution (De Leersnyder et al., 2001; Poisson et al., 2015)." },
    { pmid := 35495804, year := 2022, kind := .observational, polarity := .supports, note := "The abnormal sleep patterns in SMS have been attributed to an inverted circadian rhythm of melatonin.[78]" },
    { pmid := 37810798, year := 2023, kind := .observational, polarity := .supports, note := "The stability of the early get up time in the SMS group across 3 years, coupled with relatively short and stable SOL provides further support for a divergent sleep trajectory in SMS; a stable but inverted melatonin secretion pattern which causes individuals to feel sleepy in the day and more awake after 03:00 am [21, 24]." }
  ]

def st_invertedCircadianMelatoninRhythm_abnormalPinealMelatoninSecretion : Statement where
  id := "st_invertedCircadianMelatoninRhythm_abnormalPinealMelatoninSecretion"
  text := "inverted circadian melatonin rhythm raises abnormal pineal melatonin secretion"
  claim := .effect s_invertedCircadianMelatoninRhythm .pos (.phenotype p_abnormalPinealMelatoninSecretion)
  evidence := [
    { pmid := 41929654, year := 2026, kind := .review, polarity := .supports, note := "The hallmark biological abnormality is a complete inversion of the circadian melatonin rhythm, with melatonin secretion peaking around midday instead of nighttime; this pattern is consistently documented in SMS individuals through plasma and urinary assays." }
  ]

-- st_hypothalamicSatietyDysregulationAndHyperphagia_abdominalObesity: no sound quote, no statement.

def st_hypothalamicSatietyDysregulationAndHyperphagia_obesity : Statement where
  id := "st_hypothalamicSatietyDysregulationAndHyperphagia_obesity"
  text := "hypothalamic satiety dysregulation and hyperphagia raises obesity"
  claim := .effect s_hypothalamicSatietyDysregulationAndHyperphagia .pos (.phenotype p_obesity)
  evidence := [
    { pmid := 28548639, year := 2017, kind := .mechanistic, polarity := .supports, note := "Among RAI1 target genes are Bdnf (brain-derived neurotrophic factor) and Htr2c (serotonin receptor 2c) (Huang et al., 2016; Burns et al., 2010), both of which are implicated in hyperphagia leading to obesity, a phenotype accompanying SMS, concomitant with altered locomotor activity (Huang et al., 2016; Burns et al., 2010; Kernie et al., 2000; Nonogaki et al., 2003)." },
    { pmid := 36411275, year := 2022, kind := .inVitro, polarity := .supports, note := "The most widely accepted hypothesis is that RAI1 haploinsufficiency causes compulsive hyperphagic behavior, which is the main cause of obesity in patients, and this aspect has been replicated in animal models of disease [2, 5, 6, 55, 56]." },
    { pmid := 37956053, year := 2023, kind := .mechanistic, polarity := .supports, note := "Selective Rai1 loss from all BDNF-producing cells or from BDNF-producing neurons in the paraventricular nucleus of the hypothalamus (PVH) induced obesity in mice." }
  ]

-- st_hypothalamicSatietyDysregulationAndHyperphagia_polyphagia: no sound quote, no statement.

def st_rai1Haploinsufficiency_invertedCircadianMelatoninRhythm : Statement where
  id := "st_rai1Haploinsufficiency_invertedCircadianMelatoninRhythm"
  text := "rai1 haploinsufficiency raises inverted circadian melatonin rhythm"
  claim := .effect s_rai1Haploinsufficiency .pos (.phenotype s_invertedCircadianMelatoninRhythm)
  evidence := [
    { pmid := 21739587, year := 2011, kind := .observational, polarity := .supports, note := "In this report we document an inverted circadian rhythm of melatonin in a child and an adult who each harbor a RAI1 mutation." },
    { pmid := 30718923, year := 2019, kind := .observational, polarity := .supports, note := "The mutations in RAI1, located in the 17p11.2 locus are known to be responsible for the inversion of the melatonin cycle24." },
    { pmid := 31330985, year := 2019, kind := .review, polarity := .supports, note := "For this reason, the RAI1 haploinsufficiency is generally considered the core mechanism underlying the inversion of melatonin circadian secretion in SMS subjects." },
    { pmid := 42226112, year := 2026, kind := .review, polarity := .supports, note := "Smith-Magenis Syndrome (SMS) is a rare genetic disorder either due to a deletion in 17p11.2 locus [2] or to a pathogenic variant in RAI1 gene [3], causing a unique melatonin circadian secretion disorder [4, 5]." }
  ]

end BioLean.Diseases.SmithMagenisSyndrome
