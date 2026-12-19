import BioLean
import BioLean.Lib.Diseases.FabryDisease.SymptomEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/fabry_disease/symptoms/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.FabryDisease

def st_renalGlycosphingolipidStorageAndPodocyteInjury_renalInsufficiency : Statement where
  id := "st_renalGlycosphingolipidStorageAndPodocyteInjury_renalInsufficiency"
  text := "renal glycosphingolipid storage and podocyte injury raises renal insufficiency"
  claim := .effect s_renalGlycosphingolipidStorageAndPodocyteInjury .pos (.phenotype p_renalInsufficiency)
  evidence := [
    { pmid := 42415779, year := 2026, kind := .review, polarity := .supports, note := "As one of the most severe organ manifestations of FD, renal involvement frequently progresses to kidney failure and represents a major cause of both morbidity and mortality (122). The mechanisms include podocyte injury, microvascular disease, and tubulointerstitial injury (123)." }
  ]

def st_autophagyImpairment_renalInsufficiency : Statement where
  id := "st_autophagyImpairment_renalInsufficiency"
  text := "autophagy lowers renal insufficiency"
  claim := .effect s_autophagyImpairment .neg (.phenotype p_renalInsufficiency)
  evidence := [
    { pmid := 42415779, year := 2026, kind := .review, polarity := .supports, note := "In the kidney, glycolipid deposition within podocytes and tubular cells, combined with inflammatory signaling, ER stress, and autophagy defects, promotes proteinuria, tubulointerstitial fibrosis, and progressive renal dysfunction." }
  ]

-- st_fibrosisAndExtracellularMatrixRemodeling_renalInsufficiency: no sound quote, no statement.

-- st_renalGlycosphingolipidStorageAndPodocyteInjury_abnormalRenalTubuleMorphology: no sound quote, no statement.

def st_renalGlycosphingolipidStorageAndPodocyteInjury_nephropathy : Statement where
  id := "st_renalGlycosphingolipidStorageAndPodocyteInjury_nephropathy"
  text := "renal glycosphingolipid storage and podocyte injury raises nephropathy"
  claim := .effect s_renalGlycosphingolipidStorageAndPodocyteInjury .pos (.phenotype p_nephropathy)
  evidence := [
    { pmid := 21160462, year := 2011, kind := .observational, polarity := .supports, note := "Hence, podocyte injury may play a pivotal role in the development and progression of Fabry nephropathy." }
  ]

-- st_renalGlycosphingolipidStorageAndPodocyteInjury_hematuria: no sound quote, no statement.

-- st_cutaneousVascularGlycosphingolipidStorage_hyperkeratosis: no sound quote, no statement.

-- st_cutaneousVascularGlycosphingolipidStorage_angiokeratomaCorporisDiffusum: no sound quote, no statement.

-- st_cutaneousVascularGlycosphingolipidStorage_subcutaneousNodule: no sound quote, no statement.

-- st_cardiomyocyteGlycosphingolipidStorage_abnormalAorticValveMorphology: no sound quote, no statement.

-- st_myocardialHypertrophicAndFibroticRemodeling_abnormalAorticValveMorphology: no sound quote, no statement.

-- st_cardiomyocyteAutophagyImpairmentAndOxidativeStress_abnormalAorticValveMorphology: no sound quote, no statement.

-- st_cardiomyocyteGlycosphingolipidStorage_mitralRegurgitation: no sound quote, no statement.

-- st_myocardialHypertrophicAndFibroticRemodeling_mitralRegurgitation: no sound quote, no statement.

-- st_cardiomyocyteAutophagyImpairmentAndOxidativeStress_mitralRegurgitation: no sound quote, no statement.

-- st_atrialCardiomyocyteElectrophysiologicalRemodeling_mitralRegurgitation: no sound quote, no statement.

