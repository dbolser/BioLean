import BioLean
import BioLean.Lib.Diseases.CysticFibrosis.SymptomEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/cystic_fibrosis/symptoms/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.CysticFibrosis

-- st_impairedPancreaticOrganogenesis_exocrinePancreaticInsufficiency: no sound quote, no statement.

-- st_pancreaticDuctObstruction_exocrinePancreaticInsufficiency_2: no sound quote, no statement.

-- st_exocrinePancreaticTissueDestruction_exocrinePancreaticInsufficiency_2: no sound quote, no statement.

-- st_cfRelatedDiabetes_exocrinePancreaticInsufficiency: no sound quote, no statement.

def st_fatMalabsorption_diarrhea : Statement where
  id := "st_fatMalabsorption_diarrhea"
  text := "lipid digestion lowers diarrhea"
  claim := .effect s_fatMalabsorption .neg (.phenotype p_diarrhea)
  evidence := [
    { pmid := 39946401, year := 2025, kind := .observational, polarity := .supports, note := "Gut motility in diabetic patients may be affected by autonomic neuropathy, and when autonomic neuropathy leads to slowing of gut motility, on the one hand, it is prone to small intestinal bacterial overgrowth, which leads to bile salt catabolism, fat malabsorption, and thus diarrhoea; on the other hand, the slowing of gut motility may weaken or eliminate gastrocolic reflexes after eating, which slows down the rate of colonic transit, leading to constipation, and thus weakening the the potential benefits of high-quality carbohydrates on gut health, while the role for the effects of low-quality carbohydrates thus becomes more ambiguous [45,46]." },
    { pmid := 41293522, year := 2025, kind := .observational, polarity := .supports, note := "Reduced intake due to pain, diabetes mellitus, and malabsorption leads to malnutrition.[18] Fat malabsorption causes steatorrhea, which manifests as diarrhea, bulky greasy stools, or increased gas content." },
    { pmid := 41541998, year := 2025, kind := .observational, polarity := .supports, note := "This leads to malabsorption of fats and proteins, resulting in symptoms like edema, fatigue, diarrhea, and abdominal pain." },
    { pmid := 41649590, year := 2026, kind := .review, polarity := .supports, note := "The chronic diarrhea, a hallmark symptom, typically presents as voluminous, malodorous, steatorrhea resulting from fat malabsorption due to infiltration of the small intestinal lamina propria by PAS-positive macrophages [39, 40]." },
    { pmid := 41943452, year := 2026, kind := .observational, polarity := .supports, note := "8 Patients may also develop effusions characterized by the accumulation of chylous (lymph-filled) fluid in body cavities, such as the peritoneal space (chylous ascites), pleural cavity, and pericardial sac, gastrointestinal manifestations include chronic diarrhea due to fat malabsorption, often accompanied by steatorrhea, along with weight loss, muscle wasting, and general weakness.4,8" },
    { pmid := 42502773, year := 2026, kind := .review, polarity := .supports, note := "Fat malabsorption results in increased fat content in stools, leading to osmotic diarrhea and causing steatorrhea." }
  ]

-- st_fatMalabsorption_fatSolubleVitaminDeficiency_2: no sound quote, no statement.

def st_neutrophilicAirwayInflammation_chronicLungDisease : Statement where
  id := "st_neutrophilicAirwayInflammation_chronicLungDisease"
  text := "neutrophilic airway inflammation raises chronic lung disease"
  claim := .effect s_neutrophilicAirwayInflammation .pos (.phenotype p_chronicLungDisease)
  evidence := [
    { pmid := 32616918, year := 2020, kind := .inVitro, polarity := .supports, note := "Additionally, increased mucin content is associated with neutrophil recruitment and inflammatory markers in the bronchoalveolar lavage of young children with CF4 and CFTR knockout ferrets5. These changes in airway pH, bacterial clearance, and inflammatory milieu facilitate chronic lung disease and bacterial infection over the lifetime of the CF patient6." },
    { pmid := 35197267, year := 2022, kind := .review, polarity := .supports, note := "Neutrophilic inflammation has a key role in the pathophysiology of multiple chronic lung diseases." }
  ]

-- st_chronicBacterialInfection_recurrentPneumonia: no sound quote, no statement.

-- st_airwaySurfaceLiquidDepletion_recurrentPneumonia: no sound quote, no statement.

-- st_airwaySurfaceLiquidAcidification_recurrentPneumonia: no sound quote, no statement.

