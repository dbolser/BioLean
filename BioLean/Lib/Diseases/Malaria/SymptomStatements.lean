import BioLean
import BioLean.Lib.Diseases.Malaria.SymptomEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/malaria/symptoms/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.Malaria

-- st_bystanderDestructionOfUninfectedErythrocytesInSevereMalarialAnemia_abnormalityOfBloodAndBloodFormingTissues: no sound quote, no statement.

-- st_erythrocyticSchizontRuptureAndMalariaParoxysm_thrombocytopenia: no sound quote, no statement.

-- st_erythrocyticSchizontRuptureAndMalariaParoxysm_headache: no sound quote, no statement.

-- st_erythrocyticSchizontRuptureAndMalariaParoxysm_myalgia: no sound quote, no statement.

-- st_bloodBrainBarrierDysfunctionInCerebralMalaria_reducedConsciousness: no sound quote, no statement.

def st_anemia_respiratoryDistress : Statement where
  id := "st_anemia_respiratoryDistress"
  text := "anemia raises respiratory distress"
  claim := .effect p_anemia .pos (.phenotype p_respiratoryDistress)
  evidence := [
    { pmid := 41361853, year := 2025, kind := .observational, polarity := .supports, note := "Other causes of respiratory distress may include congenital heart disease, congenital malformation, anemia, etc." },
    { pmid := 41647324, year := 2026, kind := .observational, polarity := .supports, note := "The G6PD deficiency further caused the methaemoglobinaemia resulting in his respiratory distress, although the sepsis in itself, renal failure and anaemia were contributing factors." }
  ]

end BioLean.Diseases.Malaria