def st_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage_vomiting : Statement where
  id := "st_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage_vomiting"
  text := "peripheral small-fiber and autonomic glycosphingolipid storage raises vomiting"
  claim := .effect s_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage .pos (.phenotype p_vomiting)
  evidence := [
    { pmid := 43005614, year := 2026, kind := .observational, polarity := .supports, note := "Non‐specific GI symptoms appear early in the disease course and include severe postprandial abdominal pain and intermittent or chronic diarrhoea—particularly after fatty meals—constipation, bloating, recurrent nausea and vomiting, which mimic irritable bowel syndrome (IBS) and are thought to arise from a combination of autonomic neuropathy, smooth muscle dysfunction, vascular insufficiency and tissue inflammation related to glycosphingolipid accumulation of the GI tract [9, 10, 11, 12, 13]." }
  ]

def st_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage_nausea : Statement where
  id := "st_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage_nausea"
  text := "peripheral small-fiber and autonomic glycosphingolipid storage raises nausea"
  claim := .effect s_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage .pos (.phenotype p_nausea)
  evidence := [
    { pmid := 43005614, year := 2026, kind := .observational, polarity := .supports, note := "Non‐specific GI symptoms appear early in the disease course and include severe postprandial abdominal pain and intermittent or chronic diarrhoea—particularly after fatty meals—constipation, bloating, recurrent nausea and vomiting, which mimic irritable bowel syndrome (IBS) and are thought to arise from a combination of autonomic neuropathy, smooth muscle dysfunction, vascular insufficiency and tissue inflammation related to glycosphingolipid accumulation of the GI tract [9, 10, 11, 12, 13]." }
  ]

-- st_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage_arthralgia: no sound quote, no statement.

-- st_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage_myalgia: no sound quote, no statement.

def st_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage_paresthesia : Statement where
  id := "st_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage_paresthesia"
  text := "peripheral small-fiber and autonomic glycosphingolipid storage raises paresthesia"
  claim := .effect s_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage .pos (.phenotype p_paresthesia)
  evidence := [
    { pmid := 42415779, year := 2026, kind := .review, polarity := .supports, note := "The neurological manifestations primarily involve small-fiber neuropathy, which presents as pain, paresthesia, impaired thermal perception, and heat intolerance (162)." }
  ]

-- st_lysosomalGb3AndLysoGb3Accumulation_abnormalGlycosphingolipidMetabolism: no sound quote, no statement.

-- st_cardiomyocyteGlycosphingolipidStorage_ventricularSeptalHypertrophy: no sound quote, no statement.

-- st_myocardialHypertrophicAndFibroticRemodeling_ventricularSeptalHypertrophy: no sound quote, no statement.

-- st_cardiomyocyteAutophagyImpairmentAndOxidativeStress_ventricularSeptalHypertrophy: no sound quote, no statement.

def st_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage_abnormalAutonomicNervousSystemPhysiology : Statement where
  id := "st_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage_abnormalAutonomicNervousSystemPhysiology"
  text := "peripheral small-fiber and autonomic glycosphingolipid storage raises abnormal autonomic nervous system physiology"
  claim := .effect s_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage .pos (.phenotype p_abnormalAutonomicNervousSystemPhysiology)
  evidence := [
    { pmid := 38613662, year := 2024, kind := .review, polarity := .supports, note := "These complaints have frequently been explained by autonomic failure: as multiple studies have shown, minor fiber damage[34] and accumulation of lipids in the autonomic ganglia in Fabry patients create symptoms and signs compatible with autonomic dysfunction [35]." }
  ]

-- st_peripheralSmallFiberAndAutonomicGlycosphingolipidStorage_chronicPain: no sound quote, no statement.

-- st_ocularGlycosphingolipidDeposition_mucosalTelangiectasiae: no sound quote, no statement.

-- st_cutaneousVascularGlycosphingolipidStorage_mucosalTelangiectasiae: no sound quote, no statement.

-- st_cutaneousVascularGlycosphingolipidStorage_telangiectasiaOfTheSkin: no sound quote, no statement.