-- st_smallAirwayObstruction_recurrentPneumonia: no sound quote, no statement.

-- st_airwayRemodeling_recurrentPneumonia: no sound quote, no statement.

-- st_bronchiectasis_recurrentPneumonia: no sound quote, no statement.

-- st_chronicBacterialInfection_recurrentBronchopulmonaryInfections: no sound quote, no statement.

-- st_airwaySurfaceLiquidDepletion_recurrentBronchopulmonaryInfections: no sound quote, no statement.

-- st_airwaySurfaceLiquidAcidification_recurrentBronchopulmonaryInfections: no sound quote, no statement.

-- st_smallAirwayObstruction_recurrentBronchopulmonaryInfections: no sound quote, no statement.

-- st_airwayRemodeling_recurrentBronchopulmonaryInfections: no sound quote, no statement.

-- st_bronchiectasis_recurrentBronchopulmonaryInfections: no sound quote, no statement.

def st_sweatGlandDysfunction_elevatedSweatChloride : Statement where
  id := "st_sweatGlandDysfunction_elevatedSweatChloride"
  text := "chloride transport lowers elevated sweat chloride"
  claim := .effect s_sweatGlandDysfunction .neg (.phenotype p_elevatedSweatChloride)
  evidence := [
    { pmid := 6823316, year := 1983, kind := .observational, polarity := .supports, note := "We have microperfused isolated sweat ducts from control subjects and cystic fibrosis patients, and report here results which suggest that abnormally low Cl- permeability in cystic fibrosis leads to poor reabsorption of NaCl in the sweat duct, and hence to a high concentration of NaCl in the sweat." }
  ]

def st_smallAirwayObstruction_reducedForcedExpiratoryVolumeInOneSecond : Statement where
  id := "st_smallAirwayObstruction_reducedForcedExpiratoryVolumeInOneSecond"
  text := "small-airway obstruction raises reduced forced expiratory volume in one second"
  claim := .effect s_smallAirwayObstruction .pos (.phenotype p_reducedForcedExpiratoryVolumeInOneSecond)
  evidence := [
    { pmid := 26180315, year := 2015, kind := .observational, polarity := .supports, note := "Preterm children with BPD have substantially reduced pulmonary function, a reflection of airway obstruction in the large and small airways which is the cause of significantly lower FEV1,FEV1/FVC, PEF, and FEF25–75%." },
    { pmid := 41977039, year := 2026, kind := .observational, polarity := .supports, note := "BOS, a phenotype of CLAD, was defined as ≥20% decrease in FEV1 from the post-transplant baseline persisting ≥3 weeks due to persistent small airway obstruction, with other causes ruled out [13,14]." }
  ]

-- st_neutrophilicAirwayInflammation_reducedForcedExpiratoryVolumeInOneSecond: no sound quote, no statement.

def st_smallAirwayObstruction_decreasedForcedExpiratoryFlow2575 : Statement where
  id := "st_smallAirwayObstruction_decreasedForcedExpiratoryFlow2575"
  text := "small-airway obstruction raises decreased forced expiratory flow 25-75%"
  claim := .effect s_smallAirwayObstruction .pos (.phenotype p_decreasedForcedExpiratoryFlow2575)
  evidence := [
    { pmid := 26180315, year := 2015, kind := .observational, polarity := .supports, note := "Preterm children with BPD have substantially reduced pulmonary function, a reflection of airway obstruction in the large and small airways which is the cause of significantly lower FEV1,FEV1/FVC, PEF, and FEF25–75%." }
  ]

def st_respiratoryFailure_clubbingOfFingers : Statement where
  id := "st_respiratoryFailure_clubbingOfFingers"
  text := "respiratory failure raises clubbing of fingers"
  claim := .effect s_respiratoryFailure .pos (.phenotype p_clubbingOfFingers)
  evidence := [
    { pmid := 33008483, year := 2020, kind := .observational, polarity := .supports, note := "In our patient, the hypoxemia as well as polycythemia were consequences of right-to-left shunt caused by PAVMs and were responsible for further presentations like digital clubbing and cyanosis." },
    { pmid := 37867549, year := 2023, kind := .observational, polarity := .supports, note := "Cardiovascular disorders, including congenital heart disease, endocarditis, and cyanotic heart disease, can also lead to clubbing due to chronic hypoxemia." },
    { pmid := 39711928, year := 2024, kind := .observational, polarity := .supports, note := "While clubbing is known to be caused by chronic hypoxemia, it can also be associated with cirrhosis." },
    { pmid := 39731194, year := 2024, kind := .observational, polarity := .supports, note := "Physical examination revealed cyanosis and clubbed fingers due to severe hypoxemia (PaO2: 38 Torr on 2 L/min of nasal oxygen)." }
  ]

