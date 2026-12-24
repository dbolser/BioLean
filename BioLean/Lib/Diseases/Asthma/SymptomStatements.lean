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
    { pmid := 39731113, year := 2024, kind := .other, polarity := .supports, note := "Exercise intolerance caused by EIB can be a limitation for children who practice physical activity contributing to sedentary habits and low performance if engaged in competitive sports." }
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

def sy_sleepWheeze : Statement where
  id := "sy_sleepWheeze"
  text := "wheezing raises sleep disturbance"
  claim := .effect p_wheezing .pos (.phenotype p_sleepDisturbance)
  evidence := [
    { pmid := 3135048, year := 1988, kind := .observational, polarity := .supports, note := "When interviewed an appreciable proportion of patients said that their asthma had been poorly controlled after their discharge from the hospital: 54 reported regular sleep disturbance due to wheeze, 78 tightness of the chest in the morning, and 77 wheeze after climbing one flight of stairs." },
    { pmid := 41030172, year := 2025, kind := .review, polarity := .supports, note := "13 , 14 , 15 Persistent wheeze commonly disrupts sleep, hindering children's ability to fall asleep and causing frequent disruptions overnight." },
    { pmid := 42387609, year := 2026, kind := .observational, polarity := .supports, note := "Coughing, wheezing, nasal congestion and other symptoms occur at night, leading to a decline in the sleep quality of children, which is consistent with the results of previous studies [24]." },
    { pmid := 42991390, year := 2026, kind := .review, polarity := .supports, note := "Nocturnal respiratory symptoms such as dyspnea, cough, wheeze, sputum production, and hypoxemia may contribute to sleep disruption." }
  ]

def sy_fatigueCough : Statement where
  id := "sy_fatigueCough"
  text := "cough raises fatigue"
  claim := .effect p_coughing .pos (.phenotype p_fatigue)
  evidence := [
    { pmid := 9845998, year := 1998, kind := .review, polarity := .supports, note := "Coughing is a defence mechanism to clear the airways but if it becomes ineffective, excessive or persistent it may cause fatigue and impair body function as well as create social problems for the patient." },
    { pmid := 42081521, year := 2026, kind := .observational, polarity := .supports, note := "A cough can trigger dyspnoea; persistent coughing may lead to fatigue, while reduced oxygen saturation associated with dyspnoea can further deplete energy levels, illustrating a physiological interrelationship between these symptoms." },
    { pmid := 42259823, year := 2026, kind := .review, polarity := .supports, note := "Patients’ experience a high symptom burden with cough and sputum production contributing to fatigue and tiredness in addition to anxiety and depression with haemoptysis and weight loss occurring in some individuals5,6." },
    { pmid := 42331391, year := 2026, kind := .observational, polarity := .supports, note := "Chronic cough is a common and burdensome symptom encountered in patients with various pulmonary conditions,1 including chronic obstructive pulmonary disease (COPD),25 asthma,68 idiopathic pulmonary fibrosis (IPF)913 and bronchiectasis.1416 In addition to the immediate physical discomfort it causes, chronic cough can significantly impair quality of life and contribute to pain, fatigue, sleep disturbance, emotional distress and social isolation.17 Owing to its multifactorial nature, accurate and practical assessment of cough severity and related burdens is essential in both clinical practice and research settings." },
    { pmid := 42676758, year := 2026, kind := .observational, polarity := .supports, note := "Chronic coughing can lead to long-term discomfort, affecting daily life, work, sleep, and overall mental health, as well as causing fatigue, poor concentration, and strained social relationships (10)." }
  ]

end BioLean.Diseases.Asthma