def st_renalInsufficiency_anemia : Statement where
  id := "st_renalInsufficiency_anemia"
  text := "renal insufficiency raises anemia"
  claim := .effect p_renalInsufficiency .pos (.phenotype p_anemia)
  evidence := [
    { pmid := 29336855, year := 2018, kind := .review, polarity := .supports, note := "Anemia is a frequent complication during the later stages of chronic kidney disease." },
    { pmid := 31573641, year := 2019, kind := .review, polarity := .supports, note := "Anemia is among the most common complications of CKD." },
    { pmid := 35905974, year := 2023, kind := .review, polarity := .supports, note := "Chronic kidney disease (CKD) impairs the clearance of hepcidin, leading to its accumulation in plasma, where it may contribute to iron sequestration in macrophages and limit the availability of iron for erythropoiesis. Along with increased inflammation and impaired production of erythropoietin, this mechanism may contribute significantly to anemia of CKD." },
    { pmid := 39917938, year := 2025, kind := .observational, polarity := .supports, note := "Anemia is one of the complications of chronic kidney disease (CKD), and its incidence gradually increases as the disease progresses. A major cause of such anemia is the severe erythropoietin deficiency in CKD." },
    { pmid := 42923141, year := 2026, kind := .review, polarity := .supports, note := "Renal anemia is one of the core complications of chronic kidney disease (CKD) and is closely associated with poor patient prognosis." }
  ]

def st_nephroticSyndrome_hyperlipidemia : Statement where
  id := "st_nephroticSyndrome_hyperlipidemia"
  text := "nephrotic syndrome raises hyperlipidemia"
  claim := .effect p_nephroticSyndrome .pos (.phenotype p_hyperlipidemia)
  evidence := [
    { pmid := 27165836, year := 2016, kind := .review, polarity := .supports, note := "Nephrotic syndrome results in hyperlipidemia and profound alterations in lipid and lipoprotein metabolism." },
    { pmid := 41822057, year := 2026, kind := .review, polarity := .supports, note := "Hyperlipidemia, arising from genetic susceptibility and nephrotic syndrome, is implicated in renal injury through three general pathways that are implicated in damage to glomerular podocytes and proximal tubular epithelial cells: (i) direct lipotoxic effects; (iii) immune dysregulation involving T/B cells and complement; and (iii) elevation of sPLA2-IB, which may augment PLA2R-related autoimmune responses." }
  ]

def st_congestiveHeartFailure_exerciseIntolerance : Statement where
  id := "st_congestiveHeartFailure_exerciseIntolerance"
  text := "congestive heart failure raises exercise intolerance"
  claim := .effect p_congestiveHeartFailure .pos (.phenotype p_exerciseIntolerance)
  evidence := [
    { pmid := 2007704, year := 1991, kind := .observational, polarity := .supports, note := "Invasive cardiopulmonary exercise testing was performed in 7 patients who presented with congestive heart failure, normal left ventricular ejection fraction and no significant coronary or valvular heart disease and in 10 age-matched normal subjects. Compared with the normal subjects, patients demonstrates severe exercise intolerance with a 48% reduction in peak oxygen consumption (11.6 +/- 4.0 versus 22.7 +/- 6.1 ml/kg per min; p less than 0.001), primarily due to a 41% reduction in peak cardiac index (4.2 +/- 1.4 versus 7.1 +/- 1.1 liters/min per m2; p less than 0.001)." },
    { pmid := 26935038, year := 2016, kind := .review, polarity := .supports, note := "HF is a shared chronic phase of cardiac functional impairment secondary to many aetiologies, and patients with HF experience numerous symptoms that affect their quality of life, including dyspnoea, fatigue, poor exercise tolerance, and fluid retention." },
    { pmid := 31047010, year := 2019, kind := .review, polarity := .supports, note := "Exercise intolerance is the cardinal symptom of heart failure (HF) and is of crucial relevance, because it is associated with a poor quality of life and increased mortality." },
    { pmid := 41888476, year := 2026, kind := .review, polarity := .supports, note := "This review highlights the central role of obesity in driving the pathophysiology and clinical presentation of HFpEF, particularly exercise intolerance, which is the hallmark symptom of heart failure." },
    { pmid := 42278764, year := 2026, kind := .review, polarity := .supports, note := "Because exercise intolerance in HF may result from different and often overlapping mechanisms, including impaired cardiac output, abnormal filling pressures, pulmonary vascular dysfunction, ventilatory inefficiency, and peripheral skeletal muscle abnormalities, an integrated functional assessment is particularly valuable for a more comprehensive characterization of disease severity and phenotype." },
    { pmid := 42647240, year := 2026, kind := .review, polarity := .supports, note := "One of the most common symptoms in HFpEF is exercise intolerance (EI), defined as a diminished capacity to engage in physical activity." },
    { pmid := 43101491, year := 2026, kind := .review, polarity := .supports, note := "Exercise intolerance is a primary clinical manifestation of heart failure (HF) that significantly reduces patients' quality of life and independently predicts adverse prognosis." }
  ]

