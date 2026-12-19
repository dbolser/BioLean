import BioLean
import BioLean.Lib.Diseases.CoronaryArteryDisease.SymptomEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/coronary_artery_disease/symptoms/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.CoronaryArteryDisease

def st_myocardialInfarction_suddenCardiacDeath : Statement where
  id := "st_myocardialInfarction_suddenCardiacDeath"
  text := "myocardial infarction raises sudden cardiac death"
  claim := .effect p_myocardialInfarction .pos (.phenotype p_suddenCardiacDeath)
  evidence := [
    { pmid := 18984889, year := 2008, kind := .observational, polarity := .supports, note := "Sudden cardiac death (SCD) is a devastating complication of myocardial infarction (MI)." },
    { pmid := 42520748, year := 2026, kind := .observational, polarity := .supports, note := "This case emphasizes that LVNC is a potentially lethal disease due to electrical heterogeneity creating a re-entry arrhythmia substrate and a predisposition to myocardial infarction, which may lead to sudden cardiac death." },
    { pmid := 42613110, year := 2026, kind := .review, polarity := .supports, note := "Sudden cardiac death (SCD) is a serious complication following acute myocardial infarction (MI), accounting for the highest percentage of all deaths in this population." },
    { pmid := 42652987, year := 2026, kind := .review, polarity := .supports, note := "Myocardial infarction is a major cause of cardiovascular death and a key substrate for sudden cardiac death." }
  ]

def st_myocardialInfarction_chestPain : Statement where
  id := "st_myocardialInfarction_chestPain"
  text := "myocardial infarction raises chest pain"
  claim := .effect p_myocardialInfarction .pos (.phenotype p_chestPain)
  evidence := [
    { pmid := 31567475, year := 2019, kind := .observational, polarity := .supports, note := "Therefore, left anterior descending coronary artery infarction predominately activates sympathetic pathways, leading to chest pain symptoms, while RCA infarction predominately activates parasympathetic pathways, leading to nausea and emesis." },
    { pmid := 42720651, year := 2026, kind := .observational, polarity := .supports, note := "Case summary We present a case of high-voltage electrocution causing chest pain due to a non-ST-segment elevation myocardial infarction with angiographic evidence of plaque rupture and coronary thrombosis." }
  ]

end BioLean.Diseases.CoronaryArteryDisease
