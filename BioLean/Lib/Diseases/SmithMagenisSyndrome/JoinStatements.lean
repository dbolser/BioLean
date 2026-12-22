import BioLean
import BioLean.Lib.Diseases.SmithMagenisSyndrome.JoinEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/smith_magenis_syndrome/joins/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.SmithMagenisSyndrome

def gene_RAI1_circadianClockDysregulation : Statement where
  id := "gene_RAI1_circadianClockDysregulation"
  text := "RAI1 lowers circadian clock transcriptional dysregulation (it raises CLOCK transcription)"
  claim := .effect g_rai1 .neg (.phenotype s_circadianClockTranscriptionalDysregulation)
  evidence := [
    { pmid := 24519454, year := 2015, kind := .observational, polarity := .supports, note := "Several studies points to RAI1 functioning as a transactivator (Seranski et al. 2001; Bi et al. 2004; Carmona-Mora et al. 2010) and it induces expression of the central circadian circadian locomotor output cycles kaput (CLOCK) gene while haploinsufficiency of RAI1 disrupts many circadian genes (Williams et al. 2012)." },
    { pmid := 34316024, year := 2021, kind := .observational, polarity := .supports, note := "ChIP-Chip and reporter studies suggest that RAI1 binds, directly or in a complex, to the first intron of CLOCK, enhancing transcriptional activity; thus, reduced expression of RAI1 results in reduced CLOCK expression in both animal models and SMS patient-derived cells [8]." },
    { pmid := 39765625, year := 2024, kind := .review, polarity := .supports, note := "It has been found that RAI1 binds to the CLOCK gene promoter in human cell lines, and the knockdown of RAI1 in human cell cultures led to decreased expression of several core clock genes, as well as a reduced amplitude and shortened period of the BMAL1 reporter oscillation [147]." },
    { pmid := 39765625, year := 2024, kind := .review, polarity := .refutes, note := "However, the mouse model (Rai1+/− mice) does not show the sleep and rhythm disturbance observed in humans. An earlier study reported generally similar circadian rhythms between Rai1+/− and wild-type (WT) mice [144]." }
  ]

def drug_tasimelteon_circadianClockDysregulation : Statement where
  id := "drug_tasimelteon_circadianClockDysregulation"
  text := "tasimelteon lowers circadian clock transcriptional dysregulation (it entrains the circadian clock through MT1 and MT2)"
  claim := .effect tasimelteon .neg (.phenotype s_circadianClockTranscriptionalDysregulation)
  evidence := [
    { pmid := 34316024, year := 2021, kind := .observational, polarity := .supports, note := "By acting upon the MT1 and MT2 receptors, tasimelteon acts by entraining circadian sleep phase timing and has been shown to improve nighttime sleep as well as daytime sleepiness and functioning [18–20]." },
    { pmid := 38033548, year := 2023, kind := .observational, polarity := .supports, note := "In binding to the MT1 and MT2 receptors, tasimelteon acts by entraining circadian sleep phase timing and has been shown to improve nighttime sleep as well as daytime sleepiness and functioning." },
    { pmid := 40971945, year := 2025, kind := .observational, polarity := .supports, note := "Tasimelteon is a circadian regulator that can reset the circadian pacemaker in the suprachiasmatic nucleus (SCN) [20]." }
  ]

end BioLean.Diseases.SmithMagenisSyndrome
