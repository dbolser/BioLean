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

def st_chronicInflammation_bronchiectasis : Statement where
  id := "st_chronicInflammation_bronchiectasis"
  text := "chronic inflammation raises bronchiectasis"
  claim := .effect s_chronicInflammation .pos (.phenotype p_bronchiectasis)
  evidence := [
    { pmid := 40809229, year := 2025, kind := .review, polarity := .supports, note := "Chronic neutrophilic inflammation is a major driver of bronchiectasis and is associated with heightened release of NSPs (including NE, CatG, and PR3), which facilitates the development of the pathogenic airway environment of bronchiectasis." },
    { pmid := 41149860, year := 2025, kind := .review, polarity := .supports, note := "Infection, then, triggers inflammatory responses and release of an exuberant neutrophilic and cytokine-mediated response, eventually causing an airway remodeling and the characteristic dilated pattern of bronchiectasis [15]." },
    { pmid := 41488751, year := 2025, kind := .review, polarity := .supports, note := "Although CF may be a cause of bronchiectasis formation, repeated infections and inflammation that damage the airways are more common reasons.87 The prevalence and severity of bronchiectasis were reported differently in the studies." }
  ]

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

def st_mucusHypersecretion_respiratoryTractInfection : Statement where
  id := "st_mucusHypersecretion_respiratoryTractInfection"
  text := "mucus hypersecretion raises respiratory tract infection"
  claim := .effect s_mucusHypersecretion .pos (.phenotype p_respiratoryTractInfection)
  evidence := [
    { pmid := 41607630, year := 2026, kind := .review, polarity := .supports, note := "These dysfunctions increase mucus retention and peripheral airway obstruction, leading to frequent pulmonary exacerbations, recurrent respiratory tract infections, and ultimately structural airway damage [20]." },
    { pmid := 41767071, year := 2026, kind := .observational, polarity := .supports, note := "This impairs mucociliary clearance, causing chronic respiratory infections, sinusitis, and bronchiectasis, while embryonic nodal cilia dysfunction disrupts left–right asymmetry, leading to situs inversus in ~50% of cases or rarer partial defects like isolated dextrocardia [1, 2, 3, 4, 5, 6, 9, 10]." }
  ]

def st_alveolarDestruction_hypoxemia : Statement where
  id := "st_alveolarDestruction_hypoxemia"
  text := "alveolar destruction raises hypoxemia"
  claim := .effect s_alveolarDestruction .pos (.phenotype p_hypoxemia)
  evidence := [
    { pmid := 41947780, year := 2026, kind := .observational, polarity := .supports, note := "The predominant emphysema phenotype is characterized by alveolar destruction, resulting in hyperinflation and reduced gas diffusion, which subsequently leads to hypoxemia." },
    { pmid := 42721777, year := 2026, kind := .review, polarity := .supports, note := "An additional key pathophysiologic characteristic of COPD, with significant implications for intraoperative management, is V/Q mismatch.22 Destruction of alveolar-capillary units and heterogeneous obstruction of the airways result in areas of a low V/Q ratio, which is the primary cause of chronic hypoxemia.23 This mismatch can be exacerbated by the use of positive-pressure ventilation and atelectasis induced during general anesthesia, which redistributes ventilation to already well-ventilated lung units, while poorly ventilated areas remain under-ventilated.24 Inappropriate ventilatory settings may thus improve global oxygenation at the expense of regional overdistension and lung injury.24" }
  ]

def st_mucusHypersecretion_cough : Statement where
  id := "st_mucusHypersecretion_cough"
  text := "mucus hypersecretion raises cough"
  claim := .effect s_mucusHypersecretion .pos (.phenotype p_cough)
  evidence := [
    { pmid := 40360432, year := 2025, kind := .observational, polarity := .supports, note := "In 2019, approximately 455 million individuals were afflicted with chronic respiratory disease globally, representing an approximately 40% rise over 1990.3 Acute or chronic cough and sputum production, viscous sputum and difficulty of expectoration are the main manifestations of acute or chronic respiratory disease and occur as a result of airway mucus hypersecretion and impaired mucus clearance.4 Airway mucus hypersecretion may also cause luminal plugging of large airways, leading to reduced respiratory function and health-related quality of life (QoL).5" },
    { pmid := 41871968, year := 2026, kind := .review, polarity := .supports, note := "Excess mucus accumulates in the large and small airways, directly stimulating rapidly adapting receptors (RARs) and C-fibers, triggering the cough reflex." },
    { pmid := 42517050, year := 2026, kind := .other, polarity := .supports, note := "The typical clinical manifestations of airway mucus hypersecretion are cough and sputum production." }
  ]

def st_airflowLimitation_wheezing : Statement where
  id := "st_airflowLimitation_wheezing"
  text := "airflow limitation raises wheezing"
  claim := .effect s_airflowLimitation .pos (.phenotype p_wheezing)
  evidence := [
    { pmid := 43217565, year := 2026, kind := .review, polarity := .supports, note := "Musical wheezing can be heard diffusely across all lung fields, caused by the narrowing of the airways [24]." }
  ]