def st_enacHyperactivityAndSodiumHyperabsorption_hyperpolarizedTransepithelialNasalPotentialDifference : Statement where
  id := "st_enacHyperactivityAndSodiumHyperabsorption_hyperpolarizedTransepithelialNasalPotentialDifference"
  text := "enac hyperactivity and sodium hyperabsorption raises hyperpolarized transepithelial nasal potential difference"
  claim := .effect s_enacHyperactivityAndSodiumHyperabsorption .pos (.phenotype p_hyperpolarizedTransepithelialNasalPotentialDifference)
  evidence := [
    { pmid := 21594779, year := 2011, kind := .review, polarity := .supports, note := "At the beginning of the measurement with buffered Ringer’s, the basal PD in CF is much more negative due to increased ENaC activity, thought to be due to the absence of regulation of ENaC function by CFTR." }
  ]

def st_sweatGlandDysfunction_saltyTastingSkin : Statement where
  id := "st_sweatGlandDysfunction_saltyTastingSkin"
  text := "chloride transport lowers salty tasting skin"
  claim := .effect s_sweatGlandDysfunction .neg (.phenotype p_saltyTastingSkin)
  evidence := [
    { pmid := 40003259, year := 2025, kind := .observational, polarity := .supports, note := "This defect of CFTR in the sweat glands is also responsible for the pathognomonic salty skin in CF patients [2,11,12,13]." }
  ]

def st_bronchiectasis_clubbingOfFingers : Statement where
  id := "st_bronchiectasis_clubbingOfFingers"
  text := "bronchiectasis raises clubbing of fingers"
  claim := .effect p_bronchiectasis .pos (.phenotype p_clubbingOfFingers)
  evidence := [
    { pmid := 40234067, year := 2025, kind := .observational, polarity := .supports, note := "Most commonly, clubbing also appears in these patients due to bronchiectasis and bouts of infective recurrences.6" }
  ]

def st_cfRelatedDiabetes_reducedForcedExpiratoryVolumeInOneSecond : Statement where
  id := "st_cfRelatedDiabetes_reducedForcedExpiratoryVolumeInOneSecond"
  text := "cf-related diabetes raises reduced forced expiratory volume in one second"
  claim := .effect s_cfRelatedDiabetes .pos (.phenotype p_reducedForcedExpiratoryVolumeInOneSecond)
  evidence := [
    { pmid := 41552835, year := 2026, kind := .review, polarity := .supports, note := "The presence of CFRD has been linked to greater declines in pulmonary function—reflected by lower forced expiratory volume in 1 s (FEV1), and more frequent pulmonary exacerbations—and this deterioration often precedes CFRD diagnosis but improves after insulin treatment, suggesting that the impairment in pulmonary function is a consequence of CFRD rather than its underlying cause [10, 11]." }
  ]

def st_cfBoneDisease_hypercalciuria : Statement where
  id := "st_cfBoneDisease_hypercalciuria"
  text := "cf bone disease raises hypercalciuria"
  claim := .effect s_cfBoneDisease .pos (.phenotype p_hypercalciuria)
  evidence := [
    { pmid := 38178934, year := 2023, kind := .review, polarity := .supports, note := "Low citrate levels, combined with increased bone resorption, elevate urinary calcium levels, further increasing the risk of renal calcification." },
    { pmid := 38509735, year := 2024, kind := .review, polarity := .supports, note := "53 Increased gut absorption of calcium, increased bone resorption and decreased renal tubular reabsorption can all contribute to elevated urinary calcium levels." },
    { pmid := 41594659, year := 2026, kind := .review, polarity := .supports, note := "Other causes of hypercalciuria include conditions with an excessive bone resorption (prolonged immobilization, prolonged use of corticosteroids, osteolytic metastases to bone, primary hyperparathyroidism) or excessive calcium absorption from the intestines (vitamin D3 overdose, hypersensitivity to vitamin D3—including HCINF1, and granulomatous diseases, e.g., sarcoidosis, tuberculosis, leading to excessive hydroxylation of vitamin D to the active metabolite 1,25(OH)2D)." }
  ]

end BioLean.Diseases.CysticFibrosis
