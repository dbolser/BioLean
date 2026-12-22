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

end BioLean.Diseases.SmithMagenisSyndrome
