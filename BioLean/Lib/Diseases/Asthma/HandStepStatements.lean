import BioLean
import BioLean.Lib.Diseases.Asthma

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/asthma/hand-steps/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.Asthma

def st_airwayRemodeling_bronchoconstriction : Statement where
  id := "st_airwayRemodeling_bronchoconstriction"
  text := "airway remodeling raises bronchoconstriction"
  claim := .effect s_airwayRemodeling .pos (.process s_bronchoconstriction)
  evidence := [
    { pmid := 1595987, year := 1992, kind := .review, polarity := .supports, note := "We conclude that airway wall thickening and a loss of lung recoil can partially explain the airway hyperresponsiveness observed in patients with chronic obstructive lung disease and asthma." },
    { pmid := 16617096, year := 2006, kind := .inVitro, polarity := .supports, note := "Chronic airways diseases, including asthma, are associated with an increased airway smooth muscle (ASM) mass, which may contribute to chronic airway hyperresponsiveness." },
    { pmid := 16950269, year := 2006, kind := .review, polarity := .supports, note := "The other component of AHR is more persistent and is relatively refractory to environmental control and inhaled corticosteroids. This is likely secondary to structural airway changes, which are collectively referred to as airway remodeling, and which are a result of the chronic (rather than the acute) effects of airway inflammation." },
    { pmid := 21636119, year := 2011, kind := .review, polarity := .supports, note := "Remodeling is assumed to result in persistent airflow limitation, a decrease in lung function, and airway hyperresponsiveness." },
    { pmid := 24032029, year := 2013, kind := .review, polarity := .supports, note := "The remodeling is predicted to have little effect on baseline respiratory mechanics, the physiological effects of extracellular matrix accumulation are predicted to result in an exaggerated degree of narrowing for a given amount of airway smooth muscle (ASM) contraction." },
    { pmid := 42549070, year := 2026, kind := .review, polarity := .supports, note := "Airway remodelling further worsens airway hyperresponsiveness (an irreversible airway narrowing) by altering airway wall mechanics, and creates airflow obstruction." }
  ]

end BioLean.Diseases.Asthma
