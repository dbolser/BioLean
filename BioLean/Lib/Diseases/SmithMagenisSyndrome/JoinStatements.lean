import BioLean
import BioLean.Lib.Diseases.SmithMagenisSyndrome.JoinEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/smith_magenis_syndrome/joins/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.SmithMagenisSyndrome

def gene_RAI1_haploinsufficiency : Statement where
  id := "gene_RAI1_haploinsufficiency"
  text := "RAI1 lowers RAI1 haploinsufficiency (loss of one RAI1 copy is the haploinsufficiency of Smith-Magenis syndrome)"
  claim := .effect g_rai1 .neg (.phenotype s_rai1Haploinsufficiency)
  evidence := [
    { pmid := 34316024, year := 2021, kind := .observational, polarity := .supports, note := "haploinsufficiency of RAI1 is the primary cause of the neurobehavioral and metabolic phenotype in SMS" },
    { pmid := 39126013, year := 2024, kind := .observational, polarity := .supports, note := "Smith-Magenis Syndrome is caused by a de novo deletion of the RAI1 gene on chromosome band 17p11.2, leading to haploinsufficiency." },
    { pmid := 40437981, year := 2025, kind := .review, polarity := .supports, note := "SMS results from RAI1 haploinsufficiency, typically due to 17p11.2 deletions (most commonly ~3.7 Mb) or pathogenic mutations, whereas PTLS is caused by RAI1 overexpression resulting from 17p11.2 microduplications (0.25–11.2 Mb) (Supplementary Material 3)." }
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
