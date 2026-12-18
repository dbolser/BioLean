import BioLean
import BioLean.Lib.Diseases.Asthma

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/asthma/symptoms/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.Asthma

def sy_wheezeBronchoconstriction : Statement where
  id := "sy_wheezeBronchoconstriction"
  text := "bronchoconstriction raises wheezing"
  claim := .effect s_bronchoconstriction .pos (.phenotype p_wheezing)
  evidence := [
    { pmid := 18650915, year := 2008, kind := .review, polarity := .supports, note := "These signs and symptoms vary according to the site of the reaction but can include vasodilation (in part reflecting the action of mediators on local nerves, and producing erythema (reddening) of the skin or conjunctiva), markedly increased vascular permeability (leading to tissue swelling and, in the eyes, tear formation), contraction of bronchial smooth muscle (producing airflow obstruction and wheezing), and increased secretion of mucus (exacerbating airflow obstruction in the lower airways and producing a runny nose)." },
    { pmid := 21659974, year := 2011, kind := .review, polarity := .supports, note := "Asthma attack is characterized by episodic attacks of cough, dyspnea and wheeze occurring due to bronchoconstriction, airway hyperresponsiveness and mucous hypersecretion." }
  ]

def sy_coughMucus : Statement where
  id := "sy_coughMucus"
  text := "mucus hypersecretion raises cough"
  claim := .effect s_mucusOverproduction .pos (.phenotype p_coughing)
  evidence := [
    { pmid := 35143153, year := 2022, kind := .review, polarity := .supports, note := "Mucus accumulation in the airways causes chronic cough, wheezing, recurrent infections, and progressive loss of lung function." },
    { pmid := 43121197, year := 2026, kind := .review, polarity := .supports, note := "Wet cough may arise from excessive mucus production, impaired mucociliary clearance, or both, necessitating systematic assessment of symptom duration, sputum characteristics, associated clinical features, and patient-specific risk factors to identify the underlying cause." }
  ]

def sy_coughBronchoconstriction : Statement where
  id := "sy_coughBronchoconstriction"
  text := "bronchoconstriction raises cough"
  claim := .effect s_bronchoconstriction .pos (.phenotype p_coughing)
  evidence := [
    { pmid := 7961323, year := 1994, kind := .observational, polarity := .supports, note := "These findings suggest that nonproductive cough is elicited based on two different mechanisms: (1) heightened airway cough receptor sensitivity in bronchodilator-resistant cough and (2) bronchoconstriction in bronchodilator-responsive cough such as cough-variant asthma." },
    { pmid := 19930579, year := 2009, kind := .observational, polarity := .supports, note := "Cough in the patients with cough variant asthma is triggered by bronchoconstriction, which responds to bronchodilator therapy." },
    { pmid := 22672909, year := 2012, kind := .observational, polarity := .supports, note := "We compared bronchoconstriction-triggered cough between CVA patients and normal control (NC) subjects." },
    { pmid := 28718683, year := 2017, kind := .observational, polarity := .supports, note := "We demonstrated that heightened cough response to bronchoconstriction is a fundamental feature of cough variant asthma (CVA)." }
  ]

def sy_sleepNocturnal : Statement where
  id := "sy_sleepNocturnal"
  text := "nocturnal bronchoconstriction raises sleep disturbance"
  claim := .effect s_bronchoconstriction .pos (.phenotype p_sleepDisturbance)
  evidence := [
    { pmid := 41280587, year := 2025, kind := .observational, polarity := .supports, note := "Pathologic features like bronchial obstruction deteriorate sleep." }
  ]

def sy_chestTightness : Statement where
  id := "sy_chestTightness"
  text := "bronchoconstriction raises chest tightness"
  claim := .effect s_bronchoconstriction .pos (.phenotype p_chestTightness)
  evidence := [
    { pmid := 38395082, year := 2024, kind := .review, polarity := .supports, note := "The presence of AHR in people with asthma provides the substrate for bronchoconstriction in response to numerous diverse stimuli, contributing to airflow limitation and symptoms including breathlessness, wheeze, and chest tightness." },
    { pmid := 42795768, year := 2026, kind := .observational, polarity := .supports, note := "Exercise-induced bronchoconstriction (EIB) is defined as a temporary narrowing of the airways following intense physical activity and is one of the major causes of symptoms such as cough, dyspnea, wheezing and a feeling of tightness in the chest in children [10,11]." }
  ]

def sy_exerciseLimitation : Statement where
  id := "sy_exerciseLimitation"
  text := "bronchoconstriction raises exercise intolerance"
  claim := .effect s_bronchoconstriction .pos (.phenotype p_exerciseIntolerance)
  evidence := [
    { pmid := 27814586, year := 2017, kind := .review, polarity := .supports, note := "The most frequent cause of exercise intolerance, apart from poor physical fitness, is exercise-induced bronchoconstriction (EIB), which may occur in some healthy children and in children with asthma." },
    { pmid := 30108224, year := 2018, kind := .review, polarity := .supports, note := "EIB can also prevent patients with asthma from participating in exercise and negatively impact their quality of life." },
    { pmid := 39731113, year := 2024, kind := .review, polarity := .supports, note := "Exercise intolerance caused by EIB can be a limitation for children who practice physical activity contributing to sedentary habits and low performance if engaged in competitive sports." }
  ]

def sy_hyperventilation : Statement where
  id := "sy_hyperventilation"
  text := "airway obstruction raises hyperventilation"
  claim := .effect s_bronchoconstriction .pos (.phenotype p_rapidBreathing)
  evidence := [
    { pmid := 41953411, year := 2026, kind := .observational, polarity := .supports, note := "Hypocapnia is a hallmark feature of acute asthma exacerbation, representing hyperventilation secondary to increased airway resistance and respiratory distress." }
  ]

def sy_respiratoryDistress : Statement where
  id := "sy_respiratoryDistress"
  text := "severe bronchoconstriction raises respiratory distress"
  claim := .effect s_bronchoconstriction .pos (.phenotype p_respiratoryDistress)
  evidence := [
    { pmid := 41220452, year := 2025, kind := .observational, polarity := .supports, note := "Consequently, she developed a sudden severe anaphylactic shock leading to hypotension, tachycardia, and bronchospasm, leading to respiratory distress, managed with endotracheal intubation, vasopressor support, intramuscular adrenaline, and urgent ICU admission." }
  ]

end BioLean.Diseases.Asthma