def st_mucusHypersecretion_rhonchi : Statement where
  id := "st_mucusHypersecretion_rhonchi"
  text := "mucus hypersecretion raises rhonchi"
  claim := .effect s_mucusHypersecretion .pos (.phenotype p_rhonchi)
  evidence := [
    { pmid := 40002767, year := 2025, kind := .other, polarity := .supports, note := "In contrast, COPD usually presents with more diffuse and bilateral wheezing or rhonchi, caused by narrowed airways and mucus obstruction." },
    { pmid := 42799994, year := 2026, kind := .review, polarity := .supports, note := "In children, wheezes may indicate asthma, while the snore-like sound of rhonchi, which arises from the movement of air through secretions, is particularly common in young children with increased bronchial secretions (‘snotty lungs’) [12]." }
  ]

def st_mucusHypersecretion_productiveCough : Statement where
  id := "st_mucusHypersecretion_productiveCough"
  text := "mucus hypersecretion raises productive cough"
  claim := .effect s_mucusHypersecretion .pos (.phenotype p_productiveCough)
  evidence := [
    { pmid := 35970518, year := 2022, kind := .observational, polarity := .supports, note := "1 , 2 , 3 , 4 CMH is defined by a medical history of chronic cough and sputum, 1 , 2 , 5 and characterized by an increase in goblet cells, enlarged submucosal glands and mucus production, leading to airway obstruction and productive cough." },
    { pmid := 37109565, year := 2023, kind := .review, polarity := .supports, note := "While the majority of bronchoscopic treatments for COPD are aimed primarily at reducing lung volume and therefore hyperinflation, a subset of patients have a predominantly chronic bronchitis phenotype characterized by airway inflammation, mucus hypersecretion, and resultant productive cough and dyspnea." },
    { pmid := 38891820, year := 2024, kind := .review, polarity := .supports, note := "Excessive mucus secretion chronically induces a productive cough, which is a characteristic symptom of chronic bronchitis." }
  ]

def st_bronchiectasis_hemoptysis : Statement where
  id := "st_bronchiectasis_hemoptysis"
  text := "bronchiectasis raises hemoptysis"
  claim := .effect p_bronchiectasis .pos (.phenotype p_hemoptysis)
  evidence := [
    { pmid := 41503303, year := 2025, kind := .observational, polarity := .supports, note := "Massive hemoptysis as a result of pulmonary tuberculosis is a lethal complication, occurring due to the erosive damage in the walls of the pulmonary vessels, bronchiectasis, and hypertrophy of systemic collaterals, including the bronchial and intercostal arteries." },
    { pmid := 42729290, year := 2026, kind := .observational, polarity := .supports, note := "Bronchiectasis is a common cause of hemoptysis and an important contributor to moderate-to-severe hemoptysis in particular (7)." }
  ]

def st_mucusHypersecretion_crackles : Statement where
  id := "st_mucusHypersecretion_crackles"
  text := "mucus hypersecretion raises crackles"
  claim := .effect s_mucusHypersecretion .pos (.phenotype p_crackles)
  evidence := [
    { pmid := 40431580, year := 2025, kind := .mechanistic, polarity := .supports, note := "In humans with BE, lung crackles are frequently auscultated, primarily due to retained secretions in damaged and dilated bronchi [25,26]." },
    { pmid := 41749710, year := 2026, kind := .other, polarity := .supports, note := "Coarse crackles, on the other hand, are low-pitched, bubble-like sounds that usually occur in bronchitis and chronic obstructive pulmonary disease (COPD) due to significant mucus accumulation." },
    { pmid := 42523583, year := 2026, kind := .observational, polarity := .supports, note := "Crackles are thought to originate from airway collapse and reopening associated with airway inflammation and retained secretions [5], and their improvement likely reflected reduced inflammation and decreased secretions with treatment." }
  ]

def st_mucusHypersecretion_recurrentLowerRespiratoryTractInfections : Statement where
  id := "st_mucusHypersecretion_recurrentLowerRespiratoryTractInfections"
  text := "mucus hypersecretion raises recurrent lower respiratory tract infections"
  claim := .effect s_mucusHypersecretion .pos (.phenotype p_recurrentLowerRespiratoryTractInfections)
  evidence := [
    { pmid := 39109305, year := 2024, kind := .observational, polarity := .supports, note := "Clinically, MKS often manifests as recurrent lower respiratory tract infections due to ineffective mucociliary clearance with resultant secretion accumulation, though patients can also be asymptomatic." },
    { pmid := 40507467, year := 2025, kind := .observational, polarity := .supports, note := "PCD is characterized by impaired mucociliary clearance, leading to recurrent upper and lower respiratory tract infections [3]." },
    { pmid := 42232444, year := 2026, kind := .observational, polarity := .supports, note := "Chronic retention of secretions promotes recurrent upper and lower respiratory tract infection, persistent inflammation, and bacterial colonization." }
  ]

end BioLean.Diseases.Copd
