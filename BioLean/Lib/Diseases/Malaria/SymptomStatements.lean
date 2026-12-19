import BioLean
import BioLean.Lib.Diseases.Malaria.SymptomEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/malaria/symptoms/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.Malaria

-- st_bystanderDestructionOfUninfectedErythrocytesInSevereMalarialAnemia_abnormalityOfBloodAndBloodFormingTissues: no sound quote, no statement.

def st_erythrocyticSchizontRuptureAndMalariaParoxysm_thrombocytopenia : Statement where
  id := "st_erythrocyticSchizontRuptureAndMalariaParoxysm_thrombocytopenia"
  text := "erythrocytic schizont rupture and malaria paroxysm raises thrombocytopenia"
  claim := .effect s_erythrocyticSchizontRuptureAndMalariaParoxysm .pos (.phenotype p_thrombocytopenia)
  evidence := [
    { pmid := 40868848, year := 2025, kind := .observational, polarity := .supports, note := "Cytokines and membrane-derived products released during erythrocyte lysis contribute to systemic manifestations such as headache, myalgia, arthralgia, diarrhea, neurological disturbances, thrombocytopenia, coagulopathies, and immune dysregulation [7]." },
    { pmid := 42654766, year := 2026, kind := .review, polarity := .supports, note := "The blunted immunological response in SOT recipients facilitates uncontrolled intracellular replication of Plasmodium spp. within erythrocytes, resulting in increased parasite burden. This accelerated replication cycle contributes to enhanced intravascular hemolysis, leading to acute hemolytic anemia and thrombocytopenia, which are well-documented complications in transplant-associated malaria [5,18,19]." }
  ]

def st_erythrocyticSchizontRuptureAndMalariaParoxysm_headache : Statement where
  id := "st_erythrocyticSchizontRuptureAndMalariaParoxysm_headache"
  text := "erythrocytic schizont rupture and malaria paroxysm raises headache"
  claim := .effect s_erythrocyticSchizontRuptureAndMalariaParoxysm .pos (.phenotype p_headache)
  evidence := [
    { pmid := 37728713, year := 2023, kind := .review, polarity := .supports, note := "The pre-erythrocytic stage of the parasite life-cycle is clinically silent. It is the blood stage that is responsible for the signs and symptoms of malaria, which can include fever, chills, muscle aches, headache, altered consciousness, nausea, vomiting, diarrhea, fatigue, and respiratory distress." },
    { pmid := 40868848, year := 2025, kind := .observational, polarity := .supports, note := "Cytokines and membrane-derived products released during erythrocyte lysis contribute to systemic manifestations such as headache, myalgia, arthralgia, diarrhea, neurological disturbances, thrombocytopenia, coagulopathies, and immune dysregulation [7]." },
    { pmid := 41755957, year := 2026, kind := .observational, polarity := .supports, note := "This blood-stage infection causes the characteristic symptoms of malaria: fever, chills, headache, and body aches." }
  ]

def st_erythrocyticSchizontRuptureAndMalariaParoxysm_myalgia : Statement where
  id := "st_erythrocyticSchizontRuptureAndMalariaParoxysm_myalgia"
  text := "erythrocytic schizont rupture and malaria paroxysm raises myalgia"
  claim := .effect s_erythrocyticSchizontRuptureAndMalariaParoxysm .pos (.phenotype p_myalgia)
  evidence := [
    { pmid := 40868848, year := 2025, kind := .observational, polarity := .supports, note := "Cytokines and membrane-derived products released during erythrocyte lysis contribute to systemic manifestations such as headache, myalgia, arthralgia, diarrhea, neurological disturbances, thrombocytopenia, coagulopathies, and immune dysregulation [7]." }
  ]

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