def st_renalInsufficiency_fatigue : Statement where
  id := "st_renalInsufficiency_fatigue"
  text := "renal insufficiency raises fatigue"
  claim := .effect p_renalInsufficiency .pos (.phenotype p_fatigue)
  evidence := [
    { pmid := 38754041, year := 2024, kind := .review, polarity := .supports, note := "Fatigue can also be a symptom of other forms of immunotherapy toxicity, including adrenal insufficiency, hypothyroidism, hypophysitis, hepatitis, renal insufficiency, pneumonitis, neurologic toxicities, and anemia." },
    { pmid := 42512534, year := 2026, kind := .observational, polarity := .supports, note := "In addition to cognitive impairment, fatigue is another prevalent and debilitating symptom of CKD and kidney failure, affecting up to 70% of patients [12,13]." },
    { pmid := 42621488, year := 2026, kind := .observational, polarity := .supports, note := "While fatigue is often viewed from a medical standpoint and attributed to physiological and treatment‐related factors such as renal failure, anemia, inflammation, medication usage, and the severity and frequency of dialysis sessions, an increasing number of studies suggest that fatigue should be understood as a multidimensional phenomenon resulting from the complex interaction of physiological processes, psychosocial phenomena, and behavioral manifestations." }
  ]

def st_congestiveHeartFailure_fatigue : Statement where
  id := "st_congestiveHeartFailure_fatigue"
  text := "congestive heart failure raises fatigue"
  claim := .effect p_congestiveHeartFailure .pos (.phenotype p_fatigue)
  evidence := [
    { pmid := 26935038, year := 2016, kind := .review, polarity := .supports, note := "HF is a shared chronic phase of cardiac functional impairment secondary to many aetiologies, and patients with HF experience numerous symptoms that affect their quality of life, including dyspnoea, fatigue, poor exercise tolerance, and fluid retention." },
    { pmid := 42395872, year := 2026, kind := .observational, polarity := .supports, note := "In 2016, approximately 1 year after his stent placement, the patient developed exertional dyspnea and fatigue, which his physicians attributed to heart failure." }
  ]

def st_nephroticSyndrome_lipiduria : Statement where
  id := "st_nephroticSyndrome_lipiduria"
  text := "nephrotic syndrome raises lipiduria"
  claim := .effect p_nephroticSyndrome .pos (.phenotype p_lipiduria)
  evidence := [
    { pmid := 39114391, year := 2024, kind := .review, polarity := .supports, note := "Nephrotic range proteinuria (≥3.5 g/day), hypoalbuminemia (<2.5 g/dl), and edema are considered the characteristic triad of nephrotic syndrome,27 which reflects in urine sediment analysis as lipiduria and fatty casts." }
  ]

-- st_renalGlycosphingolipidStorageAndPodocyteInjury_lipiduria: no sound quote, no statement.

end BioLean.Diseases.FabryDisease
