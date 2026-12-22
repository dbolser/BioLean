import BioLean
import BioLean.Lib.Diseases.Copd.SymptomEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/copd/symptoms/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.Copd

def st_airflowLimitation_dyspnea : Statement where
  id := "st_airflowLimitation_dyspnea"
  text := "airflow limitation raises dyspnea"
  claim := .effect s_airflowLimitation .pos (.phenotype p_dyspnea)
  evidence := [
    { pmid := 42637795, year := 2026, kind := .observational, polarity := .supports, note := "Airflow limitation and hyperinflation contribute to increased respiratory workload and dyspnea in COPD." },
    { pmid := 42656938, year := 2026, kind := .observational, polarity := .supports, note := "Chronic obstructive pulmonary disease (COPD) is a progressive respiratory disorder characterized by persistent airflow limitation that commonly causes dyspnea and reduced exercise capacity." },
    { pmid := 42773542, year := 2026, kind := .review, polarity := .supports, note := "Chronic obstructive pulmonary disease (COPD) is a heterogeneous respiratory disorder characterised by chronic symptoms including dyspnea, cough, sputum production, wheezing, and chest tightness due to airflow obstruction." }
  ]

-- st_pulmonaryCopperDyshomeostasis_emphysema: no sound quote, no statement.

-- st_cellularSenescence_emphysema: no sound quote, no statement.

-- st_airflowLimitation_bronchiectasis: no sound quote, no statement.

-- st_chronicInflammation_bronchiectasis: no sound quote, no statement.

-- st_airwayRemodeling_bronchiectasis: no sound quote, no statement.

-- st_oxidativeStressAndMitochondrialDysfunction_bronchiectasis: no sound quote, no statement.

-- st_mucusHypersecretion_bronchiectasis: no sound quote, no statement.

-- st_nlrp3InflammasomeActivation_bronchiectasis: no sound quote, no statement.

-- st_beta2AgonistOccupancyOfAirwaySmoothMuscleReceptors_bronchiectasis: no sound quote, no statement.

-- st_muscarinicAntagonistOccupancyOfAirwayM3Receptors_bronchiectasis: no sound quote, no statement.

-- st_pulmonaryCopperDyshomeostasis_recurrentLowerRespiratoryTractInfections: no sound quote, no statement.

-- st_cellularSenescence_recurrentLowerRespiratoryTractInfections: no sound quote, no statement.

-- st_pulmonaryCopperDyshomeostasis_chronicBronchitis: no sound quote, no statement.

-- st_cellularSenescence_chronicBronchitis: no sound quote, no statement.

def st_mucusHypersecretion_chronicBronchitis : Statement where
  id := "st_mucusHypersecretion_chronicBronchitis"
  text := "mucus hypersecretion raises chronic bronchitis"
  claim := .effect s_mucusHypersecretion .pos (.phenotype p_chronicBronchitis)
  evidence := [
    { pmid := 43195102, year := 2026, kind := .review, polarity := .supports, note := "In the airways, luminal wall thickening, peribronchiolar fibrosis, mucus hypersecretion, and impaired mucociliary clearance contribute to chronic bronchitis, whereas destruction of alveolar walls leads to emphysema (Barnes, 2019; Hogg and Timens, 2009) (Figure 3a)." }
  ]

-- st_pulmonaryCopperDyshomeostasis_respiratoryTractInfection: no sound quote, no statement.

-- st_cellularSenescence_respiratoryTractInfection: no sound quote, no statement.

-- st_mucusHypersecretion_respiratoryTractInfection: no sound quote, no statement.

-- st_alveolarDestruction_hypoxemia: no sound quote, no statement.

-- st_mucusHypersecretion_cough: no sound quote, no statement.

def st_airflowLimitation_wheezing : Statement where
  id := "st_airflowLimitation_wheezing"
  text := "airflow limitation raises wheezing"
  claim := .effect s_airflowLimitation .pos (.phenotype p_wheezing)
  evidence := [
    { pmid := 43217565, year := 2026, kind := .review, polarity := .supports, note := "Musical wheezing can be heard diffusely across all lung fields, caused by the narrowing of the airways [24]." }
  ]

-- st_mucusHypersecretion_rhonchi: no sound quote, no statement.

-- st_mucusHypersecretion_productiveCough: no sound quote, no statement.

end BioLean.Diseases.Copd
